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
#define uint32_t unsigned long
#define uint16_t unsigned int
#define uint8_t  unsigned char

/***************************** 2. 宏定义 ********************************************/
#define PWM_POWER1 PBD4
#define PWM_POWER2 PBD1
#define PWM_POWER3 PAD5

/* PMOS低电平导通，用开漏上拉，节省功耗 */
#define PWM1_HEAT_ON()   PWM_POWER1=0
#define PWM2_HEAT_ON()   PWM_POWER2=0
#define PWM1_HEAT_OFF()  PWM_POWER1=1
#define PWM2_HEAT_OFF()  PWM_POWER2=1
#define PWM3_HEAT_ON()   PWM_POWER3=0
#define PWM3_HEAT_OFF()  PWM_POWER3=1



#define OUT_MODE_BOOST 0
#define OUT_MODE_NOR   1
#define Heat_PWM_Duty_MAX 128

#define NORMAL_VOLT  (3391UL)
#define POWER_VOLT   (3316UL)
#define NORMAL_POWER  (uint32_t)(NORMAL_VOLT * NORMAL_VOLT * Heat_PWM_Duty_MAX)
#define POWER_POWER   (uint32_t)(POWER_VOLT * POWER_VOLT * Heat_PWM_Duty_MAX)

#define VoltageOffset 40
#define LOAD_OPEN_DETECT_IO 0
#define LOAD_SHORT_DETECT_IO 0
//3.6V->0.36R:3843;0.6R:3950;0.26R:3738;0R:501
#define LOW_OR_SHORT_AD_CHECK_R 3865//3850//3930//3950//3960//4096//

/***************************** 3. 类型定义（typedef/枚举/结构体）**********************/





/***************************** 4. 外部变量声明 ****************************************/

extern uint16_t Smoke_Time;
extern uint8_t pwmstep;



/***************************** 5. 函数声明 ********************************************/
void bsp_pwm_heat_init(void);
void Heat_PWM_Drv(void);
void Heat_PWM_Out(uint8_t out_mode);
void Heat_Function(void);
void PWM_ALL_Off(void);
void Load_AD_Function(void);
void Data_Download_Short(void);
void Goto_Short_Set(void);

#endif

