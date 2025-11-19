#include "n32g45x.h"
#include "usart.h"
#include "Relay.h"
#include "delay.h"
#include "Timer.h"
#include "NTC.h"
#include "Mode_Fun.h"
#include "_Communicate_with_Panel.h"
#include "Buzzer.h"

u8 Relay_flag = 0;

int main()
{
    USART2_Init(115200);
    USART3_Init(115200);

    Timer6_Init();
    Buzzer_Init();

    Relay_Init();

    RCC_EnableAPB1PeriphClk(RCC_APB1_PERIPH_WWDG, ENABLE);          // 使能WWDG时钟
    WWDG_SetPrescalerDiv(WWDG_PRESCALER_DIV8);                 // 设置预分频系数为8
    WWDG_SetWValue(127);                        // 设置窗口值为127（最大窗口值）
    WWDG_Enable(127);                   // 使能WWDG，窗口值为127            最长喂狗间隔 = (4096 × 预分频系数 × (127 - 64)) / PCLK频率

    FLASH_Unlock();             // 解锁FLASH编程擦除控制器

    while(1)
    {
       USART3_data_rec_update();
       Receive_with_Panel();
       Run_Fun();
       if(Ozone_flag == 1)
       {
           GPIO_SetBits(GPIOA, GPIO_PIN_15);
       }
       else
       {
           GPIO_ResetBits(GPIOA, GPIO_PIN_15);
       }
    }

}
