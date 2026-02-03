/************************************************************************************
 * @file    	led_drv.h
 * @brief   	LED驱动头文件
 * @author  	Jie
 * @version 	1.0
 * @date    	2026-1-09
 * @note    	
 ***********************************************************************************/
#ifndef __LED_DRV_H__
#define __LED_DRV_H__

/***************************** 1. 包含头文件 ****************************************/
#include "prj.h"

/***************************** 2. 宏定义 ********************************************/

/* 点矩阵显示,共阴极,列选,行选 */
#define _A  bit0
#define _B  bit1
#define _C  bit2
#define _D  bit3
#define _E  bit4
#define _F  bit5
#define _G  bit6
#define _H  bit7
#define _1  0
#define _2  1
#define _3  2
#define _4  3
#define _5  4
#define _6  5
#define _7  6
#define _8  7
#define _9  8
#define _10  9

#define LED_POINT(x, y) LED_Data[y].Data_bit.x              // 转换为点矩阵,x为列,y为行,1点亮,0熄灭

/* LED引脚定义 */
sbit LED1 = P0^2;
#define LED_1_PIN_H()      LED1 = 1;
#define LED_1_PIN_L()      LED1 = 0;
#define LED_1_SET_OUT()    P0MOD32 = P0MOD32 & 0xF0 | PIN_L_MODE_PP;
#define LED_1_SET_HC()     P0MOD32 = P0MOD32 & 0xF0 | PIN_L_MODE_OD_IPU_WAKEUP_HC
#define LED_1_SET_IN()     P0MOD32 = P0MOD32 & 0xF0 | PIN_L_MODE_OD;

sbit LED2 = P0^1;
#define LED_2_PIN_H()      LED2 = 1;
#define LED_2_PIN_L()      LED2 = 0;
#define LED_2_SET_OUT()    P0MOD10 = P0MOD10 & 0x0F | PIN_H_MODE_PP;
#define LED_2_SET_HC()     P0MOD10 = P0MOD10 & 0x0F | PIN_H_MODE_OD_IPU_WAKEUP_HC;
#define LED_2_SET_IN()     P0MOD10 = P0MOD10 & 0x0F | PIN_H_MODE_OD;



sbit LED3 = P0^0;
#define LED_3_PIN_H()      LED3 = 1;
#define LED_3_PIN_L()      LED3 = 0;
#define LED_3_SET_OUT()    P0MOD10 = P0MOD10 & 0xF0 | PIN_L_MODE_PP;
#define LED_3_SET_HC()     P0MOD10 = P0MOD10 & 0xF0 | PIN_L_MODE_OD_IPU_WAKEUP_HC;
#define LED_3_SET_IN()     P0MOD10 = P0MOD10 & 0xF0 | PIN_L_MODE_OD;

sbit LED4 = P0^4;
#define LED_4_PIN_H()      LED4 = 1;
#define LED_4_PIN_L()      LED4 = 0;
#define LED_4_SET_OUT()    P0MOD54 = P0MOD54 & 0xF0 | PIN_L_MODE_PP;
#define LED_4_SET_HC()     P0MOD54 = P0MOD54 & 0xF0 | PIN_L_MODE_OD_IPU_WAKEUP_HC;
#define LED_4_SET_IN()     P0MOD54 = P0MOD54 & 0xF0 | PIN_L_MODE_OD;

sbit LED5 = P0^5;
#define LED_5_PIN_H()      LED5 = 1;
#define LED_5_PIN_L()      LED5 = 0;
#define LED_5_SET_OUT()    P0MOD54 = P0MOD54 & 0x0F | PIN_H_MODE_PP;
#define LED_5_SET_HC()     P0MOD54 = P0MOD54 & 0x0F | PIN_H_MODE_OD_IPU_WAKEUP_HC;
#define LED_5_SET_IN()     P0MOD54 = P0MOD54 & 0x0F | PIN_H_MODE_OD;

sbit LED6 = P0^6;
#define LED_6_PIN_H()      LED6 = 1;
#define LED_6_PIN_L()      LED6 = 0;
#define LED_6_SET_OUT()    P0MOD76 = P0MOD76 & 0xF0 | PIN_L_MODE_PP;
#define LED_6_SET_HC()     P0MOD76 = P0MOD76 & 0xF0 | PIN_L_MODE_OD_IPU_WAKEUP_HC;
#define LED_6_SET_IN()     P0MOD76 = P0MOD76 & 0xF0 | PIN_L_MODE_OD;

sbit LED7 = P0^7;
#define LED_7_PIN_H()      LED7 = 1;
#define LED_7_PIN_L()      LED7 = 0;
#define LED_7_SET_OUT()    P0MOD76 = P0MOD76 & 0x0F | PIN_H_MODE_PP;
#define LED_7_SET_HC()     P0MOD76 = P0MOD76 & 0x0F | PIN_H_MODE_OD_IPU_WAKEUP_HC;
#define LED_7_SET_IN()     P0MOD76 = P0MOD76 & 0x0F | PIN_H_MODE_OD;

#define A1  LED_Data[_1].Data_bit._A
#define B1  LED_Data[_1].Data_bit._B
#define C1  LED_Data[_1].Data_bit._C
#define D1  LED_Data[_1].Data_bit._D
#define E1  LED_Data[_1].Data_bit._E
#define F1  LED_Data[_1].Data_bit._F
#define G1  LED_Data[_1].Data_bit._G
#define A2  LED_Data[_2].Data_bit._A
#define B2  LED_Data[_2].Data_bit._B
#define C2  LED_Data[_2].Data_bit._C
#define D2  LED_Data[_2].Data_bit._D
#define E2  LED_Data[_2].Data_bit._E
#define F2  LED_Data[_2].Data_bit._F
#define G2  LED_Data[_2].Data_bit._G
#define A3  LED_Data[_3].Data_bit._A
#define B3  LED_Data[_3].Data_bit._B
#define C3  LED_Data[_3].Data_bit._C
#define D3  LED_Data[_3].Data_bit._D
#define E3  LED_Data[_3].Data_bit._E
#define F3  LED_Data[_3].Data_bit._F
#define G3  LED_Data[_3].Data_bit._G
#define A4  LED_Data[_4].Data_bit._A
#define B4  LED_Data[_4].Data_bit._B
#define C4  LED_Data[_4].Data_bit._C
#define D4  LED_Data[_4].Data_bit._D
#define E4  LED_Data[_4].Data_bit._E
#define F4  LED_Data[_4].Data_bit._F
#define G4  LED_Data[_4].Data_bit._G
#define A5  LED_Data[_5].Data_bit._A
#define B5  LED_Data[_5].Data_bit._B
#define C5  LED_Data[_5].Data_bit._C
#define D5  LED_Data[_5].Data_bit._D
#define E5  LED_Data[_5].Data_bit._E
#define F5  LED_Data[_5].Data_bit._F
#define G5  LED_Data[_5].Data_bit._G
#define A6  LED_Data[_6].Data_bit._A
#define B6  LED_Data[_6].Data_bit._B
#define C6  LED_Data[_6].Data_bit._C
#define D6  LED_Data[_6].Data_bit._D
#define E6  LED_Data[_6].Data_bit._E
#define F6  LED_Data[_6].Data_bit._F
#define G6  LED_Data[_6].Data_bit._G



/* LED各部分显示 */
#define DIS_TOP_LOG_SHOW(x) {A3 = x; B3 = x; C3 = x;}
#define DIS_JUVOUS_SHOW(x)  {D3 = x; E3 = x;}

#define DIS_PAT_SHOW(x)    {F3 = x; G3 = x; B4 = x; A4 = x;C4 = x; D4 = x; E4 = x;}

#define DIS_POWER_SHOW(x)  {F4 = x; G4 = x; A5 = x;}
#define DIS_NOR_SHOW(x)    {B5 = x; C5 = x; D5 = x;}

#define DIS_LINE_SHOW(x)   {E5 = x; G5 = x;}
#define DIS_LINGHT_SHOW(x) {F5 = x;}


/***************************** 3. 类型定义（typedef/枚举/结构体）**********************/
typedef union
{
    unsigned char data1;                 // 联合体共享同一地址空间，Data_bit每一位都对应Data
    struct
    {
        unsigned char bit0 : 1;
        unsigned char bit1 : 1;
        unsigned char bit2 : 1;
        unsigned char bit3 : 1;
        unsigned char bit4 : 1;
        unsigned char bit5 : 1;
        unsigned char bit6 : 1;
        unsigned char bit7 : 1;
    }Data_bit;
}Data_t;


/***************************** 4. 外部变量声明 ****************************************/
extern Data_t LED_Data[8];
extern uint8_t breathcnt;
extern uint8_t dutycnt;
extern uint8_t direct;


/***************************** 5. 函数声明 ********************************************/
void LED_PIN_ALL_Input(void);
void LED_Drv(void);
void LED_All_Set(uint8_t disbuff);
void Dig_GeWei(uint8_t data1);
void Dig_ShiWei(uint8_t data1);
void Dig_BaiWei(uint8_t data1);
void Dig_Number(uint8_t data1);
void Dig_All(uint8_t x);


#endif

