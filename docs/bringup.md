# BlackBox-RT: first bench checks

This pack's circuit is for the Blue Pill hardware port and an analog ADXL335. It is not the EasyEDA prototype design. The STM32 image links; hardware is untested.

1. Install `make`, Arm GNU `arm-none-eabi-gcc` with Newlib and OpenOCD. Run `make test`, then `make stm32`. Only use a genuine STM32F103C8-compatible 64 KB target.
2. With power off, wire by printed pin names. PA1 = accelerometer X. PA9 = THVD1450 D; PA10 = R; PB0 = DE and /RE tied together. PA2 = the 3.3 V USB-UART adapter RX; PA3 = its TX. Join all grounds; leave adapter power pins disconnected. Keep the ST-Link and USB-UART adapters separate. Use one supply for the Blue Pill.
3. Fit the 120-ohm terminator only at a physical cable end. For the pictured two-node link the far end has its own (enable only if not already fitted). Do not connect the bus pins directly to the Blue Pill or a USB-TTL adapter; use a USB-RS-485 adapter. Adapter labels vary: match non-inverting to non-inverting and inverting to inverting. This is a short common-ground bench link, not an isolated industrial installation.
4. Flash with `openocd -f interface/stlink.cfg -f target/stm32f1x.cfg -c "program build/blackbox.elf verify reset exit"`. This is a first bring-up test, not proof. Programming and mass erase may destroy old records; back them up first.
5. Open the console at 115200 8N1. Enter `status`, tap the sensor and run `dump 5`. At 9600 8N1, ask Modbus address 17 for input registers 0 through 9 (function 04). Check that the bus driver returns to receive after the last bit of its reply.
6. On a sacrificial setup, confirm log recovery and check the real watchdog with a deliberate software stall. The simulator tests partial writes and erases; the real brownout behaviour, flash timing, and line signalling still need bench work. Change `DEF_THRESHOLD` first and compare results in the test and on the bench.
