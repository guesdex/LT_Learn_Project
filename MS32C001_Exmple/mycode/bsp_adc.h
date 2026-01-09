/************************************************************************************
 * @file    	bsp_adc.h
 * @brief   	ADC头文件
 * @author  	Jie
 * @version 	1.0
 * @date    	2026-1-07
 * @note    
 ***********************************************************************************/
#ifndef __BSP_ADC_H__
#define __BSP_ADC_H__

/***************************** 1. 包含头文件 ****************************************/


/***************************** 2. 宏定义 ********************************************/
#define ADC_CALIBRATION_TIMEOUT_MS       ((uint32_t) 1)
#define VAR_CONVERTED_DATA_INIT_VALUE    (__LL_ADC_DIGITAL_SCALE(LL_ADC_RESOLUTION_12B) + 1)

#define PORT_ADC1 LL_GPIO_PORT_A
#define PIN_ADC1  LL_GPIO_PIN_6


/***************************** 3. 类型定义（typedef/枚举/结构体）**********************/


/***************************** 4. 外部变量声明 ****************************************/


/***************************** 5. 函数声明 ********************************************/
void APP_AdcConfig(void);
void APP_AdcEnable(void);
void APP_AdcCalibrate(void);
uint32_t APP_AdcConvert(uint32_t channel);
void APP_AdcInit(void);

#endif

