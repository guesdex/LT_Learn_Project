#include "main.h"
#include "bsp_adc.h"
#include "Power_Voltage_Lib.h"



/**
 * @brief   	计算电池电压（mV）
 * @param   	ADC_V：参考电压的ADC转换值
 * @retval  	电池电压（mV）
 * @note   
 * @warning 
 */
uint16_t Bat_Voltage_mV_Calculate(uint16_t ADC_V)
{
uint32_t buff;

	buff=AD_MAX_Vref;
	buff/=ADC_V;
	return (uint16_t)(buff);
}


/**
 * @brief   	计算电压（mV）
 * @param   	AD_Ref：参考电压的ADC转换值
 * @param   	AD_Voltage：目标电压的ADC转换值
 * @retval  	目标电压（mV）
 * @note        目标电压 = 参考电压*目标电压ADC值/参考电压ADC值
 * @warning     这个函数计算是基于参考电压必须是1.2V
 */
uint16_t Voltage_mV_Calculate(uint16_t AD_Ref, uint16_t AD_Voltage)
{
uint32_t buff;
	/*
	AD_Ref=AD_Vdd*(Vref/Vdd)
	AD_Voltage=AD_Vdd*(Vtarget/Vdd)
	==>AD_Ref/AD_Voltage=Vref/Vtarget
	==>Vtarget=AD_Voltage*Vref/AD_Ref
	*/
	buff=Vref_mV;
	buff*=AD_Voltage;
	buff/=AD_Ref;
	return (uint16_t)(buff);
}


/**
 * @brief   	计算电压（mV）
 * @param   	AD_Ref：参考电压的ADC转换值
 * @param   	AD_Voltage：目标电压的ADC转换值
 * @param   	Vref_mV_：参考电压，单位mV
 * @retval  	目标电压（mV）
 * @note        目标电压 = 参考电压*目标电压ADC值/参考电压ADC值
 * @warning     该函数可以选择参考电压
 */
uint16_t Voltage_mV_Calculate_1(uint16_t AD_Ref, uint16_t AD_Voltage, uint16_t Vref_mV_)
{
uint32_t buff;
	/*
	AD_Ref=AD_Vdd*(Vref/Vdd)
	AD_Voltage=AD_Vdd*(Vtarget/Vdd)
	==>AD_Ref/AD_Voltage=Vref/Vtarget
	==>Vtarget=AD_Voltage*Vref/AD_Ref
	*/
	buff=Vref_mV_;
	buff*=AD_Voltage;
	buff/=AD_Ref;
	return (uint16_t)(buff);
}


/**
 * @brief   	计算负载电阻（mR）
 * @param   	ADC_R：负载电阻的ADC转换值
 * @retval  	负载电阻（mR）
 * @note        负载电阻 = 参考电阻*负载电阻ADC值/(4096-负载电阻ADC值)
 * @warning 
 */
uint16_t Load_mR_Calculate(uint16_t ADC_R)
{
uint32_t buff;
	/*
	AD=4096*R/(R+R_REF)
	==> R=AD*R_REF/(4096-AD)
	*/
	//if(ADC_R==0x0fff)
	//	return 0xffff;
	buff=0;
	buff = ADC_R;
	buff *= R_ref_mR;
	buff/=AD_MAX_-ADC_R;

	return (uint16_t)(buff);
}


/**
 * @brief   	计算最大功率（mW）
 * @param   	_mV：电压（mV）
 * @param   	_mR：负载电阻（mR）
 * @retval  	最大功率（mW）
 * @note        最大功率 = 电压*电压/负载电阻
 * @warning 
 */
uint16_t Power_mW_Max_Calculate(uint16_t _mV, uint16_t _mR)
{
uint32_t buff;

	/*
	P=U*U/R
	*/
	buff=0;
	buff=_mV;
	buff *= _mV;
	buff/=_mR;

	return (uint16_t)(buff);
}


/**
 * @brief   	计算最大功率（mW）
 * @param   	ADC_V：电压的ADC转换值
 * @param   	ADC_R：负载电阻的ADC转换值
 * @retval  	最大功率（mW）
 * @note        最大功率 = 电压*电压/负载电阻
 * @warning 
 */
uint16_t Power_mW_Max_Calculate_ADC(uint16_t ADC_V, uint16_t ADC_R)
{
uint32_t buff;
uint32_t buff1;

	buff=AD_MAX_Vref;//4195200;//4096*1200;//
	buff/=ADC_V;//(uint16_t)(ADCxConvertedDatas[1]);//

	buff1=0;
	buff1 = ADC_R;
	buff1 *= R_ref_mR;
	buff1/=AD_MAX_-ADC_R;
	/*
	P=U*U/R
	*/
	//buff=_mV*_mV;
	//buff/=_mR;
	buff*=buff;
	buff/=buff1;

	return (uint16_t)(buff);
}


/**
 * @brief   	计算PWM占空比
 * @param   	Target_Power_mW：目标功率（mW）
 * @param   	Max_Power_mW：最大功率（mW）
 * @param   	Max_Duty：最大占空比
 * @retval  	PWM占空比
 * @note        PWM占空比 = 目标功率/最大功率*最大占空比
 * @warning 
 */
uint16_t PWM_Duty_Calculate(uint16_t Target_Power_mW, uint16_t Max_Power_mW, uint16_t Max_Duty)
{
uint32_t buff;

	buff=0;
	buff=Target_Power_mW;
	buff*=Max_Duty;
	buff/=Max_Power_mW;
	if(buff>Max_Duty)
		buff=Max_Duty;

	return (uint16_t)(buff);
}


/**
 * @brief   	计算PWM占空比（电压平均值）
 * @param   	Target_Voltage_mV：目标电压（mV）
 * @param   	Max_Voltage_mV：最大电压（mV），一般来说是电池电压，实际中需要计算出来的变化的电池电压
 * @param   	Max_Duty：最大占空比
 * @retval  	PWM占空比（电压平均值）
 * @note        PWM占空比（电压平均值） = 目标电压/最大电压*最大占空比
 * @warning 
 */
uint16_t PWM_Duty_Calculate_V_Avg(uint16_t Target_Voltage_mV, uint16_t Max_Voltage_mV, uint16_t Max_Duty)
{
uint32_t buff;

	buff=0;
	buff=Target_Voltage_mV;
	buff*=Max_Duty;
	buff/=Max_Voltage_mV;
	if(buff>Max_Duty)
		buff=Max_Duty;

	return (uint16_t)(buff);
}


/**
 * @brief   	计算PWM占空比（电压RMS值，均方根）
 * @param   	Target_Voltage_mV：目标电压（mV）
 * @param   	Max_Voltage_mV：最大电压（mV）
 * @param   	Max_Duty：最大占空比
 * @retval  	PWM占空比（电压RMS值）
 * @note        PWM占空比（电压RMS值） = 目标电压（RMS值）/最大电压（RMS值）*最大占空比
 * @warning 
 */
uint16_t PWM_Duty_Calculate_V_RMS(uint16_t Target_Voltage_mV, uint16_t Max_Voltage_mV, uint16_t Max_Duty)
{
uint32_t buff;

	buff=0;
	buff=Target_Voltage_mV;
	buff*=buff;
	buff/=Max_Voltage_mV;
	buff*=Max_Duty;
	buff/=Max_Voltage_mV;
	if(buff>Max_Duty)
		buff=Max_Duty;

	return (uint16_t)(buff);
}


