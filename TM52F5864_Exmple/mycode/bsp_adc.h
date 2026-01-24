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
#define PORT_ADC1 P2MOD10       // P2_0
#define PIN_ADC1 P20MOD

sbit ADC2 = P1^5;
#define PORT_ADC2 P1MOD54       // P1_5
#define PIN_ADC2 P15MOD


#define ADC_MODE PIN_L_MODE_ADC

#define AD_CH_2V 0x1A         // BG参考电压通道,目前2V
#define ADC1_CH_P2_1  0x13      // ADC1通道
#define ADC2_CH_P1_5  0x0F      // ADC2通道

/***************************** 3. 类型定义（typedef/枚举/结构体）**********************/


/***************************** 4. 外部变量声明 ****************************************/


/***************************** 5. 函数声明 ********************************************/
void bsp_adc_init(void);
unsigned int adc_get_value(unsigned char channel);



#endif

