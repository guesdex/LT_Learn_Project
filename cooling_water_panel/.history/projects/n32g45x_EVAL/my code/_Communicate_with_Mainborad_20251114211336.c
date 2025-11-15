#include "N32G45x.h"
#include "_Communicate_with_Mainboard.h"
#include "usart.h"
#include "LED_Key.h"

void _Send_to_Mainboard(void)
{
    while(USART_GetFlagStatus(USART3, USART_FLAG_TXDE) == RESET);
    USART_SendData(USART3, 0xAA);
    while(USART_GetFlagStatus(USART3, USART_FLAG_TXDE) == RESET);
    USART_SendData(USART3, Start_flag);
    while(USART_GetFlagStatus(USART3, USART_FLAG_TXDE) == RESET);
    USART_SendData(USART3, Heat_Cool_flag);
    while(USART_GetFlagStatus(USART3, USART_FLAG_TXDE) == RESET);
    USART_SendData(USART3, Ozone_flag);
    while(USART_GetFlagStatus(USART3, USART_FLAG_TXDE) == RESET);
    USART_SendData(USART3, Water_pump_flag);
    while(USART_GetFlagStatus(USART3, USART_FLAG_TXDE) == RESET);
    USART_SendData(USART3, Temp_UpDown_flag);
    while(USART_GetFlagStatus(USART3, USART_FLAG_TXDE) == RESET);
    USART_SendData(USART3, temp);
    while(USART_GetFlagStatus(USART3, USART_FLAG_TXDE) == RESET);
    USART_SendData(USART3, water);
    while(USART_GetFlagStatus(USART3, USART_FLAG_TXDE) == RESET);
    USART_SendData(USART3, 0X55);
}

