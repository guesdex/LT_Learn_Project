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

#define USART1_rec_len 280
#define USART1_send_len 150

#define USART2_rec_len 280
#define USART2_send_len 150

#define USART3_rec_len 280
#define USART3_send_len 150

extern u16 USART1_rec_time;
extern u16 USART1_ZiJie_cnt;
extern u16 USART1_ZiJie_cnt_temp;
extern u8 USART1_rec[USART1_rec_len];
extern u8 USART1_send[USART1_send_len];
extern u8 USART1_rec_flag;

extern u8 USART2_rec_flag;
extern u16 USART2_rec_time;
extern u16 USART2_ZiJie_cnt;
extern u16 USART2_ZiJie_cnt_temp;
extern u8 USART2_rec[USART2_rec_len];
extern u8 USART2_send[USART2_send_len];
extern u8 usart2_irq_flag;

extern u8 USART3_rec_flag;
extern u16 USART3_rec_time;
extern u16 USART3_ZiJie_cnt;
extern u16 USART3_ZiJie_cnt_temp;
extern u8 USART3_rec[USART3_rec_len];
extern u8 USART3_send[USART3_send_len];

void USART1_Init(uint32_t BaudRate);
void USART2_Init(uint32_t BaudRate);
void USART2_data_rec_update(void);
void USART1_SendByte(u8 data);
void USART1_SendString(u8 *str);
void USART1_Test(void);
// u8 Key_get(void);
// void UART2_Fun(void);

#endif
