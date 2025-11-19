#ifndef __MODE_FUN_H__
#define __MODE_FUN_H__

extern u16 WaterFlow;    // 水流速率,单位:L/min
extern u8 Temp;         // 温度值,单位:℃
extern u8 Temp_Error_Flag;
extern u8 WaterFlow_Error_Flag;

void Run_Fun(void);

#endif
