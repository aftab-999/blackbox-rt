CC      ?= gcc
CFLAGS  ?= -std=c11 -Wall -Wextra -Wshadow -Wconversion -Werror -O1 -g -Iinclude -Iport/sim
CORE    := src/crc.c src/ringbuf.c src/logstore.c src/modbus.c src/dsp.c src/sched.c src/app.c src/cli.c
SIM     := port/sim/hal_sim.c

.PHONY: test asan clean stm32
test: build/tests
	./build/tests
build/tests: $(CORE) $(SIM) tests/test_main.c include/*.h
	@mkdir -p build
	$(CC) $(CFLAGS) $(CORE) $(SIM) tests/test_main.c -o $@
asan:
	@mkdir -p build
	$(CC) $(CFLAGS) -fsanitize=address,undefined -fno-sanitize-recover=all $(CORE) $(SIM) tests/test_main.c -o build/tests_asan
	./build/tests_asan
# Cross build for STM32F103C8 (Arm GNU toolchain)
stm32:
	@mkdir -p build
	arm-none-eabi-gcc -mcpu=cortex-m3 -mthumb -Os -ffunction-sections -fdata-sections -std=gnu11 -Wall -Wextra \
	  -Iinclude -Dsnprintf=bb_snprintf -Dstrtoul=bb_strtoul -Datoi=bb_atoi -Dstrtok=bb_strtok $(CORE) port/stm32f103/console_format.c port/stm32f103/hal_stm32.c port/stm32f103/startup.c port/stm32f103/main.c \
	  -T port/stm32f103/link.ld -Wl,--gc-sections -nostartfiles --specs=nano.specs --specs=nosys.specs -o build/blackbox.elf
	arm-none-eabi-size build/blackbox.elf
clean:
	rm -rf build
