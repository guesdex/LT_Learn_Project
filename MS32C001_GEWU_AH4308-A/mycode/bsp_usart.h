/************************************************************************************
 * @file    	bsp_usart.h
 * @brief   	板级串口头文件
 * @author  	Jie
 * @version 	1.0
 * @date    	2026-1-06
 * @note    	通过中断实现软件usart通信
 ***********************************************************************************/
#ifndef __BSP_USART_H__
#define __BSP_USART_H__

/***************************** 1. 包含头文件 ****************************************/
#include "prj.h"

/***************************** 2. 宏定义 ********************************************/
#define NOP()  __asm("nop")

#define PORT_TEST_PIN GPIOA//GPIOA
#define PIN_TEST_PIN  LL_GPIO_PIN_6//LL_GPIO_PIN_5
#define TEST_PIN_H() LL_GPIO_SetOutputPin(PORT_TEST_PIN,PIN_TEST_PIN)
#define TEST_PIN_L() LL_GPIO_ResetOutputPin(PORT_TEST_PIN,PIN_TEST_PIN)
#define PIN_TX_H() TEST_PIN_H()
#define PIN_TX_L() TEST_PIN_L()
/////////////////////////
#define TX_NUM 10
#define Tx_Buff_MAX 16
/***************************** 3. 类型定义（typedef/枚举/结构体）**********************/


/***************************** 4. 外部变量声明 ****************************************/
extern uint8_t Tx_Buff[];
extern volatile uint8_t Tx_Length;


/***************************** 5. 函数声明 ********************************************/
void APP_ConfigUSART(void);
void My_Uart_TimerInt_Tx_Drv(void);
void my_uart_send_data1(uint8_t *data, uint8_t size);
void my_uart_send_string(char *str);
void my_uart_send_data(uint8_t data);

uint8_t CheckSumCaculate_Plus(uint8_t *Data, uint8_t size, uint8_t startNUM);
uint8_t CheckSumCaculate_Xor(uint8_t *Data, uint8_t size, uint8_t startNUM);

#endif
