#include "n32g45x.h"
#include "WBR3.h"
#include "mcu_api.h"
#include "wifi.h"
#include "timer.h"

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
    if(mode == 1) wifi_mode = 1;
    else wifi_mode = 0;
    mcu_set_wifi_mode(mode);
    mode = !mode;
}

void WiFi_Status_Led(u8 wifi_status)                 // 多区域呼吸灯函数，实现多区域LED呼吸效果
{
    static u8 brightness = 0;  
    static u8 dir = 1;         
    static u16 update_interval = 20;  
    static u16 last_update = 0;

    static u8 wifi_status_led_flag = 0;

       // 亮度等级更新逻辑（同单区域）
    if (delay_ms - last_update >= update_interval)
    {
        last_update = delay_ms;
        // 2. 调整亮度等级与渐变方向
        if (dir == 1)  // 渐亮过程：亮度递增到最大值后切换方向
        {
            brightness++;
            if (brightness >= 10)  // 达到最亮（等级10），切换为渐暗
            {
                brightness = 10;
                dir = 0;
            }
        }
        else  // 渐暗过程：亮度递减到最小值后切换方向
        {
            brightness--;
            if (brightness <= 0)  // 达到最暗（等级0），切换为渐亮
            {
                brightness = 0;
                dir = 1;
            }
        }
    }

    // 多区域同步控制
    if (delay_ms % 20 < (brightness * 2))
    {
        if(wifi_status == 0x00)
        {
            area6(18);
            area7(19);
        }
        else if(wifi_status == 0x01)
        {
            area6(18);
            area7(19);
        }
    }
    else
    {
        area6(16);
        area7(16);
    }

    //
    if(wifi_status_led_time > 1000)     // LED 闪烁时间间隔 1s
    {
        wifi_status_led_time = 0;
        if(wifi_mode == 0 && wifi_status == 0x02)   // 智能配置状态下，wifi未连接到路由器
        {
            if(wifi_status_led_flag == 0)
            {
                wifi_status_led_flag = 1;
                area6(16);
                area7(16);
            }
            else
            {
                wifi_status_led_flag = 0;
                area6(18);
                area7(19);
            }
        }
        else if(wifi_mode == 1 && wifi_status == 0x02)  // AP模式下，wifi未连接到路由器
        {
            if(wifi_status_led_flag == 0)
            {
                wifi_status_led_flag = 1;
                area6(16);
                area7(16);
            }
            else
            {
                wifi_status_led_flag = 0;
                area6(10);
                area7(17);
            }
        }

    }
    else
    {

    }
    
}

void WiFi_Status_Show(u8 wifi_status)
{
    switch (wifi_status)
    {
        case 0x00: WiFi_Status_Breath(wifi_status); break;
        case 0x01: WiFi_Status_Breath(wifi_status); break;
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