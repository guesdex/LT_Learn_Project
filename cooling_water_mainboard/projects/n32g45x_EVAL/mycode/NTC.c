#include "n32g45x.h"
#include "NTC.h"



u16 ADC1_Value[2] = {
  	ADC1_Channel_02_PA1,          // 环温NTC2
	  ADC1_Channel_03_PA6           // 外盘管NTC
};
u16 ADC2_Value[4] = {
  	ADC2_Channel_01_PA4,          // 出水管NTC
    ADC2_Channel_02_PA5,          // 内盘管NTC
    ADC2_Channel_04_PA7,          // 环温NTC1
    ADC2_Channel_03_PB1,          // 压缩机
};



TempSensor_t ExhalentSiphon;
TempSensor_t OuterCoil;
TempSensor_t InnerDisk;
TempSensor_t LoopTemp1;
TempSensor_t LoopTemp2;



void ADC1_Init(void)
{
    // 配置DMA1时钟
    RCC_EnableAHBPeriphClk(RCC_AHB_PERIPH_DMA1, ENABLE);

    // 配置ADC1时钟
    RCC_EnableAHBPeriphClk(RCC_AHB_PERIPH_ADC1, ENABLE);

    // 配置ADC1时钟分频系数为16
    ADC_ConfigClk(ADC_CTRL3_CKMOD_AHB,RCC_ADCHCLK_DIV16);     // 设置ADC的主要工作时钟，决定ADC常规转换的速度
    RCC_ConfigAdc1mClk(RCC_ADC1MCLK_SRC_HSE, RCC_ADC1MCLK_DIV8);  // 配置ADC1M时钟，即ADC的高精度采样时钟，用于特定高精度功能

    // 配置GPIO口时钟
    RCC_EnableAPB2PeriphClk(RCC_APB2_PERIPH_GPIOA, ENABLE);
    // 配置AFIO时钟，用于配置GPIO口的复用功能
    RCC_EnableAPB2PeriphClk(RCC_APB2_PERIPH_AFIO, ENABLE);

    // 配置GPIO口
    GPIO_InitType GPIO_InitStructure;
    GPIO_InitStructure.Pin       = LoopTemp2_Pin | OuterCoil_Pin;
		GPIO_InitStructure.GPIO_Mode = GPIO_Mode_AIN;
		GPIO_InitPeripheral(GPIOA, &GPIO_InitStructure);

    // 配置DMA通道1，具体选择哪个看数据手册
    DMA_DeInit(DMA1_CH1);     // 复位DMA1通道1
    
    DMA_InitType DMA_InitStructure;
	  DMA_StructInit(&DMA_InitStructure);         // 初始化DMA1通道1的结构体
    DMA_InitStructure.PeriphAddr     = (uint32_t)&ADC1->DAT;      // 设置DMA1通道1的外设地址，即ADC1的DAT寄存器
    DMA_InitStructure.MemAddr        = (uint32_t)&ADC1_Value;      // 设置DMA1通道1的内存地址，自己定义的数组，用于存储ADC1转换的数据
    DMA_InitStructure.Direction      = DMA_DIR_PERIPH_SRC;          // 设置DMA1通道1的方向为从外设到内存
    DMA_InitStructure.BufSize        = 2;                 // 设置DMA1通道1的缓冲区大小为2，表示传输2次
    DMA_InitStructure.PeriphInc      = DMA_PERIPH_INC_DISABLE;    // 禁用外设地址增量模式, 因为这里是ADC1的DAT寄存器，ADC每个通道数据会覆盖上去，这也是为什么要用DMA转运
    DMA_InitStructure.DMA_MemoryInc  = DMA_MEM_INC_ENABLE;       // 启用内存地址增量模式
    DMA_InitStructure.PeriphDataSize = DMA_PERIPH_DATA_SIZE_HALFWORD;   // 设置DMA1通道1的外设数据大小为半字，16位
    DMA_InitStructure.MemDataSize    = DMA_MemoryDataSize_HalfWord;     // 设置DMA1通道1的内存数据大小为半字，16位
    DMA_InitStructure.CircularMode   = DMA_MODE_CIRCULAR;         // 使能DMA1通道1的循环模式
    DMA_InitStructure.Priority       = DMA_PRIORITY_HIGH;         // 设置DMA1通道1的优先级为高
    DMA_InitStructure.Mem2Mem        = DMA_M2M_DISABLE;       // 存储器到存储器是否开启
    DMA_Init(DMA1_CH1, &DMA_InitStructure);
    // 使能DMA1通道1
    DMA_EnableChannel(DMA1_CH1, ENABLE);

    // 配置ADC1
    ADC_InitType ADC_InitStructure;
	  ADC_InitStruct(&ADC_InitStructure);     // 初始化ADC1的结构体
    ADC_InitStructure.WorkMode       = ADC_WORKMODE_INDEPENDENT;        // 设置ADC1的工作模式为独立模式
    ADC_InitStructure.MultiChEn      = ENABLE;               // 启用多通道模式
    ADC_InitStructure.ContinueConvEn = ENABLE;                // 使能连续转换模式
    ADC_InitStructure.ExtTrigSelect  = ADC_EXT_TRIGCONV_NONE;     // 不使用外部触发转换
    ADC_InitStructure.DatAlign       = ADC_DAT_ALIGN_R;         // 设置ADC1的数据对齐方式为右对齐
    ADC_InitStructure.ChsNumber      = 2;                   // 设置ADC1的通道数为2
    ADC_Init(ADC1, &ADC_InitStructure);
    
    // 配置ADC1规则通道
    // 选定ADCx，要配置的ADC通道，通道在规则组序列中的采样顺序，可选择的采用时间包括1.5~239.5共8个ADC时钟周期
    ADC_ConfigRegularChannel(ADC1, ADC1_Channel_02_PA1, 1, ADC_SAMP_TIME_71CYCLES5);
    ADC_ConfigRegularChannel(ADC1, ADC1_Channel_03_PA6, 2, ADC_SAMP_TIME_71CYCLES5);
    
    // 使能ADC1
    ADC_Enable(ADC1, ENABLE);
    // 检查ADC1是否就绪
    while(ADC_GetFlagStatusNew(ADC1,ADC_FLAG_RDY) == RESET);
    // 启动ADC1校准
    ADC_StartCalibration(ADC1);
    // 检查ADC1校准是否完成
    while(ADC_GetCalibrationStatus(ADC1));
	  // 使能ADC1 DMA
    ADC_EnableDMA(ADC1, ENABLE);
    // 启动ADC1软件转换
    ADC_EnableSoftwareStartConv(ADC1, ENABLE);
}

void ADC2_Init(void)
{
    // 配置DMA1时钟
    RCC_EnableAHBPeriphClk(RCC_AHB_PERIPH_DMA1, ENABLE);

    // 配置ADC2时钟
    RCC_EnableAHBPeriphClk(RCC_AHB_PERIPH_ADC2, ENABLE);

    // 配置ADC时钟分频系数为16
    ADC_ConfigClk(ADC_CTRL3_CKMOD_AHB,RCC_ADCHCLK_DIV16);     // 设置ADC的主要工作时钟，决定ADC常规转换的速度
    RCC_ConfigAdc1mClk(RCC_ADC1MCLK_SRC_HSE, RCC_ADC1MCLK_DIV8);  // 配置ADC1M时钟，即ADC的高精度采样时钟，用于特定高精度功能

    // 配置GPIO口时钟
    RCC_EnableAPB2PeriphClk(RCC_APB2_PERIPH_GPIOA | RCC_APB2_PERIPH_GPIOB, ENABLE);
    // 配置AFIO时钟，用于配置GPIO口的复用功能
    RCC_EnableAPB2PeriphClk(RCC_APB2_PERIPH_AFIO, ENABLE);

    // 配置GPIO口
    GPIO_InitType GPIO_InitStructure;
    GPIO_InitStructure.Pin       = ExhalentSiphon_Pin | InnerDisk_Pin | LoopTemp1_Pin;
		GPIO_InitStructure.GPIO_Mode = GPIO_Mode_AIN;
		GPIO_InitPeripheral(GPIOA, &GPIO_InitStructure);

    GPIO_InitStructure.Pin       = Compressor_AD_Pin;
		GPIO_InitStructure.GPIO_Mode = GPIO_Mode_AIN;
		GPIO_InitPeripheral(GPIOB, &GPIO_InitStructure);

    // 配置DMA1通道8，具体选择哪个看数据手册
    DMA_DeInit(DMA1_CH8);     // 复位DMA1通道8
    
    DMA_InitType DMA_InitStructure;
	  DMA_StructInit(&DMA_InitStructure);         // 初始化DMA1通道8的结构体
    DMA_InitStructure.PeriphAddr     = (uint32_t)&ADC2->DAT;      // 设置DMA1通道8的外设地址
    DMA_InitStructure.MemAddr        = (uint32_t)&ADC2_Value;      // 设置DMA1通道8的内存地址
    DMA_InitStructure.Direction      = DMA_DIR_PERIPH_SRC;          // 设置DMA1通道8的方向为从外设到内存
    DMA_InitStructure.BufSize        = 4;                 // 设置DMA1通道8的缓冲区大小为4，表示传输4次
    DMA_InitStructure.PeriphInc      = DMA_PERIPH_INC_DISABLE;    // 禁用外设地址增量模式
    DMA_InitStructure.DMA_MemoryInc  = DMA_MEM_INC_ENABLE;       // 启用内存地址增量模式
    DMA_InitStructure.PeriphDataSize = DMA_PERIPH_DATA_SIZE_HALFWORD;   // 设置DMA1通道8的外设数据大小为半字，16位
    DMA_InitStructure.MemDataSize    = DMA_MemoryDataSize_HalfWord;     // 设置DMA1通道8的内存数据大小为半字，16位
    DMA_InitStructure.CircularMode   = DMA_MODE_CIRCULAR;         // 使能DMA1通道8的循环模式
    DMA_InitStructure.Priority       = DMA_PRIORITY_HIGH;         // 设置DMA1通道8的优先级为高
    DMA_InitStructure.Mem2Mem        = DMA_M2M_DISABLE;       // 存储器到存储器是否开启
    DMA_Init(DMA1_CH8, &DMA_InitStructure);
    // 使能DMA1通道8
    DMA_EnableChannel(DMA1_CH8, ENABLE);

    // 配置ADC2
    ADC_InitType ADC_InitStructure;
	  ADC_InitStruct(&ADC_InitStructure);     // 初始化ADC2的结构体
    ADC_InitStructure.WorkMode       = ADC_WORKMODE_INDEPENDENT;        // 设置ADC2的工作模式为独立模式
    ADC_InitStructure.MultiChEn      = ENABLE;               // 启用多通道模式
    ADC_InitStructure.ContinueConvEn = ENABLE;                // 使能连续转换模式
    ADC_InitStructure.ExtTrigSelect  = ADC_EXT_TRIGCONV_NONE;     // 不使用外部触发转换
    ADC_InitStructure.DatAlign       = ADC_DAT_ALIGN_R;         // 设置ADC2的数据对齐方式为右对齐
    ADC_InitStructure.ChsNumber      = 4;                   // 设置ADC2的通道数为4
    ADC_Init(ADC2, &ADC_InitStructure);
    
    // 配置ADC2规则通道
    // 选定ADCx，要配置的ADC通道，通道在规则组序列中的采样顺序，可选择的采用时间包括1.5~239.5共8个ADC时钟周期
    ADC_ConfigRegularChannel(ADC2, ADC2_Channel_01_PA4, 1, ADC_SAMP_TIME_71CYCLES5); 
    ADC_ConfigRegularChannel(ADC2, ADC2_Channel_02_PA5, 2, ADC_SAMP_TIME_71CYCLES5);
    ADC_ConfigRegularChannel(ADC2, ADC2_Channel_04_PA7, 3, ADC_SAMP_TIME_71CYCLES5);
    ADC_ConfigRegularChannel(ADC2, ADC2_Channel_03_PB1, 4, ADC_SAMP_TIME_71CYCLES5);
    
    // 使能ADC2
    ADC_Enable(ADC2, ENABLE);
    // 检查ADC2是否就绪
    while(ADC_GetFlagStatusNew(ADC2,ADC_FLAG_RDY) == RESET);
    // 启动ADC2校准
    ADC_StartCalibration(ADC2);
    // 检查ADC2校准是否完成
    while(ADC_GetCalibrationStatus(ADC2));
	  // 使能ADC2 DMA
    ADC_EnableDMA(ADC2, ENABLE);
    // 启动ADC2软件转换
    ADC_EnableSoftwareStartConv(ADC2, ENABLE);
}


void NTC_Init(void)
{
    ADC1_Init();
    ADC2_Init();
}

/************************************************************** 温度计算 ************************************************************************/

// 5K 热敏电阻温度查找表
const unsigned long _5K_DianZu[150]=
{
/*-40~-31*/  113700,107100,101000,95230,89850,84820,80100,75680,71530,67630,
/*-30~-21*/  63980,60540,57310,54280,51420,48740,46210,43830,41590,39470,
/*-20~-11*/  37480,35600,33830,32150,30570,29080,27670,26340,25080,23880,
/*-10~-01*/  22750,21690,20670,19720,18810,17950,17130,16360,15620,14930,
/*0~9*/      14260,13630,13040,12470,11930,11420,10930,10460,10020,9601,
/*10~19*/    9200,8819,8455,8108,7778,7463,7162,6875,6602,6340,
/*20~29*/    6091,5852,5625,5407,5199,5000,4811,4630,4456,4291,
/*30~39*/    4132,3980,3835,3695,3562,3434,3311,3193,3081,2972,
/*40~49*/    2869,2769,2673,2581,2493,2409,2327,2249,2174,2102,
/*50~59*/    2032,1965,1901,1839,1780,1722,1667,1614,1563,1514,
/*60~69*/    1466,1421,1376,1334,1293,1254,1215,1179,1143,1109,
/*70~79*/	   1076,1044,1013,983,955,927,900,874,849,825,
/*80~89*/	   802,779,757,736,716,696,677,658,640,623,
/*90~99*/	   606,590,574,559,544,530,516,503,490,477,
/*100~109*/	 465,453,441,430,419,409,409,409,409,409
};

// 50K 热敏电阻温度查找表
const unsigned long _50K_DianZu[190]=
{
/*-40~-31*/  1588000,1489000,1396000,1310000,1230000,1156000,1086000,1021000,959900,903100,
/*-30~-21*/  850000,800300,753800,710300,669500,631300,595500,562000,530500,501000,
/*-20~-11*/  473300,447300,422800,399900,378300,358000,338900,320900,303900,288000,
/*-10~-01*/  273000,258800,245500,232900,221000,209800,199200,189300,179800,170900,
/*0~9*/      162500,154500,147000,139900,133100,126700,120700,114900,109500,104400,
/*10~19*/    99500,94870,90490,86330,82380,78630,75070,71680,68470,65420,
/*20~29*/    62520,59760,57130,54640,52260,50000,47860,45820,43880,42030,
/*30~39*/    40270,38600,37000,35470,34020,32630,31310,30050,28840,27690,
/*40~49*/	   26590,25540,24540,23580,22660,21790,20950,20150,19380,18640,
/*50~59*/    17940,17270,16620,16010,15410,14850,14310,13780,13290,12810,
/*60~69*/	   12350,11910,11480,11080,10690,10310,9955,9610,9278,8960,
/*70~79*/	   8654,8359,8076,7804,7543,7291,7049,6816,6591,6375,
/*80~89*/    6168,5967,5775,5589,5410,5237,5072,4912,4759,4610,
/*90~99*/    4467,4330,4196,4068,3944,3825,3709,3598,3490,3387,
/*100~109*/  3286,3189,3096,3005,2918,2833,2752,2673,2596,2523,
/*110~119*/  2451,2382,2315,2250,2188,2127,2068,2012,1957,1903,
/*120~129*/	 1852,1802,1753,1706,1661,1617,1574,1533,1492,1453,
/*130~139*/	 1416,1379,1343,1309,1275,1243,1211,1181,1151,1122,
/*140~149*/	 1094,1094,1094,1094,1094,1094,1094,1094,1094,1094
};


// 温度计算函数
u8 Temp_get_fun(const unsigned long *temp_table, u16 table_size, u16 ref_resistance, u16 adc_value)     // 温度获取函数，输入：温度查找表，表大小，参考电阻，ADC值
{
	unsigned long thermistor_resistance;  // 热敏电阻计算值
	u16 index, table_quarter, temp_index;  // 循环索引, 表大小的1/4, 温度索引
	temp_index = 0;  // 初始化温度索引为0
	table_quarter = table_size / 4;  // 计算查找表的1/4大小    

	if(adc_value <= 4095)  // 检查ADC值是否在有效范围内
	{
	  // 根据分压器原理计算热敏电阻值
	  thermistor_resistance = ref_resistance * (4095 - adc_value);
		thermistor_resistance = thermistor_resistance / adc_value;
		
		// 在查找表的前1/4部分查找对应的温度索引
		for(index = 0; index < table_quarter; index++)
		{
			if(thermistor_resistance < temp_table[index])
			  temp_index = index;
		}	
	}
	else
	{
		temp_index = 0;  // ADC值无效时返回索引0        
	}
	return temp_index;
}

// 温度获取函数
void Temp_get(void)
{
    // ExhalentSiphon.Temp_Index = Temp_get_fun(_5K_DianZu, sizeof(_5K_DianZu), 5600, ADC2_Value[0]); // 出水管温度检测
    // InnerDiskTemp_Index = Temp_get_fun(_5K_DianZu, sizeof(_5K_DianZu), 5600, ADC2_Value[1]);	// 内盘温度检测
    // OuterCoilTemp_Index = Temp_get_fun(_5K_DianZu, sizeof(_5K_DianZu), 5600, ADC1_Value[1]);	// 外盘管温度检测
    // LoopTemp1_Index = Temp_get_fun(_50K_DianZu, sizeof(_50K_DianZu), 5600, ADC2_Value[2]);	// 环温NTC1温度检测，内部
    // LoopTemp2_Index = Temp_get_fun(_50K_DianZu, sizeof(_50K_DianZu), 5600, ADC1_Value[0]);	// 环温NTC2温度检测,外界
    ExhalentSiphon.Temp_Index = 60;
    InnerDisk.Temp_Index = 60;
    OuterCoil.Temp_Index = 40; // 化霜模式 <= 45
    LoopTemp1.Temp_Index = 60;	  //
    LoopTemp2.Temp_Index = 30;	  // 化霜模式 <= 54 , 外界和内管差值大于4度


    // 如果检测到传感器异常
    // if ((ADC2_Value[0] < 100) || (ADC2_Value[0] > 3900)) // 传感器断路或者短路
    if(0)
    {
        ExhalentSiphon.Runtime++;
        if (ExhalentSiphon.Runtime > 19) // 检测传感器异常,导致的水温异常持续2s
        {
            ExhalentSiphon.Runtime = 0;
            ExhalentSiphon.Error = 1;
            // Start_flag = 0;
        }
    }
    else
    {
        ExhalentSiphon.Runtime = 0;
        ExhalentSiphon.Error = 0;
    }
}

