#ifndef APP_H
#define APP_H
#include <stdint.h>
#include "modbus.h"
#include "dsp.h"
#include "ringbuf.h"
/* Holding registers */
enum { HR_THRESHOLD = 0, HR_LOG_PERIOD_S = 1, HR_DEBOUNCE = 2 };
/* Input registers */
enum { IR_FILT = 0, IR_DEV, IR_EVENTS, IR_LOG_COUNT, IR_SEQ, IR_UPTIME_S, IR_RX_OVERRUN, IR_ACTIVE, IR_LOG_ERRORS, IR_MB_CRC_ERR };
typedef struct {
    mb_t mb; dsp_t dsp;
    ringbuf_t rx_mb, rx_con;
    uint32_t events, log_errors, last_log_s;
    char line[64]; unsigned line_len;
} app_t;
extern app_t g_app;
void app_init(void);
void app_rx_byte(int ch, uint8_t b);   /* call from UART RX ISR */
void app_step(uint32_t now_ms);        /* call from main loop */
void cli_poll(uint32_t now_ms);
#endif
