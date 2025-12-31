#include "n32g430.h"
#include "led.h"
#include "bsp_timer.h"



led_status_e led_blue_status = LED_OFF;
led_status_e led_red_status = LED_OFF;


void led_init(void)
{
    GPIO_InitType GPIO_InitStructure;
    
    RCC_AHB_Peripheral_Clock_Enable(RCC_AHB_PERIPH_GPIOA);

        /* Assign default value to GPIO_InitStructure structure */
    GPIO_Structure_Initialize(&GPIO_InitStructure);

    /* Select the GPIO pin to control */
    GPIO_InitStructure.Pin          = LED_BLUE_PIN | LED_RED_PIN;
    /* Set pin mode to general push-pull output */
    GPIO_InitStructure.GPIO_Mode    = GPIO_MODE_OUT_PP;
    /* Set the pin drive current to 4MA*/
    GPIO_InitStructure.GPIO_Current = GPIO_DS_4MA;
    /* Initialize GPIO */
    GPIO_Peripheral_Initialize(GPIOA, &GPIO_InitStructure);

    GPIO_Pins_Reset(GPIOA,LED_BLUE_PIN);
    GPIO_Pins_Reset(GPIOA,LED_RED_PIN);
}

void led_blue_blink(void)
{
    if(led_sw)
    GPIO_Pins_Set(GPIOA,LED_BLUE_PIN);
    else
    GPIO_Pins_Reset(GPIOA,LED_BLUE_PIN);
}



void led_red_blink(void)
{
    if(led_sw)
    GPIO_Pins_Set(GPIOA,LED_RED_PIN);
    else
    GPIO_Pins_Reset(GPIOA,LED_RED_PIN);
}



void led_flash(void)
{
    switch(led_blue_status)
    {
        case LED_ON:
            GPIO_Pins_Set(GPIOA,LED_BLUE_PIN);
            break;
        case LED_OFF:
            GPIO_Pins_Reset(GPIOA,LED_BLUE_PIN);
            break;
        case LED_BLINK:
            led_blue_blink();
            break;
    }
    switch(led_red_status)
    {
        case LED_ON:
            GPIO_Pins_Set(GPIOA,LED_RED_PIN);
            break;
        case LED_OFF:
            GPIO_Pins_Reset(GPIOA,LED_RED_PIN);
            break;
        case LED_BLINK:
            led_red_blink();
            break;
    }
}
