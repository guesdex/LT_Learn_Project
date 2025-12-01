#ifndef __IAP_H__
#define __IAP_H__

#define FLASH_APP_SIZE 			1024*7			 		// APP的大小 7kB
#define FLASH_PAGE_SIZE 		2048			 			// 每页大小 2048B
#define FLASH_APP_BASE_ADDR 	0x08010000			 		// APP的起始地址 0x08010000
#define FLASH_START_ADDR 		FLASH_APP_BASE_ADDR			// FLASH的起始地址

typedef void (*iapfun)(void);

extern u8 flash_buf[2060];
extern uint8_t pages_number;
extern uint8_t Flash_write_ok;

void iap_load_app(u32 appxaddr);
int32_t app_flag_write(uint32_t data ,uint32_t start_add);
void iap_update_app(void);

#endif
