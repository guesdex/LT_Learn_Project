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
    if(MIC)
    {
        work_mode = MODE_NORMAL;
        return;
    }

    /* 进入低功耗模式前准备 */
    // F_BAT_UPDATE_OFF=0;             // 关闭电池更新
    F_HEAT_ON=0;                // 关闭加热

    sleeptime = SleepDelayCnt_MAX;      // 重置睡眠计数器

    LED_All_Set(0x00);

    LVD_DISABLE();

    bsp_gpio_init();            // 初始化GPIO
    
    if(KEY == 0)
    {
        KEY = 1;
        PAMOD32 = PAMOD32&0x0F | PIN_H_Mode_OD_WAKEUP;    // 如果睡眠时按键是按下的，则去除按键内部上拉电阻，如果此时仍然保存上拉电阻，会形成电流回路(VCC->上拉电阻->按键->GND)，这个回路会持续消耗电流，增加功耗
    }

    PBMOD76	= PAMOD76 & 0xF0 | PIN_L_Mode_OD_WAKEUP; PBD6 = 1;  // 充电检测唤醒
	PBMOD54	= PAMOD54 & 0x0F | PIN_H_Mode_OD_WAKEUP; PBD5 = 1;  // 拨动检测唤醒

    TIMER0_DISABLE;TIMER1_DISABLE;TIMER2_DISABLE;   // 关闭定时器

    ADST = 0; // 关闭ADC
	
    INTIE	= 0x00;
	INTIE1	= 0x00;

    STPSCK_OPEN;

    Delay_16nop();

    asm("sleep");   // 进入低功耗模式

    STPSCK_OFF;

    Delay_16nop();

    
    /* 唤醒后配置系统时钟 */
    sys_init();

	Delay_16nop();Delay_16nop();Delay_16nop();Delay_16nop();Delay_16nop();

    LED_All_Set(0x00);
    work_mode = MODE_NORMAL;
	F_HEAT_ON=0;
	HeatStep=HEAT_STEP_OFF;
	PWM_ALL_Off();
}



