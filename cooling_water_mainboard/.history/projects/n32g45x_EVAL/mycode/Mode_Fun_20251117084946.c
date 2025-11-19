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

void Heat_Cool_Mode(void)
{
    
}
