/* STM32F103C8T6 HAL, register level (no vendor library). Clock: default 8 MHz HSI.
 * Status: builds for the target, not run on hardware. See docs/bringup.md.
 * Pins: PA9/PA10 USART1 (Modbus, 9600 8N1); PB0 drives DE and /RE; PA2/PA3 USART2 (console), PA1 ADC1_IN1 (accelerometer). */
#include <stdint.h>
#include "hal.h"
#include "app.h"
#include "config.h"

#define REG(a) (*(volatile uint32_t *)(uintptr_t)(a))
#define RCC_APB2ENR 0x40021018u
#define RCC_APB1ENR 0x4002101Cu
#define GPIOA_CRL   0x40010800u
#define GPIOB_CRL   0x40010C00u
#define GPIOB_BSRR  0x40010C10u
#define GPIOA_CRH   0x40010804u
#define USART1      0x40013800u
#define USART2      0x40004400u
#define ADC1        0x40012400u
#define FLASH_KEYR  0x40022004u
#define FLASH_SR    0x4002200Cu
#define FLASH_CR    0x40022010u
#define FLASH_AR    0x40022014u
#define IWDG_KR     0x40003000u
#define IWDG_PR     0x40003004u
#define IWDG_RLR    0x40003008u
#define STK_CTRL    0xE000E010u
#define STK_LOAD    0xE000E014u
#define STK_VAL     0xE000E018u
#define NVIC_ISER1  0xE000E104u

#define LOG_BASE    0x0800C000u   /* last 16 KB of the 64 KB part; we use 8 KB of it */

static volatile uint32_t g_ms;
void SysTick_Handler(void) { g_ms++; }
uint32_t hal_millis(void) { return g_ms; }

static void usart_init(uint32_t base, uint32_t brr_8mhz)
{
    REG(base + 0x08) = brr_8mhz;                       /* BRR */
    REG(base + 0x0C) = (1u << 13) | (1u << 5) | (1u << 3) | (1u << 2); /* UE, RXNEIE, TE, RE */
}
static void usart_putc(uint32_t base, uint8_t c) { while (!(REG(base) & (1u << 7))) {} REG(base + 0x04) = c; }
void hal_uart_write(int ch, const uint8_t *d, size_t n)
{
    uint32_t b = ch == UART_MODBUS ? USART1 : USART2;
    if (!n) return;
    if (ch == UART_MODBUS) REG(GPIOB_BSRR) = 1u;      /* speak on the bus */
    while (n--) usart_putc(b, *d++);
    if (ch == UART_MODBUS) {
        while (!(REG(b) & (1u << 6))) {}            /* final stop bit left the pin */
        REG(GPIOB_BSRR) = 1u << 16;                /* listen again */
    }
}
void USART1_IRQHandler(void) { if (REG(USART1) & (1u << 5)) app_rx_byte(UART_MODBUS, (uint8_t)REG(USART1 + 0x04)); }
void USART2_IRQHandler(void) { if (REG(USART2) & (1u << 5)) app_rx_byte(UART_CONSOLE, (uint8_t)REG(USART2 + 0x04)); }

int16_t hal_sensor_read(void)
{
    REG(ADC1 + 0x08) |= (1u << 22);                    /* SWSTART */
    uint32_t guard = 100000;
    while (!(REG(ADC1) & (1u << 1)) && --guard) {}     /* EOC */
    return guard ? (int16_t)(REG(ADC1 + 0x4C) & 0x0FFFu) : (int16_t)2048;
}
void hal_wdt_feed(void) { REG(IWDG_KR) = 0xAAAAu; }

static int flash_wait(void)
{ uint32_t g = 2000000; while ((REG(FLASH_SR) & 1u) && --g) {} return g ? 0 : -1; }
static void flash_unlock(void)
{ if (REG(FLASH_CR) & (1u << 7)) { REG(FLASH_KEYR) = 0x45670123u; REG(FLASH_KEYR) = 0xCDEF89ABu; } }

int hal_flash_read(uint32_t off, void *dst, size_t len)
{
    if (off + len > LOG_SECTORS * LOG_SECTOR_SIZE) return -1;
    const volatile uint8_t *p = (const volatile uint8_t *)(uintptr_t)(LOG_BASE + off);
    uint8_t *d = dst; while (len--) *d++ = *p++;
    return 0;
}
int hal_flash_write(uint32_t off, const void *src, size_t len)
{
    if ((off & 1u) || (len & 1u) || off + len > LOG_SECTORS * LOG_SECTOR_SIZE) return -1;
    const uint8_t *s = src; int rc = 0;
    flash_unlock();
    if (flash_wait()) return -1;
    REG(FLASH_CR) |= 1u;                               /* PG */
    for (size_t i = 0; i < len && !rc; i += 2) {
        *(volatile uint16_t *)(uintptr_t)(LOG_BASE + off + i) = (uint16_t)(s[i] | (s[i + 1] << 8));
        rc = flash_wait();
    }
    REG(FLASH_CR) &= ~1u;
    REG(FLASH_CR) |= (1u << 7);                        /* LOCK */
    return rc;
}
int hal_flash_erase(uint32_t sector)
{
    if (sector >= LOG_SECTORS) return -1;
    flash_unlock();
    if (flash_wait()) return -1;
    REG(FLASH_CR) |= (1u << 1);                        /* PER */
    REG(FLASH_AR) = LOG_BASE + sector * LOG_SECTOR_SIZE;
    REG(FLASH_CR) |= (1u << 6);                        /* STRT */
    int rc = flash_wait();
    REG(FLASH_CR) &= ~(1u << 1);
    REG(FLASH_CR) |= (1u << 7);
    return rc;
}

void hal_board_init(void)
{
    REG(RCC_APB2ENR) |= (1u << 2) | (1u << 3) | (1u << 9) | (1u << 14);  /* GPIOA/B, ADC1, USART1 */
    REG(GPIOB_BSRR) = 1u << 16;                     /* PB0 low before output mode */
    REG(GPIOB_CRL) = (REG(GPIOB_CRL) & ~0xFu) | 2u; /* PB0 push-pull 2 MHz */
    REG(RCC_APB1ENR) |= (1u << 17);                           /* USART2 */
    /* PA1 analog (CNF/MODE 0000); PA2 AF push-pull 2 MHz = 0xA; PA3 floating input = 0x4 */
    REG(GPIOA_CRL) = (REG(GPIOA_CRL) & ~0x0000FFF0u) | 0x00004A00u;
    /* PA9 AF PP 0xA, PA10 floating input 0x4 */
    REG(GPIOA_CRH) = (REG(GPIOA_CRH) & ~0x00000FF0u) | 0x000004A0u;
    usart_init(USART1, 833u);                          /* 8 MHz / 9600 = 833.3 */
    usart_init(USART2, 69u);                           /* 8 MHz / 115200 = 69.4 */
    REG(NVIC_ISER1) = (1u << (37 - 32)) | (1u << (38 - 32));  /* USART1, USART2 */
    REG(ADC1 + 0x08) = 1u; for (volatile int i = 0; i < 1000; i++) {}  /* ADON, settle */
    REG(ADC1 + 0x08) |= (1u << 3); while (REG(ADC1 + 0x08) & (1u << 3)) {}   /* reset cal */
    REG(ADC1 + 0x08) |= (1u << 2); while (REG(ADC1 + 0x08) & (1u << 2)) {}   /* calibrate */
    REG(ADC1 + 0x08) |= (7u << 17) | (1u << 20);       /* external trigger = SWSTART */
    REG(ADC1 + 0x10) |= (7u << 3);                     /* ADC channel 1: long sample */
    REG(ADC1 + 0x34) = 1u;                             /* SQR3: channel 1 */
    REG(STK_LOAD) = 8000u - 1u; REG(STK_VAL) = 0; REG(STK_CTRL) = 7u;    /* 1 kHz tick */
    REG(IWDG_KR) = 0x5555u; REG(IWDG_PR) = 4u; REG(IWDG_RLR) = 1250u; /* /64 on 40 kHz = ~2 s */
    REG(IWDG_KR) = 0xCCCCu;
}
