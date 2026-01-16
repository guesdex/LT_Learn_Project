#include "main.h"
#include "prj.h"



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
	(3300),//0
	(3630),//5
	(3650),//10
	(3690),//15
	(3730),//20
	(3740),//25/////
	(3750),//30
	(3800),//35
	(3810),//40
	(3840),//45
	(3850),//50/////
	(3860),//55
	(3900),//60
	(3920),//65
	(3990),//70
	(4000),//75/////
	(4010),//80
	(4040),//85
	(4060),//90
	(4080),//95
	(4090),//100
};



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
static uint16_t DisCharge_Timecnt=0,Charge_Timecnt=0;
static uint8_t Discharge_T;
uint8_t i;
uint16_t CHG_Step_CNT_MAX_;

//	if(Bat_Voltage_Static_AD>AD_VCC_mV_TO_Vref(2500))//无论什么模式如果电压过低，则电量置0
//			BAT_Level=0;

	//if((F_CHARGE_IN)&&(F_CHARGE_FAULT==0))
	if(F_CHARGE_IN)
	{//插入充电状态且无充电电压异常
		DisCharge_Timecnt=0;
		Discharge_T=0;


		if(HeatStep==HEAT_STEP_PWM) return;//如果充电状态时有吸烟，则电量不做递增检测

		/* 充电状态下，根据电池电压递增电池电量等级 */
		if(Bat_Voltage_mV_Static>=Voltage_V_To_mV(3.500))
		{
			if(Charge_Timecnt<0xffff)Charge_Timecnt++;

			CHG_Step_CNT_MAX_=CHG_Step_CNT_MAX;

			if(Charge_Timecnt >= CHG_Step_CNT_MAX_)//CHG_Step_CNT_MAX)//11200)//12500)//
			{
				if(BAT_Level<BAT_Level_MAX-1)
				{
					//if((Bat_Voltage_mV_Static-Bat_Voltage_mV_Static_buff)>Voltage_V_To_mV(0.020))
					if(Bat_Voltage_mV_Static>=BAT_PERCENT_TAB_CHARGE_mV[BAT_Level])			// 与电池电压比较表中的电压值比较
					{
						//Bat_Voltage_mV_Static_buff=Bat_Voltage_mV_Static;
						
						BAT_Level++;
						Charge_Timecnt=0;
					}
				}
				else if(BAT_Level==(BAT_Level_MAX-1))
				{
					if(Bat_Voltage_mV_Static>=Voltage_V_To_mV(4.200))//(4.230))			// 大于一定电压电量满电
					{
						BAT_Level = BAT_Level_MAX;
						Charge_Timecnt=0;
					}
					else if(Bat_Voltage_mV_Static>=Voltage_V_To_mV(4.140))
					{
						if(Charge_Timecnt >= (CHG_Step_CNT_MAX+18000))//36000)		// 充电状态下，电池电压超过4.140V，且充电时间超过18000ms，认为电池满电
						{
							BAT_Level = BAT_Level_MAX;
							Charge_Timecnt=0;
						}
					}
					else				// 充电状态下，电池电压低于4.140V，且充电时间超过48000ms，认为电池满电
					{
						if(Charge_Timecnt >= (48000))//36000)
						{
							BAT_Level = BAT_Level_MAX;
							Charge_Timecnt=0;
						}
					}
				}
				else
				{
					Charge_Timecnt=0;
				}
				Discharge_Update_Cnt=0;
			}
		}
		else
		{
			Charge_Timecnt=0;
		}
	}

	/* 没有充电头插入时，根据电池电压递减电池电量等级 */
	else
	{
		Charge_Timecnt=0;


		/* 吸烟输出模式下，检测电池电压是否过低 */
		if(HeatStep==HEAT_STEP_PWM)
		{
			DisCharge_Timecnt=0;
			//Discharge_T=0;
			
			//在吸烟的时候如果电压突然过低，则电量置0
			//if(Bat_Voltage_Static_AD>AD_VCC_mV_TO_Vref(3000))
			if(Bat_Voltage_mV_Static<Voltage_V_To_mV(3.000))
				BAT_Level=0;

			i=0xff;
			if(F_PRE_HEAT==1)
			{
				i=3;
			}
			else
			{
				if(Out_Mode==OUT_MODE_1)
				{
					i=0;
				}
				else if(Out_Mode==OUT_MODE_2)
				{
					i=1;
				}
				else if(Out_Mode==OUT_MODE_3)
				{
					i=2;
				}
			}
			if(i<Discharge_time_Cnt_Num)
			{
				Discharge_time_Cnt[i]++;
				if(Discharge_time_Cnt[i]>=Discharge_time_Cnt_MAX[i])
				{
					Discharge_time_Cnt[i]=0;
					if(Discharge_Update_Cnt<0xff)Discharge_Update_Cnt++;
				}
			}
		}
		else
		{//在不吸烟的时候判断电量
			if(Dis_Index==Dis_Index_PowerUp)
			{
				DisCharge_Timecnt=0;
				return;
			}
			
			if(F_BAT_UPDATE_OFF==1)
			{
				DisCharge_Timecnt=0;
				return;
			}

			if(DisCharge_Timecnt<300)DisCharge_Timecnt++;
			else	// 每时间间隔直接用判断电池电压判断电量，小于电压表中的电压值，则电量减1%
			{
				if(BAT_Level>1)
				{
					if(Bat_Voltage_mV_Static<BAT_PERCENT_TAB_DISCHARGE_mV[BAT_Level])
					{
						if(++Discharge_T>=0xff)
						{
							Discharge_T=0;
							//Discharge_Update_Cnt=0;
							if(BAT_Level>1)BAT_Level--;
						}
					}
					else
					{
						Discharge_T=0;
					}
				}
				else
				{
					//1%到0%的判断利用电压过低判断
				}
			}
		}
	}
}



