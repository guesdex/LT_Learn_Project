/*******************************************************************************
 * @file    	delay.c
 * @brief   	通过系统定时器 (SysTick)来实现阻塞延时
 * @author  	Jie
 * @version 	1.0
 * @date    	2026-1-5
 * @note    	系统时基定时器24位计数器最大值：0xFFFFFF = 16,777,215 cycles
			        系统时钟频率（SYSCLK_FREQ）：24MHz
              每个时钟周期时间 = 1/24MHz ≈ 41.6666ns
              每微秒的计数值（SysTick->LOAD）= 24				最大微秒数 = 16,777,215 / 24 =	65,536us 
			        每毫秒的计数值（SysTick->LOAD）= 24,000		最大毫秒数 = 16,777,215 / 24,000 = 65ms

              两种方法：
              1. 配置SysTick定时器中断，在中断服务函数中更新时间戳，通过比较时间差来实现延时。
              2. 直接使用SysTick定时器计数，通过循环等待达到延时效果。
 ******************************************************************************/
#include "ms32c0xx_hal.h"
#include "sys_delay.h"


#if SYSTICK_INTERRUPTS_ENABLE

/** SysTick相关变量 **/
static volatile uint32_t systick_counter = 0;
static uint32_t systick_frequency = 0;


/**
  * @brief  初始化SysTick定时器（1ms中断）
  * @param  sysclk_freq: 系统时钟频率（Hz）
  * @retval 0: 成功，1: 失败
  */
uint8_t SysTick_Init(uint32_t sysclk_freq)
{
    systick_frequency = sysclk_freq;
    
    // 配置SysTick每1ms中断一次
    if(SysTick_Config(sysclk_freq / 1000)) {
        return 1; // 配置失败
    }
    
    // 设置SysTick优先级（可选）
    NVIC_SetPriority(SysTick_IRQn, 0);
    
    return 0;
}

/**
  * @brief  SysTick中断服务函数
  */
void SysTick_Handler(void)
{
    systick_counter++;
}

/**
  * @brief  获取当前时间戳（毫秒级）
  * @retval 当前时间戳（从系统启动开始的毫秒数）
  */
uint32_t get_current_timestamp(void)
{
    return systick_counter;
}

/**
  * @brief  获取高精度时间戳（微秒级）
  * @retval 当前时间戳（从系统启动开始的微秒数）
  */
uint64_t get_current_timestamp_us(void)
{
    uint64_t timestamp;
    uint32_t ms, us;
    
    // 先读取毫秒部分
    ms = systick_counter;
    
    // 读取SysTick当前值计算微秒部分
    // SysTick是递减计数器
    us = (SysTick->LOAD - SysTick->VAL) * 1000 / (SYSCLK_FREQ / 1000);
    
    // 组合时间戳
    timestamp = (uint64_t)ms * 1000 + us;
    
    return timestamp;
}


/**
 * @brief  延时函数（毫秒）
 * @param  ms: 要延时的毫秒数
 */
void delay_ms(uint32_t ms)
{
   uint32_t start = get_current_timestamp();
   while((get_current_timestamp() - start) < ms);
}

/**
 * @brief  延时函数（微秒）
 * @param  us: 要延时的微秒数
 */
void delay_us(uint32_t us)
{
   uint64_t start = get_current_timestamp_us();
   while((get_current_timestamp_us() - start) < us);
}

#else
/**
 * @brief 设置SysTick时钟源
 * @param systick_clock_source 时钟源选择，SYSTICK_CLKSOURCE_HCLK或SYSTICK_CLKSOURCE_HCLK_DIV8
 * @retval 无
 * @note   SysTick时钟源选择为HCLK时，延时精度为1us；选择为HCLK/8时，延时精度为8us
 * @warning 无
 */
void SysTick_Clock_Source_Set(uint32_t systick_clock_source)
{
    if (systick_clock_source == SYSTICK_CLKSOURCE_HCLK)
    {
        SysTick->CTRL |= SYSTICK_CLKSOURCE_HCLK;
    }
    else
    {
        SysTick->CTRL &= SYSTICK_CLKSOURCE_HCLK_DIV8;
    }
}


/**
 * @brief 阻塞延时n微秒
 * @param nus 延时时间，单位：微秒
 * @retval 无
 * @note   
 * @warning 无
 */
void systick_delay_us(unsigned int nus)
{
    uint32_t temp;       
    SysTick_Clock_Source_Set(SYSTICK_CLKSOURCE_HCLK);    //select system clock   
    SysTick->LOAD=nus*(SYSCLK_FREQ/1000000); //time relode           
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
    uint32_t temp;
    SysTick_Clock_Source_Set(SYSTICK_CLKSOURCE_HCLK);    //select system clock  
    while(nms)
    {
        if(nms > DELAY_MAX_MS)
        {
            SysTick->LOAD = DELAY_MAX_MS*(SYSCLK_FREQ/1000);
            nms -= DELAY_MAX_MS;
        }
        else
        {
            SysTick->LOAD = nms*(SYSCLK_FREQ/1000);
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
    uint32_t i;
    for(i=0;i<ns;i++)
    {
        systick_delay_ms(500);
        systick_delay_ms(500);
    }
}
#endif


/**
  * @brief  微秒延时函数
  * @param  Delay；延时值
  * @retval 无
  */
void APP_uDelay(uint32_t Delay)
{
	uint32_t temp;
	SysTick->LOAD=Delay*(24000000/1000000);
	SysTick->VAL=0x00;
	SysTick->CTRL|=SysTick_CTRL_ENABLE_Msk;
	do
	{
		temp=SysTick->CTRL;
	}
	while((temp&0x01)&&!(temp&(1<<16)));
	SysTick->CTRL=0x00;
	SysTick->VAL =0x00;
}

