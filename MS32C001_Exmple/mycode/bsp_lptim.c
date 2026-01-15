#include "main.h"
#include "bsp_lptim.h"




/**
  * @brief  配置LPTIM单次模式
  * @param  无
  * @retval 无
  */
void APP_ConfigLPTIMOneShot(void)
{
	LL_APB1_GRP1_EnableClock(LL_APB1_GRP1_PERIPH_LPTIM1);
	/* 配置LPTIM */
	/* 开启LSI */
	LL_RCC_LSI_Enable();

	/* 等待LSI就绪 */
	while(LL_RCC_LSI_IsReady() == 0)
	{}

	/* 配置LSI为LPTIM时钟源 */
	LL_RCC_SetLPTIMClockSource(LL_RCC_LPTIM1_CLKSOURCE_LSI);

	/* LPTIM预分频器128分频 */
	LL_LPTIM_SetPrescaler(LPTIM1,LL_LPTIM_PRESCALER_DIV128);

	/* LPTIM计数周期结束更新ARR */
	LL_LPTIM_SetUpdateMode(LPTIM1,LL_LPTIM_UPDATE_MODE_ENDOFPERIOD);

	/* 使能ARR中断 */
	LL_LPTIM_EnableIT_ARRM(LPTIM1);

	/* 使能NVIC请求 */
	NVIC_EnableIRQ(LPTIM1_IRQn);
	NVIC_SetPriority(LPTIM1_IRQn,1);

	/* 使能LPTIM */
	LL_LPTIM_Enable(LPTIM1);

	/* 配置重装载值：51 */
	LL_LPTIM_SetAutoReload(LPTIM1,51);

	LL_LPTIM_StartCounter(LPTIM1,LL_LPTIM_OPERATING_MODE_ONESHOT);
}


