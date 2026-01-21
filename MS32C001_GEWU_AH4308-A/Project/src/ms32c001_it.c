/**
  ******************************************************************************
  * @file    ms32c001_it.c
  * @author  MCU Application Team
  * @brief   Interrupt Service Routines.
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
#include "ms32c001_it.h"
#include "prj.h"

/* Private includes ----------------------------------------------------------*/
/* Private typedef -----------------------------------------------------------*/
/* Private define ------------------------------------------------------------*/
/* Private macro -------------------------------------------------------------*/
/* Private variables ---------------------------------------------------------*/
/* Private function prototypes -----------------------------------------------*/
/* Private user code ---------------------------------------------------------*/
/* External variables --------------------------------------------------------*/

/******************************************************************************/
/*          Cortex-M0+ Processor Interruption and Exception Handlers          */
/******************************************************************************/
/**
  * @brief This function handles Non maskable interrupt.
  */
void NMI_Handler(void)
{
}

/**
  * @brief This function handles Hard fault interrupt.
  */
void HardFault_Handler(void)
{
  while (1)
  {
  }
}

/**
  * @brief This function handles System service call via SWI instruction.
  */
void SVC_Handler(void)
{
}

/**
  * @brief This function handles Pendable request for system service.
  */
void PendSV_Handler(void)
{
}

/**
  * @brief This function handles System tick timer.
  */
//void SysTick_Handler(void)
//{
//  HAL_IncTick();
//}

/******************************************************************************/
/* MS32C001 Peripheral Interrupt Handlers                                     */
/* Add here the Interrupt Handlers for the used peripherals.                  */
/* For the available peripheral interrupt handler names,                      */
/* please refer to the startup file.                                          */
/******************************************************************************/

void TIM1_BRK_UP_TRG_COM_IRQHandler(void)
{
	if(LL_TIM_IsActiveFlag_UPDATE(TIM1) && LL_TIM_IsEnabledIT_UPDATE(TIM1))
	{
		LL_TIM_ClearFlag_UPDATE(TIM1);

		APP_UpdateCallback();
	}
}

void TIM14_IRQHandler(void)
{
	if(LL_TIM_IsActiveFlag_UPDATE(TIM14) && LL_TIM_IsEnabledIT_UPDATE(TIM14))
	{
		LL_TIM_ClearFlag_UPDATE(TIM14);

		//APP_UpdateCallback();
		//BaseTimer();
	}
}

// /**
//   * @brief This function handles EXTI0_1 interrupt.
//   */
// void EXTI0_1_IRQHandler(void)
// {
//   /* Handle EXTI interrupt request */
//   if(LL_EXTI_IsActiveFlag(LL_EXTI_LINE_0))
//   {
//     LL_EXTI_ClearFlag(LL_EXTI_LINE_0);
//     key_flag = 1;
//   }
// }


/**
  * @brief  This function handles LPTIM1 interrupt request.
  */
void LPTIM1_IRQHandler(void)
{
	if(LL_LPTIM_IsActiveFlag_ARRM(LPTIM) == 1)
	{
		LL_LPTIM_ClearFLAG_ARRM(LPTIM);

		FLPTIMEOUT = 1;
	}
}

/************************ (C) COPYRIGHT MS *****END OF FILE******************/

