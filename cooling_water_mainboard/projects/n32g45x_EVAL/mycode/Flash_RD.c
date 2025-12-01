#include "main.h"

u8 Flash_cmd = 0;       // 
u32 Flash_write_data = 0x00000000;
u32 Flash_read_data = 0x00000000;

#define Jump_Addr 0X08008000            // 跳转地址,在Flash的起始地址为0x08000800,一页为2kB,这个跳转地址为页15的中间地址
#define Flash_start_addr Jump_Addr - 0x800   // 跳转地址减去0x800，就是flash的起始地址,从0x08007800，为页15的起始地址

void delay_uuu(u32 uuu)     // 延时函数，延时uuu个周期
{
    while(uuu--);
}

void All_Peripheral_Off(void)
{
	EXTI_InitType EXTI_InitStructure;
	NVIC_InitType NVIC_InitStructure;

	RCC_EnableAPB2PeriphClk(RCC_APB2_PERIPH_GPIOA, DISABLE);
	RCC_EnableAPB2PeriphClk(RCC_APB2_PERIPH_GPIOB, DISABLE);
	RCC_EnableAPB2PeriphClk(RCC_APB2_PERIPH_GPIOC, DISABLE);
	RCC_EnableAPB2PeriphClk(RCC_APB2_PERIPH_GPIOD, DISABLE);
	RCC_EnableAPB2PeriphClk(RCC_APB2_PERIPH_GPIOE, DISABLE);

	TIM_Enable(TIM6, DISABLE);

	RCC_EnableAPB2PeriphClk(RCC_APB2_PERIPH_GPIOA | RCC_APB2_PERIPH_AFIO, DISABLE);
	RCC_EnableAPB2PeriphClk(RCC_APB1_PERIPH_USART2, DISABLE);

	RCC_EnableAPB2PeriphClk(RCC_APB2_PERIPH_GPIOC | RCC_APB2_PERIPH_AFIO, DISABLE);
	RCC_EnableAPB1PeriphClk(RCC_APB1_PERIPH_UART5, DISABLE);

	RCC_EnableAPB2PeriphClk(RCC_APB2_PERIPH_GPIOB | RCC_APB2_PERIPH_AFIO, DISABLE);
	RCC_EnableAPB1PeriphClk(RCC_APB1_PERIPH_USART3, DISABLE);

	//	RCC_EnableAPB1PeriphClk(RCC_APB1_PERIPH_CAN1, DISABLE);

	ADC_EnableDMA(ADC1, DISABLE);
	ADC_Enable(ADC1, DISABLE);

	ADC_EnableDMA(ADC2, DISABLE);
	ADC_Enable(ADC2, DISABLE);

	EXTI_InitStructure.EXTI_LineCmd = DISABLE;
	EXTI_InitPeripheral(&EXTI_InitStructure);

	NVIC_InitStructure.NVIC_IRQChannelCmd = DISABLE;
	NVIC_Init(&NVIC_InitStructure);

	delay_uuu(10000);
}

// 根据Flash_cmd来确定是查找Flash的空地址还是查找有数据的地址，
// 在查找空地址找到后写入一个数据Flash_write_data，并且Flash_write_ok标志位置1，表示可以写入数据,然后跳出查找
// 在查找有数据的地址时，找到后将数据赋值给Flash_read_data，没有找到数据，Flash_read_data值为0xFFFFFFFF
// void Flash_RD_Fun(void)
// {
//     if(Flash_cmd == 1)          // 实现"找到第一个空地址并写入后立即退出"的逻辑
//     {
//         u16 addr;            // 偏移地址
//         u32 data;            // flash数据
//         Flash_cmd = 0;

//         FLASH_Unlock();
//         delay_uuu(10000);

//         for(addr = 0; addr < 500; addr++)           // 从页15的起始地址开始，查找第一个空地址，最多查找500*4=2000字节，剩下48字节留着
//         {
//             data = *(__IO u32 *)(Flash_start_addr + addr * 4);          // 因为Flash_write_data是32位数据，所以每次要跳4字节间隔
//             if(data == 0xFFFFFFFF)               // 找到第一个空地址
//             {
//                 FLASH_ProgramWord(Flash_start_addr + addr * 4, Flash_write_data);       // 写入Flash_write_data
//                 if(Flash_write_data == 2)
//                 {
//                     Flash_write_ok = 1;
//                 }
//                 break;                          // 写入Flash_write_data后，跳出循环
//             }
//             else if(addr >= 499)            // 如果查找了500个地址，还没有找到空地址，说明flash写满了，需要擦除一页，再从起始地址开始写
//             {
//                 FLASH_EraseOnePage(Flash_start_addr);               // 擦除一页flash，2kB
//                 delay_uuu(10000);                       // 等待擦除完成
//                 FLASH_ProgramWord(Flash_start_addr, Flash_write_data);       // 从页15的起始地址开始写入Flash_write_data
//                 if(Flash_write_data == 2)
//                 {
//                     Flash_write_ok = 1;
//                 }
//                 delay_uuu(10000);
//                 break;                          // 写入Flash_write_data后，跳出循环
//             }
//         }
//     }
//     else if(Flash_cmd == 2)
//     {
//         u32 data_2;
//         u16 addr_2;
//         for(addr_2 = 502; addr_2 > 0; addr_2--)           // 从页15后面的一个地址开始，查找第一个有数据的地址，直到查到第一个空地址或者起始地址
//         {
//             data_2 = *(__IO u32 *)(Flash_start_addr + addr_2 * 4);          // 因为Flash_write_data是32位数据，所以每次要跳4字节间隔
//             if(data_2 != 0xFFFFFFFF)               // 找到第一个有数据的地址
//             {
//                 Flash_read_data = data_2;        // 读取到的第一个有数据的地址
//                 break;                          // 跳出循环
//             }
//             else if (data_2 == 0xFFFFFFFF)
//             {
//                 Flash_read_data = data_2;        // 如果查找了502个地址，还没有找到有数据的地址，说明flash读空了，返回0xFFFFFFFF
//             }
//         }
//     }

//     // 如果找到空地址并且写入了数据2，就跳转至应用程序
//     if(Flash_write_ok == 1)
//     {
//         Flash_write_ok = 0;
//         All_Peripheral_Off();
//         iap_load_app(0x08000000);
//     }
// }
void software_reset(void)
{
__DSB(); /* Ensure all outstanding memory accesses includedbuffered write are completed before reset */
SCB->AIRCR = (uint32_t)((0x5FAUL << SCB_AIRCR_VECTKEY_Pos) |(SCB->AIRCR & SCB_AIRCR_PRIGROUP_Msk) |SCB_AIRCR_SYSRESETREQ_Msk);
__DSB(); /* Ensure completion of memory access */
while(1); /* wait until reset */
}

void Flash_RD_Fun(void)
{
    if(Flash_cmd == 1)          // 升级APP，进入bootloader
    {
        u32 data;            // flash数据
        Flash_cmd = 0;

        FLASH_Unlock();
        delay_uuu(10000);

        // 从页15的起始地址开始，查找第一个空地址，最多查找500*4=2000字节，剩下48字节留着
        data = *(__IO u32 *)(Flash_start_addr);          // 因为Flash_write_data是32位数据，所以每次要跳4字节间隔
        if(data == 0x12345678)
        {
            FLASH_EraseOnePage(Flash_start_addr);               // 擦除一页flash，2kB
            delay_uuu(10000);                       // 等待擦除完成
            Flash_write_ok = 1;
        }
    }
    if(Flash_write_ok == 1)
    {
        Flash_write_ok = 0;
        // All_Peripheral_Off();
        // iap_load_app(0x08000000);
        software_reset();
    }
}
