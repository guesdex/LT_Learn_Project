/************************************************************************************
 * @file    	display.h
 * @brief   	显示头文件
 * @author  	Jie
 * @version 	1.0
 * @date    	2026-1-09
 * @note    
 ***********************************************************************************/
#ifndef __DISPLAY_H__
#define __DISPLAY_H__

/***************************** 1. 包含头文件 ****************************************/
#include "stdint.h"
#include "led_drv.h"


/***************************** 2. 宏定义 ********************************************/




/***************************** 3. 类型定义（typedef/枚举/结构体）**********************/
typedef enum
{
    UI_OFF = 0,
    UI_POWER_UP,
    UI_MAIN,
    UI_SMOKE,
    UI_SMOKE_STOP,
    UI_SMOKE_TIME_OUT,
    UI_CHARGER_IN,
    UI_CHARGER_OUT,
    UI_CHARGER_FULL,
    UI_LOW_BAT,
    UI_SHORT,
    UI_OPEN_LOAD,
    UI_LOW_BAT_ALARM,
    UI_DEVICE_ON,
    UI_DEVICE_OFF,
}UI_Index_Def;


typedef enum
{
	DEVICE_OFF = 0,
	DEVICE_ON,
}Device_OnOff_Def;


/***************************** 4. 外部变量声明 ****************************************/
extern UI_Index_Def ui_index;
extern Device_OnOff_Def Device_OnOff;
extern uint16_t ui_time_cnt;
extern uint8_t ui_step;

/***************************** 5. 函数声明 ********************************************/

void UI_Index_Set(UI_Index_Def index_mode, uint16_t worktime);
void lcd_mcg(void);


#endif

