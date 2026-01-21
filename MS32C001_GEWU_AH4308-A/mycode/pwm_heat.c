#include "main.h"
#include "prj.h"


uint32_t BAT_Level_Reset __attribute__ ((at(0x200005D8)));
uint32_t NoInit_buff __attribute__ ((at(0x200005DC)));


void Heat_PWM_Init(void)
{
    /* Enable GPIOA clock */
    LL_IOP_GRP1_EnableClock(LL_IOP_GRP1_PERIPH_GPIOA);

    /* Configure PA5 in output mode */
    LL_GPIO_SetPinMode(PORT_PWM, PIN_PWM, LL_GPIO_MODE_OUTPUT);

    /* Default (after reset) is no pull */
    LL_GPIO_SetPinPull(PORT_PWM, PIN_PWM, LL_GPIO_PULL_UP);
}




uint16_t Battery_Voltage_mV;
Heater_STEP HeatStep;


#define ADC1_CHANNEL LL_ADC_CHANNEL_3

#define OUT_VOLTAGE_mv_5  3600
#define OUT_VOLTAGE_mv_4  3200
#define OUT_VOLTAGE_mv_3  2800
#define OUT_VOLTAGE_mv_2  2500
#define OUT_VOLTAGE_mv_1  2200


#define DUTY_MAX    128

#define BATTERY_VOLTAGE 4200
#define ADC_GetValue LL_ADC_GetValue(ADC1)


Out_Mode_Def Out_Mode;

// void Heat_PWM_Out(Out_Mode_Def Out_Mode)
// {
//     uint16_t AD_Ref;
//     uint16_t AD_Voltage;
//     AD_Ref = APP_AdcConvert(LL_ADC_CHANNEL_VREFINT);
//     // AD_Voltage = APP_AdcConvert(ADC1_CHANNEL);
//     Battery_Voltage_mV = Bat_Voltage_mV_Calculate(AD_Ref);

//     switch(Out_Mode)
//     {
//         case OUT_MODE_1:
//             PWM_Duty_Calc = 0;
//             break;
//         case OUT_MODE_2:
//             PWM_Duty_Calc = PWM_Duty_Calculate_V_Avg(OUT_VOLTAGE_mv_1, Battery_Voltage_mV, DUTY_MAX);
//             break;
//         case OUT_MODE_3:
//             PWM_Duty_Calc = PWM_Duty_Calculate_V_Avg(OUT_VOLTAGE_mv_2, Battery_Voltage_mV, DUTY_MAX);
//             break;
//         case OUT_MODE_4:
//             PWM_Duty_Calc = PWM_Duty_Calculate_V_Avg(OUT_VOLTAGE_mv_3, Battery_Voltage_mV, DUTY_MAX);
//             break;
//         case OUT_MODE_5:
//             PWM_Duty_Calc = PWM_Duty_Calculate_V_Avg(OUT_VOLTAGE_mv_4, Battery_Voltage_mV, DUTY_MAX);
//             break;
//         case OUT_MODE_6:
//             PWM_Duty_Calc = PWM_Duty_Calculate_V_Avg(OUT_VOLTAGE_mv_5, Battery_Voltage_mV, DUTY_MAX);
//             break;
//         default:
//             break;
//     }
// }


uint8_t Heat_PWM_Cnt = 0;
uint8_t Heat_PWM_Duty_Buff;
uint8_t Heat_PWM_Duty;

void Heat_PWM_Drv()
{
    if(F_HEAT_CHK_R)
    {
        Heat_PWM_Cnt=0;
		return;//在检测阻值时不能进入此程序
    }
    if(HeatStep==HEAT_STEP_OFF) return;


    if(F_HEAT_ON)
    {
        if(F_HEAT_ON_INIT == 0)         // 刚进入初始化占空比
        {
            F_HEAT_ON_INIT = 1;
            Heat_PWM_Duty_Buff = Heat_PWM_Duty;     //
        }

        if(++Heat_PWM_Cnt >= DUTY_MAX)
        {
            Heat_PWM_Cnt = 0;
            F_PWM_ACT_GET_AD = 1;
            Heat_PWM_Duty_Buff = Heat_PWM_Duty;     // 一个周期重新赋值，更新占空比
        }
        
        if(Heat_PWM_Cnt < Heat_PWM_Duty_Buff)
        {
            PWM_HEAT_ON();
            F_PWM_ACT_1 = 1;
        }
        else
        {
            PWM_HEAT_OFF();
            F_PWM_ACT_1 = 0;
        }
    }
    else
    {
        Heat_PWM_Cnt = 0;
        F_PWM_ACT_1 = 0;
        F_HEAT_ON_INIT = 0;
        PWM_HEAT_OFF();
    }

}


void PWM_ALL_Off()
{
    PWM_HEAT_OFF();

    Heat_PWM_Duty = 0;

    F_PWM_ACT_1 = 0;
}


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
    if(MIC_READ())         // 检测到吸烟动作
//    if(smoke_test_flag)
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

                if((Dis_Index == Dis_Index_Device_On)&&(Display_Step < 2)) return; // 有动画显示期间不能抽烟

                if(Dis_Index != Dis_Index_Smoke)    // 如果已经在抽吸，不重复执行
                {
                    F_HEAT_ON = 1;
                    Smoke_Time=0;
                    HeatStep = HEAT_STEP_OFF;
                    Dis_Index_Set(Dis_Index_Smoke, WorkTime_10mS_Cnt_SET_S(3));
                    F_PRE_HEAT = 0;
                    F_PUFF_MIC = 1;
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


/**
 * @brief 备份短路数据
 * @param None
 * @retval None
 * @note   
 * @warning 
 */
void Data_Backup_Short(void)
{
uint32_t buff;

	BAT_Level_Reset=(uint32_t)(BAT_Level);//保存电量值，在短路复位时保存使用
	
	buff=(uint32_t)(Out_Mode);
	buff<<=8;
	if(F_DEVICE_ON_OFF==DEVICE_ON)
		buff|=(uint32_t)0x01;
	if(F_DISCREET_IN)
		buff|=(uint32_t)0x02;
	NoInit_buff=buff;
}


/**
 * @brief 从短路数据中恢复
 * @param  None
 * @retval None
 * @note   
 * @warning 
 */
void Data_Download_Short(void)
{
uint32_t buff;

	BAT_Level=(uint8_t)(BAT_Level_Reset);

	buff=NoInit_buff;
	if(buff&((uint32_t)0x01))
		F_DEVICE_ON_OFF=DEVICE_ON;
	if(buff&((uint32_t)0x02))
		F_DISCREET_IN=1;
	buff>>=8;
	Out_Mode=(uint8_t)(buff);
}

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


#define VoltageOffset 40
const uint16_t TARGET_TAB_[]={2800+40+80,3200+40+65,3600+40+25};      // 目标功率表
#define PREHART_POWER (1700+VoltageOffset+100)          // 预热模式功率

#define LOAD_OPEN_DETECT_IO 1
#define LOAD_SHORT_DETECT_IO 1
//3.6V->0.36R:3843;0.6R:3950;0.26R:3738;0R:501
#define LOW_OR_SHORT_AD_CHECK_R 3865//3850//3930//3950//3960//4096//

uint16_t Smoke_Time;
uint16_t Load1_AD_tab[4];
volatile uint16_t Buff_mV_1;

uint8_t BlinkerCnt;         // 抽烟超时计数

void Heat_Function(void)
{
    uint16_t target_power_buff;
    uint16_t Buff_mV;
    uint16_t buff1;
    static uint8_t pwmstep=0;

    /* 检测是否吸烟 */
    Puff_Function();

    /* 备份短路之前数据 */
    Data_Backup_Short();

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
                Dis_Index_Set(Dis_Index_LowBat, WorkTime_10mS_Cnt_SET_S(2));
                PWM_ALL_Off();
                return;
            }

            if(F_PRE_HEAT)      // 预热模式
            {
                target_power_buff = PREHART_POWER;
            }
            else    // 正常模式
            {
                target_power_buff = TARGET_TAB_[Out_Mode];
            }

            F_HEAT_CHK_R = 1;

            LED_PIN_ALL_Input();        // 隔离LED驱动,避免对短路/开路检测的干扰,在LED_Drv中也有检测标志位判断,在检测期间不会驱动LED
            APP_uDelay(200);

#if(LOAD_OPEN_DETECT_IO)        // 是否开启开路检测

            LL_GPIO_SetPinMode(PORT_ADC1, PIN_ADC1, LL_GPIO_MODE_INPUT);        // 对检测IO设置上拉输入
            LL_GPIO_SetPinPull(PORT_ADC1, PIN_ADC1, LL_GPIO_PULL_UP);
            PWM_HEAT_OFF();         // 关闭PWM输出
            APP_uDelay(500);
            if(LL_GPIO_IsInputPinSet(PORT_ADC1, PIN_ADC1))      // 开路检测,有负载的话会拉低IO
            {
                Goto_Open_Set();
                LL_GPIO_SetPinMode(PORT_ADC1, PIN_ADC1, LL_GPIO_MODE_ANALOG);   // 回到ADC设置
                LL_GPIO_SetPinPull(PORT_ADC1, PIN_ADC1, LL_GPIO_PULL_NO);
                return;
            }
            LL_GPIO_SetPinMode(PORT_ADC1, PIN_ADC1, LL_GPIO_MODE_ANALOG);   // 回到ADC设置
            LL_GPIO_SetPinPull(PORT_ADC1, PIN_ADC1, LL_GPIO_PULL_NO);

#endif

            APP_uDelay(100);
            PWM_HEAT_ON();         // 开启PWM输出
            APP_AdcConvert(ADC1_CHANNEL);   // 利用转换来延时
            Load1_AD_tab[0] = APP_AdcConvert(ADC1_CHANNEL);

#if(LOAD_SHORT_DETECT_IO)        // 是否开启短路检测
            if(Load1_AD_tab[0] < LOW_OR_SHORT_AD_CHECK_R)
            {
                Goto_Short_Set();
                return;
            }
#endif
            Load1_AD_tab[1] = APP_AdcConvert(ADC1_CHANNEL);
            Load1_AD_tab[2] = APP_AdcConvert(ADC1_CHANNEL);
            Load1_AD_tab[3] = APP_AdcConvert(ADC1_CHANNEL);

            PWM_HEAT_OFF();

#if(LOAD_SHORT_DETECT_IO)        // 是否开启短路检测
            buff1=0;
            buff1+=Load1_AD_tab[0];
            buff1+=Load1_AD_tab[1];
            buff1+=Load1_AD_tab[2];
            buff1+=Load1_AD_tab[3];
            buff1>>=2;

            if(buff1 < LOW_OR_SHORT_AD_CHECK_R)
            {
                Goto_Short_Set();
                return;
            }
#endif
            Buff_mV = Bat_Voltage_mV_Static;
            Heat_PWM_Duty=PWM_Duty_Calculate_V_RMS(target_power_buff, Buff_mV, Heat_PWM_Duty_MAX);

            F_HEAT_CHK_R = 0;   // 检测完毕
        }
        break;
        case HEAT_STEP_PWM:
        {
            /* 判断是否需要预热 */
            if(F_PRE_HEAT)      // 预热模式
            {
                target_power_buff = PREHART_POWER;
            }
            else    // 正常模式
            {
                target_power_buff = TARGET_TAB_[Out_Mode];
            }

            /* 计算功率输出占空比 */
            if(F_TIME_10MS)
			{
				if(pwmstep==0)
				{
					
				}
				else if(pwmstep==1)
				{
					buff1=0;
					buff1+=Load1_AD_tab[0];
					buff1+=Load1_AD_tab[1];
					buff1+=Load1_AD_tab[2];
					buff1+=Load1_AD_tab[3];
					buff1>>=2;
					Buff_mV_1=Voltage_mV_Calculate_1(Bat_Voltage_Static_AD, buff1, _Vref_mV);
				}
				else if(pwmstep==2)
				{
					Heat_PWM_Duty=PWM_Duty_Calculate_V_RMS(target_power_buff, Buff_mV_1, Heat_PWM_Duty_MAX);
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
                if(++Smoke_Time >= 700)
                {
                    Smoke_Time = 0;
                    F_HEAT_ON = 0;
                    HeatStep = HEAT_STEP_OFF;
                    PWM_ALL_Off();
                    Dis_Index_Set(Dis_Index_Smoke_TimeOut, WorkTime_10mS_Cnt_SET_S(3));
                    BlinkerCnt++;
                }
            }

            // /* 检测电池是否过低 */
            // if(BAT_Level<=0)
			// {
			// 	F_HEAT_ON=0;
			// 	HeatStep=HEAT_STEP_OFF;
			// 	Dis_Index_Set(Dis_Index_LowBat,WorkTime_10mS_Cnt_SET_S(2));
			// 	PWM_ALL_Off();
			// }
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
uint16_t adbuff;
uint8_t i;

	if((2<=Heat_PWM_Cnt)&&((Heat_PWM_Cnt+3)<(Heat_PWM_Duty_Buff)))
	{
		if(F_PWM_ACT_1)
		{
			adbuff=APP_AdcConvert(ADC1_CHANNEL);
			if(adbuff<LOW_OR_SHORT_AD_WORK)//3000)
			{
				adbuff=APP_AdcConvert(ADC1_CHANNEL);
				if(adbuff<LOW_OR_SHORT_AD_WORK)//3000)
				{
					Goto_Short_Set();

					i=0;
					Tx_Buff[i++]=0x33;
					Tx_Buff[i++]=(adbuff>>8);
					Tx_Buff[i++]=(adbuff&0xff);
					Tx_Length=i;
				}
			}

			if(Heat_PWM_Cnt>=10)
			{
				if(F_PWM_ACT_GET_AD==1)
				{
					F_PWM_ACT_GET_AD=0;
					Load1_AD_tab[3]=Load1_AD_tab[2];
					Load1_AD_tab[2]=Load1_AD_tab[1];
					Load1_AD_tab[1]=Load1_AD_tab[0];
					Load1_AD_tab[0]=adbuff;
				}
			}
		}
	}
}
