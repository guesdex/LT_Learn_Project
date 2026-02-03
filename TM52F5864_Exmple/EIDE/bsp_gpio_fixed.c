#include "bsp_gpio.h"
#include "main.h"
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
**函数名称  bsp_clock_init()
**函数描述 ：设置内部FRC/2为系统时钟
**输    入 ：无
**输    出 ：无
**说    明 ：系统快钟16.5888 MHz/2   默认二分频
**********************************************************************************************************/
void bsp_clock_init()      
{
	//系统时钟(FSYS)设置		//复位后,该寄存器在慢钟模式80KHz的SRC运行时
	//CLKPSC:系统时钟分频器，生效延迟最大为16个时钟周期(bit1/bit0)
	//00:系统时钟源/慢时钟除以16;01:系统时钟源/慢时钟除以4;
	//10:系统时钟源/慢时钟除以2; 11:系统时钟源/慢时钟除以1;

	STPSCK_OFF;		//使能慢时钟
	Delay_16nop();

	STPFCK_OFF;	   	//设为1,停止快时钟以节省慢时/空闲模式的电力。复位只能在慢钟模式时改变
	Delay_16nop();

	STPPCK_OPEN;	//设为1,停止UART/Timer0/Timer1/Timer2/ADC在空闲模式的时钟
	Delay_16nop();

	SYSCLOCK_DIV_1;	//Clock div 1    16.588M/(16,4,2,1)
	Delay_16nop();

	SELFCK_FAST;	//系统时钟源选择。复位只有当STPFCK=0才可以改变。0:慢时钟;1:快时钟;
	Delay_16nop();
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



void bsp_gpio_init(void)
{

    P0 = 0x08;      // 拉低LED引脚
    P0MOD76 = PIN_H_MODE_OD_HC | PIN_L_MODE_OD_HC;      // LED7, LED6
    P0MOD54 = PIN_H_MODE_OD_HC | PIN_L_MODE_OD_HC;      // LED5, LED4
    P0MOD32 = PIN_H_MODE_OD_IPU | PIN_L_MODE_OD_HC;     //     , LED1
    P0MOD10 = PIN_H_MODE_OD_HC | PIN_L_MODE_OD_HC;      // LED2, LED3


    /* Configure PWM */
    P1 = 0xFF;
    P1MOD76 = PIN_H_MODE_OD_IPU | PIN_L_MODE_OD_IPU;        // 
    P1MOD54 = PIN_H_MODE_ADC | PIN_L_MODE_OD_IPU;           // ADC2,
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

    /* ADC */
    OPTION 	   &= ADCKS_Mask;
	OPTION     |= ADCKS_sys_8;		//ADC CLK = FSYSCLK /16
	ADCVERFS_VCC;	//ADCVREFS;  1=VCC  0=VBG
	ADCHSEL	   &= VBG_Mask;		//VBGSEL;  VBG = 1.18V
//	ADCHSEL	   |= VBG_01;	//VBG = 2.00V(VCC >= 2.80V)
	VBG_NORMAL;		//	将P3.2引脚配置为普通IO，而非VBG输出引脚
}
