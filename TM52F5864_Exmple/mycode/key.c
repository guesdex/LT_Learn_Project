#include "main.h"
#include "prj.h"


void bsp_key_init(void)
{
	KEY = 1;
	P2MOD10 = P2MOD10 & 0x0F | PIN_H_MODE_OD_IPU_WAKEUP;	// P2.1 配置为开漏上拉唤醒
}


/************************************************************************************************************************************/

uint8_t Presscnt=0;			// 按键按下次数
uint8_t Presstime=0;		// 按键记忆时间
uint8_t cnt=0;

// uint32_t Short_Reset_Flag __attribute__ ((at(0x200005D0)));
extern uint8_t smoke_test_flag;

void Key_Function(void)
{	
	if(Dis_Index == Dis_Index_Device_On || Dis_Index == Dis_Index_Device_Off) return;
	if(Dis_Index == Dis_Index_Smoke) return;

	if(Presstime)
	{
		Presstime--;
		if(Presstime == 0)
		{
			if((Dis_Index==Dis_Index_Device_On)&&(Display_Step<2))return;//如果还在显示开机则按键不处理
			if(Dis_Index==Dis_Index_PowerUp)return;//上电显示过程中不能进入

			if(F_KEY1_ACT == 0)
			{
				if(Presscnt == 1)
				{
					if(F_DEVICE_ON_OFF==DEVICE_ON)
					{
						if(Dis_Index == Dis_Index_Swtich_On)
						{
							Out_Mode++;
							if(Out_Mode>=2)Out_Mode = OUT_MODE_POWER;
							Dis_Index_Set(Dis_Index_Swtich_On,WorkTime_10mS_Cnt_SET_S(3));
						}
						else
						{
							Dis_Index_Set(Dis_Index_Device_On,WorkTime_10mS_Cnt_SET_S(1));
						}
					}
				}
				else if(Presscnt == 2)
				{
					if(F_DEVICE_ON_OFF==DEVICE_ON)
					{
						smoke_test_flag = !smoke_test_flag;
					}
				}
				else if(Presscnt == 5)
				{
					F_DEVICE_ON_OFF ^= 1;
					if(F_DEVICE_ON_OFF)
					Dis_Index_Set(Dis_Index_Device_On,WorkTime_10mS_Cnt_SET_S(1));
					else
					Dis_Index_Set(Dis_Index_Device_Off,WorkTime_10mS_Cnt_SET_S(1));
				}
			}

		}

	}
	else Presscnt = 0;


	/* 按键检测 */
	if(KEY == 0)
	{
		if(cnt<3)cnt++;
		else
		{
			if(F_KEY1_ACT == 0)
			{
				F_KEY1_ACT = 1;
				Presscnt++;
				Presstime = Time_10mS_Cnt_SET_S(0.4);
			}
		}
	}
	else
	{
		if(cnt)cnt--;
		else
		{
			if(F_KEY1_ACT == 1)
			{
				F_KEY1_ACT = 0;
			}
		}
	}
}


