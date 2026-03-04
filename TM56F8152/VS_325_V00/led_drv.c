#include "prj.h"


/* 共阴码 0~9，A~F，1代表数码管对应bit点亮，0熄灭 */
const unsigned char num_table[] = 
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
}


uint8_t breathcnt = 0;
uint8_t dutycnt = 0;
uint8_t direct = 1;
// /**
//  * @brief  LED呼吸灯函数
//  * @param  None
//  * @retval None
//  * @note   None
//  * @warning 
//  */
// void LED_Breath(void)
// {
//     breathcnt++;
//     if(breathcnt > 100)
//     {
//         breathcnt = 0;
//         if(direct == 1)
//         {
//             dutycnt++;
//         }
//         else
//         {
//             dutycnt--;
//         }
//     }
//     if(breathcnt < dutycnt) F5 = 1;
//     else F5 = 0;

//     if(dutycnt >= 100) direct = 0;
//     else if(dutycnt <= 0) direct = 1;
// }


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
    static uint8_t cnt;

    if(++cnt<2) return;             // 降低LED执行频率
    cnt = 0;

    if(F_HEAT_CHK_R) return;        // 检测期间禁用LED

    // /* 占空比设置 */
    // if(F_CHARGE_BREATH) LED_Breath();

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

            LED_1_PIN_L();LED_1_SET_OUT();
        }
        break;
        case 2:
        {
            if(A2){LED_1_PIN_H();LED_1_SET_OUT();}
            if(B2){LED_3_PIN_H();LED_3_SET_OUT();}
            if(C2){LED_4_PIN_H();LED_4_SET_OUT();}
            if(D2){LED_5_PIN_H();LED_5_SET_OUT();}
            if(E2){LED_6_PIN_H();LED_6_SET_OUT();}

            LED_2_PIN_L();LED_2_SET_OUT();
        }
        break;
        case 3:
        {
            if(A3){LED_1_PIN_H();LED_1_SET_OUT();}
            if(B3){LED_2_PIN_H();LED_2_SET_OUT();}
            if(C3){LED_4_PIN_H();LED_4_SET_OUT();}
            if(D3){LED_5_PIN_H();LED_5_SET_OUT();}
            if(E3){LED_6_PIN_H();LED_6_SET_OUT();}

            LED_3_PIN_L();LED_3_SET_OUT();
        }
        break;
        case 4:
        {
            if(A4){LED_1_PIN_H();LED_1_SET_OUT();}
            if(B4){LED_2_PIN_H();LED_2_SET_OUT();}
            if(C4){LED_3_PIN_H();LED_3_SET_OUT();}
            if(D4){LED_5_PIN_H();LED_5_SET_OUT();}
            if(E4){LED_6_PIN_H();LED_6_SET_OUT();}

            LED_4_PIN_L();LED_4_SET_OUT();
        }
        break;
        case 5:
        {
            if(A5){LED_1_PIN_H();LED_1_SET_OUT();}
            if(B5){LED_2_PIN_H();LED_2_SET_OUT();}
            if(C5){LED_3_PIN_H();LED_3_SET_OUT();}
            if(D5){LED_4_PIN_H();LED_4_SET_OUT();}
            if(E5){LED_6_PIN_H();LED_6_SET_OUT();}

            LED_5_PIN_L();LED_5_SET_OUT();
        }
        break;
        case 6:
        {
            if(A6){LED_1_PIN_H();LED_1_SET_OUT();}
            if(B6){LED_2_PIN_H();LED_2_SET_OUT();}
            if(C6){LED_3_PIN_H();LED_3_SET_OUT();}
            if(D6){LED_4_PIN_H();LED_4_SET_OUT();}
            if(E6){LED_5_PIN_H();LED_5_SET_OUT();}

            LED_6_PIN_L();LED_6_SET_OUT();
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



