#include "bsp_gpio.h"
#include "main.h"
#include "prj.h"



void bsp_gpio_init(void)
{
    /* Enable clock */


    /* Configure LED1-LED7*/
    /* 开漏+上拉+唤醒+高灌 */
    P0 = 0x08;      // 拉低LED引脚
    P0MOD76 = PIN_H_MODE_OD_HC | PIN_L_MODE_OD_HC;
    P0MOD54 = PIN_H_MODE_OD_HC | PIN_L_MODE_OD_HC;
    P0MOD32 = PIN_H_MODE_OD_IPU | PIN_L_MODE_OD_HC;
    P0MOD10 = PIN_H_MODE_OD_HC | PIN_L_MODE_OD_HC;


    /* Configure CHARGE */


    /* Configure UART_TX */


    /* Configure PWM */
    PWM1_HEAT_OFF();
    PWM2_HEAT_OFF();
    SET_REG_BITS(P3MOD54,P34MOD,PIN_L_MODE_PP);
    SET_REG_BITS(P1MOD32,P12MOD,PIN_L_MODE_PP);


    /* Configure ADC1 */
    SET_REG_BITS(P2MOD10,P20MOD,PIN_L_MODE_ADC);        // P2.0 配置为ADC模式
    SET_REG_BITS(P1MOD54,P15MOD,PIN_H_MODE_ADC);        // P1.5 配置为ADC模式

    /* Configure KEY */
	SET_REG_BITS(P2MOD10,P21MOD,PIN_L_MODE_OD_IPU);         // key，P2.1

    /* Configure CHARGE ENABLE */


    /* Configure MIC */
    SET_REG_BITS(P3MOD32,P32MOD,PIN_L_MODE_OD_IPU);
    MIC = 1;
}


