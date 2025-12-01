#ifndef __WATERFLOW_H__
#define __WATERFLOW_H_

// 定义流量计端口和引脚
#define FlowMeter_Port                    GPIOB
#define FlowMeter_Pin                     GPIO_PIN_0

extern u16 WaterFlow;    // 水流速率,单位:L/min

void WaterFlow_GPIO_Init(void);
void WaterFlow_Detect(void);

#endif
