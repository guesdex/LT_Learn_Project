#include "prj.h"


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

	STPSCK_OFF;		//使能慢时钟
	Delay_16nop();

	STPFCK_OFF;	  	//设为1,停用慢时钟以节省慢钟模式的电力。该位只能在慢钟模式时改变。
	Delay_16nop();

	STPPCK_OPEN;	//设为1,停用PWM0~1/Timer0/Timer1/Timer2/ADC在空闲模式的时钟。该位只能在慢钟模式时改变。
	Delay_16nop();

	SYSCLOCK_DIV_1;	//Clock div 1    16.588M/(16,4,2,1)
	Delay_16nop();

	SELFCK_FAST;	//系统时钟源选择。该位只能在慢钟模式时改变。0:慢时钟;1:快时钟;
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
	INTE1  	&= ~LVDIE;	// 关闭欠压中断
	INTFLG 	&= ~LVDIF;	// 清除LVD中断标志
	LVD_DISABLE;	// LVD Power Down：LVD Disable
	LVDSEL_2510mV;	// LVD选择2.51V
	LVDHYS_ENABLE;	// LVD电压迟滞使能
	LVDDT_16T_DIV_FRC(10);	//LVD去抖动时间 10*TLVD
	LVD_ENABLE;		// LVD Power Down：LVD Enable
	LVD_DISABLE;	// LVD Power Down：LVD Disable
	PDOWN_LVD_DISABLE;	 //设置休眠低功耗模式下，禁用LVD

	// 初始化WDG
	OPTION = (OPTION & 0xCF) | WDTPSC_00;	// 528ms
	WDT_RUN_FAST_DIS_ILDE;          // WDT Enable in Fast/Slow, Disable in Idle/Stop MODE
	CLR_WDT;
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


