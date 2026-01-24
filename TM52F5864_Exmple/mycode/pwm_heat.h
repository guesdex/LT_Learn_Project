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
sbit PWM_POWER1 = P3^4;
sbit PWM_POWER2 = P1^2;

/* PMOS低电平导通，用开漏上拉，节省功耗 */
#define PWM1_HEAT_ON()   PWM_POWER1=0
#define PWM2_HEAT_ON()   PWM_POWER2=0
#define PWM1_HEAT_OFF()  PWM_POWER1=1
#define PWM2_HEAT_OFF()  PWM_POWER2=1

/***************************** 3. 类型定义（typedef/枚举/结构体）**********************/

#define OUT_MODE_POWER 0
#define OUT_MODE_NOR   1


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
extern xdata volatile uint8_t Out_Mode;
extern Heater_STEP HeatStep;
extern uint16_t Smoke_Time;
extern uint8_t BlinkerCnt;         // 抽烟超时计数



/***************************** 5. 函数声明 ********************************************/
void Heat_PWM_Init(void);
void Heat_PWM_Drv(void);
void Heat_PWM_Out(Out_Mode_Def Out_Mode);
void Heat_Function(void);
void PWM_ALL_Off(void);
void Load_AD_Function(void);
void Data_Download_Short(void);
void Goto_Short_Set(void);

#endif

