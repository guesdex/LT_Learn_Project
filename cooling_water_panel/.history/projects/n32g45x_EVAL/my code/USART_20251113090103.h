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

#define UART1_rec_len 280
#define UART1_send_len 150

#define UART2_rec_len 280
#define UART2_send_len 150

#define UART3_rec_len 280
#define UART3_send_len 150

extern u16 UART1_rec_time;
extern u16 UART1_ZiJie_cnt;
extern u16 UART1_ZiJie_cnt_temp;
extern u8 UART1_rec[UART1_rec_len];
extern u8 UART1_send[UART1_send_len];
extern u8 UART1_rec_flag;

extern u8 UART2_rec_flag;
extern u16 UART2_rec_time;
extern u16 UART2_ZiJie_cnt;
extern u16 UART2_ZiJie_cnt_temp;
extern u8 UART2_rec[UART2_rec_len];
extern u8 UART2_send[UART2_send_len];
extern u8 usart2_irq_flag;

extern u8 UART3_rec_flag;
extern u16 UART3_rec_time;
extern u16 UART3_ZiJie_cnt;
extern u16 UART3_ZiJie_cnt_temp;
extern u8 UART3_rec[UART3_rec_len];
extern u8 UART3_send[UART3_send_len];

void USART1_Init(uint32_t BaudRate);
void USART2_Init(uint32_t BaudRate);
void UART2_data_rec_update(void);
// u8 Key_get(void);
// void UART2_Fun(void);

#endif
