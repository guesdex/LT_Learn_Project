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

xdata uint16_t FlagSmoke;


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
// void Ram_Init(void)
// {
//     flag_1.all8bit = 0;
//     flag_2.all8bit = 0;
//     flag_3.all8bit = 0;

// 	sleeptime=SleepDelayCnt_MAX;
// 	PWM_ALL_Off();
// 	F_HEAT_ON=0;
// 	HeatStep=HEAT_STEP_OFF;

//     /* 短路 */
// 	if(FlagSmoke==Reset_Value_Short)
// 	{
// 		FlagSmoke=Reset_Value_Normal;

// 		Goto_Short_Set();
// 	}
// 	else
// 	{
//         ClearXRAM();

// 		out_mode = OUT_MODE_POWER;
// 		last_mode = OUT_MODE_POWER;
		
// 		F_DEVICE_ON_OFF=DEVICE_ON;
		
// 		F_DISCREET_IN=0;
		
// 		F_BAT_UPDATE_OFF=1;

// 		UI_Index_Set(UI_POWER_UP,WorkTime_10mS_Cnt_SET_S(3));
// 	}
// }



void my_main(void)
{
    // Ram_Init();
	while (1)
	{
		if(F_TIME_1MS)
        {
			F_TIME_1MS = 0;
            asm("CLRWDT");                      //设置以清除看门狗定时器
        }
        if(F_TIME_10MS)
        {
			F_TIME_10MS = 0;

			lcd_mcg();

			test();
        }
	}
}



uint8_t test_cnt = 0;
void test(void)
{
	test_cnt++;
	if(test_cnt > 100)
	{
        test_cnt = 0;
        DIS_NOR_SHOW(1);
	}
}

