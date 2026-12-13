#include "app.h"
#include "hal.h"
void hal_board_init(void);
int main(void)
{
    hal_board_init();
    app_init();
    for (;;) app_step(hal_millis());
}
