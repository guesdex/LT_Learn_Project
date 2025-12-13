#include "n32g45x.h"
#include "Deforest_Mode.h"
#include "Mode_Fun.h"
#include "WaterFlow.h"
#include "Timer.h"
#include "NTC.h"
#include "Relay.h"



u16 Deforest_Outer_time = 0;	                // 化霜模式外环时间3min 3*60*10 = 1800
u16 Deforest_OuterCoil_time = 0;                // 化霜模式外盘管时间3min 3*60*10 = 1800
u16 HotModeRun_Alltime = 0;		                // 制热模式运行总时间40min 40*60*10 = 24000
u16 HotModeRun_time = 0;		                // 制热模式连续时间5min 5*60*10 = 3000
u16 Deforest_differtemp_time = 0;               // 化霜模式外环和外盘管温差时间30s 30*10 = 300



/**
 * @brief 化霜模式进入条件检测函数
 * @param 无
 * @retval 无
 */
void Deforest_Detect(void)
{
    if (LoopTemp2.Temp_Index <= DEFOREST_OUTER_TEMP_MIN + 40) // 环温NTC2温度小于等于默认外环温度时
    {
        Deforest_Outer_time++;
    }
    else
        Deforest_Outer_time = 0;
    if (OuterCoil.Temp_Index <= DEFOREST_OUTERCOIL_TEMP_MIN + 40) // 外盘管温度小于等于默认外盘管温度- 3°C 时
    {
        Deforest_OuterCoil_time++;
    }
    else
        Deforest_OuterCoil_time = 0;
    if (HotModeRun_Alltime >= HOTMODE_RUN_ALLTIME_MIN)
    {
        HotModeRun_time++;
    }
    else
        HotModeRun_time = 0;
    if ((LoopTemp2.Temp_Index - OuterCoil.Temp_Index) >= DEFOREST_DIFFER_TEMP) // 环温NTC2温度与外盘管温度温差大于等于默认温差 5°C 时
    {
        Deforest_differtemp_time++;
    }
    else
        Deforest_differtemp_time = 0;
    // if(Deforest_Outer_time >= 1800 && Deforest_OuterCoil_time >= 1800 && HotModeRun_time >= 3000 && Deforest_differtemp_time >= 300)
    if (Deforest_Outer_time >= 180 && Deforest_OuterCoil_time >= 180 && HotModeRun_time >= 300 && Deforest_differtemp_time >= 300)
    {
        Deforest.Step_flag = 0;
        Mode_Status = DEFOREST_MODE;
    }
}



/**
 * @brief 化霜模式函数
 * @param 无
 * @retval 无
 */
void Deforest_Fun(void)
{
    // 化霜模式，运行时间超过10min或外盘管温度大于等于默认外盘管温度或出水温度小于等于默认出水温度时，退出化霜模式
    if (OuterCoil.Temp_Index >= DEFOREST_OUTERCOIL_TEMP_MAX + 40 || Deforest.Run_time >= DEFOREST_RUNTIME_MAX || ExhalentSiphon.Temp_Index <= DEFOREST_WATER_TEMP_MIN + 40)
    {
        Deforest.Step_flag = 3;
    }
    if (Deforest.Step_flag == 0)
    {
        // 化霜模式，第一步关闭压缩机、风机
        Compressor_OFF();
        Fan_OFF();
        Deforest.Step_flag = 1;
    }
    else if (Deforest.Step_flag == 1)
    {
        // 化霜模式，第二步开启四通阀
        Deforest.Run_time++;
        if (Deforest.Run_time >= 300)           // 30s
        {
            FourWayValve_ON();
        }
        if (Deforest.Run_time >= 600)           // 60s
        {
            Compressor_ON();
        }
    }
    // 退出化霜模式
    else if (Deforest.Step_flag == 3)
    {
        Deforest.Run_time++;
        Deforest.Step_time++;
        if (Deforest.Step_time >= 550)           // 55s
        {
            FourWayValve_OFF();
        }
        if (Deforest.Step_time >= 650)           // 65s
        {
            Fan_ON();
        }
        if (Deforest.Step_time >= 700)           // 70s
        {
            Compressor_ON();
            Deforest.Run_time = 0;
            Deforest.Step_time = 0;
            Deforest.Step_flag = 0;
            Deforest_Outer_time = 0;
            Deforest_OuterCoil_time = 0;
            HotModeRun_time = 0;
            Deforest_differtemp_time = 0;
            Compressor.Open_time = 0;
            Mode_Status = HEAT_MODE;
        }
    }
}



