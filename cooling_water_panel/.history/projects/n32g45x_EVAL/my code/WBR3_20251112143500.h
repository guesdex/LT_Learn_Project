#ifndef __WBR3_H__
#define __WBR3_H__


extern u8 wifi_mode;
extern u8 wifi_status;



void WBR3_Init(void);
void WiFi_Status_Show(void);
void WiFi_LED_Blink(u16 time);

void wifi_mode_switch(void);

#endif
