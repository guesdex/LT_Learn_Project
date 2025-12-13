#include "n32g45x.h"
#include "Standby_Mode.h"
#include "Mode_Fun.h"
#include "_Communicate_with_Panel.h"
#include "WaterFlow.h"
#include "NTC.h"
#include "Relay.h"



/**
 * @brief 待机模式函数
 * @param 无
 * @retval 无
 */
void Standby_Fun(void)
{
	u16 WaterPump_Status_L_temp = WaterFlow.Status_L * WATERPUMP_RUNTIME_L;
	if (Compressor.Open_time > 120000)		// 压缩机开启时间需要大于120s
	{
		Compressor_OFF(); 
		Fan_OFF(); 				// 风机需要同步压缩机关闭，不能先关
	}
	if (WaterFlow.Status_L == 0)
	{
		WaterPump_ON(); // 待机时开启水泵
	}
	else
	{
		WaterFlow.Runtime++;
		if (WaterFlow.Run_flag == 1 && (WaterFlow.Runtime == WaterPump_Status_L_temp)) // 运行L分钟后，关闭水泵
		{
			WaterFlow.Runtime = 0;
			WaterPump_OFF();
		}
		else if (WaterFlow.Run_flag == 0 && (WaterFlow.Runtime == WaterPump_Status_L_temp)) // 停止L分钟后，开启水泵
		{
			WaterFlow.Runtime = 0;
			WaterPump_ON();
		}
	}
}

