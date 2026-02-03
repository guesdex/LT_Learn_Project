#ifndef __COM_H__
#define __COM_H__
//
extern bit B_CMP_Bit, ret;
extern bit B_Short_Bit;	//短路标志,0-no,1-短路
extern unsigned char data Com_data[4];
extern unsigned int data Com_timer;
extern unsigned char D_U8_TM0_Compensate_Buf;	//定时补偿10us:10*16.588/2=83
extern unsigned int D_U16_TM0_Xus_RLD;          //TX&RX间的延时时间常数
//
extern void Com_send(void);
extern bit Com_reset(void);
extern bit Com_EEPRead(unsigned char Addr);
extern bit Com_EEPWrite(unsigned char Addr, unsigned char Data);
//
extern void Prg_Compensate_Prog(void);
extern void Prg_xuS_Prog(void);
extern void Prg_P_MOS_ON_OFF_Prog(void);
extern void delay_4ms(void);
extern void delay_16ms(void);
extern void Prg_IO_Init_Prog(void);
extern void Prg_CMPinit_Prog(void);
extern void Prg_TM0_Init_Prog(void);
extern void ChangeFRC(void);
extern void Prg_P_MOS_OFF_Prog(void);
//
/////////////////////
//此处定义需移植到客户应用程序中
//BM1A01通讯使用: P-MOS=发送信号，CIPX=接收信号
//P-MOS控制口和比较器输入口CIPX需要根据客户原理图的
//脚位定义进行重新配置
//P-MOS控制口的重新配置在函数"Prg_IO_Init_Prog()"内
//比较器输入口CIPX的重新配置在函数"Prg_CMPinit_Prog()"内,需要将对应的IO配置为CIPX功能
#define P_MOS_ON()	    P3_4 = 0
#define P_MOS_OFF()	    P3_4 = 1
#define P_MOS_CTRL      P3_4
//
#define P_CIP1		P3_3
#define P_CIP2      P1_4
#define P_CIP3      P1_7
#define P_CIP4      P0_0
//
//
#endif /*__COM_H__*/
//


