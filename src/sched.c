#include "sched.h"
#include "hal.h"
static task_t g_tasks[SCHED_MAX];
static unsigned g_n;
void sched_init(uint32_t now) { (void)now; g_n = 0; }
int sched_add(const char *name, void (*fn)(uint32_t), uint32_t period)
{
    if (g_n >= SCHED_MAX || !fn || !period) return -1;
    g_tasks[g_n++] = (task_t){ name, fn, period, 0, 0, 0, 0 };
    return 0;
}
void sched_run(uint32_t now)
{
    for (unsigned i = 0; i < g_n; i++) {
        task_t *t = &g_tasks[i];
        if ((int32_t)(now - t->next_due) < 0) continue;
        uint32_t late = now - t->next_due;
        if (late > t->max_lateness) t->max_lateness = late;
        t->fn(now);
        t->last_run = now; t->runs++;
        t->next_due += t->period_ms;
        if ((int32_t)(now - t->next_due) >= 0) t->next_due = now + t->period_ms; /* overrun: resync, don't burst */
    }
}
int sched_wdt_check(uint32_t now)
{
    for (unsigned i = 0; i < g_n; i++) {
        const task_t *t = &g_tasks[i];
        if (t->runs == 0 ? now > 3u * t->period_ms + 50u : now - t->last_run > 3u * t->period_ms) return 0;
    }
    hal_wdt_feed();
    return 1;
}
const task_t *sched_task(unsigned i) { return i < g_n ? &g_tasks[i] : 0; }
unsigned sched_count(void) { return g_n; }
