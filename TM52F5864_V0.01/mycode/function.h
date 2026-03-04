/************************************************************************************
 * @file    	function.h
 * @brief   	功能声明头文件
 * @author  	Jie
 * @version 	1.0
 * @date    	2026-1-21
 * @note
 ***********************************************************************************/
#ifndef __FUNCTION_H__
#define __FUNCTION_H__

/***************************** 1. 包含头文件 ****************************************/
#define uint32_t unsigned long
#define uint16_t unsigned int
#define uint8_t  unsigned char

/***************************** 2. 宏定义 ********************************************/
sbit MIC = P3^2;

#define SleepDelayCnt_MAX   200

#define	MODE_POWERON	0
#define	MODE_NORMAL		1
#define	MODE_SLEEP		2

/***************************** 3. 类型定义（typedef/枚举/结构体）**********************/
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

/* Time */
extern uint8_t time_cnt_1ms;
extern uint8_t time_cnt_2ms;
extern uint8_t time_cnt_10ms;
extern uint16_t time_test_cnt;


extern xdata volatile uint16_t FlagSmoke;
extern xdata volatile uint8_t BAT_Level;			// 电池电量 0 - 100
extern xdata volatile uint8_t out_mode;
extern Heater_STEP HeatStep;
extern uint16_t res_time;		// 开机时间

extern uint16_t sleeptime;
extern uint8_t work_mode;
/***************************** 5. 函数声明 ********************************************/
void my_main(void);

#endif

