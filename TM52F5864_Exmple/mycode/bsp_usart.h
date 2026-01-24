/************************************************************************************
 * @file    	bsp_usart.h
 * @brief   	USART 驱动头文件
 * @author  	Jie
 * @version 	1.0
 * @date    	2026-1-21
 * @note    
 ***********************************************************************************/
#ifndef __BSP_USART_H__
#define __BSP_USART_H__

/***************************** 1. 包含头文件 ****************************************/
#include "main.h"

/***************************** 2. 宏定义 ********************************************/
/* UART1 引脚选择 */
#define UART1_RXD_P3_0  0x00
#define UART1_RXD_P0_2  0x01
#define UART1_RXD_P3_1  0x02
#define UART1_RXD_P1_6  0x03

#define UART1_RXD_CONF  UART1_RXD_P0_2

#define PORT_USART1_TX  P1MOD76
#define PIN_USART1_TX   P16MOD
#define MODE_USART1_TX  PIN_L_MODE_AF_HC            // 这里的H和L是76的高低

#define PORT_USART1_RX  P0MOD32
#define PIN_USART1_RX   P02MOD
#define MODE_USART1_RX  PIN_L_MODE_OD_IPU



sbit UART1_TXD = P1^6;
sbit UART1_RXD = P0^2;

/* UART1 配置 */
/* Baud Rate= FSYSCLK /16/UARTBRP */
#define CKS_EVEN_ODD        0         // 0 EVEN 偶校验    1:ODD 奇校验
#define FRC_HZ				16588800
#define FRC_DIV			 	2

#define  BAUD4800     4800
#define  BAUD9600     9600
#define  BAUD19200    19200
#define  BAUD38400    38400
#define  BAUD57600    57600
#define  BAUD115200   115200                                //必须在系统一分频下

#define baudse  (unsigned char)(((FRC_HZ/FRC_DIV)/16/BAUD9600));    //计算不同波特率下的定时器值

/* UART1 接收 */
#define Rx_Buff_MAX  5


/********************************* 3. USART测试用引脚定义 ********************************************/

#define PORT_TEST_USART P2MOD10
#define PIN_TEST_USART  P20MOD
#define MODE_TEST_USART PIN_L_MODE_PP

sbit PIN_TX = P2^0;

#define Tx_Buff_MAX 16


/***************************** 3. 类型定义（typedef/枚举/结构体）**********************/


/***************************** 4. 外部变量声明 ****************************************/


/***************************** 5. 函数声明 ********************************************/
void bsp_usart1_init(void);
void usart1_send_data(uint8_t byte);

void my_uart_init(void);
void My_Uart_TimerInt_Tx_Drv(void);
void my_uart_send_data(uint8_t data1);

#endif

