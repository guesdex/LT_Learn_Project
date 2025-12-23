/************************************************************************************
 * @file    	bsp_usart.h
 * @brief   	USART 初始化和发送函数
 * @author  	Jie
 * @version 	1.0
 * @date    	2025-12-15
 * @note    
 ***********************************************************************************/
#ifndef __BSP_USART_H__
#define __BSP_USART_H__

/***************************** 1. 包含头文件 ****************************************/


/***************************** 2. 宏定义 ********************************************/
#define USARTy            USART1
#define USARTy_CLK        RCC_APB2_PERIPH_USART1
#define USARTy_GPIO       GPIOA
#define USARTy_GPIO_CLK   RCC_AHB_PERIPH_GPIOA
#define USARTy_RxPin      GPIO_PIN_10
#define USARTy_TxPin      GPIO_PIN_9
#define USARTy_Rx_GPIO_AF GPIO_AF5_USART1
#define USARTy_Tx_GPIO_AF GPIO_AF5_USART1
#define USARTy_APBxClkCmd RCC_APB2_Peripheral_Clock_Enable
#define USARTy_IRQn       USART1_IRQn
#define USARTy_IRQHandler USART1_IRQHandler


#define USARTz            USART2
#define USARTz_CLK        RCC_APB1_PERIPH_USART2
#define USARTz_GPIO       GPIOB
#define USARTz_GPIO_CLK   RCC_AHB_PERIPH_GPIOB
#define USARTz_RxPin      GPIO_PIN_5
#define USARTz_TxPin      GPIO_PIN_4
#define USARTz_Rx_GPIO_AF GPIO_AF7_USART2
#define USARTz_Tx_GPIO_AF GPIO_AF5_USART2
#define USARTz_APBxClkCmd RCC_APB1_Peripheral_Clock_Enable
#define USARTz_IRQn       USART2_IRQn
#define USARTz_IRQHandler USART2_IRQHandler


/***************************** 3. 类型定义（typedef/枚举/结构体）**********************/


/***************************** 4. 外部变量声明 ****************************************/
void USARTz_Init(uint32_t BaudRate);
void USARTy_Init(uint32_t BaudRate);

/***************************** 5. 函数声明 ********************************************/


#endif

