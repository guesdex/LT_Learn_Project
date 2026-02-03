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
#//CHRG	+50-60
#define	BAT_0_VOLT_C	3640UL//3700UL	
#define	BAT_20_VOLT_C	3780UL//3790UL
#define	BAT_40_VOLT_C	3830UL//3880UL	
#define	BAT_60_VOLT_C	3940UL//3970UL	
#define	BAT_80_VOLT_C	4030UL//4030UL

//DISCHRG	+50-60
#define	BAT_0_VOLT_D	3300UL//3300UL
#define	BAT_20_VOLT_D	3530UL//3610UL
#define	BAT_40_VOLT_D	3673UL//3680UL	
#define	BAT_60_VOLT_D	3730UL//3830UL
#define	BAT_80_VOLT_D	3865UL//3900UL

#define	BAT_10_VOLT_D	3470UL//3610UL

#define	BAT_0_VOLT	    3300    
#define	BAT_10_VOLT	    3500
#define	BAT_20_VOLT	    3600
#define	BAT_30_VOLT	    3650
#define	BAT_40_VOLT	    3700
#define	BAT_50_VOLT	    3730
#define	BAT_60_VOLT	    3760
#define	BAT_70_VOLT	    3790
#define	BAT_80_VOLT	    3850
#define	BAT_90_VOLT	    3930
#define	BAT_100_VOLT	4050


#define CHG_STEP_CNT_MAX 1000//11500//11200//12500//
#define Bat_Percent_CHG_TimeCnt 2000//1000

#define BAT_Level_MAX 100   // 电池等级最大索引值
#define Voltage_V_To_mV(x)	(uint16_t)(x*1000)

#define AD_MAX_ 4096

/***************************** 3. 类型定义（typedef/枚举/结构体）**********************/


/***************************** 4. 外部变量声明 ****************************************/
extern volatile uint16_t Bat_Voltage_Static_AD;             // 参考电压的AD转换值
extern volatile uint16_t Bat_Voltage_mV_Static;             // 电源电压的实际电压值（mV）

extern uint16_t AD_1V2_16ms;

extern xdata volatile uint8_t BAT_Level;
extern code const uint16_t BAT_LEV_TAB[10];       // 电池等级对应百分比表

extern code const uint16_t _Vref_mV;

/***************************** 5. 函数声明 ********************************************/
void AD_1V18_Function(void);
void BAT_Level_Detect(void);
void BAT_Level_PowerUp_Delay(uint16_t AD_reference);
uint16_t Voltage_mV_Calculate_1(uint16_t AD_Ref, uint16_t AD_Voltage, uint16_t Vref_mV_);


#endif

