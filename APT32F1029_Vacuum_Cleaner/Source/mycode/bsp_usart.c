#include "bsp_common.h"
#include "bsp_usart.h"
#include "apt32f102_uart.h"
#include "stdio.h"



_IO u8 USART1_rec_flag=0;
_IO u16 USART1_rec_time=0;
_IO u16 USART1_ZiJie_cnt=0;
_IO u16 USART1_ZiJie_cnt_temp=0;
_IO u8 USART1_rec[USART1_rec_len]={0};
_IO u8 USART1_send[USART1_send_len]={0};
_IO u8 USART1_half_duplex_mode = 0;  // 0:接收模式, 1:发送模式
_IO u8 USART1_send_flag = 0;



/**
 * @brief UART1初始化函数
 * @param 无
 * @retval 无
 * @note   该函数初始化UART1，使用PA0.4->RXD1, PB0.3->TXD1，开启接收中断，发送完成中断
 * @warning 无
 */
void USART1_Init(void)
{
    UART1_DeInit();                             // 先将UART1复位
    UART_IO_Init(IO_UART1,1);                   // 使用PA0.4->RXD1, PB0.3->TXD1
	UARTInitRxIntEn(UART1,416,UART_PAR_NONE);   // 开启接收，发送，接受中断,波特率=48M/416=115200,无校验位
	UART1->CTRL|=UART_TX_DONE_INT;              // 开启发送完成中断
	UART1_Int_Enable();                         // 使能UART1中断
}


/**
 * @brief UART1中断处理函数
 * @param 无
 * @retval 无
 * @note   该函数处理UART1的接收中断、发送中断、发送完成中断和溢出中断。
 * @warning 无
 */
void UART1IntHandler(void)
{
	u8 data = 0;
    
    // 接收中断处理
    if((UART1->ISR&UART_RX_INT_S)==UART_RX_INT_S)
    {
        UART1->ISR = UART_RX_INT_S;         // 清除接收中断标志位
        
        // 只有在接收模式下才处理接收数据
        if(USART1_half_duplex_mode == 0)
        {
            // 处理接收到的数据
            USART1_rec[USART1_ZiJie_cnt] = (u8)UART1->DATA&0xff;
            USART1_ZiJie_cnt++;
            if(USART1_ZiJie_cnt >= USART1_rec_len)
            {
                USART1_ZiJie_cnt = 0;
            }
        }
    }
    // 发送中断处理
    else if((UART1->ISR & UART_TX_INT_S)==UART_TX_INT_S)
    {  
        UART1->ISR = UART_TX_INT_S;
    }
    // 发送完成中断
    else if((UART1->ISR & UART_TX_DONE_S)==UART_TX_DONE_S)
	{
		UART1->ISR=UART_TX_DONE_S;
        // 发送完成后，切换回接收模式
        USART1_send_flag = 1;
	}
    // 溢出中断处理
    else if ((UART1->ISR&UART_RX_IOV_S)==UART_RX_IOV_S)
	{
		UART1->ISR=UART_RX_IOV_S;
	}
	else if ((UART1->ISR&UART_TX_IOV_S)==UART_TX_IOV_S)
	{
		UART1->ISR=UART_TX_IOV_S;
	}
}


/**
 * @brief 发送一个字节数据
 * @param uart 指向UART结构体的指针
 * @param txdata_u8 要发送的字节数据
 * @retval 无
 * @note   该函数用于在半双工模式下发送一个字节数据。
 * @warning 无
 */
void USART_SendData(CSP_UART_T *uart,u8 txdata_u8)
{
    u32 Data;
    
    // 切换到发送模式
    USART1_half_duplex_mode = 1;
    
    // 发送数据
    uart->DATA = txdata_u8;
    while(USART1_send_flag == 0);
    USART1_send_flag = 0;

    USART1_half_duplex_mode = 0;
}


/**
 * @brief 发送一个字符串
 * @param uart 指向UART结构体的指针
 * @param str 要发送的字符串
 * @retval 无
 * @note   该函数用于在半双工模式下发送一个字符串。
 * @warning 无
 */
void USART_SendString(CSP_UART_T *uart, u8 *str)
{
    u8 i = 0;
    u32 Data;
    // 切换到发送模式
    if(USART1_half_duplex_mode == 0)
    {
        USART1_half_duplex_mode = 1;
    }
    
    // 发送字符串
    while(str[i] != '\0')
    {
        UART1->DATA = str[i];
        i++;
        
        // 等待发送完成
        do
        {
            Data = UART1->SR;
            Data = Data & UART_TX_FULL;
        }
        while(Data == UART_TX_FULL);
    }
}


int fputc(int ch,FILE *p) 
{
    USART_SendData(UART1,(u8)ch);
    return ch;
}

