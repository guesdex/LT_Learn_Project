#include "bsp_adc.h"
#include "main.h"




void bsp_adc_init(void)
{
    //选择不同的分频数
    OPTION = (OPTION&~OPTION_ADCKS_MASK)|ADCKS_sys_8;          // adc分频8
    SET_ADVREFS_VBG1;                                            // ADC参考电压选择 VBG1，默认2.0V

    //IO配置成ADC模式
    SET_REG_BITS(P2MOD10,P20MOD,PIN_L_MODE_ADC);        // P2.0 配置为ADC模式
    SET_REG_BITS(P1MOD54,P15MOD,PIN_H_MODE_ADC);        // P1.5 配置为ADC模式
}



unsigned int adc_get_value(unsigned char channel)  
{                             
    unsigned int  adc_temp = 0;
    unsigned char temp=0;
    unsigned int  temph=0;
    unsigned int  templ=0; 

    temp  =  ADCHSEL&~ADCHS_ADCHS_MASK;
    ADCHSEL =  temp | (channel<<ADCHS_ADCHS_POS) ;  //ADC通道选择

    ADSOC = 1;                 //启动ADC转换

    while(ADSOC);           

    templ = ADCDL;             // ADC数据位3~0
    temph = ADCDH;             // ADC数据位11~4

    adc_temp  = (temph<<4) &0xff0;
    adc_temp |= (templ>>4);

    return adc_temp ;	
}


