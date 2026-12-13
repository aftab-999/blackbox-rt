#include "ringbuf.h"
void rb_init(ringbuf_t *r) { r->head = r->tail = 0; r->overruns = 0; }
uint16_t rb_count(const ringbuf_t *r) { return (uint16_t)((r->head - r->tail) & (RB_SIZE - 1u)); }
bool rb_push(ringbuf_t *r, uint8_t b)
{
    uint16_t next = (uint16_t)((r->head + 1u) & (RB_SIZE - 1u));
    if (next == r->tail) { r->overruns++; return false; }
    r->buf[r->head] = b;
    r->head = next;
    return true;
}
bool rb_pop(ringbuf_t *r, uint8_t *b)
{
    if (r->head == r->tail) return false;
    *b = r->buf[r->tail];
    r->tail = (uint16_t)((r->tail + 1u) & (RB_SIZE - 1u));
    return true;
}
