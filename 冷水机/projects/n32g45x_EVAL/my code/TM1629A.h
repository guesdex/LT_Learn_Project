#ifndef __TM1629A_H
#define __TM1629A_H

 #define LED_EN(x) GPIO_WriteBit(GPIOB, GPIO_PIN_5, (Bit_OperateType)(x))
 #define LED_W_DIO(x) GPIO_WriteBit(GPIOB, GPIO_PIN_4, (Bit_OperateType)(x))
 #define LED_W_CLK(x) GPIO_WriteBit(GPIOB, GPIO_PIN_3, (Bit_OperateType)(x))
 #define LED_W_STB(x) GPIO_WriteBit(GPIOA, GPIO_PIN_15, (Bit_OperateType)(x))

// #define LED_EN(x) if(x)GPIO_UP(GPIOB,GPIO_PIN_5);else GPIO_DOWN(GPIOB,GPIO_PIN_5) 
// #define LED_W_STB(x) if(x)GPIO_UP(GPIOA,GPIO_PIN_15);else GPIO_DOWN(GPIOA,GPIO_PIN_15) 
// #define LED_W_CLK(x) if(x)GPIO_UP(GPIOB,GPIO_PIN_3);else GPIO_DOWN(GPIOB,GPIO_PIN_3) 
// #define LED_W_DIO(x) if(x)GPIO_UP(GPIOB,GPIO_PIN_4);else GPIO_DOWN(GPIOB,GPIO_PIN_4) 


extern u8 LED_buff[16];

void TM1629A_GPIO_Init(void);
// void GPIOA_init(void);
// void GPIOB_init(void);
void TM1629A_SPI_Drive(u8 byte);
void TM1629A_Init(u8 ff);
void TM1629A_Send_All_Data(void);
void area0(u8 dd);
void area1(u8 dd);
void area2(u8 dd);
void area3(u8 dd);
void area4(u8 dd);
void area5(u8 dd);
void area6(u8 dd);
void area7(u8 dd);
void area8(u8 dd);
void area9(u8 dd);
void area10(u8 dd);
void area11(u8 dd);
void area12(u8 dd);
void area13(u8 dd);

#endif
