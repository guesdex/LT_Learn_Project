#include "main.h"

TIM_TimeBaseInitType TIM_TimeBaseStructure;
uint16_t PrescalerValue = 0;

u8 time_count = 0;
u32 delay_ms = 0;
u32 wwwdg_time = 0;
u8 buzzer_status = 0;
u8 buzzer_on_flag = 0;
u32 Pulse_cnt_ms = 0;   
u32 Run_Time = 0;
u32 Buzzer_time = 0;
u32 CompressorClose_time = 180000;     // 压缩机关闭时间，关闭压缩机后等待180s再开启
u32 CompressorOpen_time = 120000;      // 压缩机开启时间，开启压缩机后等待120s再关闭



void Timer6_Init(void)
{
   RCC_ConfigPclk1(RCC_HCLK_DIV4);     // 配置时钟,RCC_HCLK_DIV4表示总线APB1的时钟(PCLK)是AHB总线时钟(HCLK)的1/4   当对AHB总线的预分频系数大于1时，定时器时钟自动倍频2倍
                                       // 例如此芯片频率(Sysclk)为144MHZ，AHB时钟频率(对Sysclk不分频 = HCLK)为144MHZ，APB1时钟频率(PCLK = HCLK/4)，定时器频率为PCLK*2 = 72MHZ

   RCC_EnableAPB1PeriphClk(RCC_APB1_PERIPH_TIM6, ENABLE);      // 使能Timer6定时器

   PrescalerValue = 0; //(uint16_t) (SystemCoreClock / 12000000) - 1;      // 预分频

   TIM_InitTimBaseStruct(&TIM_TimeBaseStructure);

           // Component selection
   TIM_TimeBaseStructure.Period    = 7200;             // 7200/(72MHZ) = 100us
   TIM_TimeBaseStructure.Prescaler = 0;                // 预分频器
   TIM_TimeBaseStructure.ClkDiv    = 0;                // 时钟分频（用于滤波，基本定时器无用）
   TIM_TimeBaseStructure.CntMode   = TIM_CNT_MODE_UP;  // 计数模式，向上计数（0到7200）

   TIM_InitTimeBase(TIM6, &TIM_TimeBaseStructure);

   

   NVIC_InitType NVIC_InitStructure;   

   NVIC_InitStructure.NVIC_IRQChannel                   = TIM6_IRQn;
   NVIC_InitStructure.NVIC_IRQChannelPreemptionPriority = 0;           // 抢占优先级
   NVIC_InitStructure.NVIC_IRQChannelSubPriority        = 1;           // 响应优先级
   NVIC_InitStructure.NVIC_IRQChannelCmd                = ENABLE;
   NVIC_Init(&NVIC_InitStructure);

   TIM_ConfigPrescaler(TIM6, PrescalerValue, TIM_PSC_RELOAD_MODE_IMMEDIATE);   // 立刻重载预分频值
   TIM_ConfigInt(TIM6, TIM_INT_UPDATE, ENABLE);                // 使能更新中断（溢出时触发中断）
   TIM_Enable(TIM6, ENABLE);
}



void TIM6_IRQHandler(void)
{
    if (TIM_GetIntStatus(TIM6, TIM_INT_UPDATE) != RESET)
    {
        TIM_ClrIntPendingBit(TIM6, TIM_INT_UPDATE);
        if(buzzer_on_flag == 1)             // 蜂鸣器使能标志位为1时, 才会执行蜂鸣器操作
        {
            buzzer_status = ~buzzer_status;       // 每100us切换一次状态, 蜂鸣器频率5kHZ
            if(buzzer_status)
            {
                GPIOA->PBSC = GPIO_PIN_15;          //  蜂鸣器引脚输出高电平
            }
            else
            {
                GPIOA->PBC = GPIO_PIN_15;          //  蜂鸣器引脚输出低电平
            }
        }
        time_count++;
        if(time_count > 9)      // 1ms
        {
            time_count = 0;
            if(USART2_rec_time < 5000)
            {
                USART2_rec_time++;
            }
            if(USART3_rec_time < 5000)
            {
                USART3_rec_time++;
            }
            if(delay_ms < 100000)
            {
                delay_ms++;
            }
            wwwdg_time++;
            if(wwwdg_time > 50)
            {
                wwwdg_time = 0;
                WWDG_SetCnt(127);
            }
            if(Pulse_cnt_ms < 100000)
            {
                Pulse_cnt_ms++;
            }
            if(Run_Time < 100000)
            {
                Run_Time++;
            }
            if(Buzzer_time < 100000)
            {
                Buzzer_time++;
            }
            if(CompressorClose_time < 1000000)
            {
                CompressorClose_time++;
            }
            if(CompressorOpen_time < 1000000)
            {
                CompressorOpen_time++;
            }
        }
    }
}



