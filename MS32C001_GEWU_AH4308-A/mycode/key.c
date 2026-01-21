#include "main.h"
#include "prj.h"


void APP_ConfigKEY(void)
{
    /* Enable GPIOA clock */
    LL_IOP_GRP1_EnableClock(LL_IOP_GRP1_PERIPH_GPIOA);

    /* Configure PA1 in output mode */
    LL_GPIO_SetPinMode(PORT_KEY, PIN_KEY, LL_GPIO_MODE_INPUT);
    
    /* Default (after reset) is  pull */
    LL_GPIO_SetPinPull(PORT_KEY, PIN_KEY, LL_GPIO_PULL_UP);

}


/************************************************************************************************************************************/

uint8_t Presscnt=0;			// 按键按下次数
uint8_t Presstime=0;		// 按键记忆时间

uint32_t Short_Reset_Flag __attribute__ ((at(0x200005D0)));
uint16_t Preheat_Timecnt;


extern uint8_t smoke_test_flag;


void Key_Function(void)
{
static uint8_t cnt=0;
static uint8_t long_cnt=0;

	if((Dis_Index==Dis_Index_Device_On)&&(Display_Step<2))return;//如果还在显示开机则按键不处理
	if((Dis_Index==Dis_Index_Smoke))return;			// 吸烟时不能按键
/* 按键处理 */
	if(Presstime)
	{
		Presstime--;

		if(Presstime == 0)			// 结束按键操作
		{
			if((Dis_Index==Dis_Index_Device_On)&&(Display_Step<2))return;//如果还在显示开机则按键不处理
			if(Dis_Index==Dis_Index_PowerUp)return;//上电显示过程中不能进入充电

			if(F_KEY1_ACT == 0)		// 按键松开
			{
				if(Presscnt == 1)
				{
					if(F_DEVICE_ON_OFF==DEVICE_ON && (Dis_Index != Dis_Index_Smoke_TimeOut))	
					{
						if(F_PRE_HEAT)
						{
							F_PRE_HEAT = 0;
						}
						else
						{
							Dis_Index_Set(Dis_Index_Swtich_On, WorkTime_10mS_Cnt_SET_S(2));
						}
					}
					// if(F_DEVICE_ON_OFF==DEVICE_ON)	
					// {
					// 	smoke_test_flag = !smoke_test_flag;
					// }
				}
				else if(Presscnt == 2)
				{
					if(F_DEVICE_ON_OFF==DEVICE_ON)				// 屏幕开机状态
					{
						if(HeatStep == HEAT_STEP_OFF)
						{
							F_HEAT_ON = 1;
							HeatStep = HEAT_STEP_OFF;
							PWM_ALL_Off();
							Dis_Index_Set(Dis_Index_PreHeat, WorkTime_10mS_Cnt_SET_S(2));
							F_PRE_HEAT = 1;
							F_PUFF_MIC = 0;
							// Dis_Index_Set(Dis_Index_LowBat, WorkTime_10mS_Cnt_SET_S(10));
							Preheat_Timecnt=0;
							Short_Reset_Flag=(uint32_t)(Reset_Value_Short);			// 短路重载标志
						}
					}
				}
				else if(Presscnt == 3)			// 切换功率
				{
					if(F_DEVICE_ON_OFF == DEVICE_ON)
					{
						if(Dis_Index == Dis_Index_Smoke)			// 吸烟时无法切换
						{

						}
						else
						{
							if(++Out_Mode > OUT_MODE_CLOUDS) Out_Mode = OUT_MODE_FLAVOR;
							Dis_Index_Set(Dis_Index_Charge_OutMode, WorkTime_10mS_Cnt_SET_S(2));
						}
					}
				}
				else if(Presscnt == 4)
				{
					if(F_DEVICE_ON_OFF==DEVICE_ON)	
					{
						Dis_Index_Set(Dis_Index_Smoke_TimeOut, WorkTime_10mS_Cnt_SET_S(3));
					}
				}
			}

		}
	}
	else Presscnt=0;

	/* 抽烟超时长按归零 */
	if(Dis_Index == Dis_Index_Smoke_TimeOut)
	{
		if(KEY_READ()==0)
		{
			if(long_cnt<0xff)long_cnt++;
			if(long_cnt >= 100)		// 1s
			{
				BlinkerCnt=0;
				Dis_Index_Set(Dis_Index_Smoke_TimeOut, WorkTime_10mS_Cnt_SET_S(3));
			}
		}
		else
		{
			if(long_cnt>10)long_cnt-=10;
			else long_cnt=0;
		}
	}


/* 按键检测 */
	if(KEY_READ()==0)                // 按键按下
	{
		if(cnt<3)cnt++;                 // 消抖
		else
		{
			if(F_KEY1_ACT==0)           // 按键刚按下
			{
				F_KEY1_ACT=1;           // 设置按键活动状态

                Presscnt++;
				Presstime = Time_10mS_Cnt_SET_S(0.5);

				sleeptime = SleepDelayCnt_MAX;

				if(Presscnt >= 5)
				{
					Presscnt=0;
					Presstime=0;

					if(F_CHARGE_IN)
					{

					}
					else				// 非充电状态下，才能开关机
					{
						F_DEVICE_ON_OFF^=1;						// 开关状态切换
						if(F_DEVICE_ON_OFF == DEVICE_ON)
						{
							Dis_Index_Set(Dis_Index_Device_On, WorkTime_10mS_Cnt_SET_S(1));
						}
						else
						{
							Dis_Index_Set(Dis_Index_Device_Off, WorkTime_10mS_Cnt_SET_S(1));
						}
						return;
					}
				}

				if(Dis_Index==Dis_Index_PowerUp)return;//上电显示过程中不能抽烟
				if(Dis_Index==Dis_Index_Short)return;//短路提示时不能抽烟
				if(F_DEVICE_ON_OFF==DEVICE_OFF)return;


				if(Dis_Index == Dis_Index_PreHeat)	// 预热状态下，有按键按下，直接结束
				{
					Dis_Index_Set(Dis_Index_OFF, WorkTime_10mS_Cnt_SET_S(0));
				}
				else
				{
					if(Dis_Index == Dis_Index_Smoke_TimeOut_1)
					{

					}
					else
					{
						// Dis_Index_Set(Dis_Index_OutMode_1,WorkTime_10mS_Cnt_SET_S(2));
						// Dis_Mode_Flag=0;
					}
				}
				F_HEAT_ON=0;
				HeatStep=HEAT_STEP_OFF;
				PWM_ALL_Off();
			}
		}
	}
	else
	{
		if(cnt)cnt--;
		else
		{
			if(F_KEY1_ACT==1)           // 按键刚松开
			{
				F_KEY1_ACT=0;

				if(Dis_Index == Dis_Index_Smoke)
				{
					if(F_PUFF_MIC == 0)		// 检测到抽烟停止
					{
						Dis_Index_Set(Dis_Index_Smoke_Stop, WorkTime_10mS_Cnt_SET_S(3));
						F_HEAT_ON = 0;
						HeatStep = HEAT_STEP_OFF;
						PWM_ALL_Off();
					}
				}
			}
		}

	}
}


