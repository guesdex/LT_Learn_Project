/************************************************************************************
 * @file    	prj.h
 * @brief   	项目头文件
 * @author  	Jie
 * @version 	1.0
 * @date    	2025-12-09
 * @note    
 ***********************************************************************************/
#ifndef __PRJ_H__
#define __PRJ_H__

/***************************** 1. 包含头文件 ****************************************/
#include "REGtenxTM52F5864.h"
#include "intrins.h"
#include "TM52F5864_sfr_config.h"
#include "stdint.h"
#include "sys_init.h"
#include "sys_delay.h"
#include "adc_drv.h"
#include "led_drv.h"
#include "key.h"
#include "display.h"
#include "bat_management.h"
#include "charge.h"
#include "pwm_heat.h"
#include "bomb.h"
#include "function.h"
#include "com.h"
#include "sleep.h"



/***************************** 2. 宏定义 ********************************************/
/* 时间标志位 */
#define F_TIME_10MS_DIV1 flag_Time1._bit._bit0
#define F_TIME_10MS_DIV2 flag_Time1._bit._bit1
#define F_TIME_10MS_DIV3 flag_Time1._bit._bit2
#define F_TIME_10MS_DIV4 flag_Time1._bit._bit3
#define F_TIME_10MS_DIV5 flag_Time1._bit._bit4
#define F_TIME_1MS flag_Time1._bit._bit5
#define F_TIME_2MS flag_Time1._bit._bit6
#define F_TIME_10MS flag_Time1._bit._bit7

/* 标志位 */
#define F_FLAG_WDG flag_1._bit._bit0
#define F_HEAT_CHK_R flag_1._bit._bit1
#define F_HEAT_ON flag_1._bit._bit2
#define F_PUFF_ON flag_1._bit._bit3
#define F_HEAT_ON_INIT flag_1._bit._bit4
#define F_PWM_ACT_1 flag_1._bit._bit5
#define F_PWM_ACT_2 flag_1._bit._bit6
#define F_LOAD_TOUCH flag_1._bit._bit7

#define F_CHARGE_IN		flag_2._bit._bit0
#define F_CHARGE_IN_ACT	flag_2._bit._bit1
#define F_CHARGE_FAULT	flag_2._bit._bit2
#define F_CHARGE_FULL	flag_2._bit._bit3
#define F_CHARGE_FULL_ACT	flag_2._bit._bit4
#define F_BAT_UPDATE_OFF	flag_2._bit._bit5
#define F_CHARGE_BREATH		flag_2._bit._bit6
#define F_DEVICE_LOCK	flag_2._bit._bit7

#define F_PWM_ACT_GET_AD	flag_3._bit._bit0
#define F_PWM1_EN			flag_3._bit._bit1
#define F_PWM2_EN			flag_3._bit._bit2
#define F_HEATER_SWITCH		flag_3._bit._bit3
#define F_DEVICE_ON_OFF		flag_3._bit._bit4
#define F_KEY1_ACT			flag_3._bit._bit5
#define F_PUFF_MIC			flag_3._bit._bit6
#define F_DISCREET_IN		flag_3._bit._bit7


/***************************** 3. 类型定义（typedef/枚举/结构体）**********************/
typedef union{
	unsigned char all8bit;
	struct{
		unsigned char _bit0: 1;
		unsigned char _bit1: 1;
		unsigned char _bit2: 1;
		unsigned char _bit3: 1;
		unsigned char _bit4: 1;
		unsigned char _bit5: 1;
		unsigned char _bit6: 1;
		unsigned char _bit7: 1;
	}_bit;
}_mainFlag;


typedef  struct
{
	unsigned char   LoadOld;   			//负载旧状态
	unsigned char   LoadNew;   			//负载新状态
	unsigned char   LoadCnt;   			//上下阻检测计数
}RunLoad_TypeDef;

/***************************** 4. 外部变量声明 ****************************************/
extern _mainFlag flag_Time1;
extern _mainFlag flag_1;
extern _mainFlag flag_2;
extern _mainFlag flag_3;
/***************************** 5. 函数声明 ********************************************/


#endif

