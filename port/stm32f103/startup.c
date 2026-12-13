/* Minimal Cortex-M3 startup: vector table (system exceptions + USART1/2), .data copy, .bss clear. */
#include <stdint.h>
extern uint32_t _estack, _sidata, _sdata, _edata, _sbss, _ebss;
int main(void);
void Reset_Handler(void);
void Default_Handler(void) { for (;;) {} }
void SysTick_Handler(void);
void USART1_IRQHandler(void);
void USART2_IRQHandler(void);
typedef void (*isr_t)(void);
__attribute__((section(".isr_vector"), used))
const isr_t vectors[16 + 39] = {
    (isr_t)&_estack, Reset_Handler,
    [2 ... 14] = Default_Handler,
    [15] = SysTick_Handler,
    [16 ... 36] = Default_Handler,
    [16 + 37] = USART1_IRQHandler,
    [16 + 38] = USART2_IRQHandler,
};
void Reset_Handler(void)
{
    for (uint32_t *s = &_sidata, *d = &_sdata; d < &_edata;) *d++ = *s++;
    for (uint32_t *b = &_sbss; b < &_ebss;) *b++ = 0;
    main();
    for (;;) {}
}
