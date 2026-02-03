#include "bsp_timer.h"
#include "main.h"
#include "prj.h"

/* 快时钟系统主频为 16.5888M/2 = 8.2944M
 * 分给定时器的时钟频率为8.2944MM/2 = 4.1472
 */
/*
系统频率设置为二分频
*/

uint8_t time_cnt_1ms = 0;
uint8_t time_cnt_2ms = 0;
uint8_t time_cnt_10ms = 0;

uint16_t time_test_cnt = 0;

/**
 * @brief 定时器0初始化
 * @param None
 * @retval None
 * @note    定时器0初始化，用于生成50us中断
 * @warning 该芯片定时器时钟是系统主频的1/2
 */
void bsp_timer0_init(void)
{
    TCON   &= 0xCF;		//清TF0、TR0
	ET0		= 0;		//timer0 interrupt disable
              
    TMOD &= T0_Mask;          // 清除T0模式位
	TMOD |= T0_Mode1;         // //T0为16位计时/计数器
    
    TH0 = (65536-775) / 256;                                       // 50US
    TL0 = (65536-775) % 256;
    
	TMOD = (TMOD&T0_Mask)&~GATE0&~CT0N|T0_Mode1;	//GATE0=0(TR0 CTRL),CT0N=0(TM MODE),TMOD0=01(16 Bit TM[TH0,TL0])
	TR0 = 0;		//TR0=0(TM0 STOP)
	TF0 = 0;		//TF0=0
}


/**
 * @brief 定时器1初始化
 * @param None
 * @retval None
 * @note    定时器1初始化，用于生成50us中断
 * @warning 该芯片定时器时钟是系统主频的1/2
 */
void bsp_timer1_init(void)
{
    TCON   &= 0x3F;		//清TF1、TR1
	ET1		= 0;		//timer1 interrupt disable

    TMOD &= T1_Mask;          // 清除T1模式位
	TMOD |= T1_Mode1;         // //T1为16位计时/计数器
    
    TH1 = (TIME_RELOAD_50US) / 256;                                       // 50US
    TL1 = (TIME_RELOAD_50US) % 256;
    
    TR1 = 1;                                                         // TIMER1 运行
    ET1 = 1;                                                         // TIMER1使能
}


/**
 * @brief 定时器2初始化
 * @param None
 * @retval None
 * @note    定时器2初始化，用于生成50us中断
 * @warning 该芯片定时器时钟是系统主频的1/2
 */
void bsp_timer2_init(void)
{
    TR2 = 0;                //timer2 stop
    ET2 = 0;                //timer2 interrupt disable
    TF2 = 0;                //clear interrupt flag
    EXF2 = 0;               //clear interrupt flag

    T2CON &= 0x30;                                                                                                
    RCP2H = TH2 = (TIME_RELOAD_50US) / 256;
    RCP2L = TL2 = (TIME_RELOAD_50US) % 256;

    ET2 = 1;                        //timer2 interrupt enable
    TR2 = 1;                        //timer2 running
}


/**
 * @brief 定时器3初始化
 * @param None
 * @retval None
 * @note    定时器3初始化，用于低功耗模式下的待机计时
 * @warning 
 */
void bsp_timer3_init(void)
{
    CLRTM3  = 1;		// timer3 stop
	OPTION &= ~TM3CKS;	// 设置Fclk = SRC 慢时钟源 62KHZ
	TM3RLD	= 24;	    // Timer3 Interrupt rate Slow clock cycle (SRC=62KHZ, FRC/512=32.4KHZ)  // 定时时间大概927ms
	CLRTM3  = 0;		// timer3 running
	INTE1  |= TM3IE;	// timer3 interrupt enable
	INTFLG &= ~TF3;		// clear interrupt flag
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

        if(time_cnt_1ms<0xff) time_cnt_1ms++;
        if(time_cnt_2ms<0xff) time_cnt_2ms++;
        if(time_cnt_10ms<0xff) time_cnt_10ms++;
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



/**
 * @brief  设置并清除时间标志位
 * @param  None
 * @retval None
 * @note   1ms标志位：20次中断为1ms，2ms标志位：40次中断为1ms，10ms标志位：200次中断为1ms
 * @warning 
 */
void Time_Set_and_Clear(void)
{
    F_TIME_1MS=0;
    F_TIME_2MS=0;
    F_TIME_10MS=0;
    if(time_cnt_1ms>=20) time_cnt_1ms=0, F_TIME_1MS = 1;
    if(time_cnt_2ms>=40) time_cnt_2ms=0, F_TIME_2MS = 1;
    if(time_cnt_10ms>=200) time_cnt_10ms=0, F_TIME_10MS = 1;
}



