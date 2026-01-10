/************************************************************************************
 * @file    	Power_Voltage_Lib.h
 * @brief   	定义电源电压库的头文件
 * @author  	Jie
 * @version 	1.0
 * @date    	2026-1-09
 * @note    	
 ***********************************************************************************/
#ifndef __POWER_VOLTAGE_LIB_H__
#define __POWER_VOLTAGE_LIB_H__

/***************************** 1. 包含头文件 ****************************************/


/***************************** 2. 宏定义 ********************************************/
#define REF_RESISTOR (10.0)             // 参考电阻值，单位Ω
#define R_ref_mR (uint16_t)(REF_RESISTOR*1000ul)
#define Heat_PWM_Duty_MAX 128//64//256//100

/* 参考电压，单位mV */
#define Vref_mV 1200
#define AD_MAX_ 4096
#define AD_MAX_Vref 4915200         // Vref_mV * AD_MAX_ = 1200 * 4096
/***************************** 3. 类型定义（typedef/枚举/结构体）**********************/


/***************************** 4. 外部变量声明 ****************************************/


/***************************** 5. 函数声明 ********************************************/
//利用参考电压AD和目标电压AD值计算电压，单位mV
uint16_t Voltage_mV_Calculate(uint16_t AD_Ref, uint16_t AD_Voltage);
uint16_t Voltage_mV_Calculate_1(uint16_t AD_Ref, uint16_t AD_Voltage, uint16_t Vref_mV_);
//计算电池电压，单位mV
uint16_t Bat_Voltage_mV_Calculate(uint16_t ADC_V);
//计算负载电阻值，单位mR
uint16_t Load_mR_Calculate(uint16_t ADC_R);
//计算此时能得到的最大功率，mW
uint16_t Power_mW_Max_Calculate(uint16_t _mV, uint16_t _mR);
uint16_t Power_mW_Max_Calculate_ADC(uint16_t ADC_V, uint16_t ADC_R);
//计算输出占空比
uint16_t PWM_Duty_Calculate(uint16_t Target_Power_mW, uint16_t Max_Power_mW, uint16_t Max_Duty);
uint16_t PWM_Duty_Calculate_V_Avg(uint16_t Target_Voltage_mV, uint16_t Max_Voltage_mV, uint16_t Max_Duty);
uint16_t PWM_Duty_Calculate_V_RMS(uint16_t Target_Voltage_mV, uint16_t Max_Voltage_mV, uint16_t Max_Duty);

#endif

