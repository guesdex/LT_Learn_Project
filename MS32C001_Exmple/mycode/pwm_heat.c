#include "main.h"
#include "pwm_heat.h"
#include "bsp_adc.h"
#include "Power_Voltage_Lib.h"



void PWM_Heat_Init(void)
{
    /* Enable GPIOA clock */
    LL_IOP_GRP1_EnableClock(LL_IOP_GRP1_PERIPH_GPIOA);

    /* Configure PA5 in output mode */
    LL_GPIO_SetPinMode(PORT_PWM, PIN_PWM, LL_GPIO_MODE_OUTPUT);

    /* Configure GPIO speed in very high speed */
    LL_GPIO_SetPinSpeed(PORT_PWM, PIN_PWM, LL_GPIO_SPEED_FREQ_VERY_HIGH);

    /* Default (after reset) is no pull */
    LL_GPIO_SetPinPull(PORT_PWM, PIN_PWM, LL_GPIO_PULL_DOWN);
}




uint16_t Battery_Voltage_mV;
uint16_t PWM_Duty_Calc;



#define ADC1_CHANNEL LL_ADC_CHANNEL_3

#define OUT_VOLTAGE_mv_5  3600
#define OUT_VOLTAGE_mv_4  3200
#define OUT_VOLTAGE_mv_3  2800
#define OUT_VOLTAGE_mv_2  2500
#define OUT_VOLTAGE_mv_1  2200


#define DUTY_MAX    128

#define BATTERY_VOLTAGE 4200
#define ADC_GetValue LL_ADC_GetValue(ADC1)
void PWM_Out(OUT_SW_t out_sw)
{
    uint16_t AD_Ref;
    uint16_t AD_Voltage;
    AD_Ref = APP_AdcConvert(LL_ADC_CHANNEL_VREFINT);
    AD_Voltage = APP_AdcConvert(ADC1_CHANNEL);
    Battery_Voltage_mV = Voltage_mV_Calculate(AD_Ref, AD_Voltage);

    switch(out_sw)
    {
        case OUT_SW_NONE:
            PWM_Duty_Calc = 0;
            break;
        case OUT_SW_1:
            PWM_Duty_Calc = PWM_Duty_Calculte_V_Avg(OUT_VOLTAGE_mv_1, Battery_Voltage_mV, DUTY_MAX);
            break;
        case OUT_SW_2:
            PWM_Duty_Calc = PWM_Duty_Calculte_V_Avg(OUT_VOLTAGE_mv_2, Battery_Voltage_mV, DUTY_MAX);
            break;
        case OUT_SW_3:
            PWM_Duty_Calc = PWM_Duty_Calculte_V_Avg(OUT_VOLTAGE_mv_3, Battery_Voltage_mV, DUTY_MAX);
            break;
        case OUT_SW_4:
            PWM_Duty_Calc = PWM_Duty_Calculte_V_Avg(OUT_VOLTAGE_mv_4, Battery_Voltage_mV, DUTY_MAX);
            break;
        case OUT_SW_5:
            PWM_Duty_Calc = PWM_Duty_Calculte_V_Avg(OUT_VOLTAGE_mv_5, Battery_Voltage_mV, DUTY_MAX);
            break;
        default:
            break;
    }
}

uint8_t PWM_HEAT_ON_FLAG = 0;
uint8_t PWM_Duty_CNT = 0;


void PWM_Heat()
{
    if(PWM_Duty_Calc == 0)
    {
        PWM_HEAT_ON_FLAG = 0;
        PWM_HEAT_OFF();
        return;
    }

    if(DUTY_MAX <= PWM_Duty_CNT)
    {
        PWM_Duty_CNT = 0;
    }
    
    if(++PWM_Duty_CNT < PWM_Duty_Calc)
    {
        PWM_HEAT_ON();
        PWM_HEAT_ON_FLAG = 1;
    }
    else
    {
        PWM_HEAT_OFF();
        PWM_HEAT_ON_FLAG = 0;
    }
}



