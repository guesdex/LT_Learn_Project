#include "N32G45x.h"
#include "_Communicate_with_Mainboard.h"
#include "usart.h"

void _Send_to_Mainboard(u8 key_value, u8 key_status, char temp)
{
    USART_SendData(USART3, 0xAA);
    USART_SendData(USART3, 0x55);
    USART_SendData(USART3, key_value);
    USART_SendData(USART3, key_status);
    USART_SendData(USART3, temp);
}