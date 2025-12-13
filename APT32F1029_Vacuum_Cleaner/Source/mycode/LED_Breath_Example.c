/************************************************************************************
 * @file    	LED_Breath_Example.c
 * @brief   	LED呼吸灯使用示例
 * @author  	Jie
 * @version 	1.0
 * @date    	2025-12-09
 * @note    
 ***********************************************************************************/
#include "LED_Breath.h"
#include "apt32f102_syscon.h"

// 系统时间变量（需要外部提供）
volatile u32 g_system_time_ms = 0;

/**
 * @brief 系统滴答定时器中断（1ms）
 */
void SysTick_Handler(void)
{
    g_system_time_ms++;
}

/**
 * @brief 系统时钟初始化
 */
void SystemClock_Init(void)
{
    // 配置系统时钟（根据实际需求配置）
    // ...
    
    // 配置SysTick定时器为1ms中断
    SysTick_Config(SystemCoreClock / 1000);
}

/**
 * @brief 主函数
 */
int main(void)
{
    // 系统初始化
    SystemClock_Init();
    
    // 呼吸灯初始化
    LED_Breath_Init();
    
    // 可选：自定义呼吸灯参数
    // LED_Breath_SetParams(30, 80, 5);  // 设置更新间隔30ms，最大亮度80，最小亮度5
    
    while (1)
    {
        // 呼吸灯处理（在主循环中定期调用）
        LED_Breath_Process(g_system_time_ms);
        
        // 其他任务处理
        // ...
        
        // 可选：根据条件控制呼吸灯
        // if (some_condition) {
        //     LED_Breath_SetEnable(1);  // 使能呼吸灯
        // } else {
        //     LED_Breath_SetEnable(0);  // 禁用呼吸灯
        // }
    }
}

/**
 * @brief 示例：快速呼吸效果
 */
void LED_Breath_Fast(void)
{
    LED_Breath_SetParams(10, 100, 0);  // 快速呼吸：10ms更新间隔
}

/**
 * @brief 示例：慢速呼吸效果
 */
void LED_Breath_Slow(void)
{
    LED_Breath_SetParams(50, 100, 10);  // 慢速呼吸：50ms更新间隔，最小亮度10
}

/**
 * @brief 示例：浅呼吸效果
 */
void LED_Breath_Light(void)
{
    LED_Breath_SetParams(20, 50, 0);    // 浅呼吸：最大亮度50
}