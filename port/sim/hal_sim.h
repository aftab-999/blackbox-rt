#ifndef HAL_SIM_H
#define HAL_SIM_H
#include <stdint.h>
#include <stddef.h>
void sim_reset(void);                     /* fresh erased flash, time 0 */
void sim_set_millis(uint32_t ms);
void sim_set_sensor(int16_t v);
void sim_power_fail_after(long halfword_ops); /* -1 = never. Counts programmed halfwords and erases */
void sim_power_cycle(void);               /* power returns, flash keeps what was written */
uint32_t sim_erase_count(uint32_t sector);
uint32_t sim_wdt_feeds(void);
size_t sim_uart_take(int ch, uint8_t *out, size_t max);  /* drain bytes the firmware transmitted */
#endif
