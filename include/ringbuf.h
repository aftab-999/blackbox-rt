#ifndef RINGBUF_H
#define RINGBUF_H
#include <stdint.h>
#include <stdbool.h>
#define RB_SIZE 256u /* power of two */
/* Single-producer (ISR) / single-consumer (main loop) byte FIFO. No locks needed. */
typedef struct {
    uint8_t buf[RB_SIZE];
    volatile uint16_t head; /* written by producer */
    volatile uint16_t tail; /* written by consumer */
    volatile uint32_t overruns;
} ringbuf_t;
void rb_init(ringbuf_t *r);
bool rb_push(ringbuf_t *r, uint8_t b);   /* false + overrun count when full */
bool rb_pop(ringbuf_t *r, uint8_t *b);
uint16_t rb_count(const ringbuf_t *r);
#endif
