/************************************************************************************
 * @file    	PWM_Software.c
 * @brief   	软件PWM实现
 * @author  	Jie
 * @version 	1.0
 * @date    	2025-12-09
 * @note    
 ***********************************************************************************/
#ifndef __PWM_SOFTWARE_H__
#define __PWM_SOFTWARE_H__

/***************************** 1. 包含头文件 ****************************************/


/***************************** 2. 宏定义 ********************************************/


/***************************** 3. 类型定义（typedef/枚举/结构体）**********************/
typedef enum
{
    SOFT_PWM_DISABLE = 0,
    SOFT_PWM_ENABLE  = 1
} soft_pwm_state_e;


typedef struct
{
    u32 period;                 // PWM周期
    u32 compare;                // PWM比较值
    u32 counter;                // 周期计数器
    u32 last_counter;           // 上次周期计数器值
    u8 active_level;            // 输出有效电平（0: 低电平有效, 1: 高电平有效）
    u8 dir;                     // 输出方向(0: counter <= compare 时输出有效电平, 1: counter >= compare 时输出有效电平)
    u8 duty_cycle_dir;          // 占空比变化方向(0: 增加, 1: 减少)



    soft_pwm_state_e state;           // 是否使能PWM输出

    void (*Set_ON)(void);            // 输出高电平函数指针
    void (*Set_OFF)(void);           // 输出低电平函数指针


} soft_pwm_t;

/***************************** 4. 外部变量声明 ****************************************/
extern soft_pwm_t pwm1;

/***************************** 5. 函数声明 ********************************************/
void Soft_PWM_Init(void);
void Soft_PWM_SetParams(soft_pwm_t* pwm,u32 period, u32 compare);
void Soft_PWM(soft_pwm_t* pwm);



#endif

