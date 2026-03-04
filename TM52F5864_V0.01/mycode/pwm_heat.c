#include "main.h"
#include "prj.h"


// uint32_t BAT_Level_Reset __attribute__ ((at(0xEE10)));
// uint32_t NoInit_buff __attribute__ ((at(0xEE20)));


uint8_t last_mode;

uint8_t heat_pwm1_duty = 0;
uint8_t heat_pwm2_duty = 0;
uint8_t heat_pwm_cnt = 0;
uint8_t heat_pwm_cnt_period = 0;


uint8_t heat_on_time[4] = 0;
uint8_t cur_heat_on_time[2] = 0;

uint8_t F2msAorB = 0;

void Heat_PWM_Drv(void)
{
    if(F_HEAT_CHK_R)
    {
        heat_pwm_cnt=0;
		return;//在检测阻值时不能进入此程序
    }
    if(HeatStep==HEAT_STEP_OFF) return;

    if(F_HEAT_ON)
    {
        /* 初次进入初始化占空比 */
        if(F_HEAT_ON_INIT == 0)
        {
            F_HEAT_ON_INIT = 1;
            F2msAorB = 0;
            cur_heat_on_time[0] = heat_on_time[0];
            cur_heat_on_time[1] = heat_on_time[2];
        }

        /* 一个周期结束，重新赋值占空比 */
        if(++heat_pwm_cnt_period >= Heat_PWM_Duty_MAX)
        {
            heat_pwm_cnt_period = 0;
            F_PWM_ACT_GET_AD = 1;
            F2msAorB = 0;
            heat_on_time[0] = heat_pwm1_duty/2;
            heat_on_time[1] = heat_on_time[0] + heat_pwm1_duty%2;
            heat_on_time[2] = heat_pwm2_duty/2;
            heat_on_time[3] = heat_on_time[2] + heat_pwm2_duty%2;
        }

        /* PWM根据占空比输出 */
        if(++heat_pwm_cnt >= 40)    // 一分为二，提高PWM时间精度
        {
            heat_pwm_cnt = 0;
            if(F2msAorB == 1)
            {
                cur_heat_on_time[0] = heat_on_time[0];
                cur_heat_on_time[1] = heat_on_time[2];
            }
            else
            {
                F2msAorB = 1;
                cur_heat_on_time[0] = heat_on_time[1];
                cur_heat_on_time[1] = heat_on_time[3];
            }
            if(F_PWM1_EN) 
            {
                PWM1_HEAT_ON();
                F_PWM_ACT_1 = 1;
            }
            if(F_PWM2_EN) 
            {
                PWM2_HEAT_ON();
                F_PWM_ACT_2 = 1;
            }
        }
        else
        {
            if(heat_pwm_cnt)
            {
                if(heat_pwm_cnt >= cur_heat_on_time[0])
                {
                    PWM1_HEAT_OFF();   
                    F_PWM_ACT_1 = 0;
                }
                if(heat_pwm_cnt >= cur_heat_on_time[1])
                {
                    PWM2_HEAT_OFF();   
                    F_PWM_ACT_2 = 0;
                }
            }
        }
    }
    else
    {
        heat_pwm_cnt = 0;
        heat_pwm_cnt_period = 0;
        F_PWM_ACT_1 = 0;
        F_PWM_ACT_2 = 0;
        F_HEAT_ON_INIT = 0;
        PWM1_HEAT_OFF();
        PWM2_HEAT_OFF();
    }
}


void PWM_ALL_Off()
{
    PWM1_HEAT_OFF();
    PWM2_HEAT_OFF();

    heat_pwm1_duty = 0;
    heat_pwm2_duty = 0;

    F_PWM_ACT_1 = 0;
    F_PWM_ACT_2 = 0;

    // F_PWM1_EN = 0;
    // F_PWM2_EN = 0;
}



/**
 * @brief   	计算输出电压
 * @param   	vout_adc：输出电压ADC值
 * @param   	adc_bg：额定电压ADC值
 * @retval  	输出电压（mV）
 * @note        输出电压 = 输出电压ADC值*1200/额定电压ADC值
 * @warning 
 */
uint16_t cal_out_vout(uint16_t vout_adc, uint16_t adc_bg)
{
	uint16_t temp;
	temp = ((uint32_t)(vout_adc)*1180/adc_bg);
	return temp;
}



/**
 * @brief   	计算PWM占空比
 * @param   	V_volt：输出电压（mV）
 * @param   	t_pwr：目标功率（mW）
 * @retval  	PWM占空比
 * @note        PWM占空比 = 目标功率/输出电压^2
 * @warning 
 */
uint8_t cal_out_heat_duty(uint16_t V_volt, uint32_t t_pwr)
{
	uint32_t temp;
	temp = (t_pwr/V_volt/V_volt);

	if(temp < 2)
		temp = 2;
	if(temp >= Heat_PWM_Duty_MAX)
		temp = Heat_PWM_Duty_MAX;
	
	return (uint8_t)(temp);
}


uint32_t TARGET_TAB_[2]={POWER_POWER,NORMAL_POWER,};      // 目标功率表
uint8_t smoke_test_flag = 0;
/**
 * @brief 检测抽吸
 * @param  None
 * @retval None
 * @note   
 * @warning 
 */
void Puff_Function(void)
{
    static uint8_t timecnt;

    if(F_CHARGE_IN || F_DEVICE_ON_OFF == DEVICE_OFF) return;     // 充电中不允许抽烟,设备关闭时不允许抽烟
    if((ui_index == UI_DEVICE_ON)&&(ui_step < 2)) return;       // 有动画显示期间不能抽烟

    if(MIC == 1)         // 检测到吸烟动作
    // if(smoke_test_flag)
    {
        if(++timecnt < 3);
        else
        {
            if(F_PUFF_ON == 0)      // 刚进入吸烟状态
            {
                F_PUFF_ON = 1;

                if(ui_index != UI_SMOKE)    // 如果已经在抽吸，不重复执行，防止吸烟时的咪头气流不稳定抖动
                {
                    F_HEAT_ON = 1;
                    smoke_time=0;
                    HeatStep = HEAT_STEP_OFF;
                    UI_Index_Set(UI_SMOKE, WorkTime_10mS_Cnt_SET_S(3));
                    F_LOADSHORT = 0;
                    F_PUFF_MIC = 1;
                    F_PWM1_EN = 0;
                    F_PWM2_EN = 0;
                    TARGET_TAB_[OUT_MODE_NOR] = NORMAL_POWER;
                    TARGET_TAB_[OUT_MODE_POWER] = POWER_POWER;      // 通过数组来赋值时，需要再次初始化，只在定义的时候初始化，会失败导致下面的功率赋值出现问题
                    if(out_mode == OUT_MODE_POWER)
                    {
                        F_PWM1_EN = 1;
                        F_PWM2_EN = 1;
                    }
                    else
                    {
                        if(F_HEATER_SWITCH) F_PWM1_EN = 1;
                        else F_PWM2_EN = 1;
                    }
                }
            }
        }
    }
    else
    {
        if(timecnt) timecnt--;
        else
        {
            if(F_PUFF_ON)
            {
                F_PUFF_ON = 0;      // 吸烟动作结束
                
                if(ui_index==UI_SMOKE)      // 
                {
                    UI_Index_Set(UI_SMOKE_STOP, WorkTime_10mS_Cnt_SET_S(1));
                    if(BAT_Level <= 10)     // 低电量提示
                    {
                        UI_Index_Set(UI_LOW_BAT, WorkTime_10mS_Cnt_SET_S(2));
                    }
                }
                F_HEAT_ON = 0;
                HeatStep = HEAT_STEP_OFF;
                FlagSmoke = Reset_Value_Normal;
                PWM_ALL_Off();
                F_PWM1_EN = 0;
                F_PWM2_EN = 0;
                F_HEATER_SWITCH = !F_HEATER_SWITCH;         // 抽吸结束后切换加热方向             
            }
        }
    }
}


/**
 * @brief 备份短路数据
 * @param None
 * @retval None
 * @note   
 * @warning 
 */
void Data_Backup_Short(void)
{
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
}


// /**
// * @brief 从短路数据中恢复
// * @param  None
// * @retval None
// * @note   
// * @warning 
// */
// void Data_Download_Short(void)
// {
// uint32_t buff;

// 	BAT_Level=(uint8_t)(BAT_Level_Reset);

// 	buff=NoInit_buff;
// 	if(buff&((uint32_t)0x01))
// 		F_DEVICE_ON_OFF=DEVICE_ON;
// 	if(buff&((uint32_t)0x02))
// 		F_DISCREET_IN=1;
// 	buff>>=8;
// 	out_mode=(uint8_t)(buff);
// }

/**
 * @brief 跳转开路设置
 * @param  None
 * @retval None
 * @note   
 * @warning 
 */
void Goto_Open_Set(void)
{
	F_HEAT_ON=0;
	PWM_ALL_Off();
    F_LOADSHORT = 1;
	HeatStep=HEAT_STEP_OFF;
	UI_Index_Set(UI_OPEN_LOAD,WorkTime_10mS_Cnt_SET_S(2));
	F_HEAT_CHK_R=0;
}

/**
 * @brief 跳转短路设置
 * @param  None
 * @retval None
 * @note   
 * @warning 
 */
void Goto_Short_Set(void)
{
	F_HEAT_ON=0;
	PWM_ALL_Off();
    F_LOADSHORT = 1;
    FlagSmoke = Reset_Value_Normal;
	HeatStep=HEAT_STEP_OFF;
	UI_Index_Set(UI_SHORT,WorkTime_10mS_Cnt_SET_S(2));
	F_HEAT_CHK_R=0;
}




uint16_t smoke_time;
uint16_t buff1;
uint16_t buff2;
volatile uint16_t Buff_mV_1;
volatile uint16_t Buff_mV_2;
uint8_t pwmstep=0;

void Heat_Function(void)
{
    uint16_t Buff_mV;
    uint32_t target_power_buff;
    uint16_t bg_volt_ad;

    /* 检测是否吸烟 */
    Puff_Function();

    /* 进行PWM判断和输出 */
    switch(HeatStep)
    {
        case HEAT_STEP_OFF:
        {
            PWM_ALL_Off();
            F_HEAT_CHK_R = 0;

            if(F_HEAT_ON)
            {
                HeatStep = HEAT_STEP_CHK_R;
            }
        }
        break;
        case HEAT_STEP_CHK_R:
        {
            HeatStep = HEAT_STEP_PWM;
            
            /* 工作之前检测电池电压，小于3.3V，直接电量置零 */
            /* 不需要在空闲期间一直检测，而是在工作前一刻检测就行 */
            if(bat_volt < Voltage_V_To_mV(3.300))
                BAT_Level = 0;
            if(BAT_Level <= 0)
            {
                F_HEAT_ON = 0;
                HeatStep = HEAT_STEP_OFF;
                UI_Index_Set(UI_LOW_BAT_ALARM, WorkTime_10mS_Cnt_SET_S(2));
                PWM_ALL_Off();
                return;
            }

            /* 检测加密烟弹是否接入 */
            if(F_LOAD_TOUCH == 0)
            {
                Goto_Open_Set();
                return;
            }

            target_power_buff = TARGET_TAB_[out_mode];

            F_HEAT_CHK_R = 1;       // 检测进行中

            LED_PIN_ALL_Input();        // 隔离LED驱动,避免对短路/开路检测的干扰,在LED_Drv中也有检测标志位判断,在检测期间不会驱动LED
            bsp_delay_100us(2);

#if(LOAD_OPEN_DETECT_IO)        // 是否开启开路检测
            PIN_ADC1_SET_WAKEUP();
            PIN_ADC2_SET_WAKEUP();
            PWM1_HEAT_OFF();         // 关闭PWM输出
            PWM2_HEAT_OFF();         // 关闭PWM输出
            bsp_delay_100us(5);
            if(ADC1 == 1 || ADC2 == 1)      // 开路检测,有负载的话会拉低IO
            {
                Goto_Open_Set();
                return; 
            }
            PIN_ADC1_SET_ADC();
            PIN_ADC2_SET_ADC();     // 返回ADC设置
#endif

            bsp_delay_100us(1);
            FlagSmoke = Reset_Value_Short;				//LVR复位标志位
            PWM1_HEAT_ON();         // 开启PWM输出
            PWM2_HEAT_ON();
            ADC_Sample(ADC1_CH_P2_1, 0);   // 利用转换来延时
            buff1 = ADC_Sample(ADC1_CH_P2_1,0);
            ADC_Sample(ADC2_CH_P1_5, 0);   // 利用转换来延时
            buff2 = ADC_Sample(ADC2_CH_P1_5,0);

#if(LOAD_SHORT_DETECT_IO)        // 是否开启短路检测
            if(buff1 < LOW_OR_SHORT_AD_CHECK_R || buff2 < LOW_OR_SHORT_AD_CHECK_R)
            {
                Goto_Short_Set();
                return;
            }
            // if(buff1 > LOW_OR_OPEN_AD_WORK || buff2 > LOW_OR_OPEN_AD_WORK)
            // {
            //     Goto_Open_Set();
            //     return;
            // }
#endif
            PWM1_HEAT_OFF();
            PWM2_HEAT_OFF();
            FlagSmoke = Reset_Value_Normal;

            Buff_mV = bat_volt;
            heat_pwm1_duty=cal_out_heat_duty(Buff_mV, target_power_buff);
            heat_on_time[0] = heat_pwm1_duty/2;
            heat_on_time[1] = heat_on_time[0];
            cur_heat_on_time[0] = heat_on_time[0];
            heat_pwm2_duty=cal_out_heat_duty(Buff_mV, target_power_buff);
            heat_on_time[2] = heat_pwm2_duty;
            heat_on_time[3] = heat_on_time[2];
            cur_heat_on_time[1] = heat_on_time[2];
            
            F_HEAT_CHK_R = 0;   // 检测完毕
        }
        break;
        case HEAT_STEP_PWM:
        {
            target_power_buff = TARGET_TAB_[out_mode];
            bg_volt_ad = ADC_Sample(ADC_CH_BG,1);
        /* 计算功率输出占空比 */
        if(pwmstep==0) // 20ms更新一次
        {
            Buff_mV_1 = cal_out_vout(buff1, bg_volt_ad);
            Buff_mV_2 = cal_out_vout(buff2, bg_volt_ad);

        }
        else if(pwmstep==2)
        {
            heat_pwm1_duty = cal_out_heat_duty(Buff_mV_1, target_power_buff);
            heat_pwm2_duty = cal_out_heat_duty(Buff_mV_2, target_power_buff);
        }
        else
        {
            pwmstep=0;
        }

        /* 检测吸烟是否超时 */
        if(smoke_time >= 1000)
        {
            smoke_time = 0;
            F_HEAT_ON = 0;
            HeatStep = HEAT_STEP_OFF;
            PWM_ALL_Off();
            UI_Index_Set(UI_SMOKE_TIME_OUT, WorkTime_10mS_Cnt_SET_S(2));
        }
    }
    break;
    }
}



#define LOW_OR_SHORT_AD_WORK 3600//3750//3895//3900

/**
 * @brief 持续获得负载电压的AD值
 * @param   None
 * @retval  None
 * @note   同时判断输出时是否短路
 * @warning 
 */
void Load_AD_Function(void)
{
uint16_t adbuff1;
uint16_t adbuff2;

	if((2<=heat_pwm_cnt)&&((heat_pwm_cnt+3)<(cur_heat_on_time[0])))
	{
		if(F_PWM_ACT_1)
		{
			adbuff1=ADC_Sample(ADC1_CH_P2_1, 0);
			if(adbuff1<LOW_OR_SHORT_AD_WORK)
			{
				adbuff1=ADC_Sample(ADC1_CH_P2_1, 0);
				if(adbuff1<LOW_OR_SHORT_AD_WORK)
				{
					Goto_Short_Set();
				}
			}

			if(heat_pwm_cnt>=10)
			{
				if(F_PWM_ACT_GET_AD==1)
				{
					F_PWM_ACT_GET_AD=0;
                    buff1 = ADC_Sample(ADC1_CH_P2_1,0);
				}
			}
		}
	}

    if((2<=heat_pwm_cnt)&&((heat_pwm_cnt+3)<(cur_heat_on_time[1])))
    {
        if(F_PWM_ACT_2)
        {
            adbuff2=ADC_Sample(ADC2_CH_P1_5, 0);
            if(adbuff2<LOW_OR_SHORT_AD_WORK)
            {
                Goto_Short_Set();
            }
        }

        if(heat_pwm_cnt>=10)
        {
            if(F_PWM_ACT_GET_AD==1)
            {
                F_PWM_ACT_GET_AD=0;
                buff2 = ADC_Sample(ADC2_CH_P1_5,0);
            }
        }
    }
}



/**
 * @brief 检测工作中电池是否过低
 * @param   None
 * @retval  None
 * @note   电池电压低于2.95V时，认为电池过低
 * @warning 
 */
void lowbat_check(void)
{
    uint16_t temp;
    static uint8_t bat_low_cnt = 0;
    static uint8_t bat_low_filter_cnt = 0;
    static uint16_t low_sum_bat_adc = 0;

    if(HeatStep == HEAT_STEP_PWM && F_LOADSHORT == 0 && smoke_time < 1000)
    {
        temp = ADC_Sample(ADC_CH_BG,1);
        low_sum_bat_adc += temp;
        bat_low_cnt++;
        if(bat_low_cnt >= 8)
        {
            bat_low_cnt = 0;
            low_sum_bat_adc >>= 3;
            temp = cal_out_bat_volt(low_sum_bat_adc);   // 电池电压值
            // temp = 2945;
            low_sum_bat_adc = 0;

            if(temp < 2950)
            {
                bat_low_filter_cnt++;
                if(bat_low_filter_cnt >= 5)
                {
                    BAT_Level = 0;
                    F_HEAT_ON = 0;
                    PWM_ALL_Off();
                    HeatStep = HEAT_STEP_OFF;
                    UI_Index_Set(UI_LOW_BAT_ALARM,WorkTime_10mS_Cnt_SET_S(2));
                }
            }
        }
    }
}

