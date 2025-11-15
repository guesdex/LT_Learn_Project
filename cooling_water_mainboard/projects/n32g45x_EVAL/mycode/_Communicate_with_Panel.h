#ifndef __COMMUNICATE_WITH_PANEL_H__
#define __COMMUNICATE_WITH_PANEL_H__

extern u8 Start_flag;
extern u8 Heat_Cool_flag;
extern u8 Ozone_flag;
extern u8 Water_pump_flag;
extern u8 Temp_UpDown_flag;

extern char Temp_Set;
extern u8 Water_Set;

void Receive_with_Panel(void);
void Send_to_Panel(void);


#endif
