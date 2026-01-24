#include "main.h"
#include "prj.h"


void bsp_key_init(void)
{
	SET_REG_BITS(P2MOD10,P21MOD,PIN_L_MODE_OD_IPU);         // key，P2.1
	KEY = 1;
}


/************************************************************************************************************************************/

uint8_t Presscnt=0;			// 按键按下次数
uint8_t Presstime=0;		// 按键记忆时间
uint8_t cnt=0;

// uint32_t Short_Reset_Flag __attribute__ ((at(0x200005D0)));
uint16_t Preheat_Timecnt;


extern uint8_t smoke_test_flag;


void Key_Function(void)
{	
	if(Dis_Index == Dis_Index_Device_On || Dis_Index == Dis_Index_Device_Off) return;

	if(Presstime)
	{
		Presstime--;
		if(Presstime == 0)
		{
			if(F_KEY1_ACT == 0)
			{
				if(Presscnt == 1)
				{
					if(F_DEVICE_ON_OFF==DEVICE_ON)
					{
						if(Dis_Index == Dis_Index_Swtich_On)
						{
							if(Out_Mode==OUT_MODE_NOR) Out_Mode = OUT_MODE_POWER;
							else Out_Mode = OUT_MODE_NOR;
							Dis_Index_Set(Dis_Index_Swtich_On,WorkTime_10mS_Cnt_SET_S(3));
						}
						else
						{
							Dis_Index_Set(Dis_Index_Device_On,WorkTime_10mS_Cnt_SET_S(1));
						}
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


