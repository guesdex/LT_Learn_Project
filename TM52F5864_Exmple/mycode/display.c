#include "display.h"
#include "main.h"
#include "prj.h"


/* 共阴码 0~9，A~F，1代表数码管对应bit点亮，0熄灭 */
code const unsigned char num_table[] = 
{
   0x3f, 0x06, 0x5b, 0x4f, 0x66, 0x6d, 0x7d, 0x07, 0x7f, 0x6f,     // 0~9
   0x77, 0x7c, 0x39, 0x5e, 0x79, 0x71,     // A~F
   0x00, // 全灭 16
   0xff, // 全亮 17
};


Dis_Index_Def Dis_Index;
uint16_t Dis_TimeCnt;
uint8_t Display_Step;
uint16_t Display_Step_Cnt;

Device_OnOff_Def Device_OnOff = DEVICE_OFF;


void Dis_All_Set(uint8_t disbuff)
{
    uint8_t i;
    for(i=0;i<9;i++)
    {
        LED_Data[i].data1 = disbuff;
    }
}


void Dis_Dig_GeWei(uint8_t data1)
{
    uint8_t i;
    i = data1;
    i = num_table[i];
    
    LED_Data[_2].data1 = i;
}


void Dis_Dig_ShiWei(uint8_t data1)
{
    uint8_t i;
    i = data1;
    i = num_table[i];
   
    LED_Data[_1].data1 = i;
}


void Dis_Dig_BaiWei(uint8_t data1)
{
    if(0)               // 百位根据电量是否满判断显示
    {
        LED_POINT(_A,_6) = 1;
        LED_POINT(_B,_6) = 1;  
    }
    else
    {
        LED_POINT(_A,_6) = 0;
        LED_POINT(_B,_6) = 0;
    }
}


void Dis_Dig_Number(uint8_t data1)
{
    uint8_t i;
    i = data1;
    if(i >= 100)
    {
        LED_POINT(_A,_6) = 1;
        LED_POINT(_B,_6) = 1;
        Dis_Dig_ShiWei(0);
        Dis_Dig_GeWei(0);  
    }
    else
    {
        LED_POINT(_A,_6) = 0;
        LED_POINT(_B,_6) = 0;
        Dis_Dig_ShiWei(i/10);
        Dis_Dig_GeWei(i%10);  
    }
}



void Dis_Dig_All(uint8_t x)
{
    LED_POINT(_A,_1)=x;LED_POINT(_B,_1)=x;LED_POINT(_C,_1)=x;LED_POINT(_D,_1)=x;LED_POINT(_E,_1)=x;LED_POINT(_F,_1)=x;LED_POINT(_G,_1)=x;
    LED_POINT(_A,_2)=x;LED_POINT(_B,_2)=x;LED_POINT(_C,_2)=x;LED_POINT(_D,_2)=x;LED_POINT(_E,_2)=x;LED_POINT(_F,_2)=x;LED_POINT(_G,_2)=x;
    LED_POINT(_A,_6)=x;LED_POINT(_B,_6)=x;
}



#define DIS_DEVICE_ON_CNT_MAX 6
#define DIS_DEVICE_OFF_CNT_MAX 6
uint8_t Dis_Device_On(void)
{
    uint8_t i = 0;
	switch(Display_Step)
	{
		case 0:
		{
			Dis_All_Set(0X00);
            Display_Step_Cnt = 0;
			Display_Step++;
		}
		break;
		case 1:
		{
            Display_Step_Cnt++;
			if     (Display_Step_Cnt<1*DIS_DEVICE_ON_CNT_MAX){A3=1;}
			else if(Display_Step_Cnt<2*DIS_DEVICE_ON_CNT_MAX){B3=1;}
			else if(Display_Step_Cnt<3*DIS_DEVICE_ON_CNT_MAX){C3=1;}
			else if(Display_Step_Cnt<4*DIS_DEVICE_ON_CNT_MAX){D3=1;E3=1;}
			else if(Display_Step_Cnt<5*DIS_DEVICE_ON_CNT_MAX){F3=1;G3=1;}
            else if(Display_Step_Cnt<6*DIS_DEVICE_ON_CNT_MAX){B4=1;A4=1;}
            else if(Display_Step_Cnt<7*DIS_DEVICE_ON_CNT_MAX){C4=1;}
            else if(Display_Step_Cnt<8*DIS_DEVICE_ON_CNT_MAX){E4=1;D4=1;}
            else if(Display_Step_Cnt<9*DIS_DEVICE_ON_CNT_MAX){F4=1;}
            else if(Display_Step_Cnt<10*DIS_DEVICE_ON_CNT_MAX){G4=1;}
            else if(Display_Step_Cnt<11*DIS_DEVICE_ON_CNT_MAX){A5=1;}
            else if(Display_Step_Cnt<12*DIS_DEVICE_ON_CNT_MAX){B5=1;}
            else if(Display_Step_Cnt<13*DIS_DEVICE_ON_CNT_MAX){C5=1;}
            else if(Display_Step_Cnt<14*DIS_DEVICE_ON_CNT_MAX){D5=1;}
            else if(Display_Step_Cnt<15*DIS_DEVICE_ON_CNT_MAX){E5=1;F5=1;G5=1;}
            else if(Display_Step_Cnt<16*DIS_DEVICE_ON_CNT_MAX){A6=1;A1=1;B1=1;F1=1;A2=1;B2=1;F2=1;}
            else if(Display_Step_Cnt<17*DIS_DEVICE_ON_CNT_MAX){B6=1;C1=1;D1=1;E1=1;G1=1;C2=1;D2=1;E2=1;G2=1;}
            else {Display_Step_Cnt=0;i=1;}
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
	switch(Display_Step)
	{
		case 0:
		{
			Dis_All_Set(0xff);
            Display_Step_Cnt = 0;
			Display_Step++;
		}
		break;
		case 1:
		{
            Display_Step_Cnt++;
			if      (Display_Step_Cnt<1*DIS_DEVICE_OFF_CNT_MAX){A6=0;A1=0;B1=0;F1=0;A2=0;B2=0;F2=0;}
            else if(Display_Step_Cnt<2*DIS_DEVICE_OFF_CNT_MAX){B6=0;C1=0;D1=0;E1=0;G1=0;C2=0;D2=0;E2=0;G2=0;}
			else if(Display_Step_Cnt<3*DIS_DEVICE_OFF_CNT_MAX){E5=0;F5=0;G5=0;}
            else if(Display_Step_Cnt<4*DIS_DEVICE_OFF_CNT_MAX){D5=0;}
            else if(Display_Step_Cnt<5*DIS_DEVICE_OFF_CNT_MAX){C5=0;}
            else if(Display_Step_Cnt<6*DIS_DEVICE_OFF_CNT_MAX){B5=0;}
            else if(Display_Step_Cnt<7*DIS_DEVICE_OFF_CNT_MAX){A5=0;}
            else if(Display_Step_Cnt<8*DIS_DEVICE_OFF_CNT_MAX){G4=0;}
            else if(Display_Step_Cnt<9*DIS_DEVICE_OFF_CNT_MAX){F4=0;}
            else if(Display_Step_Cnt<10*DIS_DEVICE_OFF_CNT_MAX){E4=0;D4=0;}
            else if(Display_Step_Cnt<11*DIS_DEVICE_OFF_CNT_MAX){C4=0;}
            else if(Display_Step_Cnt<12*DIS_DEVICE_OFF_CNT_MAX){B4=0;A4=0;}
            else if(Display_Step_Cnt<13*DIS_DEVICE_OFF_CNT_MAX){F3=0;G3=0;}
            else if(Display_Step_Cnt<14*DIS_DEVICE_OFF_CNT_MAX){D3=0;E3=0;}
            else if(Display_Step_Cnt<15*DIS_DEVICE_OFF_CNT_MAX){C3=0;}
            else if(Display_Step_Cnt<16*DIS_DEVICE_OFF_CNT_MAX){B3=0;}
            else if(Display_Step_Cnt<17*DIS_DEVICE_OFF_CNT_MAX){A3=0;}
			else {i=1;Display_Step_Cnt = 0;}
        }
		break;
		default:
		    break;
	}
	return i;
}


void Dis_Charge_OutMode(void)
{
    switch (Display_Step)
    {
        case 0:
        {
            Dis_All_Set(0x00);
            Display_Step++;
        }
        break;
        case 1:
        {
            if(Out_Mode == OUT_MODE_POWER)
            {
                DIS_POWER_SHOW(1);
            }
            else
            {
                DIS_NOR_SHOW(1);
            }
        }
        break;
    default:
        break;
    }
}

void Dis_PowerUp(void)
{
    Dis_All_Set(0xff);
}




//uint8_t Dis_LowBat(void)
//{
//    uint8_t i = 0;

//    switch(Display_Step)
//    {
//        case 0:
//        {
//            Dis_All_Set(0x00);
//            Display_Step++;
//        }
//        break;
//        case 1:
//        {
//            Dis_Dig_Number(0);
//            DIS_BAT_SHOW(1);
//        }
//        break;
//    }
//    return i;
//}


void Dis_Switch_On(void)
{
   switch(Display_Step)
   {
       case 0:
       {
           DIS_POWER_SHOW(0);
           DIS_NOR_SHOW(0);
           Display_Step++;
       }
       break;
       case 1:
       {
           if(Out_Mode == OUT_MODE_POWER)
           {
               DIS_POWER_SHOW(1);
           }
           else
           {
               DIS_NOR_SHOW(1);
           }
           DIS_TOP_LOG_SHOW(1);
           DIS_JUVOUS_SHOW(1);
           DIS_PAT_SHOW(1);
           DIS_LINE_SHOW(1);
           DIS_LINGHT_SHOW(1);
           Dis_Dig_All(1);
           Display_Step++;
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

//uint8_t smoke_time_shiwei;
//uint8_t smoke_time_gewei;
//void Dis_Smoke(void)
//{
//    uint16_t smoke_time1 = Smoke_Time / 10;
//    smoke_time_shiwei = smoke_time1 / 10;
//    smoke_time_gewei = smoke_time1 % 10;

//    switch(Display_Step)
//    {
//        case 0:
//        {
//            Dis_All_Set(0x00);
//            Display_Step++;
//        }
//        break;
//        case 1:
//        {
//            switch(Out_Mode)
//            {
//                case OUT_MODE_FLAVOR:
//                        DIS_FLAVOR_SHOW(1);
//                    break;
//                case OUT_MODE_BALANCE:
//                        DIS_BALANCE_SHOW(1);
//                    break;
//                case OUT_MODE_CLOUDS:
//                        DIS_CLOUDS_SHOW(1);
//                    break;

//                default:
//                    break;
//            }
//            Dis_Dig_ShiWei(smoke_time_shiwei);
//            Dis_Dig_GeWei(smoke_time_gewei);
//        }
//        break;
//    default:
//        break;
//    }
//    DIS_POINT_SHOW(1);
//}

//uint8_t Dis_Smoke_Stop(void)
//{
//    uint8_t i = 0;
//    Smoke_Time = 0;
//    switch(Display_Step)
//    {
//        case 0:
//        {
//            Display_Step_Cnt = 0;
//            Display_Step++;
//        }
//        break;
//        case 1:
//        {
//            Display_Step_Cnt++;
//            if(Display_Step_Cnt<=200){}
//            else if(Display_Step_Cnt<=400)
//            {
//                Dis_Dig_Number(BAT_PERCENT_TAB[BAT_Level]);
//                DIS_BAT_SHOW(1);
//            }
//            else {Dis_All_Set(0x00);i=1;}
//        }
//        break;
//    default:
//        break;
//    }
//    return i;
//}


//void Dis_Smoke_TimeOut(void)
//{
//    switch (Display_Step)
//    {
//        case 0:
//        {
//            Dis_All_Set(0x00);
//            Display_Step++;
//        }
//        break;
//        case 1:
//        {
//            Dis_Dig_Number(BlinkerCnt);
//            DIS_BLINKER_SHOW(1);
//        }
//        break;
//    default:
//        break;
//    }
//}


//#define PreHeat_Cnt_MAX 70
//uint16_t PreHeat_Cnt;

//uint8_t Dis_PreHeat(void)
//{
//    uint8_t i = 0;
//    uint16_t preheat_time;
//    uint8_t shiwei;
//    uint8_t gewei;

//    switch (Display_Step)
//    {
//        case 0:
//        {
//            Dis_All_Set(0x00);
//            PreHeat_Cnt = WorkTime_10mS_Cnt_SET_S(6.1);
//            Display_Step_Cnt = 0;
//            Display_Step++;
//        }
//            break;
//        case 1:
//        {
//            PreHeat_Cnt--;
//            Display_Step_Cnt++;
//            preheat_time = PreHeat_Cnt / 10;
//            shiwei = preheat_time / 10;
//            gewei = preheat_time % 10;
//            Dis_Dig_ShiWei(shiwei);
//            Dis_Dig_GeWei(gewei);
//            if(Display_Step_Cnt<=1*PreHeat_Cnt_MAX){DIS_FLAVOR_SHOW(1);DIS_BALANCE_SHOW(0);DIS_CLOUDS_SHOW(0);}
//            else if(Display_Step_Cnt<=2*PreHeat_Cnt_MAX){DIS_FLAVOR_SHOW(0);DIS_BALANCE_SHOW(1);DIS_CLOUDS_SHOW(0);}
//            else if(Display_Step_Cnt<=3*PreHeat_Cnt_MAX){DIS_FLAVOR_SHOW(0);DIS_BALANCE_SHOW(0);DIS_CLOUDS_SHOW(1);}
//            else {Display_Step_Cnt=0;}

//            if(preheat_time==0){i=1;}
//        }
//        break;
//    default:
//        break;
//    }
//    DIS_POINT_SHOW(1);
//		return i;
//}


//void Dis_ChargerIn(void)
//{
//    switch (Display_Step)
//    {
//        case 0:
//        {
//            Dis_All_Set(0x00);
//            Display_Step++;
//            Dis_Charge_Step=0;
//        }
//            break;
//        case 1:
//        {
//            if(Dis_Charge_Step < 2)
//            {
//                Dis_Dig_Number(BAT_PERCENT_TAB[BAT_Level]);
//                DIS_BAT_SHOW(1);
//            }
//            else if(Dis_Charge_Step == 2)
//            {
//                Dis_Dig_Number(100);
//                DIS_BAT_SHOW(1);
//            }
//            else
//            {
//                Dis_All_Set(0x00);
//            }
//        }
//        break;
//    default:
//        break;
//    }
//}


//void Dis_ChargerOut(void)
//{
//    switch (Display_Step)
//    {
//        case 0:
//        {
//            Dis_All_Set(0x00);
//            Display_Step++;
//        }
//            break;
//        case 1:
//        {
//            Dis_Dig_Number(BAT_PERCENT_TAB[BAT_Level]);
//            DIS_BAT_SHOW(1);
//        }
//        break;
//    default:
//        break;
//    }
//}




//void Dis_Short(void)
//{
//    switch (Display_Step)
//    {
//        case 0:
//        {
//            Dis_All_Set(0x00);
//            Display_Step++;
//        }
//            break;
//        case 1:
//        {
//            Dis_Dig_GeWei(2);
//            Dis_Dig_ShiWei(14);
//        }
//        break;
//    default:
//        break;
//    }
//}

//void Dis_Open_Load(void)
//{
//    switch (Display_Step)
//    {
//        case 0:
//        {
//            Dis_All_Set(0x00);
//            Display_Step++;
//        }
//            break;
//        case 1:
//        {
//            Dis_Dig_GeWei(3);
//            Dis_Dig_ShiWei(14);
//        }
//        break;
//    default:
//        break;
//    }
//}





void Dis_Index_Set(Dis_Index_Def index_mode, uint16_t worktime)
{
    Dis_Index = index_mode;
    Dis_TimeCnt = worktime;
    Display_Step = 0;
}



void DisplayFunction(void)
{
    if(Dis_TimeCnt)Dis_TimeCnt--;

    switch(Dis_Index)
    {
        case Dis_Index_OFF:
        {
            Dis_All_Set(0x00);

        }
        break;
        case Dis_Index_PowerUp:
        {
			// if(Dis_TimeCnt>8)
			// 	Dis_PowerUp();
			// else
			// 	Dis_All_Set(0x00);          // 在测电源电压来显示电量之前，需要将屏幕关闭，不然测得电源电压会偏低
            // if(Dis_TimeCnt==0)
            // {
            //     Dis_Index_Set(Dis_Index_OFF,WorkTime_10mS_Cnt_SET_S(0.1));        // 显示清零
            //     BAT_Level_PowerUp_Delay(AD_1V2_16ms);
            // }
        }
        break;
        case Dis_Index_Swtich_On:
        {
            Dis_Switch_On();
            if(Dis_TimeCnt==0)
            {
                Dis_Index_Set(Dis_Index_Device_Off,WorkTime_10mS_Cnt_SET_S(1));        // 显示清零
            }
        }
        break;
        case Dis_Index_Smoke:
        {
            // Dis_TimeCnt = WorkTime_10mS_Cnt_SET_S(2);
            // Dis_Smoke();
            // if(Dis_TimeCnt==0)
            // {
            //     Dis_Index_Set(Dis_Index_OFF,WorkTime_10mS_Cnt_SET_S(0));        // 显示清零
            // }
        }
        break;
        case Dis_Index_Smoke_Stop:
        {
            // Dis_TimeCnt = WorkTime_10mS_Cnt_SET_S(1);
            // if(Dis_Smoke_Stop())
            // {
            //     Dis_TimeCnt = 0;
            // }
            // if(Dis_TimeCnt==0)
            // {
            //     Dis_Index_Set(Dis_Index_OFF,WorkTime_10mS_Cnt_SET_S(0));
            // }
        }
        break;
        case Dis_Index_Smoke_TimeOut:
        {
            // Dis_Smoke_TimeOut();
            // if(Dis_TimeCnt==0)
            // {
            //     Dis_Index_Set(Dis_Index_OFF,WorkTime_10mS_Cnt_SET_S(0));
            // }
        }
        break;
        // case Dis_Index_ChargerIn:
        // {
        //     Dis_ChargerIn();
        // }
        // break;
        // case Dis_Index_ChargerOut:
        // {
        //     Dis_ChargerOut();
        //     if(Dis_TimeCnt==0)
        //     {
        //         Dis_Index_Set(Dis_Index_OFF,WorkTime_10mS_Cnt_SET_S(0));        // 显示清零
        //     }
        // }
        // break;
        // case Dis_Index_LowBat:
        // {
        //     Dis_LowBat();
        //     if(Dis_TimeCnt==0)
        //     {
        //         Dis_Index_Set(Dis_Index_OFF,WorkTime_10mS_Cnt_SET_S(0));        // 显示清零
        //     }
        // }
        // break;
        // case Dis_Index_Short:
        // {
        //     Dis_Short();
        //     if(Dis_TimeCnt==0)
        //     {
        //         Dis_Index_Set(Dis_Index_OFF,WorkTime_10mS_Cnt_SET_S(0));        // 显示清零
        //     }
        // }
        // break;
        // case Dis_Index_Open_Load:
        // {
        //     Dis_Open_Load();
        //     if(Dis_TimeCnt==0)
        //     {
        //         Dis_Index_Set(Dis_Index_OFF,WorkTime_10mS_Cnt_SET_S(0));        // 显示清零
        //     }
        // }
        // break;
    //        case Dis_Index_Error:
    //        {
    //            
    //        }
    //        break;
        case Dis_Index_Charge_OutMode:
        {
            Dis_Charge_OutMode();
            if(Dis_TimeCnt==0)
            {
                Dis_Index_Set(Dis_Index_Device_Off,WorkTime_10mS_Cnt_SET_S(0));        // 显示清零
            }
        }
        break;
        // case Dis_Index_OutMode:
        // {
        //     // Dis_OutMode();
        //     if(Dis_TimeCnt==0)
        //     {
        //         Dis_Index_Set(Dis_Index_OFF,WorkTime_10mS_Cnt_SET_S(0));        // 显示清零
        //     }
        // }
        // break;
        case Dis_Index_Device_On:
        {
            Dis_TimeCnt = WorkTime_10mS_Cnt_SET_S(1);
            if(Dis_Device_On())
            {
                Dis_TimeCnt = 0;
            }
            if(Dis_TimeCnt==0)
            {
                Dis_Index_Set(Dis_Index_Swtich_On,WorkTime_10mS_Cnt_SET_S(3));        // 显示清零
            }
        }
        break;
        case Dis_Index_Device_Off:
        {
            Dis_TimeCnt = WorkTime_10mS_Cnt_SET_S(1);
            if(Dis_Device_Off())
            {
                Dis_TimeCnt = 0;
            }
            if(Dis_TimeCnt==0)
            {
                Dis_Index_Set(Dis_Index_OFF,WorkTime_10mS_Cnt_SET_S(0));        // 显示清零
            }
        }
        break;
        case Dis_Index_Smoke_TimeOut_1:
        {
            
        }
        break;
    }
}



