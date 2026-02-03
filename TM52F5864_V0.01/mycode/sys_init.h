/************************************************************************************
 * @file    	sys_init.h
 * @brief   	初始化头文件
 * @author  	Jie
 * @version 	1.0
 * @date    	2026-1-09
 * @note    
 ***********************************************************************************/
#ifndef __SYS_INIT_H__
#define __SYS_INIT_H__

/***************************** 1. 包含头文件 ****************************************/


/***************************** 2. 宏定义 ********************************************/

//----------------------- 系统时钟SYSCLK设置相关寄存器 --------------------------
#define	 SCKTYPE_SIRC		    CLKCON=(CLKCON&0x7F)
#define	 SCKTYPE_SXT		    CLKCON=(CLKCON|0x80)    // P2.2 and P2.3
#define	 SELFCK_SLOW		    CLKCON=(CLKCON&0xFB)
#define	 SELFCK_FAST		    CLKCON=(CLKCON|0x04)
#define  STPPCK_OPEN    	    CLKCON=(CLKCON|0x10)
#define  STPPCK_OFF    	        CLKCON=(CLKCON&0xEF)
#define	 STPFCK_OPEN		    CLKCON=(CLKCON|0x08)
#define	 STPFCK_OFF		        CLKCON=(CLKCON&0xF7)
#define	 STPSCK_OPEN		    CLKCON=(CLKCON|0x20)
#define	 STPSCK_OFF		        CLKCON=(CLKCON&0xDF)

#define	 SYSCLOCK_DIV_16		CLKCON=(CLKCON&0xFC)
#define	 SYSCLOCK_DIV_4		    CLKCON=(CLKCON&0xFC)|0x01
#define	 SYSCLOCK_DIV_2		    CLKCON=(CLKCON&0xFC)|0x02
#define	 SYSCLOCK_DIV_1		    CLKCON=(CLKCON|0x03)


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


/* 定时器初始化相关 */
#define FRC_HZ				16588800           // 快时钟系统主频为 16.5888M
#define FRC_DIV				1                  // 系统时钟分频系数
#define CLK_US        50             // 50us
#define TIME_RELOAD_50US        (unsigned int)(65536-(((FRC_HZ/FRC_DIV)/2/1000)*CLK_US/1000))   //精度更高

#define Time_1mS_Cnt_SET_S(x) (uint16_t)(x*1000)        // 1ms进入一次，x秒为转换的工作时间
#define Time_2mS_Cnt_SET_S(x) (uint16_t)(x*500)         // 2ms进入一次，x秒为转换的工作时间
#define Time_10mS_Cnt_SET_S(x) (uint16_t)(x*100)        // 10ms进入一次，x秒为转换的工作时间
#define WorkTime_10mS_Cnt_SET_S(x) (uint16_t)(x*100)    // 10ms进入一次，x秒为转换的工作时间


/***************************** 3. 类型定义（typedef/枚举/结构体）**********************/


/***************************** 4. 外部变量声明 ****************************************/


/***************************** 5. 函数声明 ********************************************/
void bsp_clock_init(void);
void bsp_gpio_init(void);
void bsp_timer0_init(void);
void bsp_timer2_init(void);
void bsp_timer3_init(void);
void bsp_lvd_iwdg_init(void);

void sys_init(void);

#endif

