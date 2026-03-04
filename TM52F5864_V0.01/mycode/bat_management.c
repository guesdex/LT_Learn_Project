#include "main.h"
#include "prj.h"


volatile uint16_t bat_volt;		// 电池电压（mV）



/* 电池电压百分比表 */
code const uint16_t BAT_LEV_TAB[10] = {
	// BAT_0_VOLT_D,
	BAT_10_VOLT,
	BAT_20_VOLT,
	BAT_30_VOLT,
	BAT_40_VOLT,
	BAT_50_VOLT,
	BAT_60_VOLT,
	BAT_70_VOLT,
	BAT_80_VOLT,
	BAT_90_VOLT,
	BAT_100_VOLT,
};


/**
 * @brief  计算电池电压
 * @param  adc_bg：额定电压adc值
 * @retval 输出电池电压值（mV）
 * @note   None
 * @warning None
 */
uint16_t cal_out_bat_volt(uint16_t adc_bg)
{
	// u16 temp;
	// temp = 4915200UL/adc_bg;
	// //temp -= 50;//100 30
	// return temp;
    return (1180UL*4096UL)/adc_bg;
}



/**
* @brief   	根据电源电压计算电池电量等级
* @param   	cur_bat_volt：当前电池电压（mV）
* @retval  	temp：电池电量等级
* @note        根据当前电池电压（mV），计算电池电量等级，线性计算
* @warning     无
*/
uint8_t get_cur_bat_lev(uint16_t cur_bat_volt)
{
	uint8_t i;
	uint16_t temp0;
	uint8_t temp;
	uint16_t temp1;
	uint16_t test_reg;
	uint8_t test_reg1;

	for(i=0; i<10; i++)
	{
		if(cur_bat_volt < BAT_LEV_TAB[i])			// 找到电压对应的电池等级
		{
			break;
		}
	}
	temp = i*10;
	if(i < 10)
	{
		if(i == 0)
		{
			if(cur_bat_volt > BAT_0_VOLT_D)
			{
				temp0 = BAT_10_VOLT_D - BAT_0_VOLT_D;
				temp1 = cur_bat_volt - BAT_0_VOLT_D;
				temp1 *= 10;
				temp1 /= temp0;
				temp += temp1;
			}
		}
		else
		{
			test_reg1 = BAT_LEV_TAB[i] - BAT_LEV_TAB[i-1];
			test_reg = cur_bat_volt - BAT_LEV_TAB[i-1];
			test_reg *= 10;
			test_reg /= test_reg1;
			temp += test_reg;
		}
	}
	return temp;
}



/**
 * @brief  获取初始电池电量等级
 * @param  None
 * @retval 初始电池电量等级
 * @note   None
 * @warning None
 */
uint8_t get_init_bat_lev(void)
{
	uint8_t i;
	uint16_t temp;
	temp = ADC_Sample(ADC_CH_BG,1);
	bat_volt  = cal_out_bat_volt(temp);
	//bat_volt += 30;	//50; //120;
	i = get_cur_bat_lev(bat_volt);

	// if(i==BAT_Level_MAX)
	// {
	// 	if(bat_volt>Voltage_V_To_mV(4.120))
	// 	{//如果电压较高，则保持100%电量显示
			
	// 	}
	// 	else
	// 	{//如果电压较低，则下降一个%百分比
	// 		if(i>1)i-=1;
	// 	}
	// }
	return i;
}



/**
 * @brief  计算电池电量等级
 * @param  None
 * @retval None
 * @note   None
 * @warning None
 */
void cal_bat_lev(void)
{
	static uint8_t bat_chk_deb = 0;		// 电池电压滤波防抖计数
	static uint16_t sum_adc_bat;
	static uint16_t max_adc_bat;
	static uint16_t min_adc_bat;
	static uint16_t bat_timecnt = 0;
	uint16_t temp;
	uint32_t bat_chk_volt;
	uint8_t i;

	if(HeatStep == HEAT_STEP_PWM) return;	// 当充电状态有吸烟，电量不增加

	/* 电池电压滤波检测 */
	temp = ADC_Sample(ADC_CH_BG,1);
	if(bat_chk_deb)
	{
		if(max_adc_bat<temp) max_adc_bat = temp;
		if(min_adc_bat>temp) min_adc_bat = temp;
		sum_adc_bat += temp;
		bat_chk_deb++;
		if(bat_chk_deb>=10)
		{
			bat_chk_deb = 0;
			sum_adc_bat -= max_adc_bat;
			sum_adc_bat -= min_adc_bat;
			sum_adc_bat >>= 3;
			bat_volt = cal_out_bat_volt(sum_adc_bat);

			/* 检测时间间隔10*10ms */
			if(F_CHARGE_IN)
			{
				/* 充电状态下，电池电压减去110mV，是去掉充电状态下的电压误差 */
				bat_chk_volt = bat_volt - 110;
				i = get_cur_bat_lev(bat_chk_volt);

				if(CHARGE_STATUS == 1)
				{
					if(bat_timecnt < 0xffff) bat_timecnt++;
					if(bat_timecnt >= 100)		// 10s
					{
						bat_timecnt = 0;
						if(BAT_Level < BAT_Level_MAX) BAT_Level++;
					}
				}
				else
				{
					if(i > BAT_Level)
					{
						if(bat_timecnt < 0xffff) bat_timecnt++;
						if(bat_chk_volt >= BAT_100_VOLT)	// 判断电池是否已充满，未充满检测时间较长
							temp = 150;			// 15s
						else
							temp = 300;			// 30s
						if(bat_timecnt >= temp)
						{
							bat_timecnt = 0;
							if(BAT_Level < BAT_Level_MAX) BAT_Level++;
						}
					}
					else
					{
						bat_timecnt = 0;
					}
				}
			}
			/* 充电头未插入 */
			else
			{
				i = get_cur_bat_lev(bat_volt);
				if(res_time)
				{
					BAT_Level = i;
				}
				if(i < BAT_Level)
				{
					if(bat_timecnt < 0xffff) bat_timecnt++;
					if(bat_timecnt >= 15)		// 1.5s
					{
						bat_timecnt = 0;
						if(i < BAT_Level) BAT_Level --;
					}
				}
				else
				{
					bat_timecnt = 0;
				}
			}
		}
	}
	else
	{
		max_adc_bat = temp;
		min_adc_bat = temp;
		sum_adc_bat = temp;
		bat_chk_deb++;
	}
}

