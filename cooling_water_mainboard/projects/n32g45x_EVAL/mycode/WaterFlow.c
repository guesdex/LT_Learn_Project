#include "n32g45x.h"
#include "WaterFlow.h"
#include "Timer.h"



#define _PA11_OUT (GPIOA->POD & GPIO_PIN_11) >> 11 // 检测水泵是否打开，1为打开，0为关闭



WaterFlow_t WaterFlow = {.Status_L = 1};
u16 Pulse_cnt = 0;    // 水流传感器的脉冲计数



void WaterFlow_GPIO_Init(void)
{
    GPIO_InitType GPIO_InitStructure;
    EXTI_InitType EXTI_InitStructure;
    NVIC_InitType NVIC_InitStructure;

    RCC_EnableAPB2PeriphClk(RCC_APB2_PERIPH_GPIOB | RCC_APB2_PERIPH_AFIO, ENABLE);

    GPIO_InitStructure.Pin = FlowMeter_Pin;
    GPIO_InitStructure.GPIO_Mode = GPIO_Mode_IPU;
    GPIO_InitStructure.GPIO_Speed = GPIO_Speed_50MHz;
    GPIO_InitPeripheral(FlowMeter_Port, &GPIO_InitStructure);

    GPIO_ConfigEXTILine(GPIOB_PORT_SOURCE, GPIO_PIN_SOURCE0);	

    /*Configure key EXTI line*/
    EXTI_InitStructure.EXTI_Line    = EXTI_LINE0;
    EXTI_InitStructure.EXTI_Mode    = EXTI_Mode_Interrupt;
    EXTI_InitStructure.EXTI_Trigger = EXTI_Trigger_Falling; // EXTI_Trigger_Rising;
    EXTI_InitStructure.EXTI_LineCmd = ENABLE;
    EXTI_InitPeripheral(&EXTI_InitStructure);

    /*Set key input interrupt priority*/
    NVIC_InitStructure.NVIC_IRQChannel                   = EXTI0_IRQn;
    NVIC_InitStructure.NVIC_IRQChannelPreemptionPriority = 0x05;
    NVIC_InitStructure.NVIC_IRQChannelSubPriority        = 0x0F;
    NVIC_InitStructure.NVIC_IRQChannelCmd                = ENABLE;
    NVIC_Init(&NVIC_InitStructure);	
}

// 水流检测
void WaterFlow_Detect(void)
{
    if(Pulse_cnt_ms >= 1000)
    {
        Pulse_cnt_ms = 0;
        WaterFlow.Flow = 2 * Pulse_cnt;
        WaterFlow.Flow = WaterFlow.Flow * 60;
        WaterFlow.Flow = WaterFlow.Flow / 1000;
        Pulse_cnt = 0;
    }
}

void WaterFlow_get(void)
{
    WaterFlow_Detect();
    // 如果检测到水流异常
    if (_PA11_OUT == 1)
    {
        if (WaterFlow.Flow < 5)
        {
            WaterFlow.Cnt++;
            if (WaterFlow.Cnt > 19) // 检测水流异常持续2s
            {
                WaterFlow.Cnt = 0;
                WaterFlow.Error = 1;
                // Start_flag = 0;
            }
        }
        else
        {
            WaterFlow.Cnt = 0;
            WaterFlow.Error = 0;
        }
    }
    else
    {
        WaterFlow.Cnt = 0;
    }
}



void EXTI0_IRQHandler(void)
{
	if (RESET != EXTI_GetStatusFlag(EXTI_LINE0))
	{
		EXTI_ClrITPendBit(EXTI_LINE0);
		Pulse_cnt++;
	}
}


