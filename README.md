# BlackBox-RT

Fault-tolerant sensor-node firmware for STM32F103 (Cortex-M3), written in C11 with no vendor library.
It samples an accelerometer, detects impact events, logs them to flash so the log survives power loss, and exposes live data and configuration over **Modbus RTU** and a **UART console**.

The core logic is hardware independent and is tested on a PC, including a flash simulator that cuts power at every point of a write or erase.

## Why it exists
Embedded jobs at product companies ask about the same things: reliable storage, industrial protocols, scheduling, watchdogs and tests. This project shows each one working, with tests that prove it.

## Architecture
```
 ADC / UART ISRs                    main loop (cooperative scheduler)
 ---------------                    ---------------------------------
 USART1 RX -> ringbuf --> task modbus (1 ms)   --> mb_poll -> mb_process -> UART1 TX
 USART2 RX -> ringbuf --> task console (5 ms)  --> CLI -> same validation path as Modbus
 ADC       ------------> task sample (10 ms)   --> dsp (filter, debounce, hysteresis) -> logstore
                          task house (1 s)     --> input registers, periodic log record
                          sched_wdt_check()    --> feeds IWDG only if every task ran on time
                  logstore: CRC-protected 16-byte records in a wear-levelled flash ring
                  hal.h: the only hardware boundary (port/sim for tests, port/stm32f103 for the chip)
```

| Module | What it does |
|---|---|
| `logstore` | Circular event log on NOR flash. No index to corrupt: cursor and sequence number are rebuilt by scanning on boot. Torn records are detected by CRC and skipped. Only the oldest sector is erased, so wear is even. |
| `modbus` | RTU slave: functions 0x03, 0x04, 0x06, 0x10, exception codes 01/02/03, CRC check, t3.5 framing, broadcast handling. A multi-register write is validated fully before any register changes. |
| `dsp` | Integer-only 8-tap moving average, slow baseline tracking, debounce and hysteresis impact detector. |
| `sched` | Cooperative periodic scheduler with lateness tracking. Overruns resync instead of bursting. Watchdog is fed only when all tasks are healthy. |
| `ringbuf` | Lock-free single-producer single-consumer FIFO for ISR to main-loop data. |
| `cli` | Console: `status`, `tasks`, `dump [n]`, `set thr|period|debounce <v>`, `erase`. |

## Modbus map (slave address 17, 9600 8N1)
Input registers (0x04): 0 filtered value, 1 deviation, 2 event count, 3 records in flash, 4 next sequence, 5 uptime s, 6 RX overruns, 7 event active, 8 log errors, 9 Modbus CRC errors.
Holding registers (0x03/0x06/0x10): 0 threshold (20-2000), 1 log period s (1-3600), 2 debounce samples (1-50). Out-of-range writes return exception 03.

## Build and test (PC)
```
make test     # 10,270 checks, includes 180 power-failure cases
make asan     # same suite under AddressSanitizer + UBSan
```
Warnings are errors (`-Wall -Wextra -Wshadow -Wconversion -Werror`).

## Test highlights
* CRC against the published Modbus vector and the CRC-16/MODBUS check value.
* Log wrap-around over 3+ full ring cycles, strict ordering, even erase counts (difference at most 1).
* **Power-fail sweep:** power is cut after every possible number of halfword programs and erase chunks, with the cursor mid-sector and with a forced sector erase. After each cut the log must mount, stay strictly ordered, keep every acknowledged record, never contain a record newer than the one attempted, and accept the next write.
* Modbus: exceptions, bad CRC (silent), wrong address, broadcast, all-or-nothing block write, frame assembly with t3.5 timing.
* End-to-end: simulated impact is detected, logged, read back over Modbus and over the console, and survives a reboot.

## STM32 port (status: not yet run on hardware)
`port/stm32f103/` has register-level drivers (USART1/2, ADC1, flash programming, IWDG, SysTick), startup code and a linker script. Built and linked using Arm GNU 13.3.1 with `make stm32`; not flashed or bench-tested. This pack adds the PB0 transmit/listen control for a 3.3 V THVD1450 and a longer ADC sampling window. `docs/bringup.md` walks through a first bench check. The supplied drawing is a Blue Pill bench variant, not the EasyEDA board layout.

## Design decisions
* Append-only log with scan-on-boot recovery instead of a stored write pointer: no structure to corrupt on reset.
* Read-back verify after each write; a suspect slot is never reused.
* The console writes settings through the same Modbus validator, so there is one set of rules.
* No dynamic allocation, no recursion, fixed-size buffers everywhere.

## Board files

`pcb/p1.sch` and `pcb/p1.brd` are the Eagle 9.6 XML schematic and the routed four-layer board: 59 parts,
35 nets, all closed, with a GND pour on both outer layers and a 3V3 plane. `pcb/p1_gerbers.zip` is the
fabrication set and `pcb/p1_copper_top.png` is a render of the top copper. `schematic/` has the same
schematic as an A3 vector PDF and a 300 dpi PNG, and `docs/circuit.pdf` is the bench sheet.

The board has never been fabricated. The Eagle files have not been opened in Eagle, KiCad or EasyEDA,
so no claim is made that they import anywhere; the Gerbers are the fab data.

## Limits

- Never flashed, never powered, never measured. The target image links with Arm GNU 13.3.1, and no board has run it.
- A 16-bit CRC means a corrupted record passes with probability about 1 in 65,536. Fine for a logger, not for safety-critical data.
- One logger instance, no RTOS: tasks must be short. A FreeRTOS port is a natural next step.
- Flash timing and ADC accuracy are untested until hardware bring-up.
