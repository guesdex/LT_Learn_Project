/************************************************************************************
 * @file    	bsp_adc.h
 * @brief   	ADC头文件
 * @author  	Jie
 * @version 	1.0
 * @date    	2025-12-09
 * @note    	无
 ***********************************************************************************/
#ifndef __BSP_ADC_H__
#define __BSP_ADC_H__

/***************************** 1. 包含头文件 ****************************************/


/***************************** 2. 宏定义 ********************************************/
#define VSS_AD_Input                            ADC12_VSS               // 地电压
#define VDD_AD_Input                            ADC12_DIV4_VDD          // VDD电压/4
#define VREF_AD_Input                           ADC12_INTVREF           // 内部参考电压1V
#define B1_AD_Input                             ADC12_ADCIN7
#define B2_AD_Input                             ADC12_ADCIN8
#define B5_AD_Input                             ADC12_ADCIN12
#define Charge_AD_Input                         ADC12_ADCIN9
#define _5V_AD_Input                            ADC12_ADCIN12
#define M_Current_AD_Input                      ADC12_ADCIN14
#define NTC_AD_Input                            ADC12_ADCIN2
#define Charge_LED_AD_Input                         ADC12_ADCIN4
#define SW_AD_Input                             ADC12_ADCIN1

/***************************** 3. 类型定义（typedef/枚举/结构体）**********************/
typedef enum
{
    VSS_AD = 0,
    VDD_AD,
    VREF_AD,
    B1_AD,
    B2_AD,
    B5_AD,
    Charge_AD,
    _5V_AD,
    M_Current_AD,
    NTC_AD,
    Charge_LED_AD,
    SW_AD,

    Adc_Channel_MAX = 12,
}adc_input_e;

/***************************** 4. 外部变量声明 ****************************************/
extern _IO u16 AdcBuff[Adc_Channel_MAX];



/***************************** 5. 函数声明 ********************************************/
void ADC_Init(void);
void ADC_Convert(void);
float VDD_GET(void);


#endif

