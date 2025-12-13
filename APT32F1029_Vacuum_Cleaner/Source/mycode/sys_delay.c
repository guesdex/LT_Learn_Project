/*******************************************************************************
 * @file    	delay.c
 * @brief   	通过系统定时器 (CORET)来实现阻塞延时
 * @author  	Jie
 * @version 	1.0
 * @date    	2025-12-05
 * @note    基于APT32F1029的系统延时函数
 *			24位计数器最大值：0xFFFFFF = 16,777,215 cycles
			系统时钟频率（SYSTEM_CLOCK_FREQ）：48MHz
			1. 使用CORECLK（CPU时钟，48MHz）：
			CORET时钟频率 = 48MHz
			每个时钟周期时间 = 1/48MHz ≈ 20.833ns
			每微秒的计数值（CORET_RVR）= 48				最大微秒数 = 16,777,215 / 48 =	349,525us 
			每毫秒的计数值（CORET_RVR）= 48,000		最大毫秒数 = 16,777,215 / 48,000 = 	349ms
 ******************************************************************************/
#include "bsp_common.h"
#include "apt32f102_syscon.h"
#include "sys_delay.h"



extern void SYSCON_IWDCNT_Reload(void);



_IO u8 CORET_Init_flag = 0;             // CORET定时器初始化标志位



/**
 * @brief 初始化CORET定时器，使能SYSTICK时钟源，选择CORECLK作为时钟源，不分频。
 * @param 无
 * @retval 无
 * @note   初始化CORET定时器后，CORET_Init_flag标志位会被设置为1，后续调用systick_delay_us和systick_delay_ms函数时，会先检查该标志位是否为0，若为0则先调用CORET_Init初始化定时器。
 * @warning 无
 */
void CORET_Init(void)
{
    SYSCON_General_CMD(ENABLE,ENDIS_SYSTICK); //使能 STCLK 时钟
    CK801->CORET_CSR |= 0X04;           //使用时钟源为CORECLK 48MHZ 不分频
}


/**
 * @brief 阻塞延时n微秒
 * @param nus 延时时间，单位：微秒
 * @retval 无
 * @note   延时时间范围：0~349,525us
 * @warning 无
 */
void systick_delay_us(unsigned int nus)
{
    u32 temp;
    if(CORET_Init_flag == 0)
    {
        CORET_Init();
        CORET_Init_flag = 1;
    }
    CK801->CORET_RVR = nus*(CORECLK/1000000);
    CK801->CORET_CVR = 0x00;			// Clear counter and flag
    CK801->CORET_CSR|= 0x01;            // Coret 计时开始
    do
    {
        temp=CK801->CORET_CSR;
    }
    while(temp&0x01 && !(temp&(1<<16)));//wait for the time reach 
	CK801->CORET_CSR &= 0Xfffffffe;       //close the count
    CK801->CORET_CVR = 0x00;       //clear timer value    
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
    if(CORET_Init_flag == 0)
    {
        CORET_Init();
        CORET_Init_flag = 1;
    }
    while (nms)
    {
        if(nms > DELAY_MAX_MS)
        {
            CK801->CORET_RVR = DELAY_MAX_MS*(CORECLK/1000);
            nms -= DELAY_MAX_MS;
        }
        else
        {
            CK801->CORET_RVR = nms*(CORECLK/1000);
            nms = 0;
        }
        CK801->CORET_CVR = 0x00;			// Clear counter and flag
        CK801->CORET_CSR|= 0x01;            // Coret 计时开始
        do
        {
            temp=CK801->CORET_CSR;
        }
        while(temp&0x01 && !(temp&(1<<16)));//wait for the time reach 
        CK801->CORET_CSR &= 0Xfffffffe;       //close the count
        CK801->CORET_CVR = 0x00;       //clear timer value    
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
        // SYSCON_IWDCNT_Reload();             // 重新加载看门狗定时器
    }
}
