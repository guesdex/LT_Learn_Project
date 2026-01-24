#include "bsp_iwdg.h"
#include "main.h"



/*  看门狗定时器预分频时间选择
00: 512ms WDT overflow rate
01: 256ms WDT overflow rate
10: 128ms WDT overflow rate
11: 64ms WDT overflow rate   
*/
/**
 * @brief 初始化看门狗定时器
 * @param 无
 * @retval 无
 * @note   512ms的溢出时间
 * @warning 
 */
void bsp_iwdg_init(void)
{
    WDTPSC0; //512ms

    AUX2 = (AUX2 & ~AUX2_WDTE_MASK) | (2 << AUX2_WDTE_POS);			       
    //0 disable； 2 enable WDT Enable in Fast/Slow, Disable in Idle/Stop MODE；   3 enable
    CLRWDT = 1;                      //设置以清除看门狗定时器，
}


