/************************************************************************************
 * @file    	calibrate.h
 * @brief   	校准头文件
 * @author  	Jie
 * @version 	1.0
 * @date    	2025-12-29
 * @note    
 ***********************************************************************************/
#ifndef __CALIBRATE_H__
#define __CALIBRATE_H__

/***************************** 1. 包含头文件 ****************************************/


/***************************** 2. 宏定义 ********************************************/


/***************************** 3. 类型定义（typedef/枚举/结构体）**********************/
typedef struct
{
    __IO u8 zero_flag;           // 0: 未校准 1: 得到放电下0A校准数据  2: 得到充电下0A校准数据  3: 得到校准系数
    __IO int16_t zero_data0;
    __IO int16_t zero_data1;
    __IO float zero_k;
}zero_calibrate_t;

/***************************** 4. 外部变量声明 ****************************************/
extern __IO zero_calibrate_t s_zero_calibrate;
extern __IO u8 zero_calibrate_flag;



/***************************** 5. 函数声明 ********************************************/
void sq52201_zero_calibrate_0A(u8 pos);
void sq52201_zero_calibrate_60A(int16_t real_current);
void sq52201_zero_calibrate_100A(int16_t real_current);
void sq52201_zero_calibrate_erase(void);
void sq52201_zero_calibrate_init(void);



#endif

