#include "prj.h"

/**
 * @brief   16nop延时函数
 * @param   无
 * @retval  无
 * @note   
 * @warning 
 */
void Delay_16nop(void)
{
	_nop_();_nop_();_nop_();_nop_();_nop_();_nop_();_nop_();_nop_();	
	
	_nop_();_nop_();_nop_();_nop_();_nop_();_nop_();_nop_();_nop_();
}


/**********************************************************************************************************
**函数名称  bsp_delay_100us()
**函数描述 ：100us单位延时函数
**输    入 ：
**输    出 ：无
**说    明 ：基于内部时钟二分频计算，非精确延时 
**********************************************************************************************************/
void bsp_delay_ms(unsigned int ms)      //该函数不是精确延时，根据内部时钟FRC二分频计算得来的
{
	unsigned int i;
	unsigned char delay_cnt;
	for(i = 0;i<ms;i++)
	{
		delay_cnt =83;
		while(delay_cnt--)
		{
			delay_10nop();
			delay_10nop();
			delay_10nop();
			delay_10nop();
		}
	}
}



void bsp_delay_100us(unsigned int us)      //该函数不是精确延时，根据内部时钟FRC二分频计算得来的
{
	unsigned int i;
	unsigned char delay_cnt;
	for(i = 0;i<us;i++)
	{
		delay_cnt =8;
		while(delay_cnt--)
		{
			delay_10nop();
			delay_10nop();
			delay_10nop();
			delay_10nop();
		}
	}
}


/**********************************************************************************************************
**函数名称  bsp_clock_init()
**函数描述 ：设置内部FRC/2为系统时钟
**输    入 ：无
**输    出 ：无
**说    明 ：系统快钟16.5888MHz
**********************************************************************************************************/
void bsp_clock_init()	     
{
	//系统时钟(FSYS)设置		//复位后,该寄存器在慢钟模式80KHz的SRC运行时
    //CLKPSC:系统时钟分频器，生效延迟最大为16个时钟周期(bit1/bit0)
    //00:系统时钟源/慢时钟除以16;01:系统时钟源/慢时钟除以4;
    //10:系统时钟源/慢时钟除以2; 11:系统时钟源/慢时钟除以1;
	SYSCLOCK_DIV_1;	    // Clock div 1    16M/(16,4,2,1)
	Delay_16nop();

	STPFCK_OFF;	  	    // 设为1,停止快时钟以节省慢钟/空闲模式的电力。该位只能在慢钟模式时改变。
	Delay_16nop();

	SELFCK_FAST;	    // 系统时钟源选择，快时钟
	Delay_16nop();
}




/**
 * @brief 初始化看门狗定时器
 * @param 无
 * @retval 无
 * @note   528ms的溢出时间
 * @warning 看门狗定时器预分频时间选择
                00: 512ms WDT overflow rate
                01: 256ms WDT overflow rate
                10: 128ms WDT overflow rate
                11: 64ms WDT overflow rate   
 */
void bsp_lvd_iwdg_init(void)
{
	LVDIE	 = 0;		// LVD interrupt enable
	LVDIF	 = 0;		// clear LVD interrupt flag

	LVDHYS_ENABLE;		// 使能LVD迟滞响应20mV->40mV
	PDOWN_LVR_DISABLE;
	PDOWN_LVD_DISABLE;	// 设置休眠低功耗

    // 初始化WDT，WKT	// WDT低功耗模式停止设置在工程选项里
	OPTION = (OPTION & 0xF3) | WDTPSC_11;	// 528ms
	asm("CLRWDT");      // 清除看门狗定时器
}


/**
 * @brief  ADC初始化函数
 * @param  None
 * @retval None
 * @note   None
 * @warning 
 */
void bsp_adc_init(void)
{
    //选择不同的分频数
	OPTION &= ADCKS_Mask;		// 清除ADC_CLK位
	OPTION |= ADCKS_sys_8;		// ADC_CLK = FSYSCLK/8
	ADCVERFS_VCC;				// ADC参考电压选择VCC
	ADCHSEL &= VBG_Mask;		// 清除ADCHSEL位
	ADCHSEL	|= VBG_00;			// VBG = 1.18V
	VBG_NORMAL;					// 将P3.2引脚配置为普通IO，而非VBG输出引脚
    // //IO配置成ADC模式
	P2MOD10 = P2MOD10 & 0xF0 | PIN_L_MODE_ADC;	// P2.0 配置为ADC模式
	P1MOD54 = P1MOD54 & 0x0F | PIN_H_MODE_ADC;	// P1.5 配置为ADC模式
}


/**
 * @brief  GPIO初始化函数
 * @param  None
 * @retval None
 * @note   初始化GPIO引脚,同时用于低功耗前的引脚配置
 * @warning 
 */
void bsp_gpio_init(void)
{
    P0 = 0x08;
    P0MOD76 = PIN_H_MODE_OD_IPU_WAKEUP_HC | PIN_L_MODE_OD_IPU_WAKEUP_HC;      // LED7, LED6
    P0MOD54 = PIN_H_MODE_OD_IPU_WAKEUP_HC | PIN_L_MODE_OD_IPU_WAKEUP_HC;      // LED5, LED4
    P0MOD32 = PIN_H_MODE_OD_IPU | PIN_L_MODE_OD_IPU_WAKEUP_HC;                //     , LED1
    P0MOD10 = PIN_H_MODE_OD_IPU_WAKEUP_HC | PIN_L_MODE_OD_IPU_WAKEUP_HC;      // LED2, LED3

    P1 = 0xFF;
    P1MOD76 = PIN_H_MODE_OD_IPU | PIN_L_MODE_OD_IPU;        // 
    P1MOD54 = PIN_H_MODE_ADC | PIN_L_MODE_OD;               // ADC2, CIPX
    P1MOD32 = PIN_H_MODE_OD_IPU | PIN_L_MODE_OD_IPU;        //     , PWM2
    P1MOD10 = PIN_H_MODE_OD_IPU | PIN_L_MODE_OD_IPU;        // 

    P2 = 0x3F;
    P2MOD54 = PIN_H_MODE_OD_IPU | PIN_L_MODE_OD_IPU;        // 
    P2MOD32 = PIN_H_MODE_OD_IPU | PIN_L_MODE_OD_IPU;        //
    P2MOD10 = PIN_H_MODE_OD_IPU_WAKEUP | PIN_L_MODE_ADC;    // KEY, ADC1

    P3 = 0xFF;
    P3MOD76 = PIN_H_MODE_OD_IPU | PIN_L_MODE_OD_IPU;        //
    P3MOD54 = PIN_H_MODE_OD_IPU_WAKEUP | PIN_L_MODE_OD_IPU; // CHG, PWM1
    P3MOD32 = PIN_H_MODE_OD_WAKEUP | PIN_L_MODE_OD_WAKEUP;  // USB_COM, MIC
    P3MOD10 = PIN_H_MODE_OD | PIN_L_MODE_OD;                // PWSDIO, PWSCLK
}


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




void sys_init(void)
{
    bsp_clock_init();
    bsp_timer0_init();
    bsp_timer2_init();
    bsp_timer3_init();
    bsp_gpio_init();

    bsp_lvd_iwdg_init();

    Prg_CMPinit_Prog();
    Prg_IO_Init_Prog();
}


