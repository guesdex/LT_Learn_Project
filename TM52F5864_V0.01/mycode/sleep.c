#include "prj.h"



uint16_t sleep_time_10min=0;

/**
 * @brief  进入低功耗模式
 * @param  None
 * @retval None
 * @note   进入低功耗模式，等待外部事件唤醒.
        低功耗模式的流程：
        1. 进入条件检查
        2. 进入前准备：功能状态重置，关闭输出功能，重置标志位；禁用外设，切换到低功耗时钟，配置唤醒源外部中断，配置LPTIM喂狗
        3. 进入低功耗模式：设置低功耗模式，等待外部事件唤醒。
        4. 唤醒后恢复：开启时钟，使能外设，切换到正常时钟，
        5. 恢复正常工作。
 * @warning None
 */
void Sleep_Function(void)
{
    uint16_t i;
    uint16_t temp1,temp2;

    if(last_mode != out_mode)
    {
        last_mode = out_mode;
        if(F_LOAD_TOUCH)
        {
            PIN_ADC1_SET_ADC();		//adc口配置
            Delay_16nop();
            FlagSmoke = Reset_Value_Short;				//LVR复位标志位
            PWM1_HEAT_ON();
            PWM2_HEAT_ON();
            temp1 = ADC_Sample(ADC1_CH_P2_1,0);
            temp2 = ADC_Sample(ADC2_CH_P1_5,0);					
            PWM1_HEAT_OFF();
            PWM2_HEAT_OFF();
            if(temp1 < LOW_OR_SHORT_AD_CHECK_R || temp2 < LOW_OR_SHORT_AD_CHECK_R)	//短路检测
            {

            }
            else
            {
                Prg_IO_Init_Prog();
                Prg_TM0_Init_Prog();
                Prg_CMPinit_Prog();
                BM1A02_EEPROM_Write_WithRetry(0x30,&out_mode,1,3);
            }
            FlagSmoke = Reset_Value_Normal;
        }
    }

    /* 进入低功耗模式前准备 */
    F_BAT_UPDATE_OFF=0;             // 关闭电池更新
    F_HEAT_ON=0;                // 关闭加热

    sleeptime = SleepDelayCnt_MAX;      // 重置睡眠计数器

    LED_All_Set(0x00);

    bsp_gpio_init();            // 初始化GPIO
    
    if(KEY == 0)
    {
        KEY = 1;
        P2MOD10 = P2MOD10&0x0F | PIN_H_MODE_OD_WAKEUP;    // 如果睡眠时按键是按下的，则去除按键内部上拉电阻，如果此时仍然保存上拉电阻，会形成电流回路(VCC->上拉电阻->按键->GND)，这个回路会持续消耗电流，增加功耗
    }

    ADC1 = 1;
    P2MOD10 = P2MOD10&0xF0 | PIN_L_MODE_OD_WAKEUP;    // 配置ADC1引脚为开漏唤醒

    TR0 = 0;TR1 = 0;TR2 = 0;        // 关闭定时器2
    ET2 = 0;        // 关闭定时器2中断

    CMPCON |= 0x80;			// 关闭比较器

	LVDDT_16T_DIV_FRC(0);	// LVD去抖动时间 0*TLVD	//500+uA
	INTFLG &= ~PCIF;	// clear interrupt flag
	INTE1  |= PCIE; 	// 使能Port0/1/2/3引脚变化中断

    if(MIC == 1)    // 休眠前检测咪头，有则不进入低功耗模式
    {

    }
    else
    {
        F_FLAG_WDG = 1;
        INTFLG &= ~PCIF;	// clear interrupt flag
        INTE1   |= PCIE;	// 设置 Port0/1/2/3 Pin Change Interrupt Enable
        INTFLG &= ~TF3;		// clear interrupt flag
        INTE1  |= TM3IE;	// timer3 interrupt enable
        CLRTM3  = 0;		// timer3 running
        STPSCK_OFF;	        //  设置 STPFCK=1 停止慢时钟，STOP模式; 设置 STPFCK=0 使能慢时钟，IDLE模式;	
        Delay_16nop();	

        while(F_FLAG_WDG)       // 如果只是定时器3中断唤醒，那么F_FLAG_WDG会被一直赋值为1, while循环不跳出，这里需要等待外部中断唤醒
        {
            F_FLAG_WDG = 0;

            i=0;

            // 防止刚好进入这个睡眠函数后，充电器插入，导致没有充电的反应，这里增加一个查看充电口状态是否与睡眠前不一致
            if(F_CHARGE_IN)
            {
                if(USB_CON == 0)
                { 
                    i=1;
                }
            }
            else
            {
                if(USB_CON == 1)
                { 
                    i=1;
                }
            }

            if(i)
            {

            }
            else
            {
                /* 进入停止模式 */
                PowerDown();
                STPSCK_OFF;

                Delay_16nop();

                if(F_DEVICE_ON_OFF == DEVICE_ON)          // timer3定时器大约1s唤醒一次，记录待机时间
                {
                    sleep_time_10min++;
                    if(sleep_time_10min >= 600)
                    {
                        sleep_time_10min = 0;
                        F_DEVICE_ON_OFF = DEVICE_OFF;
                        LED_All_Set(0xff);      // LED全亮唤醒，实际上不会亮，只是唤醒作用
                    }
                }
            }
        }
    }


    /* 唤醒后配置系统时钟 */
    sys_init();

	Delay_16nop();Delay_16nop();Delay_16nop();Delay_16nop();Delay_16nop();

    LED_All_Set(0x00);

	/////////////////////////
	F_HEAT_ON=0;
    sleep_time_10min = 0;
    work_mode = MODE_NORMAL;
    UI_Index_Set(UI_OFF,WorkTime_10mS_Cnt_SET_S(0));        // 显示清零
	HeatStep=HEAT_STEP_OFF;
	PWM_ALL_Off();
}



