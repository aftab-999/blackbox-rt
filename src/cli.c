#include <stdio.h>
#include <string.h>
#include <stdlib.h>
#include "app.h"
#include "hal.h"
#include "sched.h"
#include "logstore.h"
#include "crc.h"

static void out(const char *s) { hal_uart_write(UART_CONSOLE, (const uint8_t *)s, strlen(s)); }
static void outf(const char *fmt, unsigned long a, unsigned long b, unsigned long c)
{ char t[96]; snprintf(t, sizeof t, fmt, a, b, c); out(t); }

static void set_hr(unsigned reg, const char *arg)
{
    if (!arg) { out("ERR value\r\n"); return; }
    uint16_t v = (uint16_t)strtoul(arg, NULL, 10);
    uint8_t req[8] = {MB_SLAVE_ADDR, 6, 0, (uint8_t)reg, (uint8_t)(v >> 8), (uint8_t)v}, resp[MB_MAX_FRAME];

    uint16_t c = crc16_modbus(req, 6); req[6] = (uint8_t)c; req[7] = (uint8_t)(c >> 8);
    size_t n = mb_process(&g_app.mb, req, 8, resp);   /* same validation path as the bus */
    out(n && !(resp[1] & 0x80) ? "OK\r\n" : "ERR out of range\r\n");
}

static void run_line(char *l)
{
    char *cmd = strtok(l, " "), *a1 = strtok(NULL, " "), *a2 = strtok(NULL, " ");
    if (!cmd) return;
    if (!strcmp(cmd, "help")) out("status | tasks | dump [n] | set thr|period|debounce <v> | erase\r\n");
    else if (!strcmp(cmd, "status"))
        outf("up=%lus events=%lu log=%lu\r\n", hal_millis() / 1000u, g_app.events, logstore_count());
    else if (!strcmp(cmd, "tasks"))
        for (unsigned i = 0; i < sched_count(); i++) {
            const task_t *t = sched_task(i); char s[80];
            snprintf(s, sizeof s, "%s period=%lu runs=%lu max_late=%lu\r\n", t->name,
                     (unsigned long)t->period_ms, (unsigned long)t->runs, (unsigned long)t->max_lateness);
            out(s);
        }
    else if (!strcmp(cmd, "dump")) {
        unsigned n = a1 ? (unsigned)atoi(a1) : 10; if (n > 32) n = 32;
        log_rec_t r[32]; unsigned k = logstore_recent(r, n);
        for (unsigned i = 0; i < k; i++) {
            char s[80];
            snprintf(s, sizeof s, "#%lu t=%lums type=%u val=%d aux=%u\r\n", (unsigned long)r[i].seq,
                     (unsigned long)r[i].ts, r[i].type, r[i].val, r[i].aux);
            out(s);
        }
    }
    else if (!strcmp(cmd, "set") && a1) {
        if (!strcmp(a1, "thr")) set_hr(HR_THRESHOLD, a2);
        else if (!strcmp(a1, "period")) set_hr(HR_LOG_PERIOD_S, a2);
        else if (!strcmp(a1, "debounce")) set_hr(HR_DEBOUNCE, a2);
        else out("ERR name\r\n");
    }
    else if (!strcmp(cmd, "erase")) out(logstore_erase_all() == 0 ? "OK\r\n" : "ERR flash\r\n");
    else out("ERR unknown (try help)\r\n");
}

void cli_poll(uint32_t now)
{
    (void)now;
    uint8_t b;
    while (rb_pop(&g_app.rx_con, &b)) {
        if (b == '\r' || b == '\n') {
            g_app.line[g_app.line_len] = 0;
            if (g_app.line_len) run_line(g_app.line);
            g_app.line_len = 0;
        } else if (g_app.line_len < sizeof g_app.line - 1) g_app.line[g_app.line_len++] = (char)b;
    }
}
