/************************************************************************************
 * @file    	bomb.h
 * @brief   	烟弹头文件
 * @author  	Jie
 * @version 	1.0
 * @date    	2026-1-27
 * @note    
 ***********************************************************************************/
#ifndef __BOMB_H__
#define __BOMB_H__

/***************************** 1. 包含头文件 ****************************************/
#define uint32_t unsigned long
#define uint16_t unsigned int
#define uint8_t  unsigned char

/***************************** 2. 宏定义 ********************************************/
#define SUCCESS 0
#define FAIL    1
#define NULL 0
#define True 1
#define False 0

/***************************** 3. 类型定义（typedef/枚举/结构体）**********************/
// 定义烟弹参数结构体
typedef struct __packed
{
	unsigned char gear_mode;        	//烟弹挡位

	unsigned char bomb_type;			//烟弹编号
	unsigned int bomb_oil_amount;		//烟弹抽吸时间
	unsigned int bomb_normal_output;	//normal挡位有效值电压
	unsigned int bomb_boost_output;		//boost挡位有效值电压
	unsigned int check_sum;       		//校验码
}Bomb_Param_t;  //烟弹结构体变量



/***************************** 4. 外部变量声明 ****************************************/
//烟弹结构体变量
extern Bomb_Param_t param_write;       
extern Bomb_Param_t param_read;                        // 存储读取的结构体数据

/***************************** 5. 函数声明 ********************************************/
extern void delay_4ms(void);
extern void delay_16ms(void);
extern void Prg_CMPinit_Prog(void);
extern void Prg_P_MOS_ON_Prog(void);
extern void Prg_P_MOS_OFF_Prog(void);
extern unsigned char BM1A02_EEPROM_Write(unsigned char addr, unsigned char *write_buff, unsigned char len);
extern unsigned char BM1A02_EEPROM_Read(unsigned char addr, unsigned char *read_buff, unsigned char len);
extern unsigned char BM1A02_EEPROM_Write_WithRetry(unsigned char addr, unsigned char *write_buff, unsigned char len, unsigned char retry_cnt);
extern unsigned char BM1A02_EEPROM_Read_WithRetry(unsigned char addr, unsigned char *read_buff, unsigned char len, unsigned char retry_cnt);
extern unsigned int Bomb_Param_CalcCheckSum(Bomb_Param_t *param);
extern unsigned char Bomb_Param_Write(unsigned char eeprom_addr, Bomb_Param_t *param, unsigned char retry_cnt);
extern unsigned char Bomb_Param_Read(unsigned char eeprom_addr, Bomb_Param_t *param, unsigned char retry_cnt);

unsigned char BM1A02_EEPROM_Read(unsigned char addr, unsigned char *read_buff, unsigned char len);

#endif

