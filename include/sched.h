#ifndef SCHED_H
#define SCHED_H
#include <stdint.h>
#define SCHED_MAX 8u
typedef struct {
    const char *name;
    void (*fn)(uint32_t now_ms);
    uint32_t period_ms, next_due, last_run, max_lateness, runs;
} task_t;
void     sched_init(uint32_t now_ms);
int      sched_add(const char *name, void (*fn)(uint32_t), uint32_t period_ms);
void     sched_run(uint32_t now_ms);          /* run every due task once */
/* Feed the hardware watchdog only if every task has run within 3 periods. */
int      sched_wdt_check(uint32_t now_ms);
const task_t *sched_task(unsigned i);
unsigned sched_count(void);
#endif
