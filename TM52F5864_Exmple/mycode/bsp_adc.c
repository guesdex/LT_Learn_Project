#include "bsp_adc.h"
#include "main.h"



/**
 * @brief  ADC初始化函数
 * @param  None
 * @retval None
 * @note   None
 * @warning 
 */
void bsp_adc_init(void)
{
    //选择不同的分频数
	OPTION &= ADCKS_Mask;		// 清除ADC_CLK位
	OPTION |= ADCKS_sys_8;		// ADC_CLK = FSYSCLK/8
	ADCVERFS_VCC;				// ADC参考电压选择VCC
	ADCHSEL &= VBG_Mask;		// 清除ADCHSEL位
	ADCHSEL	|= VBG_00;			// VBG = 1.18V
	VBG_NORMAL;					// 将P3.2引脚配置为普通IO，而非VBG输出引脚
    // //IO配置成ADC模式
	P2MOD10 = P2MOD10 & 0xF0 | PIN_L_MODE_ADC;	// P2.0 配置为ADC模式
	P1MOD54 = P1MOD54 & 0x0F | PIN_H_MODE_ADC;	// P1.5 配置为ADC模式
}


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

