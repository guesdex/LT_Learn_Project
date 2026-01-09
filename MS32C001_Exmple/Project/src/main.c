/**
  ******************************************************************************
  * @file    main.c
  * @author  MCU Application Team
  * @brief   Main program body
  ******************************************************************************
  * @attention
  *
  * <h2><center>&copy; Copyright (c) 2023 MS Semiconductor Co.
  * All rights reserved.</center></h2>
  *
  * This software component is licensed by MS under BSD 3-Clause license,
  * the "License"; You may not use this file except in compliance with the
  * License. You may obtain a copy of the License at:
  *                        opensource.org/licenses/BSD-3-Clause
  *
  ******************************************************************************
  * @attention
  *
  * <h2><center>&copy; Copyright (c) 2016 STMicroelectronics.
  * All rights reserved.</center></h2>
  *
  * This software component is licensed by ST under BSD 3-Clause license,
  * the "License"; You may not use this file except in compliance with the
  * License. You may obtain a copy of the License at:
  *                        opensource.org/licenses/BSD-3-Clause
  *
  ******************************************************************************
  */

/* Includes ------------------------------------------------------------------*/
#include "main.h"
#include "ms32c001xx_ll_Start_Kit.h"
#include "prj.h"


/* Private define ------------------------------------------------------------*/
/* Private variables ---------------------------------------------------------*/
/* Private user code ---------------------------------------------------------*/
/* Private macro -------------------------------------------------------------*/
/* Private function prototypes -----------------------------------------------*/
uint8_t test_data[5] = {0x55, 0x55, 0x55, 0x55, 0x55};
uint8_t usart_send_flag = 0;

/**
  * @brief  Main program.
  * @param  None
  * @retval int
  */
int main(void)
{

  /* Configure Systemclock */
  APP_SystemClockConfig();
  SysTick_Init(24000000);
	
  /* Configure GPIO */
  APP_GpioConfig();
  
  /* Set TIM1 to up counter mode */
  APP_ConfigTIM1();

  /* Configure ADC */
  APP_AdcInit();
	
	/* Configure PWM */
  PWM_Heat_Init();
	
	Key_Init();
  
  uint16_t adc_value;
  OUT_SW_t out_sw;
  while (1)
  {
    // Time_Set_and_Clear();
		adc_value = APP_AdcConvert(LL_ADC_CHANNEL_VREFINT);
    uint32_t vref_analog_voltage = Bat_Voltage_mV_Calculate(adc_value);
    test_data[0]=vref_analog_voltage>>24;
    test_data[1]=vref_analog_voltage>>16;
    test_data[2]=vref_analog_voltage>>8;
    test_data[3]=vref_analog_voltage;
   if(key_flag)
   {
      // my_uart_send_data(test_data[0]);
      // my_uart_send_data(test_data[1]);
      // my_uart_send_data(test_data[2]);
      // my_uart_send_data(test_data[3]);
      my_uart_send_data1(test_data, 4); 
      key_flag = 0;
	  }
    // if(time_10ms_flag)
    // {
    //   Key_Function();
    // }
    // if(usart_send_flag)
    // {
    //   usart_send_flag = 0;
    //   my_uart_send_data(test_data[0]);
    //   my_uart_send_data(test_data[1]);
    //   my_uart_send_data(test_data[2]);
    //   my_uart_send_data(test_data[3]);
    // }
    out_sw = OUT_SW_4;
    PWM_Out(out_sw);
    delay_ms(50);
    out_sw = OUT_SW_NONE;
    PWM_Out(out_sw);
    delay_ms(50);
  }

}



/**
  * @brief  Configure Systemclock
  * @param  None
  * @retval None
  */
void APP_SystemClockConfig(void)
{
  /* Enable HSI */
  LL_RCC_HSI_Enable();
  while(LL_RCC_HSI_IsReady() != 1)
  {
  }

  /* Set AHB divider: HCLK = SYSCLK */
  LL_RCC_SetAHBPrescaler(LL_RCC_SYSCLK_DIV_1);

  /* HSISYS used as SYSCLK clock source  */
  LL_RCC_SetSysClkSource(LL_RCC_SYS_CLKSOURCE_HSISYS);
  while(LL_RCC_GetSysClkSource() != LL_RCC_SYS_CLKSOURCE_STATUS_HSISYS)
  {
  }

  /* Set APB1 divider */
  LL_RCC_SetAPB1Prescaler(LL_RCC_APB1_DIV_1);
  LL_Init1msTick(24000000);

  /* Update CMSIS variable (which can be updated also through SystemCoreClockUpdate function) */
  LL_SetSystemCoreClock(24000000);
}

/**
  * @brief  Error handling function
  * @param  None
  * @retval None
  */
void APP_ErrorHandler(void)
{
  /* Infinite loop */
  while (1)
  {
  }
}

#ifdef  USE_FULL_ASSERT
/**
  * @brief  Reports the name of the source file and the source line number
  *         where the assert_param error has occurred.
  * @param  file：Pointer to the source file name
  * @param  line：assert_param error line source number
  * @retval None
  */
void assert_failed(uint8_t *file, uint32_t line)
{
  /* User can add His own implementation to report the file name and line number,
     ex: printf("Wrong parameters value: file %s on line %d\r\n", file, line) */
  /* Infinite loop */
  while (1)
  {
  }
}
#endif /* USE_FULL_ASSERT */

/************************ (C) COPYRIGHT MS *****END OF FILE******************/

