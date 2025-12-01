#ifndef __USART_H
#define __USART_H

#include "n32g45x_usart.h"
#include "n32g45x_rcc.h"


//-----------------------------------//
typedef enum
{
    UART_INT_RX = 0x01,
    UART_INT_TX = 0x02
} Uart_Int_En;


#define USART2_rec_len 128
#define USART2_send_len 150

extern u8 USART2_rec_flag;
extern u16 USART2_rec_time;
extern u16 USART2_ZiJie_cnt;
extern u16 USART2_ZiJie_cnt_temp;
extern u8 USART2_rec[USART2_rec_len];
extern u8 USART2_send[USART2_send_len];


extern u16 Page_Cnt;
extern u16 Page_Cnt_Max;
extern u16 Page_Cnt_Max_Mod;
extern u8 USART2_Receive_ok;

void USART2_Init(uint32_t BaudRate);
void Flash_Usart2_Rec_Data(void);


#endif
