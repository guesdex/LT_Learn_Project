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

// 定义压缩机AD端口和引脚
#define Compressor_AD_Port                GPIOB
#define Compressor_AD_Pin                 GPIO_PIN_1



typedef struct
{
	u8 Error;
	u16 Runtime;
    u8 Temp_Index;
}TempSensor_t;



extern u16 ADC1_Value[2];
extern u16 ADC2_Value[4];

extern const unsigned long _5K_DianZu[150];
extern const unsigned long _50K_DianZu[190];


extern TempSensor_t ExhalentSiphon;
extern TempSensor_t OuterCoil;
extern TempSensor_t InnerDisk;
extern TempSensor_t LoopTemp1;
extern TempSensor_t LoopTemp2;



void NTC_Init(void);
u8 Temp_get_fun(const unsigned long *temp_table, u16 table_size, u16 ref_resistance, u16 adc_value);
void Temp_get(void);

#endif


