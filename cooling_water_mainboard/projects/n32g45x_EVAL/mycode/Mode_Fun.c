#include "n32g45x.h"
#include "Mode_Fun.h"
#include "Timer.h"
#include "_Communicate_with_Panel.h"
#include "NTC.h"
#include "WaterFlow.h"
#include "Standby_Mode.h"
#include "Heat_Mode.h"
#include "Cool_Mode.h"
#include "Deforest_Mode.h"
#include "Relay.h"


SystemSatus_t Close;
SystemSatus_t Heat;
SystemSatus_t Cool;
SystemSatus_t Deforest;

Mode_Event Mode_Status = COOL_MODE;			// 模式标志位，0：制冷模式，1：制热模式，2：化霜模式



void Mode_Init()
{
	// 清零温度传感器和水泵数据
    ExhalentSiphon.Runtime = 0;
    WaterFlow.Cnt = 0;
	WaterFlow.Runtime = 0;
	// 清零制冷模式的数据
	Cool.Step_flag = 0;
	Cool.Step_time = 0;
	// 清零制热模式的数据
	Heat.Step_flag = 0;
	Heat.Step_time = 0;
	HotModeRun_time = 0;
	// 清零化霜模式的数据
	Deforest.Run_time = 0;
	Deforest.Step_time = 0;
	Deforest.Step_flag = 0;
	Deforest_Outer_time = 0;
	Deforest_OuterCoil_time = 0;
	Deforest_differtemp_time = 0;
	// 清零压缩机运行时间
	Compressor.Open_time = 0;
}



void Open_Fun()
{
	Close.Step_flag = 0;
	Close.Step_time = 0;
    Temp_get();
    // WaterFlow_get();
	WaterFlow.Flow = 12;
	Deforest_Detect();
    switch (Mode_Status)
    {
        case COOL_MODE: Cool_Fun(); break;
        case HEAT_MODE: Heat_Fun(); break;
        case DEFOREST_MODE: Deforest_Fun(); break;
        default:
        break;
    }
}



void Close_Fun()
{	
	// 关闭压缩机、风扇、水泵、四通阀
	if (Close.Step_flag == 0)
	{
		Close.Step_time++;
		if (Close.Step_time > 29) 			// 3s
		{
			Close.Step_time = 0;
			Close.Step_flag = 1;
		}
	}
	else if (Close.Step_flag == 1)
	{
		Compressor_OFF(); // 第一步关闭压缩机
		Close.Step_time++;
		if (Close.Step_time > 29)			// 3s
		{
			Close.Step_time = 0;
			Close.Step_flag = 2;
		}
	}
	else if (Close.Step_flag == 2)
	{
		Fan_OFF(); // 第二步关闭风扇
		Close.Step_time++;
		if (Close.Step_time > 299) 			// 30s
		{
			Close.Step_time = 0;
			Close.Step_flag = 3;
		}
	}
	else if (Close.Step_flag == 3)
	{
		WaterPump_OFF(); // 第三步关闭水泵
		Close.Step_time++;
		if (Close.Step_time > 29)			// 3s
		{
			Close.Step_time = 0;
			Close.Step_flag = 4;
		}
	}
	else if (Close.Step_flag == 4)
	{
		FourWayValve_OFF(); // 第四步四通阀断电
		Close.Step_flag = 5;
	}
	// 清零所有模式的数据
	Mode_Init();
}



void Start_Run(void)
{
	if (Run_Time > 99) // 100ms
	{
		Run_Time = 0;
        switch (Start_flag)
        {
            case 0: Close_Fun(); break;
            case 1: Open_Fun(); break;
            default:
            break;
        }
        // 检测温度或水流异常,若异常则关机
        if (ExhalentSiphon.Error == 1 || WaterFlow.Error == 1)
        {
            Send_to_Panel();
            // Start_flag = 0;
        }
	}
}








