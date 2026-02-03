#include "main.h"
#include "prj.h"


// uint32_t BAT_Level_Reset __attribute__ ((at(0xEE10)));
// uint32_t NoInit_buff __attribute__ ((at(0xEE20)));


void bsp_pwm_heat_init(void)
{
    PWM1_HEAT_OFF();
    PWM2_HEAT_OFF();
    P3MOD54 = P3MOD54 & 0xF0 | PIN_L_MODE_PP;       // P3.4 配置为推挽输出
    P1MOD32 = P1MOD32 & 0xF0 | PIN_L_MODE_PP;       // P1.2 配置为推挽输出
}


uint16_t Battery_Voltage_mV;
Heater_STEP HeatStep;


#define ADC1_CHANNEL 0x13
#define ADC2_CHANNEL 0x14

#define DUTY_MAX    128

#define BATTERY_VOLTAGE 4200


xdata volatile uint8_t Out_Mode;


uint8_t Heat_PWM1_Cnt = 0;
uint8_t Heat_PWM1_Duty_Buff;
uint8_t Heat_PWM1_Duty;

uint8_t Heat_PWM2_Cnt = 0;
uint8_t Heat_PWM2_Duty_Buff;
uint8_t Heat_PWM2_Duty;


void Heat_PWM_Drv(void)
{
    if(F_HEAT_CHK_R)
    {
        Heat_PWM2_Cnt=0;
		return;//在检测阻值时不能进入此程序
    }
    if(HeatStep==HEAT_STEP_OFF) return;

    if(F_HEAT_ON)
    {
        if(F_HEAT_ON_INIT == 0)         // 刚进入初始化占空比
        {
            F_HEAT_ON_INIT = 1;
            Heat_PWM2_Duty_Buff = Heat_PWM2_Duty;
            Heat_PWM1_Duty_Buff = Heat_PWM1_Duty;
        }

        if(++Heat_PWM1_Cnt >= DUTY_MAX)
        {
            Heat_PWM1_Cnt = 0;
            F_PWM_ACT_GET_AD = 1;
            Heat_PWM1_Duty_Buff = Heat_PWM1_Duty;     // 一个周期重新赋值，更新占空比
        }

        if(++Heat_PWM2_Cnt >= DUTY_MAX)
        {
            Heat_PWM2_Cnt = 0;
            F_PWM_ACT_GET_AD = 1;
            Heat_PWM2_Duty_Buff = Heat_PWM2_Duty;     // 一个周期重新赋值，更新占空比
        }
        

        if(F_PWM1_EN && Heat_PWM1_Cnt < Heat_PWM1_Duty_Buff)
        {
            PWM1_HEAT_ON();
            F_PWM_ACT_1 = 1;
        }
        else
        {
            PWM1_HEAT_OFF();
            F_PWM_ACT_1 = 0;
        }
        if(F_PWM2_EN && Heat_PWM2_Cnt < Heat_PWM2_Duty_Buff)
        {
            PWM2_HEAT_ON();
            F_PWM_ACT_2 = 1;
        }
        else
        {
            PWM2_HEAT_OFF();
            F_PWM_ACT_2 = 0;
        }
    }
    else
    {
        Heat_PWM1_Cnt = 0;
        F_PWM_ACT_1 = 0;
        F_HEAT_ON_INIT = 0;
        PWM1_HEAT_OFF();
//        F_PWM1_EN = 0;
        Heat_PWM2_Cnt = 0;
        F_PWM_ACT_2 = 0;
        F_HEAT_ON_INIT = 0;
        PWM2_HEAT_OFF();
//        F_PWM2_EN = 0;
    }

}


void PWM_ALL_Off()
{
    PWM1_HEAT_OFF();
    PWM2_HEAT_OFF();

    Heat_PWM1_Duty = 0;
    Heat_PWM2_Duty = 0;
    
    F_PWM_ACT_1 = 0;
    F_PWM_ACT_2 = 0;

//    F_PWM1_EN = 0;
//    F_PWM2_EN = 0;
}



/**
 * @brief   	计算PWM占空比
 * @param   	Target_Power_mW：目标功率（mW）
 * @param   	Max_Power_mW：最大功率（mW）
 * @param   	Max_Duty：最大占空比
 * @retval  	PWM占空比
 * @note        PWM占空比 = 目标功率/最大功率*最大占空比
 * @warning 
 */
uint8_t PWM_Duty_Calculate(uint32_t Target_Power_mW, uint16_t V_volt)
{
uint32_t buff;

	buff=0;
	buff=(Target_Power_mW/V_volt/V_volt);
	if(buff < 20)
		buff = 20;
	if(buff > Heat_PWM_Duty_MAX)
		buff = Heat_PWM_Duty_MAX;

	return (uint8_t)(buff);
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
//   if(MIC == 1)         // 检测到吸烟动作
   if(smoke_test_flag)
    {
        if(++timecnt < 3);
        else
        {
            if(F_PUFF_ON == 0)      // 刚进入吸烟状态
            {
                F_PUFF_ON = 1;

                if(Dis_Index == Dis_Index_PowerUp) return;  // 上电期间不能抽烟
                if(Dis_Index == Dis_Index_Short) return;    // 短路提示时不能抽烟
                if(F_DEVICE_ON_OFF == DEVICE_OFF) return;    // 设备关闭时不能抽烟

                if((Dis_Index == Dis_Index_Device_On)&&(Display_Step < 2) || (Dis_Index == Dis_Index_Device_Off)) return; // 有动画显示期间不能抽烟

                if(Dis_Index != Dis_Index_Smoke)    // 如果已经在抽吸，不重复执行
                {
                    F_HEAT_ON = 1;
                    Smoke_Time=0;
                    HeatStep = HEAT_STEP_OFF;
                    Dis_Index_Set(Dis_Index_Smoke, WorkTime_10mS_Cnt_SET_S(3));
                    if(BAT_Level <= 10)     // 低电量提示
                    {
                        Dis_Index_Set(Dis_Index_LowBat, WorkTime_10mS_Cnt_SET_S(2));
                    }
                    F_PUFF_MIC = 1;
                    F_PWM1_EN = 1;
                    F_PWM2_EN = 1;
                    if(Out_Mode == OUT_MODE_POWER)
                    {
                        TARGET_TAB_[OUT_MODE_POWER] = POWER_POWER;      // 通过数组来赋值时，需要再次初始化，只在定义的时候初始化，会失败导致下面的功率赋值出现问题
                    }
                    else
                    {
                        TARGET_TAB_[OUT_MODE_NOR] = NORMAL_POWER;
                        F_HEATER_SWITCH = !F_HEATER_SWITCH;
                        if(F_HEATER_SWITCH) F_PWM1_EN = 0;
                        else F_PWM2_EN = 0;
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
                
                if(Dis_Index==Dis_Index_Smoke)      // 
                {
                    Dis_Index_Set(Dis_Index_Smoke_Stop, WorkTime_10mS_Cnt_SET_S(1));
                    F_HEAT_ON = 0;
                    HeatStep = HEAT_STEP_OFF;
                    PWM_ALL_Off();
                }
                else
                {
                    F_HEAT_ON = 0;
                    HeatStep = HEAT_STEP_OFF;
                    PWM_ALL_Off();
                }
            }
        }
    }
}


// /**
//  * @brief 备份短路数据
//  * @param None
//  * @retval None
//  * @note   
//  * @warning 
//  */
// void Data_Backup_Short(void)
// {
// uint32_t buff;

// 	BAT_Level_Reset=(uint32_t)(BAT_Level);//保存电量值，在短路复位时保存使用
	
// 	buff=(uint32_t)(Out_Mode);
// 	buff<<=8;
// 	if(F_DEVICE_ON_OFF==DEVICE_ON)
// 		buff|=(uint32_t)0x01;
// 	if(F_DISCREET_IN)
// 		buff|=(uint32_t)0x02;
// 	NoInit_buff=buff;
// }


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
// 	Out_Mode=(uint8_t)(buff);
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
	HeatStep=HEAT_STEP_OFF;
	Dis_Index_Set(Dis_Index_Open_Load,WorkTime_10mS_Cnt_SET_S(2));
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
	HeatStep=HEAT_STEP_OFF;
	Dis_Index_Set(Dis_Index_Short,WorkTime_10mS_Cnt_SET_S(2));
	F_HEAT_CHK_R=0;
}




uint16_t Smoke_Time;
uint16_t buff1;
uint16_t buff2;
volatile uint16_t Buff_mV_1;
volatile uint16_t Buff_mV_2;

void Heat_Function(void)
{
    uint16_t Buff_mV;
    uint32_t target_power_buff;
    uint32_t power_max,power1_max,power2_max;
    static uint8_t pwmstep=0;

    /* 检测是否吸烟 */
    Puff_Function();

    // /* 备份短路之前数据 */
    // Data_Backup_Short();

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
            if(Bat_Voltage_mV_Static < Voltage_V_To_mV(3.300))
                BAT_Level = 0;
            if(BAT_Level <= 0)
            {
                F_HEAT_ON = 0;
                HeatStep = HEAT_STEP_OFF;
                Dis_Index_Set(Dis_Index_LowBat_Alarm, WorkTime_10mS_Cnt_SET_S(2));
                PWM_ALL_Off();
                return;
            }


            // if(Out_Mode == OUT_MODE_POWER) target_power_buff = POWER_POWER;
            // else if(Out_Mode == OUT_MODE_NOR) target_power_buff = NORMAL_POWER;
            target_power_buff = TARGET_TAB_[Out_Mode];

            F_HEAT_CHK_R = 1;

            LED_PIN_ALL_Input();        // 隔离LED驱动,避免对短路/开路检测的干扰,在LED_Drv中也有检测标志位判断,在检测期间不会驱动LED
            bsp_delay_100us(2);

#if(LOAD_OPEN_DETECT_IO)        // 是否开启开路检测
            ADC1 = 1;
            ADC2 = 1;
            SET_REG_BITS(P2MOD10,P20MOD,PIN_L_MODE_OD_IPU);
            SET_REG_BITS(P1MOD54,P15MOD,PIN_H_MODE_OD_IPU);
            PWM1_HEAT_OFF();         // 关闭PWM输出
            PWM2_HEAT_OFF();         // 关闭PWM输出
            bsp_delay_100us(5);
            if(ADC1 == 1 || ADC2 == 1)      // 开路检测,有负载的话会拉低IO
            {
                Goto_Open_Set();
                SET_REG_BITS(P2MOD10,P20MOD,PIN_L_MODE_ADC);   // 回到ADC设置
                SET_REG_BITS(P1MOD54,P15MOD,PIN_H_MODE_ADC);
                return;
            }
            SET_REG_BITS(P2MOD10,P20MOD,PIN_L_MODE_ADC);   // 回到ADC设置
            SET_REG_BITS(P1MOD54,P15MOD,PIN_H_MODE_ADC);

#endif

            bsp_delay_100us(1);
            PWM1_HEAT_ON();         // 开启PWM输出
            PWM2_HEAT_ON();
            ADC_Sample(ADC1_CHANNEL, 0);   // 利用转换来延时
            buff1 = ADC_Sample(ADC1_CHANNEL,0);
            ADC_Sample(ADC2_CHANNEL, 0);   // 利用转换来延时
            buff2 = ADC_Sample(ADC2_CHANNEL,0);

#if(LOAD_SHORT_DETECT_IO)        // 是否开启短路检测
            if(buff1 < LOW_OR_SHORT_AD_CHECK_R || buff2 < LOW_OR_SHORT_AD_CHECK_R)
            {
                Goto_Short_Set();
                return;
            }
#endif
            PWM1_HEAT_OFF();
            PWM2_HEAT_OFF();

            Buff_mV = Bat_Voltage_mV_Static;
            Heat_PWM1_Duty=PWM_Duty_Calculate(target_power_buff, Buff_mV);
            Heat_PWM2_Duty=PWM_Duty_Calculate(target_power_buff, Buff_mV);

            F_HEAT_CHK_R = 0;   // 检测完毕
        }
        break;
        case HEAT_STEP_PWM:
        {

            // if(Out_Mode == OUT_MODE_POWER) target_power_buff = POWER_POWER;
            // else if(Out_Mode == OUT_MODE_NOR) target_power_buff = NORMAL_POWER;
            target_power_buff = TARGET_TAB_[Out_Mode];

            /* 计算功率输出占空比 */
            if(F_TIME_10MS)
			{
				if(pwmstep==0)
				{
					
				}
				else if(pwmstep==1)
				{
					Buff_mV_1 = Voltage_mV_Calculate_1(Bat_Voltage_Static_AD, buff1, _Vref_mV);
                    Buff_mV_2 = Voltage_mV_Calculate_1(Bat_Voltage_Static_AD, buff2, _Vref_mV);

				}
				else if(pwmstep==2)
				{
					Heat_PWM1_Duty = PWM_Duty_Calculate(target_power_buff, Buff_mV_1);
                    Heat_PWM2_Duty = PWM_Duty_Calculate(target_power_buff, Buff_mV_2);
				}
				else
				{
					pwmstep=0;
				}
				pwmstep++;
			}

            /* 检测吸烟是否超时 */
            if(F_TIME_10MS)
            {
                if(++Smoke_Time >= 1000)
                {
                    Smoke_Time = 0;
                    F_HEAT_ON = 0;
                    HeatStep = HEAT_STEP_OFF;
                    PWM_ALL_Off();
                    Dis_Index_Set(Dis_Index_Smoke_TimeOut, WorkTime_10mS_Cnt_SET_S(2));
                }
            }

            /* 检测电池是否过低 */
            if(BAT_Level<=0)
			{
				F_HEAT_ON=0;
				HeatStep=HEAT_STEP_OFF;
				Dis_Index_Set(Dis_Index_LowBat_Alarm,WorkTime_10mS_Cnt_SET_S(2));
				PWM_ALL_Off();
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
 * @note   
 * @warning 
 */
void Load_AD_Function(void)
{
uint16_t adbuff1;
uint16_t adbuff2;

	if((2<=Heat_PWM1_Cnt)&&((Heat_PWM1_Cnt+3)<(Heat_PWM1_Duty_Buff)))
	{
		if(F_PWM_ACT_1)
		{
			adbuff1=ADC_Sample(ADC1_CHANNEL, 0);
            adbuff2=ADC_Sample(ADC2_CHANNEL, 0);
			if(adbuff1<LOW_OR_SHORT_AD_WORK || adbuff2<LOW_OR_SHORT_AD_WORK)//3000)
			{
				adbuff1=ADC_Sample(ADC1_CHANNEL, 0);
                adbuff2=ADC_Sample(ADC2_CHANNEL, 0);
				if(adbuff1<LOW_OR_SHORT_AD_WORK || adbuff2<LOW_OR_SHORT_AD_WORK)//3000)
				{
					Goto_Short_Set();
					// i=0;
					// Tx_Buff[i++]=0x33;
					// Tx_Buff[i++]=(adbuff>>8);
					// Tx_Buff[i++]=(adbuff&0xff);
					// Tx_Length=i;
				}
			}

			if(Heat_PWM1_Cnt>=10)
			{
				if(F_PWM_ACT_GET_AD==1)
				{
					F_PWM_ACT_GET_AD=0;
                    buff1 = ADC_Sample(ADC1_CHANNEL,1);
                    buff2 = ADC_Sample(ADC2_CHANNEL,1);
				}
			}
		}
	}
}
