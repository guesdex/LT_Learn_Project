#include "main.h"

u8 flash_buf[2060];

iapfun jump2app; 


__asm void MSR_MSP(u32 addr)  // 定义汇编函数：无返回值，参数是32位地址addr
{
    MSR MSP, r0 			// 核心指令：把r0寄存器的值（即addr）写入MSP寄存器
                          // 执行后，MSP指向新的栈顶地址（比如APP的栈顶）
    BX r14                 // 函数返回：跳回r14（LR）存储的地址，继续执行调用者代码
}

void iap_load_app(u32 appxaddr)
{
	if(((*(vu32*)appxaddr)&0x0FFFFFFF) < 1024*144)      // 验证栈顶地址是否合法，这个 1024*144= 144kB 值是根据APP的栈（即RAM）大小计算得到的
	{ 
		jump2app=(iapfun)*(vu32*)(appxaddr+4);          // 用户代码区第二个字为程序开始地址（即复位地址）
		MSR_MSP(*(vu32*)appxaddr);                      // 初始化APP的堆栈指针，用户代码区的第一个字用来存放栈顶地址
		jump2app();                 // 跳转到APP的复位地址，开始执行APP代码
	}
}

/**
 * @brief 向指定地址写入一个4字节数据
 * 
 * @param data 要写入的数据
 * @param start_addr 要写入的地址
 * @return int32_t 0表示成功，1表示失败
 */
int32_t app_flag_write(uint32_t data ,uint32_t start_add)
{
	FLASH_Unlock();

	FLASH_EraseOnePage(start_add);			//  先擦除一页
	if (FLASH_COMPL != FLASH_ProgramWord(start_add, data))		// 写入数据后，并检查写入是否成功
	{
		FLASH_Lock();               // 如果返回值不等于 FLASH_COMPL （表示完成），则锁定Flash并返回错误码1
		//printf("flash write fail! \r\n");
		return 1;
	}
	FLASH_Lock();
    return 0;
}

	

/**
 * @brief 向指定地址写入数组数据
 * @param data 要写入的数据
 * @param Flash_address 要写入的地址
 * @return int32_t 0表示成功，1表示失败
 */
int32_t app_flash_write(uint32_t *data ,uint32_t Flash_address)
{
    uint32_t i;
	uint32_t start_add;
	start_add = Flash_address;

	FLASH_Unlock();
	//
	for(i = 0;i<FLASH_PAGE_SIZE/FLASH_PAGE_SIZE;i++)
	{
		FLASH_EraseOnePage(start_add+i*FLASH_PAGE_SIZE);			// 先擦除一页
	} 
	for(i=0;i<(FLASH_PAGE_SIZE/4);i++)
	{
		if (FLASH_COMPL != FLASH_ProgramWord(start_add+i*4, data[i]))		// 写入数据后，检查是否写入成功
		{
			FLASH_Lock();
			//printf("flash write fail! \r\n");
			//receive_app_done = 0;
			return 1;
		}
	}
	FLASH_Lock();
    return 0;
}
/**
 * @brief 更新APP代码
 * bas
 */

uint8_t pages_number = 0;
uint32_t ready_write_addr = 0;
uint8_t Flash_write_ok = 0;
void iap_update_app(void)
{
    ready_write_addr = FLASH_APP_BASE_ADDR + pages_number*2048;
    //
    while(app_flash_write((uint32_t *)flash_buf, ready_write_addr)); //IAP upgrade 2K each time
    //
    memset(flash_buf,0x00,2048);
    pages_number++;
}

