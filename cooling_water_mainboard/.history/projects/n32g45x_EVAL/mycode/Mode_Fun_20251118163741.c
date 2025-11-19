#include "n32g45x.h"
#include "Mode_Fun.h"
#include "Relay.h"
#include "_Communicate_with_Panel.h"
#include "Timer.h"
#include "NTC.h"


#define _PA11_OUT (GPIOA->POD & GPIO_PIN_11)>>11     // 检测水泵是否打开，1为打开，0为关闭

u16 Pulse_cnt = 0;    // 水流传感器的脉冲计数
u16 WaterFlow = 0;    // 水流速率,单位:L/min
u8 Temp = 0;         // 温度值,单位:℃
u8 Temp_Error_Cnt = 0;  // 温度异常计数
u8 Temp_Error_Flag = 0;  // 温度异常标志位
u8 WaterFlow_Error_Cnt = 0;  // 水流异常计数
u8 WaterFlow_Error_Flag = 0;  // 水流异常标志位
u8 Open_Step_flag = 0;  // 打开步骤标志位
u8 Close_Step_flag = 0;  // 关闭步骤标志位
u8 Open_Step_time_1s = 0;  // 开启步骤间隔1s
u8 Close_Step_time_1s = 0;  // 关闭步骤间隔1s
u8 Heat_Cool_flag_temp = 0;  // 上一次的制冷制热模式标志位



// 5K 热敏电阻温度查找表
const unsigned long _5K_DianZu[150]=
{
/*-40~-31*/  113700,107100,101000,95230,89850,84820,80100,75680,71530,67630,
/*-30~-21*/  63980,60540,57310,54280,51420,48740,46210,43830,41590,39470,
/*-20~-11*/  37480,35600,33830,32150,30570,29080,27670,26340,25080,23880,
/*-10~-01*/  22750,21690,20670,19720,18810,17950,17130,16360,15620,14930,
/*0~9*/      14260,13630,13040,12470,11930,11420,10930,10460,10020,9601,
/*10~19*/    9200,8819,8455,8108,7778,7463,7162,6875,6602,6340,
/*20~29*/    6091,5852,5625,5407,5199,5000,4811,4630,4456,4291,
/*30~39*/    4132,3980,3835,3695,3562,3434,3311,3193,3081,2972,
/*40~49*/    2869,2769,2673,2581,2493,2409,2327,2249,2174,2102,
/*50~59*/    2032,1965,1901,1839,1780,1722,1667,1614,1563,1514,
/*60~69*/    1466,1421,1376,1334,1293,1254,1215,1179,1143,1109,
/*70~79*/	   1076,1044,1013,983,955,927,900,874,849,825,
/*80~89*/	   802,779,757,736,716,696,677,658,640,623,
/*90~99*/	   606,590,574,559,544,530,516,503,490,477,
/*100~109*/	 465,453,441,430,419,409,409,409,409,409
};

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

void Open_Fun(void)
{
    if(Start_flag == 1)
		{
			Close_Step_flag = 0;
			Close_Step_time_1s = 0;
			if(Open_Step_flag == 0)
			{
				FourWayValve_OFF();
				Fan_OFF();
				Compressor_OFF();
			}
			else if(Open_Step_flag == 1)
			{
				if(Heat_Cool_flag == 0)
				{
					FourWayValve_OFF();				// 制冷模式，第一步关闭四通阀
				}
				else
				{
					FourWayValve_ON();				// 制热模式，第一步开启四通阀
				}
				Heat_Cool_flag_temp = Heat_Cool_flag;
				Open_Step_flag = 2;
			}
			else if(Open_Step_flag == 2)
			{
				WaterPump_ON();				// 第二步开启水泵
				Open_Step_flag = 3;
			}
			else if(Open_Step_flag == 3)	// 判断水流量，如果正常就往下走，不正常就会一直停在这里
			{
				if(WaterFlow >= 5)
				{
					Open_Step_time_1s++;
				}
				else
				{
					Open_Step_time_1s = 0;
				}
				if(Open_Step_time_1s > 20)
				{
					Open_Step_time_1s = 0;
					Open_Step_flag = 4;
				}
			}
			else if(Open_Step_flag == 4)			// 判断水温
			{
				u8 WaterSetTemp_index;
				WaterSetTemp_index = Temp_Set + 40;			// 通过查表索引的方式，来代替水温，这样通过比较索引可以判断水温是否到达设置值
				if(Heat_Cool_flag == 0)						// 制冷模式
				{
					if(Temp > (WaterSetTemp_index + 2))			// 目标水温 = 设定值 ±2°C
					{
						if(Open_Step_time_1s < 200)
						{
							Open_Step_time_1s++;
						}
						if(Open_Step_time_1s > 49)			// 等待五秒
						{
							Fan_ON();
							Compressor_ON();
						}
					} 
					else if(Temp < (WaterSetTemp_index - 2))		// 目标水温 = 设定值 ±2°C
					{
						Open_Step_time_1s = 0;
						Fan_OFF();
						Compressor_OFF();
					}
				}
				else if(Heat_Cool_flag == 1)						// 制热模式
				{
					if(Temp < (WaterSetTemp_index - 2))			// 目标水温 = 设定值 ±2°C
					{
						if(Open_Step_time_1s < 200)
						{
							Open_Step_time_1s++;
						}
						if(Open_Step_time_1s > 49)			// 等待五秒
						{
							Fan_ON();
							Compressor_ON();
						}
					} 
					else if(Temp > (WaterSetTemp_index + 2))		// 目标水温 = 设定值 ±2°C
					{
						Open_Step_time_1s = 0;
						Fan_OFF();
						Compressor_OFF();
					}
				}
				if(Heat_Cool_flag != Heat_Cool_flag_temp)			// 如果检测到制冷制热模式发生切换，必须从头开始启动，对四通阀进行操作
				{
					Heat_Cool_flag_temp = Heat_Cool_flag;
					Open_Step_flag = 0;
					Open_Step_time_1s = 0;
				}
			}
		}
}

void Close_Fun(void)
{
	if(Start_flag == 0)
		{
			Open_Step_flag = 0;
			Open_Step_time_1s = 0;
			if(Close_Step_flag == 0)
			{
				Close_Step_time_1s++;
				if(Close_Step_time_1s > 9)			// 让关闭步骤之间间隔1s
				{
					Close_Step_time_1s = 0;
					Close_Step_flag = 1;
				}
			}
			else if(Close_Step_flag == 1)
			{
				Compressor_OFF();				// 第一步关闭压缩机
				Close_Step_time_1s++;
				if(Close_Step_time_1s > 9)
				{
					Close_Step_time_1s = 0;
					Close_Step_flag = 2;
				}
			}
			else if(Close_Step_flag == 2)
			{
				WaterPump_OFF();				// 第二步关闭水泵
				Close_Step_time_1s++;
				if(Close_Step_time_1s > 9)
				{
					Close_Step_time_1s = 0;
					Close_Step_flag = 3;
				}
			}
			else if(Close_Step_flag == 3)
			{
				Fan_OFF();				// 第三步关闭风扇
				Close_Step_time_1s++;
				if(Close_Step_time_1s > 9)
				{
					Close_Step_time_1s = 0;
					Close_Step_flag = 4;
				}
			}
			else if(Close_Step_flag == 4)
			{
				FourWayValve_OFF();				// 第四步四通阀断电
				Close_Step_flag = 5;
			}
		}
}


void Run_Fun(void)
{
    if(Run_Time > 99)   // 100ms
    {
        Run_Time = 0;
		Temp = Temp_get_fun(_5K_DianZu, sizeof(_5K_DianZu), 5600, ADC2_Value[0]);	// 水温检测


		if(Start_flag == 1)
		{
			// 如果检测到水温异常
			if((ADC2_Value[0] < 100) || (ADC2_Value[0] > 3900))
			{
				Temp_Error_Cnt++;
				if(Temp_Error_Cnt > 19)				// 检测水温异常持续2s
				{
					Temp_Error_Cnt = 0;
					Temp_Error_Flag = 1;
					Start_flag = 0;
				}
			}
			else
			{
				Temp_Error_Cnt = 0;
				Temp_Error_Flag = 0;
			}
		
			// 如果检测到水流异常
			if(_PA11_OUT == 1)
			{
				if(WaterFlow < 5)
				{
					WaterFlow_Error_Cnt++;						
					if(WaterFlow_Error_Cnt > 19)				// 检测水流异常持续2s
					{
						WaterFlow_Error_Cnt = 0;
						WaterFlow_Error_Flag = 1;
						Start_flag = 0;
					}
				}
				else
				{
					WaterFlow_Error_Cnt = 0;
					WaterFlow_Error_Flag = 0;
				}
			}
			else
			{
				WaterFlow_Error_Cnt = 0;
			}
		}
		else
		{
			Temp_Error_Cnt = 0;
			WaterFlow_Error_Cnt = 0;
		}

		// 检测温度或水流异常,若异常则关机
		if(Temp_Error_Flag == 1 || WaterFlow_Error_Flag == 1)
		{
			Send_to_Panel();
			Start_flag = 0;
		}

		// 开机
		Open_Fun();
		// 关机
		Close_Fun();
	}
}
