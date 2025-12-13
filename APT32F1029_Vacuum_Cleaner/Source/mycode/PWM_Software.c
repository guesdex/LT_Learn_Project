#include "bsp_common.h"
#include "apt32f102_gpio.h"
#include "PWM_Software.h"


soft_pwm_t pwm1;


/**
 * @brief 软件PWM输出高电平
 * @param 无
 * @retval 无
 * @note   需要根据实际情况修改
 * @warning 无
 */
void Set_ON(void)
{
    // GPIO_SetBits(LED_GPIO_PORT, LED_GPIO_PIN);
    GPIO_Write_High(GPIOA0,9);
}


/**
 * @brief 软件PWM输出低电平
 * @param 无
 * @retval 无
 * @note   需要根据实际情况修改
 * @warning 无
 */
void Set_OFF(void)
{
    // GPIO_ResetBits(LED_GPIO_PORT, LED_GPIO_PIN);
    GPIO_Write_Low(GPIOA0,9);
}


/**
 * @brief 软件PWM初始化
 * @param 无
 * @retval 无
 * @note   需要根据实际情况修改
 * @warning 无
 */
void Soft_PWM_Init(void)
{
    pwm1.state = SOFT_PWM_ENABLE;
    pwm1.period = 1000;
    pwm1.compare = 100;
    pwm1.counter = 0;
    pwm1.last_counter = 0;
    pwm1.active_level = 0;
    pwm1.dir = 0;
    pwm1.Set_ON = Set_ON;
    pwm1.Set_OFF = Set_OFF;
}


/**
 * @brief 软件PWM设置参数
 * @param pwm 软件PWM结构体指针
 * @param period 周期值
 * @param compare 占空比值
 * @retval 无
 * @note   无
 * @warning 无
 */
void Soft_PWM_SetParams(soft_pwm_t* pwm,u32 period, u32 compare)
{
    pwm->period = period;
    pwm->compare = compare;
}


/**
 * @brief 软件PWM输出
 * @param pwm 软件PWM结构体指针
 * @retval 无
 * @note   PWM周期根据外界延时决定，实际周期 = 进入函数时间间隔 * period
 * @warning 无
 */
void Soft_PWM(soft_pwm_t* pwm)
{
    if(pwm->state == SOFT_PWM_ENABLE)
    {
        pwm->counter++;            // 更新时间戳
    
        // PWM周期更新
        if (pwm->counter >= pwm->period)
        {
            pwm->counter = 0;
        }

        // PWM占空比输出
        if (pwm->counter <= pwm->compare)
        {
            if(pwm->dir == 0)
            {
                if(pwm->active_level == 0)
                {
                    pwm->Set_OFF();
                }
                else
                {
                    pwm->Set_ON();
                }
            }
            else
            {
                if(pwm->active_level == 0)
                {
                    pwm->Set_ON();
                }
                else
                {
                    pwm->Set_OFF();
                }
            }
        }
        else
        {
            if(pwm->dir == 0)
            {
                if(pwm->active_level == 0)
                {
                    pwm->Set_ON();
                }
                else
                {
                    pwm->Set_OFF();
                }
            }
            else
            {
                if(pwm->active_level == 0)
                {
                    pwm->Set_OFF();
                }
                else
                {
                    pwm->Set_ON();
                }   
            }
        }
    }
}



