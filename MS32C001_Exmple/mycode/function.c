#include "main.h"
#include "prj.h"



_mainFlag flag_1;
_mainFlag flag_2;
_mainFlag flag_3;


uint16_t adc_value;
uint16_t time_cnt;

void Dis_All_Set(uint8_t disbuff);
void test(void);
void Ram_Init(void);

void my_main()
{
    Read_1V2_mV();

    Ram_Init();

    while (1)
    {
        Time_Set_and_Clear();
        
        if(F_TIME_2MS)
        {
            LL_IWDG_ReloadCounter(IWDG);
        }

        if(F_TIME_10MS)
        {
            time_cnt++;
            AD_1V2_Function();
            Charge_Funtion();
            DisplayFunction();

            Key_Function();

            Sleep_Function();
            
            BAT_Level_Detect();
            // BAT_Level = 55;
            // test();

        }
        Heat_Function();
        // Dis_All_Set(0xFF);
        Load_AD_Function();
    }
}


// uint8_t data1, data2, data3, data4, data5, data6, data7, data8;
// uint8_t data_flag = 1;

void Dis_Index_TEST(void)
{
    // Dis_Dig_Number(data1);
}

// extern uint8_t Out_Mode;
// extern uint8_t smoke_test_flag;
// void test(void)
// {
//     data1 = Out_Mode;
//     data2 = smoke_test_flag;
//     data3 = Heat_PWM_Duty;
//     data4 = F_HEAT_ON;;  
//     // data7 = Buff_mV_1/256;
//     // data8 = Buff_mV_1%256;
    
//     // Dis_Index_Set(Dis_Index_TEST_RGB, WorkTime_10mS_Cnt_SET_S(5));
//     if(time_cnt > 100)
//     {
//         time_cnt = 0;
//         my_uart_send_data(data1);
//         my_uart_send_data(data2);
//         my_uart_send_data(data3);
//         my_uart_send_data(data4);
//         my_uart_send_data(data5);
//         my_uart_send_data(data6);
//     }
// }

/**
 * @brief 初始化RAM
 * @param None
 * @retval None
 * @note   系统初始化设置，包括从短路中恢复数据
 * @warning 
 */
void Ram_Init(void)
{
	sleeptime=SleepDelayCnt_MAX;
	PWM_ALL_Off();
	F_HEAT_ON=0;
	HeatStep=HEAT_STEP_OFF;
	
	Read_1V2_mV();

	// Test_RGB_Cnt=0;
	
    /* 从短路中恢复数据 */
	Short_Reset_Flag&=0x0000ffff;
	if(Short_Reset_Flag==Reset_Value_Short)
	{
		Short_Reset_Flag=(uint32_t)(Reset_Value_Normal);

		Data_Download_Short();

		Goto_Short_Set();

		F_POWERUP_LEVEL_ACT=1;
	}
	else
	{
		Out_Mode=OUT_MODE_3;
		
		F_DEVICE_ON_OFF=DEVICE_OFF;
		
		F_DISCREET_IN=0;

		F_POWERUP_LEVEL_ACT=0;
		
		F_BAT_UPDATE_OFF=1;

		Dis_Index_Set(Dis_Index_PowerUp,WorkTime_10mS_Cnt_SET_S(2));

		// Test_RGB_Cnt=3;

		// BlinkerCnt=0;
	}
}



