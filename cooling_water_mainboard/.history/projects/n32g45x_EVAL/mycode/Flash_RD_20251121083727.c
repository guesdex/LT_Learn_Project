#include "n32g45x.h"
#include "Flash_RD.h"

u8 Flash_cmd = 0;       // 
u8 Flash_write_ok = 0;
u32 Flash_write_data = 0x00000000;

#define Jump_Addr 0X08008000
#define Flash_start_addr Jump_Addr - 0x800   // 跳转地址减去0x800，就是flash的起始地址,从0x08007800

// 对Flash进行读写操作
void Flash_RD_Fun(void)
{
    if(Flash_cmd == 1)          // 实现"找到第一个空地址并写入后立即退出"的逻辑
    {
        Flash_cmd = 0;
        u16 addr;            // 偏移地址
        u32 data;            // flash数据
        for(addr = 0; addr < 500; addr++)
        {
            data = *(__IO u32 *)(Flash_start_addr + addr * 4);
            if(data == 0xFFFFFFFF)               // 找到第一个空地址
            {
                FLASH_ProgramWord(Flash_start_addr + addr * 4, Flash_write_data);
                if(Flash_write_data == 2)
                {
                    Flash_write_ok = 1;
                }
                break;                          // 写入Flash_write_data后，跳出循环
            }
        }
    }
    else if(Flash_cmd == 2)
    {
        
    }
}