#ifndef LOGSTORE_H
#define LOGSTORE_H
#include <stdint.h>
#include <stdbool.h>
#include "config.h"
enum { LOG_PERIODIC = 1, LOG_IMPACT_START = 2, LOG_IMPACT_END = 3, LOG_BOOT = 4, LOG_CONFIG = 5 };
typedef struct {
    uint32_t seq;   /* monotonically increasing, never 0 */
    uint32_t ts;    /* ms since boot */
    uint8_t  type;
    uint8_t  ch;
    int16_t  val;
    uint16_t aux;
} log_rec_t;
int      logstore_mount(void);                          /* scan, recover cursor */
int      logstore_append(uint8_t type, uint8_t ch, int16_t val, uint16_t aux, uint32_t ts);
/* Newest-first copy of up to max records. Returns number copied. */
unsigned logstore_recent(log_rec_t *out, unsigned max);
unsigned logstore_count(void);                          /* valid records in flash */
uint32_t logstore_next_seq(void);
int      logstore_erase_all(void);
#endif
