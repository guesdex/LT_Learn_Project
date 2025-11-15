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


extern u8 Unlock_flag;
extern u8 Start_flag;
extern enum Heat_Cool_Enum Heat_Cool_flag;         // 制热/制冷状态枚举型数据 0：制冷 1：制热
extern u8 Wifi_flag;               // wifi状态标志位 0：不开启 1：开启
extern u8 Ozone_flag;              // 臭氧状态标志位 0：不开启 1：开启
extern u8 Water_pump_flag;         // 水泵状态标志位 0：不开启 1：开启
extern u8 Temp_UpDown_flag;        // 温度设置标志位 0：降低 1：升高

extern char temp;
extern u8 water;
extern u8 LED_onoff;



KEY_Info Key_get(void);

void LED_Clear(void);
void LED_Key_Fun(u8 key_value, u8 key_status);
void Key_Fun(u8 key_value, u8 key_status);


#endif
