#include "prj.h"


void main()
{
	asm("CLRWDT");
               	INTIE = 0x00;
	INTIE1 = 0x00;

	sys_init();

	my_main();
}


/**
 * @brief 定时器0中断服务函数
 * @param None
 * @retval None
 * @note
 * @warning
 */
void interrupt timer0_int(void)
{
    if(TM0IF)
    {
        TM0IF = 0;
        // My_Uart_TimerInt_Tx_Drv();
        LED_Drv();
        Heat_PWM_Drv();

        if(time_cnt_1ms < 0xff) time_cnt_1ms++;

		if(time_cnt_1ms == 20) 
		{
			time_cnt_1ms = 0;
			F_TIME_1MS = 1;
			
			if(time_cnt_2ms < 0xff) time_cnt_2ms++;
			if(time_cnt_2ms == 2)
			{
				time_cnt_2ms = 0;
				F_TIME_2MS = 1;
			}

			if(time_cnt_10ms < 0xff) time_cnt_10ms++;
			if(time_cnt_10ms == 10)
			{
				time_cnt_10ms = 0;
				F_TIME_10MS = 1;

				if(ui_time_cnt) ui_time_cnt--;		// 显示时间递减
				if(sleeptime) sleeptime--;			// 睡眠时间递减
				if(F_PUFF_ON) Smoke_Time++;			// 吸烟时间递增
				if(HeatStep == HEAT_STEP_PWM) pwmstep++;	// 加热PWM时间递增
			}
		}
    }
}


