#ifndef __BSP_USART_H__
#define __BSP_USART_H__



#define USART1_rec_len 150
#define USART1_send_len 150



// 外部变量声明
extern _IO u8 USART1_rec_flag;
extern _IO u16 USART1_ZiJie_cnt;
extern _IO u8 USART1_rec[USART1_rec_len];
extern _IO u8 USART1_half_duplex_mode;



// 函数声明
void USART1_Init(void);
void USART_SendData(CSP_UART_T *uart,u8 txdata_u8);
void USART_SendString(CSP_UART_T *uart, u8 *str);

#endif  // __BSP_USART_H__
