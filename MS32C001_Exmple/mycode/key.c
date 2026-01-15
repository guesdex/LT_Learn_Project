#include "main.h"
#include "prj.h"


volatile uint8_t key_flag = 0;

void APP_ConfigKEY(void)
{
    /* Enable GPIOA clock */
    LL_IOP_GRP1_EnableClock(LL_IOP_GRP1_PERIPH_GPIOA);

    /* Configure PA1 in output mode */
    LL_GPIO_SetPinMode(PORT_KEY, PIN_KEY, LL_GPIO_MODE_INPUT);
    
    /* Default (after reset) is  pull */
    LL_GPIO_SetPinPull(PORT_KEY, PIN_KEY, LL_GPIO_PULL_UP);

}



uint8_t Presscnt=0;			// 按键按下次数
uint8_t Presstime=0;		// 按键记忆时间
uint8_t testflag = 0;
uint32_t Short_Reset_Flag __attribute__ ((at(0x200005D0)));
uint16_t Preheat_Timecnt;


extern uint8_t smoke_test_flag;


void Key_Function(void)
{
static uint8_t cnt=0;
static uint8_t long_cnt=0;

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
					// Dis_Index_Set(Dis_Index_Swtich_On, WorkTime_10mS_Cnt_SET_S(2));
					smoke_test_flag = !smoke_test_flag;
				}
				else if(Presscnt == 2)
				{
					if(F_DEVICE_ON_OFF==DEVICE_ON)
					{
						if(HeatStep == HEAT_STEP_OFF)
						{
							F_HEAT_ON = 1;
							HeatStep = HEAT_STEP_OFF;
							PWM_ALL_Off();
							Dis_Index_Set(Dis_Index_PreHeat, WorkTime_10mS_Cnt_SET_S(6));
							F_PRE_HEAT = 1;
							F_PUFF_MIC = 0;
							// Dis_Index_Set(Dis_Index_LowBat, WorkTime_10mS_Cnt_SET_S(10));
							Preheat_Timecnt=0;
							Short_Reset_Flag=(uint32_t)(Reset_Value_Short);
						}
					}
				}
				else if(Presscnt == 3)
				{
					if(F_DEVICE_ON_OFF == DEVICE_ON)
					{
						if(Dis_Index == Dis_Index_Smoke)
						{

						}
						else
						{
							if(++Out_Mode > OUT_MODE_5) Out_Mode = OUT_MODE_1;
							Dis_Index_Set(Dis_Index_Charge_OutMode, WorkTime_10mS_Cnt_SET_S(0));
						}
					}
				}
				else if(Presscnt == 4)
				{

				}
			}

		}
	}
	else Presscnt=0;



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
					else
					{
						F_DEVICE_ON_OFF = !F_DEVICE_ON_OFF;
						if(F_DEVICE_ON_OFF)
						{
							Dis_Index_Set(Dis_Index_Device_On, WorkTime_10mS_Cnt_SET_S(1));
						}
						else
						{
							Dis_Index_Set(Dis_Index_Device_Off, WorkTime_10mS_Cnt_SET_S(1));
						}
					}
				}

				if(Dis_Index==Dis_Index_PowerUp)return;//上电显示过程中不能抽烟
				if(Dis_Index==Dis_Index_Short)return;//短路提示时不能抽烟
				if(F_DEVICE_ON_OFF==DEVICE_OFF)return;


				if(Dis_Index == Dis_Index_PreHeat)	// 预热状态下，有按键按下，直接结束
				{
					Dis_Index_Set(Dis_Index_Device_Off, WorkTime_10mS_Cnt_SET_S(0));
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
			if(F_KEY1_ACT==1)           // 按键第一次松开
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


