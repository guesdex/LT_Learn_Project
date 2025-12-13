/************************************************************************************
 * @file    	LED_Breath.h
 * @brief   	LED呼吸灯头文件
 * @author  	Jie
 * @version 	1.0
 * @date    	2025-12-09
 * @note        呼吸灯的 PWM 周期选择需要兼顾视觉效果（无闪烁） 和亮度变化的平滑度，核心原则是：周期不能太长（避免闪烁），也不能太短（保证占空比调节精度）。
                最佳 PWM 周期为 1ms ~ 3ms（即频率 300Hz ~ 1kHz），具体分析如下：
                人眼存在 “视觉暂留效应”，若 PWM 频率低于 50Hz（周期＞20ms），会明显感觉到 LED 闪烁。
                当周期≤20ms（频率≥50Hz）时，人眼无法分辨明暗交替，只会感知到平均亮度，这是呼吸灯 “平滑变化” 的前提。
                推荐频率≥300Hz（周期≤3ms），完全消除闪烁感。
 ***********************************************************************************/
#ifndef __LED_BREATH_H__
#define __LED_BREATH_H__

/***************************** 1. 包含头文件 ****************************************/


/***************************** 2. 宏定义 ********************************************/
// 呼吸灯配置参数
#define LED_BREATH_UPDATE_INTERVAL    300      // 亮度更新间隔计数,该值乘于外界延时等于实际间隔时间，越小渐变越流畅，同时也是一个PWM周期
#define LED_BREATH_TIME_MULTIPLE      4        // 呼吸灯渐变时间倍数，呼吸灯渐变时间 = LED_BREATH_TIME * LED_BREATH_UPDATE_INTERVAL * LED_BREATH_MAX_BRIGHTNESS * 外部延时
#define LED_BREATH_MAX_BRIGHTNESS     100     // 最大亮度等级，等级越多渐变越平滑，最大等级就是亮度更新间隔计数
#define LED_BREATH_MIN_BRIGHTNESS     1       // 最小亮度等级（避免完全熄灭）

/***************************** 3. 类型定义（typedef/枚举/结构体）**********************/
// 呼吸灯控制结构体
typedef struct
{
    _IO u8 direction;               // 渐变方向（1=渐亮，0=渐暗）
    _IO u16 brightness;             // 当前亮度等级
    _IO u16 breath_time_multiple;   // 呼吸灯渐变时间倍数
    _IO u32 update_timer;           // 亮度更新计时器
    _IO u32 last_update_time;       // 上次亮度更新时间
    _IO u8 enabled;                 // 呼吸灯使能标志

    void (*LED_Set_ON)(void);    // ON函数指针
    void (*LED_Set_OFF)(void);   // OFF函数指针
} led_breath_t;

/***************************** 4. 外部变量声明 ****************************************/
extern led_breath_t led1;



/***************************** 5. 函数声明 ********************************************/
void LED_Breath_Init(void);
void LED_Breath_Process(led_breath_t *led);

#endif

