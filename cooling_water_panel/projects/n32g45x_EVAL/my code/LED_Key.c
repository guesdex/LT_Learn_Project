#include "n32g45x.h"
#include "LED_Key.h"
#include "USART.h"
#include "TM1629A.h"
#include "Timer.h"
#include "delay.h"
#include "Buzzer.h"
#include "WBR3.h"
#include "_Communicate_with_Mainboard.h"

u8 LED_onoff = 0;

u8 Unlock_flag = 0;
u8 Start_flag = 0;
// u8 Temp_Show_flag = 0;            // 温度显示标志位 0：不显示 1：显示
// u8 Water_Show_flag = 0;          // 水流量显示标志位 0：不显示 1：显示
u8 Heat_Cool_flag = 0;              // 制热/制冷状态标志位 0：制冷 1：制热

u8 Wifi_flag = 0;               // wifi状态标志位 0：不开启 1：开启
u8 Ozone_flag = 0;              // 臭氧状态标志位 0：不开启 1：开启
u8 Water_pump_flag = 0;         // 水泵状态标志位 0：不开启 1：开启
u8 Temp_UpDown_flag = 0;        // 温度设置标志位 0：降低 1：升高


LED_Continuous_Func g_current_func = FUNC_NONE; 
char Temp_Set = 20;
u8 Water_Set = 0;

KEY_Info Key_get(void)              // 获取按键信息函数，根据接收的按键数据，返回按键值和按键状态
{
    KEY_Info key_info = {0, 0};
    if(USART2_rec_flag == 1)
    {
		USART2_rec_flag = 0;
        if(USART2_rec[0] == 0xaa && USART2_rec[1] == 0x55)
        {
            if(USART2_ZiJie_cnt_temp == 8)
            {
                // USART_SendData(USART2,UART2_rec[7]);
                // 同时读取两个字节，存入结构体
                key_info.key_status = USART2_rec[6];  // 原Key_get_satus()的返回值
                key_info.key_data   = USART2_rec[7];  // 原Key_get()的返回值
            }
        }
    }
    return key_info;                // 没有按键信息返回0
}


void LED_WaterLight(void)               // 流水灯函数，实现LED流水效果
{
    static u8 i = 0;
    if(i <= 13)
    {   switch (i)
        {
            case 0: area0(1); break;
            case 1: area1(1); break;
            case 2: area2(1); break;
            case 3: area3(1); break;
            case 4: area4(1); break;
            case 5: area5(1); break;
            case 6: area6(8); break;
            case 7: area7(8); break;
            case 8: area8(1); break;
            case 9: area9(8); break;
            case 10: area10(1); break;
            case 11: area11(8); break;
            case 12: area12(8); break;
            case 13: area13(1); break;
            default: break;
        }
        // USART_SendData(USART2, i);
        if(delay_ms > 500)
        {
            delay_ms = 0;
            switch (i)
            {
                case 0: area0(0); break;
                case 1: area1(0); break;
                case 2: area2(0); break;
                case 3: area3(0); break;
                case 4: area4(0); break;
                case 5: area5(0); break;
                case 6: area6(16); break;
                case 7: area7(16); break;
                case 8: area8(0); break;
                case 9: area9(16); break;
                case 10: area10(0); break;
                case 11: area11(16); break;
                case 12: area12(16); break;
                case 13: area13(0); break;
                default: break;
            }
            i++;  
        }
    }
    if(i > 13) i = 0;
}

void LED_Breath_Single(void)            // 单区域呼吸灯函数，实现单区域LED呼吸效果
{
    // 静态变量：保持呼吸状态（亮度等级、渐变方向、更新间隔）
    static u8 brightness = 0;  // 亮度等级（0=最暗，10=最亮，等级越多渐变越平滑）
    static u8 dir = 1;         // 渐变方向（1=渐亮，0=渐暗）
    static u16 update_interval = 20;  // 亮度更新间隔（ms，值越小渐变越流畅）
    static u16 last_update = 0;       // 上次亮度更新时间（记录delay_ms值）

    // 1. 检查是否到达亮度更新时间（避免频繁计算）
    if (delay_ms - last_update >= update_interval)
    {
        last_update = delay_ms;  // 更新上次更新时间

        // 2. 调整亮度等级与渐变方向
        if (dir == 1)  // 渐亮过程：亮度递增到最大值后切换方向
        {
            brightness++;
            if (brightness >= 10)  // 达到最亮（等级10），切换为渐暗
            {
                brightness = 10;
                dir = 0;
            }
        }
        else  // 渐暗过程：亮度递减到最小值后切换方向
        {
            brightness--;
            if (brightness <= 0)  // 达到最暗（等级0），切换为渐亮
            {
                brightness = 0;
                dir = 1;
            }
        }
    }

    // 3. 软件模拟PWM：按当前亮度控制LED亮灭（总周期=20ms，匹配人眼视觉暂留）
    // 亮时间 = 亮度等级 * 2ms，灭时间 = (10-亮度等级) * 2ms
    if (delay_ms % 20 < (brightness * 2))
    {
        area0(1);  // LED点亮
    }
    else
    {
        area0(0);  // LED熄灭
    }
}

void LED_Breath_Multi(void)                 // 多区域呼吸灯函数，实现多区域LED呼吸效果
{
    static u8 brightness = 0;  
    static u8 dir = 1;         
    static u16 update_interval = 20;  
    static u16 last_update = 0;

    // 亮度等级更新逻辑（同单区域）
    if (delay_ms - last_update >= update_interval)
    {
        last_update = delay_ms;
        // 2. 调整亮度等级与渐变方向
        if (dir == 1)  // 渐亮过程：亮度递增到最大值后切换方向
        {
            brightness++;
            if (brightness >= 10)  // 达到最亮（等级10），切换为渐暗
            {
                brightness = 10;
                dir = 0;
            }
        }
        else  // 渐暗过程：亮度递减到最小值后切换方向
        {
            brightness--;
            if (brightness <= 0)  // 达到最暗（等级0），切换为渐亮
            {
                brightness = 0;
                dir = 1;
            }
        }
    }

    // 多区域同步控制
    if (delay_ms % 20 < (brightness * 2))
    {
        area6(8);
        area7(8);
        area9(8);
        area12(8);
    }
    else
    {
        area6(16);
        area7(16);
        area9(16);
        area12(16);
    }
}

void LED_Clear(void)                // 清除函数，将所有LED设置为灭状态，同时清除当前功能
{
		area0(0);
		area1(0);
		area2(0);
		area3(0);
		area4(0);
		area5(0);
		area6(16);
		area7(16);
		area8(0);
		area9(16);
		area10(0);
		area11(16);
		area12(16);
		area13(0);
    g_current_func = FUNC_NONE;
}

void Unlock_Show()                   // 解锁/上锁显示函数，实现解锁/上锁显示
{
    if(Unlock_flag == 0)
    {
        area5(1);
    }
    else
    {
        area5(0);
    }
}

void LED_Temp_Show(void)            // 温度显示函数，实现温度显示
{
    char Temp;
    Temp = Temp_Index - 40;
    if(Unlock_flag == 0 || Start_flag == 0) return;
    if(Temp_Set_Show_Time < 3000)
    {
        area6(Temp_Set/10);
        area7(Temp_Set%10);
        area8(1);
        area9(12);
    }
    else if(Temp_Set_Show_Time > 3000)
    {
        if(Temp_Error_Flag == 0)
        {
            if(Temp >= 0 && Temp <= 99)
            {
                area6((Temp)/10);
                area7((Temp)%10);
            }
            else
            {
                area6(14);
                area7(3);
            }
            area8(1);
            area9(12);
        }
        else
        {
            area6(14);
            area7(1);
            area8(1);
            area9(12);
        }
    }
}

void LED_Water_Show(void)            // 水流量显示函数，实现水流量显示
{
    if(Unlock_flag == 0 || Start_flag == 0) return;
    if(Water_Set_Show_Time < 3000)
    {
        area11(Water_Set/10);
        area12(Water_Set%10);
        area10(1);
        area13(1);
    }
    else if(Water_Set_Show_Time > 3000)
    {
        if(WaterFlow_Error_Flag == 0)
        {
            area11(WaterFlow/10);
            area12(WaterFlow%10);
            area10(1);
            area13(1);
        }
        else
        {
            area11(14);
            area12(2);
            area10(1);
            area13(1);
        }
    }
}

void Start_Show()                    // 启动/停止函数，实现启动/停止功能
{
    if(Unlock_flag == 0) return;
    if(Start_flag == 1)
    {
        area0(1);
        LED_Temp_Show();
        LED_Water_Show();
    }
}

void LED_Heat_Cool_Show(void)            // 制热/制冷显示函数，实现制热/制冷显示
{
    if(Start_flag == 0 || Unlock_flag == 0) return;
    if(Heat_Cool_flag == 0)
    {
        area0(1);
        area1(0);
    }
    else
    {
        area0(0);
        area1(1);
    }
}

void LED_Wifi_Show(void)            // wifi显示函数，实现wifi显示
{
    if(Unlock_flag == 0 || Start_flag == 0) return;
    if(Wifi_flag == 1)
    {
        WiFi_Status_Show();
        // WiFi_LED_Blink(500);
    }
}

void LED_Ozne_Show(void)            // 臭氧显示函数
{
    if(Unlock_flag == 0 || Start_flag == 0) return;
    if(Ozone_flag == 1)
    {
        area3(1);
    }
}

void LED_Water_Pump_Show(void)            // 水泵显示函数
{
    if(Unlock_flag == 0 || Start_flag == 0) return;
    if(Water_pump_flag == 1)
    {
        area4(1);
    }
}

void LED_Show_Update(void)          
{
    LED_Clear();
    Unlock_Show();
    Start_Show();
    LED_Heat_Cool_Show();
    LED_Wifi_Show();
    LED_Ozne_Show();
    LED_Water_Pump_Show();
}


void Temp_Set_Fun(void)            // 温度设置函数，实现温度设置
{
    if(Unlock_flag == 0 || Start_flag == 0) return;
    if(Temp_UpDown_flag == 0)
    {
        if(Temp_Set <= 3) Temp_Set = 3;
        else Temp_Set--;
    }
    else
    {
        if(Temp_Set >= 42) Temp_Set = 42;
        else Temp_Set++;
    }
}

void Start_Fun()                    // 启动/停止函数，实现启动/停止功能
{
    if(Unlock_flag == 0) return;
    Start_flag = !Start_flag;
}

void Heat_Cool_Fun()                    // 制热/制冷函数，实现制热/制冷功能
{
    if(Unlock_flag == 0 || Start_flag == 0) return;
    Heat_Cool_flag = !Heat_Cool_flag;
}

void Ozone_Fun()                    // 臭氧函数，实现臭氧功能
{
    if(Unlock_flag == 0 || Start_flag == 0) return;
    Ozone_flag = !Ozone_flag;
}

void Water_Pump_Fun()                    // 水泵函数，实现水泵功能
{
    if(Unlock_flag == 0 || Start_flag == 0) return;
    Water_pump_flag = !Water_pump_flag;
}

void Wifi_Fun()                    // wifi函数，实现wifi功能
{
    if(Unlock_flag == 0 || Start_flag == 0) return;
    Wifi_flag = !Wifi_flag;
}

void Key_Fun(u8 key_value, u8 key_status)
{
    switch(key_value)                 // 按键功能选择函数，根据按键值执行不同功能
    {
        case 1: Start_Fun(); all_data_update();_Send_to_Mainboard(); break;            // 每次进入按键，先清除所有LED
        case 2: Heat_Cool_Fun(); all_data_update();_Send_to_Mainboard(); break;
        case 3: Unlock_flag = !Unlock_flag; all_data_update(); break;   // 解锁/上锁
        case 4: Ozone_Fun(); all_data_update();_Send_to_Mainboard(); break;
        case 5: Water_Pump_Fun(); all_data_update();_Send_to_Mainboard(); break;

        case 6: Temp_UpDown_flag = 0;Temp_Set_Show_Time = 0;Temp_Set_Fun();
        all_data_update();_Send_to_Mainboard(); break;            // 温度设置，并且每次设置后上传app和主板
        
        case 7: if(key_status == 1) mcu_reset_wifi();      // 长按wifi重置       
                                else if(key_status == 0) Wifi_Fun(); all_data_update(); break;

        case 8: Temp_UpDown_flag = 1;Temp_Set_Show_Time = 0;Temp_Set_Fun();
        all_data_update();_Send_to_Mainboard(); break;            // 温度设置，并且每次设置后上传app  

        default: break;
    }
    LED_Show_Update();
}
