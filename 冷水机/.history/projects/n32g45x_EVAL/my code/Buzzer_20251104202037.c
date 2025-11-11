#include "n32g45x.h"
#include "Buzzer.h"
#include "Timer.h"

void Buzzer_Init(void)
{
    GPIO_InitType GPIO_InitStructure;

    RCC_EnableAPB2PeriphClk(RCC_APB2_PERIPH_GPIOA, ENABLE);

    GPIO_InitStructure.Pin = GPIO_PIN_12;
    GPIO_InitStructure.GPIO_Speed = GPIO_Speed_50MHz;
    GPIO_InitStructure.GPIO_Mode = GPIO_Mode_AF_PP;
    GPIO_InitPeripheral(GPIOA, &GPIO_InitStructure);

    GPIO_ResetBits(GPIOA, GPIO_PIN_12);
}

void Buzzer_On(u16 Buzzer_freq)
{
    buzzer_status = 1;
    USART_SendData(USART2, 0x55);
}

void Buzzer_Off(void)
{
    buzzer_status = 0;
    USART_SendData(USART2, 0xAA);
}