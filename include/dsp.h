#ifndef DSP_H
#define DSP_H
#include <stdint.h>
#define DSP_WIN 8u
typedef enum { DSP_NONE = 0, DSP_START, DSP_END } dsp_event_t;
typedef struct {
    int16_t  win[DSP_WIN];
    uint8_t  idx, filled;
    int32_t  sum;
    int32_t  baseline_q6;     /* slow EMA, 6 fractional bits */
    int16_t  filt, dev, peak;
    uint16_t threshold;       /* start level above baseline */
    uint8_t  debounce;        /* consecutive samples needed */
    uint8_t  over, under;
    uint8_t  active;
} dsp_t;
void        dsp_init(dsp_t *d, uint16_t threshold, uint8_t debounce);
dsp_event_t dsp_push(dsp_t *d, int16_t raw);
#endif
