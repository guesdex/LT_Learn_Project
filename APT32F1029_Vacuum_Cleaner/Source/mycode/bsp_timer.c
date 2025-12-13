#include "bsp_common.h"
#include "bsp_timer.h"
#include "apt32f102_bt.h"



bt_timer_t delay;


/**
 * @brief 初始化BT0定时器
 * @param N
 * @retval 无
 * @note   该函数初始化BT0定时器,设置BT0为连续计数模式,48分频,计数周期为1us
 * @warning 无
 */
void BT0_Init(void)
{
    BT_DeInit(BT0);             // 先将BT0复位
	BT_IO_Init(BT0_PA15);       // 初始化PA0.15的IO引脚,设置为BT0的输出模式
    // 配置BT0，计数器时钟使能,预分频器为47,立即模式(START控制位一旦被清除BT就立即停止工作),连续计数模式,基于PCLK分频计数
	BT_Configure(BT0,BTCLK_EN,47,BT_IMMEDIATE,BT_CONTINUOUS,BT_PCLKDIV);
    // 配置BT0,设置BT开始计数时为高电平,BT停止计数时为低电平,禁止外部触发,同步命令禁用,单次触发模式,禁用硬件自动触发,硬件自动重载(当CNT计数值等于PRDR时， CNT自动清零，重新开始计数)
	BT_ControlSet_Configure(BT0,BT_START_HIGH,BT_IDLE_LOW,BT_SYNC_DIS,BT_SYNCMD_DIS,BT_OSTMDX_ONCE,BT_AREARM_DIS,BT_CNTRLD_EN);
    BT_Period_CMP_Write(BT0,1000,1000);     // 设置BT0的周期寄存器为1000,比较寄存器为1000
	BT_Start(BT0);          // 使能BT0的计数器
	BT_ConfigInterrupt_CMD(BT0,ENABLE,BT_PEND);     // 使能BT0的PEND中断
	BT0_INT_ENABLE();                   // 使能BT0的中断
}


/**
 * @brief BT0中断处理函数
 * @param 无
 * @retval 无
 * @note   该函数现主要处理BT0的PEND中断,每1ms进入一次
 * @warning 无
 */
void BT0IntHandler(void) 
{
    // ISR content ...
	if((BT0->MISR&BT_PEND)==BT_PEND)				//BT0 PEND interrupt
	{
		BT0->ICR = BT_PEND;
        if(delay.timer_ms < 1000000)
        {
            delay.timer_ms++;
        }
	}
	else if((BT0->MISR&BT_CMP)==BT_CMP)				//BT0 CMP Match interrupt 
	{
		BT0->ICR = BT_CMP;
	}
	else if((BT0->MISR&BT_OVF)==BT_OVF)				//BT0 OVF interrupt
	{
		BT0->ICR = BT_OVF;
	} 
	else if((BT0->MISR&BT_EVTRG)==BT_EVTRG)			//BT0 Event trigger interrupt
	{
		BT0->ICR = BT_EVTRG;
	} 
}






