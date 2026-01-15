/************************************************************************************
 * @file    	bat_management.h
 * @brief   	电池管理头文件
 * @author  	Jie
 * @version 	1.0
 * @date    	2026-1-09
 * @note    
 ***********************************************************************************/
#ifndef __BAT_MANAGEMENT_H__
#define __BAT_MANAGEMENT_H__

/***************************** 1. 包含头文件 ****************************************/


/***************************** 2. 宏定义 ********************************************/
#define AD_CH_1V2 LL_ADC_CHANNEL_VREFINT    // 1.2V参考电压通道

/***************************** 3. 类型定义（typedef/枚举/结构体）**********************/


/***************************** 4. 外部变量声明 ****************************************/
extern volatile uint16_t Bat_Voltage_Static_AD;             // 参考电压的AD转换值
extern volatile uint16_t Bat_Voltage_mV_Static;             // 电源电压的实际电压值（mV）

extern uint16_t AD_1V2_16ms;

extern volatile uint8_t BAT_Level;

/***************************** 5. 函数声明 ********************************************/
void AD_1V2_Function(void);
void BAT_Level_Detect(void);
void BAT_Level_PowerUp_Delay(uint16_t AD_reference);

#endif

