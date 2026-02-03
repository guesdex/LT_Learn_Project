/************************************************************************************
 * @file    	key.h
 * @brief   	按键头文件
 * @author  	Jie
 * @version 	1.0
 * @date    	2026-1-09
 * @note    
 ***********************************************************************************/
#ifndef __KEY_H__
#define __KEY_H__

/***************************** 1. 包含头文件 ****************************************/
#define uint32_t unsigned long
#define uint16_t unsigned int
#define uint8_t  unsigned char

/***************************** 2. 宏定义 ********************************************/
sbit KEY = P2^1;

// #define KEY_READ()  LL_GPIO_IsInputPinSet(PORT_KEY, PIN_KEY)


#define Reset_Value_Short 0x55AA
#define Reset_Value_Normal 0xAA55

/***************************** 3. 类型定义（typedef/枚举/结构体）**********************/


/***************************** 4. 外部变量声明 ****************************************/
// extern uint32_t Short_Reset_Flag;

/***************************** 5. 函数声明 ********************************************/
void bsp_key_init(void);
void Key_Function(void);


#endif

