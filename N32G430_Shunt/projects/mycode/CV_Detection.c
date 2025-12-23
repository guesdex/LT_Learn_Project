#include "n32g430.h"
#include "CV_Detection.h"
#include "My_IIC.h"


u8 SQ52201_Init_ok = 0;
u16 Current;
u16 Voltage;


void SQ52201_Init(void)
{
    u16 data;
    My_IIC_Init();
    SQ52201_Write_Reg(0x00, 0x46b7);
    data = SQ52201_Read_Reg(0x00);
    if(data == 0x46b7)
    {
        SQ52201_Init_ok = 1;
    }
}


#define Current_LSB             15          // I_max / 2^15 = 500 / 32768 = 15mA/LSB
#define R_SHUNT                 100         // 100µΩ = 100 * 10^-6 Ω
#define Shunt_LSB               25          // 2.5µV/LSB = 25 * 10^-7 V
#define Calibration_Reg         0X0D55       // 校准寄存器 3413 = 2048 * 2.5µV/LSB / 15mA / 100µΩ = 3413


void Current_Detection(void)
{
    u16 Current_Reg;
    u16 Current;
    if(SQ52201_Init_ok == 0)
    {
        return;
    }
    SQ52201_Write_Reg(0x05, Calibration_Reg);
    Current_Reg = SQ52201_Read_Reg(0x04);
    if(Current_Reg >= 0x8000)
    {
        Current = (Current_Reg - 0x8000) * Current_LSB;
    }
    else
    {
        Current = Current_Reg * Current_LSB;
    }
}





