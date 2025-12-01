#include "main.h"



/**================================================================
		读取Flash
================================================================*/
uint32_t FLASH_ReadWord(uint32_t address)
{
  return *(__IO uint32_t*)address; 
}


int main()
{
//	FLASH_Unlock();
//	FLASH_EraseOnePage(0x08007800);
//	for(int i=0;i<8;i++)
//	{
//		FLASH_EraseOnePage(0x08010000+i*2048);
//	}
	USART2_Init(115200);
	while(1)
	{
		if(FLASH_ReadWord(0x08007800) == 0x12345678)
		{
			Flash_write_ok = 1;
		}
		if(Flash_write_ok == 0)
		{
			Flash_Usart2_Rec_Data();	
		}
		else if(Flash_write_ok == 1)
		{
			iap_load_app(FLASH_START_ADDR);
		}
	}
}
