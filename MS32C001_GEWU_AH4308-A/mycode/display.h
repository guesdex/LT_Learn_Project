/************************************************************************************
 * @file    	display.h
 * @brief   	显示头文件
 * @author  	Jie
 * @version 	1.0
 * @date    	2025-12-09
 * @note    	
 ***********************************************************************************/
#ifndef __DISPLAY_H__
#define __DISPLAY_H__

/***************************** 1. 包含头文件 ****************************************/


/***************************** 2. 宏定义 ********************************************/

/* 所有LED引脚设置为输入模式 
GPIOA:0 
GPIOB:0 1 2 4 7 
GPIOC:1
00：输入模式
*/
#define GPIOA_ALL_INPUT_MASK    0xfffffffc
#define GPIOB_ALL_INPUT_MASK    0xffff3cc0
#define GPIOC_ALL_INPUT_MASK    0xfffffff3

/* 所有LED引脚设置为模拟模式
GPIOA:0 
GPIOB:0 1 2 4 7 
GPIOC:1
11：模拟模式
*/
#define GPIOA_ALL_ANALOG_MASK    0x00000001
#define GPIOB_ALL_ANALOG_MASK    0x0000c33f
#define GPIOC_ALL_ANALOG_MASK    0x0000000c


/* LED引脚设置为输出模式 */
#define GPIO_MODE_OUTPUT_PIN_0  (0x00000001<<0)
#define GPIO_MODE_OUTPUT_PIN_1  (0x00000001<<2)
#define GPIO_MODE_OUTPUT_PIN_2  (0x00000001<<4)
#define GPIO_MODE_OUTPUT_PIN_3  (0x00000001<<6)
#define GPIO_MODE_OUTPUT_PIN_4  (0x00000001<<8)
#define GPIO_MODE_OUTPUT_PIN_5  (0x00000001<<10)
#define GPIO_MODE_OUTPUT_PIN_6  (0x00000001<<12)
#define GPIO_MODE_OUTPUT_PIN_7  (0x00000001<<14)
#define GPIO_MODE_OUTPUT_PIN_8  (0x00000001<<16)
#define GPIO_MODE_OUTPUT_PIN_9  (0x00000001<<18)
#define GPIO_MODE_OUTPUT_PIN_10  (0x00000001<<20)
#define GPIO_MODE_OUTPUT_PIN_11  (0x00000001<<22)
#define GPIO_MODE_OUTPUT_PIN_12  (0x00000001<<24)
#define GPIO_MODE_OUTPUT_PIN_13  (0x00000001<<26)
#define GPIO_MODE_OUTPUT_PIN_14  (0x00000001<<28)
#define GPIO_MODE_OUTPUT_PIN_15  (0x00000001<<30)

/* LED引脚定义 */
#define PORT_LED1    GPIOB
#define PIN_LED1     LL_GPIO_PIN_4
#define GPIO_MODE_OUTPUT_PIN_LED1  GPIO_MODE_OUTPUT_PIN_4
#define LED_1_PIN_H()      LL_GPIO_SetOutputPin(PORT_LED1, PIN_LED1);
#define LED_1_PIN_L()      LL_GPIO_ResetOutputPin(PORT_LED1, PIN_LED1);
#define LED_1_SET_OUT()    PORT_LED1->MODER |= GPIO_MODE_OUTPUT_PIN_LED1;

#define PORT_LED2    GPIOB
#define PIN_LED2     LL_GPIO_PIN_2
#define GPIO_MODE_OUTPUT_PIN_LED2  GPIO_MODE_OUTPUT_PIN_2
#define LED_2_PIN_H()      LL_GPIO_SetOutputPin(PORT_LED2, PIN_LED2);
#define LED_2_PIN_L()      LL_GPIO_ResetOutputPin(PORT_LED2, PIN_LED2);
#define LED_2_SET_OUT()    PORT_LED2->MODER |= GPIO_MODE_OUTPUT_PIN_LED2;

#define PORT_LED3    GPIOB
#define PIN_LED3     LL_GPIO_PIN_1
#define GPIO_MODE_OUTPUT_PIN_LED3  GPIO_MODE_OUTPUT_PIN_1
#define LED_3_PIN_H()      LL_GPIO_SetOutputPin(PORT_LED3, PIN_LED3);
#define LED_3_PIN_L()      LL_GPIO_ResetOutputPin(PORT_LED3, PIN_LED3);
#define LED_3_SET_OUT()    PORT_LED3->MODER |= GPIO_MODE_OUTPUT_PIN_LED3;

#define PORT_LED4    GPIOB
#define PIN_LED4     LL_GPIO_PIN_0
#define GPIO_MODE_OUTPUT_PIN_LED4  GPIO_MODE_OUTPUT_PIN_0
#define LED_4_PIN_H()      LL_GPIO_SetOutputPin(PORT_LED4, PIN_LED4);
#define LED_4_PIN_L()      LL_GPIO_ResetOutputPin(PORT_LED4, PIN_LED4);
#define LED_4_SET_OUT()    PORT_LED4->MODER |= GPIO_MODE_OUTPUT_PIN_LED4;

#define PORT_LED5    GPIOA
#define PIN_LED5     LL_GPIO_PIN_0
#define GPIO_MODE_OUTPUT_PIN_LED5  GPIO_MODE_OUTPUT_PIN_0
#define LED_5_PIN_H()      LL_GPIO_SetOutputPin(PORT_LED5, PIN_LED5);
#define LED_5_PIN_L()      LL_GPIO_ResetOutputPin(PORT_LED5, PIN_LED5);
#define LED_5_SET_OUT()    PORT_LED5->MODER |= GPIO_MODE_OUTPUT_PIN_LED5;

#define PORT_LED6    GPIOC
#define PIN_LED6     LL_GPIO_PIN_1
#define GPIO_MODE_OUTPUT_PIN_LED6  GPIO_MODE_OUTPUT_PIN_1
#define LED_6_PIN_H()      LL_GPIO_SetOutputPin(PORT_LED6, PIN_LED6);
#define LED_6_PIN_L()      LL_GPIO_ResetOutputPin(PORT_LED6, PIN_LED6);
#define LED_6_SET_OUT()    PORT_LED6->MODER |= GPIO_MODE_OUTPUT_PIN_LED6;

#define PORT_LED7    GPIOB
#define PIN_LED7     LL_GPIO_PIN_7
#define GPIO_MODE_OUTPUT_PIN_LED7  GPIO_MODE_OUTPUT_PIN_7
#define LED_7_PIN_H()      LL_GPIO_SetOutputPin(PORT_LED7, PIN_LED7);
#define LED_7_PIN_L()      LL_GPIO_ResetOutputPin(PORT_LED7, PIN_LED7);
#define LED_7_SET_OUT()    PORT_LED7->MODER |= GPIO_MODE_OUTPUT_PIN_LED7;

/* 点矩阵显示,共阴极,列选,行选 */
#define _A  bit7
#define _B  bit6
#define _C  bit5
#define _D  bit4
#define _E  bit3
#define _F  bit2
#define _G  bit1
#define _H  bit0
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

#define DIS_DUTY_MAX    10          // 最大占空比
#define DIS_DUTY_188    10          // 设置数码管占空比
#define DIS_DUTY_BAT    10          // 设置电池图标占空比


#define Voltage_V_To_mV(x)	(uint16_t)(x*1000)

/***************************** 3. 类型定义（typedef/枚举/结构体）**********************/
typedef union
{
    unsigned char data;                 // 联合体共享同一地址空间，Data_bit每一位都对应Data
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
    Dis_Index_Error,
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
} Device_OnOff_Def;


/***************************** 4. 外部变量声明 ****************************************/
extern Data_t LED_Data[9];
extern Dis_Index_Def Dis_Index;
extern Device_OnOff_Def Device_OnOff;
extern uint16_t Dis_TimeCnt;
extern uint8_t Display_Step;

/***************************** 5. 函数声明 ********************************************/
#define DIS_POINT_SHOW(x) {LED_POINT(_E,_7)=x;}

#define DIS_CLOUDS_SHOW(x) {LED_POINT(_A,_3)=x;LED_POINT(_B,_3)=x;LED_POINT(_C,_3)=x;LED_POINT(_D,_3)=x;LED_POINT(_E,_3)=x;}
#define DIS_BALANCE_SHOW(x) {LED_POINT(_A,_4)=x;LED_POINT(_B,_4)=x;LED_POINT(_C,_4)=x;LED_POINT(_D,_4)=x;LED_POINT(_E,_4)=x;}
#define DIS_FLAVOR_SHOW(x) {LED_POINT(_A,_5)=x;LED_POINT(_B,_5)=x;LED_POINT(_C,_5)=x;LED_POINT(_D,_5)=x;LED_POINT(_E,_5)=x;}
#define DIS_BLINKER_SHOW(x) {LED_POINT(_A,_6)=x;LED_POINT(_B,_6)=x;LED_POINT(_C,_6)=x;LED_POINT(_D,_6)=x;}
#define DIS_BAT_SHOW(x) {LED_POINT(_A,_7)=x;LED_POINT(_B,_7)=x;LED_POINT(_C,_7)=x;}


void APP_ConfigDISPLAY(void);
void LED_Drv(void);
void LED_PIN_ALL_Input(void);
void LED_PIN_ALL_ANALOG(void);
void Dis_Dig_Number(unsigned char number);
void DisplayFunction(void);
void Dis_Index_Set(Dis_Index_Def index_mode, uint16_t worktime);

#endif

