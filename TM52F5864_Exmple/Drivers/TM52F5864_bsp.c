#include "REGtenxTM52F5864.h"
#include <intrins.h>

#include "TM52F5864_bsp.h"

/**********************************************************************************************************
**函数名称  bsp_clock_init()
**函数描述 ：设置内部FRC/2为系统时钟
**输    入 ：无
**输    出 ：无
**说    明 ：系统快钟16.5888 MHz/2   默认二分频
**********************************************************************************************************/
void bsp_clock_init()	     
{
	SELFCK = 0;	         //切换到慢时钟
		
	// CLKCON = 0x02;       //时钟二分频
	CLKCON = 0x03;       //时钟一分频
	
	STPPCK = 0;			 //开启部分模块使用快时钟
	STPFCK = 0;			 //开启快时钟
	SELFCK = 1;			 //切换到快时钟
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

