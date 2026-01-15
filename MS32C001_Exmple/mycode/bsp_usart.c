#include "main.h"
#include "bsp_usart.h"
#include "string.h"


uint8_t Tx_Buff[Tx_Buff_MAX]={0xaa,0xbb,0xcc,0xdd,0xff};
volatile uint8_t Tx_Length;


void APP_ConfigUSART(void)
{
    /* Enable GPIOA clock */
    LL_IOP_GRP1_EnableClock(LL_IOP_GRP1_PERIPH_GPIOA);

	LL_GPIO_SetPinMode(PORT_TEST_PIN, PIN_TEST_PIN, LL_GPIO_MODE_OUTPUT);

	LL_GPIO_SetPinSpeed(PORT_TEST_PIN, PIN_TEST_PIN, LL_GPIO_SPEED_FREQ_VERY_HIGH);

	LL_GPIO_SetPinPull(PORT_TEST_PIN, PIN_TEST_PIN, LL_GPIO_PULL_UP);

}



void My_Uart_TimerInt_Tx_Drv(void)
{
//1、注意要选择合适的IO口作串口输出脚并作相应的初始化
//2、当要发送数据时，则把相应数据填入Tx_Buff[]里(注意数组长度),
//   然后设置Tx_Length长度则可
//3、要多少波特率则在相应时间的定时中断里面调用即可
    static uint8_t step=0;
    static uint8_t bit_;
    static uint8_t Tx_Cnt;
    uint8_t data;
	
	if(Tx_Length==0)
	{
		step=0;
		Tx_Cnt=0;
		//PIN_TX=1;
		PIN_TX_H();
		return;
	}
	data=Tx_Buff[Tx_Cnt];
	switch (step)
	{
		case 0:
		{//起始位
			step++;
			//PIN_TX=0;
			PIN_TX_L();
			bit_=0x01;
		}
		break;
		case 1:
		{//发送8bit数据
			if(data&bit_){PIN_TX_H();}
			else{PIN_TX_L();}
			bit_<<=1;
			
			if(bit_==0)
				step++;
		}
		break;
		case 2:
		{//停止位
			PIN_TX_H();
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
		for(i=0;i<24;i++)	
		{
			NOP();
		}
	}
}


uint8_t my_uart_is_send_done(void)
{
	return (Tx_Length == 0) ? 1 : 0;
}


void my_uart_send_data(uint8_t data)
{
	Tx_Buff[0]=data;
	Nop_Delay_us(7);
	// __DSB();
	Tx_Length=1;
	while(Tx_Length != 0);
//	delay_ms(1);
}

void my_uart_send_data1(uint8_t *data, uint8_t size)
{
	uint8_t i;
	if(size>Tx_Buff_MAX){size=Tx_Buff_MAX;}
	for(i=0;i<size;i++)
	{
		my_uart_send_data(data[i]);
	}
}

void my_uart_send_string(char *str)
{
    uint8_t size=strlen(str);
    my_uart_send_data1((uint8_t *)str,size);
}

//===============================================
uint8_t CheckSumCaculate_Plus(uint8_t *Data, uint8_t size, uint8_t startNUM)
{
uint8_t i;
uint8_t databuff;
	databuff = 0;
	for(i=startNUM;i<size;i++)
	{
		//databuff ^= Data[i];
		databuff += Data[i];
	}
	return databuff;
}
uint8_t CheckSumCaculate_Xor(uint8_t *Data, uint8_t size, uint8_t startNUM)
{
uint8_t i;
uint8_t databuff;
	databuff = 0;
	for(i=startNUM;i<size;i++)
	{
		databuff ^= Data[i];
		//databuff += Data[i];
	}
	return databuff;
}


