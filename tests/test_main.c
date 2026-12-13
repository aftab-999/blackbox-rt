#include <stdio.h>
#include <string.h>
#include <stdlib.h>
#include "hal.h"
#include "hal_sim.h"
#include "crc.h"
#include "ringbuf.h"
#include "logstore.h"
#include "modbus.h"
#include "dsp.h"
#include "sched.h"
#include "app.h"

static int fails, checks;
#define CHECK(c) do { checks++; if (!(c)) { fails++; printf("  FAIL %s:%d  %s\n", __FILE__, __LINE__, #c); } } while (0)

static size_t with_crc(uint8_t *f, size_t n) { uint16_t c = crc16_modbus(f, n); f[n] = (uint8_t)c; f[n+1] = (uint8_t)(c >> 8); return n + 2; }

static void t_crc(void)
{
    const uint8_t v[] = {0x01, 0x03, 0x00, 0x00, 0x00, 0x0A};  /* well-known frame, CRC bytes C5 CD */
    uint16_t c = crc16_modbus(v, sizeof v);
    CHECK((c & 0xFF) == 0xC5 && (c >> 8) == 0xCD);
    CHECK(crc16_modbus((const uint8_t *)"123456789", 9) == 0x4B37);
}
static void t_ring(void)
{
    ringbuf_t r; rb_init(&r); uint8_t b;
    CHECK(!rb_pop(&r, &b));
    for (unsigned i = 0; i < RB_SIZE - 1; i++) CHECK(rb_push(&r, (uint8_t)i));
    CHECK(!rb_push(&r, 0)); CHECK(r.overruns == 1);
    for (unsigned i = 0; i < RB_SIZE - 1; i++) { CHECK(rb_pop(&r, &b)); CHECK(b == (uint8_t)i); }
    CHECK(rb_count(&r) == 0);
}
static void t_log_basic_wrap(void)
{
    sim_reset(); logstore_mount();
    CHECK(logstore_count() == 0);
    unsigned total = LOG_TOTAL_SLOTS * 3 + 17;
    for (unsigned i = 0; i < total; i++) CHECK(logstore_append(LOG_PERIODIC, 1, (int16_t)i, 0, i) == 0);
    log_rec_t r[8]; unsigned n = logstore_recent(r, 8);
    CHECK(n == 8); CHECK(r[0].seq == total); CHECK(r[7].seq == total - 7);
    for (unsigned i = 1; i < n; i++) CHECK(r[i].seq == r[i-1].seq - 1);
    CHECK(logstore_count() >= LOG_TOTAL_SLOTS - LOG_SLOTS_PER_SEC);
    /* wear leveling: erases spread evenly across sectors */
    uint32_t lo = 1u << 30, hi = 0;
    for (unsigned s = 0; s < LOG_SECTORS; s++) { uint32_t e = sim_erase_count(s); if (e < lo) lo = e; if (e > hi) hi = e; }
    CHECK(hi - lo <= 1);
    /* remount gives the same state */
    logstore_mount(); CHECK(logstore_next_seq() == total + 1);
}
/* Cut power at EVERY possible point of a write/erase sequence and prove the log recovers. */
static void t_log_power_fail_sweep(void)
{
    unsigned cases = 0;
    for (unsigned pre = 0; pre < 2; pre++) {
        /* pre=0: cursor mid-sector. pre=1: next append forces a sector erase (ring wrapped). */
        for (long budget = 0; budget < 90; budget++) {
            sim_reset(); logstore_mount();
            unsigned fill = pre ? LOG_TOTAL_SLOTS + LOG_SLOTS_PER_SEC - 1 : 70;
            for (unsigned i = 0; i < fill; i++) logstore_append(LOG_PERIODIC, 0, (int16_t)i, 0, i);
            uint32_t committed = logstore_next_seq() - 1;
            sim_power_fail_after(budget);
            int rc = logstore_append(LOG_IMPACT_START, 0, 7, 0, 999);
            sim_power_cycle(); logstore_mount(); cases++;
            uint32_t newest_after = logstore_next_seq() - 1;
            CHECK(newest_after == committed || newest_after == committed + 1); /* nothing newer than what was attempted */
            if (rc == 0) CHECK(newest_after == committed + 1);                /* acknowledged write must survive */
            log_rec_t r[40]; unsigned n = logstore_recent(r, 40);
            CHECK(n > 0 && r[0].seq == newest_after);
            for (unsigned i = 1; i < n; i++) CHECK(r[i].seq < r[i-1].seq);     /* strictly ordered, no duplicates */
            CHECK(logstore_append(LOG_PERIODIC, 0, 1, 0, 1000) == 0);          /* log still usable */
            CHECK(logstore_next_seq() == newest_after + 2);
        }
    }
    printf("  power-fail cases exercised: %u\n", cases);
}
static void t_modbus(void)
{
    mb_t m; mb_init(&m, 17); m.input[0] = 0x1234; m.input[1] = 0xABCD; m.holding[0] = 250;
    uint8_t q[32], r[MB_MAX_FRAME]; size_t n;
    q[0]=17; q[1]=4; q[2]=0; q[3]=0; q[4]=0; q[5]=2; n = with_crc(q, 6);
    size_t rl = mb_process(&m, q, n, r);
    CHECK(rl == 9 && r[1] == 4 && r[2] == 4 && r[3] == 0x12 && r[4] == 0x34 && r[5] == 0xAB);
    CHECK(crc16_modbus(r, rl) == 0);                                    /* valid CRC on the way out */
    q[1] = 3; n = with_crc(q, 6); rl = mb_process(&m, q, n, r); CHECK(rl == 9);
    q[1] = 4; q[3] = 15; q[5] = 2; n = with_crc(q, 6); rl = mb_process(&m, q, n, r);   /* 15+2 > 16 */
    CHECK(rl == 5 && r[1] == 0x84 && r[2] == 2);
    q[3] = 0; q[5] = 0; n = with_crc(q, 6); rl = mb_process(&m, q, n, r);              /* qty 0 */
    CHECK(rl == 5 && r[2] == 3);
    q[1] = 0x2B; n = with_crc(q, 6); rl = mb_process(&m, q, n, r); CHECK(rl == 5 && r[1] == 0xAB && r[2] == 1);
    q[1] = 3; q[5] = 1; n = with_crc(q, 6); q[n-1] ^= 1;
    CHECK(mb_process(&m, q, n, r) == 0 && m.crc_errors == 1);                          /* bad CRC: silent */
    q[0] = 18; n = with_crc(q, 6); CHECK(mb_process(&m, q, n, r) == 0);               /* other slave */
    q[0] = 0; q[1] = 6; q[2] = 0; q[3] = 1; q[4] = 0; q[5] = 9; n = with_crc(q, 6);
    CHECK(mb_process(&m, q, n, r) == 0 && m.holding[1] == 9);                          /* broadcast writes, no reply */
    /* 0x10 with validator rejecting second value must leave registers untouched */
    app_init(); sim_reset();
    uint8_t w[32] = {MB_SLAVE_ADDR, 0x10, 0, 0, 0, 2, 4, 0, 100, 0, 0};   /* thr=100 ok, period=0 bad */
    n = with_crc(w, 11); rl = mb_process(&g_app.mb, w, n, r);
    CHECK(rl == 5 && r[1] == 0x90 && g_app.mb.holding[0] == DEF_THRESHOLD);
    /* framing: split bytes with a gap shorter than t3.5 stay one frame */
    mb_t f; mb_init(&f, 17); f.input[0] = 5;
    q[0]=17; q[1]=4; q[2]=0; q[3]=0; q[4]=0; q[5]=1; n = with_crc(q, 6);
    uint32_t t = 100; for (size_t i = 0; i < n; i++) { mb_rx_byte(&f, q[i], t); t += 1; }
    CHECK(mb_poll(&f, t + 2, r) == 0);
    CHECK(mb_poll(&f, t + MB_T35_MS + 1, r) == 7);
}
static void t_dsp(void)
{
    dsp_t d; dsp_init(&d, 250, 3); int starts = 0, ends = 0;
    for (int i = 0; i < 100; i++) { dsp_event_t e = dsp_push(&d, (int16_t)(2048 + (i % 5) - 2)); starts += e == DSP_START; }
    CHECK(starts == 0);                                       /* noise does not trigger */
    for (int i = 0; i < 40; i++) { dsp_event_t e = dsp_push(&d, 2800); starts += e == DSP_START; ends += e == DSP_END; }
    CHECK(starts == 1 && d.peak > 600);
    for (int i = 0; i < 40; i++) { ends += dsp_push(&d, 2048) == DSP_END; }
    CHECK(ends == 1);
    dsp_init(&d, 250, 3); for (int i = 0; i < 30; i++) dsp_push(&d, 2048);
    starts = 0; for (int i = 0; i < 2; i++) starts += dsp_push(&d, 2600) == DSP_START;   /* brief low-energy blip is averaged away */
    for (int i = 0; i < 20; i++) starts += dsp_push(&d, 2048) == DSP_START;
    CHECK(starts == 0);
}
static int ticks;
static void tick_a(uint32_t n) { (void)n; ticks++; }
static void t_sched(void)
{
    sim_reset(); sched_init(0); ticks = 0;
    sched_add("a", tick_a, 10);
    for (uint32_t t = 0; t <= 100; t++) sched_run(t);
    CHECK(ticks == 11);
    sched_run(1000); int before = ticks; sched_run(1001);        /* big stall: no catch-up burst */
    CHECK(ticks == before);
    uint32_t feeds = sim_wdt_feeds(); CHECK(sched_wdt_check(1001) == 1 && sim_wdt_feeds() == feeds + 1);
    CHECK(sched_wdt_check(1200) == 0);                           /* task starved: watchdog not fed */
}
static void run_ms(uint32_t from, uint32_t to) { for (uint32_t t = from; t < to; t++) { sim_set_millis(t); app_step(t); } }
static void t_system(void)
{
    sim_reset(); app_init();
    uint8_t buf[512];
    run_ms(0, 500);
    sim_set_sensor(3000); run_ms(500, 800); sim_set_sensor(2048); run_ms(800, 1500);
    CHECK(g_app.events == 1);
    log_rec_t r[16]; unsigned n = logstore_recent(r, 16); int s = 0, e = 0;
    for (unsigned i = 0; i < n; i++) { s += r[i].type == LOG_IMPACT_START; e += r[i].type == LOG_IMPACT_END; if (r[i].type == LOG_IMPACT_END) CHECK(r[i].val > 800); }
    CHECK(s == 1 && e == 1);
    /* Modbus over the simulated UART: read input regs 2..3 (events, log count) */
    uint8_t q[16] = {MB_SLAVE_ADDR, 4, 0, 2, 0, 2}; size_t qn = with_crc(q, 6);
    for (size_t i = 0; i < qn; i++) app_rx_byte(UART_MODBUS, q[i]);
    run_ms(1500, 1520);
    size_t got = sim_uart_take(UART_MODBUS, buf, sizeof buf);
    CHECK(got == 9 && buf[1] == 4 && buf[4] == 1);              /* events = 1 */
    /* console */
    const char *cmd = "set thr 400\r\nstatus\r\n"; for (const char *p = cmd; *p; p++) app_rx_byte(UART_CONSOLE, (uint8_t)*p);
    run_ms(1520, 1540);
    got = sim_uart_take(UART_CONSOLE, buf, sizeof buf - 1); buf[got] = 0;
    CHECK(strstr((char *)buf, "OK") && strstr((char *)buf, "events=1"));
    CHECK(g_app.dsp.threshold == 400);
    /* reboot keeps the log and its sequence */
    uint32_t seq = logstore_next_seq(); app_init();
    CHECK(logstore_next_seq() == seq + 1);                      /* +1 = boot record */
    CHECK(sim_wdt_feeds() > 0);
}
int main(void)
{
    puts("crc");        t_crc();
    puts("ringbuf");    t_ring();
    puts("logstore");   t_log_basic_wrap();
    puts("logstore power-fail sweep"); t_log_power_fail_sweep();
    puts("modbus");     t_modbus();
    puts("dsp");        t_dsp();
    puts("scheduler");  t_sched();
    puts("system");     t_system();
    printf("\n%d checks, %d failed\n", checks, fails);
    return fails ? 1 : 0;
}
