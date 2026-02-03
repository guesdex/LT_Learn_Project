#include "bsp_usart.h"
#include "main.h"



//uint8_t Rx_Buff[Rx_Buff_MAX];
//uint16_t Rx_Buff_Cnt=0;

///**
// * @brief 初始化UART1
// * @param 无
// * @param 无
// * @retval 无
// * @note  1. 波特率配置为9600
// * @warning 无
// */
//void bsp_usart1_init(void)
//{
//    PINMOD = UART1_RXD_CONF;            // RX 引脚配置

//    SET_REG_BITS(P1MOD76,P16MOD,PIN_L_MODE_AF_HC);         // TX 复用功能

//	UART1_TXD = 1;

//	SET_REG_BITS(P0MOD32,P02MOD,PIN_L_MODE_OD_IPU);         // RX 开漏带上拉
//	UART1_RXD = 1;
//	
//	
//	if(CKS_EVEN_ODD)SCON |=0x40;        // 0: Mode1: 8 位 UART1, 波特率可变
//	else SCON|=0xC0;                    // 1: Mode3: 9 位 UART1, 波特率可变
//									
//	SCON &=0xFE;                // 清除 RI:接收中断标志
//	SCON &=0xFD;                // TI:发送中断标志
//	
//	UARTBRP = baudse;           // 波特率配置9600，这个实际上是配置预分频器，波特率需要根据系统时钟和预分频器值计算
//	REN=1;		                // UART接收收据使能	
//	IE |=0x10;                  // 打开串口中断
//	EA =1;                      // 打开总断
//}



///**
// * @brief UART1中断服务函数
// * @param 无
// * @param 无
// * @retval 无
// * @note  1. 处理接收和发送中断
// * @warning 无
// */
//void UART1_ISR(void)  interrupt 4
//{
//    /* 发送中断处理 */
//    if(TI)
//    {	
//        TI=0;	
//    }
//    /* 接受中断处理 */
//    if(RI)
//    {
//        RI=0;
//        Rx_Buff[Rx_Buff_Cnt]=SBUF;
//        Rx_Buff_Cnt++;
//        if(Rx_Buff_Cnt >= Rx_Buff_MAX)
//        {
//            Rx_Buff_Cnt=0;
//        }
//    }
//}


///**
// * @brief 通过UART1发送一个字节数据
// * @param byte 要发送的字节数据
// * @param None
// * @retval None
// * @note
// * @warning
// */
//void usart1_send_data(uint8_t byte)
//{
//    SBUF=byte;
//    while(TI==0);
//    TI=0;
//}




/*********************************************************************************************************************************/

void my_uart_init(void)
{
    SET_REG_BITS(P2MOD10,P20MOD,PIN_L_MODE_PP);      // 推挽
    PIN_TX = 1;
}



uint8_t Tx_Buff[Tx_Buff_MAX]={0xaa,0xbb};
volatile uint8_t Tx_Length;

void My_Uart_TimerInt_Tx_Drv(void)
{
//1、注意要选择合适的IO口作串口输出脚并作相应的初始化
//2、当要发送数据时，则把相应数据填入Tx_Buff[]里(注意数组长度),
//   然后设置Tx_Length长度则可
//3、要多少波特率则在相应时间的定时中断里面调用即可
    static uint8_t step=0;
    static uint8_t bit_;
    static uint8_t Tx_Cnt;
    uint8_t data1;
	
	if(Tx_Length==0)
	{
		step=0;
		Tx_Cnt=0;
		PIN_TX=1;
		// PIN_TX_H();
		return;
	}
	data1=Tx_Buff[Tx_Cnt];
	switch (step)
	{
		case 0:
		{//起始位
			step++;
			PIN_TX=0;
			// PIN_TX_L();
			bit_=0x01;
		}
		break;
		case 1:
		{//发送8bit数据
			if(data1&bit_){PIN_TX = 1;}
			else{PIN_TX = 0;}
			bit_<<=1;
			
			if(bit_==0)
				step++;
		}
		break;
		case 2:
		{//停止位
			PIN_TX = 1;
			// PIN_TX_H();
			Tx_Length--;
			Tx_Cnt++;
			step=0;
		}
		break;
		default:
		{
			step=0;
		}
		break;
	}
}

void Nop_Delay_us(uint16_t nus)
{
	uint8_t i;
	while(nus--)
	{
		for(i=0;i<8;i++)	
		{
			_nop_();
		}
	}
}

void my_uart_send_data(uint8_t data1)
{
	Tx_Buff[0]=data1;
	Nop_Delay_us(2);
	// __DSB();
	Tx_Length=1;
//	while(Tx_Length != 0);
	bsp_delay_ms(1);
}



