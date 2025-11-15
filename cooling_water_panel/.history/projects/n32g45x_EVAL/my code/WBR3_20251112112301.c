#include "n32g45x.h"
#include "WBR3.h"
#include "mcu_api.h"
#include "wifi.h"
#include "timer.h"
#include "LED_Key.h"


// u8 wifi_mode = 0;
u8 wifi_status = 0xff;   // 0x00 ：samrt配置状态；0x01 ：AP配置状态；0x02：wifi已连接但未连上路由器；
                    // 0x03：wifi已连接并连上路由器；0x04：已连上路由器且连上云端；0x05：低功耗状态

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

// void wifi_mode_switch(void)
// {
//     static u8 mode = 1;
//     if(mode == 1) wifi_mode = 1;
//     else wifi_mode = 0;
//     mcu_set_wifi_mode(mode);
//     mode = !mode;
// }

// void WiFi_LED_Clear()
// {
//     area6(16);
//     area7(16);
// }

// void WiFi_LED_Blink(void)           // wifi 闪烁灯函数，当处于AP配置状态时，实现LED闪烁效果
// {
//     static u8 wifi_status_led_flag = 0;
//     if(wifi_status_led_time > 1000)     // LED 闪烁时间间隔 1s
//     {
//         wifi_status_led_time = 0;
//         // if(wifi_status == 0x00)   // smart 配置状态
//         // {
//         //     if(wifi_status_led_flag == 0)
//         //     {
//         //         wifi_status_led_flag = 1;
//         //         area6(16);
//         //         area7(16);
//         //     }
//         //     else
//         //     {
//         //         wifi_status_led_flag = 0;
//         //         area6(18);
//         //         area7(19);
//         //     }
//         // }
//         // if(wifi_status == 0x01)  // AP 配置状态
//         // {
//         if(wifi_status_led_flag == 0)
//         {
//             wifi_status_led_flag = 1;
//             area6(16);
//             area7(16);
//         }
//         else
//         {
//             wifi_status_led_flag = 0;
//             area6(10);
//             area7(17);
//         }
//     }
// }

// void WiFi_LED_Breath(void)                 // wifi 呼吸灯函数，当wifi已连接并连上路由器时，实现多区域LED呼吸效果
// {
//     static u8 brightness = 0;  
//     static u8 dir = 1;         
//     static u16 update_interval = 20;  
//     static u16 last_update = 0;

//        // 亮度等级更新逻辑（同单区域）
//     if (delay_ms - last_update >= update_interval)
//     {
//         last_update = delay_ms;
//         // 2. 调整亮度等级与渐变方向
//         if (dir == 1)  // 渐亮过程：亮度递增到最大值后切换方向
//         {
//             brightness++;
//             if (brightness >= 10)  // 达到最亮（等级10），切换为渐暗
//             {
//                 brightness = 10;
//                 dir = 0;
//             }
//         }
//         else  // 渐暗过程：亮度递减到最小值后切换方向
//         {
//             brightness--;
//             if (brightness <= 0)  // 达到最暗（等级0），切换为渐亮
//             {
//                 brightness = 0;
//                 dir = 1;
//             }
//         }
//     }

//     // 多区域同步控制
//     if (delay_ms % 20 < (brightness * 2))
//     {
//         // if(wifi_mode)
//         // {
//         //     area6(18);
//         //     area7(19);
//         // }
//         // else if(wifi_mode)
//         // {
//         area6(10);
//         area7(17);
//     }
//     else
//     {
//         area6(16);
//         area7(16);
//     }
// }

void WiFi_LED_Blink(u16 wifi_blink_time)
{
    static u8 wifi_status_led_flag = 0;
    if(wifi_status_led_time > wifi_blink_time)     // LED 闪烁时间间隔      1000 为 1s
    {
        wifi_status_led_time = 0;
        if(wifi_status_led_flag == 0)
        {
            wifi_status_led_flag = 1;
            area2(1);
        }
        else
        {
            wifi_status_led_flag = 0;
            area2(0);
        }
    }
}

void WiFi_LED_Breath(void)
{
    // 静态变量：保持呼吸状态（亮度等级、渐变方向、更新间隔）
    static u8 brightness = 0;  // 亮度等级（0=最暗，10=最亮，等级越多渐变越平滑）
    static u8 dir = 1;         // 渐变方向（1=渐亮，0=渐暗）
    static u16 update_interval = 20;  // 亮度更新间隔（ms，值越小渐变越流畅）
    static u16 last_update = 0;       // 上次亮度更新时间（记录delay_ms值）

    // 1. 检查是否到达亮度更新时间（避免频繁计算）
    if (delay_ms - last_update >= update_interval)
    {
        last_update = delay_ms;  // 更新上次更新时间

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

    // 3. 软件模拟PWM：按当前亮度控制LED亮灭（总周期=20ms，匹配人眼视觉暂留）
    // 亮时间 = 亮度等级 * 2ms，灭时间 = (10-亮度等级) * 2ms
    if (delay_ms % 20 < (brightness * 2))
    {
        area2(1);  // LED点亮
    }
    else
    {
        area2(0);  // LED熄灭
    }
}

void WiFi_LED_Update(void)
{
    if(Wifi_flag == 1)
    {
        WiFi_LED_Breath();
    }
}

void WiFi_Status_Show(u8 wifi_status)
{
    switch (wifi_status)
    {
        case 0x00: break;          // smart 配置状态
        case 0x01: WiFi_LED_Breath(); break;          // AP 配置状态
        case 0x02: WiFi_LED_Blink(500); break;           // wifi已连接但未连上路由器
        case 0x03: WiFi_LED_Blink(1000); break;           // wifi已连接并连上路由器
        case 0x04: area2(1);                        // 已连上路由器且连上云端
            break;
        case 0x05: WiFi_LED_Clear(); break;          // 低功耗状态
        default:
            break;



        // case 0x00: area0(1); break;          // smart 配置状态
        // case 0x01: area1(1) ; break;          // AP 配置状态
        // case 0x02: area2(1); break;                  // wifi已连接但未连上路由器
        // case 0x03: area3(1); break;           // wifi已连接并连上路由器
        // case 0x04: area4(1); break;                                    // 已连上路由器且连上云端
        // case 0x05: area5(1); break;          // 低功耗状态
        // default:
        //     break;            
    }
}