#include "prj.h"



uint8_t Dis_Charge_Step;		// 充电状态步骤

uint16_t charge_ad;

/**
 * @brief  充电头检测函数
 * @param  None
 * @retval None
 * @note   充电头检测函数，用于检测充电头是否插入
 * @warning  None
 */
void charge_in_detect(void)
{
    static uint8_t cnt=0;

	charge_ad = ADC_Sample(ADC_CHARGE_PB6,0);
    
	if(charge_ad > 2000)
    {
        if(cnt < 30)cnt++;
        else F_CHARGE_IN = 0;
    }
    else
    {
        if(cnt)cnt--;
        else F_CHARGE_IN = 1;
    }
}



/**
 * @brief  充电功能函数
 * @param  None
 * @retval None
 * @note   充电功能函数，用于检测充电头是否插入，插入与拔出的动画显示，以及充电是否完成
 * @warning  None
 */
void charge_mng(void)
{
    uint8_t i;
    static uint16_t fullcnt = 0;            // 充电检测完成计数
    static uint16_t full_dis_cnt = 0;       // 充电显示完成计数，递减，到0时，充电完成


    charge_in_detect();

    if(ui_index == UI_POWER_UP) return;      // 上电时执行显示动画期间，不执行充电功能

	/* 充电头插入与拔出后显示操作 */
    if(F_CHARGE_IN)
    {
        if(F_CHARGE_IN_ACT == 0)				// 刚插入后操作
        {
            F_CHARGE_IN_ACT = 1;

            if(ui_index == UI_POWER_UP) return;      // 上电时执行显示动画期间，不显示充电

            UI_Index_Set(UI_CHARGER_IN,WorkTime_10mS_Cnt_SET_S(3));      // 上电时执行显示动画后，执行充电动画
            // F_BAT_UPDATE_OFF = 1;
            Dis_Charge_Step = 0;
            fullcnt = 0;
        }
    }
    else
    {
        if(F_CHARGE_IN_ACT == 1)				// 充电头刚拔出后操作
        {
            F_CHARGE_IN_ACT = 0;
            if(F_DEVICE_ON_OFF == DEVICE_ON)
			{
				UI_Index_Set(UI_MAIN, WorkTime_10mS_Cnt_SET_S(3));
			}
            else
			{
				UI_Index_Set(UI_OFF,WorkTime_10mS_Cnt_SET_S(0));
			}
            Dis_Charge_Step = 0;
        }
        fullcnt = 0;
    }

	/* 充电头插入后，检测充电是否完成 */
	if(F_CHARGE_IN_ACT)
	{
		i=0;

		if(bat_volt>Voltage_V_To_mV(4.150))       // 检测到充电完成且电池电压大于4.130V
		{
			i=1;
		}
		
		if(i)
		{
			if(fullcnt<6000)fullcnt++;//if(fullcnt<50)fullcnt++;            // 持续检测60s
			else
			{
				if(F_CHARGE_FULL==0)
				{
					F_CHARGE_FULL=1;                    // 充电完成
				}
			}
		}
		else
		{
			if(fullcnt>100)
				fullcnt-=100;
			else
				fullcnt=0;
			//F_CHARGE_FULL=0;
		}
	}

	if(F_CHARGE_IN_ACT)
	{
		if(Dis_Charge_Step==0)
		{
			Dis_Charge_Step++;
			F_CHARGE_FULL=0;
			fullcnt=0;
			full_dis_cnt=FULL_MAX_T;
			if(BAT_Level==BAT_Level_MAX)                // 再检测电量是否充满
			{
				full_dis_cnt=FULL_DIS_T;//10300;        // 3.3s
				Dis_Charge_Step=2;//3;
			}
		}
		else if(Dis_Charge_Step==1)                 // 上一步没检测到就一直检测
		{
			if(BAT_Level==BAT_Level_MAX)
			{
				full_dis_cnt=FULL_DIS_T;//10300;
				Dis_Charge_Step=2;//3;
			}
		}
		else if(Dis_Charge_Step==2)
		{
			if(full_dis_cnt)full_dis_cnt--;         // 3.3s倒计时
			if(full_dis_cnt==0)
			{
				Dis_Charge_Step=3;                  // 充电完成
			}
		}
	}
}


