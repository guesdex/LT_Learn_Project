#include "main.h"

//-------------------------------
u8 USART2_rec_flag=0;
u16 USART2_rec_time=0;
u16 USART2_ZiJie_cnt=0;
u16 USART2_ZiJie_cnt_temp=0;
u8 USART2_rec[USART2_rec_len]={0};
u8 USART2_send[USART2_send_len]={0};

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

u16 Page_Cnt = 0;
u16 Page_Cnt_Max = FLASH_APP_SIZE/128;
u16 Page_Cnt_Max_Mod = FLASH_APP_SIZE%128;
u8 USART2_Receive_ok = 0;
u8 rx_num = 0;

void USART2_IRQHandler(void)			// 处理USART2中断
{
	if (USART_GetIntStatus(USART2, USART_INT_RXDNE) != RESET)
	{
		USART2_rec[USART2_ZiJie_cnt] = USART_ReceiveData(USART2);
		USART2_ZiJie_cnt++;
		if (Page_Cnt < Page_Cnt_Max)
        {
            // 接收满（128字节）触发处理
            if (USART2_ZiJie_cnt >= 128)
            {
                USART2_ZiJie_cnt_temp = USART2_ZiJie_cnt;
				USART2_ZiJie_cnt = 0;
				memcpy(&flash_buf[rx_num*128],USART2_rec,USART2_ZiJie_cnt_temp);
				rx_num++;
				if(rx_num >= 16)
				{
					rx_num = 0;
					USART2_rec_flag = 1;
				}
                Page_Cnt++;  // 满页即递增，与余数无关
            }
        }
        if(Page_Cnt >= Page_Cnt_Max)
        {
            // 最后一页：仅当余数≠0时需要接收
            if (Page_Cnt_Max_Mod != 0)
            {
                if (USART2_ZiJie_cnt == Page_Cnt_Max_Mod)
                {
                    USART2_ZiJie_cnt_temp = USART2_ZiJie_cnt;
                    USART2_ZiJie_cnt = 0;
					memcpy(&flash_buf[rx_num*128],USART2_rec,USART2_ZiJie_cnt_temp);
					rx_num = 0;
					USART2_rec_flag = 1;
                    Page_Cnt = 0;  // 接收完成，重置页计数
					USART2_Receive_ok = 1;
                }
            }
            else
            {
                // 余数为0：已接收完所有满页，后续数据忽略（防止溢出）
                USART2_ZiJie_cnt = 0;
				Page_Cnt = 0;
				rx_num = 0;
				USART2_Receive_ok = 1;
            }
		}
	}


	if (USART_GetIntStatus(USART2, USART_INT_TXDE) != RESET)
	{
		
	
	}
}

void Flash_Usart2_Rec_Data(void)
{
    if(USART2_rec_flag == 1)
    {
		iap_update_app();
		USART2_rec_flag = 0;
    }
	if(USART2_Receive_ok == 1)
	{
		pages_number = 0;
		app_flag_write(0x12345678,0x08007800);
		USART2_Receive_ok = 0;
	}
}
