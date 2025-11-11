#include "n32g45x.h"
#include "main.h"
#include "delay.h"
#include "TM1629A.h"
#include "USART.h"
#include "Timer.h"
#include "LED_Key.h"
#include "Buzzer.h"
#include "WBR3.h"
#include "mcu_api.h"
#include "wifi.h"


u8 wifi_status = 0xff;   // 0x00 ：samrt配置状态；0x01 ：AP配置状态；0x02：wifi已连接但未连上路由器；
                    // 0x03：wifi已连接并连上路由器；0x04：已连上路由器且连上云端；0x05：低功耗状态
extern u8 wifi_mode = 0;


int main()
{
    u8 key_value = 0;
    u8 key_status = 0;
    KEY_Info key_info;

    USART2_Init(115200);
    USART1_Init(9600);

    TM1629A_GPIO_Init();
    Timer6_Init();
    Buzzer_Init();
    WBR3_Init();


    RCC_EnableAPB1PeriphClk(RCC_APB1_PERIPH_WWDG, ENABLE);          // 使能WWDG时钟
    WWDG_SetPrescalerDiv(WWDG_PRESCALER_DIV8);                 // 设置预分频系数为8
    WWDG_SetWValue(127);                        // 设置窗口值为127（最大窗口值）
    WWDG_Enable(127);                   // 使能WWDG，窗口值为127            最长喂狗间隔 = (4096 × 预分频系数 × (127 - 64)) / PCLK频率

    FLASH_Unlock();             // 解锁FLASH编程擦除控制器

    LED_EN(1);
    TM1629A_Init(1);
    
    wifi_protocol_init();

    area0(1);
    while (1)
    {
        UART2_data_rec_update();
        key_info = Key_get();
        wifi_uart_service();
        wifi_status = mcu_get_wifi_work_state();

        key_value = key_info.key_data;
        key_status = key_info.key_status;
//				USART_SendData(USART2, 0x55);
        LED_Key_Fun(key_value, key_status);
        TM1629A_Send_All_Data();
    }
}


