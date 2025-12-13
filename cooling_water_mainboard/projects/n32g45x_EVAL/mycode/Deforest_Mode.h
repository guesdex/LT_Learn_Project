#ifndef __DEFORREST_MODE_H__
#define __DEFORREST_MODE_H__



/******* 化霜模式进入条件 *********/
#define DEFOREST_OUTER_TEMP_MIN 14              // 小于等于该外环温度默认值进入化霜模式
#define DEFOREST_OUTERCOIL_TEMP_MIN (-3)		// 小于等于该外盘管温度默认值-3°C 进入化霜模式
// #define HOTMODE_RUN_ALLTIME_MIN	24000		// 制热模式运行总时间最少 40min 40*60*10 = 24000
#define HOTMODE_RUN_ALLTIME_MIN	3000	
#define DEFOREST_DIFFER_TEMP 5                  // 化霜模式(外环-外盘管温差)默认差值最少 5°C

/******* 化霜模式退出条件 *********/
#define DEFOREST_RUNTIME_MAX 6000               // 化霜模式最大运行时间默认值10min 10*60*10 = 6000
#define DEFOREST_OUTERCOIL_TEMP_MAX 12 			// 大于等于该外盘管温度默认值 12°C 退出化霜模式
#define DEFOREST_WATER_TEMP_MIN 2			    // 小于等于该出水温度默认值退出化霜模式



extern u16 Deforest_Outer_time;		            // 化霜模式外环时间3min 3*60*10 = 1800
extern u16 Deforest_OuterCoil_time;		        // 化霜模式外盘管时间3min 3*60*10 = 1800
extern u16 HotModeRun_Alltime;		            // 制热模式运行总时间40min 40*60*10 = 24000
extern u16 HotModeRun_time;		                // 制热模式连续时间5min 5*60*10 = 3000
extern u16 Deforest_differtemp_time;            // 化霜模式外环和外盘管温差时间30s 30*10 = 300



void Deforest_Detect(void);
void Deforest_Fun(void);



#endif
