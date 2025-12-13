/*
  ******************************************************************************
  * @file    main.c
  * @author  APT AE Team
  * @version V1.17
  * @date    2023/08/30
  ******************************************************************************
  *THIS SOFTWARE WHICH IS FOR ILLUSTRATIVE PURPOSES ONLY WHICH PROVIDES 
  *CUSTOMER WITH CODING INFORMATION REGARDING THEIR PRODUCTS.
  *APT CHIP SHALL NOT BE HELD RESPONSIBILITY ADN LIABILITY FOR ANY DIRECT, 
  *INDIRECT DAMAGES WITH RESPECT TO ANY CLAIMS ARISING FROM THE CONTENT OF 
  *SUCH SOFTWARE AND/OR THE USE MADE BY CUSTOMERS OF THE CODING INFORMATION 
  *CONTAINED HEREIN IN CONNECTION WITH THEIR PRODUCTS.AND APT CHIP RESERVES 
  *THE RIGHT TO MAKE CHANGES IN THE SOFTWARE WITHOUT NOTIFICATION
  ******************************************************************************
  */
/****************************************************
//include
*****************************************************/
#include "apt32f102.h"
#include "bsp_common.h"
#include "apt32f102_adc.h"
#include "apt32f102_bt.h"
#include "apt32f102_coret.h"
#include "apt32f102_countera.h"
#include "apt32f102_crc.h"
#include "apt32f102_ept.h"
#include "apt32f102_et.h"
#include "apt32f102_gpio.h"
#include "apt32f102_gpt.h"
#include "apt32f102_i2c.h"
#include "apt32f102_ifc.h"
#include "apt32f102_lpt.h"
#include "apt32f102_rtc.h"
#include "apt32f102_sio.h"
#include "apt32f102_spi.h"
#include "apt32f102_syscon.h"
#include "apt32f102_uart.h"
#include "apt32f102_wwdt.h"
#include "apt32f102_types_local.h"
#include "apt32f102_tkey.h"

#include "stdio.h"
#include "sys_delay.h"
#include "bsp_timer.h"
#include "bsp_usart.h"
#include "bsp_adc.h"
#include "bsp_led.h"
#include "LED_Breath.h"

/****************************************************
//define
*****************************************************/

/****************************************************
//extern
*****************************************************/
extern void APT32F102_init(void);

/***************************************************/
//main
/**************************************************/
int main(void) 
{
  float VDD = 0;
  int led_breath_cnt = 0;

  APT32F102_init();						//102 initial
  BT0_Init();
  USART1_Init();
  ADC_Init();
  LED_GPIO_Init();
  LED_Breath_Init();
  printf("INIT DONE\n");
  while(1)
	{
      SYSCON_IWDCNT_Reload();          // 喂狗
      ADC_Convert();                   // 转换ADC数据
	
      // VDD = VDD_GET();
      // if(delay.timer_ms >= 1000)
      // {
      //   delay.timer_ms = 0;
      //   printf("VDD = %.2fV\n", VDD);
      //   printf("AdcBuff[VREF_AD] = %d\n", AdcBuff[VREF_AD]);
      //   printf("AdcBuff[VSS_AD] = %d\n", AdcBuff[VSS_AD]);
      //   printf("AdcBuff[B1_AD] = %d\n", AdcBuff[VDD_AD]);
      //   printf("AdcBuff[B2_AD] = %d\n", AdcBuff[B2_AD]);
      //   printf("AdcBuff[B5_AD] = %d\n", AdcBuff[B5_AD]);
      //   printf("AdcBuff[Charge_AD] = %d\n", AdcBuff[Charge_AD]);
      //   printf("AdcBuff[_5V_AD] = %d\n", AdcBuff[_5V_AD]);
      //   printf("AdcBuff[M_Current_AD] = %d\n", AdcBuff[M_Current_AD]);
      //   printf("AdcBuff[NTC_AD] = %d\n", AdcBuff[NTC_AD]);
      //   printf("AdcBuff[Charge_LED_AD] = %d\n", AdcBuff[Charge_LED_AD]);
      //   printf("AdcBuff[SW_AD] = %d\n", AdcBuff[SW_AD]);
      // }
      if(led_breath_cnt >= 1)   // 10us
      {
        led_breath_cnt = 0;
        LED_Breath_Process(&led1);
      }
      systick_delay_us(10);
      led_breath_cnt++;
	}
}
/******************* (C) COPYRIGHT 2019 APT Chip *****END OF FILE****/