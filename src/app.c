#include <string.h>
#include "app.h"
#include "hal.h"
#include "sched.h"
#include "logstore.h"

app_t g_app;

static bool validate(uint16_t reg, uint16_t v)
{
    switch (reg) {
    case HR_THRESHOLD:  return v >= 20 && v <= 2000;
    case HR_LOG_PERIOD_S: return v >= 1 && v <= 3600;
    case HR_DEBOUNCE:   return v >= 1 && v <= 50;
    default: return false;
    }
}
static void on_write(uint16_t reg, uint16_t v)
{
    if (reg == HR_THRESHOLD) g_app.dsp.threshold = v;
    if (reg == HR_DEBOUNCE) g_app.dsp.debounce = (uint8_t)v;
    logstore_append(LOG_CONFIG, (uint8_t)reg, (int16_t)v, 0, hal_millis());
}

static void task_sample(uint32_t now)
{
    dsp_event_t e = dsp_push(&g_app.dsp, hal_sensor_read());
    if (e == DSP_START) {
        g_app.events++;
        if (logstore_append(LOG_IMPACT_START, 0, g_app.dsp.dev, 0, now)) g_app.log_errors++;
    } else if (e == DSP_END) {
        if (logstore_append(LOG_IMPACT_END, 0, g_app.dsp.peak, 0, now)) g_app.log_errors++;
    }
}
static void task_modbus(uint32_t now)
{
    uint8_t b, resp[MB_MAX_FRAME];
    while (rb_pop(&g_app.rx_mb, &b)) mb_rx_byte(&g_app.mb, b, now);
    size_t n = mb_poll(&g_app.mb, now, resp);
    if (n) hal_uart_write(UART_MODBUS, resp, n);
}
static void task_console(uint32_t now) { cli_poll(now); }
static void task_housekeeping(uint32_t now)
{
    uint32_t s = now / 1000u;
    uint16_t *ir = g_app.mb.input;
    ir[IR_FILT] = (uint16_t)g_app.dsp.filt;  ir[IR_DEV] = (uint16_t)g_app.dsp.dev;
    ir[IR_EVENTS] = (uint16_t)g_app.events;  ir[IR_LOG_COUNT] = (uint16_t)logstore_count();
    ir[IR_SEQ] = (uint16_t)logstore_next_seq(); ir[IR_UPTIME_S] = (uint16_t)s;
    ir[IR_RX_OVERRUN] = (uint16_t)(g_app.rx_mb.overruns + g_app.rx_con.overruns);
    ir[IR_ACTIVE] = g_app.dsp.active; ir[IR_LOG_ERRORS] = (uint16_t)g_app.log_errors;
    ir[IR_MB_CRC_ERR] = (uint16_t)g_app.mb.crc_errors;
    if (s - g_app.last_log_s >= g_app.mb.holding[HR_LOG_PERIOD_S]) {
        g_app.last_log_s = s;
        if (logstore_append(LOG_PERIODIC, 0, g_app.dsp.filt, (uint16_t)g_app.dsp.dev, now)) g_app.log_errors++;
    }
}

void app_init(void)
{
    memset(&g_app, 0, sizeof g_app);
    rb_init(&g_app.rx_mb); rb_init(&g_app.rx_con);
    mb_init(&g_app.mb, MB_SLAVE_ADDR);
    g_app.mb.validate = validate; g_app.mb.on_write = NULL;
    g_app.mb.holding[HR_THRESHOLD] = DEF_THRESHOLD;
    g_app.mb.holding[HR_LOG_PERIOD_S] = DEF_LOG_PERIOD_S;
    g_app.mb.holding[HR_DEBOUNCE] = DEF_DEBOUNCE;
    dsp_init(&g_app.dsp, DEF_THRESHOLD, DEF_DEBOUNCE);
    logstore_mount();
    logstore_append(LOG_BOOT, 0, 0, 0, hal_millis());
    g_app.mb.on_write = on_write;
    sched_init(hal_millis());
    sched_add("sample", task_sample, 10);
    sched_add("modbus", task_modbus, 1);
    sched_add("console", task_console, 5);
    sched_add("house", task_housekeeping, 1000);
}
void app_rx_byte(int ch, uint8_t b) { rb_push(ch == UART_MODBUS ? &g_app.rx_mb : &g_app.rx_con, b); }
void app_step(uint32_t now) { sched_run(now); sched_wdt_check(now); }
