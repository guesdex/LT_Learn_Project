#include "sys_delay.h"
#include "main.h"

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
