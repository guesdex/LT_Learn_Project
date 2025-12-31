#include "n32g430.h"
#include "bsp_timer.h"
#include "battery_detect.h"
#include "sq52201_iic.h"
#include "led.h"
#include "calibrate.h"


#define Current_LSB             15          // I_max / 2^15 = 500 / 32768 = 15mA/LSB
#define R_SHUNT                 100         // 100µΩ = 100 * 10^-6 Ω
#define Shunt_LSB               25          // 2.5µV/LSB = 25 * 10^-7 V
#define Calibration_Reg         0x0A00       // 校准寄存器 2560 = 2048 * 2.5µV/LSB / 20mA / 100µΩ = 2560
#define SOC_MAX                 110         // 最大电量百分比,这样设置是为了让电量百分比超过100%，补偿整数运算的精度，避免SOC达不到100%，同时防止SOC在100%和99%反复跳变

__IO u8 SQ52201_Init_ok = 0;

__IO u8 shunt_dir_cnt1=0;//电流方向延时判断
__IO u8 shunt_dir_cnt2=0;


__IO u8 SOC = 0;             // 电量百分比
__IO u32 Nominal_Capacity_mC = 3600;          // 额定容量,3600mC
__IO u32 Remaining_Capacity_mC = 0;          // 剩余容量
__IO u32 Consumed_Capacity_mC = 0;          // 已用容量
__IO u16 Current;        // mA
__IO u16 Voltage;        // mV
__IO u16 Shunt_Voltage;        // mV
__IO u8 Shunt_Dir;       // 电流方向,0:无电流,1:正向充电,2:反向放电
__IO u32 Charge_mA;      // 充电电量,毫安时计算
__IO u32 Charge_mA_cnt;
__IO u32 Discharge_mA;      // 放电电量,毫安时计算
__IO u32 Discharge_mA_cnt;
__IO u32 Current_mA_temp;
__IO u32 Cycle_mC = 0;          // 循环容量,用来记录一次放电的容量
__IO u16 Cycle = 0;             // 循环次数,用来记录放电的次数

// 485通信
__IO u16 Status_Query[60] = {0};
__IO u8 SOC_485 = 0;
__IO u32 Current_485 = 0;
__IO u32 Voltage_485 = 0;
__IO u32 Nominal_Capacity_AH_485 = 0;
__IO u32 Remaining_Capacity_AH_485 = 0;

// 版本号
__IO u8 Version[3]={0x00,0x00,0x02};



void sq52201_init(void)
{
    u16 data;
    sq52201_iic_init();
    sq52201_write_reg(0x00, 0x46b7);        // 配置设置寄存器,根据手册配置采样率等
    sq52201_write_reg(0x05, Calibration_Reg);       // 配置校准寄存器
    data = sq52201_read_reg(0x00);

    if(data == 0x46b7)
    {
        SQ52201_Init_ok = 1;
    }
}



/**
 * @brief   管理充电和放电的电量,并更新SOC
 * @param   None
 * @retval  None
 * @note    10ms检测一次电流，累计10次取平均，再转换为mC库伦，注意此时已经经过了100ms
 * @warning 
 */
void Electric_Manage(void)
{
    if(Shunt_Dir == 1)
    {
        Charge_mA += Current;
        Charge_mA_cnt++;
        if(Charge_mA_cnt > 9)
        {
            Charge_mA_cnt = 0;
            Charge_mA /= 10;                    // 充电电量,毫安时计算,10ms一次，计十次取平均
            Current_mA_temp = Charge_mA;
            Consumed_Capacity_mC = Consumed_Capacity_mC > Charge_mA/10 ? (Consumed_Capacity_mC - Charge_mA/10) : 0;
            Charge_mA = 0;
            if(Voltage >= 10000)
            {
                SOC = (Nominal_Capacity_mC - Consumed_Capacity_mC) * SOC_MAX / Nominal_Capacity_mC;
            }
        }
    }
    else if(Shunt_Dir == 2)
    {
        Discharge_mA += Current;
        Discharge_mA_cnt++;
        if(Discharge_mA_cnt > 9)
        {
            Discharge_mA_cnt = 0;
            Discharge_mA /= 10;                    // 放电电量,毫安时计算,10ms一次，计十次取平均
            Current_mA_temp = Discharge_mA;

            Cycle_mC += Discharge_mA/10;
            if(Cycle_mC >= Nominal_Capacity_mC)
            {
                Cycle_mC = 0;
                Cycle++;
            }

            // 容量(mC)= 电流(mA)×时间(s),本来电流需要乘以0.001s才能转换为mC库伦，但当进行到这一步时已经过去了100ms，所以计算只用除以10
            Consumed_Capacity_mC = Consumed_Capacity_mC + Discharge_mA/10;
            Discharge_mA = 0;

            if(Nominal_Capacity_mC > 655350u * 3600u)         // 限制额定容量
            {
                Nominal_Capacity_mC = 655350u * 3600u;
            }
            if(Consumed_Capacity_mC > 655350u * 3600u)
            {
                Consumed_Capacity_mC = 655350u * 3600u;
            }

            if(Voltage >= 11000)
            {
                SOC = (Nominal_Capacity_mC - Consumed_Capacity_mC) * SOC_MAX / Nominal_Capacity_mC;
            }
        }
    }
    else if(Shunt_Dir == 0)         // 无电流
    {
        Current_mA_temp = 0;
        if(Voltage >= 11000)
        {
            SOC = (Nominal_Capacity_mC - Consumed_Capacity_mC) * SOC_MAX / Nominal_Capacity_mC;
        }
    }
}



void _485_Data_Update(void)
{
    Voltage_485 = Voltage/10;
    Current_485 = Current_mA_temp/10;
    if(Shunt_Dir == 2)
    {
        Current_485 = 0xffff - Current_485;
    }
    if(Nominal_Capacity_mC >= Consumed_Capacity_mC)
    {
        Remaining_Capacity_mC = Nominal_Capacity_mC - Consumed_Capacity_mC;
    }
    else
    {
        Remaining_Capacity_mC = 0;
    }
    Remaining_Capacity_AH_485 = Remaining_Capacity_mC / 3600 / 10;
    Nominal_Capacity_AH_485 = Nominal_Capacity_mC / 3600 / 10;

    if(SOC > 100)
    {
        SOC_485 = 100;
    }
    else
    {
        SOC_485 = SOC;
    }

    Status_Query[21] = SOC_485;
    Status_Query[22] = Voltage_485;
    Status_Query[23] = Current_485;
    // Status_Query[24] = Temperature_485;              // 温度
    Status_Query[26] = Remaining_Capacity_AH_485;
    Status_Query[27] = Nominal_Capacity_AH_485;
    Status_Query[30] = Cycle;
    // 版本号
    Status_Query[34] = Version[0];
    Status_Query[35] = Version[1];
    Status_Query[36] = Version[2];
}


void Current_Detection(void)
{
    u16 current_reg;
    u16 shunt_reg;
    u16 voltage_reg;

    if(SQ52201_Init_ok == 0)
    {
        return;
    }
    if(CV_Detection_time > 9)           // 检测时间间隔10ms
    {
        current_reg = sq52201_read_reg(0x04);           // 读取电流寄存器
        shunt_reg = sq52201_read_reg(0x01);           // 读取分流电压寄存器
        voltage_reg = sq52201_read_reg(0x02);           // 读取电压寄存器
        Current = current_reg * Current_LSB;            // 电流, 未校准
        Voltage = voltage_reg * 1.25 + 290;             // 总电压,通过分压电阻和二极管压降计算

        /* 检测充电方向、电流校准 */
        if(shunt_reg >= 0x8000)
        {
            if(shunt_dir_cnt1 < 100)
            {
                shunt_dir_cnt1++;
            }
            shunt_dir_cnt2 = 0;
            if(shunt_dir_cnt1 > 9)          // 时间间隔100ms
            {
                Shunt_Dir = 1;          // 正向充电
                shunt_dir_cnt1 = 0;
                if(1)
                Current = (Current - s_zero_calibrate.zero_data1) * s_zero_calibrate.zero_k;        
            }
        }
        else if(shunt_reg < 0x8000)
        {
            if(shunt_dir_cnt2 < 100)
            {
                shunt_dir_cnt2++;
            }
            shunt_dir_cnt1 = 0;
            if(shunt_dir_cnt2 > 9)      // 时间间隔100ms
            {
                Shunt_Dir = 2;          // 反向放电
                shunt_dir_cnt2 = 0;
                Current = (Current - s_zero_calibrate.zero_data0) * s_zero_calibrate.zero_k;
            }   
        }

        /* 检测有无电流并LED显示 */
        if(Current < 60)        // 无电流
        {
            Shunt_Dir = 0;
            led_blue_status = LED_OFF;
        }
        else if(Current >= 60)
        {
            if(Shunt_Dir == 1)
            {
                led_blue_status = LED_BLINK;
            }
            else if(Shunt_Dir == 2)
            {
                led_blue_status = LED_ON;
            }
        }

        Electric_Manage();

        _485_Data_Update();
    }
}





