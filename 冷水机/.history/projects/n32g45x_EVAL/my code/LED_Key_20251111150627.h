#ifndef __LED_KEY_H
#define __LED_KEY_H

typedef struct {
    u8 key_status;  // 对应原Key_get_satus()的返回值（UART2_rec[6]）
    u8 key_data;    // 对应原Key_get()的返回值（UART2_rec[7]）
} KEY_Info;

extern u8 LED_onoff;

KEY_Info Key_get(void);

void LED_Clear(void);
void LED_Key_Fun(u8 key_value, u8 key_status);


#endif
