/************************************************************************************
 * @file    	adc_drv.h
 * @brief   	ADC 驱动头文件
 * @author  	Jie
 * @version 	1.0
 * @date    	2026-1-21
 * @note    
 ***********************************************************************************/
#ifndef __ADC_DRV_H__
#define __ADC_DRV_H__

/***************************** 1. 包含头文件 ****************************************/


/***************************** 2. 宏定义 ********************************************/
#define ADC1 PAD4
#define ADC2 PBD2
#define ADC3 PAD1

#define AD_CH_BG   0x0E      // BG参考电压通道,1.2V
#define ADC1_CH_PA4  0x04      // ADC1通道
#define ADC2_CH_PB2  0x09      // ADC2通道
#define ADC3_CH_PA1  0x01      // ADC3通道
#define ADC_CHARGE_PB6 0x0C
#define KEY_ADC_CH 0x0B

#define PIN_ADC1_SET_ADC()  {ADC1 = 1;PAMOD54 = PAMOD54 & 0xF0 | PIN_L_Mode_ADC;}
#define PIN_ADC2_SET_ADC()  {ADC2 = 1;PBMOD32 = PBMOD32 & 0xF0 | PIN_L_Mode_ADC;}
#define PIN_ADC3_SET_ADC()  {ADC3 = 1;PAMOD10 = PAMOD10 & 0x0F | PIN_H_Mode_ADC;}

#define PIN_ADC1_SET_WAKEUP()  {ADC1 = 1;PAMOD54 = PAMOD54 & 0xF0 | PIN_L_Mode_OD_IPD;}
#define PIN_ADC2_SET_WAKEUP()  {ADC2 = 1;PBMOD32 = PBMOD32 & 0xF0 | PIN_L_Mode_OD_IPD;}
#define PIN_ADC3_SET_WAKEUP()  {ADC3 = 1;PAMOD10 = PAMOD10 & 0x0F | PIN_H_Mode_OD_IPD;}



/***************************** 3. 类型定义（typedef/枚举/结构体）**********************/


/***************************** 4. 外部变量声明 ****************************************/


/***************************** 5. 函数声明 ********************************************/
unsigned int ADC_Sample(unsigned char ADC_CHx,unsigned char Filter);



#endif

