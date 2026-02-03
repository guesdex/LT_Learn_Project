#include "bsp_led.h"
#include "main.h"
#include "prj.h"


Data_t LED_Data[9];

/**
 * @brief  LED初始化函数
 * @param  None
 * @retval None
 * @note   初始化LED引脚为开漏+上拉+唤醒+高灌
 * @warning 
 */
void bsp_led_init(void)
{
    P0 = 0x08;      // 开漏上拉
    P0MOD76 = PIN_H_MODE_OD_IPU_WAKEUP_HC | PIN_L_MODE_OD_IPU_WAKEUP_HC;      // LED7, LED6
    P0MOD54 = PIN_H_MODE_OD_IPU_WAKEUP_HC | PIN_L_MODE_OD_IPU_WAKEUP_HC;      // LED5, LED4
    P0MOD32 = PIN_H_MODE_OD_IPU | PIN_L_MODE_OD_IPU_WAKEUP_HC;                //     , LED1
    P0MOD10 = PIN_H_MODE_OD_IPU_WAKEUP_HC | PIN_L_MODE_OD_IPU_WAKEUP_HC;      // LED2, LED3
}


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
    static uint8_t cnt;

    if(++cnt<2) return;             // 降低LED执行频率
    cnt = 0;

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

            LED_1_PIN_L();LED_1_SET_OUT();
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

            LED_2_PIN_L();LED_2_SET_OUT();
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

            LED_3_PIN_L();LED_3_SET_OUT();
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

            LED_4_PIN_L();LED_4_SET_OUT();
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

            LED_5_PIN_L();LED_5_SET_OUT();
        }
        break;
        case 6:
        {
            if(C5){LED_1_PIN_H();LED_1_SET_OUT();}
            if(D5){LED_2_PIN_H();LED_2_SET_OUT();}
            if(E5){LED_3_PIN_H();LED_3_SET_OUT();}
            if(G5){LED_5_PIN_H();LED_5_SET_OUT();}
            if(A6){LED_7_PIN_H();LED_7_SET_OUT();}

            LED_6_PIN_L();LED_6_SET_OUT();
        }
        break;
        case 7:
        {
            if(B6){LED_1_PIN_H();LED_1_SET_OUT();}

            LED_7_PIN_L();LED_7_SET_OUT();
        }
        break;
        case 8:
        {
            if(F5){LED_4_PIN_H();LED_4_SET_OUT();}

            LED_6_PIN_L();LED_6_SET_OUT();
            led_drv_step=0;//注意最后一段之后置0
        }
        break;
        default:
            led_drv_step = 0;
        break;
    }
}





