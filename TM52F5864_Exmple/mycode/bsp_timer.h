/************************************************************************************
 * @file    	bsp_timer.h
 * @brief   	TIMER 驱动头文件
 * @author  	Jie
 * @version 	1.0
 * @date    	2026-1-21
 * @note    
 ***********************************************************************************/
#ifndef __BSP_TIMER_H__
#define __BSP_TIMER_H__

/***************************** 1. 包含头文件 ****************************************/
#define uint32_t unsigned long
#define uint16_t unsigned int
#define uint8_t  unsigned char

/***************************** 2. 宏定义 ********************************************/
#define FRC_HZ				16588800           // 快时钟系统主频为 16.5888M
#define FRC_DIV				1                  // 系统时钟分频系数
#define CLK_US        50             // 50us
#define TIME_RELOAD_50US        (unsigned int)(65536-(((FRC_HZ/FRC_DIV)/2/1000)*CLK_US/1000))   //精度更高

#define Time_1mS_Cnt_SET_S(x) (uint16_t)(x*1000)        // 1ms进入一次，x秒为转换的工作时间
#define Time_2mS_Cnt_SET_S(x) (uint16_t)(x*500)        // 2ms进入一次，x秒为转换的工作时间
#define Time_10mS_Cnt_SET_S(x) (uint16_t)(x*100)        // 10ms进入一次，x秒为转换的工作时间


#define WorkTime_10mS_Cnt_SET_S(x) (uint16_t)(x*100)        // 10ms进入一次，x秒为转换的工作时间

/***************************** 3. 类型定义（typedef/枚举/结构体）**********************/


/***************************** 4. 外部变量声明 ****************************************/


/***************************** 5. 函数声明 ********************************************/
void bsp_timer0_init(void);
void bsp_timer1_init(void);
void bsp_timer2_init(void);
void bsp_timer3_init(void);

void Time_Set_and_Clear(void);

#endif

