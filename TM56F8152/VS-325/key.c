#include "prj.h"


extern uint8_t smoke_test_flag;
uint8_t last_switch = 0;


/**
 * @brief  按键扫描函数
 * @param  None
 * @retval 0 无按键事件 1 按键释放事件
 * @note   None
 * @warning 
 */
uint8_t key_scan(void)
{
	static uint8_t cnt = 0;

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

	if(key_code == S_key)
	{
		if(F_DEVICE_ON_OFF==DEVICE_ON)
		{
			if(ui_index == UI_MAIN)
			{
				out_mode++;
				if(out_mode>=2)out_mode = OUT_MODE_BOOST;
				UI_Index_Set(UI_MAIN,WorkTime_10mS_Cnt_SET_S(3));
			}
			else
			{
				UI_Index_Set(UI_MAIN,WorkTime_10mS_Cnt_SET_S(2));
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



/**
 * @brief  拨动按键扫描函数
 * @param  None
 * @retval 0 无按键事件, 1、2、3 对应按键1、2、3
 * @note   通过ADC采样按键电压判断按键状态，具体原理看原理图
 * @warning 
 */
uint8_t switch_read(void)
{
    uint8_t key_temp = 0;
    uint16_t key_ad = ADC_Sample(KEY_ADC_CH,0);
    if(800 < key_ad && key_ad< 900)		key_temp = 1;	
    else if(1330 < key_ad && key_ad< 1430)		key_temp = 2;
    else if(key_ad < 100)		key_temp = 3;

    return key_temp;
}


/**
 * @brief  拨动按键驱动函数
 * @param  None
 * @retval None
 * @note   None
 * @warning 
 */
void switch_drv(void)
{
    static uint8_t ScanCnt = 0;
    uint8_t key_temp;

    key_temp = switch_read();
    if(last_switch != key_temp)
    {
        ScanCnt++;
        if(ScanCnt >= 3)   // 按键状态稳定后处理
        { 
            if(last_switch != 1 && key_temp == 1)
            {	
                F_LEFT_MODE = 0;
                F_RIGHT_MODE = 1;
                F_MIDDLE_MODE = 0;
            }
            else if(last_switch != 2 && key_temp == 2)
            { 
                F_LEFT_MODE = 1;			
                F_RIGHT_MODE = 0;
                F_MIDDLE_MODE = 0;
            }
            else if(last_switch != 3 && key_temp == 3)	
            { 
                F_LEFT_MODE = 0;			
                F_RIGHT_MODE = 0;
                F_MIDDLE_MODE = 1;
            }

            ScanCnt = 0;	// 按键状态稳定后，重新开始计数
            last_switch = key_temp;    // 记录当前按键状态

			if((ui_index == UI_DEVICE_ON)&&(ui_step<2) || (ui_index == UI_DEVICE_OFF)&&(ui_step<2))return; // 如果还在显示开机则按键不处理
			if(ui_index == UI_POWER_UP)return; // 上电显示过程中不能进入
			if(ui_index == UI_SMOKE) return; // 吸烟状态下不处理按键

            if(F_LEFT_MODE == 1)
            {
				if(F_DEVICE_ON_OFF == DEVICE_OFF)
				{
					F_DEVICE_ON_OFF = DEVICE_ON;
					UI_Index_Set(UI_DEVICE_ON,WorkTime_10mS_Cnt_SET_S(1));
				}
            }
            if(F_MIDDLE_MODE == 1)
            {
				if(F_DEVICE_ON_OFF == DEVICE_OFF)
				{
					F_DEVICE_ON_OFF = DEVICE_ON;
					UI_Index_Set(UI_DEVICE_ON,WorkTime_10mS_Cnt_SET_S(1));
				}
            }
            if(F_RIGHT_MODE == 1)
            {
				if(F_DEVICE_ON_OFF == DEVICE_ON)
				{
					F_DEVICE_ON_OFF = DEVICE_OFF;
					UI_Index_Set(UI_DEVICE_OFF,WorkTime_10mS_Cnt_SET_S(1));
				}
            }
        }
    }
    else
    {
        ScanCnt = 0;
    }
 
}

