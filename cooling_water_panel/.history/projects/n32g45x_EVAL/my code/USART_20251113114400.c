#include "n32g45x.h"
#include "usart.h"
#include "LED_Key.h"
#include "mcu_api.h"

u8 USART1_rec_flag=0;
u16 USART1_rec_time=0;
u16 USART1_ZiJie_cnt=0;
u16 USART1_ZiJie_cnt_temp=0;
u8 USART1_rec[USART1_rec_len]={0};
u8 USART1_send[USART1_send_len]={0};

//-------------------------------
u8 USART2_rec_flag=0;
u16 USART2_rec_time=0;
u16 USART2_ZiJie_cnt=0;
u16 USART2_ZiJie_cnt_temp=0;
u8 USART2_rec[USART2_rec_len]={0};
u8 USART2_send[USART2_send_len]={0};
u8 usart2_irq_flag = 0;
//----------------------------------

u8 USART3_rec_flag=0;
u16 USART3_rec_time=0;
u16 USART3_ZiJie_cnt=0;
u16 USART3_ZiJie_cnt_temp=0;
u8 USART3_rec[USART3_rec_len]={0};
u8 USART3_send[USART3_send_len]={0};







void UartConfiguration(USART_Module* USARTx, uint32_t BaudRate, Uart_Int_En uart_int)
{
	USART_InitType USART_InitStructure;

	/* USART configuration ------------------------------------------------------*/
	USART_InitStructure.BaudRate            = BaudRate;				// 115200;
	USART_InitStructure.WordLength          = USART_WL_8B;			// 8bit字节
	USART_InitStructure.StopBits            = USART_STPB_1;			// 停止位1位
	USART_InitStructure.Parity              = USART_PE_NO;			// 无校验位
	USART_InitStructure.HardwareFlowControl = USART_HFCTRL_NONE;	// 无硬件流控制
	USART_InitStructure.Mode                = USART_MODE_RX | USART_MODE_TX;	// 工作模式

	/* Configure USART  */
	USART_Init(USARTx, &USART_InitStructure);

	/* Enable USARTy Receive and Transmit interrupts */
	if(uart_int&UART_INT_RX)
		USART_ConfigInt(USARTx, USART_INT_RXDNE, ENABLE);
	if(uart_int&UART_INT_TX)
		USART_ConfigInt(USARTx, USART_INT_TXDE, ENABLE);

	/* Enable the USART */
	USART_Enable(USARTx,ENABLE);
}


void USART1_Init(uint32_t BaudRate)
{
    GPIO_InitType GPIO_InitStructure;

    RCC_EnableAHBPeriphClk(RCC_APB2_PERIPH_AFIO | RCC_APB2_PERIPH_GPIOA, ENABLE);
    RCC_EnableAPB2PeriphClk(RCC_APB2_PERIPH_USART1, ENABLE);
 
    GPIO_InitStructure.Pin = GPIO_PIN_10;
    GPIO_InitStructure.GPIO_Mode = GPIO_Mode_IPU;
    GPIO_InitPeripheral(GPIOA, &GPIO_InitStructure);

    GPIO_InitStructure.Pin = GPIO_PIN_9;
    GPIO_InitStructure.GPIO_Speed = GPIO_Speed_50MHz;
    GPIO_InitStructure.GPIO_Mode = GPIO_Mode_AF_PP;
    GPIO_InitPeripheral(GPIOA, &GPIO_InitStructure);

	//设置中断优先级
	NVIC_InitType NVIC_InitStructure;

    /* Configure the NVIC Preemption Priority Bits */
    NVIC_PriorityGroupConfig(NVIC_PriorityGroup_0);

    /* Enable the USART Interrupt */
    NVIC_InitStructure.NVIC_IRQChannel = USART1_IRQn;
    NVIC_InitStructure.NVIC_IRQChannelSubPriority = 0;
    NVIC_InitStructure.NVIC_IRQChannelCmd = ENABLE;
    NVIC_Init(&NVIC_InitStructure);

	//最后设置波特率等参数
	UartConfiguration(USART1, BaudRate, UART_INT_RX);

}

void USART2_Init(uint32_t BaudRate)
{
	uint32_t i;
	//RCC_&_GPIO_Configuration(void)
	//先使能相对应的总线时钟，再设置相对应IO口
	GPIO_InitType GPIO_InitStructure;
	
	/* Enable GPIO clock */
	RCC_EnableAPB2PeriphClk(RCC_APB2_PERIPH_GPIOA | RCC_APB2_PERIPH_AFIO, ENABLE);
	/* Enable USART Clock */
	RCC_EnableAPB1PeriphClk(RCC_APB1_PERIPH_USART2, ENABLE);

	i = 0x00000001<<19;					// 通过清楚AFIO->RMP_CFG3的第19位和AFIO->RMP_CFG的第3位,禁用USART引脚的重映射,使用默认引脚PA_2,PA_3
	AFIO->RMP_CFG3 &= ~i;				// 确保后续配置的引脚确实对应USART功能
	i = 0x00000001<<3;
	AFIO->RMP_CFG &= ~i;

	/* Configure USART Rx as input floating */
	GPIO_InitStructure.Pin       = GPIO_PIN_3;
	GPIO_InitStructure.GPIO_Mode = GPIO_Mode_IPU;
	GPIO_InitPeripheral(GPIOA, &GPIO_InitStructure);

	/* Configure USART Tx as alternate function push-pull */
	GPIO_InitStructure.Pin        = GPIO_PIN_2;
	GPIO_InitStructure.GPIO_Speed = GPIO_Speed_50MHz;
	GPIO_InitStructure.GPIO_Mode  = GPIO_Mode_AF_PP;
	GPIO_InitPeripheral(GPIOA, &GPIO_InitStructure);

	//NVIC_Configuration(void)
	//设置中断优先级
	NVIC_InitType NVIC_InitStructure;

	/* Configure the NVIC Preemption Priority Bits */
	NVIC_PriorityGroupConfig(NVIC_PriorityGroup_0);

	/* Enable the USART Interrupt */
	NVIC_InitStructure.NVIC_IRQChannel            = USART2_IRQn;
	NVIC_InitStructure.NVIC_IRQChannelSubPriority = 0;
	NVIC_InitStructure.NVIC_IRQChannelCmd         = ENABLE;
	NVIC_Init(&NVIC_InitStructure);

	//最后设置波特率等参数
	UartConfiguration(USART2, BaudRate, UART_INT_RX);
}

void USART3_Init(uint32_t BaudRate)
{
	uint32_t i;
	GPIO_InitType GPIO_InitStructure;
	//先使能相对应的总线时钟，再设置相对应IO口
	/* Enable GPIO clock */
	RCC_EnableAPB2PeriphClk(RCC_APB2_PERIPH_GPIOB | RCC_APB2_PERIPH_AFIO, ENABLE);
	/* Enable USART Clock */
	RCC_EnableAPB1PeriphClk(RCC_APB1_PERIPH_USART3, ENABLE);

	i = 0x00000001<<4;					// 通过清楚AFIO->RMP_CFG的第4位和AFIO->RMP_CFG的第5位,禁用USART3引脚的重映射,使用默认引脚PB_10,PB_11
	AFIO->RMP_CFG &= ~i;				// 确保后续配置的引脚确实对应USART功能
	i = 0x00000001<<5;
	AFIO->RMP_CFG &= ~i;

	GPIO_InitStructure.Pin = GPIO_PIN_11;
	GPIO_InitStructure.GPIO_Mode = GPIO_Mode_IPU;
	GPIO_InitPeripheral(GPIOB, &GPIO_InitStructure);

	GPIO_InitStructure.Pin = GPIO_PIN_10;
	GPIO_InitStructure.GPIO_Speed = GPIO_Speed_50MHz;
	GPIO_InitStructure.GPIO_Mode = GPIO_Mode_AF_PP;
	GPIO_InitPeripheral(GPIOB, &GPIO_InitStructure);

	//设置中断优先级
	NVIC_InitType NVIC_InitStructure;

	/* Configure the NVIC Preemption Priority Bits */
	NVIC_PriorityGroupConfig(NVIC_PriorityGroup_0);

	/* Enable the USART Interrupt */
	NVIC_InitStructure.NVIC_IRQChannel            = USART3_IRQn;
	NVIC_InitStructure.NVIC_IRQChannelSubPriority = 0;
	NVIC_InitStructure.NVIC_IRQChannelCmd         = ENABLE;
	NVIC_Init(&NVIC_InitStructure);

	UartConfiguration(USART3, BaudRate, UART_INT_RX);
}





void USART1_IRQHandler(void)
{
	// 点亮LED指示中断触发
	GPIO_SetBits(GPIOB,GPIO_PIN_2);
	u8 Res;
	if (USART_GetIntStatus(USART1, USART_INT_RXDNE) != RESET)
	{   
		// 读取数据并保存到数组
		Res = USART_ReceiveData(USART1);
		USART1_rec[USART1_ZiJie_cnt] = Res;
		USART1_ZiJie_cnt++;
		if(USART1_ZiJie_cnt >= USART1_rec_len)
			USART1_ZiJie_cnt = 0;
		USART1_rec_time = 0;
		
		// 同时调用原始函数
		uart_receive_input(Res);
		
		// 回显接收到的数据，用于测试
		while(USART_GetFlagStatus(USART1, USART_FLAG_TXE) == RESET);
		USART_SendData(USART1, Res);
	}

	if (USART_GetIntStatus(USART1, USART_INT_TXDE) != RESET)
	{
		/* Write one byte to the transmit data register */
	
	}
	// 延时一小段时间后熄灭LED
	for(volatile int i=0; i<1000; i++);
	GPIO_ResetBits(GPIOB,GPIO_PIN_2);
}

// USART1 发送一个字符
void USART1_SendByte(u8 data)
{
    while (USART_GetFlagStatus(USART1, USART_FLAG_TXE) == RESET);
    USART_SendData(USART1, data);
}

// USART1 发送字符串
void USART1_SendString(u8 *str)
{
    while (*str != '\0')
    {
        USART1_SendByte(*str++);
    }
}

// USART1 数据寄存器测试函数
void USART1_Test(void)
{
    u8 test_data[] = "USART1 Test\r\n";
    u8 i;
    
    // 测试发送功能
    USART1_SendString(test_data);
    
    // 测试逐个字符发送和数据寄存器检查
    for(i = 0; i < 10; i++)
    {
        // 发送前检查TXE标志
        while (USART_GetFlagStatus(USART1, USART_FLAG_TXE) == RESET);
        USART_SendData(USART1, '0' + i);
        
        // 短暂延时
        for(volatile int j=0; j<10000; j++);
    }
    
    // 发送结束标志
    USART1_SendByte('\r');
    USART1_SendByte('\n');
    
    // 显示接收到的数据（如果有）
    if(USART1_ZiJie_cnt > 0)
    {
        USART1_SendString("Received: ");
        for(i = 0; i < USART1_ZiJie_cnt; i++)
        {
            USART1_SendByte(USART1_rec[i]);
        }
        USART1_SendByte('\r');
        USART1_SendByte('\n');
    }
}

void USART2_IRQHandler(void)			// 处理USART2中断
{
	usart2_irq_flag = 1;
	if (USART_GetIntStatus(USART2, USART_INT_RXDNE) != RESET)
	{
    	USART2_rec[USART2_ZiJie_cnt] = USART_ReceiveData(USART2);

		USART2_ZiJie_cnt++;
		// USART_SendData(USART2, USART2_rec[USART2_ZiJie_cnt-1]);
		if(USART2_ZiJie_cnt >= USART2_rec_len)	USART2_ZiJie_cnt=0;
		USART2_rec_time=0;	
	}

	if (USART_GetIntStatus(USART2, USART_INT_TXDE) != RESET)
	{
		
	
	}
}


void USART3_IRQHandler(void)			// 处理USART3中断
{
	if (USART_GetIntStatus(USART3, USART_INT_RXDNE) != RESET)
	{
    		
	}

	if (USART_GetIntStatus(USART3, USART_INT_TXDE) != RESET)
	{
		
	
	}
}


void USART2_data_rec_update(void)			// 处理USART2接收数据
{
    if(USART2_rec_time > 50)
    {
        USART2_rec_time = 0;
        if(USART2_ZiJie_cnt > 2)			// 确保至少接收了3个字节
        {
			// USART_SendData(USART2, 0x55);
            USART2_ZiJie_cnt_temp = USART2_ZiJie_cnt;
            USART2_rec_flag = 1;
        }
        USART2_ZiJie_cnt = 0;
    }
}

