#include "main.h"
#include "prj.h"



static uint16_t BuffTab[4];
uint16_t AD_1V2_16ms;
uint16_t Bat_Voltage_Static_AD;             // 参考电压的AD转换值
uint16_t Bat_Voltage_mV_Static;             // 电源电压的实际电压值（mV）



/**
 * @brief   	通过1.2V参考电压计算电源电压
 * @param   	None
 * @retval  	Bat_Voltage_mV_Static：电源电压的实际电压值（mV）
 * @note        通过平均滤波和滑动窗口滤波，得到电源电压的实际电压值（mV）
 * @warning     8个计数周期
 */
void AD_1V2_Function(void)
{
static uint16_t adbuff;
static uint8_t cnt;
uint16_t buffad;

	//LL_GPIO_SetOutputPin(PORT_TEST_PIN,PIN_TEST_PIN);
	buffad=APP_AdcConvert(AD_CH_1V2);

	adbuff+=buffad;
	//LL_GPIO_ResetOutputPin(PORT_TEST_PIN,PIN_TEST_PIN);
	if(++cnt>=8)
	{
		cnt=0;
        /* 平均滤波 */
		adbuff>>=3;
		AD_1V2_16ms=adbuff;
	//	Bat_Voltage_mV_16ms=Voltage_mV_Calculate_1(adbuff, AD_MAX_, _Vref_mV);
		adbuff=0;

        /* 滑动窗口滤波 */
		BuffTab[3]=BuffTab[2];
		BuffTab[2]=BuffTab[1];
		BuffTab[1]=BuffTab[0];
		BuffTab[0]=AD_1V2_16ms;
		adbuff+=BuffTab[0];
		adbuff+=BuffTab[1];
		adbuff+=BuffTab[2];
		adbuff+=BuffTab[3];
		adbuff>>=2;
		Bat_Voltage_Static_AD=adbuff;
		Bat_Voltage_mV_Static=Voltage_mV_Calculate_1(adbuff, AD_MAX_, _Vref_mV);        // 计算电源电压（mV）
		adbuff=0;
	}
}

