#ifndef __TM52F5864_BSP_H__
#define __TM52F5864_BSP_H__


#define delay_10nop() \
	do{												\
		_nop_();_nop_();_nop_();_nop_();_nop_();	 \
		_nop_();_nop_();_nop_();_nop_();_nop_();	\
	}while(0)

	
/* œµÕ≥øÏ÷”16.5888 MHz/2*/
void bsp_clock_init();

void bsp_delay_ms(unsigned int ms);
void bsp_delay_100us(unsigned int us);

#endif
