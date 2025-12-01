#include "main.h"

void Flash_Usart2_Rec_Update(void)			// 处理USART2接收数据
{
    if(USART2_rec_time > 100000)
    {
        USART2_rec_time = 0;
        if(USART2_ZiJie_cnt > 2000)			// 确保至少接收了2000个字节
        {
			// USART_SendData(USART2, 0x55);
            USART2_ZiJie_cnt_temp = USART2_ZiJie_cnt;
            USART2_rec_flag = 1;
        }
		USART2_ZiJie_cnt = 0;
    }
}

void Flash_Usart2_Rec_Data(void)
{
    u32 t;
    u32 i = 0;
    u32 temp;
    Flash_Usart2_Rec_Update();
    if(USART2_rec_flag == 1)
    {
        for(t=0;t<USART2_ZiJie_cnt_temp;t+=4)
        {		
            temp=(u32)USART2_rec[t+3]<<24;			    
            temp+=(u32)USART2_rec[t+2]<<16;
            temp+=(u32)USART2_rec[t+1]<<8;
            temp+=(u32)(USART2_rec[t]);
            flash_buf[i++]=temp;
        }
        USART2_rec_flag = 0;
    }
}
