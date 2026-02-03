#include "bsp_gpio.h"
#include "main.h"
#include "prj.h"



/**
 * @brief  GPIO初始化函数
 * @param  None
 * @retval None
 * @note   初始化GPIO引脚,同时用于低功耗前的引脚配置
 * @warning 
 */
void bsp_gpio_init(void)
{

    P0 = 0x08;      // 开漏上拉
    P0MOD76 = PIN_H_MODE_OD_IPU_WAKEUP_HC | PIN_L_MODE_OD_IPU_WAKEUP_HC;      // LED7, LED6
    P0MOD54 = PIN_H_MODE_OD_IPU_WAKEUP_HC | PIN_L_MODE_OD_IPU_WAKEUP_HC;      // LED5, LED4
    P0MOD32 = PIN_H_MODE_OD_IPU | PIN_L_MODE_OD_IPU_WAKEUP_HC;      //     , LED1
    P0MOD10 = PIN_H_MODE_OD_IPU_WAKEUP_HC | PIN_L_MODE_OD_IPU_WAKEUP_HC;      // LED2, LED3


    /* Configure PWM */
    P1 = 0xFF;
    P1MOD76 = PIN_H_MODE_OD_IPU | PIN_L_MODE_OD_IPU;        // 
    P1MOD54 = PIN_H_MODE_ADC | PIN_L_MODE_OD;           // ADC2, CIPX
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


}



void  PORTWKUP_ISR(void) interrupt 8
{
	INTFLG &= ~PCIF;	//clear interrupt flag
	F_FLAG_WDG = 0;
}

