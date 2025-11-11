#ifndef __WBR3_H__
#define __WBR3_H__


extern u8 wifi_mode;
extern u8 wifi_status;



void WBR3_Init(void);
void WiFi_Status_Show(void);
void wifi_mode_switch(u8 wifi_mode);

#endif
