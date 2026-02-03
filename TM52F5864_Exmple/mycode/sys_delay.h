/************************************************************************************
 * @file    	sys_delay.h
 * @brief   	系统延时头文件
 * @author  	Jie
 * @version 	1.0
 * @date    	2026-1-5
 * @note    
 ***********************************************************************************/
#ifndef __SYS_DELAY_H__
#define __SYS_DELAY_H__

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

#define delay_10nop() \
	do{												\
		_nop_();_nop_();_nop_();_nop_();_nop_();	 \
		_nop_();_nop_();_nop_();_nop_();_nop_();	\
	}while(0)
/***************************** 3. 类型定义（typedef/枚举/结构体）**********************/


/***************************** 4. 外部变量声明 ****************************************/


/***************************** 5. 函数声明 ********************************************/
void Delay_16nop(void);
void bsp_clock_init();
void bsp_delay_ms(unsigned int ms);
void bsp_delay_100us(unsigned int us);

#endif

