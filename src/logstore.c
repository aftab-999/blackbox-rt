/*
 * Power-fail-safe circular event log on NOR flash.
 *
 * Record = 16 bytes: seq,ts,type,ch,val,aux + CRC-16 over the first 14 bytes.
 * Flash erases to 0xFF. A record is VALID if its CRC matches, BLANK if all 0xFF,
 * otherwise TORN (interrupted write). Nothing is updated in place. The write
 * cursor and next sequence number are rebuilt from flash on every mount, so no
 * separate index can be corrupted by a reset. The only destructive step is
 * erasing the OLDEST sector when the ring wraps.
 */
#include <string.h>
#include "logstore.h"
#include "hal.h"
#include "crc.h"

typedef enum { SLOT_BLANK, SLOT_VALID, SLOT_TORN } slot_state_t;

static uint32_t g_cursor;    /* next slot to try */
static uint32_t g_next_seq;
static uint32_t g_last_slot; /* slot of newest valid record, or UINT32_MAX */
static bool     g_have_last;

static void put32(uint8_t *p, uint32_t v) { p[0]=(uint8_t)v; p[1]=(uint8_t)(v>>8); p[2]=(uint8_t)(v>>16); p[3]=(uint8_t)(v>>24); }
static uint32_t get32(const uint8_t *p) { return (uint32_t)p[0] | ((uint32_t)p[1]<<8) | ((uint32_t)p[2]<<16) | ((uint32_t)p[3]<<24); }

static void encode(const log_rec_t *r, uint8_t out[LOG_REC_SIZE])
{
    put32(out, r->seq); put32(out + 4, r->ts);
    out[8] = r->type; out[9] = r->ch;
    out[10] = (uint8_t)((uint16_t)r->val); out[11] = (uint8_t)((uint16_t)r->val >> 8);
    out[12] = (uint8_t)r->aux; out[13] = (uint8_t)(r->aux >> 8);
    uint16_t c = crc16_modbus(out, 14);
    out[14] = (uint8_t)c; out[15] = (uint8_t)(c >> 8);
}

static slot_state_t read_slot(uint32_t slot, log_rec_t *r)
{
    uint8_t raw[LOG_REC_SIZE];
    if (hal_flash_read(slot * LOG_REC_SIZE, raw, sizeof raw) != 0) return SLOT_TORN;
    bool blank = true;
    for (unsigned i = 0; i < LOG_REC_SIZE; i++) if (raw[i] != 0xFF) { blank = false; break; }
    if (blank) return SLOT_BLANK;
    uint16_t c = crc16_modbus(raw, 14);
    if (c != (uint16_t)(raw[14] | (raw[15] << 8))) return SLOT_TORN;
    uint32_t seq = get32(raw);
    if (seq == 0 || seq == 0xFFFFFFFFu) return SLOT_TORN;
    if (r) {
        r->seq = seq; r->ts = get32(raw + 4); r->type = raw[8]; r->ch = raw[9];
        r->val = (int16_t)(raw[10] | (raw[11] << 8)); r->aux = (uint16_t)(raw[12] | (raw[13] << 8));
    }
    return SLOT_VALID;
}

static bool sector_blank(uint32_t sector)
{
    for (uint32_t s = 0; s < LOG_SLOTS_PER_SEC; s++)
        if (read_slot(sector * LOG_SLOTS_PER_SEC + s, NULL) != SLOT_BLANK) return false;
    return true;
}

int logstore_mount(void)
{
    uint32_t max_seq = 0, last = 0;
    bool found = false;
    for (uint32_t i = 0; i < LOG_TOTAL_SLOTS; i++) {
        log_rec_t r;
        if (read_slot(i, &r) == SLOT_VALID && (!found || r.seq > max_seq)) {
            max_seq = r.seq; last = i; found = true;
        }
    }
    g_have_last = found;
    g_last_slot = last;
    g_cursor = found ? (last + 1u) % LOG_TOTAL_SLOTS : 0u;
    g_next_seq = found ? max_seq + 1u : 1u;
    return 0;
}

/* Move cursor to a blank slot, erasing the oldest sector when entering one that is dirty. */
static int prepare_cursor(void)
{
    for (uint32_t tries = 0; tries < LOG_TOTAL_SLOTS + LOG_SLOTS_PER_SEC; tries++) {
        if (g_cursor % LOG_SLOTS_PER_SEC == 0) {
            uint32_t sec = g_cursor / LOG_SLOTS_PER_SEC;
            if (!sector_blank(sec) && hal_flash_erase(sec) != 0) return -1;
        }
        if (read_slot(g_cursor, NULL) == SLOT_BLANK) return 0;
        g_cursor = (g_cursor + 1u) % LOG_TOTAL_SLOTS; /* skip torn slot */
    }
    return -1;
}

int logstore_append(uint8_t type, uint8_t ch, int16_t val, uint16_t aux, uint32_t ts)
{
    if (prepare_cursor() != 0) return -1;
    log_rec_t r = { g_next_seq, ts, type, ch, val, aux };
    uint8_t raw[LOG_REC_SIZE], back[LOG_REC_SIZE];
    encode(&r, raw);
    int rc = hal_flash_write(g_cursor * LOG_REC_SIZE, raw, sizeof raw);
    if (rc == 0) rc = hal_flash_read(g_cursor * LOG_REC_SIZE, back, sizeof back);
    if (rc != 0 || memcmp(raw, back, sizeof raw) != 0) {
        g_cursor = (g_cursor + 1u) % LOG_TOTAL_SLOTS; /* never reuse a suspect slot */
        return -1;
    }
    g_last_slot = g_cursor; g_have_last = true;
    g_cursor = (g_cursor + 1u) % LOG_TOTAL_SLOTS;
    g_next_seq++;
    return 0;
}

unsigned logstore_recent(log_rec_t *out, unsigned max)
{
    if (!g_have_last) return 0;
    unsigned n = 0;
    uint32_t slot = g_last_slot, prev_seq = 0xFFFFFFFFu;
    for (uint32_t i = 0; i < LOG_TOTAL_SLOTS && n < max; i++) {
        log_rec_t r;
        if (read_slot(slot, &r) == SLOT_VALID) {
            if (r.seq >= prev_seq) break; /* wrapped into older generation */
            out[n++] = r; prev_seq = r.seq;
        }
        slot = (slot + LOG_TOTAL_SLOTS - 1u) % LOG_TOTAL_SLOTS;
    }
    return n;
}

unsigned logstore_count(void)
{
    unsigned n = 0;
    for (uint32_t i = 0; i < LOG_TOTAL_SLOTS; i++) if (read_slot(i, NULL) == SLOT_VALID) n++;
    return n;
}

uint32_t logstore_next_seq(void) { return g_next_seq; }

int logstore_erase_all(void)
{
    for (uint32_t s = 0; s < LOG_SECTORS; s++) if (hal_flash_erase(s) != 0) return -1;
    return logstore_mount();
}
