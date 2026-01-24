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
#define Discharge_time_Cnt_Num 4
#define AD_CH_1V2 LL_ADC_CHANNEL_VREFINT    // 1.2V参考电压通道
#define CHG_STEP_CNT_MAX 1000//11500//11200//12500//
#define Bat_Percent_CHG_TimeCnt 2000//1000

#define BAT_Level_MAX (sizeof(BAT_PERCENT_TAB)-1)   // 电池等级最大索引值


#define Voltage_V_To_mV(x)	(uint16_t)(x*1000)

/***************************** 3. 类型定义（typedef/枚举/结构体）**********************/


/***************************** 4. 外部变量声明 ****************************************/
extern volatile uint16_t Bat_Voltage_Static_AD;             // 参考电压的AD转换值
extern volatile uint16_t Bat_Voltage_mV_Static;             // 电源电压的实际电压值（mV）

extern uint16_t AD_1V2_16ms;

extern volatile uint8_t BAT_Level;
extern const uint8_t BAT_PERCENT_TAB[21];       // 电池等级对应百分比表

extern const uint16_t _Vref_mV;

/***************************** 5. 函数声明 ********************************************/
void AD_2V_Function(void);
void BAT_Level_Detect(void);
void BAT_Level_PowerUp_Delay(uint16_t AD_reference);

#endif

