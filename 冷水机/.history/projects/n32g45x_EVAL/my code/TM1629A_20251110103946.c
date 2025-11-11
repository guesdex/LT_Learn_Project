#include "n32g45x.h"
#include "TM1629A.h"
#include "delay.h"


u8 TM1629A_send_flag = 0;
u8 LED_buff[16] = {0};      // LED显示缓冲区，16字节对应16个SEG，每个字节的8位对应8个GRID，1点亮，0熄灭

const u8 LED_Nixie_Char[20] = {0x3f,0x06,0x5b,0x4f,0x66,0x6d,0x7d,0x07,
	0x7f,0x6f,0x77,0x7c,0x39,0x5e,0x79,0x71,
	0x80,0x73,0x6d,0x76};                  // 数码管字符编码，0~9,A-F及无显示,P,S,M

void GPIO_Pin_Toggle(GPIO_Module* GPIOx, uint16_t pin)
{
    GPIOx->POD ^= pin;
}

void GPIO_UP(GPIO_Module* GPIOx, uint16_t Pin)
{
    GPIOx->PBSC = Pin;
}
/**
 * @brief  Turns selected Led Off.
 * @param GPIOx x can be A to G to select the GPIO port.
 * @param Pin This parameter can be GPIO_PIN_0~GPIO_PIN_15.
 */
void GPIO_DOWN(GPIO_Module* GPIOx, uint16_t Pin)
{
    GPIOx->PBC = Pin;
}


void TM1629A_GPIO_Init()
{
    GPIO_InitType GPIO_InitStructure;
    GPIO_ConfigPinRemap(GPIO_RMP_SW_JTAG_SW_ENABLE, ENABLE);        // PB3, PB4 和 PA15为调试端口，要配置GPIO需要重映射
    RCC_EnableAPB2PeriphClk(RCC_APB2_PERIPH_GPIOB | RCC_APB2_PERIPH_GPIOA, ENABLE);

    GPIO_InitStructure.Pin = GPIO_PIN_15;
    GPIO_InitStructure.GPIO_Speed = GPIO_Speed_50MHz;
    GPIO_InitStructure.GPIO_Mode  = GPIO_Mode_Out_PP;
    GPIO_InitPeripheral(GPIOA, &GPIO_InitStructure);    

    GPIO_InitStructure.Pin = GPIO_PIN_5 | GPIO_PIN_4 | GPIO_PIN_3;
    GPIO_InitStructure.GPIO_Speed = GPIO_Speed_50MHz;
    GPIO_InitStructure.GPIO_Mode  = GPIO_Mode_Out_PP;
    GPIO_InitPeripheral(GPIOB, &GPIO_InitStructure);


    GPIO_DOWN(GPIOA,GPIO_PIN_15);
    GPIO_DOWN(GPIOB,GPIO_PIN_3);
    GPIO_DOWN(GPIOB,GPIO_PIN_4);
    GPIO_DOWN(GPIOB,GPIO_PIN_5);

}
//void GPIOA_init(void)
//{
//GPIO_InitType GPIO_InitStructure;

//	GPIO_ConfigPinRemap(GPIO_RMP_SW_JTAG_SW_ENABLE, ENABLE);
//	
//	RCC_EnableAPB2PeriphClk(RCC_APB2_PERIPH_GPIOA, ENABLE);

//	GPIO_InitStructure.Pin        =GPIO_PIN_12|GPIO_PIN_15;
//	GPIO_InitStructure.GPIO_Mode  = GPIO_Mode_Out_PP;
//	GPIO_InitStructure.GPIO_Speed = GPIO_Speed_50MHz;
//	GPIO_InitPeripheral(GPIOA, &GPIO_InitStructure);

//	GPIO_DOWN(GPIOA,GPIO_PIN_12);
//	GPIO_DOWN(GPIOA,GPIO_PIN_15);
//	
////    GPIO_SetBits(GPIOA, GPIO_PIN_15);
////        uint8_t level_high = (GPIO_ReadOutputDataBit(GPIOA, GPIO_PIN_15) == SET) ? 1 : 0;
////        USART_SendData(USART2, level_high);
//}

//void GPIOB_init(void)
//{
//GPIO_InitType GPIO_InitStructure;

//	RCC_EnableAPB2PeriphClk(RCC_APB2_PERIPH_GPIOB, ENABLE);

//	
//	GPIO_ConfigPinRemap(GPIO_RMP_SW_JTAG_SW_ENABLE, ENABLE); 
//	
//	GPIO_InitStructure.Pin        = GPIO_PIN_3|GPIO_PIN_4|GPIO_PIN_5;
//	GPIO_InitStructure.GPIO_Mode  = GPIO_Mode_Out_PP;
//	GPIO_InitStructure.GPIO_Speed = GPIO_Speed_50MHz;
//	GPIO_InitPeripheral(GPIOB, &GPIO_InitStructure);	
//	
//	GPIO_DOWN(GPIOB,GPIO_PIN_3);
//  GPIO_DOWN(GPIOB,GPIO_PIN_4);
//	GPIO_DOWN(GPIOB,GPIO_PIN_5);
//}


void TM1629A_SPI_Drive(u8 byte)                     // 向TM1629A发送一个字节
{
    u8 i;
    for(i=0;i<8;i++)
    {
		LED_W_DIO(byte & 0x01);
        LED_W_CLK(1);
        byte = byte >> 1;
        LED_W_CLK(0);
    }
}


void TM1629A_Write_Reg(u8 byte)                     // 向TM1629A写入一个寄存器命令
{
    LED_W_STB(0);
    TM1629A_SPI_Drive(byte);
    LED_W_STB(1);
}

void TM1629A_Write_Data(u8 add, u8 led)            // 向TM1629A指定地址写入一个数据字节    
{
    LED_W_STB(0);
    TM1629A_SPI_Drive(add);                 // STB第一个下降沿，命令设置显示地址
    TM1629A_SPI_Drive(led);                 // 传输数据
    LED_W_STB(1);
}

void TM1629A_Send_All_Data(void)                     // 向TM1629A发送所有数据
{
    if(TM1629A_send_flag == 1)
    {
        TM1629A_send_flag = 0;
        for(u8 i=0; i<16; i++)
        {
            TM1629A_Write_Data((0xc0 | i), LED_buff[i]);   // 指向地址的命令是0xc0~0xcf, 对应指向的显示地址为0x00~0x0f, 对应SEG1~16
                                                            // LED_buff中的每个元素对应GRID1~8，对应每个地址的8个bit位，1为点亮，0为熄灭
        }
    }    
}

void TM1629A_Init(u8 ff)
{
    LED_W_DIO(1);
    LED_W_STB(1);
    LED_W_CLK(0);
    TM1629A_Write_Reg(0X88);        // 命令设置亮度
    TM1629A_Write_Reg(0x40);        // 命令设置,地址自增加，写数据
    if(ff == 1)
    {
        for(u8 i=0; i<16; i++)
        {
            LED_buff[i] = 0;
        }
        TM1629A_send_flag = 1;
        TM1629A_Send_All_Data();
    }
}

void LED_xx_xx(u8 i, u8 j, u8 onoff)         // LED矩阵控制函数，i为SEG编号，j为GRID编号，onoff为1为点亮，0为熄灭
{
    u8 GRID_Num = 0;
    GRID_Num = 1 << j;
    if(onoff == 1)
    {
        LED_buff[i] |= GRID_Num;            // 对LED矩阵 i->SEG ; j-> GRID 进行按位或操作，将对应位设为1，点亮GRID
    }
    else
    {
        LED_buff[i] &= ~GRID_Num;           // 对LED矩阵 i->SEG ; j-> GRID 进行按位与操作，将对应位设为0，熄灭GRID
    }
}

//////////////////////////////////////////////////
void area0(u8 dd)
{
	LED_xx_xx(14,0,dd);
	LED_xx_xx(14,1,dd);
	LED_xx_xx(14,2,dd);		
	TM1629A_send_flag=1;
}
//////////////////////////////////////////////////
void area1(u8 dd)
{
	LED_xx_xx(5,0,dd);
	LED_xx_xx(7,0,dd);
	LED_xx_xx(9,0,dd);		
	TM1629A_send_flag=1;
}
//////////////////////////////////////////////////
void area2(u8 dd)
{
	LED_xx_xx(11,0,dd);
	LED_xx_xx(13,0,dd);
	LED_xx_xx(15,0,dd);		
	TM1629A_send_flag=1;
}
//////////////////////////////////////////////////
void area3(u8 dd)
{
	LED_xx_xx(1,1,dd);
	LED_xx_xx(3,1,dd);
	LED_xx_xx(5,1,dd);		
	TM1629A_send_flag=1;
}
//////////////////////////////////////////////////
void area4(u8 dd)
{
	LED_xx_xx(7,1,dd);
	LED_xx_xx(9,1,dd);
	LED_xx_xx(11,1,dd);		
	TM1629A_send_flag=1;
}
//////////////////////////////////////////////////
void area5(u8 dd)
{
	LED_xx_xx(1,2,dd);
	LED_xx_xx(13,1,dd);
	LED_xx_xx(15,1,dd);		
	TM1629A_send_flag=1;
}
//////////////////////////////////////////////////
void area6(u8 dd)                     
{
    u8 eed=0;
    #define seg_a {LED_xx_xx(0,3,1);LED_xx_xx(2,3,1);LED_xx_xx(4,3,1);}
    #define seg_b {LED_xx_xx(6,3,1);LED_xx_xx(8,3,1);LED_xx_xx(10,3,1);}
    #define seg_c {LED_xx_xx(12,3,1);LED_xx_xx(14,3,1);LED_xx_xx(0,4,1);}
    #define seg_d {LED_xx_xx(2,4,1);LED_xx_xx(4,4,1);LED_xx_xx(6,4,1);}
    #define seg_e {LED_xx_xx(8,4,1);LED_xx_xx(10,4,1);LED_xx_xx(12,4,1);}
    #define seg_f {LED_xx_xx(0,5,1);LED_xx_xx(2,5,1);LED_xx_xx(14,4,1);}
    #define seg_g {LED_xx_xx(4,5,1);LED_xx_xx(6,5,1);LED_xx_xx(8,5,1);}
	
    LED_buff[0]&=~0x38;
    LED_buff[2]&=~0x38;
    LED_buff[4]&=~0x38;
    LED_buff[6]&=~0x38;
    LED_buff[8]&=~0x38;
    LED_buff[10]&=~0x18;
    LED_buff[12]&=~0x18;
    LED_buff[14]&=~0x18;
	
    if(dd<17)eed=LED_Nixie_Char[dd]; 
    if(eed&1)seg_a;eed>>=1;
    if(eed&1)seg_b;eed>>=1;
    if(eed&1)seg_c;eed>>=1;
    if(eed&1)seg_d;eed>>=1;
    if(eed&1)seg_e;eed>>=1;
    if(eed&1)seg_f;eed>>=1;
    if(eed&1)seg_g;

    TM1629A_send_flag=1;
}


//////////////////////////////////////////////////
void area7(u8 dd)       // 数码管显示函数
{
    u8 eed=0;
    #define seg_a {LED_xx_xx(10,5,1);LED_xx_xx(12,5,1);LED_xx_xx(14,5,1);}          // 点亮对应数码管段的宏定义，因为是三个LED来显示同一段
    #define seg_b {LED_xx_xx(0,6,1);LED_xx_xx(2,6,1);LED_xx_xx(4,6,1);}
    #define seg_c {LED_xx_xx(6,6,1);LED_xx_xx(8,6,1);LED_xx_xx(10,6,1);}
    #define seg_d {LED_xx_xx(0,7,1);LED_xx_xx(12,6,1);LED_xx_xx(14,6,1);}
    #define seg_e {LED_xx_xx(2,7,1);LED_xx_xx(4,7,1);LED_xx_xx(6,7,1);}
    #define seg_f {LED_xx_xx(8,7,1);LED_xx_xx(10,7,1);LED_xx_xx(12,7,1);}
    #define seg_g {LED_xx_xx(1,0,1);LED_xx_xx(3,0,1);LED_xx_xx(14,7,1);}
    #define seg_p {LED_xx_xx(4,6,1);LED_xx_xx(6,6,1);LED_xx_xx(8,6,1);}
	
    LED_buff[0]&=~0xc0;                 // 清除对应SEG的显示数据
    LED_buff[1]&=~0x01;
    LED_buff[2]&=~0xc0;
    LED_buff[3]&=~0x01;
    LED_buff[4]&=~0xc0;
    LED_buff[6]&=~0xc0;
    LED_buff[8]&=~0xc0;
    LED_buff[10]&=~0xe0;
    LED_buff[12]&=~0xe0;
    LED_buff[14]&=~0xe0;
	
    if(dd<17)eed=LED_Nixie_Char[dd];            // 获取对应字符的段码数据
    if(eed&1)seg_a;eed>>=1;                     // 根据段码数据点亮对应的段
    if(eed&1)seg_b;eed>>=1;
    if(eed&1)seg_c;eed>>=1;                     
    if(eed&1)seg_d;eed>>=1;
    if(eed&1)seg_e;eed>>=1;
    if(eed&1)seg_f;eed>>=1;
    if(eed&1)seg_g;

	TM1629A_send_flag=1;
}

//////////////////////////////////////////////////
void area8(u8 dd)
{
	LED_xx_xx(3,2,dd);
	LED_xx_xx(5,2,dd);	
	TM1629A_send_flag=1;
}


//////////////////////////////////////////////////
void area9(u8 dd)
{
    u8 eed=0;
    #define seg_a LED_xx_xx(0,0,1)
    #define seg_b LED_xx_xx(2,0,1)
    #define seg_c LED_xx_xx(4,0,1)
    #define seg_d LED_xx_xx(6,0,1)
    #define seg_e LED_xx_xx(8,0,1)
    #define seg_f LED_xx_xx(10,0,1)
    #define seg_g LED_xx_xx(12,0,1)
	
    LED_buff[0]&=~0x01;
    LED_buff[2]&=~0x01;
    LED_buff[4]&=~0x01;
    LED_buff[6]&=~0x01;
    LED_buff[8]&=~0x01;
    LED_buff[10]&=~0x01;
    LED_buff[12]&=~0x01;
	
    if(dd<17)
	 eed=LED_Nixie_Char[dd];
	
	if(eed&1)seg_a;eed>>=1;
	if(eed&1)seg_b;eed>>=1;
	if(eed&1)seg_c;eed>>=1;
	if(eed&1)seg_d;eed>>=1;
    if(eed&1)seg_e;eed>>=1;
    if(eed&1)seg_f;eed>>=1;
    if(eed&1)seg_g;

	TM1629A_send_flag=1;
}

//////////////////////////////////////////////////
void area10(u8 dd)
{
	LED_xx_xx(7,2,dd);
	LED_xx_xx(9,2,dd);	
	LED_xx_xx(11,2,dd);
	LED_xx_xx(13,2,dd);	
	LED_xx_xx(15,2,dd);
	LED_xx_xx(1,3,dd);	
	LED_xx_xx(3,3,dd);
	LED_xx_xx(5,3,dd);	
	LED_xx_xx(7,3,dd);
	LED_xx_xx(9,3,dd);	
	LED_xx_xx(11,3,dd);
	LED_xx_xx(13,3,dd);
	LED_xx_xx(15,3,dd);
	LED_xx_xx(1,4,dd);
	LED_xx_xx(3,4,dd);
	LED_xx_xx(5,4,dd);
	LED_xx_xx(7,4,dd);
	LED_xx_xx(9,4,dd);	
	TM1629A_send_flag=1;
}

//////////////////////////////////////////////////
void area11(u8 dd)
{
    u8 eed=0;
    #define seg_a LED_xx_xx(0,1,1)
    #define seg_b LED_xx_xx(2,1,1)
    #define seg_c LED_xx_xx(4,1,1)
    #define seg_d LED_xx_xx(6,1,1)
    #define seg_e LED_xx_xx(8,1,1)
    #define seg_f LED_xx_xx(10,1,1)
    #define seg_g LED_xx_xx(12,1,1)
	
    LED_buff[0]&=~0x02;
    LED_buff[2]&=~0x02;
	LED_buff[4]&=~0x02;
	LED_buff[6]&=~0x02;
	LED_buff[8]&=~0x02;
	LED_buff[10]&=~0x02;
	LED_buff[12]&=~0x02;
	
    if(dd<17)eed=LED_Nixie_Char[dd];
    
    if(eed&1)seg_a;eed>>=1;
    if(eed&1)seg_b;eed>>=1;
    if(eed&1)seg_c;eed>>=1;
    if(eed&1)seg_d;eed>>=1;
    if(eed&1)seg_e;eed>>=1;
    if(eed&1)seg_f;eed>>=1;
    if(eed&1)seg_g;

	TM1629A_send_flag=1;
}

//////////////////////////////////////////////////
void area12(u8 dd)
{
    u8 eed=0;
    #define seg_a LED_xx_xx(0,2,1)
    #define seg_b LED_xx_xx(2,2,1)
    #define seg_c LED_xx_xx(4,2,1)
    #define seg_d LED_xx_xx(6,2,1)
    #define seg_e LED_xx_xx(8,2,1)
    #define seg_f LED_xx_xx(10,2,1)
    #define seg_g LED_xx_xx(12,2,1)
	
    LED_buff[0]&=~0x04;
    LED_buff[2]&=~0x04;
	LED_buff[4]&=~0x04;
	LED_buff[6]&=~0x04;
	LED_buff[8]&=~0x04;
	LED_buff[10]&=~0x04;
	LED_buff[12]&=~0x04;
	
    if(dd<17)eed=LED_Nixie_Char[dd];
	
	if(eed&1)seg_a;eed>>=1;
	if(eed&1)seg_b;eed>>=1;
	if(eed&1)seg_c;eed>>=1;
	if(eed&1)seg_d;eed>>=1;
    if(eed&1)seg_e;eed>>=1;
    if(eed&1)seg_f;eed>>=1;
    if(eed&1)seg_g;

	TM1629A_send_flag=1;
}

//////////////////////////////////////////////////
void area13(u8 dd)
{
	LED_xx_xx(11,4,dd);
	LED_xx_xx(13,4,dd);	
	LED_xx_xx(15,4,dd);
	LED_xx_xx(1,5,dd);	
	LED_xx_xx(3,5,dd);
	LED_xx_xx(5,5,dd);	
	LED_xx_xx(7,5,dd);
	LED_xx_xx(9,5,dd);	
	LED_xx_xx(11,5,dd);
	LED_xx_xx(13,5,dd);		
	TM1629A_send_flag=1;
}

