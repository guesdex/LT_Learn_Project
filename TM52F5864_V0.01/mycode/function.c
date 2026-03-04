#include "prj.h"


/* Timer */
uint8_t time_cnt_1ms = 0;
uint8_t time_cnt_2ms = 0;
uint8_t time_cnt_10ms = 0;
uint16_t time_test_cnt = 0;


_mainFlag flag_Time1;
_mainFlag flag_1;
_mainFlag flag_2;
_mainFlag flag_3;

RunLoad_TypeDef RunLoad;

xdata volatile uint16_t FlagSmoke;
xdata volatile uint8_t BAT_Level;			// 电池电量 0 - 100
xdata volatile uint8_t out_mode;

Heater_STEP HeatStep;
uint8_t work_mode = 0;
uint16_t sleeptime = 0;
uint16_t res_time;		// 开机时间


void ClearXRAM(void);
void Ram_Init(void);
void ScanLoadUpDown(void);

#define  GPIO_LOAD                  P2_0
#define  LOAD_UP                    GPIO_LOAD == 1
#define  LOAD_DOWN                  GPIO_LOAD == 0



void my_main(void)
{
    Ram_Init();
    EA = 1;                                // 总中断允许
	while (1)
	{
		switch(work_mode)
		{
			case MODE_POWERON:
			{
				if(res_time)
				{
					LED_All_Set(0Xff);
					if(F_TIME_10MS)
					{
						F_TIME_10MS = 0;
						if(res_time < 200) cal_bat_lev();
						else if(res_time < 300) ScanLoadUpDown();
					}
				}
				else
				{					
					LED_All_Set(0X00);
					ui_index = UI_OFF;        // 显示清零
					if(USB_CON==1 || MIC==1)
					{
						work_mode = MODE_NORMAL;
						ui_time_cnt = 50;
					}
					else
					{
						work_mode = MODE_SLEEP;
					}
				}
			}
			break;
			case MODE_NORMAL:
			{
				if(F_TIME_10MS)
				{
					F_TIME_10MS = 0;
					charge_mng();		// 充电管理
					key_drv();			// 按键处理
					cal_bat_lev();		// 电池电压检测
					lowbat_check();		// 检测工作中电池是否过低
					lcd_mcg();			// led管理切换
					ScanLoadUpDown();	// 烟弹插拔检测
				}
				Heat_Function();	// 加热管理
				Load_AD_Function();	// 输出期间负载电压检测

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
			CLR_WDT;    	// clear watchdog if watchdog enable
			F_TIME_1MS = 0;
		}
	}
}


void ClearXRAM(void)
{
	unsigned int  xdata * data l_p_ucXdata;
	unsigned int  idata i;
	
	l_p_ucXdata = 0xFD00;
	for(i = 0;i < 768;i++)
	{
		*(l_p_ucXdata++) = 0x00;	
	}
}

/**
 * @brief 初始化RAM
 * @param None
 * @retval None
 * @note   系统初始化设置，包括从短路中恢复数据
 * @warning 
 */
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
		work_mode = MODE_NORMAL;
	}
	else
	{
        ClearXRAM();

		out_mode = OUT_MODE_POWER;
		last_mode = OUT_MODE_POWER;
		work_mode = MODE_POWERON;
		res_time = 300;
		
		F_DEVICE_ON_OFF=DEVICE_ON;
		
		F_DISCREET_IN=0;
		
		F_BAT_UPDATE_OFF=1;
		UI_Index_Set(UI_OFF,WorkTime_10mS_Cnt_SET_S(0));        // 显示清零
	}
}



void m_memset(void * p1, uint8_t c, uint16_t n)
{
	xdata char *p;
	p = p1;
	if(n == 0 || p1 == NULL)
    {
        return;
    }
	while(n--)
		*p++ = c;
}

/**
 * @brief  扫描加密烟弹状态函数
 * @param  无
 * @retval 无
 * @note   扫描负载上、下状态，判断是否接入或移除负载
 * @warning 无
 */
void ScanLoadUpDown(void)     
{
	uint8_t read_ret = 0;
	uint16_t temp1,temp2;

	if(HeatStep == HEAT_STEP_PWM) return;   // 吸烟输出下不检测

	PIN_ADC1_SET_WAKEUP();

	RunLoad.LoadNew = 0;
	if(LOAD_DOWN) 
	{
		RunLoad.LoadNew |= 0x01;
	}

	if(RunLoad.LoadNew != RunLoad.LoadOld)
	{
		RunLoad.LoadCnt++;
		if(RunLoad.LoadCnt >= 10)
		{
			RunLoad.LoadCnt = 0;
			RunLoad.LoadOld = RunLoad.LoadNew;
			if(RunLoad.LoadNew == 0x01 )	//接入负载
			{
				if(F_LOAD_TOUCH == 0)
				{
					PIN_ADC1_SET_ADC();		//adc口配置
					Delay_16nop();
					FlagSmoke = Reset_Value_Short;				//LVR复位标志位
					PWM1_HEAT_ON();
                    PWM2_HEAT_ON();
					temp1 = ADC_Sample(ADC1_CH_P2_1,0);
					temp2 = ADC_Sample(ADC2_CH_P1_5,0);					
					PWM1_HEAT_OFF();
					PWM2_HEAT_OFF();
					if(temp1 < LOW_OR_SHORT_AD_CHECK_R || temp2 < LOW_OR_SHORT_AD_CHECK_R)	//短路检测
					{
						Goto_Short_Set();
						return;
					}
					FlagSmoke = 0;
					
					// ChangeFRC();
					Prg_IO_Init_Prog();
					Prg_TM0_Init_Prog();
					Prg_CMPinit_Prog();
					read_ret = BM1A02_EEPROM_Read_WithRetry(0x30, &param_read,sizeof(param_read),3);
					if(read_ret == SUCCESS)
					{
						F_LOAD_TOUCH = 1;
						out_mode = param_read.gear_mode;
                        UI_Index_Set(UI_MAIN, WorkTime_10mS_Cnt_SET_S(3));
                        // Dig_Number(RunLoad.LoadNew);
						F_DEVICE_ON_OFF = DEVICE_ON;
					}
					else
					{
						m_memset(&param_read, 0, sizeof(param_read));  // 全部元素清0
					}
				}            
			}
			else if(RunLoad.LoadNew == 0)   //移走负载
			{
				if(F_LOAD_TOUCH)
				{
					F_LOAD_TOUCH = 0;
					m_memset(&param_read, 0, sizeof(param_read));  // 全部元素清0
					UI_Index_Set(UI_OPEN_LOAD, WorkTime_10mS_Cnt_SET_S(1));
				}
			}
		}
	}
}




