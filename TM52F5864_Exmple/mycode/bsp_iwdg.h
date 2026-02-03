/************************************************************************************
 * @file    	bsp_iwdg.h
 * @brief   	IWDG 驱动头文件
 * @author  	Jie
 * @version 	1.0
 * @date    	2026-1-21
 * @note    
 ***********************************************************************************/
#ifndef __BSP_IWDG_H__
#define __BSP_IWDG_H__

/***************************** 1. 包含头文件 ****************************************/


/***************************** 2. 宏定义 ********************************************/
//----------------------- LVR/LVD 设置相关寄存器 -----------------------------
#define  LVR_ENABLE             LVRCON &= ~LVRPD
#define  LVR_DISABLE            LVRCON |= LVRPD
#define  LVRSEL_1650mV          LVRCON &= 0xF0
#define  LVRSEL_1790mV          LVRCON &= 0xF0;LVRCON |= 0x01
#define  LVRSEL_1940mV          LVRCON &= 0xF0;LVRCON |= 0x02
#define  LVRSEL_2090mV          LVRCON &= 0xF0;LVRCON |= 0x03
#define  LVRSEL_2240mV          LVRCON &= 0xF0;LVRCON |= 0x04
#define  LVRSEL_2380mV          LVRCON &= 0xF0;LVRCON |= 0x05
#define  LVRSEL_2530mV          LVRCON &= 0xF0;LVRCON |= 0x06
#define  LVRSEL_2680mV          LVRCON &= 0xF0;LVRCON |= 0x07
#define  LVRSEL_2830mV          LVRCON &= 0xF0;LVRCON |= 0x08
#define  LVRSEL_2970mV          LVRCON &= 0xF0;LVRCON |= 0x09
#define  LVRSEL_3120mV          LVRCON &= 0xF0;LVRCON |= 0x0A
#define  LVRSEL_3270mV          LVRCON &= 0xF0;LVRCON |= 0x0B
#define  LVRSEL_3420mV          LVRCON &= 0xF0;LVRCON |= 0x0C
#define  LVRSEL_3560mV          LVRCON &= 0xF0;LVRCON |= 0x0D
#define  LVRSEL_3710mV          LVRCON &= 0xF0;LVRCON |= 0x0E
#define  LVRSEL_3860mV          LVRCON |= 0x0F

#define  LVD_ENABLE             LVDCON &= ~LVDPD
#define  LVD_DISABLE            LVDCON |= LVDPD
#define  LVDHYS_DISABLE         LVDCON &= ~LVDHYS
#define  LVDHYS_ENABLE          LVDCON |= LVDHYS
#define  LVDSEL_1920mV          LVDCON &= 0xF0
#define  LVDSEL_2070mV          LVDCON &= 0xF0;LVDCON |= 0x01
#define  LVDSEL_2220mV          LVDCON &= 0xF0;LVDCON |= 0x02
#define  LVDSEL_2360mV          LVDCON &= 0xF0;LVDCON |= 0x03
#define  LVDSEL_2510mV          LVDCON &= 0xF0;LVDCON |= 0x04
#define  LVDSEL_2660mV          LVDCON &= 0xF0;LVDCON |= 0x05
#define  LVDSEL_2810mV          LVDCON &= 0xF0;LVDCON |= 0x06
#define  LVDSEL_2950mV          LVDCON &= 0xF0;LVDCON |= 0x07
#define  LVDSEL_3100mV          LVDCON &= 0xF0;LVDCON |= 0x08
#define  LVDSEL_3250mV          LVDCON &= 0xF0;LVDCON |= 0x09
#define  LVDSEL_3400mV          LVDCON &= 0xF0;LVDCON |= 0x0A
#define  LVDSEL_3540mV          LVDCON &= 0xF0;LVDCON |= 0x0B
#define  LVDSEL_3690mV          LVDCON &= 0xF0;LVDCON |= 0x0C
#define  LVDSEL_3840mV          LVDCON &= 0xF0;LVDCON |= 0x0D
#define  LVDSEL_3990mV          LVDCON &= 0xF0;LVDCON |= 0x0E
#define  LVDSEL_4130mV          LVDCON |= 0x0F
#define  LVDDT_DISABLE          LVDDT  &= 0xC0
#define  LVDDT_16T_DIV_FRC(x)   do{LVDDT &= 0xC0;LVDDT |= (x);}while(0)     // x取值1~63，TLVD=0.96 us，设置时间=TLVD*x

/***************************** 3. 类型定义（typedef/枚举/结构体）**********************/


/***************************** 4. 外部变量声明 ****************************************/


/***************************** 5. 函数声明 ********************************************/
void bsp_lvd_iwdg_init(void);

#endif

