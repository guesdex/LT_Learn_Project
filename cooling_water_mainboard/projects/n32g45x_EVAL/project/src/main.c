#include "main.h"



int main()
{
    // systick_delay_ms(1000);
    SCB->VTOR = FLASH_BASE | 0x10000;
    USART2_Init(115200);
    USART3_Init(115200);
//    Buzzer_Init();
    Timer6_Init();
    
    NTC_Init();
    Relay_Init();
    WaterFlow_GPIO_Init();

//    RCC_EnableAPB1PeriphClk(RCC_APB1_PERIPH_WWDG, ENABLE);          // 使能WWDG时钟
//    WWDG_SetPrescalerDiv(WWDG_PRESCALER_DIV8);                 // 设置预分频系数为8
//    WWDG_SetWValue(127);                        // 设置窗口值为127（最大窗口值）
//    WWDG_Enable(127);                   // 使能WWDG，窗口值为127            最长喂狗间隔 = (4096 × 预分频系数 × (127 - 64)) / PCLK频率

    FLASH_Unlock();             // 解锁FLASH编程擦除控制器

    Compressor.Close_time = 180000;
    while(1)
    {
        USART3_data_rec_update();
        Receive_with_Panel();
        Start_Run();


        if(Buzzer_time > 1000)
        {
            Buzzer_time = 0;
            Send_to_Panel();
        }
        // if(Ozone_flag == 1)
        // {
        //     Ozone_ON();
        // }
        // else
        // {
        //     Ozone_OFF();
        // }
        // if(Water_pump_flag == 1)
        // {
        //     Buzzer_On();
        //     AirValve_ON();
        // }
        // else
        // {
        //     Buzzer_Off();
        //     AirValve_OFF();
        // }
    }

}
