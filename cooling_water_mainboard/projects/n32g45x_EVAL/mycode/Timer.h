#ifndef __TIMER_H
#define __TIMER_H

extern u32 usart2_rec_time;
extern u32 delay_ms;
extern u8 buzzer_on_flag;
extern u32 Pulse_cnt_ms;
extern u32 Run_Time;
extern u32 Buzzer_time;
extern u32 CompressorClose_time;     // 压缩机关闭时间，关闭压缩机后需等待180s再开启
extern u32 CompressorOpen_time;      // 压缩机开启时间，开启压缩机后需等待120s再关闭


void Timer6_Init(void);


#endif
