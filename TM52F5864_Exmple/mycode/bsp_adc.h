/************************************************************************************
 * @file    	bsp_adc.h
 * @brief   	ADC 驱动头文件
 * @author  	Jie
 * @version 	1.0
 * @date    	2026-1-21
 * @note    
 ***********************************************************************************/
#ifndef __BSP_ADC_H__
#define __BSP_ADC_H__

/***************************** 1. 包含头文件 ****************************************/
#include "main.h"

/***************************** 2. 宏定义 ********************************************/
sbit ADC1 = P2^0;
sbit ADC2 = P1^5;

#define AD_CH_1V18 0x1C         // BG参考电压通道,目前1.18V
#define ADC1_CH_P2_1  0x13      // ADC1通道
#define ADC2_CH_P1_5  0x14      // ADC2通道

#define PIN_ADC1_SET_WAKEUP()  {P2_0 = 1;P2MOD10 = P2MOD10 & 0xF0 | PIN_L_MODE_OD_WAKEUP;}
#define PIN_ADC2_SET_WAKEUP()  {P1_5 = 1;P1MOD54 = P1MOD54 & 0x0F | PIN_H_MODE_OD_WAKEUP;}
#define PIN_ADC1_SET_ADC()  {P2_0 = 1;P2MOD10 = P2MOD10 & 0xF0 | PIN_L_MODE_ADC;}
#define PIN_ADC2_SET_ADC()  {P1_5 = 1;P1MOD54 = P1MOD54 & 0x0F | PIN_H_MODE_ADC;}

/***************************** 3. 类型定义（typedef/枚举/结构体）**********************/


/***************************** 4. 外部变量声明 ****************************************/


/***************************** 5. 函数声明 ********************************************/
void bsp_adc_init(void);
unsigned int ADC_Sample(unsigned char ADC_CHx,unsigned char Filter);



#endif

