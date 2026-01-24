#include "main.h"
#include "prj.h"



uint16_t test_cnt = 0;


void Ram_Init(void);
void test(void);
/******************************************************************************************
** 函数名称: main
** 函数描述: main函数   
** 输入参数: 无
** 输出参数: 无 
*******************************************************************************************/
void main()
{
	bsp_clock_init();                      // 系统快钟16.5888 div 1 
	bsp_timer2_init();                     // 定时器2初始化
	// bsp_usart1_init();                      // 串口初始化
	// my_uart_init();                      // 软串口初始化
	// bsp_adc_init();                       // ADC初始化
	bsp_key_init();                       // 按键初始化
	bsp_led_init();                       // LED初始化
	EA = 1;                                // 总中断允许

	Ram_Init();
	while (1)
	{
		Time_Set_and_Clear();

		if(F_TIME_2MS)
        {
            CLRWDT = 1;                      //设置以清除看门狗定时器
			
        }

        if(F_TIME_10MS)
        {
			// AD_2V_Function();
			// Charge_Funtion();

			DisplayFunction();
			Key_Function();
	
			// BAT_Level_Detect();

//			test();
        }
		// Heat_Function();
		// Load_AD_Function();
	}
}


uint8_t data1,data2,data3,data4;
uint8_t step = 0;
extern uint16_t time_test_cnt;

void test(void)
{

	test_cnt++;
	if(test_cnt > 500)
	{
		step++;
		test_cnt = 0;
		Dis_Index_Set(Dis_Index_Swtich_On, WorkTime_10mS_Cnt_SET_S(3));
	}
		// data1 = time_test_cnt / 256;
		// data2 = time_test_cnt % 256;
		// my_uart_send_data(0x55);
		// my_uart_send_data(data1);
		// my_uart_send_data(data2);
		// my_uart_send_data(step);
		// my_uart_send_data(0x11);
		// my_uart_send_data(0x89);
		// my_uart_send_data(0x76);
		// LED_POINT(_G,_2) = 1;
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
	// sleeptime=SleepDelayCnt_MAX;
	// PWM_ALL_Off();
	// F_HEAT_ON=0;
	// HeatStep=HEAT_STEP_OFF;
	
	// Read_1V2_mV();

	// // Test_RGB_Cnt=0;
	
    // /* 从短路中恢复数据 */
	// Short_Reset_Flag&=0x0000ffff;
	// if(Short_Reset_Flag==Reset_Value_Short)
	// {
	// 	Short_Reset_Flag=(uint32_t)(Reset_Value_Normal);

	// 	Data_Download_Short();

	// 	Goto_Short_Set();

	// 	F_POWERUP_LEVEL_ACT=1;
	// }
	// else
	{
		Out_Mode=OUT_MODE_POWER;
		
		F_DEVICE_ON_OFF=DEVICE_ON;
		
		F_DISCREET_IN=0;

		F_POWERUP_LEVEL_ACT=0;
		
		F_BAT_UPDATE_OFF=1;

		// Dis_Index_Set(Dis_Index_PowerUp,WorkTime_10mS_Cnt_SET_S(2));
	}
}
