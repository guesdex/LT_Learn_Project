#include "n32g430.h"
#include "calibrate.h"
#include "bsp_config.h"
#include "sq52201_iic.h"
#include "sys_delay.h"
#include "calibrate_flash.h"
#include <stdlib.h>



__IO zero_calibrate_t s_zero_calibrate;
__IO u8 zero_calibrate_flag = 0;
__IO int32_t current_raw_60A = 0;
__IO int32_t real_current_60A = 0;
__IO int32_t current_raw_100A = 0;
__IO int32_t real_current_100A = 0;



/**
 * @brief 执行0A状态下的零点校准
 * @param pos: 0: 放电状态 1: 充电状态
 * @retval None
 * @note   None
 * @warning None
 */
void sq52201_zero_calibrate_0A(u8 pos)
{
    u8 i;
    int32_t raw = 0;
    for(i=0;i<10;i++)
    {

#if WWDG_DEBUG
	WWDG_Feed(WWDG_DEBUG_NUM);
#endif

        raw += (int32_t)sq52201_read_reg(0x04);
        systick_delay_ms(10);
    }
    if(pos == 0)
    {
        s_zero_calibrate.zero_data0 = (int16_t)((float)raw / 10.0f);        // mA
        zero_calibrate_flag = 1;
    }
    else if(pos == 1)
    {
        s_zero_calibrate.zero_data1 = (int16_t)((float)raw / 10.0f);        // mA
        zero_calibrate_flag = 2;
    }
}



/**
 * @brief 执行60A状态下的零点校准
 * @param real_current: 实际电流值
 * @retval None
 * @note   None
 * @warning None
 */
void sq52201_zero_calibrate_60A(int16_t real_current)
{
    u8 i;
    int32_t raw = 0;
    real_current_60A = real_current;
    for(i=0;i<10;i++)
    {

#if WWDG_DEBUG
	WWDG_Feed(WWDG_DEBUG_NUM);
#endif

        raw += (int32_t)sq52201_read_reg(0x04);
        systick_delay_ms(10);
    }
    current_raw_60A = (int16_t)((float)raw / 10.0f);        // mA
}



/**
 * @brief 执行100A状态下的零点校准
 * @param real_current: 实际电流值
 * @retval None
 * @note   None
 * @warning None
 */
void sq52201_zero_calibrate_100A(int16_t real_current)
{
    u8 i;
    int32_t raw = 0;
    real_current_100A = real_current;
    for(i=0;i<10;i++)
    {

#if WWDG_DEBUG
	WWDG_Feed(WWDG_DEBUG_NUM);
#endif
        raw += (int32_t)sq52201_read_reg(0x04);
        systick_delay_ms(10);
    }
    current_raw_100A = (int16_t)((float)raw / 10.0f);        // mA

    if(real_current_100A > 0 && real_current_60A > 0 && (abs(current_raw_100A) > abs(current_raw_60A)))
    {
        s_zero_calibrate.zero_k = (float)(real_current_100A - real_current_60A) / (float)(abs(current_raw_100A - current_raw_60A));
        zero_calibrate_flag = 3;
        s_zero_calibrate.zero_flag = 0x01;
    }
}


/**
 * @brief 清除零点校准数据
 * @param None
 * @retval None
 * @note   None
 * @warning None
 */
void sq52201_zero_calibrate_erase(void)
{
    zero_calibrate_flag = 4;
    s_zero_calibrate.zero_flag = 0x00;
    s_zero_calibrate.zero_data0 = 0;
    s_zero_calibrate.zero_data1 = 0;
    s_zero_calibrate.zero_k = 1.0f;
}



/**
 * @brief 初始化零点校准数据
 * @param None
 * @retval None
 * @note   从Flash里读取校准数据
 * @warning None
 */
void sq52201_zero_calibrate_init(void)
{
    sq52201_calibrate_data_read_flash();

    /* 如果校准数据不存在，写入默认值 */
	if (s_zero_calibrate.zero_flag == 0xFFFF)
	{
		s_zero_calibrate.zero_flag = 0x0;
		s_zero_calibrate.zero_data0 = 0x0;
		s_zero_calibrate.zero_data1 = 0x0;
		s_zero_calibrate.zero_k = 1.0f;
		sq52201_calibrate_data_write_flash();
	}
}





