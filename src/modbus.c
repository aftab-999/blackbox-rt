#include <string.h>
#include "modbus.h"
#include "crc.h"

enum { EX_FUNC = 1, EX_ADDR = 2, EX_VALUE = 3 };

void mb_init(mb_t *m, uint8_t addr)
{
    memset(m, 0, sizeof *m);
    m->addr = addr;
}

static size_t finish(uint8_t *resp, size_t n)
{
    uint16_t c = crc16_modbus(resp, n);
    resp[n] = (uint8_t)c;           /* CRC goes out low byte first */
    resp[n + 1] = (uint8_t)(c >> 8);
    return n + 2;
}

static size_t exception(mb_t *m, uint8_t *resp, uint8_t fn, uint8_t code)
{
    m->exceptions++;
    resp[0] = m->addr; resp[1] = (uint8_t)(fn | 0x80u); resp[2] = code;
    return finish(resp, 3);
}

size_t mb_process(mb_t *m, const uint8_t *req, size_t len, uint8_t *resp)
{
    if (len < 4) return 0;
    uint16_t rx_crc = (uint16_t)(req[len - 2] | (req[len - 1] << 8));
    if (crc16_modbus(req, len - 2) != rx_crc) { m->crc_errors++; return 0; }
    uint8_t addr = req[0], fn = req[1];
    if (addr != m->addr && addr != 0) return 0;
    bool broadcast = (addr == 0);
    size_t out = 0;

    switch (fn) {
    case 0x03: case 0x04: {
        if (len != 8) { out = exception(m, resp, fn, EX_VALUE); break; }
        uint16_t start = (uint16_t)((req[2] << 8) | req[3]);
        uint16_t qty   = (uint16_t)((req[4] << 8) | req[5]);
        if (qty < 1 || qty > 125) { out = exception(m, resp, fn, EX_VALUE); break; }
        if ((uint32_t)start + qty > MB_NREG) { out = exception(m, resp, fn, EX_ADDR); break; }
        const uint16_t *src = (fn == 0x03) ? m->holding : m->input;
        resp[0] = m->addr; resp[1] = fn; resp[2] = (uint8_t)(qty * 2);
        for (uint16_t i = 0; i < qty; i++) {
            resp[3 + 2u * i] = (uint8_t)(src[start + i] >> 8);
            resp[4 + 2u * i] = (uint8_t)src[start + i];
        }
        out = finish(resp, 3u + 2u * qty);
        break;
    }
    case 0x06: {
        if (len != 8) { out = exception(m, resp, fn, EX_VALUE); break; }
        uint16_t reg = (uint16_t)((req[2] << 8) | req[3]);
        uint16_t val = (uint16_t)((req[4] << 8) | req[5]);
        if (reg >= MB_NREG) { out = exception(m, resp, fn, EX_ADDR); break; }
        if (m->validate && !m->validate(reg, val)) { out = exception(m, resp, fn, EX_VALUE); break; }
        m->holding[reg] = val;
        if (m->on_write) m->on_write(reg, val);
        memcpy(resp, req, 6);  /* echo */
        out = finish(resp, 6);
        break;
    }
    case 0x10: {
        if (len < 9) { out = exception(m, resp, fn, EX_VALUE); break; }
        uint16_t start = (uint16_t)((req[2] << 8) | req[3]);
        uint16_t qty   = (uint16_t)((req[4] << 8) | req[5]);
        uint8_t  bc    = req[6];
        if (qty < 1 || qty > 123 || bc != qty * 2u || len != 9u + bc) { out = exception(m, resp, fn, EX_VALUE); break; }
        if ((uint32_t)start + qty > MB_NREG) { out = exception(m, resp, fn, EX_ADDR); break; }
        /* validate everything first so a bad value cannot leave a half-applied write */
        bool ok = true;
        for (uint16_t i = 0; i < qty && ok; i++) {
            uint16_t v = (uint16_t)((req[7 + 2u * i] << 8) | req[8 + 2u * i]);
            if (m->validate && !m->validate((uint16_t)(start + i), v)) ok = false;
        }
        if (!ok) { out = exception(m, resp, fn, EX_VALUE); break; }
        for (uint16_t i = 0; i < qty; i++) {
            uint16_t v = (uint16_t)((req[7 + 2u * i] << 8) | req[8 + 2u * i]);
            m->holding[start + i] = v;
            if (m->on_write) m->on_write((uint16_t)(start + i), v);
        }
        memcpy(resp, req, 6);
        out = finish(resp, 6);
        break;
    }
    default:
        out = exception(m, resp, fn, EX_FUNC);
    }
    if (out) m->frames_ok++;
    return broadcast ? 0 : out;
}

void mb_rx_byte(mb_t *m, uint8_t b, uint32_t now_ms)
{
    if (m->flen && now_ms - m->last_byte_ms > MB_T35_MS) m->flen = 0; /* stale partial frame */
    if (m->flen < MB_MAX_FRAME) m->frame[m->flen++] = b;
    m->last_byte_ms = now_ms;
}

size_t mb_poll(mb_t *m, uint32_t now_ms, uint8_t *resp)
{
    if (!m->flen || now_ms - m->last_byte_ms <= MB_T35_MS) return 0;
    size_t n = m->flen;
    m->flen = 0;
    return mb_process(m, m->frame, n, resp);
}
