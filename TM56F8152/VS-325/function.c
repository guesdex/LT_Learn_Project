#include "prj.h"


/* Timer */
uint8_t time_cnt_1ms = 0;
uint8_t time_cnt_2ms = 0;
uint8_t time_cnt_10ms = 0;


_mainFlag flag_Time1;
_mainFlag flag_1;
_mainFlag flag_2;
_mainFlag flag_3;

volatile unsigned int FlagSmoke;
volatile uint8_t out_mode = OUT_MODE_BOOST;
volatile uint8_t BAT_Level;			// 电池电量 0 - 100


Heater_STEP HeatStep;

uint8_t work_mode = 0;
uint16_t sleeptime = 0;


void test(void);
void Ram_Init(void);

void my_main(void)
{
    Ram_Init();
	while (1)
	{
		switch(work_mode)
		{
			case MODE_POWERON:
			{
				UI_Index_Set(UI_POWER_UP,WorkTime_10mS_Cnt_SET_S(3));
				work_mode = MODE_NORMAL;
			}
			break;
			case MODE_NORMAL:
			{
				if(F_TIME_1MS)
				{
					
				}
				if(F_TIME_10MS)
				{
					F_TIME_10MS = 0;
					lcd_mcg();
					key_drv();
					switch_drv();
					charge_mng();
					cal_bat_lev();
				}
				Heat_Function();
				Load_AD_Function();

				/* 检查是否需要进入低功耗模式 */
				if(ui_time_cnt > 0 || (F_CHARGE_IN && Dis_Charge_Step != 3))
				{
					sleeptime = SleepDelayCnt_MAX;
				}
				if(sleeptime == 0) work_mode = MODE_SLEEP;
			
			}
			break;
			case MODE_SLEEP:
			{
				Sleep_Function();
			}
			break;
		}
		if(F_TIME_1MS)
		{
			asm("CLRWDT");
			F_TIME_1MS = 0;			// 设置以清除看门狗定时器
		}
	}
}



void  ClearAllRAM(void)
{
	IRP = 0;	//切换到 BANK0/BANK1	
 	for(FSR = 0x20; FSR < 0x80; FSR++)
 	{
  		INDF = 0;	//清 BANK0 区域
 	}
	
 	for(FSR = 0xA0; FSR < 0xF0; FSR++)
 	{
  		INDF = 0;	//清 BANK1 区域	
 	}
	
	IRP = 1;	//切换到 BANK2	
	for(FSR = 0x20; FSR < 0x80; FSR++)
	{
		INDF = 0;	//清 BANK2 区域
	}

	//清零所有RAM完成，切换回 BANK0
	IRP = 0;RP0 = 0;RP1 = 0;	
}

// /**
//  * @brief 初始化RAM
//  * @param None
//  * @retval None
//  * @note   系统初始化设置，包括从短路中恢复数据
//  * @warning 
//  */
void Ram_Init(void)
{
    flag_1.all8bit = 0;
    flag_2.all8bit = 0;
    flag_3.all8bit = 0;

	sleeptime=SleepDelayCnt_MAX;
	PWM_ALL_Off();
	F_HEAT_ON=0;
	HeatStep=HEAT_STEP_OFF;

    /* 短路 */
	if(FlagSmoke==Reset_Value_Short)
	{
		FlagSmoke=Reset_Value_Normal;

		Goto_Short_Set();
	}
	else
	{
        // ClearXRAM();
		work_mode = MODE_POWERON;
		out_mode = OUT_MODE_BOOST;
		
		F_DISCREET_IN=0;
		
		// F_BAT_UPDATE_OFF=1;
		last_switch = switch_read();
		if(last_switch == 1)
		{
			F_DEVICE_ON_OFF=DEVICE_OFF;
		}
		else
		{
			F_DEVICE_ON_OFF=DEVICE_ON;
		}
	}
}
