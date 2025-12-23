/*******************************************************************************
 * @file    	delay.c
 * @brief   	通过系统定时器 (SysTick)来实现阻塞延时
 * @author  	Jie
 * @version 	1.0
 * @date    	2025-12-15
 * @note    基于N32G430的系统延时函数
 *			系统时基定时器24位计数器最大值：0xFFFFFF = 16,777,215 cycles
			系统时钟频率（SystemCoreClock）：128MHz

			每个时钟周期时间 = 1/128MHz ≈ 7.8125ns
			每微秒的计数值（SysTick->LOAD）= 128				最大微秒数 = 16,777,215 / 128 =	131,072us 
			每毫秒的计数值（SysTick->LOAD）= 128,000		    最大毫秒数 = 16,777,215 / 128,000 = 131ms
 ******************************************************************************/
#include "n32g430.h"
#include "sys_delay.h"



/**
 * @brief 阻塞延时n微秒
 * @param nus 延时时间，单位：微秒
 * @retval 无
 * @note   
 * @warning 无
 */
void systick_delay_us(unsigned int nus)
{
    u32 temp;       
    SysTick_Clock_Source_Set(SYSTICK_CLKSOURCE_HCLK);    //select system clock   
    SysTick->LOAD=nus*(SystemClockFrequency/1000000); //time relode           
    SysTick->VAL=0x00;        //clear timer value
    SysTick->CTRL|=SysTick_CTRL_ENABLE_Msk ;  //Start countdown  
    do
    {
        temp=SysTick->CTRL;
    }
    while(temp&0x01&&!(temp&(1<<16)));//wait for the time reach 
    SysTick->CTRL&=~SysTick_CTRL_ENABLE_Msk;       //close the count
    SysTick->VAL =0X00;       //clear timer value   
}



/**
 * @brief 阻塞延时n毫秒
 * @param nms 延时时间，单位：毫秒
 * @retval 无
 * @note   阻塞延时n毫秒,由于SysTick计数器的最大值限制，如果一次性延时的时间过长(LOAD值超过0xFFFFFF).会导致无法实现精确的延时.通过将延时分为多个不超过STEP_DELAY_MS(50ms)的段，逐段完成延时，可以实现任意长度的毫秒延时。
选择50ms作为单次最大延时,是为了在保证准确性的前提下,尽可能减少循环次数.
 * @warning 无
 */
void systick_delay_ms(unsigned int nms)
{
    u32 temp;
    SysTick_Clock_Source_Set(SYSTICK_CLKSOURCE_HCLK);    //select system clock  
    while(nms)
    {
        if(nms > DELAY_MAX_MS)
        {
            SysTick->LOAD = DELAY_MAX_MS*(SystemClockFrequency/1000);
            nms -= DELAY_MAX_MS;
        }
        else
        {
            SysTick->LOAD = nms*(SystemClockFrequency/1000);
            nms = 0;
        }
        SysTick->VAL = 0x00;			// Clear counter and flag
        SysTick->CTRL|= SysTick_CTRL_ENABLE_Msk;            // Coret 计时开始
        do
        {
            temp=SysTick->CTRL;
        }
        while(temp&0x01 && !(temp&(1<<16)));//wait for the time reach 
        SysTick->CTRL &= ~SysTick_CTRL_ENABLE_Msk;       //close the count
        SysTick->VAL = 0x00;       //clear timer value    
    } 
}




/**
 * @brief 阻塞延时n秒
 * @param ns 延时时间，单位：秒
 * @retval 无
 * @note   阻塞延时n秒,考虑到delay_ms()在处理较长时间延时时，需要分段处理，调用两次delay_ms(500)可以减少分段次数，提高延时精度。
 * @warning 无
 * @see    无
 */
void systick_delay_s(unsigned int ns)
{
    u32 i;
    for(i=0;i<ns;i++)
    {
        systick_delay_ms(500);
        systick_delay_ms(500);
    }
}
