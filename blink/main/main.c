#include "bm.h"

typedef enum {
    ST_IDLE,         /* button up, waiting for press    */
    ST_PRESS_DEBOUNCE, /* press seen, waiting to confirm */
    ST_HELD,         /* confirmed press, waiting for release */
    ST_REL_DEBOUNCE  /* release seen, waiting to confirm */
} btn_state_t;

#define BTN_PIN     0
#define DEBOUNCE_MS 20

void app_main(void)
{
    bm_output(BM_LED_PIN);
    bm_input(BTN_PIN, true);
    bm_led(0);

    btn_state_t st = ST_IDLE;
    uint32_t t_start = 0;
    int led = 0;

    while (1) {
        int pressed = (bm_read(BTN_PIN) == 0);
        uint32_t now = bm_millis();

        switch (st) {
        case ST_IDLE:
            if (pressed) { t_start = now; st = ST_PRESS_DEBOUNCE; }
            break;
        case ST_PRESS_DEBOUNCE:
            if (!pressed)             st = ST_IDLE;  /* was noise */
            else if (now - t_start >= DEBOUNCE_MS) {
                led = !led;            /* the one action */
                bm_led(led);
                st = ST_HELD;
            }
            break;
        case ST_HELD:
            if (!pressed) { t_start = now; st = ST_REL_DEBOUNCE; }
            break;
        case ST_REL_DEBOUNCE:
            if (pressed)              st = ST_HELD;  /* bounce */
            else if (now - t_start >= DEBOUNCE_MS) st = ST_IDLE;
            break;
        }
        BM_YIELD();
    }
}

