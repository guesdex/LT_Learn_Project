#include "prj.h"


// uint8_t Presscnt=0;			// 按键按下次数
// uint8_t Presstime=0;		// 按键记忆时间
// uint8_t cnt=0;

// // uint32_t Short_Reset_Flag __attribute__ ((at(0x200005D0)));
// extern uint8_t smoke_test_flag;

// void key_drv(void)
// {	
// 	if(ui_index == UI_DEVICE_ON || ui_index == UI_DEVICE_OFF) return;
// 	if(ui_index == UI_SMOKE) return;

// 	if(Presstime)
// 	{
// 		Presstime--;
// 		if(Presstime == 0)
// 		{
// 			if((ui_index==UI_DEVICE_ON)&&(ui_step<2))return;//如果还在显示开机则按键不处理
// 			if(ui_index==UI_POWER_UP)return;//上电显示过程中不能进入

// 			if(F_KEY1_ACT == 0)
// 			{
// 				if(Presscnt == 1)
// 				{
// 					if(F_DEVICE_ON_OFF==DEVICE_ON)
// 					{
// 						if(ui_index == UI_MAIN)
// 						{
// 							out_mode++;
// 							if(out_mode>=2)out_mode = OUT_MODE_POWER;
// 							UI_Index_Set(UI_MAIN,WorkTime_10mS_Cnt_SET_S(3));
// 						}
// 						else
// 						{
// 							UI_Index_Set(UI_DEVICE_ON,WorkTime_10mS_Cnt_SET_S(1));
// 						}
// 					}
// 				}
// 				else if(Presscnt == 2)
// 				{
// 					if(F_DEVICE_ON_OFF==DEVICE_ON)
// 					{
// 						smoke_test_flag = !smoke_test_flag;
// 					}
// 				}
// 				else if(Presscnt == 5)
// 				{
// 					F_DEVICE_ON_OFF ^= 1;
// 					if(F_DEVICE_ON_OFF)
// 					UI_Index_Set(UI_DEVICE_ON,WorkTime_10mS_Cnt_SET_S(1));
// 					else
// 					UI_Index_Set(UI_DEVICE_OFF,WorkTime_10mS_Cnt_SET_S(1));
// 				}
// 			}

// 		}

// 	}
// 	else Presscnt = 0;


// 	/* 按键检测 */
// 	if(KEY == 0)
// 	{
// 		if(cnt<3)cnt++;
// 		else
// 		{
// 			if(F_KEY1_ACT == 0)
// 			{
// 				F_KEY1_ACT = 1;
// 				Presscnt++;
// 				Presstime = Time_10mS_Cnt_SET_S(0.4);
// 			}
// 		}
// 	}
// 	else
// 	{
// 		if(cnt)cnt--;
// 		else
// 		{
// 			if(F_KEY1_ACT == 1)
// 			{
// 				F_KEY1_ACT = 0;
// 			}
// 		}
// 	}
// }

uint8_t cnt=0;
extern uint8_t smoke_test_flag;

/**
 * @brief  按键扫描函数
 * @param  None
 * @retval 0 无按键事件 1 按键释放事件
 * @note   None
 * @warning 
 */
uint8_t key_scan(void)
{
	uint8_t i = KEY;

	if(KEY == 0)
	{
		if(cnt<3)cnt++;
		else
		{
			if(F_KEY1_ACT == 0)
			{
				F_KEY1_ACT = 1;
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
				return 1;		// 返回按键释放事件
				sleeptime = SleepDelayCnt_MAX;		// 睡眠时间重置
			}
		}
	}
	return 0;
}


/**
 * @brief  按键设置函数
 * @param  None
 * @retval 按键事件标识符
 * @note   None
 * @warning 
 */
uint8_t key_set(void)
{
	static uint8_t key_m = 0,key_time = 0;
	uint8_t key_return = 0,key_temp;

	key_temp = key_scan();		// 按键有释放才会为1，如果是长按或者无按键为0

	switch(key_m)
	{
		case 0:
			if(key_temp == S_key)		// 第一次短按进入下一状态
			{
				key_time = 0;
				key_m = 1;
			}
			else
				key_return = key_temp;	// 非短按识别为长按或者无按键
			break;

		case 1:
			if(key_temp == S_key)		// 第二次短按进入下一状态
			{
				key_m = 2;
				key_time = 0;
			}
			else
			{
				if(++key_time >= 40)	// 按键记忆时间，超过400ms视为结束，这时才返回短按按键标识符
				{
					key_return = S_key;
					key_m = 0;
				}
			}
			break;

		case 2:
			if(key_temp == S_key)		// 第三次短按进入下一状态
			{
				key_m = 3;
				key_time = 0;
			}
			else
			{
				if(++key_time >= 40)
				{
					key_return = D_key;
					key_m = 0;
				}
			}
			break;
			
		case 3:
			if(key_temp == S_key)		// 第四次短按进入下一状态
			{
				key_m = 4;
				key_time = 0;
			}
			else
			{
				if(++key_time >= 40)
				{
					key_return = T_key;
					key_m = 0;
				}
			}
			break;
			
		case 4:
			if(key_temp == S_key)		// 第五次短按直接返回五击按键
			{
				key_return = F_key;
				key_m = 0;
			}
			else
			{
				if(++key_time >= 40)
				{
					key_return = Q_key;
					key_m = 0;
				}
			}
			break;
	}
	return key_return;	// 返回按键事件标识符
}


/**
 * @brief  按键驱动函数
 * @param  None
 * @retval None
 * @note   None
 * @warning 
 */
void key_drv(void)
{
	uint8_t key_code = key_set();

	if((ui_index == UI_DEVICE_ON)&&(ui_step<2) || (ui_index == UI_DEVICE_OFF)&&(ui_step<2))return; // 如果还在显示开机则按键不处理
	if(ui_index == UI_POWER_UP)return; // 上电显示过程中不能进入
	if(ui_index == UI_SMOKE) return; // 吸烟状态下不处理按键

	if(key_code == F_key)
	{
		F_DEVICE_ON_OFF ^= 1;
		if(F_DEVICE_ON_OFF)	UI_Index_Set(UI_DEVICE_ON,WorkTime_10mS_Cnt_SET_S(1));
		else UI_Index_Set(UI_DEVICE_OFF,WorkTime_10mS_Cnt_SET_S(1));
	}
	else if(key_code == S_key)
	{
		if(F_DEVICE_ON_OFF==DEVICE_ON)
		{
			if(ui_index == UI_MAIN)
			{
				out_mode++;
				if(out_mode>=2)out_mode = OUT_MODE_POWER;
				UI_Index_Set(UI_MAIN,WorkTime_10mS_Cnt_SET_S(3));
			}
			else
			{
				UI_Index_Set(UI_DEVICE_ON,WorkTime_10mS_Cnt_SET_S(1));
			}
		}	
	}
	else if(key_code == D_key)
	{
		if(F_DEVICE_ON_OFF==DEVICE_ON)
		{
			smoke_test_flag = !smoke_test_flag;
		}	
	}
}

