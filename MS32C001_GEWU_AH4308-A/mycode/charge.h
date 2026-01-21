/************************************************************************************
 * @file    	charge.h
 * @brief   	充电相关函数声明
 * @author  	Jie
 * @version 	1.0
 * @date    	2026-1-09
 * @note    
 ***********************************************************************************/
#ifndef __CHARGE_H__
#define __CHARGE_H__

/***************************** 1. 包含头文件 ****************************************/


/***************************** 2. 宏定义 ********************************************/
/* 查看充电器是否插入 */
#define PORT_USB_CON    GPIOA
#define PIN_USB_CON     LL_GPIO_PIN_7
#define CHARGE_READ()     LL_GPIO_IsInputPinSet(PORT_USB_CON, PIN_USB_CON)        // 输入高阻态，查看充电器有无插入，高电平插入，低电平未插入

#define PORT_CHRG       GPIOA
#define PIN_CHRG        LL_GPIO_PIN_3
#define CHARGE_STATUS_READ()    LL_GPIO_IsInputPinSet(PORT_CHRG, PIN_CHRG)       // 读取充电状态，正常充电为低电平，充电完成为高阻态

#define PORT_CHRG_EN    GPIOA
#define PIN_CHRG_EN     LL_GPIO_PIN_4
#define CHARGE_EN()       {LL_GPIO_SetPinMode(PORT_CHRG_EN, PIN_CHRG_EN, LL_GPIO_MODE_INPUT);LL_GPIO_SetPinPull(PORT_CHRG_EN, PIN_CHRG_EN, LL_GPIO_PULL_NO);}         // 开启充电，充电电流500mA
#define CHARGE_DIS()      {LL_GPIO_SetPinMode(PORT_CHRG_EN, PIN_CHRG_EN, LL_GPIO_MODE_OUTPUT);LL_GPIO_SetOutputPin(PORT_CHRG_EN, PIN_CHRG_EN);}                       // 关闭充电，
#define CHARGE_NONE()     {LL_GPIO_SetPinMode(PORT_CHRG_EN, PIN_CHRG_EN, LL_GPIO_MODE_INPUT);LL_GPIO_SetPinPull(PORT_CHRG_EN, PIN_CHRG_EN, LL_GPIO_PULL_DOWN);}      // 进入低功耗前设置该引脚，能进入低功耗就代表没有充电或者充电完成，这时没有充电电流


#define FULL_DIS_T 1030
#define FULL_MAX_T 42000//48000//8分钟//60000//
/***************************** 3. 类型定义（typedef/枚举/结构体）**********************/


/***************************** 4. 外部变量声明 ****************************************/
extern uint8_t Dis_Charge_Step;

/***************************** 5. 函数声明 ********************************************/
void Charge_Funtion(void);

#endif

