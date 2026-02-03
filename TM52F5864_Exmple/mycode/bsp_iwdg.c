#include "bsp_iwdg.h"
#include "main.h"



/*  看门狗定时器预分频时间选择
00: 512ms WDT overflow rate
01: 256ms WDT overflow rate
10: 128ms WDT overflow rate
11: 64ms WDT overflow rate   
*/
/**
 * @brief 初始化看门狗定时器
 * @param 无
 * @retval 无
 * @note   528ms的溢出时间
 * @warning 
 */
void bsp_lvd_iwdg_init(void)
{
	INTE1  	&= ~LVDIE;	// 关闭欠压中断
	INTFLG 	&= ~LVDIF;	// 清除LVD中断标志
	LVD_DISABLE;	// LVD Power Down：LVD Disable
	LVDSEL_2510mV;	// LVD选择2.51V
	LVDHYS_ENABLE;	// LVD电压迟滞使能
	LVDDT_16T_DIV_FRC(10);	//LVD去抖动时间 10*TLVD
	LVD_ENABLE;		// LVD Power Down：LVD Enable
	LVD_DISABLE;	// LVD Power Down：LVD Disable
	PDOWN_LVD_DISABLE;	 //设置休眠低功耗模式下，禁用LVD

	// 初始化WDG
	OPTION = (OPTION & 0xCF) | WDTPSC_00;	// 528ms
	WDT_RUN_FAST_DIS_ILDE;          // WDT Enable in Fast/Slow, Disable in Idle/Stop MODE
	CLR_WDT;
}


