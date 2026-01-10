#include "main.h"
#include "prj.h"


volatile uint8_t key_flag = 0;

void KEY_PIN_ExitConfig()
{
    LL_EXTI_InitTypeDef EXTI_InitStruct={0};
    /* Enable GPIOA clock */
    LL_IOP_GRP1_EnableClock(LL_IOP_GRP1_PERIPH_GPIOA);

    /* Configure PA1 in output mode */
    LL_GPIO_SetPinMode(PORT_KEY, PIN_KEY, LL_GPIO_MODE_INPUT);

    /* Configure GPIO speed in very high speed */
    LL_GPIO_SetPinSpeed(PORT_KEY, PIN_KEY, LL_GPIO_SPEED_FREQ_VERY_HIGH);
    
    /* Default (after reset) is  pull */
    LL_GPIO_SetPinPull(PORT_KEY, PIN_KEY, LL_GPIO_PULL_UP);

    /* Set EXTI0 to connected to PA0 pin */
    LL_EXTI_SetEXTISource(LL_EXTI_CONFIG_PORTA,LL_EXTI_CONFIG_LINE0);

    /* Set EXTI0 to event patterns, falling edge trigger */
    EXTI_InitStruct.Line = LL_EXTI_LINE_0;
    EXTI_InitStruct.LineCommand = ENABLE;
    EXTI_InitStruct.Mode = LL_EXTI_MODE_IT;
    EXTI_InitStruct.Trigger = LL_EXTI_TRIGGER_FALLING;
    LL_EXTI_Init(&EXTI_InitStruct);

    /* Enable and set EXTI line0 Interrupt to the lowest priority */
    NVIC_SetPriority(EXTI0_1_IRQn, 0);
    NVIC_EnableIRQ(EXTI0_1_IRQn);
}



uint8_t Presscnt=0;

void Key_Function(void)
{
static uint8_t cnt=0;
static uint8_t long_cnt=0;

	if(KEY_Read()==0)                // 按键按下
	{
		if(cnt<3)cnt++;                 // 消抖
		else
		{
			if(F_KEY1_ACT==0)           // 按键刚按下
			{
				F_KEY1_ACT=1;           // 设置按键活动状态

                key_flag=1;
			}
		}
	}
	else
	{
		if(cnt)cnt--;           
		else
		{
			if(F_KEY1_ACT==1)           // 按键刚松开
			{
				F_KEY1_ACT=0;

			}
		}
	}
}


