#include "mic.h"
#include "main.h"
#include "prj.h"




void bsp_mic_init(void)
{
    MIC = 1;
    P3MOD32 = P3MOD32 & 0xF0 | PIN_L_MODE_OD_WAKEUP;    // P3.2 配置为开漏+唤醒
}


