#include "n32g45x.h"
#include "_Communicate_with_Panel.h"
#include "USART.h"
#include "Mode_Fun.h"
#include "Timer.h"



u8 Start_flag = 0;
u8 Heat_Cool_flag = 0;              // 制热/制冷状态标志位 0：制冷 1：制热
u8 Ozone_flag = 0;              // 臭氧状态标志位 0：不开启 1：开启
u8 Water_pump_flag = 0;         // 水泵状态标志位 0：不开启 1：开启
u8 Temp_UpDown_flag = 0;        // 温度设置标志位 0：降低 1：升高

char Temp_Set = 0;
u8 Water_Set = 0;


void Receive_with_Panel(void)
{
    if(USART3_rec_flag)
    {
        USART3_rec_flag = 0;

        if(USART3_rec[0] == 0xAA)
        {
            Start_flag = USART3_rec[1];
            Heat_Cool_flag = USART3_rec[2];
            Ozone_flag = USART3_rec[3];
            Water_pump_flag = USART3_rec[4];
            Temp_UpDown_flag = USART3_rec[5];
            Temp_Set = USART3_rec[6];
            Water_Set = USART3_rec[7];
        }
    }
}

void Send_to_Panel(void)
{
    if(Start_flag == 1)
    {
        if(Cmommunicate_with_Panel_time > 99)
        {
            Cmommunicate_with_Panel_time = 0;
            USART_SendData(USART3, 0xAA);
            USART_SendData(USART3, Temp);
            USART_SendData(USART3, WaterFlow);
            USART_SendData(USART3, Temp_Error_Flag);
            USART_SendData(USART3, WaterFlow_Error_Flag);
        }
        // while(USART_GetFlagStatus(USART3, USART_FLAG_TXDE) == RESET);
        // USART_SendData(USART3, 0xAA);
        // while(USART_GetFlagStatus(USART3, USART_FLAG_TXDE) == RESET);
        // USART_SendData(USART3, Temp);
        // while(USART_GetFlagStatus(USART3, USART_FLAG_TXDE) == RESET);
        // USART_SendData(USART3, WaterFlow);
        // while(USART_GetFlagStatus(USART3, USART_FLAG_TXDE) == RESET);
        // USART_SendData(USART3, Temp_Error_Flag);
        // while(USART_GetFlagStatus(USART3, USART_FLAG_TXDE) == RESET);
        // USART_SendData(USART3, WaterFlow_Error_Flag);
    }
}
