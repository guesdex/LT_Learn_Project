#include "prj.h"



/**
 * @brief   	ADC采样函数
 * @param   	ADC_CHx：ADC通道号
 * @param   	Filter：是否滤波，1：滤波，0：不滤波
 * @retval  	Value：采样值
 */
unsigned int  ADC_Sample(unsigned char ADC_CHx,unsigned char Filter)
{
	unsigned int   Value = 0,Value_Min = 4096,Value_Max = 0,Value_Sum = 0;
	unsigned char  i_max = 0;

	ADCHSEL	&= 0x07;	//选择ADC转换通道	
	ADCHSEL	|= (ADC_CHx<<3);

	while(1)
	{
		ADSOC 	= 1;	// Each times ADC start trig signal	
		while(ADSOC);   //等待转换完成
		Value	= ADCDH;
		Value <<= 4;
		Value  |= (ADCDL>>4);

		if(Value<Value_Min)		Value_Min = Value;
		if(Value>=Value_Max)	Value_Max = Value;
		Value_Sum += Value;
		
		if(Filter)
		{
			i_max++;
			if(i_max >= 4)	break;
		}
		else 	break;	
	}

	if(Filter)	Value = (Value_Sum-Value_Min-Value_Max)>>1;

	return  Value;
}

