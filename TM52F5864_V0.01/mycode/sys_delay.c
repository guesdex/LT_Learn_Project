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
