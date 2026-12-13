#ifndef CONFIG_H
#define CONFIG_H
/* Build-time configuration. Values match an STM32F103C8T6 (64 KB flash, 1 KB pages). */
#define LOG_SECTOR_SIZE   1024u   /* one flash page */
#define LOG_SECTORS       8u      /* 8 KB ring = 512 records */
#define LOG_REC_SIZE      16u
#define LOG_SLOTS_PER_SEC (LOG_SECTOR_SIZE / LOG_REC_SIZE)
#define LOG_TOTAL_SLOTS   (LOG_SECTORS * LOG_SLOTS_PER_SEC)

#define MB_NREG           16u
#define MB_SLAVE_ADDR     17u
#define MB_T35_MS         4u      /* inter-frame gap at 9600 baud */
#define MB_MAX_FRAME      256u

#define UART_MODBUS       0
#define UART_CONSOLE      1

#define DEF_THRESHOLD     250u    /* ADC counts above baseline */
#define DEF_DEBOUNCE      3u      /* consecutive samples */
#define DEF_LOG_PERIOD_S  10u
#endif
