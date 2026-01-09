#include "main.h"
#include "display.h"





Data_t LED_Data[9];

/* 共阴码 0~9，A~F，1代表数码管对应bit点亮，0熄灭 */
const static unsigned char num_table[] = 
{
    0x3f, 0x06, 0x5b, 0x4f, 0x66, 0x6d, 0x7d, 0x07,
    0x7f, 0x6f, 0x77, 0x7c, 0x39, 0x5e, 0x79, 0x71, 0x00,
};



void LED_PIN_ALL_Input(void)
{
    GPIOA->MODER &= GPIOA_ALL_INPUT_MASK;
    GPIOB->MODER &= GPIOB_ALL_INPUT_MASK;
    GPIOC->MODER &= GPIOC_ALL_INPUT_MASK;
}



/**
 * @brief  LED驱动函数
 * @param  None
 * @retval None
 * @note   在定时器中断中调用，50us调用一次.对于某一LED灯，大约700us切换一次状态，可以设置占空比调节LED灯亮度
 * @warning 
 */
void LED_Drv(void)
{
    static uint8_t led_drv_step = 0;
    static uint8_t cnt;
    static uint8_t dutycnt;

    if(++cnt<3) return;             // 降低LED执行频率
    cnt = 0;

    LED_PIN_ALL_Input();            // 先将所有LED引脚设置为输入模式,确保高阻态

    led_drv_step++;

    switch (led_drv_step)
    {
        case 1:
        {
            if(++dutycnt >= DIS_DUTY_MAX) dutycnt = 0;          // 占空比计数器
            if(DIS_DUTY_188 > dutycnt)
            {
                if(LED_POINT(_A,_1)){LED_2_SET_OUT();LED_2_PIN_H();}
                if(LED_POINT(_B,_1)){LED_3_SET_OUT();LED_3_PIN_H();}
                if(LED_POINT(_C,_1)){LED_4_SET_OUT();LED_4_PIN_H();}
                if(LED_POINT(_D,_1)){LED_5_SET_OUT();LED_5_PIN_H();}
                if(LED_POINT(_E,_1)){LED_6_SET_OUT();LED_6_PIN_H();}
                if(LED_POINT(_F,_1)){LED_7_SET_OUT();LED_7_PIN_H();}

                LED_1_SET_OUT();LED_1_PIN_L();
            }
        }
        break;
        case 2:
        {
            if(DIS_DUTY_188 > dutycnt)
            {
                if(LED_POINT(_A,_2)){LED_1_SET_OUT();LED_1_PIN_L();}
                if(LED_POINT(_B,_2)){LED_3_SET_OUT();LED_3_PIN_L();}
                if(LED_POINT(_C,_2)){LED_4_SET_OUT();LED_4_PIN_L();}
                if(LED_POINT(_D,_2)){LED_5_SET_OUT();LED_5_PIN_L();}
                if(LED_POINT(_E,_2)){LED_6_SET_OUT();LED_6_PIN_L();}
                if(LED_POINT(_F,_2)){LED_7_SET_OUT();LED_7_PIN_L();}

                LED_2_SET_OUT();LED_2_PIN_L();
            }
        }
        break;
        case 3:
        {
            if(DIS_DUTY_188 > dutycnt)
            {
                if(LED_POINT(_B,_3)){LED_1_SET_OUT();LED_1_PIN_H();}
                if(LED_POINT(_C,_3)){LED_2_SET_OUT();LED_2_PIN_H();}
                if(LED_POINT(_D,_3)){LED_5_SET_OUT();LED_5_PIN_H();}
                if(LED_POINT(_E,_3)){LED_6_SET_OUT();LED_6_PIN_H();}
                if(LED_POINT(_F,_3)){LED_7_SET_OUT();LED_7_PIN_H();}

                LED_3_SET_OUT();LED_3_PIN_L();
            }
        }
        break;
        case 4:
        {
            if(DIS_DUTY_188 > dutycnt)
            {
                if(LED_POINT(_A,_4)){LED_1_SET_OUT();LED_1_PIN_H();}
            }
            if(LED_POINT(_B,_4)){LED_2_SET_OUT();LED_2_PIN_H();}
            if(LED_POINT(_C,_4)){LED_3_SET_OUT();LED_3_PIN_H();}
            if(LED_POINT(_D,_4)){LED_4_SET_OUT();LED_4_PIN_H();}
            if(LED_POINT(_E,_4)){LED_6_SET_OUT();LED_6_PIN_H();}
            if(LED_POINT(_F,_4)){LED_7_SET_OUT();LED_7_PIN_H();}

            LED_4_SET_OUT();LED_4_PIN_L();
        }
        break;
        case 5:
        {
            if(DIS_DUTY_BAT > dutycnt)
            {
                if(LED_POINT(_A,_5)){LED_1_SET_OUT();LED_1_PIN_H();}
                if(LED_POINT(_B,_5)){LED_2_SET_OUT();LED_2_PIN_H();}
                if(LED_POINT(_C,_5)){LED_3_SET_OUT();LED_3_PIN_H();}
                if(LED_POINT(_D,_5)){LED_4_SET_OUT();LED_4_PIN_H();}
                if(LED_POINT(_E,_5)){LED_6_SET_OUT();LED_6_PIN_H();}
                if(LED_POINT(_F,_5)){LED_7_SET_OUT();LED_7_PIN_H();}

                LED_5_SET_OUT();LED_5_PIN_L();
            }
        }
        break;
        case 6:
        {
            if(DIS_DUTY_BAT > dutycnt)
            {
                if(LED_POINT(_A,_6)){LED_1_SET_OUT();LED_1_PIN_H();}
                if(LED_POINT(_B,_6)){LED_2_SET_OUT();LED_2_PIN_H();}
                if(LED_POINT(_C,_6)){LED_3_SET_OUT();LED_3_PIN_H();}
                if(LED_POINT(_D,_6)){LED_4_SET_OUT();LED_4_PIN_H();}
                if(LED_POINT(_E,_6)){LED_5_SET_OUT();LED_5_PIN_H();}
                if(LED_POINT(_F,_6)){LED_7_SET_OUT();LED_7_PIN_H();}

                LED_6_SET_OUT();LED_6_PIN_L();
            }
        }
        break;
        case 7:
        {
            if(DIS_DUTY_BAT > dutycnt)
            {
                if(LED_POINT(_A,_7)){LED_1_SET_OUT();LED_1_PIN_H();}
                if(LED_POINT(_B,_7)){LED_2_SET_OUT();LED_2_PIN_H();}
                if(LED_POINT(_C,_7)){LED_3_SET_OUT();LED_3_PIN_H();}
                if(LED_POINT(_D,_7)){LED_4_SET_OUT();LED_4_PIN_H();}
                if(LED_POINT(_E,_7)){LED_5_SET_OUT();LED_5_PIN_H();}
                if(LED_POINT(_F,_7)){LED_6_SET_OUT();LED_6_PIN_H();}

                LED_7_SET_OUT();LED_7_PIN_L();
            }
        }
        break;
        default:    
            led_drv_step = 0;
        break;
    }
}



void Dis_All_Set(uint8_t disbuff)
{
    uint8_t i;
    for(i=0;i<9;i++)
    {
        LED_Data[i].data = disbuff;
    }
}



void Dis_Dig_GeWei(uint8_t data)
{
    uint8_t i;
    i = data;
    i = num_table[i];
    if(i&0x01){LED_POINT(_C,_2) = 1;}
    else{LED_POINT(_C,_2) = 0;}
    if(i&0x02){LED_POINT(_D,_2) = 1;}
    else{LED_POINT(_D,_2) = 0;}
    if(i&0x04){LED_POINT(_E,_2) = 1;}
    else{LED_POINT(_E,_2) = 0;}
    if(i&0x08){LED_POINT(_A,_3) = 1;}
    else{LED_POINT(_A,_3) = 0;}
    if(i&0x10){LED_POINT(_B,_3) = 1;}
    else{LED_POINT(_B,_3) = 0;}
    if(i&0x20){LED_POINT(_C,_3) = 1;}
    else{LED_POINT(_C,_3) = 0;}
    if(i&0x40){LED_POINT(_D,_3) = 1;}
    else{LED_POINT(_D,_3) = 0;}
}


void Dis_Dig_ShiWei(uint8_t data)
{
    uint8_t i;
    i = data;
    i = num_table[i];
    if(i&0x01){LED_POINT(_A,_1) = 1;}
    else{LED_POINT(_A,_1) = 0;}
    if(i&0x02){LED_POINT(_B,_1) = 1;}
    else{LED_POINT(_D,_2) = 0;}
    if(i&0x04){LED_POINT(_C,_1) = 1;}
    else{LED_POINT(_C,_1) = 0;}
    if(i&0x08){LED_POINT(_D,_1) = 1;}
    else{LED_POINT(_D,_1) = 0;}
    if(i&0x10){LED_POINT(_E,_1) = 1;}
    else{LED_POINT(_E,_1) = 0;}
    if(i&0x20){LED_POINT(_A,_2) = 1;}
    else{LED_POINT(_A,_2) = 0;}
    if(i&0x40){LED_POINT(_B,_2) = 1;}
    else{LED_POINT(_B,_2) = 0;}
}


void Dis_Dig_BaiWei(uint8_t data)
{
    if(0)               // 百位根据电量是否满判断显示
    {
        LED_POINT(_E,_3) = 1;
        LED_POINT(_A,_4) = 1;  
    }
    else
    {
        LED_POINT(_E,_3) = 0;
        LED_POINT(_A,_4) = 0;
    }
}



void Dis_Dig_Number(uint8_t data)
{
    uint8_t i;
    i = data;
    if(i >= 100)
    {
        LED_POINT(_E,_3) = 1;
        LED_POINT(_A,_4) = 1;
        Dis_Dig_BaiWei(0);
        Dis_Dig_GeWei(0);  
    }
    else
    {
        LED_POINT(_E,_3) = 0;
        LED_POINT(_A,_4) = 0;
        Dis_Dig_ShiWei(i/10);
        Dis_Dig_GeWei(i%10);  
    }
}



