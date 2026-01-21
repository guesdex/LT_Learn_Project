#include "main.h"
#include "bsp_timer.h"
#include "bsp_usart.h"
#include "pwm_heat.h"
#include "display.h"


_mainFlag flag_Time1;
uint8_t time_cnt_1ms = 0;
uint8_t time_cnt_2ms = 0;
uint8_t time_cnt_10ms = 0;


/**
  * @brief  Configure TIM1.
  * @param  None
  * @retval int
  */
void APP_ConfigTIM1(void)
{
    /* Enable TIM1 clock */
  LL_APB1_GRP2_EnableClock(LL_APB1_GRP2_PERIPH_TIM1);

  /* Configure TIM1 */
  LL_TIM_InitTypeDef TIM1CountInit = {0};

  TIM1CountInit.ClockDivision       = LL_TIM_CLOCKDIVISION_DIV1;/* tDTS=tCK_IN                      */
  TIM1CountInit.CounterMode         = LL_TIM_COUNTERMODE_UP;    /* Counter used as upcounter        */
  TIM1CountInit.Prescaler           = 24-1;                   /* clock prescaler：24              */
  TIM1CountInit.Autoreload          = 50-1;                   /* Autoreload value：50             */
  TIM1CountInit.RepetitionCounter   = 0;                        /* Repetition counter value：0      */

  /* Initialize TIM1*/
  LL_TIM_Init(TIM1,&TIM1CountInit);

  /* Clear the update interrupt flag (UIF).  */
  LL_TIM_ClearFlag_UPDATE(TIM1);

  /*Enable update interrupt (UIE) */
  LL_TIM_EnableIT_UPDATE(TIM1);

  /*Enable TIM1 */
  LL_TIM_EnableCounter(TIM1);

  /*Enable UPDATE interrupt */
  NVIC_EnableIRQ(TIM1_BRK_UP_TRG_COM_IRQn);
  NVIC_SetPriority(TIM1_BRK_UP_TRG_COM_IRQn,0);
}



void APP_ConfigTIM14(void)
{
    /* Enable TIM14 clock */
    LL_APB1_GRP2_EnableClock(LL_APB1_GRP2_PERIPH_TIM14);

    /* Configure TIM14 */
    LL_TIM_InitTypeDef TIM14CountInit = {0};

    TIM14CountInit.ClockDivision       = LL_TIM_CLOCKDIVISION_DIV1;/* tDTS=tCK_IN                      */
    TIM14CountInit.CounterMode         = LL_TIM_COUNTERMODE_UP;    /* Counter used as upcounter        */
    TIM14CountInit.Prescaler           = 24-1;                   /* clock prescaler：24              */
    TIM14CountInit.Autoreload          = 50-1;                   /* Autoreload value：50             */
    TIM14CountInit.RepetitionCounter   = 0;                        /* Repetition counter value：0      */

    /* Initialize TIM14*/
    LL_TIM_Init(TIM14,&TIM14CountInit);

    /* Clear the update interrupt flag (UIF).  */
    LL_TIM_ClearFlag_UPDATE(TIM14);

    /*Enable update interrupt (UIE) */
    LL_TIM_EnableIT_UPDATE(TIM14);

    /*Enable TIM14 */
    LL_TIM_EnableCounter(TIM14);

    /*Enable UPDATE interrupt */
    NVIC_EnableIRQ(TIM14_IRQn);
    NVIC_SetPriority(TIM14_IRQn,0);
}



/**
  * @brief  TIM1 UPDATE interrupt handling callback program
  * @param  None
  * @retval None
  */
void APP_UpdateCallback(void)           // 50us进一次
{
    // My_Uart_TimerInt_Tx_Drv();
    Heat_PWM_Drv();
    LED_Drv();
    if(time_cnt_1ms<0xff) time_cnt_1ms++;
    if(time_cnt_2ms<0xff) time_cnt_2ms++;
    if(time_cnt_10ms<0xff) time_cnt_10ms++;
}


/**
 * @brief  设置并清除时间标志位
 * @param  None
 * @retval None
 * @note   1ms标志位：20次中断为1ms，2ms标志位：40次中断为1ms，10ms标志位：200次中断为1ms
 * @warning 
 */
void Time_Set_and_Clear(void)
{
    F_TIME_1MS=0;
    F_TIME_2MS=0;
    F_TIME_10MS=0;
    if(time_cnt_1ms>=20) time_cnt_1ms=0, F_TIME_1MS = 1;
    if(time_cnt_2ms>=40) time_cnt_2ms=0, F_TIME_2MS = 1;
    if(time_cnt_10ms>=200) time_cnt_10ms=0, F_TIME_10MS = 1;
}


