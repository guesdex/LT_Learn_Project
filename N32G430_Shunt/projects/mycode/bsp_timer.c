#include "n32g430.h"
#include "bsp_config.h"
#include "bsp_timer.h"
#include "timer_common.h"
#include "BSTIM_common.h"



__IO u8 time6_count = 0;
__IO u32 test_count = 0;
__IO u32 led_time = 0;
__IO u8 led_sw = 0;
__IO u32 CV_Detection_time = 0;
__IO u32 wwwdg_feed_time = 0;


void timer6_init(void)
{
    /* System Clocks Configuration */
    Common_BSTIM_RCC_Initialize(TIM6, RCC_HCLK_DIV2);//RCC_HCLK_DIV4);
    /* NVIC Configuration */
    Common_TIM_NVIC_Initialize(TIM6_IRQn, ENABLE);

    /* Time base configuration�?period = 65535, prescaler = prescaler */
    Common_TIM_Base_Initialize(TIM6, 1279, 9);//100us
    TIM_Base_Reload_Mode_Set(TIM6, TIM_PSC_RELOAD_MODE_IMMEDIATE);
    TIM_Interrupt_Enable(TIM6, TIM_INT_UPDATE);
    TIM_On(TIM6);
}



void TIM6_IRQHandler(void)
{
    if (TIM_Interrupt_Status_Get(TIM6, TIM_INT_UPDATE) != RESET)
    {
        TIM_Interrupt_Status_Clear(TIM6, TIM_INT_UPDATE);
        time6_count++;
        if(time6_count > 9)              // 1ms
        {
            time6_count = 0;
            if(WWDG_DEBUG)
            {
                wwwdg_feed_time++;
                if(wwwdg_feed_time > 30)
                {
                    wwwdg_feed_time = 0;
                    WWDG_Feed(WWDG_DEBUG_NUM);
                }
            }
            if(test_count < 500000)
            {
                test_count++;
            }
            if(CV_Detection_time < 1000)
            {
                CV_Detection_time++;
            }
            led_time++;
            if(led_time > 1000)
            {
                led_time = 0;
                led_sw = !led_sw;
            }
        }
    }
}

