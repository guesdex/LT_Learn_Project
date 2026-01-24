#include "main.h"
#include "read_1V2.h"


float vref;     // 参考电压值
uint16_t _Vref_mV;  // 1.2V参考电压值，单位：mV



/**
 * @brief  将Bcd码转换为字节
 * @param  Value: Bcd码值
 * @retval 字节值
 * @note   
 * @warning 
 */
static uint8_t Bcd2ToByte(uint8_t Value)
{
uint32_t tmp = 0U;
	tmp = ((uint8_t)(Value & (uint8_t)0xF0) >> (uint8_t)0x4) * 10U;
	return (tmp + (Value & (uint8_t)0x0F));
}



/**
 * @brief  读取1.2V参考电压
 * @param  
 * @retval 1.2V参考电压值，单位：V
 * @note   
 * @warning 
 */
float read_1_2V(void)
{
uint8_t data_vref_int,data_vref_dec;

	data_vref_int = Bcd2ToByte(HAL_VREF_INT);
	data_vref_dec = Bcd2ToByte(HAL_VREF_DEC);
	//初始化所有外设，flash接口，systick
	vref = data_vref_int/10; //计算参考电压
	vref = vref + ((data_vref_int%10)*0.1 + data_vref_dec*0.001);
	return vref;
}



/**
 * @brief  读取1.2V参考电压，单位：mV
 * @param  
 * @retval 1.2V参考电压值，单位：mV
 * @note   
 * @warning 
 */
uint16_t Read_1V2_mV(void)
{
uint8_t data_vref_int,data_vref_dec;

	data_vref_int = Bcd2ToByte(HAL_VREF_INT);
	data_vref_dec = Bcd2ToByte(HAL_VREF_DEC);
	//初始化所有外设，flash接口，systick
	_Vref_mV = data_vref_int/10; //计算参考电压
	_Vref_mV *= 1000;
	_Vref_mV += (data_vref_int%10)*100;
	_Vref_mV += (data_vref_dec/10)*10;
	_Vref_mV += (data_vref_dec%10);
	return _Vref_mV;
}


