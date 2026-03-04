#include "prj.h"



void main()
{
	WDT_IS_STOP;	// 看门狗关闭
	All_Interrupt_Disable();	//	全局中断关闭
	
	//上电必须先初始化LVR
	LVR_DISABLE;	// LVR Power Down LVR Disable
	LVRSEL_2380mV;	// LVR 2.24V		//16M稳定运行，1.8V以上
	LVR_ENABLE;		// LVR Power Down LVR Enable

	sys_init();

	//中断优先级及使能
	IPH 	&= IPH_Mask;
	IP 		&= IPH_Mask;
	IP1H 	 = 0x00;
	IP1 	 = 0x00;	//默认优先级0	
//	IP1H	|= PPWMH;
//	IP1 	|= PPWM;	//PWM0~1中断优先级	
//	IP1H	|= PSPI2CH;
//	IP1 	|= PSPI2C;	// SPI/I2C中断优先级
	IP1H	|= PLVDH;
//	IP1 	|= PLVD;	//欠压LVD中断优先级
	IPH		|= IPH_PX1H;	//INT1终端优先级
//	IPH 	|= IPH_PSH;		
//	PS  	 = Set;		//串行口UART中断优先级	
	// IPH 	|= IPH_PT1H;
	// PT1 	 = 1;		//定时1中断优先级
//	IPH 	|= IPH_PT0H;
//	PT0 	 = Set;		//定时0中断优先级
	IPH 	|= IPH_PT2H;
	PT2 	 = 1;		//定时2中断优先级	
//	IP1H	|= PT3H;
//	IP1 	|= PT3;	//定时3中断优先级	
	// IP1H        |= PPCH;
    // IP1         |= PPC;        //外部中断优先级

	my_main();
}



void Prg_CMP_Prog(void) interrupt 13	//CMP
{
	//256us--256*16.588/2=2123
	TR0 = 0;	//TM0 STOP
	Com_timer = (TH0<<8)&0xFF00;
	Com_timer |= TL0;
	//TL0 = ((65536-2123)%256)+10;
	TL0 = ((65536-2123)%256);	//姝ゅ?勪笉琛?
	TH0 = ((65536-2123)/256);
	Com_timer -=(65536-2123);
	TR0 = 1;	//TM0 RUN
	B_CMP_Bit = 1;
	//
//	Prg_xuS_Prog();
	//
	INTFLG = ~CMPIF;	//CMPIF = 0
}

/**
 * @brief 定时器0中断服务函数
 * @param None
 * @retval None
 * @note
 * @warning
 */
// void timer0_int() interrupt 1
// {
// 	//不需要清标志位，mcu进入中断时自动清除
//     TH0 = (TIME_RELOAD_50US) / 256;                                       
//     TL0 = (TIME_RELOAD_50US) % 256;
// }


/**
 * @brief 定时器1中断服务函数
 * @param None
 * @retval None
 * @note
 * @warning
 */
void timer1_int() interrupt 3
{
    //不需要清标志位，mcu进入中断时自动清除
    TH1 = (TIME_RELOAD_50US) / 256;            
    TL1 = (TIME_RELOAD_50US) % 256;
}



/**
 * @brief 定时器2中断服务函数
 * @param None
 * @retval None
 * @note
 * @warning
 */
void timer2_int() interrupt 5
{
    if(TF2)
    {
        TF2 = 0;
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

				if(res_time) res_time--;		// 开机时间递减
				if(ui_time_cnt) ui_time_cnt--;		// 显示时间递减
				if(sleeptime) sleeptime--;			// 睡眠时间递减
				if(F_PUFF_ON) smoke_time++;			// 吸烟时间递增
				if(HeatStep == HEAT_STEP_PWM) pwmstep++;	// 加热PWM时间递增
			}
		}
    }
}


/**
 * @brief 定时器3中断服务函数
 * @param None
 * @retval None
 * @note
 * @warning
 */
void timer3_int(void) interrupt 7
{
    INTFLG &= ~TF3;		//clear interrupt flag
	F_FLAG_WDG = 1;
}


void  PORTWKUP_ISR(void) interrupt 8
{
	INTFLG &= ~PCIF;	//clear interrupt flag
	F_FLAG_WDG = 0;
}

