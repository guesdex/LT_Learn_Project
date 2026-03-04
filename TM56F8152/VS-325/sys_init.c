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
	asm("nop");asm("nop");asm("nop");asm("nop");
	asm("nop");asm("nop");asm("nop");asm("nop");	
	asm("nop");asm("nop");asm("nop");asm("nop");
	asm("nop");asm("nop");asm("nop");asm("nop");	
}



void bsp_delay_100us(unsigned int us)
{
	unsigned int i;
	unsigned char j;
	for(i = 0;i<us;i++)
	{
		for(j=53;j>0;j--)
		{
			asm("CLRWDT");
		}
	}
}


/**********************************************************************************************************
**函数名称  DelayXms()
**函数描述 ：
**输    入 ：
**输    出 ：无
**说    明 ：基于内部时钟二分频计算，非精确延时 
**********************************************************************************************************/
void DelayXms(unsigned char x)
{
	unsigned char i;
	unsigned int j;
	for(i=x;i>0;i--)
	{
		for(j=530;j>0;j--)
		{
			asm("CLRWDT");
		}
	}
}


/**********************************************************************************************************
**函数名称  bsp_clock_init()
**函数描述 ：设置内部FRC/2为系统时钟
**输    入 ：无
**输    出 ：无
**说    明 ：系统快钟16MHz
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

	//初始化WDT，WKT	//WDT低功耗设置在工程选项里
	OPTION	&= 0xF3;	//OPTION[3:2]:	WDTPSC	
	OPTION	|= 0x0C;	//00:96ms 01:192ms 10:768ms 11:1536ms
	asm("CLRWDT");

	WKTIE	 = 0;		//WKT interrupt enable
	WKTIF	 = 0;		//clear WKT interrupt flag	
	OPTION	&= 0xFC;	//OPTION[1:0]:	WKTPSC
	OPTION	|= 0x03;	//00:12ms 01:24ms 10:48ms 11:96ms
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
	ADCTL 	   &= ADCKS_Mask;			//ADC 时钟源复位
	ADCTL      |= ADCKS_sys_8;		//ADC CLK = FSYSCLK /8
	ADC_IVREF_VDD;	//ADCVREFS = VCC;   VBG = 1.20V 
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
	//设置PA口
	PAD			= 0b01111010;		//默认1 0b11110000
	PAMOD76		= PAMOD76 & 0x00 | PIN_H_Mode_OD | PIN_L_Mode_OD_IPD_WAKEUP;	//LED0 ,MIC
	PAMOD54		= PAMOD54 & 0x00 | PIN_H_Mode_OD | PIN_L_Mode_ADC;				//PWM3 ,OUT_ADC1	
	PAMOD32		= PAMOD32 & 0x00 | PIN_H_Mode_OD_IPU_WAKEUP | PIN_L_Mode_OD;	//KEY ,LED5	
	PAMOD10		= PAMOD10 & 0x00 | PIN_H_Mode_ADC | PIN_L_Mode_OD;				//OUT_ADC3 ,LED1
		
	//设置PB口
	PBD			= 0b01111111;		//默认1	
	PBMOD76		= PBMOD76 & 0x00 | PIN_H_Mode_OD | PIN_L_Mode_ADC;		//LED4 ,CHRG_AD
	PBMOD54		= PBMOD54 & 0x00 | PIN_H_Mode_ADC | PIN_L_Mode_OD;	  	//KEY_AD ,PWM1
	PBMOD32		= PBMOD32 & 0x00 | PIN_H_Mode_OD | PIN_L_Mode_ADC;		//SCK ,OUT_ADC2
	PBMOD10		= PBMOD10 & 0x00 | PIN_H_Mode_OD | PIN_L_Mode_OD;		// PWM2 ,SDA	
	
	//设置PD口
	PDD			= 0b00000000;		//默认1	
	PDMOD10		= PDMOD10 & 0x00 | PIN_H_Mode_OD | PIN_L_Mode_OD;		// LED2 ,LED3

	PIN_HSINK_DISABLE;	//GPIO低驱动电流输出

	//ADC设置
	
	ADCTL 	   &= ADCKS_Mask;
	ADCTL      |= ADCKS_sys_8;		//ADC CLK = FSYSCLK /8
	ADC_IVREF_VDD;	//ADCVREFS = VCC;   VBG = 1.20V 
	//ldocctl	    = 0x00;	// 1=LDOC(1.2V) 输出到PA3 	0=PA3做普通IO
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
	//--------------------------- TIMER0(8bit；0xFF向下计数) 设置---------------
	TIMER0_DISABLE;	//关闭TIMER0
	TM0IE	 = 0;	
	TM0IF	 = 0;	//清TIMER0中断标志、禁止中断
	SELT0CLK_FSYSCLK_2;	//TIMER0时钟源选择系统时钟二分频
	T0CKS_DIV_8;	//TIMER0时钟八分频
	TM0		 = 256 - kTIMER0RLD_50US;	
	TM0RLD	 = 256 - kTIMER0RLD_50US;	//TIMER0初值、重载值	//timer0 interrupt time set
	

	TM0IE 	 = 1;	//timer0 interrupt enable
	TIMER0_ENABLE;	//开启TIMER0	//timer0 running
}



void sys_init(void)
{
    bsp_clock_init();
    bsp_timer0_init();
    bsp_gpio_init();

    bsp_lvd_iwdg_init();
}


