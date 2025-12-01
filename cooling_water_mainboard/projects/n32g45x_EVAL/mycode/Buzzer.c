#include "main.h"

u8 Upgrade_ok = 0;
u8 Upgrade_Step = 0;


void Buzzer_Init(void)
{
    // uint32_t i;

    GPIO_InitType GPIO_InitStructure;

    RCC_EnableAPB2PeriphClk(RCC_APB2_PERIPH_GPIOA | RCC_APB2_PERIPH_AFIO, ENABLE);

    // i = 0x00000007 << 24;
    // AFIO->RMP_CFG &= ~i;
    // AFIO->RMP_CFG |= AFIO_RMP_CFG_SW_JTAG_CFG_SW_ENABLE;
    GPIO_ConfigPinRemap(GPIO_RMP_SW_JTAG_SW_ENABLE, ENABLE);

    GPIO_InitStructure.Pin = GPIO_PIN_15;
    GPIO_InitStructure.GPIO_Speed = GPIO_Speed_50MHz;
    GPIO_InitStructure.GPIO_Mode = GPIO_Mode_Out_PP;
    GPIO_InitPeripheral(GPIOA, &GPIO_InitStructure);

    GPIO_ResetBits(GPIOA, GPIO_PIN_15);
}

void Buzzer_On(void)
{
    buzzer_on_flag = 1;
//    USART_SendData(USART2, 0x55);
}

void Buzzer_Off(void)
{
    buzzer_on_flag = 0;
//    USART_SendData(USART2, 0xAA);
}

//void Buzzer_Upgrade_Sound(void)
//{
//    // 如果升级成功，就蜂鸣器响两声
//    if(Upgrade_ok == 1)
//    {
//        if(Upgrade_Step == 0)
//        {
//            Buzzer_Off();
//            if(Buzzer_time > 99)
//            {
//                Buzzer_time = 0;
//                Upgrade_Step = 1;
//            }
//        }
//        else if(Upgrade_Step == 1)
//        {
//            Buzzer_On();
//            if(Buzzer_time > 99)
//            {
//                Buzzer_time = 0;
//                Upgrade_Step = 2;
//            }
//        }
//        else if(Upgrade_Step == 2)
//        {
//            Buzzer_Off();
//            if(Buzzer_time > 99)
//            {
//                Buzzer_time = 0;
//                Upgrade_Step = 3;
//            }
//        }
//        else if(Upgrade_Step == 3)
//        {
//            Buzzer_On();
//            if(Buzzer_time > 99)
//            {
//                Buzzer_time = 0;
//                Upgrade_Step = 0;
//                Buzzer_Off();
//                Upgrade_ok = 0;
//            }
//        }
//    }
//    // 如果升级失败，就蜂鸣器响一声
//    else if(Upgrade_ok == 0)    
//    {
//        if(Upgrade_Step == 0)
//        {
//            Buzzer_Off();
//            if(Buzzer_time > 99)
//            {
//                Buzzer_time = 0;
//                Upgrade_Step = 1;
//            }
//        }
//        else if(Upgrade_Step == 1)
//        {
//            Buzzer_On();
//            if(Buzzer_time > 999)
//            {
//                Buzzer_time = 0;
//                Upgrade_Step = 0;
//                Buzzer_Off();
//            }
//        }
//    }
//}

