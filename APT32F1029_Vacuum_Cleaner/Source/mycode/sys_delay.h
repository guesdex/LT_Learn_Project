#ifndef __SYS_DELAY_H__
#define __SYS_DELAY_H__



#define CORECLK 48000000                // CORECLK时钟频率
#define DELAY_MAX_MS 50                 // 最大延时时间50毫秒



void systick_delay_us(unsigned int nus);
void systick_delay_ms(unsigned int nms);
void systick_delay_s(unsigned int ns);

#endif

