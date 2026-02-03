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
#define	 SCKTYPE_SIRC		    CLKCTL=(CLKCTL&0x7F)
#define	 SCKTYPE_SXT		    CLKCTL=(CLKCTL|0x80)    // P2.2 and P2.3
#define	 SELFCK_SLOW		    CLKCTL=(CLKCTL&0xFB)
#define	 SELFCK_FAST		    CLKCTL=(CLKCTL|0x04)
#define  STPPCK_OPEN    	    CLKCTL=(CLKCTL|0x10)
#define  STPPCK_OFF    	        CLKCTL=(CLKCTL&0xEF)
#define	 STPFCK_OPEN		    CLKCTL=(CLKCTL|0x08)
#define	 STPFCK_OFF		        CLKCTL=(CLKCTL&0xF7)
#define	 FCKTYPE_FIRC		    CLKCTL=(CLKCTL|0xAF)
#define	 FCKTYPE_FXT		    CLKCTL=(CLKCTL&0xAF)|0X40

#define	 SYSCLOCK_DIV_16		CLKCTL=(CLKCTL&0xFC)
#define	 SYSCLOCK_DIV_4		    CLKCTL=(CLKCTL&0xFC)|0x01
#define	 SYSCLOCK_DIV_2		    CLKCTL=(CLKCTL&0xFC)|0x02
#define	 SYSCLOCK_DIV_1		    CLKCTL=(CLKCTL&0xFC)|0x03

//--------------------------- GPIO 引脚模式设置相关寄存器 -----------------------------
#define  PORT0                      0
#define  PORT1                      1
#define  PORT2                      2
#define  PORT3                      3


#define PIN_L_Mode_OD_IPU           0x00     // 开漏输出模式，带有内部上拉电阻。
#define PIN_L_Mode_OD               0x01     // 纯开漏输出模式，无内部电阻。
#define PIN_L_Mode_ADC              0x03     // 模数转换（ADC）模式，适用于模拟信号输入。
#define PIN_L_Mode_OD_IPD           0x04     // 开漏输出模式，带有内部下拉电阻。
#define PIN_L_Mode_PP               0x06     // 推挽输出模式。
#define PIN_L_Mode_AF               0x07     // 复用功能模式，通常用于特殊外设功能。
#define PIN_L_Mode_OD_IPU_WAKEUP    0x08     // 开漏输出模式，带有内部上拉电阻，支持唤醒功能。
#define PIN_L_Mode_OD_WAKEUP        0x09     // 纯开漏输出模式，支持唤醒功能。
#define PIN_L_Mode_OD_IPD_WAKEUP    0x0C     // 开漏输出模式，带有内部下拉电阻，支持唤醒功能。
#define PIN_L_Mode_COM              0x0F     //LCD 1/2BIAS

#define	 PIN_H_Mode_OD_IPU	  		  0x00     // 开漏输出模式，带有内部上拉电阻。
#define	 PIN_H_Mode_OD 		  		  0x10     // 纯开漏输出模式，无内部电阻。
#define	 PIN_H_Mode_ADC		  		  0x30     // 模数转换（ADC）模式，适用于模拟信号输入。
#define	 PIN_H_Mode_OD_IPD	  		  0x40     // 开漏输出模式，带有内部下拉电阻。
#define	 PIN_H_Mode_PP		  		  0x60     // 推挽输出模式。
#define	 PIN_H_Mode_AF 		  		  0x70     // 复用功能模式，通常用于特殊外设功能。
#define	 PIN_H_Mode_OD_IPU_WAKEUP	  0x80     // 开漏输出模式，带有内部上拉电阻，支持唤醒功能。
#define	 PIN_H_Mode_OD_WAKEUP 		  0x90     // 纯开漏输出模式，支持唤醒功能。
#define	 PIN_H_Mode_OD_IPD_WAKEUP	  0xC0     // 开漏输出模式，带有内部下拉电阻，支持唤醒功能。
#define	 PIN_H_Mode_COM		  		  0xF0     //LCD 1/2BIAS



//----------------------- LVR/LVD 设置相关寄存器 -----------------------------
#define  LVDSEL_DISABLE             LVCTL &= 0xF0
#define  LVDSEL_2200mV              LVCTL &= 0xF0;LVCTL |= 0x01
#define  LVDSEL_2300mV              LVCTL &= 0xF0;LVCTL |= 0x02
#define  LVDSEL_2450mV              LVCTL &= 0xF0;LVCTL |= 0x03
#define  LVDSEL_2600mV              LVCTL &= 0xF0;LVCTL |= 0x04
#define  LVDSEL_2750mV              LVCTL &= 0xF0;LVCTL |= 0x05
#define  LVDSEL_2900mV              LVCTL &= 0xF0;LVCTL |= 0x06
#define  LVDSEL_3000mV              LVCTL &= 0xF0;LVCTL |= 0x07
#define  LVDSEL_3150mV              LVCTL &= 0xF0;LVCTL |= 0x08
#define  LVDSEL_3300mV              LVCTL &= 0xF0;LVCTL |= 0x09
#define  LVDSEL_3450mV              LVCTL &= 0xF0;LVCTL |= 0x0A
#define  LVDSEL_3600mV              LVCTL &= 0xF0;LVCTL |= 0x0B
#define  LVDSEL_3700mV              LVCTL &= 0xF0;LVCTL |= 0x0C
#define  LVDSEL_3850mV              LVCTL &= 0xF0;LVCTL |= 0x0D
#define  LVDSEL_4000mV              LVCTL &= 0xF0;LVCTL |= 0x0E
#define  LVDSEL_4150mV              LVCTL |= 0x0F

#define  PDOWN_LVD_DISABLE          LVCTL |= 0x10
#define  PDOWN_LVR_DISABLE          LVCTL |= 0x20
#define  LVDHYS_DISABLE             LVCTL &= 0xBF
#define  LVDHYS_ENABLE              LVCTL |= 0x40


/* 定时器初始化相关 */
#define FRC_HZ				16000000           // 快时钟系统主频为 16M
#define FRC_DIV				1                  // 系统时钟分频系数
#define CLK_US              50             // 50us
#define TIME_RELOAD_50US        (unsigned int)(65536-(((FRC_HZ/FRC_DIV)/2/1000)*CLK_US/1000))   //精度更高

#define Time_1mS_Cnt_SET_S(x) (uint16_t)(x*1000)        // 1ms进入一次，x秒为转换的工作时间
#define Time_2mS_Cnt_SET_S(x) (uint16_t)(x*500)         // 2ms进入一次，x秒为转换的工作时间
#define Time_10mS_Cnt_SET_S(x) (uint16_t)(x*100)        // 10ms进入一次，x秒为转换的工作时间
#define WorkTime_10mS_Cnt_SET_S(x) (uint16_t)(x*100)    // 10ms进入一次，x秒为转换的工作时间


//--------------------------- WDT 设置相关寄存器 -----------------------------
#define		WDTPSC_00		0x00	  	//00: 96ms WDT overflow rate
#define		WDTPSC_01		0x10		//01: 192ms WDT overflow rate
#define		WDTPSC_10 		0x20		//10: 768ms WDT overflow rate
#define		WDTPSC_11		0x30		//11: 1536ms WDT overflow rate


/***************************** 3. 类型定义（typedef/枚举/结构体）**********************/


/***************************** 4. 外部变量声明 ****************************************/


/***************************** 5. 函数声明 ********************************************/
void Delay_16nop(void);
void bsp_delay_ms(unsigned int ms);
void bsp_delay_100us(unsigned int us);
void bsp_clock_init(void);
void bsp_gpio_init(void);
void bsp_timer0_init(void);
void bsp_timer2_init(void);
void bsp_timer3_init(void);
void bsp_lvd_iwdg_init(void);

void sys_init(void);

#endif

