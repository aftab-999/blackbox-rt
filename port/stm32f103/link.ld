ENTRY(Reset_Handler)
_estack = 0x20005000;                       /* 20 KB RAM */
MEMORY { FLASH (rx) : ORIGIN = 0x08000000, LENGTH = 48K   /* last 16 KB reserved for the log */
         RAM (rwx)  : ORIGIN = 0x20000000, LENGTH = 20K }
SECTIONS {
  .isr_vector : { KEEP(*(.isr_vector)) } > FLASH
  .text : { *(.text*) *(.rodata*) . = ALIGN(4); } > FLASH
  _sidata = LOADADDR(.data);
  .data : { _sdata = .; *(.data*) . = ALIGN(4); _edata = .; } > RAM AT > FLASH
  .bss  : { _sbss = .; *(.bss*) *(COMMON) . = ALIGN(4); _ebss = .; } > RAM
  PROVIDE(end = _ebss);
}
