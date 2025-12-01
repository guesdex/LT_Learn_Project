#include "main.h"


u16 Pulse_cnt = 0;    // 水流传感器的脉冲计数
u16 WaterFlow = 12;    // 水流速率,单位:L/min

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
        WaterFlow = 2 * Pulse_cnt;
        WaterFlow = WaterFlow * 60;
        WaterFlow = WaterFlow / 1000;
        Pulse_cnt = 0;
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


