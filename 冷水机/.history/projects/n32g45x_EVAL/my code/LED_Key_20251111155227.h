#ifndef __LED_KEY_H
#define __LED_KEY_H

// 功能状态枚举（清晰区分不同功能，避免魔法数字）
typedef enum {
    FUNC_NONE = 0,        // 无持续功能
    FUNC_BREATH_MULTI = 2,// 多区域呼吸灯（对应key_value=2）
    FUNC_BREATH_SINGLE = 4,// 单区域呼吸灯（对应key_value=4）
    FUNC_WATERLIGHT = 5   // 流水灯（对应key_value=5）
} LED_Continuous_Func;



typedef struct {
    u8 key_status;  // 对应原Key_get_satus()的返回值（UART2_rec[6]）
    u8 key_data;    // 对应原Key_get()的返回值（UART2_rec[7]）
} KEY_Info;

u8 LED_onoff = 1;

static LED_Continuous_Func g_current_func = FUNC_NONE; // 静态状态变量，初始无持续功能
u8 data = 0;


KEY_Info Key_get(void);

void LED_Clear(void);
void LED_Key_Fun(u8 key_value, u8 key_status);


#endif
