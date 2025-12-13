#include "main.h"



Relay_t Compressor;


void Relay_Init(void)
{
  GPIO_InitType GPIO_InitStructure;

  /* Enable GPIO clock */
  RCC_EnableAPB2PeriphClk(RCC_APB2_PERIPH_GPIOA | RCC_APB2_PERIPH_GPIOB, ENABLE);

  GPIO_InitStructure.Pin        = AirValve_Pin | WaterPump_Pin | Ozone_Pin | FourWayValve_Pin | Fan_Pin;
  GPIO_InitStructure.GPIO_Mode  = GPIO_Mode_Out_PP;
  GPIO_InitStructure.GPIO_Speed = GPIO_Speed_50MHz;

  GPIO_InitPeripheral(GPIOA, &GPIO_InitStructure);

  GPIO_InitStructure.Pin        = Compressor_Pin;
  GPIO_InitStructure.GPIO_Mode  = GPIO_Mode_Out_PP;
  GPIO_InitStructure.GPIO_Speed = GPIO_Speed_50MHz;

  GPIO_InitPeripheral(GPIOB, &GPIO_InitStructure);

  GPIO_ResetBits(GPIOA, AirValve_Pin);
  GPIO_ResetBits(GPIOA, WaterPump_Pin);
  GPIO_ResetBits(GPIOA, Ozone_Pin);
  GPIO_ResetBits(GPIOA, FourWayValve_Pin);
  GPIO_ResetBits(GPIOA, Fan_Pin);
  GPIO_ResetBits(GPIOB, Compressor_Pin);
}

void AirValve_ON(void)
{
  GPIO_SetBits(AirValve_Port, AirValve_Pin);
}

void AirValve_OFF(void)
{
  GPIO_ResetBits(AirValve_Port, AirValve_Pin);
}

void WaterPump_ON(void)
{
  WaterFlow.Run_flag = 1;
  GPIO_SetBits(WaterPump_Port, WaterPump_Pin);
}

void WaterPump_OFF(void)
{
  WaterFlow.Run_flag = 0;
  GPIO_ResetBits(WaterPump_Port, WaterPump_Pin);
}

void Ozone_ON(void)
{
  GPIO_SetBits(Ozone_Port, Ozone_Pin);
}

void Ozone_OFF(void)
{
  GPIO_ResetBits(Ozone_Port, Ozone_Pin);
} 

void FourWayValve_ON(void)
{
  GPIO_SetBits(FourWayValve_Port, FourWayValve_Pin);
}

void FourWayValve_OFF(void)
{
  GPIO_ResetBits(FourWayValve_Port, FourWayValve_Pin);
}

void Fan_ON(void)
{
  GPIO_SetBits(Fan_Port, Fan_Pin);
}

void Fan_OFF(void)
{
  GPIO_ResetBits(Fan_Port, Fan_Pin);
}

void Compressor_ON(void)
{
  Compressor.Run_flag = 1;
  Compressor.Close_time = 0;
  GPIO_SetBits(Compressor_Port, Compressor_Pin);
}

void Compressor_OFF(void)
{
  Compressor.Run_flag = 0;
  Compressor.Open_time = 0;
  GPIO_ResetBits(Compressor_Port, Compressor_Pin);
}
