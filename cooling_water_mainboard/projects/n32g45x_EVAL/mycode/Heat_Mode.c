#include "n32g45x.h"
#include "Heat_Mode.h"
#include "Mode_Fun.h"
#include "_Communicate_with_Panel.h"
#include "WaterFlow.h"
#include "NTC.h"
#include "Deforest_Mode.h"
#include "Relay.h"
#include "Standby_Mode.h"

void Heat_Fun()
{
    if(Heat.Step_flag == 0)
    {
        FourWayValve_OFF();
        Fan_OFF();
        GPIO_ResetBits(Compressor_Port, Compressor_Pin);            // 关闭压缩机,这样写为了不清零压缩机关闭时间
        Heat.Step_flag = 1;
    }
    else if (Heat.Step_flag == 1)
    {

        FourWayValve_ON(); // 制热模式，第一步开启四通阀
        Heat.Step_flag = 2;
    }
    else if(Heat.Step_flag == 2)
    {
        WaterFlow.Runtime++;
        WaterPump_ON();				 // 第二步开启水泵
        if (WaterFlow.Runtime > 500) // 等待水泵运行50s
        {
            WaterFlow.Runtime = 0;
            Heat.Step_flag = 3;
        }
    }
    else if(Heat.Step_flag == 3)
    {
        if (WaterFlow.Flow >= 5)
		{
			Heat.Step_time++;
		}
		else
		{
			Heat.Step_time = 0;
		}
		if (Heat.Step_time > 20) // 等待2s，水流量正常
		{
			Heat.Step_time = 0;
			Heat.Step_flag = 4;
		}
    }
    else if(Heat.Step_flag == 4)
    {
        u8 WaterSetTemp_index;
	    WaterSetTemp_index = Temp_Set + 40; // 通过查表索引的方式，来代替水温，这样通过比较索引可以判断水温是否到达设置值
        HotModeRun_Alltime++;
        if (ExhalentSiphon.Temp_Index <= (WaterSetTemp_index - 2)) // 当前出水管温度小于等于设定值 -2°C 时，开启压缩机和风扇制热
        {
            if (Heat.Step_time < 200)
            {
                Heat.Step_time++;
            }
            Fan_ON();
            if (Heat.Step_time > 49) // 等待五秒
            {
                if (Compressor.Close_time > 180000) // 压缩机关闭时间大于180s，才开启压缩机
                    Compressor_ON();
            }
        }
        else if (ExhalentSiphon.Temp_Index >= WaterSetTemp_index) // 当前出水管温度大于等于设定值时，进入待机，关闭压缩机和风扇
        {
            Heat.Step_time = 0;
            Standby_Fun();
        }
    }
    if (Heat_Cool_flag == 0) // 如果检测到制冷制热模式发生切换，必须从头开始启动，对四通阀进行操作
    {
        Heat.Step_flag = 0;
        Heat.Step_time = 0;
        HotModeRun_time = 0; // 制热模式持续运行时间重置
        Mode_Status = COOL_MODE;
    }
}


