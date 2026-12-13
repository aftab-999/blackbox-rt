/* Host simulation of the HAL, including NOR flash semantics and power-loss injection. */
#include <string.h>
#include "hal.h"
#include "hal_sim.h"
#include "config.h"

static uint8_t  flash[LOG_SECTORS * LOG_SECTOR_SIZE];
static uint32_t erases[LOG_SECTORS];
static uint32_t now_ms, wdt;
static int16_t  sensor;
static long     budget = -1;
static int      dead;           /* power is off */
static uint8_t  tx[2][4096];
static size_t   txn[2];

void sim_reset(void) { memset(flash, 0xFF, sizeof flash); memset(erases, 0, sizeof erases); now_ms = wdt = 0; sensor = 2048; budget = -1; dead = 0; txn[0] = txn[1] = 0; }
void sim_set_millis(uint32_t ms) { now_ms = ms; }
void sim_set_sensor(int16_t v) { sensor = v; }
void sim_power_fail_after(long n) { budget = n; }
void sim_power_cycle(void) { dead = 0; budget = -1; }
uint32_t sim_erase_count(uint32_t s) { return erases[s]; }
uint32_t sim_wdt_feeds(void) { return wdt; }
size_t sim_uart_take(int ch, uint8_t *out, size_t max)
{ size_t n = txn[ch] < max ? txn[ch] : max; memcpy(out, tx[ch], n); txn[ch] = 0; return n; }

static int spend(void) { if (dead) return 0; if (budget == 0) { dead = 1; return 0; } if (budget > 0) budget--; return 1; }

uint32_t hal_millis(void) { return now_ms; }
int16_t hal_sensor_read(void) { return sensor; }
void hal_wdt_feed(void) { wdt++; }
void hal_uart_write(int ch, const uint8_t *d, size_t len)
{ for (size_t i = 0; i < len && txn[ch] < sizeof tx[ch]; i++) tx[ch][txn[ch]++] = d[i]; }

int hal_flash_read(uint32_t off, void *dst, size_t len)
{
    if (dead || off + len > sizeof flash) return -1;
    memcpy(dst, flash + off, len); return 0;
}
int hal_flash_write(uint32_t off, const void *src, size_t len)
{
    if (dead || (off & 1u) || (len & 1u) || off + len > sizeof flash) return -1;
    const uint8_t *s = src;
    for (size_t i = 0; i < len; i += 2) {
        if (!spend()) return -1;                 /* power lost between halfwords: torn record */
        flash[off + i] &= s[i]; flash[off + i + 1] &= s[i + 1]; /* NOR: can only clear bits */
    }
    return 0;
}
int hal_flash_erase(uint32_t sector)
{
    if (dead || sector >= LOG_SECTORS) return -1;
    uint8_t *p = flash + sector * LOG_SECTOR_SIZE;
    for (size_t i = 0; i < LOG_SECTOR_SIZE; i += 64) {   /* erase proceeds in chunks; power can drop midway */
        if (!spend()) return -1;
        memset(p + i, 0xFF, 64);
    }
    erases[sector]++;
    return 0;
}
