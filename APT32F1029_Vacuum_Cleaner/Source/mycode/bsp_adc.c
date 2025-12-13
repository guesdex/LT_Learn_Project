#include "bsp_common.h"
#include "bsp_adc.h"
#include "apt32f102_adc.h"



_IO u16 adc_val = 0;
_IO u16 AdcBuff[Adc_Channel_MAX] = {0};


/**
 * @brief 初始化ADC
 * @param  无
 * @retval 无
 * @note   初始化ADC为12位模式,单次转换,转换优先级为0(比这个寄存器数值低的序列有更高的优先权)
 * @warning 无
 */
void ADC_Init(void)
{
	ADC12_RESET_VALUE();            // 复位ADC
	ADC12_CLK_CMD(ADC_CLK_CR , ENABLE);         // 使能ADC时钟
	ADC12_Software_Reset();                     // 软件复位ADC
    ADC12_Configure_VREF_Selecte(ADC12_VREFP_VDD_VREFN_VSS);    // 配置ADC参考电压为VDD
    // 配置ADC为12位模式,单次转换,转换优先级为0(比这个寄存器数值低的序列有更高的优先权)
    // 采样保持周期=6个ADC时钟周期,ADC时钟分频为6*2(如果为0，那么PCLK不分频，否则FADC=PCLK/(2*PRLVAL))，转换次数为2
	ADC12_Configure_Mode(ADC12_12BIT, One_shot_mode, 0, 6, 6 ,12);       

	ADC12_ConversionChannel_Config(VSS_AD_Input,ADC12_CV_RepeatNum1,ADC12_AVGDIS,0);    // 配置ADC VSS电压为输入,转换次数为1,不使用平均采样,通道0
    ADC12_ConversionChannel_Config(VDD_AD_Input,ADC12_CV_RepeatNum1,ADC12_AVGDIS,1);   // 配置ADC VDD电压/4为输入,转换次数为1,不使用平均采样,通道1
    ADC12_ConversionChannel_Config(VREF_AD_Input,ADC12_CV_RepeatNum1,ADC12_AVGDIS,2);    // 配置ADC内部参考电压为输入,转换次数为1,不使用平均采样,通道2
    ADC12_ConversionChannel_Config(B1_AD_Input,ADC12_CV_RepeatNum1,ADC12_AVGDIS,3);    // 配置ADC B1电压为输入,转换次数为1,不使用平均采样,通道3
    ADC12_ConversionChannel_Config(B2_AD_Input,ADC12_CV_RepeatNum1,ADC12_AVGDIS,4);    // 配置ADC B2电压为输入,转换次数为1,不使用平均采样,通道4
    ADC12_ConversionChannel_Config(B5_AD_Input,ADC12_CV_RepeatNum1,ADC12_AVGDIS,5);    // 配置ADC B5电压为输入,转换次数为1,不使用平均采样,通道5
    ADC12_ConversionChannel_Config(Charge_AD_Input,ADC12_CV_RepeatNum1,ADC12_AVGDIS,6);    // 配置ADC 充电电压为输入,转换次数为1,不使用平均采样,通道6
    ADC12_ConversionChannel_Config(_5V_AD_Input,ADC12_CV_RepeatNum1,ADC12_AVGDIS,7);    // 配置ADC 5V电压为输入,转换次数为1,不使用平均采样,通道7
    ADC12_ConversionChannel_Config(M_Current_AD_Input,ADC12_CV_RepeatNum1,ADC12_AVGDIS,8);    // 配置ADC 电机电流电压为输入,转换次数为1,不使用平均采样,通道8
    ADC12_ConversionChannel_Config(NTC_AD_Input,ADC12_CV_RepeatNum1,ADC12_AVGDIS,9);    // 配置ADC NTC电压为输入,转换次数为1,不使用平均采样,通道9
    ADC12_ConversionChannel_Config(Charge_LED_AD_Input,ADC12_CV_RepeatNum1,ADC12_AVGDIS,10);    // 配置ADC 充电LED电压为输入,转换次数为1,不使用平均采样,通道10
    ADC12_ConversionChannel_Config(SW_AD_Input,ADC12_CV_RepeatNum1,ADC12_AVGDIS,11);    // 配置ADC 开关电压为输入,转换次数为1,不使用平均采样,通道11

    ADC12_CMD(ENABLE);           // 使能ADC
    ADC12_ready_wait(); 	// 等待ADC准备好
	ADC12_Control(ADC12_START);     // 启动ADC转换
}


/**
 * @brief 启动ADC转换
 * @param  无
 * @retval 无
 * @note   无
 * @warning 无
 */
void ADC_Start(void)
{
    ADC0->CR |= 1<<3;     // 启动ADC转换
}


/**
 * @brief 转换ADC数据
 * @param  无
 * @retval 无
 * @note   该函数等待ADC转换完成,并将转换结果存储在AdcBuff数组中
 * @warning 无
 */
void ADC_Convert(void)
{
    u8 i;
    if(ADC0->SR & 0x1)          // 等待ADC转换完成(1: 转换完成,ADC_DR中的数据有效,当ADC_DR被读取时该位自动清零)
    {
        AdcBuff[VSS_AD] = ADC0->DR[0];
        AdcBuff[VDD_AD] = ADC0->DR[1];
        AdcBuff[VREF_AD] = ADC0->DR[2];
        AdcBuff[B1_AD] = ADC0->DR[3];
        AdcBuff[B2_AD] = ADC0->DR[4];
        AdcBuff[B5_AD] = ADC0->DR[5];
        AdcBuff[Charge_AD] = ADC0->DR[6];
        AdcBuff[_5V_AD] = ADC0->DR[7];
        AdcBuff[M_Current_AD] = ADC0->DR[8];
        AdcBuff[NTC_AD] = ADC0->DR[9];
        AdcBuff[Charge_LED_AD] = ADC0->DR[10];
        AdcBuff[SW_AD] = ADC0->DR[11];

        for(i=0;i<Adc_Channel_MAX-1;i++)            // 使用VSS_AD的值作为零点校准基准
        {
            if(AdcBuff[i] > AdcBuff[VSS_AD])
            {
                AdcBuff[i] -= AdcBuff[VSS_AD];
            }
            else
            {
                AdcBuff[i] = 0;
            }
        }
        ADC_Start();
    }
}


/**
 * @brief 获取VDD电压值
 * @param  无
 * @retval VDD电压值(单位:伏特)
 * @note   该函数通过ADC转换获取VDD电压值,转换完成后返回电压值
 * @warning 无
 */
float VDD_GET(void)
{
    float VDD = 0;
    // 通过VDD电压/4计算VDD电压
#if 0
    adc_val = AdcBuff[VDD_AD];
    VDD = (float)adc_val * 4.0;
    VDD = 4096.0 * 5.0 / VDD;

    return VDD;
#endif
// 通过内部参考电压计算VDD电压
#if 1
    adc_val = AdcBuff[VREF_AD];
    VDD = 4096.0 / (float)adc_val;

    return VDD;
#endif
}

