#ifndef __RELAY_H__
#define __RELAY_H__


// 定义气阀端口和引脚
#define AirValve_Port                          GPIOA
#define AirValve_Pin                           GPIO_PIN_12

// 定义水泵端口和引脚
#define WaterPump_Port                         GPIOA
#define WaterPump_Pin                          GPIO_PIN_11

// 定义臭氧端口和引脚
#define Ozone_Port                             GPIOA
#define Ozone_Pin                              GPIO_PIN_10

// 定义四通阀端口和引脚
#define FourWayValve_Port                      GPIOA
#define FourWayValve_Pin                       GPIO_PIN_9

// 定义风机端口和引脚
#define Fan_Port                               GPIOA
#define Fan_Pin                                GPIO_PIN_8

// 定义压缩机端口和引脚
#define Compressor_Port                        GPIOB
#define Compressor_Pin                         GPIO_PIN_8


typedef struct
{
    u8 Run_flag;  // 运行标志位
    u32 Open_time; // 开启时间
    u32 Close_time; // 关闭时间
}Relay_t;

extern Relay_t Compressor;



void Relay_Init(void);
void AirValve_ON(void);
void AirValve_OFF(void);
void WaterPump_ON(void);
void WaterPump_OFF(void);
void Ozone_ON(void);
void Ozone_OFF(void);
void FourWayValve_ON(void);
void FourWayValve_OFF(void);
void Fan_ON(void);
void Fan_OFF(void);
void Compressor_ON(void);
void Compressor_OFF(void);

#endif
