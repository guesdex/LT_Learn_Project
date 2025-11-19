#include "n32g45x.h"
#include "Mode_Fun.h"
#include "Relay.h"
#include "_Communicate_with_Panel.h"
#include "Timer.h"

u16 Pulse_cnt = 0;    // 水流传感器的脉冲计数
u16 WaterFlow = 0;    // 水流速率,单位:L/min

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

// 温度检测
u8 Temp_get_fun(const unsigned long *temp_table, u16 table_size, u16 ref_resistance, u16 adc_value)     // 温度获取函数，输入：温度查找表，表大小，参考电阻，ADC值
{
	unsigned long thermistor_resistance;  // 热敏电阻计算值
	u16 index, table_quarter, temp_index;  // 循环索引, 表大小的1/4, 温度索引
	temp_index = 0;  // 初始化温度索引为0
	table_quarter = table_size / 4;  // 计算查找表的1/4大小    

	if(adc_value <= 4095)  // 检查ADC值是否在有效范围内
	{
	  // 根据分压器原理计算热敏电阻值
	  thermistor_resistance = ref_resistance * (4095 - adc_value);
		thermistor_resistance = thermistor_resistance / adc_value;
		
		// 在查找表的前1/4部分查找对应的温度索引
		for(index = 0; index < table_quarter; index++)
		{
			if(thermistor_resistance < temp_table[index])
			  temp_index = index;
		}	
	}
	else
	{
		temp_index = 0;  // ADC值无效时返回索引0        
	}
	return temp_index;
}

void Heat_Cool_Mode(void)
{
    if(Heat_Cool_Time >= 100)   // 100ms
    {
        Heat_Cool_Time = 0;
        
    }
}
