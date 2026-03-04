#include "prj.h"


/* 共阴码 0~9，A~F，1代表数码管对应bit点亮，0熄灭 */
code const unsigned char num_table[] = 
{
   0x3f, 0x06, 0x5b, 0x4f, 0x66, 0x6d, 0x7d, 0x07, 0x7f, 0x6f,     // 0~9
   0x77, 0x7c, 0x39, 0x5e, 0x79, 0x71,     // A~F
   0x00, // 全灭 16
   0xff, // 全亮 17
};

Data_t LED_Data[8];


/**
 * @brief  将所有LED引脚设置为开漏高阻抗输入
 * @param  None
 * @retval None
 * @note   None
 * @warning 
 */
void LED_PIN_ALL_Input(void)
{
    LED_1_PIN_H();LED_1_SET_IN();           // 施密特触发输入,设置相应的端口数据SFR为1来禁止该引脚的输出驱动电路
    LED_2_PIN_H();LED_2_SET_IN();
    LED_3_PIN_H();LED_3_SET_IN();
    LED_4_PIN_H();LED_4_SET_IN();
    LED_5_PIN_H();LED_5_SET_IN();
    LED_6_PIN_H();LED_6_SET_IN();
    LED_7_PIN_H();LED_7_SET_IN();
}


uint8_t breathcnt = 0;
uint8_t dutycnt = 0;
uint8_t direct = 1;
/**
 * @brief  LED呼吸灯函数
 * @param  None
 * @retval None
 * @note   None
 * @warning 
 */
void LED_Breath(void)
{
    if(ui_index == UI_MAIN || ui_index == UI_DEVICE_ON || ui_index == UI_DEVICE_OFF) return;
    
    breathcnt++;
    if(breathcnt > 100)
    {
        breathcnt = 0;
        if(direct == 1)
        {
            dutycnt++;
        }
        else
        {
            dutycnt--;
        }
    }
    if(breathcnt < dutycnt) F5 = 1;
    else F5 = 0;

    if(dutycnt >= 100) direct = 0;
    else if(dutycnt <= 0) direct = 1;
}


/**
 * @brief  LED驱动函数
 * @param  None
 * @retval None
 * @note   在定时器中断中调用，50us调用一次
 * @warning 
 */
void LED_Drv(void)
{
    static uint8_t led_drv_step = 0;
    // static uint8_t cnt;

    // if(++cnt<2) return;             // 降低LED执行频率
    // cnt = 0;

    if(F_HEAT_CHK_R) return;        // 检测期间禁用LED

    /* 占空比设置 */
    if(F_CHARGE_BREATH) LED_Breath();

    LED_PIN_ALL_Input();            // 先将所有LED引脚设置为开漏高阻抗

    led_drv_step++;

    switch (led_drv_step)
    {
        case 1:
        {
            if(A1){LED_2_PIN_H();LED_2_SET_OUT();}
            if(B1){LED_3_PIN_H();LED_3_SET_OUT();}
            if(C1){LED_4_PIN_H();LED_4_SET_OUT();}
            if(D1){LED_5_PIN_H();LED_5_SET_OUT();}
            if(E1){LED_6_PIN_H();LED_6_SET_OUT();}
            if(F1){LED_7_PIN_H();LED_7_SET_OUT();}

            LED_1_PIN_L();LED_1_SET_HC();
        }
        break;
        case 2:
        {
            if(G1){LED_1_PIN_H();LED_1_SET_OUT();}
            if(A2){LED_3_PIN_H();LED_3_SET_OUT();}
            if(B2){LED_4_PIN_H();LED_4_SET_OUT();}
            if(C2){LED_5_PIN_H();LED_5_SET_OUT();}
            if(D2){LED_6_PIN_H();LED_6_SET_OUT();}
            if(E2){LED_7_PIN_H();LED_7_SET_OUT();}

            LED_2_PIN_L();LED_2_SET_HC();
        }
        break;
        case 3:
        {
            if(F2){LED_1_PIN_H();LED_1_SET_OUT();}
            if(G2){LED_2_PIN_H();LED_2_SET_OUT();}
            if(A3){LED_4_PIN_H();LED_4_SET_OUT();}
            if(B3){LED_5_PIN_H();LED_5_SET_OUT();}
            if(C3){LED_6_PIN_H();LED_6_SET_OUT();}
            if(D3){LED_7_PIN_H();LED_7_SET_OUT();}

            LED_3_PIN_L();LED_3_SET_HC();
        }
        break;
        case 4:
        {
            if(E3){LED_1_PIN_H();LED_1_SET_OUT();}
            if(F3){LED_2_PIN_H();LED_2_SET_OUT();}
            if(G3){LED_3_PIN_H();LED_3_SET_OUT();}
            if(A4){LED_5_PIN_H();LED_5_SET_OUT();}
            if(B4){LED_6_PIN_H();LED_6_SET_OUT();}
            if(C4){LED_7_PIN_H();LED_7_SET_OUT();}

            LED_4_PIN_L();LED_4_SET_HC();
        }
        break;
        case 5:
        {
            if(D4){LED_1_PIN_H();LED_1_SET_OUT();}
            if(E4){LED_2_PIN_H();LED_2_SET_OUT();}
            if(F4){LED_3_PIN_H();LED_3_SET_OUT();}
            if(G4){LED_4_PIN_H();LED_4_SET_OUT();}
            if(A5){LED_6_PIN_H();LED_6_SET_OUT();}
            if(B5){LED_7_PIN_H();LED_7_SET_OUT();}

            LED_5_PIN_L();LED_5_SET_HC();
        }
        break;
        case 6:
        {
            if(C5){LED_1_PIN_H();LED_1_SET_OUT();}
            if(D5){LED_2_PIN_H();LED_2_SET_OUT();}
            if(E5){LED_3_PIN_H();LED_3_SET_OUT();}
            if(G5){LED_5_PIN_H();LED_5_SET_OUT();}
            if(A6){LED_7_PIN_H();LED_7_SET_OUT();}

            LED_6_PIN_L();LED_6_SET_HC();
        }
        break;
        case 7:
        {
            if(B6){LED_1_PIN_H();LED_1_SET_OUT();}

            LED_7_PIN_L();LED_7_SET_HC();
        }
        break;
        case 8:
        {
            if(F5){LED_4_PIN_H();LED_4_SET_OUT();}

            LED_6_PIN_L();LED_6_SET_HC();
            led_drv_step=0;//注意最后一段之后置0
        }
        break;
        default:
            led_drv_step = 0;
        break;
    }
}



void LED_All_Set(uint8_t disbuff)
{
    uint8_t i;
    for(i=0;i<8;i++)
    {
        LED_Data[i].data1 = disbuff;
    }
}


void Dig_GeWei(uint8_t data1)
{
    uint8_t i;
    i = data1;
    i = num_table[i];
    
    LED_Data[_2].data1 = i;
}


void Dig_ShiWei(uint8_t data1)
{
    uint8_t i;
    i = data1;
    i = num_table[i];
   
    LED_Data[_1].data1 = i;
}


void Dig_BaiWei(uint8_t data1)
{
    if(0)               // 百位根据电量是否满判断显示
    {
        LED_POINT(_A,_6) = 1;
        LED_POINT(_B,_6) = 1;  
    }
    else
    {
        LED_POINT(_A,_6) = 0;
        LED_POINT(_B,_6) = 0;
    }
}


void Dig_Number(uint8_t data1)
{
    uint8_t i;
    i = data1;
    if(i >= 100)
    {
        LED_POINT(_A,_6) = 1;
        LED_POINT(_B,_6) = 1;
        Dig_ShiWei(0);
        Dig_GeWei(0);  
    }
    else
    {
        LED_POINT(_A,_6) = 0;
        LED_POINT(_B,_6) = 0;
        Dig_ShiWei(i/10);
        Dig_GeWei(i%10);  
    }
}



void Dig_All(uint8_t x)
{
    LED_POINT(_A,_1)=x;LED_POINT(_B,_1)=x;LED_POINT(_C,_1)=x;LED_POINT(_D,_1)=x;LED_POINT(_E,_1)=x;LED_POINT(_F,_1)=x;LED_POINT(_G,_1)=x;
    LED_POINT(_A,_2)=x;LED_POINT(_B,_2)=x;LED_POINT(_C,_2)=x;LED_POINT(_D,_2)=x;LED_POINT(_E,_2)=x;LED_POINT(_F,_2)=x;LED_POINT(_G,_2)=x;
    LED_POINT(_A,_6)=x;LED_POINT(_B,_6)=x;
}

