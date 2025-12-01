#ifndef __COMMUNICATE_WITH_MAINBOARD_H__
#define __COMMUNICATE_WITH_MAINBOARD_H__

extern u8 Temp_Index;           // 温度表索引值，实际温度需要-40
extern u8 WaterFlow;
extern u8 Temp_Error_Flag;  // 温度异常标志位
extern u8 WaterFlow_Error_Flag;  // 水流异常标志位

void Receive_with_Panel(void);

void _Send_to_Mainboard(void);

#endif


