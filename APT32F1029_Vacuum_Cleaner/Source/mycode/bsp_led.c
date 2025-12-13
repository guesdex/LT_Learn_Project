#include "bsp_common.h"
#include "apt32f102_gpio.h"
#include "bsp_led.h"



/**
 * @brief 初始化LED1的GPIO引脚为输出模式，默认熄灭
 * @param 无
 * @retval 无
 * @note   需要根据实际情况修改
 * @warning 无
 */
void LED_GPIO_Init(void)
{
    GPIO_Init(GPIOA0,9,Output);			
	GPIO_Write_High(GPIOA0,9);	
}




