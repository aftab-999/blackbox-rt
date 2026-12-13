/* Integer-only impact detector: 8-tap moving average, slow baseline tracking,
 * debounce and hysteresis (end level = 60% of start level). */
#include "dsp.h"
void dsp_init(dsp_t *d, uint16_t threshold, uint8_t debounce)
{
    *d = (dsp_t){0};
    d->threshold = threshold; d->debounce = debounce ? debounce : 1;
}
static int16_t iabs(int32_t v) { return (int16_t)(v < 0 ? -v : v); }
dsp_event_t dsp_push(dsp_t *d, int16_t raw)
{
    d->sum += raw - d->win[d->idx];
    d->win[d->idx] = raw;
    d->idx = (uint8_t)((d->idx + 1u) % DSP_WIN);
    if (d->filled < DSP_WIN) { d->filled++; if (d->filled < DSP_WIN) return DSP_NONE; d->baseline_q6 = (d->sum / (int32_t)DSP_WIN) << 6; }
    d->filt = (int16_t)(d->sum / (int32_t)DSP_WIN);
    d->dev = iabs((int32_t)d->filt - (d->baseline_q6 >> 6));
    if (!d->active) {
        d->baseline_q6 += (((int32_t)d->filt << 6) - d->baseline_q6) >> 6;  /* track drift only when quiet */
        d->over = (d->dev >= (int16_t)d->threshold) ? (uint8_t)(d->over + 1) : 0;
        if (d->over >= d->debounce) { d->active = 1; d->peak = d->dev; d->under = 0; return DSP_START; }
    } else {
        if (d->dev > d->peak) d->peak = d->dev;
        d->under = (d->dev < (int16_t)(d->threshold * 6u / 10u)) ? (uint8_t)(d->under + 1) : 0;
        if (d->under >= d->debounce) { d->active = 0; d->over = 0; return DSP_END; }
    }
    return DSP_NONE;
}
