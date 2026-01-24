#include "main.h"
#include "prj.h"



const uint16_t _Vref_mV = 2000;  // 2V参考电压值，单位：mV

const uint16_t Discharge_time_Cnt_MAX[Discharge_time_Cnt_Num]={99,170,103,420};//{99,128,103,400};//{99,117,159,472};//
uint16_t Discharge_time_Cnt[Discharge_time_Cnt_Num];
static uint16_t BuffTab[4];
uint16_t AD_1V2_16ms;
uint16_t volatile Bat_Voltage_Static_AD;             // 参考电压的AD转换值
uint16_t volatile Bat_Voltage_mV_Static;             // 电源电压的实际电压值（mV）

volatile uint8_t BAT_Level;
uint8_t Discharge_Update_Cnt;


/* 电池电压百分比表 */
const uint8_t BAT_PERCENT_TAB[21] = {
	0,
	5,
	10,
	15,
	20,
	25,
	30,
	35,
	40,
	45,
	50,
	55,
	60,
	65,
	70,
	75,
	80,
	85,
	90,
	95,
	100,//99,//
};


/* 电池电压比较表（充电状态） */
const uint16_t	BAT_PERCENT_TAB_CHARGE_mV[21] = {
	(3350),//0
	(3630),//5
	(3650),//10
	(3690),//15
	(3830),//20
	(3840),//25/////
	(3850),//30
	(3870),//35
	(3900),//40
	(3940),//45
	(3950),//50/////
	(3960),//55
	(3990),//60
	(4010),//65
	(4090),//70
	(4100),//75/////
	(4110),//80
	(4120),//85
	(4130),//90
	(4135),//95
	(4200),//100
};



/* 电池电压比较表（放电状态） */
const uint16_t	BAT_PERCENT_TAB_DISCHARGE_mV[21] = {
	(3250),//0
	(3510),//5
	(3585),//10
	(3625),//15
	(3645),//20
	(3665),//25/////
	(3675),//30
	(3690),//35
	(3710),//40
	(3720),//45
	(3735),//50/////
	(3750),//55
	(3765),//60
	(3790),//65
	(3810),//70
	(3840),//75/////
	(3870),//80
	(3900),//85
	(3945),//90
	(3995),//95
	(4080),//100
};



/**
* @brief   	通过2V参考电压计算电源电压
* @param   	None
* @retval  	Bat_Voltage_mV_Static：电源电压的实际电压值（mV）
* @note        通过平均滤波和滑动窗口滤波，得到电源电压的实际电压值（mV）
* @warning     8个计数周期
*/
void AD_2V_Function(void)
{
static uint16_t adbuff;
static uint8_t cnt;
uint16_t buffad;

	//LL_GPIO_SetOutputPin(PORT_TEST_PIN,PIN_TEST_PIN);
	buffad=adc_get_value(AD_CH_2V);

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



volatile uint16_t Bat_Voltage_mV_Static_Delay;             // 电源电压的实际电压值（mV），用于上电时的初始电量检测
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
	// Bat_Voltage_mV_Static_Delay = buff;
	for(i=0;i<BAT_Level_MAX;i++)
	{
		if(buff<BAT_PERCENT_TAB_DISCHARGE_mV[i])//BAT_PERCENT_TAB_CHARGE[i])
			break;
	}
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

	static uint8_t DisCharge_Updata_Cnt = 0;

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
				if(BAT_Level < BAT_Level_MAX-1)
				{
					if(Bat_Voltage_mV_Static >= BAT_PERCENT_TAB_CHARGE_mV[BAT_Level]) // 和充电电压表比较，递增电量等级
					{
						BAT_Level++;
						Charge_Timecnt=0;			// 充电状态下，未充满时，延时检测电量结束
					}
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
				DisCharge_Updata_Cnt = 0;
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

#if 0	// 吸烟时，根据输出模式，来判断当前需要检测的时间，输出越高，检测时间越短
			if(F_PRE_HEAT) i = 1;
			else
			{
				if(Out_Mode == OUT_MODE_1) i = 2;
				else if(Out_Mode == OUT_MODE_2) i = 3;
				else if(Out_Mode == OUT_MODE_3) i = 4;
				else if(Out_Mode == OUT_MODE_4) i = 5;
				else if(Out_Mode == OUT_MODE_5) i = 6;
			}

			if(i < Discharge_time_Cnt_Num)
			{
				DisCharge_time_cnt[i]++;
				if(DisCharge_time_cnt[i] >= Discharge_time_Cnt_MAX[i])
				{
					DisCharge_time_cnt[i] = 0;
					if(DisCharge_Updata_Cnt<0xff) DisCharge_Updata_Cnt++;
				}
			}
#endif
		}
		/* 未吸烟 */
		else
		{
			/* 上电显示期间返回 */
			if(Dis_Index==Dis_Index_PowerUp)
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

#if 0		// 未吸烟时，根据上面输出模式决定的检测时间，来判断是否需要减电
			if(BAT_Level > 1)
			{
				/* 如果电池电压低于当前电量等级的电压，且抽吸时间超过一定值，电量等级减一 */
				if(Bat_Voltage_mV_Static < BAT_PERCENT_TAB_DISCHARGE_mV[BAT_Level])
				{
					if(DisCharge_Updata_Cnt > DisCharge_Updata_Cnt_MIN)
					{
						DisCharge_Updata_Cnt -= DisCharge_Updata_Cnt_MIN;
						if(BAT_Level > 1) BAT_Level--;
					}
				}
				else
				{
					/* 如果抽吸时间过长，直接更新电量 */
					if(DisCharge_Updata_Cnt > DisCharge_Updata_Cnt_MAX)
					{
						DisCharge_Updata_Cnt -= DisCharge_Updata_Cnt_MAX;
						if(BAT_Level > 1) BAT_Level--;
					}
				}
			}
#endif

			/* 直接根据电压值来判断是否需要减电，检测时间也固定 */
			if(DisCharge_Timecnt<300)DisCharge_Timecnt++;			// 每次工作后需要3s稳定电压
			else
			{
				if(BAT_Level > 1)
				{
					if(Bat_Voltage_mV_Static < BAT_PERCENT_TAB_DISCHARGE_mV[BAT_Level])
					{
						if(++DisCharge_T >= 0xff)					// 检测间隔2.5s
						{
							DisCharge_T = 0;
							if(BAT_Level > 1) BAT_Level--;
						}
					}
					else
					{
						DisCharge_T = 0;
					}
				}
				else	// 1%到0%，根据电压过低来判断
				{

				}
			}
		}
	}
}

