#ifndef HAL_H
#define HAL_H
#include <stdint.h>
#include <stddef.h>
/* Hardware abstraction. Implemented by port/sim (host tests) and port/stm32f103. */
uint32_t hal_millis(void);
void     hal_uart_write(int ch, const uint8_t *data, size_t len);
int16_t  hal_sensor_read(void);                 /* raw ADC counts, 0..4095 */
void     hal_wdt_feed(void);
/* Flash log region. Offsets are relative to the start of the region.
 * Programming can only clear bits (1 -> 0), like real NOR flash. Writes are
 * halfword (2 byte) granular. Return 0 on success, -1 on failure. */
int hal_flash_read(uint32_t off, void *dst, size_t len);
int hal_flash_write(uint32_t off, const void *src, size_t len);
int hal_flash_erase(uint32_t sector);
#endif
