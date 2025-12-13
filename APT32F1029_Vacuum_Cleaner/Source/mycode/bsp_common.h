/************************************************************************************
 * @file    	bsp_common.h
 * @brief   	APT32F1029 通用头文件
 * @author  	Jie
 * @version 	1.0
 * @date    	2025-12-09
 * @note    
 ***********************************************************************************/
#ifndef __BSP_COMMON_H__
#define __BSP_COMMON_H__

/***************************** 1. 包含头文件 ****************************************/
#include "apt32f102.h"  // APT32F1029 头文件

/***************************** 2. 宏定义 ********************************************/
// #ifndef u32
// #define u32 unsigned int
// #endif

// #ifndef u16
// #define u16 unsigned short
// #endif

// #ifndef u8
// #define u8 unsigned char
// #endif

#ifndef _IO
#define _IO volatile
#endif
/***************************** 3. 类型定义（typedef/枚举/结构体）**********************/
typedef unsigned char u8;
typedef unsigned short u16;
typedef unsigned int u32;

/***************************** 4. 外部变量声明 ****************************************/


/***************************** 5. 函数声明 ********************************************/


#endif  // __BSP_COMMON_H__

