#ifndef __NTC_H__
#define __NTC_H__

// 定义外盘管端口和引脚
#define OuterCoil_Port                    GPIOA
#define OuterCoil_Pin                     GPIO_PIN_6

// 定义内盘端口和引脚
#define InnerDisk_Port                    GPIOA
#define InnerDisk_Pin                     GPIO_PIN_5

// 定义出水管端口和引脚
#define ExhalentSiphon_Port               GPIOA
#define ExhalentSiphon_Pin                GPIO_PIN_4

// 定义环温NTC1端口和引脚
#define LoopTemp1_Port                    GPIOA
#define LoopTemp1_Pin                     GPIO_PIN_7

// 定义环温NTC2端口和引脚
#define LoopTemp2_Port                    GPIOA
#define LoopTemp2_Pin                     GPIO_PIN_1

// 定义流量计端口和引脚
#define FlowMeter_Port                    GPIOB
#define FlowMeter_Pin                     GPIO_PIN_0

// 定义压缩机AD端口和引脚
#define Compressor_AD_Port                GPIOB
#define Compressor_AD_Pin                 GPIO_PIN_1

extern u16 ADC1_Value[2];
extern u16 ADC2_Value[4];



void NTC_Init(void);

#endif