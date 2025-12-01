#include "N32G45x.h"
#include "_Communicate_with_Mainboard.h"
#include "usart.h"
#include "LED_Key.h"

u8 Temp_Index = 0;           // 温度表索引值，实际温度需要-40
u8 WaterFlow = 0;
u8 Temp_Error_Flag = 0;  // 温度异常标志位
u8 WaterFlow_Error_Flag = 0;  // 水流异常标志位

void Receive_with_Panel(void)
{
    if(USART3_rec_flag)
    {
        USART3_rec_flag = 0;

        if(USART3_rec[0] == 0xAA)
        {
            Temp_Index = USART3_rec[1];
            WaterFlow = USART3_rec[2];
            Temp_Error_Flag = USART3_rec[3];
            WaterFlow_Error_Flag = USART3_rec[4];
        }
    }
}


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
    USART_SendData(USART3, Temp_Set);
    while(USART_GetFlagStatus(USART3, USART_FLAG_TXDE) == RESET);
    USART_SendData(USART3, Water_Set);
}

