/************************************************************************************
 * @file    	sys_delay.h
 * @brief   	系统延时头文件
 * @author  	Jie
 * @version 	1.0
 * @date    	2026-1-5
 * @note    
 ***********************************************************************************/
#ifndef __SYS_DELAY_H__
#define __SYS_DELAY_H__

/***************************** 1. 包含头文件 ****************************************/


/***************************** 2. 宏定义 ********************************************/
/** 系统时钟频率 **/
#define SYSCLK_FREQ 24000000

// /** 时钟源选择 **/
// #define SYSTICK_CLKSOURCE_HCLK_DIV8  (~((uint32_t)0x00000004))
// #define SYSTICK_CLKSOURCE_HCLK       (((uint32_t)0x00000004))

/** 最大延时时间ms **/
#define DELAY_MAX_MS    50

/** 是否通过系统定时器中断来计数 **/
#define SYSTICK_INTERRUPTS_ENABLE 1


/***************************** 3. 类型定义（typedef/枚举/结构体）**********************/


/***************************** 4. 外部变量声明 ****************************************/


/***************************** 5. 函数声明 ********************************************/
uint8_t SysTick_Init(uint32_t sysclk_freq);
void delay_ms(uint32_t ms);
void delay_us(uint32_t us);
uint32_t get_current_timestamp(void);
uint64_t get_current_timestamp_us(void);

void systick_delay_us(unsigned int nus);
void systick_delay_ms(unsigned int nms);
void systick_delay_s(unsigned int ns);

void APP_uDelay(uint32_t Delay);

#endif

