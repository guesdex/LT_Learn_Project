#include "n32g430.h"
#include "bsp_wwdg.h"
#include "bsp_config.h"
#include "sys_delay.h"
#include "bsp_usart.h"
#include "bsp_timer.h"
#include "sq52201_iic.h"
#include "battery_detect.h"
#include "led.h"
#include "stdio.h"







int main()
{
	systick_delay_s(2);

#if WWDG_DEBUG
	WWDG_Config(WWDG_PRESCALER_DIV8,0x2710,WWDG_DEBUG_NUM);			// 窗口：10s, 设置：8s
#endif
#if WWDG_DEBUG
	WWDG_Feed(WWDG_DEBUG_NUM);		// 喂狗, 喂狗值小于窗口值，没有防止软件过快作用
#endif

	timer6_init();
	USARTz_Init(9600);
	USARTy_Init(9600);
	led_init();
	printf("INIT_DONE\n");

	while(1)
	{
//		 systick_delay_ms(1000);
	    //    USART_Data_Send(USART2, 0x55);
	    //     systick_delay_ms(1000);
		if(test_count > 10000)
		{
			test_count = 0;
			printf("LED_Blink:%d\n",55);
			led_blue_status = LED_BLINK;
			led_red_status = LED_BLINK;
		}
		led_flash();
	}
}

