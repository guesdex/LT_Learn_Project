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
 * @brief 定时器初始化
 * @param None
 * @retval None
 * @note    定时器0初始化，用于生成50us中断
 * @warning 该芯片定时器时钟是系统主频的1/2
 */
void bsp_timer0_init(void)
{
    // SET_REG_BITS(TMOD, TMOD1, 1);              
    TMOD = (TMOD & ~TMOD_TMOD0_MASK) | 1 << TMOD_TMOD0_POS;       // Timer0 模式选择定时器模式，16位定时器模式
	TMOD = (TMOD & ~TMOD_CT0N_MASK) | 0 << TMOD_CT0N_POS;         // Timer0 计数器/定时器选择位，0: 定时器模式
    
    TH0 = (TIME_RELOAD_50US) / 256;                                       // 50US
    TL0 = (TIME_RELOAD_50US) % 256;
    
    TR0 = 1;                                                         // TIMER0 运行
    ET0 = 1;                                                         // TIMER0使能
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
  SET_REG_BITS(TMOD, TMOD1, 1);       // Timer1模式选择 16位定时器  0：8 位定时器/计数器(TH1)和 5 位预分频器(TL1)；       1：16 位定时器/计数器； 
  // 2：8 位自动重载定时器/计数器(TL1) ；            3：Timer1 停止                      
  
  TH1 = (TIME_RELOAD_50US) / 256;                                       // 50US
  TL1 = (TIME_RELOAD_50US) % 256;
  
  TR1 = 1;                                                         // TIMER1 运行
  ET1 = 1;                                                         // TIMER1使能
}



void bsp_timer2_init(void)
{
    TR2         = 0;                //timer2 stop
    ET2         = 0;                //timer2 interrupt disable
    TF2         = 0;                //clear interrupt flag
    EXF2        = 0;                //clear interrupt flag

    T2CON       &= 0x30;                                                                                                
    RCP2H = TH2 = (TIME_RELOAD_50US) / 256;
    RCP2L = TL2 = (TIME_RELOAD_50US) % 256;

    ET2 = 1;                        //timer2 interrupt enable
    TR2 = 1;                        //timer2 running
}



/**
 * @brief 定时器0中断服务函数
 * @param None
 * @retval None
 * @note
 * @warning
 */
void timer0_int() interrupt 1
{
	//不需要清标志位，mcu进入中断时自动清除
    TH0 = (TIME_RELOAD_50US) / 256;                                       
    TL0 = (TIME_RELOAD_50US) % 256;
}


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

        if(time_cnt_1ms<0xff) time_cnt_1ms++;
        if(time_cnt_2ms<0xff) time_cnt_2ms++;
        if(time_cnt_10ms<0xff) time_cnt_10ms++;
    }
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



