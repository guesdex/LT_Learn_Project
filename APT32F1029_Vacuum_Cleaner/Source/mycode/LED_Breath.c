#include "bsp_common.h"
#include "apt32f102_gpio.h"
#include "LED_Breath.h"



led_breath_t led1;


/**
 * @brief 呼吸灯的LED点亮
 * @param 无
 * @retval 无
 * @note   需要根据实际情况修改
 * @warning 无
 */
void LED1_Set_ON(void)
{
    // GPIO_SetBits(LED_GPIO_PORT, LED_GPIO_PIN);
    GPIO_Write_Low(GPIOA0,9);
}


/**
 * @brief 呼吸灯的LED熄灭
 * @param 无
 * @retval 无
 * @note   需要根据实际情况修改
 * @warning 无
 */
void LED1_Set_OFF(void)
{
    // GPIO_ResetBits(LED_GPIO_PORT, LED_GPIO_PIN);
    GPIO_Write_High(GPIOA0,9);
}


/**
 * @brief 呼吸灯初始化函数
 * @param 无
 * @retval 无
 * @note   需要根据实际情况修改
 * @warning 无
 */
void LED_Breath_Init(void)
{
    led1.enabled = 1;
    led1.brightness = LED_BREATH_MIN_BRIGHTNESS;
    led1.breath_time_multiple = LED_BREATH_TIME_MULTIPLE;
    led1.direction = 1;
    led1.update_timer = 0;
    led1.last_update_time = 0;
    led1.LED_Set_ON = LED1_Set_ON;
    led1.LED_Set_OFF = LED1_Set_OFF;
}


/**
 * @brief 呼吸灯主处理函数（需要在主循环中定期调用）
 * @param led 指向呼吸灯控制结构体的指针
 * @retval 无
 * @note   PWM时间周期根据主循环进入该函数的时间间隔决定，PWM周期=更新间隔计数*进入该函数的时间间隔，PWM周期最多3ms，越小渐变越流畅
 * @warning 该函数需要在主循环中定期调用，否则呼吸灯的亮度将无法更新。
 */
void LED_Breath_Process(led_breath_t *led)
{
    led->update_timer++;            // 更新时间戳
    if (!led->enabled)
    {
        led->LED_Set_OFF();
        return;
    }
    
    // 亮度更新处理（每LED_BREATH_UPDATE_INTERVAL 更新一次亮度）
    if (led->update_timer - led->last_update_time >= LED_BREATH_UPDATE_INTERVAL)
    {
        led->last_update_time = led->update_timer;
        
        // 调整亮度等级
        if (led->direction == 1) 
        {
            // 渐亮过程
            if (led->brightness <= LED_BREATH_MAX_BRIGHTNESS) 
            {
                if(led->breath_time_multiple > 1)
                {
                    led->breath_time_multiple--;
                }
                else
                {
                    led->breath_time_multiple = LED_BREATH_TIME_MULTIPLE;
                    led->brightness++;
                }
            }
            else 
            {
                led->direction = 0;  // 达到最亮，切换为渐暗
            }
        }
        else
        {
            // 渐暗过程
            if (led->brightness >= LED_BREATH_MIN_BRIGHTNESS) 
            {
                if(led->breath_time_multiple > 1)
                {
                    led->breath_time_multiple--;
                }
                else
                {
                    led->breath_time_multiple = LED_BREATH_TIME_MULTIPLE;
                    led->brightness--;
                }
            }
            else
            {
                led->direction = 1;  // 达到最暗，切换为渐亮
            }
        }
    }
    
    // 2. PWM控制（软件模拟PWM）
    u32 pwm_cycle_time = led->update_timer % LED_BREATH_UPDATE_INTERVAL;         // 当前PWM周期内的时间
    u32 on_time = (led->brightness * LED_BREATH_UPDATE_INTERVAL) / LED_BREATH_MAX_BRIGHTNESS;    // 当前周期内需要点亮时间
    
    if (pwm_cycle_time < on_time)
    {
        led->LED_Set_ON();
    }
    else
    {
        led->LED_Set_OFF();
    }
}

