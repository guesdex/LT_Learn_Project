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
#define uint32_t unsigned long
#define uint16_t unsigned int
#define uint8_t  unsigned char
#include "bsp_led.h"

/***************************** 2. 宏定义 ********************************************/
#define DIS_TOP_LOG_SHOW(x) {A3 = x; B3 = x; C3 = x;}
#define DIS_JUVOUS_SHOW(x)  {D3 = x; E3 = x;}

#define DIS_PAT_SHOW(x)    {F3 = x; G3 = x; B4 = x; A4 = x;C4 = x; D4 = x; E4 = x;}

#define DIS_POWER_SHOW(x)  {F4 = x; G4 = x; A5 = x;}
#define DIS_NOR_SHOW(x)    {B5 = x; C5 = x; D5 = x;}

#define DIS_LINE_SHOW(x)   {E5 = x; G5 = x;}
#define DIS_LINGHT_SHOW(x) {F5 = x;}



/***************************** 3. 类型定义（typedef/枚举/结构体）**********************/
typedef enum
{
    Dis_Index_OFF = 0,
    Dis_Index_PowerUp,
    Dis_Index_Swtich_On,
    Dis_Index_Smoke,
    Dis_Index_Smoke_Stop,
    Dis_Index_Smoke_TimeOut,
    Dis_Index_ChargerIn,
    Dis_Index_ChargerOut,
    Dis_Index_ChargerFull,
    Dis_Index_LowBat,
    Dis_Index_Short,
    Dis_Index_Open_Load,
    Dis_Index_LowBat_Alarm,
    Dis_Index_Charge_OutMode,
    Dis_Index_OutMode,
    Dis_Index_Device_On,
    Dis_Index_Device_Off,
    Dis_Index_PreHeat,
    Dis_Index_Discreet,
    Dis_Index_OutMode_1,
    Dis_Index_TEST_RGB,
    Dis_Index_Smoke_TimeOut_1,
}Dis_Index_Def;


typedef enum
{
	DEVICE_OFF = 0,
	DEVICE_ON,
}Device_OnOff_Def;


/***************************** 4. 外部变量声明 ****************************************/
extern Dis_Index_Def Dis_Index;
extern Device_OnOff_Def Device_OnOff;
extern uint16_t Dis_TimeCnt;
extern uint8_t Display_Step;

/***************************** 5. 函数声明 ********************************************/
void Dis_All_Set(uint8_t disbuff);
void Dis_Dig_GeWei(uint8_t data1);
void Dis_Dig_ShiWei(uint8_t data1);
void Dis_Dig_BaiWei(uint8_t data1);
void Dis_Dig_Number(uint8_t data1);
void Dis_Index_Set(Dis_Index_Def index_mode, uint16_t worktime);
void DisplayFunction(void);



#endif

