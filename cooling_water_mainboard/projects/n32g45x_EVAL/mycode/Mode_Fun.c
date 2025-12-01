#include "main.h"


#define _PA11_OUT (GPIOA->POD & GPIO_PIN_11)>>11     // 检测水泵是否打开，1为打开，0为关闭


u8 Temp_Error_Cnt = 0;  // 温度异常计数
u8 Temp_Error_Flag = 0;  // 温度异常标志位
u8 WaterFlow_Error_Cnt = 0;  // 水流异常计数
u8 WaterFlow_Error_Flag = 0;  // 水流异常标志位
u8 Open_Step_flag = 0;  // 打开步骤标志位
u8 Close_Step_flag = 0;  // 关闭步骤标志位
u16 Open_Step_time_1s = 0;  // 开启步骤间隔1s
u16 Close_Step_time_1s = 0;  // 关闭步骤间隔1s
u8 Heat_Cool_flag_temp = 0;  // 上一次的制冷制热模式标志位
u16 WaterPump_Runtime = 0;  // 水泵运行时间

u16 WaterPump_Status_L = 1;		// 水泵状态参数L标志，0：持续运行，L：运行L分钟，停止L分钟
u16 WaterPump_Status = 1;		// 水泵运行状态，0:停止，1:运行


u8 Deforest_Flag = 0;				// 化霜模式标志位,0:未进入化霜模式,1:已进入化霜模式
u8 Deforest_Step_Flag = 0;			// 化霜模式步骤标志位
u16 Deforest_Run_time = 0;			// 化霜模式运行时间
u16 Deforest_Step_time = 0;			// 化霜模式步骤时间

u16 Deforest_Outer_time = 0;		// 化霜模式外环时间3min 3*60*10 = 1800
u16 Deforest_OuterCoil_time = 0;		// 化霜模式外盘管时间3min 3*60*10 = 1800
u16 HotModeRun_Alltime = 0;				// 制热模式运行总时间40min
u16 HotModeRun_time = 0;			// 制热模式连续时间5min 5*60*10 = 3000
u16 Deforest_differtemp_time = 0;		// 化霜模式外环和外盘管温差时间30s 30*10 = 300

#define Deforest_Run_time_Default	6000			// 化霜模式最大运行时间默认值10min 10*60*10 = 6000

#define	OuterTemp_Default    	14				// 小于等于该外环温度默认值进入化霜模式

#define	OuterCoilTemp_Default	8				// 小于等于该外盘管温度默认值-3°C进入化霜模式
#define	OuterCoilTemp_Default_Exit	12			// 大于等于该外盘管温度默认值退出化霜模式
#define WaterTemp_Default		2				// 小于等于该出水温度默认值退出化霜模式

// #define HotModeRun_Alltime_Default	24000		// 制热模式运行总时间默认值40min 40*60*10 = 24000
#define HotModeRun_Alltime_Default	240
#define	DifferTemp_Default		4		// 化霜模式外环和外盘管温差默认值4°C


/**
 * @brief 待机模式函数
 * @param 无
 * @retval 无
 */
void Standby_Fun(void)
{
	u16 WaterPump_Status_L_temp = WaterPump_Status_L * 600;
	if(CompressorOpen_time > 120000)
	{
		Compressor_OFF();				// 待机时关闭压缩机
	}
	Fan_OFF();				// 待机时关闭风扇
	if(WaterPump_Status_L == 0)
	{
		WaterPump_ON();				// 待机时开启水泵
	}
	else
	{
		WaterPump_Runtime++;
		if(WaterPump_Status == 1 && (WaterPump_Runtime == WaterPump_Status_L_temp))				// 运行L分钟后，关闭水泵
		{
			WaterPump_Runtime = 0;
			WaterPump_OFF();
			WaterPump_Status = 0;
		}
		else if (WaterPump_Status == 0 && (WaterPump_Runtime == WaterPump_Status_L_temp))		// 停止L分钟后，开启水泵
		{
			WaterPump_Runtime = 0;
			WaterPump_ON();
			WaterPump_Status = 1;
		}
	}
}

/**
 * @brief 制冷制热模式函数
 * @param 无
 * @retval 无
 */

void HeatCoolMode_Fun(void)
{
	u8 WaterSetTemp_index;
	WaterSetTemp_index = Temp_Set + 40;			// 通过查表索引的方式，来代替水温，这样通过比较索引可以判断水温是否到达设置值
	if(Deforest_Flag == 0)
	{
		if(Heat_Cool_flag == 0)						// 制冷模式
		{
			if(ExhalentSiphonTemp_Index >= (WaterSetTemp_index + 2))			// 当前出水管温度大于等于设定值 +2°C 时，才开启压缩机和风扇制冷
			{
				if(Open_Step_time_1s < 300)
				{
					Open_Step_time_1s++;
				}
				Fan_ON();
				if(Open_Step_time_1s > 49)			// 等待五秒
				{
					if(CompressorClose_time > 180000)		// 压缩机关闭时间大于180s，才开启压缩机
					Compressor_ON();
				}
			} 
			else if(ExhalentSiphonTemp_Index <= WaterSetTemp_index)		// 当前出水管温度小于等于设定值时，进入待机，关闭压缩机和风扇
			{
				Open_Step_time_1s = 0;
				Standby_Fun();
			}
		}
		else if(Heat_Cool_flag == 1)						// 制热模式
		{
			HotModeRun_Alltime++;					// 制热模式运行总时间增加100ms
			if(ExhalentSiphonTemp_Index <= (WaterSetTemp_index - 2))			// 当前出水管温度小于等于设定值 -2°C 时，开启压缩机和风扇制热
			{
				if(Open_Step_time_1s < 200)
				{
					Open_Step_time_1s++;
				}
				Fan_ON();
				if(Open_Step_time_1s > 49)			// 等待五秒
				{
					if(CompressorClose_time > 180000)				// 压缩机关闭时间大于180s，才开启压缩机
					Compressor_ON();
				}
			} 
			else if(ExhalentSiphonTemp_Index >= WaterSetTemp_index)		// 当前出水管温度大于等于设定值时，进入待机，关闭压缩机和风扇
			{
				Open_Step_time_1s = 0;
				Standby_Fun();
			}
		}
	}
}



/**
 * @brief 化霜模式函数
 * @param 无
 * @retval 无
 */

void Deforest_Fun(void)
{
	if(Start_flag == 1)
	{
		// 化霜模式，第一步检测进入条件
		if(Deforest_Flag == 0)
		{	
			Deforest_Step_Flag = 0;
			if(Deforest_Step_Flag == 0)
			{
				if(LoopTemp2_Index <= OuterTemp_Default + 40)			// 环温NTC2温度小于等于默认外环温度时
				{
					Deforest_Outer_time++;
				}
				else Deforest_Outer_time = 0;
				if(OuterCoilTemp_Index <= OuterCoilTemp_Default + 37)	// 外盘管温度小于等于默认外盘管温度减 3°C 时
				{
					Deforest_OuterCoil_time++;
				}
				else Deforest_OuterCoil_time = 0;
				if(HotModeRun_Alltime >= HotModeRun_Alltime_Default)
				{
					HotModeRun_time++;
				}
				else HotModeRun_time = 0;
				if((((char)LoopTemp2_Index - (char)OuterCoilTemp_Index) >= DifferTemp_Default) || (((char)LoopTemp2_Index - (char)OuterCoilTemp_Index) <= -DifferTemp_Default))	// 环温NTC2温度与外盘管温度温差大于等于默认温差时，或环温NTC1温度与外盘管温度温差小于等于默认温差时
				{
					Deforest_differtemp_time++;
				}
				else Deforest_differtemp_time = 0;
				// if(Deforest_Outer_time >= 1800 && Deforest_OuterCoil_time >= 1800 && HotModeRun_time >= 3000 && Deforest_differtemp_time >= 300)
				if(Deforest_Outer_time >= 180 && Deforest_OuterCoil_time >= 180 && HotModeRun_time >= 300 && Deforest_differtemp_time >= 300)
				{
					Deforest_Step_Flag = 1;
					Deforest_Flag = 1;
				}
			}
		}
		else
		{
			if(OuterCoilTemp_Index >= OuterCoilTemp_Default_Exit + 40 || Deforest_Run_time >= Deforest_Run_time_Default || ExhalentSiphonTemp_Index <= WaterTemp_Default + 40)
			{
				Deforest_Step_Flag = 3;
			}

			if(Deforest_Step_Flag == 1)
			{
				// 化霜模式，第二步关闭压缩机、风机
				Compressor_OFF();
				Fan_OFF();
				Deforest_Step_Flag = 2;
			}
			else if(Deforest_Step_Flag == 2)
			{
				// 化霜模式，第三步开启四通阀
				Deforest_Run_time++;
				if(Deforest_Run_time >= 300)
				{
					FourWayValve_ON();
				}
				if(Deforest_Run_time >= 600)
				{
					Compressor_ON();
				}
			}
			else if(Deforest_Step_Flag == 3)
			{
				// 化霜模式，第四步退出化霜
				Deforest_Run_time++;
				Deforest_Step_time++;
				if(Deforest_Step_time >= 550)
				{
					FourWayValve_OFF();
				}
				if(Deforest_Step_time >= 650)
				{
					Fan_ON();
				}
				if(Deforest_Step_time >= 700)
				{
					Compressor_ON();
					Deforest_Run_time = 0;
					Deforest_Step_time = 0;
					Deforest_Flag = 0;
					
					Deforest_Step_Flag = 0;
					Deforest_Outer_time = 0;
					Deforest_OuterCoil_time = 0;
					HotModeRun_time = 0;
					Deforest_differtemp_time = 0;
				}
			}
		}
	}
	else
	{
		Deforest_Step_Flag = 0;
		Deforest_Run_time = 0;
		Deforest_Outer_time = 0;
		Deforest_OuterCoil_time = 0;
		HotModeRun_time = 0;
		Deforest_differtemp_time = 0;
	}
}



/**
 * @brief 启动模式函数
 * @param 无
 * @retval 无
 */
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
			CompressorClose_time = 180000;
			Open_Step_flag = 1;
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
			WaterPump_Runtime++;
			WaterPump_ON();				// 第二步开启水泵
			if(WaterPump_Runtime > 500)				// 等待水泵运行50s
			{
				WaterPump_Runtime = 0;
				Open_Step_flag = 3;
			}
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
			if(Open_Step_time_1s > 20)		// 等待2s，水流量正常
			{
				Open_Step_time_1s = 0;
				Open_Step_flag = 4;
			}
		}
		else if(Open_Step_flag == 4)			// 判断水温
		{
			HeatCoolMode_Fun();			// 调用制热制冷模式函数
			if(Heat_Cool_flag != Heat_Cool_flag_temp)			// 如果检测到制冷制热模式发生切换，必须从头开始启动，对四通阀进行操作
			{
				Heat_Cool_flag_temp = Heat_Cool_flag;
				Open_Step_flag = 0;
				Open_Step_time_1s = 0;
				HotModeRun_time = 0;					// 制热模式持续运行时间重置
			}
		}
	}
}


/**
 * @brief 关闭模式函数
 * @param 无
 * @retval 无
 */
void Close_Fun(void)
{
	if(Start_flag == 0)
	{
		Open_Step_flag = 0;
		Open_Step_time_1s = 0;
		if(Close_Step_flag == 0)
		{
			Close_Step_time_1s++;
			if(Close_Step_time_1s > 29)			// 让关闭步骤之间间隔3s
			{
				Close_Step_time_1s = 0;
				Close_Step_flag = 1;
			}
		}
		else if(Close_Step_flag == 1)
		{
			Compressor_OFF();				// 第一步关闭压缩机
			Close_Step_time_1s++;
			if(Close_Step_time_1s > 29)
			{
				Close_Step_time_1s = 0;
				Close_Step_flag = 2;
			}
		}
		else if(Close_Step_flag == 2)
		{
			Fan_OFF();				// 第二步关闭风扇
			Close_Step_time_1s++;
			if(Close_Step_time_1s > 299)			// 等待30s
			{
				Close_Step_time_1s = 0;
				Close_Step_flag = 3;
			}
		}
		else if(Close_Step_flag == 3)
		{
			WaterPump_OFF();				// 第三步关闭水泵				
			Close_Step_time_1s++;
			if(Close_Step_time_1s > 29)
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
		// ExhalentSiphonTemp_Index = Temp_get_fun(_5K_DianZu, sizeof(_5K_DianZu), 5600, 1961);	// 出水管温度检测
		// InnerDiskTemp_Index = Temp_get_fun(_5K_DianZu, sizeof(_5K_DianZu), 5600, ADC2_Value[1]);	// 内盘温度检测
		// OuterCoilTemp_Index = Temp_get_fun(_5K_DianZu, sizeof(_5K_DianZu), 5600, ADC1_Value[1]);	// 外盘管温度检测
		// LoopTemp1_Index = Temp_get_fun(_50K_DianZu, sizeof(_50K_DianZu), 5600, ADC2_Value[2]);	// 环温NTC1温度检测，内部
		// LoopTemp2_Index = Temp_get_fun(_50K_DianZu, sizeof(_50K_DianZu), 5600, ADC1_Value[0]);	// 环温NTC2温度检测,外界
		ExhalentSiphonTemp_Index = 60;
		InnerDiskTemp_Index = 60;
		OuterCoilTemp_Index = 40;		// 化霜模式 <= 45
		LoopTemp1_Index = 60;		// 
		LoopTemp2_Index = 30;		// 化霜模式 <= 54 , 外界和内管差值大于4

		if(Start_flag == 1)
		{
			// 如果检测到水温异常
			// if((ADC2_Value[0] < 100) || (ADC2_Value[0] > 3900))
			if(0)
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
		// 化霜
		Deforest_Fun();
	}
}




