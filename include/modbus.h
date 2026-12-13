#ifndef MODBUS_H
#define MODBUS_H
#include <stdint.h>
#include <stddef.h>
#include <stdbool.h>
#include "config.h"
#include "ringbuf.h"
typedef struct mb {
    uint8_t  addr;
    uint16_t input[MB_NREG];    /* read-only, function 0x04 */
    uint16_t holding[MB_NREG];  /* read/write, functions 0x03 0x06 0x10 */
    bool   (*validate)(uint16_t reg, uint16_t val);   /* NULL = accept all */
    void   (*on_write)(uint16_t reg, uint16_t val);   /* called after a good write */
    /* RTU framing state */
    uint8_t  frame[MB_MAX_FRAME];
    size_t   flen;
    uint32_t last_byte_ms;
    uint32_t crc_errors, frames_ok, exceptions;
} mb_t;
void   mb_init(mb_t *m, uint8_t addr);
/* Pure request -> response. Returns response length, 0 for no reply
 * (bad CRC, wrong address, broadcast). resp must hold MB_MAX_FRAME bytes. */
size_t mb_process(mb_t *m, const uint8_t *req, size_t len, uint8_t *resp);
/* RTU framing: feed bytes, poll with time. A frame ends after MB_T35_MS of silence. */
void   mb_rx_byte(mb_t *m, uint8_t b, uint32_t now_ms);
size_t mb_poll(mb_t *m, uint32_t now_ms, uint8_t *resp);
#endif
