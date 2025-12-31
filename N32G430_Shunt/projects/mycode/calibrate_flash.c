#include "n32g430.h"
#include "calibrate_flash.h"
#include "calibrate.h"
#include "stdio.h"

/*
FLASH_Unlock();//解锁flash
FLASH_One_Page_Erase(0x8000);//擦除页
FLASH_Word_Program(0x8000,0x78563412);//写32位数，下一个地址+4
wwe= *(uint32_t*)(0xf800);//读32位数，下一个地址+4
wwf= *(uint8_t*)(0xf800);//读8位数，下一个地址+1

flash地址0x00000000~0x0000ffff,含程序地址

page0  0x00000000~0x000007ff
page1  0x00000800~0x00000fff
page2  0x00001000~0x000017ff
page3  0x00001800~0x00001fff
...
page27 0x0000d800~0x0000dfff  0xd800  保存零点校准数据
page28 0x0000e000~0x0000e7ff  0xe000
page29 0x0000e800~0x0000efff  0xe800
page30 0x0000f000~0x0000f7ff  0xf000
page31 0x0000f800~0x0000ffff
*/

/**
 * @brief 写入零点校准数据到flash
 * @param None
 * @retval None
 * @note   写入校准数据到flash地址0x0000d800~0x0000dfff
 * @warning None
 */
void sq52201_calibrate_data_write_flash(void)
{
    u32 len,addr;
    u32 *ptr = 0;
    FLASH_Unlock();
    if(zero_calibrate_flag > 0)
    {
        FLASH_One_Page_Erase(0xd800);
        ptr = (u32 *)(&s_zero_calibrate.zero_flag);
        len = sizeof(zero_calibrate_t);
        if(len % 4)
        {
            len += 4 - (len % 4);
        }
        for(addr=0; addr < len; addr += 4)
        {
            if(FLASH_EOP != FLASH_Word_Program(0xd800 + addr, *ptr))
            {
                while(1)
                {
                    printf("error");
                }
            }
            ptr +=1;
        }
        zero_calibrate_flag = 0;
    }
}



/**
 * @brief 从flash读取零点校准数据
 * @param None
 * @retval None
 * @note   从flash地址0x0000d800~0x0000dfff读取校准数据
 * @warning None
 */
void sq52201_calibrate_data_read_flash(void)
{
    u8 i = 0;
    u32 len,addr;
    u32 data[10] = {0};
    FLASH_Unlock();
    len = sizeof(zero_calibrate_t);
    if(len % 4)
    {
        len += 4 - (len % 4);
    }
    for(addr=0; addr < len; addr += 4)
    {
        data[i++] = (*(__IO u32 *)(0xd800 + addr));
    }
    s_zero_calibrate = *(zero_calibrate_t *)(&data[0]);
}

