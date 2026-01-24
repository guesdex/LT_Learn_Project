// #include "main.h"
// #include "prj.h"



// uint16_t sleeptime=0;
// uint8_t FLPTIMEOUT = 0;


// /**
//   * @brief  EXTI configuration function
//   * @param  None
//   * @retval None
//   */
// void USB_IN_PIN_ExtiConfig(void)
// {
// 	/* Enable GPIO clock */
// 	LL_IOP_GRP1_EnableClock (LL_IOP_GRP1_PERIPH_GPIOA);

// 	LL_GPIO_InitTypeDef GPIO_InitStruct = {0};
// 	/* Choose Pin */
// 	GPIO_InitStruct.Pin = LL_GPIO_PIN_7;
// 	/* Choose input mode */
// 	GPIO_InitStruct.Mode = LL_GPIO_MODE_INPUT;
// 	/* Choose pull up */
// 	GPIO_InitStruct.Pull = LL_GPIO_PULL_NO;//LL_GPIO_PULL_UP;
// 	/* Initialze GPIO */
// 	LL_GPIO_Init(GPIOA, &GPIO_InitStruct);

// 	LL_EXTI_InitTypeDef EXTI_InitStruct = {0};
// 	/* Enable EXTI */
// 	EXTI_InitStruct.Line = LL_EXTI_LINE_7;
	
// 	EXTI_InitStruct.LineCommand = ENABLE;
// 	/* Event mode */
// 	EXTI_InitStruct.Mode = LL_EXTI_MODE_EVENT;
// 	/* Trigger Falling Mode */
// 	EXTI_InitStruct.Trigger = LL_EXTI_TRIGGER_RISING_FALLING;//LL_EXTI_TRIGGER_RISING;//LL_EXTI_TRIGGER_FALLING;
// 	/* Initialize the EXTI registers according to the specified parameters in EXTI_InitStruct  */
// 	LL_EXTI_Init(&EXTI_InitStruct);

// 	/* Configure the EXTI interrupt input */
// 	LL_EXTI_SetEXTISource(LL_EXTI_CONFIG_PORTA,LL_EXTI_CONFIG_LINE7);
// }

// void MIC_PIN_ExtiConfig(void)
// {
// 	/* Enable GPIO clock */
// 	LL_IOP_GRP1_EnableClock (LL_IOP_GRP1_PERIPH_GPIOB);

// 	LL_GPIO_InitTypeDef GPIO_InitStruct = {0};
// 	/* Choose Pin */
// 	GPIO_InitStruct.Pin = LL_GPIO_PIN_1;
// 	/* Choose input mode */
// 	GPIO_InitStruct.Mode = LL_GPIO_MODE_INPUT;
// 	/* Choose pull up */
// 	GPIO_InitStruct.Pull = LL_GPIO_PULL_DOWN;//LL_GPIO_PULL_NO;//
// 	/* Initialze GPIO */
// 	LL_GPIO_Init(GPIOA, &GPIO_InitStruct);

// 	LL_EXTI_InitTypeDef EXTI_InitStruct = {0};
// 	/* Enable EXTI */
// 	EXTI_InitStruct.Line = LL_EXTI_LINE_1;
// 	EXTI_InitStruct.LineCommand = ENABLE;
// 	/* Event mode */
// 	EXTI_InitStruct.Mode = LL_EXTI_MODE_EVENT;
// 	/* Trigger Falling Mode */
// 	EXTI_InitStruct.Trigger = LL_EXTI_TRIGGER_RISING_FALLING;//LL_EXTI_TRIGGER_FALLING;
// 	/* Initialize the EXTI registers according to the specified parameters in EXTI_InitStruct  */
// 	LL_EXTI_Init(&EXTI_InitStruct);

// 	/* Configure the EXTI interrupt input */
// 	LL_EXTI_SetEXTISource(LL_EXTI_CONFIG_PORTA,LL_EXTI_CONFIG_LINE1);
// }

// void KEY_PIN_ExtiConfig(void)
// {
// 	/* Enable GPIO clock */
// 	LL_IOP_GRP1_EnableClock (LL_IOP_GRP1_PERIPH_GPIOA);

// 	LL_GPIO_InitTypeDef GPIO_InitStruct = {0};
// 	/* Choose Pin */
// 	GPIO_InitStruct.Pin = LL_GPIO_PIN_5;
// 	/* Choose input mode */
// 	GPIO_InitStruct.Mode = LL_GPIO_MODE_INPUT;
// 	/* Choose pull up */
// 	GPIO_InitStruct.Pull = LL_GPIO_PULL_UP;//LL_GPIO_PULL_NO;//
// 	/* Initialze GPIO */
// 	LL_GPIO_Init(GPIOB, &GPIO_InitStruct);

// 	LL_EXTI_InitTypeDef EXTI_InitStruct = {0};
// 	/* Enable EXTI */
// 	EXTI_InitStruct.Line = LL_EXTI_LINE_5;
// 	EXTI_InitStruct.LineCommand = ENABLE;
// 	/* Event mode */
// 	EXTI_InitStruct.Mode = LL_EXTI_MODE_EVENT;
// 	/* Trigger Falling Mode */
// 	EXTI_InitStruct.Trigger = LL_EXTI_TRIGGER_RISING_FALLING;//LL_EXTI_TRIGGER_RISING;
// 	/* Initialize the EXTI registers according to the specified parameters in EXTI_InitStruct  */
// 	LL_EXTI_Init(&EXTI_InitStruct);

// 	/* Configure the EXTI interrupt input */
// 	LL_EXTI_SetEXTISource(LL_EXTI_CONFIG_PORTB,LL_EXTI_CONFIG_LINE5);
// }

// /**
//  * @brief 进入STOP模式
//  * @param None
//  * @retval None
//  * @note   配置外部或者内部 EXTI 输入为事件模式。当 CPU 从 WFE 唤醒后继续执行时，不必清除外设中断标志位。
//         该模式具有最短的唤醒时间，并且没有在中断进入和退出浪费时间。
//  * @warning 
//  */
// void APP_PwrEnterStopMode(void)
// {
// 	/* Enable PWR clock */
// 	LL_APB1_GRP1_EnableClock(LL_APB1_GRP1_PERIPH_PWR);

// 	/* STOP mode with low power regulator ON */
// 	LL_PWR_SetLprMode(LL_PWR_LPR_MODE_LPR);         // 设置低功耗调节器（LPR）模式

// 	/* STOP mode with deep low power regulator ON (some devices may not be supported) */
// 	/* LL_PWR_SetLprMode(LL_PWR_LPR_MODE_DLPR); */

// 	/* SRAM retention voltage aligned with digital LDO output */
// 	LL_PWR_SetStopModeSramVoltCtrl(LL_PWR_SRAM_RETENTION_VOLT_CTRL_LDO);    // 设置SRAM保留电压配置，确保STOP模式下SRAM数据不丢失

// 	/* Enter DeepSleep mode */
// 	LL_LPM_EnableDeepSleep();

// 	/* Request Wait For Event */
// 	__SEV();                // 发送事件指令 ，设置SEVONPEND位，允许外部事件唤醒
// 	__WFE();                // 等待事件指令 ，第一次调用进入睡眠模式，等待外部事件唤醒
// 	__WFE();                // 清除事件标志 ，第二次调用用于清除唤醒后的事件标志

// 	LL_LPM_EnableSleep();   // 唤醒后恢复到普通睡眠模式
// }



// /**
//  * @brief  进入低功耗模式
//  * @param  None
//  * @retval None
//  * @note   进入低功耗模式，等待外部事件唤醒.
//         低功耗模式的流程：
//         1. 进入条件检查
//         2. 进入前准备：功能状态重置，关闭输出功能，重置标志位；禁用外设，切换到低功耗时钟，配置唤醒源外部中断，配置LPTIM喂狗
//         3. 进入低功耗模式：设置低功耗模式，等待外部事件唤醒。
//         4. 唤醒后恢复：开启时钟，使能外设，切换到正常时钟，
//         5. 恢复正常工作。
//  * @warning None
//  */
// void Sleep_Function(void)
// {
//     uint16_t i;

//     /* 检查是否需要进入低功耗模式 */
//     if(Dis_TimeCnt > 0 || (F_CHARGE_IN && Dis_Charge_Step != 3))
//     {
//         sleeptime = SleepDelayCnt_MAX;
//         return;
//     }
//     if(sleeptime)sleeptime--;
//     if(sleeptime)return;

//     /* 进入低功耗模式前准备 */
//     F_BAT_UPDATE_OFF=0;             // 关闭电池更新
//     F_HEAT_ON=0;                // 关闭加热

//     sleeptime = SleepDelayCnt_MAX;      // 重置睡眠计数器

//     LL_TIM_DisableCounter(TIM1);        // 关闭定时器1
//     LL_TIM_DisableCounter(TIM14);       // 关闭定时器14
//     APP_uDelay(100);              // 延时确保定时器关闭

//     LL_RCC_HSI_Enable();            // 使能HSI
//     while(LL_RCC_HSI_IsReady() != 1)
//     {
//         // 等待HSI就绪
//     }

//     LL_RCC_SetAHBPrescaler(LL_RCC_SYSCLK_DIV_1);       // 设置AHB预分频为1

//     LL_RCC_SetSysClkSource(LL_RCC_SYS_CLKSOURCE_HSISYS);    // 设置系统时钟源为HSISYS
//     while(LL_RCC_GetSysClkSource() != LL_RCC_SYS_CLKSOURCE_STATUS_HSISYS)
//     {
//         // 等待系统时钟源切换完成
//     }

//     LED_PIN_ALL_ANALOG();		// 所有LED引脚设置为模拟模式

//     CHARGE_NONE();              // 低功耗模式下, 设置充电引脚为输入模式，下拉电阻
//     PWM_HEAT_OFF();

// 	/* 对调试引脚设置 */
// //		LL_GPIO_SetPinMode(GPIOB, LL_GPIO_PIN_6, LL_GPIO_MODE_INPUT);
// //		LL_GPIO_SetPinPull(GPIOB, LL_GPIO_PIN_6, LL_GPIO_PULL_DOWN);
// 		LL_GPIO_SetPinMode(GPIOB, LL_GPIO_PIN_6, LL_GPIO_MODE_ANALOG);
// 		LL_GPIO_SetPinPull(GPIOB, LL_GPIO_PIN_6, LL_GPIO_PULL_NO);

//     LL_ADC_Reset(ADC1);         // 重置ADC1
//     LL_ADC_Disable(ADC1);       // 禁用ADC1
//     LL_ADC_Reset(ADC1);

//     MIC_PIN_ExtiConfig();       // 配置MIC引脚为外部中断
//     KEY_PIN_ExtiConfig();       // 配置KEY引脚为外部中断
//     USB_IN_PIN_ExtiConfig();    // 配置USB_IN引脚为外部中断

// 		LL_TIM_DisableCounter(TIM14);
// 		LL_TIM_DisableCounter(TIM1);

//     if(KEY_READ() == 0)
//     {
//         LL_GPIO_SetPinPull(PORT_KEY, PIN_KEY, LL_GPIO_PULL_NO);     // 如果睡眠时按键是按下的，则去除按键内部上拉电阻，如果此时仍然保存上拉电阻，会形成电流回路(VCC->上拉电阻->按键->GND)，这个回路会持续消耗电流，增加功耗
//     }

//     /* 配置LPTIM1, 并定时喂狗 */
//     FLPTIMEOUT = 1;
//     while(FLPTIMEOUT)
//     {
//         FLPTIMEOUT = 0;

// 		/* 失能LPTIM */
// 		LL_LPTIM_Disable(LPTIM1);
// 		/* 使能LPTIM */
// 		LL_LPTIM_Enable(LPTIM1);

// 		LL_LPTIM_SetAutoReload(LPTIM1,125);//251);//1S

//         i=0;

// 		//防止刚好进入这个睡眠函数后，充电器插入，导致没有充电的反应，这里增加一个查看充电口状态是否与睡眠前不一致
//         if(F_CHARGE_IN)
//         {
// 			if(CHARGE_READ() == 0)
// 			{ 
// 				i=1;
// 			}
// 		}
// 		else
// 		{
// 			if(CHARGE_READ() == 1)
// 			{ 
// 				i=1;
// 			}
// 		}

//         if(i)
//         {

//         }
//         else
//         {
//             APP_uDelay(120);

//             LL_LPTIM_StartCounter(LPTIM1,LL_LPTIM_OPERATING_MODE_ONESHOT);

//             /* 进入停止模式 */
//             APP_PwrEnterStopMode();

//             /* 退出停止模式 */
//             __NOP();
//             __NOP();
//             LL_IWDG_ReloadCounter(IWDG);
//         }
//     }

//     /* 唤醒后配置系统时钟 */
//     LL_APB1_GRP2_EnableClock(LL_APB1_GRP2_PERIPH_SYSCFG);
//     LL_APB1_GRP1_EnableClock(LL_APB1_GRP1_PERIPH_PWR);
//     APP_SystemClockConfig();
//     LL_IOP_GRP1_EnableClock(LL_IOP_GRP1_PERIPH_GPIOA);
//     LL_IOP_GRP1_EnableClock(LL_IOP_GRP1_PERIPH_GPIOB);

// 	/* 调试引脚设置配置 */
// 		LL_GPIO_SetPinMode(GPIOB, LL_GPIO_PIN_6, LL_GPIO_MODE_ALTERNATE);
// 		LL_GPIO_SetPinPull(GPIOB, LL_GPIO_PIN_6, LL_GPIO_PULL_UP);

//     MIC_PIN_ExtiConfig();           // 重新配置中断
//     KEY_PIN_ExtiConfig();
//     USB_IN_PIN_ExtiConfig();

//     APP_GpioConfig();			// 恢复GPIO配置

// 	APP_AdcInit();

// 	APP_IwdgConfig();

//     /* 唤醒之后失能LPTIM */
// 	LL_LPTIM_Disable(LPTIM1);
// 	APP_ConfigTIM1();	//基础定时器配置

// 	/////////////////////////
// 	F_HEAT_ON=0;
// 	HeatStep=HEAT_STEP_OFF;
// 	PWM_ALL_Off();
// }



