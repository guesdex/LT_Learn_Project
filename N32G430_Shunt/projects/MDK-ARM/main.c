#include "n32g430.h"
#include "sys_delay.h"
#include "bsp_usart.h"
#include "bsp_timer.h"
#include "My_IIC.h"
#include "CV_Detection.h"


int main()
{
	USARTz_Init(9600);
	USARTy_Init(9600);
    USART_Data_Send(USART1, 0xaa);
    while(1)
    {
        USART_Data_Send(USART2, 0x28);
       systick_delay_ms(1000);
//        USART_Data_Send(USART2, 0x55);
//               systick_delay_ms(1000);
    }
}

