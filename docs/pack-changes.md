# Differences in this pack

The recovered December 4 release is the source. The entire `src`, `include`, `tests`, and `port/sim` trees are untouched. The board-only changes are:

- The STM32 build creates its work folder, links with the no-OS runtime, and uses a bounded console formatter and decimal arguments and token splitting in the STM32 build only (host standard-library calls are unchanged). The resulting target image has no `malloc`, `calloc`, or `realloc` symbol.
- PB0 controls the THVD1450's DE and active-low receiver enable tied together. Transmission starts with PB0 high; after the final stop bit, PB0 goes low again. A resistor keeps receive selected while the STM32 resets.
- The ADC sampling window on PA1 is longer, and the system counter is cleared at initialization.

Verified with Arm GNU 13.3.1 (image linked, not flashed). The recovered host suite passed all 10,270 checks, including 180 modeled power interruptions, both normally and with memory-error checks enabled before the board-only formatter change. The diagram shows a Blue Pill bench version. It is not the earlier EasyEDA PCB or evidence that the board was powered.
