#ifndef __WATERFLOW_H__
#define __WATERFLOW_H_

// 定义流量计端口和引脚
#define FlowMeter_Port                    GPIOB
#define FlowMeter_Pin                     GPIO_PIN_0



typedef struct
{
    u8 Run_flag;	// 水泵运行状态，0:停止，1:运行
	u8 Error;       // 水流异常状态，0:正常，1:异常
    u8 Cnt;         // 异常计数时间
    u8 Flow;        // 水流量
    u16 Runtime;    // 在待机状态下，水泵的运行时间
    u16 Status_L;   // 水泵状态参数L标志，0：持续运行，L：运行L分钟，停止L分钟
}WaterFlow_t;

extern WaterFlow_t WaterFlow;


void WaterFlow_GPIO_Init(void);
void WaterFlow_Detect(void);
void WaterFlow_get(void);

#endif
