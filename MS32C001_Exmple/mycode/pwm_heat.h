/************************************************************************************
 * @file    	pwm_heat.h
 * @brief   	定义PWM加热模块的头文件
 * @author  	Jie
 * @version 	1.0
 * @date    	2026-1-08
 * @note    	定义PWM加热模块的头文件
 ***********************************************************************************/
#ifndef __PWM_HEAT_H__
#define __PWM_HEAT_H__

/***************************** 1. 包含头文件 ****************************************/


/***************************** 2. 宏定义 ********************************************/
#define PORT_PWM  GPIOA
#define PIN_PWM   LL_GPIO_PIN_5

/* PMOS低电平导通，用开漏上拉，节省功耗 */
#define PWM_HEAT_ON()   LL_GPIO_ResetOutputPin(PORT_PWM, PIN_PWM)
#define PWM_HEAT_OFF()  {LL_GPIO_SetPinOutputType(PORT_PWM, PIN_PWM, LL_GPIO_OUTPUT_OPENDRAIN);LL_GPIO_SetPinPull(PORT_PWM, PIN_PWM, LL_GPIO_PULL_UP);LL_GPIO_SetOutputPin(PORT_PWM, PIN_PWM);}

/***************************** 3. 类型定义（typedef/枚举/结构体）**********************/
typedef enum
{
    OUT_SW_NONE = 0,
    OUT_SW_1,
    OUT_SW_2,
    OUT_SW_3,
    OUT_SW_4,
    OUT_SW_5,
}OUT_SW_t;

typedef enum
{
	HEAT_STEP_OFF = 0,
	HEAT_STEP_CHK_R,
	HEAT_STEP_CHK_R_ON,
	HEAT_STEP_CHK_R1,
	HEAT_STEP_CHK_R2,
	HEAT_STEP_CHK_R3,
	HEAT_STEP_PWM,
	HEAT_STEP_OPEN,
	HEAT_STEP_SHORT,
} Heater_STEP;

/***************************** 4. 外部变量声明 ****************************************/
extern Heater_STEP HeatStep;

/***************************** 5. 函数声明 ********************************************/
void PWM_Heat_Init(void);
void PWM_Heat(void);
void PWM_Out(OUT_SW_t out_sw);

#endif

