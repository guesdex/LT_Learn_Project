#include "n32g45x.h"
#include "WBR3.h"
#include "mcu_api.h"
#include "wifi.h"

// PA11 和 PB2
void WBR3_Init(void)
{
    RCC_EnableAPB2PeriphClk(RCC_APB2_PERIPH_GPIOA, ENABLE);
    RCC_EnableAPB2PeriphClk(RCC_APB2_PERIPH_GPIOB, ENABLE);

    GPIO_InitType GPIO_InitStructure;
    GPIO_InitStructure.Pin = GPIO_PIN_11;
    GPIO_InitStructure.GPIO_Speed = GPIO_Speed_50MHz;
    GPIO_InitStructure.GPIO_Mode = GPIO_Mode_Out_PP;
    GPIO_InitPeripheral(GPIOA, &GPIO_InitStructure);

    GPIO_InitStructure.Pin = GPIO_PIN_2;
    GPIO_InitStructure.GPIO_Speed = GPIO_Speed_50MHz;
    GPIO_InitStructure.GPIO_Mode = GPIO_Mode_Out_PP;
    GPIO_InitPeripheral(GPIOB, &GPIO_InitStructure);

    GPIO_ResetBits(GPIOA, GPIO_PIN_11);             // 低电平，确保WBR3供电
    GPIO_SetBits(GPIOB, GPIO_PIN_2);                // 高电平，使能WBR3
}

void wifi_mode_switch(void)
{
    static u8 mode = 1;
    if(mode == 1)
    {
        area6(10);
        area7(17);
    }
    else 
    {
        area6(18);
        area7(19);
    }
    mcu_set_wifi_mode(mode);
    mode = !mode;
}

void WiFi_Status_Show(void)
{
    switch (wifi_status)
    {
    case 0x00:
        LED_choice_Show(6, 0);
        LED_choice_Show(7, 0);
        LED_choice_Show(8, 1);
        LED_choice_Show(9, 12);
        break;
    case 0x01:
        LED_choice_Show(6, 1);
        LED_choice_Show(7, 0);
        LED_choice_Show(8, 1);
        LED_choice_Show(9, 12);
        break;
    case 0x02:
        LED_choice_Show(6, 2);
        LED_choice_Show(7, 0);
        LED_choice_Show(8, 1);
        LED_choice_Show(9, 12);
        break;
    case 0x03:
        LED_choice_Show(6, 3);
        LED_choice_Show(7, 0);
        LED_choice_Show(8, 1);
        LED_choice_Show(9, 12);
        break;
    case 0x04:
        LED_choice_Show(6, 4);
        LED_choice_Show(7, 0);
        LED_choice_Show(8, 1);
        LED_choice_Show(9, 12);
        break;
    case 0x05:
        LED_choice_Show(6, 5);
        LED_choice_Show(7, 0);
        LED_choice_Show(8, 1);
        LED_choice_Show(9, 12);
        break;
    default:
        break;
    }
}