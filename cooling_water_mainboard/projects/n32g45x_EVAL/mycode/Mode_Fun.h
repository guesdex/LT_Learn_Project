#ifndef __MODE_FUN_H__
#define __MODE_FUN_H__



#define WATERPUMP_RUNTIME_L 600 // 水泵运行L分钟要乘的时间，单位：100ms

typedef enum 
{
    COOL_MODE = 0,
	HEAT_MODE,
	DEFOREST_MODE,
}Mode_Event;

typedef struct 
{
	u8 Step_flag;
	u16 Step_time;
	u16 Run_time;
}SystemSatus_t;


extern SystemSatus_t Standby;
extern SystemSatus_t Heat;
extern SystemSatus_t Cool;
extern SystemSatus_t Deforest;

extern Mode_Event Mode_Status;


void Start_Run(void);

#endif
