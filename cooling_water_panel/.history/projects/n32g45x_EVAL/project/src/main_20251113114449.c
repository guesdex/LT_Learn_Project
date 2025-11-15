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


int main()
{
    u8 key_value = 0;
    u8 key_status = 0;
    KEY_Info key_info;

    USART1_Init(9600);
    USART2_Init(115200);
    // USART3_Init(115200);
    

    TM1629A_GPIO_Init();
    Timer6_Init();
    // Buzzer_Init();
    WBR3_Init();


//    RCC_EnableAPB1PeriphClk(RCC_APB1_PERIPH_WWDG, ENABLE);          // 使能WWDG时钟
//    WWDG_SetPrescalerDiv(WWDG_PRESCALER_DIV8);                 // 设置预分频系数为8
//    WWDG_SetWValue(127);                        // 设置窗口值为127（最大窗口值）
//    WWDG_Enable(127);                   // 使能WWDG，窗口值为127            最长喂狗间隔 = (4096 × 预分频系数 × (127 - 64)) / PCLK频率

    FLASH_Unlock();             // 解锁FLASH编程擦除控制器

    LED_EN(1);
    TM1629A_Init(1);
    
    wifi_protocol_init();

    area5(1);
    // 计数器用于周期性测试
    u32 test_counter = 0;
    
    while (1)
    {        
        USART2_data_rec_update();
        key_info = Key_get();
        
        // 周期性调用测试函数（约每100ms一次）
        if(test_counter++ > 10000)
        {            
            USART1_Test();
            test_counter = 0;
        }
        else if(test_counter % 1000 == 0)
        {            
            // 定期发送单个字符测试
            USART_SendData(USART1, 0x50);
        }
        
        if(Wifi_flag == 1) wifi_uart_service();

        key_value = key_info.key_data;
        key_status = key_info.key_status;
//				USART_SendData(USART2, 0x55);
        Key_Fun(key_value, key_status);

//			USART_SendData(USART2, wifi_status);

        TM1629A_Send_All_Data();
    }
}


