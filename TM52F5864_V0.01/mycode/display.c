#include "prj.h"



UI_Index_Def ui_index;
uint16_t ui_time_cnt;
uint8_t ui_step;
uint16_t ui_step_cnt;

Device_OnOff_Def Device_OnOff = DEVICE_OFF;



#define DIS_DEVICE_ON_CNT_MAX 6
#define DIS_DEVICE_OFF_CNT_MAX 6
uint8_t Dis_Device_On(void)
{
    uint8_t i = 0;
	switch(ui_step)
	{
		case 0:
		{
			LED_All_Set(0X00);
            ui_step_cnt = 0;
			ui_step++;
		}
		break;
		case 1:
		{
            ui_step_cnt++;
			if     (ui_step_cnt<1*DIS_DEVICE_ON_CNT_MAX){A3=1;}
			else if(ui_step_cnt<2*DIS_DEVICE_ON_CNT_MAX){B3=1;}
			else if(ui_step_cnt<3*DIS_DEVICE_ON_CNT_MAX){C3=1;}
			else if(ui_step_cnt<4*DIS_DEVICE_ON_CNT_MAX){D3=1;E3=1;}
			else if(ui_step_cnt<5*DIS_DEVICE_ON_CNT_MAX){F3=1;G3=1;}
            else if(ui_step_cnt<6*DIS_DEVICE_ON_CNT_MAX){B4=1;A4=1;}
            else if(ui_step_cnt<7*DIS_DEVICE_ON_CNT_MAX){C4=1;}
            else if(ui_step_cnt<8*DIS_DEVICE_ON_CNT_MAX){E4=1;D4=1;}
            else if(ui_step_cnt<9*DIS_DEVICE_ON_CNT_MAX){F4=1;}
            else if(ui_step_cnt<10*DIS_DEVICE_ON_CNT_MAX){G4=1;}
            else if(ui_step_cnt<11*DIS_DEVICE_ON_CNT_MAX){A5=1;}
            else if(ui_step_cnt<12*DIS_DEVICE_ON_CNT_MAX){B5=1;}
            else if(ui_step_cnt<13*DIS_DEVICE_ON_CNT_MAX){C5=1;}
            else if(ui_step_cnt<14*DIS_DEVICE_ON_CNT_MAX){D5=1;}
            else if(ui_step_cnt<15*DIS_DEVICE_ON_CNT_MAX){E5=1;F5=1;G5=1;}
            else if(ui_step_cnt<16*DIS_DEVICE_ON_CNT_MAX){A6=1;A1=1;B1=1;F1=1;A2=1;B2=1;F2=1;}
            else if(ui_step_cnt<17*DIS_DEVICE_ON_CNT_MAX){B6=1;C1=1;D1=1;E1=1;G1=1;C2=1;D2=1;E2=1;G2=1;}
            else {ui_step_cnt=0;i=1;}
		}
        break;
		default:
		    break;
	}
	return i;
}


uint8_t Dis_Device_Off(void)
{
    uint8_t i = 0;
	switch(ui_step)
	{
		case 0:
		{
			LED_All_Set(0xff);
            ui_step_cnt = 0;
			ui_step++;
		}
		break;
		case 1:
		{
            ui_step_cnt++;
            if     (ui_step_cnt<1*DIS_DEVICE_OFF_CNT_MAX){LED_All_Set(0xff);}
			else if(ui_step_cnt<2*DIS_DEVICE_OFF_CNT_MAX){A6=0;A1=0;B1=0;F1=0;A2=0;B2=0;F2=0;}
            else if(ui_step_cnt<3*DIS_DEVICE_OFF_CNT_MAX){B6=0;C1=0;D1=0;E1=0;G1=0;C2=0;D2=0;E2=0;G2=0;}
			else if(ui_step_cnt<4*DIS_DEVICE_OFF_CNT_MAX){E5=0;F5=0;G5=0;}
            else if(ui_step_cnt<5*DIS_DEVICE_OFF_CNT_MAX){D5=0;}
            else if(ui_step_cnt<6*DIS_DEVICE_OFF_CNT_MAX){C5=0;}
            else if(ui_step_cnt<7*DIS_DEVICE_OFF_CNT_MAX){B5=0;}
            else if(ui_step_cnt<8*DIS_DEVICE_OFF_CNT_MAX){A5=0;}
            else if(ui_step_cnt<9*DIS_DEVICE_OFF_CNT_MAX){G4=0;}
            else if(ui_step_cnt<10*DIS_DEVICE_OFF_CNT_MAX){F4=0;}
            else if(ui_step_cnt<11*DIS_DEVICE_OFF_CNT_MAX){E4=0;D4=0;}
            else if(ui_step_cnt<12*DIS_DEVICE_OFF_CNT_MAX){C4=0;}
            else if(ui_step_cnt<13*DIS_DEVICE_OFF_CNT_MAX){B4=0;A4=0;}
            else if(ui_step_cnt<14*DIS_DEVICE_OFF_CNT_MAX){F3=0;G3=0;}
            else if(ui_step_cnt<15*DIS_DEVICE_OFF_CNT_MAX){D3=0;E3=0;}
            else if(ui_step_cnt<16*DIS_DEVICE_OFF_CNT_MAX){C3=0;}
            else if(ui_step_cnt<17*DIS_DEVICE_OFF_CNT_MAX){B3=0;}
            else if(ui_step_cnt<18*DIS_DEVICE_OFF_CNT_MAX){A3=0;}
			else {i=1;ui_step_cnt = 0;}
        }
		break;
		default:
		    break;
	}
	return i;
}


void Dis_PowerUp(void)
{
    LED_All_Set(0xff);
}


#define DIS_LOW_BAT_CNT_MAX 30
uint8_t Dis_LowBat(void)
{
    uint8_t i = 0;

    switch(ui_step)
    {
        case 0:
        {
            LED_All_Set(0x00);
            ui_step++;
            ui_step_cnt = 0;
        }
        break;
        case 1:
        {
            ui_step_cnt++;
            if     (ui_step_cnt<1*DIS_LOW_BAT_CNT_MAX){DIS_LINGHT_SHOW(0);Dig_All(0);}
            else if(ui_step_cnt<2*DIS_LOW_BAT_CNT_MAX){DIS_LINGHT_SHOW(1);Dig_Number(BAT_Level);}
            else if(ui_step_cnt<3*DIS_LOW_BAT_CNT_MAX){DIS_LINGHT_SHOW(0);Dig_All(0);}
            else if(ui_step_cnt<4*DIS_LOW_BAT_CNT_MAX){DIS_LINGHT_SHOW(1);Dig_Number(BAT_Level);}
            else if(ui_step_cnt<5*DIS_LOW_BAT_CNT_MAX){DIS_LINGHT_SHOW(0);Dig_All(0);}
            else if(ui_step_cnt<6*DIS_LOW_BAT_CNT_MAX){DIS_LINGHT_SHOW(1);Dig_Number(BAT_Level);}
            else if(ui_step_cnt<7*DIS_LOW_BAT_CNT_MAX){DIS_LINGHT_SHOW(0);Dig_All(0);}
            else if(ui_step_cnt<8*DIS_LOW_BAT_CNT_MAX){DIS_LINGHT_SHOW(1);Dig_Number(BAT_Level);}
            else if(ui_step_cnt<9*DIS_LOW_BAT_CNT_MAX){DIS_LINGHT_SHOW(0);Dig_All(0);}
            else if(ui_step_cnt<10*DIS_LOW_BAT_CNT_MAX){DIS_LINGHT_SHOW(1);Dig_Number(BAT_Level);}
            else if(ui_step_cnt<11*DIS_LOW_BAT_CNT_MAX){DIS_LINGHT_SHOW(0);Dig_All(0);}
            else if(ui_step_cnt<12*DIS_LOW_BAT_CNT_MAX){DIS_LINGHT_SHOW(1);Dig_Number(BAT_Level);}
            else {i=1;}

            DIS_LINE_SHOW(1);
        }
        break;
    }
    return i;
}


uint8_t Dis_LowBat_Alarm(void)
{
   uint8_t i = 0;

   switch(ui_step)
   {
       case 0:
       {
           LED_All_Set(0x00);
           ui_step++;
           ui_step_cnt = 0;
       }
       break;
       case 1:
       {
            ui_step_cnt++;
            if     (ui_step_cnt<1*DIS_LOW_BAT_CNT_MAX){DIS_LINGHT_SHOW(0);Dig_All(0);}
            else if(ui_step_cnt<2*DIS_LOW_BAT_CNT_MAX){DIS_LINGHT_SHOW(1);Dig_Number(BAT_Level);}
            else if(ui_step_cnt<3*DIS_LOW_BAT_CNT_MAX){DIS_LINGHT_SHOW(0);Dig_All(0);}
            else if(ui_step_cnt<4*DIS_LOW_BAT_CNT_MAX){DIS_LINGHT_SHOW(1);Dig_Number(BAT_Level);}
            else if(ui_step_cnt<5*DIS_LOW_BAT_CNT_MAX){DIS_LINGHT_SHOW(0);Dig_All(0);}
            else if(ui_step_cnt<6*DIS_LOW_BAT_CNT_MAX){DIS_LINGHT_SHOW(1);Dig_Number(BAT_Level);}
            else if(ui_step_cnt<7*DIS_LOW_BAT_CNT_MAX){DIS_LINGHT_SHOW(0);Dig_All(0);}
            else if(ui_step_cnt<8*DIS_LOW_BAT_CNT_MAX){DIS_LINGHT_SHOW(1);Dig_Number(BAT_Level);}
            else if(ui_step_cnt<9*DIS_LOW_BAT_CNT_MAX){DIS_LINGHT_SHOW(0);Dig_All(0);}
            else if(ui_step_cnt<10*DIS_LOW_BAT_CNT_MAX){DIS_LINGHT_SHOW(1);Dig_Number(BAT_Level);}
            else if(ui_step_cnt<11*DIS_LOW_BAT_CNT_MAX){DIS_LINGHT_SHOW(0);Dig_All(0);}
            else if(ui_step_cnt<12*DIS_LOW_BAT_CNT_MAX){DIS_LINGHT_SHOW(1);Dig_Number(BAT_Level);}
            else if(ui_step_cnt<13*DIS_LOW_BAT_CNT_MAX){DIS_LINGHT_SHOW(0);Dig_All(0);}
            else if(ui_step_cnt<14*DIS_LOW_BAT_CNT_MAX){DIS_LINGHT_SHOW(1);Dig_Number(BAT_Level);}
            else if(ui_step_cnt<15*DIS_LOW_BAT_CNT_MAX){DIS_LINGHT_SHOW(0);Dig_All(0);}
            else if(ui_step_cnt<16*DIS_LOW_BAT_CNT_MAX){DIS_LINGHT_SHOW(1);Dig_Number(BAT_Level);}
            else if(ui_step_cnt<17*DIS_LOW_BAT_CNT_MAX){DIS_LINGHT_SHOW(0);Dig_All(0);}
            else if(ui_step_cnt<18*DIS_LOW_BAT_CNT_MAX){DIS_LINGHT_SHOW(1);Dig_Number(BAT_Level);}
            else if(ui_step_cnt<19*DIS_LOW_BAT_CNT_MAX){DIS_LINGHT_SHOW(0);Dig_All(0);}
            else if(ui_step_cnt<20*DIS_LOW_BAT_CNT_MAX){DIS_LINGHT_SHOW(1);Dig_Number(BAT_Level);}
            else {i=1;ui_step_cnt = 0;}
            DIS_LINE_SHOW(1);
       }
       break;
   }
   return i;
}


void Dis_Switch_On(void)
{
    switch(ui_step)
    {
        case 0:
        {
//            DIS_POWER_SHOW(0);
//            DIS_NOR_SHOW(0);
            ui_step++;
        }
        break;
        case 1:
        {
            if(out_mode == OUT_MODE_POWER)
            {
                DIS_POWER_SHOW(1);DIS_NOR_SHOW(0);
            }
            else
            {
                DIS_NOR_SHOW(1);DIS_POWER_SHOW(0);
            }
            DIS_TOP_LOG_SHOW(1);
            DIS_JUVOUS_SHOW(1);
            DIS_PAT_SHOW(1);
            DIS_LINE_SHOW(1);
            DIS_LINGHT_SHOW(1);
            Dig_Number(BAT_Level);
            ui_step++;
        }
        break;
        case 2:
        {
            
        }
        break;
        default:
            break;
   }
}


#define DIS_SMOKE_CNT_MAX 10
void Dis_Smoke(void)
{

    switch(ui_step)
    {
        case 0:
        {
            LED_All_Set(0x00);
            ui_step++;
            ui_step_cnt = 0;
        }
        break;
        case 1:
        {
            ui_step_cnt++;
            if     (ui_step_cnt<1*DIS_SMOKE_CNT_MAX){A3=1;}
            else if(ui_step_cnt<2*DIS_SMOKE_CNT_MAX){B3=1;}
            else if(ui_step_cnt<3*DIS_SMOKE_CNT_MAX){C3=1;}
            else if(ui_step_cnt<4*DIS_SMOKE_CNT_MAX){D3=1;E3=1;}
            else if(ui_step_cnt<5*DIS_SMOKE_CNT_MAX){F3=1;}
            else if(ui_step_cnt<6*DIS_SMOKE_CNT_MAX){G3=1;}
            else if(ui_step_cnt<7*DIS_SMOKE_CNT_MAX){B4=1;}
            else if(ui_step_cnt<8*DIS_SMOKE_CNT_MAX){A4=1;}
            else if(ui_step_cnt<9*DIS_SMOKE_CNT_MAX){C4=1;}
            else if(ui_step_cnt<10*DIS_SMOKE_CNT_MAX){D4=1;}
            else if(ui_step_cnt<11*DIS_SMOKE_CNT_MAX){E4=1;}
            else {ui_step_cnt=0;LED_All_Set(0x00);}

            DIS_LINE_SHOW(1);
            DIS_LINGHT_SHOW(1);
            if(out_mode == OUT_MODE_POWER)
            {
                DIS_POWER_SHOW(1);DIS_NOR_SHOW(0);
            }
            else
            {
                DIS_NOR_SHOW(1);DIS_POWER_SHOW(0);
            }
            Dig_Number(BAT_Level);
        }
        break;
        default:
        break;
    }
}

uint8_t Dis_Smoke_Stop(void)
{
   uint8_t i = 0;
   switch(ui_step)
   {
       case 0:
       {
           ui_step_cnt = 0;
           ui_step++;
       }
       break;
       case 1:
       {
           ui_step_cnt++;
           if(ui_step_cnt<=100){}
           else {i=1;}
       }
       break;
   default:
       break;
   }
   return i;
}


#define DIS_SMOKE_TIME_OUT_CNT_MAX 30
uint8_t Dis_Smoke_TimeOut(void)
{
    uint8_t i = 0;
    switch (ui_step)
    {
        case 0:
        {
            LED_All_Set(0x00);
            ui_step++;
            ui_step_cnt = 0;
        }
        break;
        case 1:
        {
                ui_step_cnt++;
                if     (ui_step_cnt<1*DIS_SMOKE_TIME_OUT_CNT_MAX){LED_All_Set(0xff);}
                else if(ui_step_cnt<2*DIS_SMOKE_TIME_OUT_CNT_MAX){LED_All_Set(0x00);}
                else if(ui_step_cnt<3*DIS_SMOKE_TIME_OUT_CNT_MAX){LED_All_Set(0xff);}
                else if(ui_step_cnt<4*DIS_SMOKE_TIME_OUT_CNT_MAX){LED_All_Set(0x00);}
                else if(ui_step_cnt<5*DIS_SMOKE_TIME_OUT_CNT_MAX){LED_All_Set(0xff);}
                else if(ui_step_cnt<6*DIS_SMOKE_TIME_OUT_CNT_MAX){LED_All_Set(0x00);}
                else if(ui_step_cnt<7*DIS_SMOKE_TIME_OUT_CNT_MAX){LED_All_Set(0xff);}
                else if(ui_step_cnt<8*DIS_SMOKE_TIME_OUT_CNT_MAX){LED_All_Set(0x00);}
                else if(ui_step_cnt<9*DIS_SMOKE_TIME_OUT_CNT_MAX){LED_All_Set(0xff);}
                else if(ui_step_cnt<10*DIS_SMOKE_TIME_OUT_CNT_MAX){LED_All_Set(0x00);}
                else if(ui_step_cnt<11*DIS_SMOKE_TIME_OUT_CNT_MAX){LED_All_Set(0xff);}
                else if(ui_step_cnt<12*DIS_SMOKE_TIME_OUT_CNT_MAX){LED_All_Set(0x00);}
                else if(ui_step_cnt<13*DIS_SMOKE_TIME_OUT_CNT_MAX){LED_All_Set(0xff);}
                else if(ui_step_cnt<14*DIS_SMOKE_TIME_OUT_CNT_MAX){LED_All_Set(0x00);}
                else if(ui_step_cnt<15*DIS_SMOKE_TIME_OUT_CNT_MAX){LED_All_Set(0xff);}
                else if(ui_step_cnt<16*DIS_SMOKE_TIME_OUT_CNT_MAX){LED_All_Set(0x00);}
                else {i=1;}
        }
        break;
    default:
        break;
   }
   return i;
}


#define DIS_CHARGE_CNT_MAX 300
void Dis_ChargerIn(void)
{
   switch (ui_step)
   {
       case 0:
       {
           LED_All_Set(0x00);
           ui_step++;
           Dis_Charge_Step=0;
           ui_step_cnt=0;
           F_CHARGE_BREATH = 0;
       }
        break;
       case 1:
       {
           ui_step_cnt++;
           if(BAT_Level==100){ui_step++;break;}
           if(ui_step_cnt<=DIS_CHARGE_CNT_MAX){LED_All_Set(0xff);}
           else{LED_All_Set(0x00);ui_step_cnt=0;ui_step++;}
       }
       break;
       case 2:
       {
            if(Dis_Charge_Step < 2)
           {
               Dig_Number(BAT_Level);
               DIS_LINE_SHOW(1);
               F_CHARGE_BREATH = 1;
           }
           else if(Dis_Charge_Step == 2)
           {
               Dig_Number(100);
               DIS_LINE_SHOW(1);
               F_CHARGE_BREATH = 0;
               DIS_LINGHT_SHOW(1);
           }
           else
           {
               LED_All_Set(0x00);
           }
       }
   default:
       break;
   }
}


void Dis_ChargerOut(void)
{
    if(BAT_Level==100){LED_All_Set(0xff);}
    else{UI_Index_Set(UI_MAIN,WorkTime_10mS_Cnt_SET_S(1));}
}


#define DIS_SHORT_OPEN_CNT_MAX 30
uint8_t Dis_Short(void)
{
    uint8_t i = 0;
    switch (ui_step)
    {
        case 0:
        {
            LED_All_Set(0x00);
            ui_step++;
            ui_step_cnt=0;
        }
            break;
        case 1:
        {
            ui_step_cnt++;
            if     (ui_step_cnt<DIS_SHORT_OPEN_CNT_MAX){LED_All_Set(0x00);}
            else if(ui_step_cnt<2*DIS_SHORT_OPEN_CNT_MAX){LED_All_Set(0xff);}
            else if(ui_step_cnt<3*DIS_SHORT_OPEN_CNT_MAX){LED_All_Set(0x00);}
            else if(ui_step_cnt<4*DIS_SHORT_OPEN_CNT_MAX){LED_All_Set(0xff);}
            else if(ui_step_cnt<5*DIS_SHORT_OPEN_CNT_MAX){LED_All_Set(0x00);}
            else if(ui_step_cnt<6*DIS_SHORT_OPEN_CNT_MAX){LED_All_Set(0xff);}
            else if(ui_step_cnt<7*DIS_SHORT_OPEN_CNT_MAX){LED_All_Set(0x00);}
            else if(ui_step_cnt<8*DIS_SHORT_OPEN_CNT_MAX){LED_All_Set(0xff);}
            else if(ui_step_cnt<9*DIS_SHORT_OPEN_CNT_MAX){LED_All_Set(0x00);}
            else if(ui_step_cnt<10*DIS_SHORT_OPEN_CNT_MAX){LED_All_Set(0xff);}
            else {i=1;}
        }
        break;
    default:
        break;
    }
    return i;
}


uint8_t Dis_Open_Load(void)
{
    uint8_t i = 0;
    switch (ui_step)
    {
        case 0:
        {
            LED_All_Set(0x00);
            ui_step_cnt=0;
            ui_step++;
        }
        break;
        case 1:
        {
            ui_step_cnt++;
            if(ui_step_cnt<DIS_SHORT_OPEN_CNT_MAX){LED_All_Set(0x00);}
            else if(ui_step_cnt<2*DIS_SHORT_OPEN_CNT_MAX){LED_All_Set(0xff);}
            else if(ui_step_cnt<3*DIS_SHORT_OPEN_CNT_MAX){LED_All_Set(0x00);}
            else if(ui_step_cnt<4*DIS_SHORT_OPEN_CNT_MAX){LED_All_Set(0xff);}
            else if(ui_step_cnt<5*DIS_SHORT_OPEN_CNT_MAX){LED_All_Set(0x00);}
            else if(ui_step_cnt<6*DIS_SHORT_OPEN_CNT_MAX){LED_All_Set(0xff);}
            else {i=1;}
        }
        break;
    default:
        break;
    }
    return i;
}


void UI_Index_Set(UI_Index_Def index_mode, uint16_t worktime)
{
    ui_index = index_mode;
    ui_time_cnt = worktime;
    ui_step = 0;
    breathcnt = 0;
    dutycnt = 0;
    direct = 1;
}


void lcd_mcg(void)
{
    switch(ui_index)
    {
        case UI_OFF:
        {
            LED_All_Set(0x00);
            if(F_CHARGE_IN)
            {
                UI_Index_Set(UI_CHARGER_IN,WorkTime_10mS_Cnt_SET_S(2));      // 执行充电动画
            }

        }
        break;
        case UI_POWER_UP:
        {
			// if(ui_time_cnt>8)
			// 	Dis_PowerUp();
			// else
			// 	LED_All_Set(0x00);          // 在测电源电压来显示电量之前，需要将屏幕关闭，不然测得电源电压会偏低
            // if(ui_time_cnt==0)
            // {
            //     UI_Index_Set(UI_OFF,WorkTime_10mS_Cnt_SET_S(0.1));        // 显示清零
            //     BAT_Level = get_init_bat_lev();
            // }
        }
        break;
        case UI_MAIN:
        {
            Dis_Switch_On();
            if(ui_time_cnt==0)
            {
                UI_Index_Set(UI_DEVICE_OFF,WorkTime_10mS_Cnt_SET_S(1));        // 显示清零
            }
        }
        break;
        case UI_SMOKE:
        {
            ui_time_cnt = WorkTime_10mS_Cnt_SET_S(2);
            Dis_Smoke();
            if(ui_time_cnt==0)
            {
                UI_Index_Set(UI_OFF,WorkTime_10mS_Cnt_SET_S(0));        // 显示清零
            }
        }
        break;
        case UI_SMOKE_STOP:
        {
            ui_time_cnt = WorkTime_10mS_Cnt_SET_S(1);
            if(Dis_Smoke_Stop())
            {
                ui_time_cnt = 0;
            }
            if(ui_time_cnt==0)
            {
                UI_Index_Set(UI_OFF,WorkTime_10mS_Cnt_SET_S(0));
            }
        }
        break;
        case UI_SMOKE_TIME_OUT:
        {
            ui_time_cnt = WorkTime_10mS_Cnt_SET_S(2);
            if(Dis_Smoke_TimeOut())
            {
                ui_time_cnt = 0;
            }
            if(ui_time_cnt==0)
            {
                UI_Index_Set(UI_OFF,WorkTime_10mS_Cnt_SET_S(0));
            }
        }
        break;
        case UI_CHARGER_IN:
        {
            Dis_ChargerIn();
        }
        break;
        case UI_CHARGER_OUT:
        {
            Dis_ChargerOut();
            if(ui_time_cnt==0)
            {
                UI_Index_Set(UI_OFF,WorkTime_10mS_Cnt_SET_S(0));        // 显示清零
            }
        }
        break;
        case UI_LOW_BAT:
        {
            ui_time_cnt = WorkTime_10mS_Cnt_SET_S(2);
            if(Dis_LowBat())
            {
                ui_time_cnt = 0;
            }
            if(ui_time_cnt==0)
            {
                UI_Index_Set(UI_OFF,WorkTime_10mS_Cnt_SET_S(0));        // 显示清零
            }
        }
        break;
        case UI_SHORT:
        {
            ui_time_cnt = WorkTime_10mS_Cnt_SET_S(2);
            if(Dis_Short())
            {
                ui_time_cnt = 0;
            }
            if(ui_time_cnt==0)
            {
                UI_Index_Set(UI_OFF,WorkTime_10mS_Cnt_SET_S(0));        // 显示清零
            }
        }
        break;
        case UI_OPEN_LOAD:
        {
            ui_time_cnt = WorkTime_10mS_Cnt_SET_S(2);
            if(Dis_Open_Load())
            {
                ui_time_cnt = 0;
            }
            if(ui_time_cnt==0)
            {
                UI_Index_Set(UI_OFF,WorkTime_10mS_Cnt_SET_S(0));        // 显示清零
            }
        }
        break;
        case UI_LOW_BAT_ALARM:
        {
            ui_time_cnt = WorkTime_10mS_Cnt_SET_S(2);
            if(Dis_LowBat_Alarm())
            {
                ui_time_cnt = 0;
            }
            if(ui_time_cnt==0)
            {
                UI_Index_Set(UI_OFF,WorkTime_10mS_Cnt_SET_S(0));        // 显示清零
            }
        }
        break;
        case UI_DEVICE_ON:
        {
            ui_time_cnt = WorkTime_10mS_Cnt_SET_S(1);
            if(Dis_Device_On())
            {
                ui_time_cnt = 0;
            }
            if(ui_time_cnt==0)
            {
                UI_Index_Set(UI_MAIN,WorkTime_10mS_Cnt_SET_S(3));        // 显示清零
            }
        }
        break;
        case UI_DEVICE_OFF:
        {
            ui_time_cnt = WorkTime_10mS_Cnt_SET_S(1);
            if(Dis_Device_Off())
            {
                ui_time_cnt = 0;
            }
            if(ui_time_cnt==0)
            {
                UI_Index_Set(UI_OFF,WorkTime_10mS_Cnt_SET_S(0));        // 显示清零
            }
        }
        break;
        default:
        {
            UI_Index_Set(UI_OFF,WorkTime_10mS_Cnt_SET_S(0));        // 显示清零
        }
        break;
    }
}



