#include "main.h"
#include "prj.h"



void bsp_init(void)
{
	bsp_clock_init();
	bsp_lvd_iwdg_init();
	bsp_timer0_init();
	bsp_timer2_init();
	bsp_timer3_init();
	bsp_led_init();
	bsp_adc_init();
	bsp_key_init();
	bsp_pwm_heat_init();
	bsp_mic_init();

	/* 比较器配置 */
	Prg_CMPinit_Prog();
	/* 比较器引脚 */
	Prg_IO_Init_Prog();
}



void Ram_Init(void);
/******************************************************************************************
** 函数名称: main
** 函数描述: main函数   
** 输入参数: 无
** 输出参数: 无 
*******************************************************************************************/
void main()
{
	WDT_IS_STOP;		// 看门狗定时器停止
	All_Interrupt_Disable();	// 全局中断禁用
	
	//上电必须先初始化LVR
	LVR_DISABLE;	// LVR Power Down??LVR Disable
	LVRSEL_2090mV;	// LVR 2.09V		//16M稳定运行，1.8V以上
	LVR_ENABLE;		// LVR Power Down LVR Enable	

	bsp_init();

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

