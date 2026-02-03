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

xdata uint16_t FlagSmoke;

void ScanLoadUpDown(void);

#define  GPIO_LOAD                  P2_0
#define  LOAD_UP                    GPIO_LOAD == 1
#define  LOAD_DOWN                  GPIO_LOAD == 0


void  ClearXRAM(void)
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
	}
	else
	{
        ClearXRAM();

		out_mode = OUT_MODE_POWER;
		last_mode = OUT_MODE_POWER;
		
		F_DEVICE_ON_OFF=DEVICE_ON;
		
		F_DISCREET_IN=0;
		
		F_BAT_UPDATE_OFF=1;

		UI_Index_Set(UI_POWER_UP,WorkTime_10mS_Cnt_SET_S(3));
	}
}



void my_main(void)
{
    Ram_Init();
    EA = 1;                                // 总中断允许
	while (1)
	{

		if(F_TIME_1MS)
        {
			F_TIME_1MS = 0;
            CLRWDT = 1;                      //设置以清除看门狗定时器
        }
        if(F_TIME_10MS)
        {
			F_TIME_10MS = 0;
			AD_1V18_Function();
			Charge_Funtion();

			lcd_mcg();
			key_drv();
			Sleep_Function();
	
			BAT_Level_Detect();

            ScanLoadUpDown();
			// test();
        }
		Heat_Function();
		Load_AD_Function();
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

    if(F_DEVICE_ON_OFF == DEVICE_OFF) return;   // 设备关闭期间不检测
	if(HeatStep == HEAT_STEP_PWM) return;   // 吸烟输出下不检测
    if(ui_index == UI_POWER_UP) return;   // 上电状态期间不检测
    if(ui_index == UI_DEVICE_ON || ui_index == UI_DEVICE_OFF) return;   // 设备开关状态期间不检测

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
						F_DEVICE_LOCK = Reset_Value_Normal;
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
					UI_Index_Set(UI_MAIN, WorkTime_10mS_Cnt_SET_S(1));
				}
			}
		}
	}
}



// uint8_t data1,data2;
// extern uint16_t temp;
// void test(void)
// {
// 	test_cnt++;
// 	if(test_cnt > 100)
// 	{
// 		test_cnt = 0;
// 		data1 = temp / 256;
// 		data2 = temp % 256;
// 		my_uart_send_data(0x55);
// 		my_uart_send_data(data1);
// 		my_uart_send_data(data2);
// 		// my_uart_send_data(step);
// 		// my_uart_send_data(0x11);
// 		// my_uart_send_data(0x89);
// 		// my_uart_send_data(0x76);
// 		// LED_POINT(_G,_2) = 1;
// 	}
// }

