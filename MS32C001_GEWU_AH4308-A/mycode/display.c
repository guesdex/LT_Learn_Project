#include "main.h"
#include "prj.h"



Data_t LED_Data[9];

/* 共阴码 0~9，A~F，1代表数码管对应bit点亮，0熄灭 */
const static unsigned char num_table[] = 
{
    0x3f, 0x06, 0x5b, 0x4f, 0x66, 0x6d, 0x7d, 0x07, 0x7f, 0x6f, 
    0x77, 0x7c, 0x39, 0x5e, 0x79, 0x71, 0x00,
};



void APP_ConfigDISPLAY(void)
{
    /* Enable GPIOA clock */
    LL_IOP_GRP1_EnableClock(LL_IOP_GRP1_PERIPH_GPIOA);
    LL_IOP_GRP1_EnableClock(LL_IOP_GRP1_PERIPH_GPIOB);
    LL_IOP_GRP1_EnableClock(LL_IOP_GRP1_PERIPH_GPIOC);

    /* Configure LED1-LED7*/
    LL_GPIO_SetPinMode(PORT_LED1, PIN_LED1, LL_GPIO_MODE_INPUT);
    LL_GPIO_SetPinMode(PORT_LED2, PIN_LED2, LL_GPIO_MODE_INPUT);
    LL_GPIO_SetPinMode(PORT_LED3, PIN_LED3, LL_GPIO_MODE_INPUT);
    LL_GPIO_SetPinMode(PORT_LED4, PIN_LED4, LL_GPIO_MODE_INPUT);
    LL_GPIO_SetPinMode(PORT_LED5, PIN_LED5, LL_GPIO_MODE_INPUT);
    LL_GPIO_SetPinMode(PORT_LED6, PIN_LED6, LL_GPIO_MODE_INPUT);
    LL_GPIO_SetPinMode(PORT_LED7, PIN_LED7, LL_GPIO_MODE_INPUT);

    LL_GPIO_SetPinSpeed(PORT_LED1, PIN_LED1, LL_GPIO_SPEED_FREQ_VERY_HIGH);
    LL_GPIO_SetPinSpeed(PORT_LED2, PIN_LED2, LL_GPIO_SPEED_FREQ_VERY_HIGH);
    LL_GPIO_SetPinSpeed(PORT_LED3, PIN_LED3, LL_GPIO_SPEED_FREQ_VERY_HIGH);
    LL_GPIO_SetPinSpeed(PORT_LED4, PIN_LED4, LL_GPIO_SPEED_FREQ_VERY_HIGH);
    LL_GPIO_SetPinSpeed(PORT_LED5, PIN_LED5, LL_GPIO_SPEED_FREQ_VERY_HIGH);
    LL_GPIO_SetPinSpeed(PORT_LED6, PIN_LED6, LL_GPIO_SPEED_FREQ_VERY_HIGH);
    LL_GPIO_SetPinSpeed(PORT_LED7, PIN_LED7, LL_GPIO_SPEED_FREQ_VERY_HIGH);

    LL_GPIO_SetPinPull(PORT_LED1, PIN_LED1, LL_GPIO_PULL_NO);
    LL_GPIO_SetPinPull(PORT_LED2, PIN_LED2, LL_GPIO_PULL_NO);
    LL_GPIO_SetPinPull(PORT_LED3, PIN_LED3, LL_GPIO_PULL_NO);
    LL_GPIO_SetPinPull(PORT_LED4, PIN_LED4, LL_GPIO_PULL_NO);
    LL_GPIO_SetPinPull(PORT_LED5, PIN_LED5, LL_GPIO_PULL_NO);
    LL_GPIO_SetPinPull(PORT_LED6, PIN_LED6, LL_GPIO_PULL_NO);
    LL_GPIO_SetPinPull(PORT_LED7, PIN_LED7, LL_GPIO_PULL_NO);
}


void LED_PIN_ALL_Input(void)
{
    GPIOA->MODER &= GPIOA_ALL_INPUT_MASK;
    GPIOB->MODER &= GPIOB_ALL_INPUT_MASK;
    GPIOC->MODER &= GPIOC_ALL_INPUT_MASK;
}

void LED_PIN_ALL_ANALOG(void)
{
    GPIOA->MODER |= GPIOA_ALL_ANALOG_MASK;
    GPIOB->MODER |= GPIOB_ALL_ANALOG_MASK;
    GPIOC->MODER |= GPIOC_ALL_ANALOG_MASK;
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

    if(F_HEAT_CHK_R) return;        // 检测期间禁用LED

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
                if(LED_POINT(_A,_2)){LED_1_SET_OUT();LED_1_PIN_H();}
                if(LED_POINT(_B,_2)){LED_3_SET_OUT();LED_3_PIN_H();}
                if(LED_POINT(_C,_2)){LED_4_SET_OUT();LED_4_PIN_H();}
                if(LED_POINT(_D,_2)){LED_5_SET_OUT();LED_5_PIN_H();}
                if(LED_POINT(_E,_2)){LED_6_SET_OUT();LED_6_PIN_H();}
                if(LED_POINT(_F,_2)){LED_7_SET_OUT();LED_7_PIN_H();}

                LED_2_SET_OUT();LED_2_PIN_L();
            }
        }
        break;
        case 3:
        {
            if(DIS_DUTY_188 > dutycnt)
            {
                if(LED_POINT(_A,_3)){LED_1_SET_OUT();LED_1_PIN_H();}
                if(LED_POINT(_B,_3)){LED_2_SET_OUT();LED_2_PIN_H();}
                if(LED_POINT(_C,_3)){LED_4_SET_OUT();LED_4_PIN_H();}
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
            if(LED_POINT(_D,_4)){LED_5_SET_OUT();LED_5_PIN_H();}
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
            led_drv_step=0;//注意最后一段之后置0
        }
        break;
        default:    
            led_drv_step = 0;
        break;
    }
}





/*************************************************************************************************************************/
#define LowBat_Cnt_MAX 50

uint8_t Display_Step;
uint16_t Display_Step_Cnt;



void Dis_All_Set(uint8_t disbuff)
{
    uint8_t i;
    for(i=0;i<9;i++)
    {
        LED_Data[i].data = disbuff;
    }
}

void Dis_Dig_All(uint8_t x)
{
    LED_POINT(_A,_1)=x;LED_POINT(_B,_1)=x;LED_POINT(_C,_1)=x;LED_POINT(_D,_1)=x;LED_POINT(_E,_1)=x;LED_POINT(_F,_1)=x;LED_POINT(_F,_6)=x;
    LED_POINT(_A,_2)=x;LED_POINT(_B,_2)=x;LED_POINT(_C,_2)=x;LED_POINT(_D,_2)=x;LED_POINT(_E,_2)=x;LED_POINT(_F,_2)=x;LED_POINT(_F,_7)=x;
    LED_POINT(_D,_7)=x;LED_POINT(_E,_6)=x;
    LED_POINT(_E,_7)=x;
}

void Dis_Dig_GeWei(uint8_t data)
{
    uint8_t i;
    i = data;
    i = num_table[i];
    if(i&0x01){LED_POINT(_A,_2) = 1;}
    else{LED_POINT(_A,_2) = 0;}
    if(i&0x02){LED_POINT(_B,_2) = 1;}
    else{LED_POINT(_B,_2) = 0;}
    if(i&0x04){LED_POINT(_C,_2) = 1;}
    else{LED_POINT(_C,_2) = 0;}
    if(i&0x08){LED_POINT(_D,_2) = 1;}
    else{LED_POINT(_D,_2) = 0;}
    if(i&0x10){LED_POINT(_E,_2) = 1;}
    else{LED_POINT(_E,_2) = 0;}
    if(i&0x20){LED_POINT(_F,_2) = 1;}
    else{LED_POINT(_F,_2) = 0;}
    if(i&0x40){LED_POINT(_F,_7) = 1;}
    else{LED_POINT(_F,_7) = 0;}
}


void Dis_Dig_ShiWei(uint8_t data)
{
    uint8_t i;
    i = data;
    i = num_table[i];
    if(i&0x01){LED_POINT(_A,_1) = 1;}
    else{LED_POINT(_A,_1) = 0;}
    if(i&0x02){LED_POINT(_B,_1) = 1;}
    else{LED_POINT(_B,_1) = 0;}
    if(i&0x04){LED_POINT(_C,_1) = 1;}
    else{LED_POINT(_C,_1) = 0;}
    if(i&0x08){LED_POINT(_D,_1) = 1;}
    else{LED_POINT(_D,_1) = 0;}
    if(i&0x10){LED_POINT(_E,_1) = 1;}
    else{LED_POINT(_E,_1) = 0;}
    if(i&0x20){LED_POINT(_F,_1) = 1;}
    else{LED_POINT(_F,_1) = 0;}
    if(i&0x40){LED_POINT(_F,_6) = 1;}
    else{LED_POINT(_F,_6) = 0;}
}


void Dis_Dig_BaiWei(uint8_t data)
{
    if(0)               // 百位根据电量是否满判断显示
    {
        LED_POINT(_D,_7) = 1;
        LED_POINT(_E,_6) = 1;  
    }
    else
    {
        LED_POINT(_D,_7) = 0;
        LED_POINT(_E,_6) = 0;
    }
}


void Dis_Dig_Number(uint8_t data)
{
    uint8_t i;
    i = data;
    if(i >= 100)
    {
        LED_POINT(_D,_7) = 1;
        LED_POINT(_E,_6) = 1;
        Dis_Dig_ShiWei(0);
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


//void Dis_Bat_Level(uint8_t persenctage)
//{
//    if(persenctage >= 75)
//    {
//        DIS_LEVEL3_SHOW(1);
//        DIS_LEVEL2_SHOW(1);
//        DIS_LEVEL1_SHOW(1);
//    }
//    else if(persenctage >= 50)
//    {
//        DIS_LEVEL3_SHOW(0);
//        DIS_LEVEL2_SHOW(1);
//        DIS_LEVEL1_SHOW(1);
//    }
//    else if(persenctage >= 25)
//    {
//        DIS_LEVEL3_SHOW(0);
//        DIS_LEVEL2_SHOW(0);
//        DIS_LEVEL1_SHOW(1);
//    }
//    else
//    {
//        DIS_LEVEL3_SHOW(0);
//        DIS_LEVEL2_SHOW(0);
//        DIS_LEVEL1_SHOW(0);
//    }
//    DIS_LIGHTNING_SHOW(1);
//}



#define DIS_DEVICE_ON_CNT_MAX 40
#define DIS_DEVICE_OFF_CNT_MAX 40
uint8_t Dis_Device_On(void)
{
    uint8_t i = 0;
	switch(Display_Step)
	{
		case 0:
		{
			Dis_All_Set(0);
            Display_Step_Cnt = 0;
			Display_Step++;
		}
		break;
		case 1:
		{
            Display_Step_Cnt++;
			if     (Display_Step_Cnt<1*DIS_DEVICE_ON_CNT_MAX){DIS_BAT_SHOW(1);}
			else if(Display_Step_Cnt<2*DIS_DEVICE_ON_CNT_MAX){DIS_BAT_SHOW(1);Dis_Dig_All(1);}
			else if(Display_Step_Cnt<3*DIS_DEVICE_ON_CNT_MAX){DIS_BAT_SHOW(1);Dis_Dig_All(1);DIS_BLINKER_SHOW(1);}
			else if(Display_Step_Cnt<4*DIS_DEVICE_ON_CNT_MAX){DIS_BAT_SHOW(1);Dis_Dig_All(1);DIS_BLINKER_SHOW(1);DIS_FLAVOR_SHOW(1);}
			else if(Display_Step_Cnt<5*DIS_DEVICE_ON_CNT_MAX){DIS_BAT_SHOW(1);Dis_Dig_All(1);DIS_BLINKER_SHOW(1);DIS_FLAVOR_SHOW(1);DIS_BALANCE_SHOW(1);}
            else {Display_Step++;Display_Step_Cnt = 0;}

		}
        break;
        case 2:
        {
            Display_Step_Cnt++;
            if(Display_Step_Cnt<8*DIS_DEVICE_ON_CNT_MAX){DIS_BAT_SHOW(1);Dis_Dig_All(1);DIS_BLINKER_SHOW(1);DIS_FLAVOR_SHOW(1);DIS_BALANCE_SHOW(1);DIS_CLOUDS_SHOW(1);}
            else {Dis_All_Set(0x00);i=1;Display_Step_Cnt = 0;}
        }
		break;
		default:
		    break;
	}
	return i;
}

uint8_t Dis_Device_Off(void)
{
    uint8_t i = 0;
	switch(Display_Step)
	{
		case 0:
		{
			Dis_All_Set(0);
            Display_Step_Cnt = 0;
			Display_Step++;
		}
		break;
		case 1:
		{
            Display_Step_Cnt++;
			if     (Display_Step_Cnt<4*DIS_DEVICE_OFF_CNT_MAX){DIS_BAT_SHOW(1);Dis_Dig_All(1);DIS_BLINKER_SHOW(1);DIS_FLAVOR_SHOW(1);DIS_BALANCE_SHOW(1);DIS_CLOUDS_SHOW(1);}
            else {Display_Step++;Display_Step_Cnt = 0;}
		}
		break;
        case 2:
        {
            Display_Step_Cnt++;
			if(Display_Step_Cnt<1*DIS_DEVICE_OFF_CNT_MAX){DIS_BAT_SHOW(1);Dis_Dig_All(1);DIS_BLINKER_SHOW(1);DIS_FLAVOR_SHOW(1);DIS_BALANCE_SHOW(1);DIS_CLOUDS_SHOW(0);}
			else if(Display_Step_Cnt<2*DIS_DEVICE_OFF_CNT_MAX){DIS_BAT_SHOW(1);Dis_Dig_All(1);DIS_BLINKER_SHOW(1);DIS_FLAVOR_SHOW(1);DIS_BALANCE_SHOW(0);DIS_CLOUDS_SHOW(0);}
			else if(Display_Step_Cnt<3*DIS_DEVICE_OFF_CNT_MAX){DIS_BAT_SHOW(1);Dis_Dig_All(1);DIS_BLINKER_SHOW(1);DIS_FLAVOR_SHOW(0);DIS_BALANCE_SHOW(0);DIS_CLOUDS_SHOW(0);}
			else if(Display_Step_Cnt<4*DIS_DEVICE_OFF_CNT_MAX){DIS_BAT_SHOW(1);Dis_Dig_All(1);DIS_BLINKER_SHOW(0);DIS_FLAVOR_SHOW(0);DIS_BALANCE_SHOW(0);DIS_CLOUDS_SHOW(0);}
            else if(Display_Step_Cnt<5*DIS_DEVICE_OFF_CNT_MAX){DIS_BAT_SHOW(1);Dis_Dig_All(0);DIS_BLINKER_SHOW(0);DIS_FLAVOR_SHOW(0);DIS_BALANCE_SHOW(0);DIS_CLOUDS_SHOW(0);}
			else {Dis_All_Set(0x00);i=1;Display_Step_Cnt = 0;}
        }
		break;
		default:
		    break;
	}
	return i;
}


void Dis_Charge_OutMode(void)
{
    switch (Display_Step)
    {
        case 0:
        {
            Dis_All_Set(0x00);
            Display_Step++;
        }
        break;
        case 1:
        {
            switch (Out_Mode)
            {
                case OUT_MODE_FLAVOR:
                        DIS_FLAVOR_SHOW(1);
                    break;
                case OUT_MODE_BALANCE:
                        DIS_BALANCE_SHOW(1);
                    break;
                case OUT_MODE_CLOUDS:
                        DIS_CLOUDS_SHOW(1);
                    break;

                default:
                    break;
            }
            Dis_Dig_Number(BAT_PERCENT_TAB[BAT_Level]);
            DIS_BAT_SHOW(1);
        }
        break;
    default:
        break;
    }
}

void Dis_PowerUp(void)
{
    Dis_All_Set(0xff);
}




uint8_t Dis_LowBat(void)
{
    uint8_t i = 0;

    switch(Display_Step)
    {
        case 0:
        {
            Dis_All_Set(0x00);
            Display_Step++;
        }
        break;
        case 1:
        {
            Dis_Dig_Number(0);
            DIS_BAT_SHOW(1);
        }
        break;
    }
    return i;
}

// void Dis_OutMode(void)
// {
//     switch (Display_Step)
//     {
//         case 0:
//         {
//             Dis_All_Set(0x00);
//             Display_Step++;
//         }
//         break;
//         case 1:
//         {
//             switch (Out_Mode)
//             {
//                 case OUT_MODE_1:
//                         Dis_Dig_GeWei(2);
//                         Dis_Dig_ShiWei(2);
//                     break;
//                 case OUT_MODE_2:
//                         Dis_Dig_GeWei(5);
//                         Dis_Dig_ShiWei(2);
//                     break;
//                 case OUT_MODE_3:
//                         Dis_Dig_GeWei(8);
//                         Dis_Dig_ShiWei(2);
//                     break;
//                 case OUT_MODE_4:
//                         Dis_Dig_GeWei(2);
//                         Dis_Dig_ShiWei(3);
//                     break;
//                 case OUT_MODE_5:
//                         Dis_Dig_GeWei(6);
//                         Dis_Dig_ShiWei(3);
//                     break;

//                 default:
//                     break;
//             }
//         }
//         break;
//     default:
//         break;
//     }

//     DIS_POINT_SHOW(1);
//     DIS_V_SHOW(1);
// }

void Dis_Switch_On(void)
{
    Dis_Charge_OutMode();
}

uint8_t smoke_time_shiwei;
uint8_t smoke_time_gewei;
void Dis_Smoke(void)
{
    uint16_t smoke_time1 = Smoke_Time / 10;
    smoke_time_shiwei = smoke_time1 / 10;
    smoke_time_gewei = smoke_time1 % 10;

    switch(Display_Step)
    {
        case 0:
        {
            Dis_All_Set(0x00);
            Display_Step++;
        }
        break;
        case 1:
        {
            switch(Out_Mode)
            {
                case OUT_MODE_FLAVOR:
                        DIS_FLAVOR_SHOW(1);
                    break;
                case OUT_MODE_BALANCE:
                        DIS_BALANCE_SHOW(1);
                    break;
                case OUT_MODE_CLOUDS:
                        DIS_CLOUDS_SHOW(1);
                    break;

                default:
                    break;
            }
            Dis_Dig_ShiWei(smoke_time_shiwei);
            Dis_Dig_GeWei(smoke_time_gewei);
        }
        break;
    default:
        break;
    }
    DIS_POINT_SHOW(1);
}

uint8_t Dis_Smoke_Stop(void)
{
    uint8_t i = 0;
    Smoke_Time = 0;
    switch(Display_Step)
    {
        case 0:
        {
            Display_Step_Cnt = 0;
            Display_Step++;
        }
        break;
        case 1:
        {
            Display_Step_Cnt++;
            if(Display_Step_Cnt<=200){}
            else if(Display_Step_Cnt<=400)
            {
                Dis_Dig_Number(BAT_PERCENT_TAB[BAT_Level]);
                DIS_BAT_SHOW(1);
            }
            else {Dis_All_Set(0x00);i=1;}
        }
        break;
    default:
        break;
    }
    return i;
}


void Dis_Smoke_TimeOut(void)
{
    switch (Display_Step)
    {
        case 0:
        {
            Dis_All_Set(0x00);
            Display_Step++;
        }
        break;
        case 1:
        {
            Dis_Dig_Number(BlinkerCnt);
            DIS_BLINKER_SHOW(1);
        }
        break;
    default:
        break;
    }
}


#define PreHeat_Cnt_MAX 70
uint16_t PreHeat_Cnt;

uint8_t Dis_PreHeat(void)
{
    uint8_t i = 0;
    uint16_t preheat_time;
    uint8_t shiwei;
    uint8_t gewei;

    switch (Display_Step)
    {
        case 0:
        {
            Dis_All_Set(0x00);
            PreHeat_Cnt = WorkTime_10mS_Cnt_SET_S(6.1);
            Display_Step_Cnt = 0;
            Display_Step++;
        }
            break;
        case 1:
        {
            PreHeat_Cnt--;
            Display_Step_Cnt++;
            preheat_time = PreHeat_Cnt / 10;
            shiwei = preheat_time / 10;
            gewei = preheat_time % 10;
            Dis_Dig_ShiWei(shiwei);
            Dis_Dig_GeWei(gewei);
            if(Display_Step_Cnt<=1*PreHeat_Cnt_MAX){DIS_FLAVOR_SHOW(1);DIS_BALANCE_SHOW(0);DIS_CLOUDS_SHOW(0);}
            else if(Display_Step_Cnt<=2*PreHeat_Cnt_MAX){DIS_FLAVOR_SHOW(0);DIS_BALANCE_SHOW(1);DIS_CLOUDS_SHOW(0);}
            else if(Display_Step_Cnt<=3*PreHeat_Cnt_MAX){DIS_FLAVOR_SHOW(0);DIS_BALANCE_SHOW(0);DIS_CLOUDS_SHOW(1);}
            else {Display_Step_Cnt=0;}

            if(preheat_time==0){i=1;}
        }
        break;
    default:
        break;
    }
    DIS_POINT_SHOW(1);
		return i;
}


void Dis_ChargerIn(void)
{
    switch (Display_Step)
    {
        case 0:
        {
            Dis_All_Set(0x00);
            Display_Step++;
            Dis_Charge_Step=0;
        }
            break;
        case 1:
        {
            if(Dis_Charge_Step < 2)
            {
                Dis_Dig_Number(BAT_PERCENT_TAB[BAT_Level]);
                DIS_BAT_SHOW(1);
            }
            else if(Dis_Charge_Step == 2)
            {
                Dis_Dig_Number(100);
                DIS_BAT_SHOW(1);
            }
            else
            {
                Dis_All_Set(0x00);
            }
        }
        break;
    default:
        break;
    }
}


void Dis_ChargerOut(void)
{
    switch (Display_Step)
    {
        case 0:
        {
            Dis_All_Set(0x00);
            Display_Step++;
        }
            break;
        case 1:
        {
            Dis_Dig_Number(BAT_PERCENT_TAB[BAT_Level]);
            DIS_BAT_SHOW(1);
        }
        break;
    default:
        break;
    }
}




void Dis_Short(void)
{
    switch (Display_Step)
    {
        case 0:
        {
            Dis_All_Set(0x00);
            Display_Step++;
        }
            break;
        case 1:
        {
            Dis_Dig_GeWei(2);
            Dis_Dig_ShiWei(14);
        }
        break;
    default:
        break;
    }
}

void Dis_Open_Load(void)
{
    switch (Display_Step)
    {
        case 0:
        {
            Dis_All_Set(0x00);
            Display_Step++;
        }
            break;
        case 1:
        {
            Dis_Dig_GeWei(3);
            Dis_Dig_ShiWei(14);
        }
        break;
    default:
        break;
    }
}



Dis_Index_Def Dis_Index;
uint16_t Dis_TimeCnt;

Device_OnOff_Def Device_OnOff = DEVICE_OFF;

void Dis_Index_Set(Dis_Index_Def index_mode, uint16_t worktime)
{
    Dis_Index = index_mode;
    Dis_TimeCnt = worktime;
    Display_Step = 0;
}


void Dis_Index_TEST(void);

void DisplayFunction(void)
{
    if(Dis_TimeCnt)Dis_TimeCnt--;

    switch(Dis_Index)
    {
        case Dis_Index_OFF:
        {
            Dis_All_Set(0x00);
            if(F_CHARGE_IN_ACT)
            {
                Dis_Index_Set(Dis_Index_ChargerIn, WorkTime_10mS_Cnt_SET_S(0.5));
            }
        }
        break;
        case Dis_Index_PowerUp:
        {
			if(Dis_TimeCnt>8)
				Dis_PowerUp();
			else
				Dis_All_Set(0x00);          // 在测电源电压来显示电量之前，需要将屏幕关闭，不然测得电源电压会偏低
            if(Dis_TimeCnt==0)
            {
                Dis_Index_Set(Dis_Index_OFF,WorkTime_10mS_Cnt_SET_S(0.1));        // 显示清零
                BAT_Level_PowerUp_Delay(AD_1V2_16ms);
            }
        }
        break;
        case Dis_Index_Swtich_On:
        {
            Dis_Switch_On();
            if(Dis_TimeCnt==0)
            {
                Dis_Index_Set(Dis_Index_OFF,WorkTime_10mS_Cnt_SET_S(0));        // 显示清零
            }
        }
        break;
        case Dis_Index_Smoke:
        {
            Dis_TimeCnt = WorkTime_10mS_Cnt_SET_S(2);
            Dis_Smoke();
            if(Dis_TimeCnt==0)
            {
                Dis_Index_Set(Dis_Index_OFF,WorkTime_10mS_Cnt_SET_S(0));        // 显示清零
            }
        }
        break;
        case Dis_Index_Smoke_Stop:
        {
            Dis_TimeCnt = WorkTime_10mS_Cnt_SET_S(1);
            if(Dis_Smoke_Stop())
            {
                Dis_TimeCnt = 0;
            }
            if(Dis_TimeCnt==0)
            {
                Dis_Index_Set(Dis_Index_OFF,WorkTime_10mS_Cnt_SET_S(0));
            }
        }
        break;
        case Dis_Index_Smoke_TimeOut:
        {
            Dis_Smoke_TimeOut();
            if(Dis_TimeCnt==0)
            {
                Dis_Index_Set(Dis_Index_OFF,WorkTime_10mS_Cnt_SET_S(0));
            }
        }
        break;
        case Dis_Index_ChargerIn:
        {
            Dis_ChargerIn();
        }
        break;
        case Dis_Index_ChargerOut:
        {
            Dis_ChargerOut();
            if(Dis_TimeCnt==0)
            {
                Dis_Index_Set(Dis_Index_OFF,WorkTime_10mS_Cnt_SET_S(0));        // 显示清零
            }
        }
        break;
        case Dis_Index_LowBat:
        {
            Dis_LowBat();
            if(Dis_TimeCnt==0)
            {
                Dis_Index_Set(Dis_Index_OFF,WorkTime_10mS_Cnt_SET_S(0));        // 显示清零
            }
        }
        break;
        case Dis_Index_Short:
        {
            Dis_Short();
            if(Dis_TimeCnt==0)
            {
                Dis_Index_Set(Dis_Index_OFF,WorkTime_10mS_Cnt_SET_S(0));        // 显示清零
            }
        }
        break;
        case Dis_Index_Open_Load:
        {
            Dis_Open_Load();
            if(Dis_TimeCnt==0)
            {
                Dis_Index_Set(Dis_Index_OFF,WorkTime_10mS_Cnt_SET_S(0));        // 显示清零
            }
        }
        break;
    //        case Dis_Index_Error:
    //        {
    //            
    //        }
    //        break;
        case Dis_Index_Charge_OutMode:
        {
            Dis_Charge_OutMode();
            if(Dis_TimeCnt==0)
            {
                Dis_Index_Set(Dis_Index_OFF,WorkTime_10mS_Cnt_SET_S(0));        // 显示清零
            }
        }
        break;
        case Dis_Index_OutMode:
        {
            // Dis_OutMode();
            if(Dis_TimeCnt==0)
            {
                Dis_Index_Set(Dis_Index_OFF,WorkTime_10mS_Cnt_SET_S(0));        // 显示清零
            }
        }
        break;
        case Dis_Index_Device_On:
        {
            Dis_TimeCnt = WorkTime_10mS_Cnt_SET_S(1);
            if(Dis_Device_On())
            {
                Dis_TimeCnt = 0;
            }
            if(Dis_TimeCnt==0)
            {
                Dis_Index_Set(Dis_Index_Charge_OutMode,WorkTime_10mS_Cnt_SET_S(3));        // 显示清零
            }
        }
        break;
        case Dis_Index_Device_Off:
        {
            Dis_TimeCnt = WorkTime_10mS_Cnt_SET_S(1);
            if(Dis_Device_Off())
            {
                Dis_TimeCnt = 0;
            }
            if(Dis_TimeCnt==0)
            {
                Dis_Index_Set(Dis_Index_OFF,WorkTime_10mS_Cnt_SET_S(0));        // 显示清零
            }
        }
        break;
        case Dis_Index_PreHeat:
        {
            Dis_TimeCnt = WorkTime_10mS_Cnt_SET_S(1);
            if(Dis_PreHeat())
            {
                Dis_TimeCnt = 0;
            }
            if(Dis_TimeCnt==0)
            {
                F_PRE_HEAT = 0;
                F_HEAT_ON = 0;
                HeatStep = HEAT_STEP_OFF;
                PWM_ALL_Off();
                Dis_Index_Set(Dis_Index_OFF,WorkTime_10mS_Cnt_SET_S(0));        // 显示清零
            }
        }
       break;
//        case Dis_Index_Discreet:
//        {
//            
//        }
//        break;
//        case Dis_Index_OutMode_1:
//        {

//        }
//        break;
        case Dis_Index_TEST_RGB:
        {
            Dis_Index_TEST();
            if(Dis_TimeCnt==0)
            {
                Dis_Index_Set(Dis_Index_OFF,WorkTime_10mS_Cnt_SET_S(0));        // 显示清零
            }
        }
        break;
        case Dis_Index_Smoke_TimeOut_1:
        {
            
        }
        break;
    }
}


