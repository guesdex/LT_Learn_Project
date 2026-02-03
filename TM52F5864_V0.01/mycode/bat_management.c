#include "main.h"
#include "prj.h"



code const uint16_t _Vref_mV = 1180;  // 1.18V参考电压值，单位：mV

static uint16_t BuffTab[4];
uint16_t AD_1V2_16ms;
uint16_t volatile Bat_Voltage_Static_AD;             // 参考电压的AD转换值
uint16_t volatile Bat_Voltage_mV_Static;             // 电源电压的实际电压值（mV）

xdata volatile uint8_t BAT_Level;			// 电池电量 0 - 100

/* 电池电压百分比表 */
code const uint16_t BAT_LEV_TAB[10] = {
	// BAT_0_VOLT_D,
	BAT_10_VOLT,
	BAT_20_VOLT,
	BAT_30_VOLT,
	BAT_40_VOLT,
	BAT_50_VOLT,
	BAT_60_VOLT,
	BAT_70_VOLT,
	BAT_80_VOLT,
	BAT_90_VOLT,
	BAT_100_VOLT,
};


/* 电池电压比较表（充电状态） */
code const uint16_t	BAT_PERCENT_TAB_CHARGE_mV[6] = {
	(3350),//0
	(3830),//20
	(3900),//40
	(3990),//60
	(4110),//80
	(4200),//100
};




/* 电池电压比较表（放电状态） */
code const uint16_t	BAT_PERCENT_TAB_DISCHARGE_mV[6] = {
	(3250),//0
	(3645),//20
	(3710),//40
	(3765),//60
	(3870),//80
	(4080),//100
};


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
	buff=Vref_mV_;
	buff*=AD_Voltage;
	buff/=AD_Ref;
	return (uint16_t)(buff);
}

/**
* @brief   	通过1.18V参考电压计算电源电压
* @param   	None
* @retval  	Bat_Voltage_mV_Static：电源电压的实际电压值（mV）
* @note        通过平均滤波和滑动窗口滤波，得到电源电压的实际电压值（mV）
* @warning     8个计数周期
*/
void AD_1V18_Function(void)
{
static uint16_t adbuff;
static uint8_t cnt;
uint16_t buffad;

	//LL_GPIO_SetOutputPin(PORT_TEST_PIN,PIN_TEST_PIN);
	buffad=ADC_Sample(AD_CH_1V18, 0);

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


/* 去掉电池电压的最大最小值，取平均值 */
#if 0
static uint8_t buffad;
static uint8_t cnt;
static uint16_t max_adc_bat;
static uint16_t min_adc_bat;
static uint16_t sum_adc_bat;
uint16_t temp;

	buffad = ADC_Sample(AD_CH_1V18, 1);

	if(cnt)
	{
		if(max_adc_bat < temp)
			max_adc_bat = temp;
		if(min_adc_bat > temp)
			min_adc_bat = temp;
		sum_adc_bat += temp;
		cnt++;
		if(cnt >= 10)
		{
			cnt = 0;
			sum_adc_bat -= max_adc_bat;
			sum_adc_bat -= min_adc_bat;
			sum_adc_bat >>= 3;
			Bat_Voltage_mV_Static=Voltage_mV_Calculate_1(sum_adc_bat, AD_MAX_, _Vref_mV);
		}
	}
#endif
}




/**
* @brief   	根据电源电压计算电池电量等级
* @param   	cur_bat_volt：当前电池电压（mV）
* @retval  	temp：电池电量等级
* @note        根据当前电池电压（mV），计算电池电量等级，线性计算
* @warning     无
*/
uint8_t get_cur_bat_lev(uint16_t cur_bat_volt)
{
	uint8_t i;
	uint16_t temp0;
	uint8_t temp;
	uint16_t temp1;
	uint16_t test_reg;
	uint8_t test_reg1;

	for(i=0; i<10; i++)
	{
		if(cur_bat_volt < BAT_LEV_TAB[i])			// 找到电压对应的电池等级
		{
			break;
		}
	}
	temp = i*10;
	if(i < 10)
	{
		if(i == 0)
		{
			if(cur_bat_volt > BAT_0_VOLT_D)
			{
				temp0 = BAT_10_VOLT_D - BAT_0_VOLT_D;
				temp1 = cur_bat_volt - BAT_0_VOLT_D;
				temp1 *= 10;
				temp1 /= temp0;
				temp += temp1;
			}
		}
		else
		{
			test_reg1 = BAT_LEV_TAB[i] - BAT_LEV_TAB[i-1];
			test_reg = cur_bat_volt - BAT_LEV_TAB[i-1];
			test_reg *= 10;
			test_reg /= test_reg1;
			temp += test_reg;
		}
	}
	return temp;
}


/**
* @brief   	根据电源电压计算电池电量等级
* @param   	AD_reference：电源电压的AD转换值
* @retval  	BAT_Level：电池电量等级
* @note        根据电源电压的AD转换值，计算电池电量等级，用于上电时的初始电量检测
* @warning     无
*/
void BAT_Level_PowerUp_Delay(uint16_t AD_reference)
{
uint8_t i;
uint16_t buff;

	buff=Voltage_mV_Calculate_1(AD_reference, AD_MAX_, _Vref_mV);

	i = get_cur_bat_lev(buff);

	BAT_Level=i;

	if(BAT_Level==BAT_Level_MAX)
	{
		if(buff>Voltage_V_To_mV(4.120))
		{//如果电压较高，则保持100%电量显示
			
		}
		else
		{//如果电压较低，则下降一个%百分比
			if(BAT_Level>1)BAT_Level-=1;
		}
	}
}





/**
* @brief   	根据电源电压计算电池电量等级
* @param   	None
* @retval  	BAT_Level：电池电量等级
* @note        根据电源电压的实际电压值（mV），计算电池电量等级，用于充电状态和放电状态
* @warning     无
*/
void BAT_Level_Detect(void)
{
	static uint16_t Charge_Timecnt = 0;
	static uint16_t DisCharge_Timecnt = 0;
	static uint16_t DisCharge_T = 0;
	uint16_t CHG_STEP_CNT_MAX_;
	uint8_t i;

	if(F_CHARGE_IN)
	{
		DisCharge_Timecnt = 0;
		DisCharge_T = 0;

		if(HeatStep == HEAT_STEP_PWM) return;	// 当充电状态有吸烟，电量不增加

		if(Bat_Voltage_mV_Static>Voltage_V_To_mV(3.500))
		{
			if(Charge_Timecnt < 0xffff) Charge_Timecnt++;
			CHG_STEP_CNT_MAX_ = CHG_STEP_CNT_MAX;
			if(Charge_Timecnt >= CHG_STEP_CNT_MAX_)	// 延时检测，具体时间看调用地方
			{
				if(BAT_Level < BAT_Level_MAX-1)	// 充电状态下，未充满时,电量随时间增加
				{
					BAT_Level++;
					Charge_Timecnt = 0;
				}
				else if(BAT_Level==BAT_Level_MAX-1)	 // 充电状态下，快充满时，再仔细去检测电量
				{
					if(Bat_Voltage_mV_Static >= Voltage_V_To_mV(4.200))		// 电池电压大于4.2V，认为是充满
					{
						BAT_Level = BAT_Level_MAX;
						Charge_Timecnt = 0;
					}
					else if(Bat_Voltage_mV_Static >= Voltage_V_To_mV(4.140))	// 4.14V <= 电池电压 < 4.2V，但充电计数到达一定值，认为是充满
					{
						if(Charge_Timecnt >= CHG_STEP_CNT_MAX + 18000)
						{
							BAT_Level = BAT_Level_MAX;
							Charge_Timecnt = 0;
						}
					}
					else
					{
						if(Charge_Timecnt >= 48000)
						{
							BAT_Level = BAT_Level_MAX;
							Charge_Timecnt = 0;
						}
					}
				}
				else	// 其他情况，充电计数清零，电量等级不变
				{
					Charge_Timecnt = 0;
				}
			}
		}
		else	// 电池电压低于3.5V，充电计数清零，电量直接没有
		{
			Charge_Timecnt = 0;
		}
	}
#if 0		// 和上面相同，只是在电量小于95%期间，检测时间更短
	if(Bat_Voltage_mV_Static >= Voltage_V_To_mV(3.500))
	{
		if(Charge_Timecnt < 0xffff) Charge_Timecnt++;

		CHG_STEP_CNT_MAX_ = CHG_STEP_CNT_MAX;
		if(BAT_Level < BAT_Level_MAX-5)
		{
			if(Bat_Voltage_mV_Static >= BAT_PERCENT_TAB_CHARGE_mV[BAT_Level+5]) // 和充电电压表比较，递增电量等级
			{
				CHG_STEP_CNT_MAX_ = CHG_STEP_CNT_MAX - 5000;
			}
		}
		else if(BAT_Level == BAT_Level_MAX-3)
		{
			if(Bat_Voltage_mV_Static >= VBAT_PERCENT_TAB_CHARGE_mV[BAT_Level+3])
			{
				CHG_STEP_CNT_MAX_ = CHG_STEP_CNT_MAX - 3000;
			}
		}

		if(Charge_Timecnt >= CHG_STEP_CNT_MAX_)
		{
			if(BAT_Level < BAT_Level_MAX-1)
			{
				if(Bat_Voltage_mV_Static >= BAT_PERCENT_TAB_CHARGE_mV[BAT_Level]) // 和充电电压表比较，递增电量等级
				{
					BAT_Level++;
					Charge_Timecnt=0;			// 充电状态下，未充满时，延时检测电量结束
				}
			}
			else if(BAT_Level == BAT_Level_MAX-1)
			{
				if(Bat_Voltage_mV_Static >= Voltage_V_To_mV(4.200))		// 电池电压大于4.2V，认为是充满
				{
					BAT_Level = BAT_Level_MAX;
					Charge_Timecnt = 0;
				}
				else if(Bat_Voltage_mV_Static >= Voltage_V_To_mV(4.140))	// 4.14V <= 电池电压 < 4.2V，但充电计数到达一定值，认为是充满
				{
					if(Charge_Timecnt >= CHG_STEP_CNT_MAX + 18000)
					{
						BAT_Level = BAT_Level_MAX;
						Charge_Timecnt = 0;
					}
				}
				else
				{
					if(Charge_Timecnt >= 48000)
					{
						BAT_Level = BAT_Level_MAX;
						Charge_Timecnt = 0;
					}
				}
			}
			else
			{
				Charge_Timecnt = 0;
			}
			DisCharge_Updata_Cnt = 0;
		}
	}
#endif
	else	// 未充电
	{
		Charge_Timecnt = 0;

		/* 吸烟时 */
		if(HeatStep == HEAT_STEP_PWM)
		{
			DisCharge_Timecnt = 0;

			/* 吸烟时电压突然过低，直接电量置零 */
			if(Bat_Voltage_mV_Static < Voltage_V_To_mV(3.000))
			{
				BAT_Level = 0;
			}

		}
		/* 未吸烟 */
		else
		{
			/* 上电显示期间返回 */
			if(ui_index==UI_POWER_UP)
			{
				DisCharge_Timecnt = 0;
				return;
			}
			/* 关闭电量更新返回 */
			if(F_BAT_UPDATE_OFF == 1)
			{
				DisCharge_Timecnt = 0;
				return;
			}

			/* 直接根据电压值来判断是否需要减电，检测时间也固定 */
			i = get_cur_bat_lev(Bat_Voltage_mV_Static);

			if(DisCharge_Timecnt<300)DisCharge_Timecnt++;			// 每次工作后需要3s稳定电压
			else
			{
				if(BAT_Level > 1)
				{
					if(i < BAT_Level)
					{
						if(++DisCharge_T >= 0xff)					// 检测间隔2.5s
						{
							DisCharge_T = 0;
							if(i < BAT_Level)
							{
								if(BAT_Level > 1) BAT_Level--;
							}
						}
					}
					else
					{
						DisCharge_T = 0;
					}
				}
				else	// 1%到0%，根据电压过低来判断,放在抽烟模块的工作前判断中
				{

				}
			}
		}
	}
}




