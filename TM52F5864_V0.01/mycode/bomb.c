#include "bomb.h"
#include "main.h"


//烟弹结构体变量
Bomb_Param_t param_write = {
		0x01,			// 挡位1
		0x01,			// 烟弹编号1
		0,				// 抽吸时间
		3391+100,			// normal挡位电压3391mV
		3162+160,			// boost挡位电压3162mV
		0				// 先置0，写入时自动计算
	};       
Bomb_Param_t param_read = {0};                        // 存储读取的结构体数据


uint32_t while_tick;

void Prg_Compensate_Prog(void)
{
	//D_U8_TM0_Compensate_Buf 为TM0计时的补偿值,单位为一个 nop 指令
	//的时间,1/16.588*2=0.12us,
	//该处的补偿值与 Prg_xuS_Prog()中D_U8_TM0_Compensate_Buf_LBL后的nop指令数相同
	//
	D_U8_TM0_Compensate_Buf = 12;
	//
	//D_U16_TM0_Xus_RLD 为发送和接收数据间延时计时窗口的TM0重装值
	//该计时窗口用来开放其它中断,以便刷显示等
	//最大时间不超过65us,设定参数为T*16.588/2
	D_U16_TM0_Xus_RLD = (65536-332);	//40us:40*16.588/2=332
}

void Prg_xuS_Prog(void)
{
	//1us
	_nop_();
	////////////
	//下面没增加一个_nop_(),时间增加0.12us
//D_U8_TM0_Compensate_Buf_LBL:
	//此处的nop指令数与	D_U8_TM0_Compensate_Buf 设定值相同
	_nop_();
	_nop_();
	_nop_();
	_nop_();
	_nop_();
	_nop_();
	//
	_nop_();
	_nop_();
	_nop_();
	_nop_();
	_nop_();
	_nop_();
}

void Prg_P_MOS_ON_OFF_Prog(void)
{
	P_MOS_OFF();
	Prg_xuS_Prog();
	P_MOS_ON();
}

void delay_4ms(void)
{
//	B_Short_Bit = 0;	//Clear短路标志
	//
	CLR_WDT;    	// clear watchdog if watchdog enable
	TH0 = (65536-33176)/256;
	TL0 = (65536-33176)%256;
	TF0 = 0;		//TF0=0
	TR0 = 1;		//TR0=1(TM0 RUN)
	while_tick = 60000;
	while(TF0 == False && --while_tick > 0);
	TR0 = 0;		//TR0=0(TM0 STOP)
}

void delay_16ms(void)
{
	delay_4ms();
	delay_4ms();
	delay_4ms();
	delay_4ms();
}


void Prg_CMPinit_Prog(void)
{
	//比较器CIP口配置,根据线路具体定义进行调整,P_CIPX赋值语句可根据具体情况进行删减
	CMPPNS = 0xF1;			//SCMPN=1,SCIN=111;-,SCIP=000(CMPP=CIP1(P33))
	P_CIP2 = 0;
	//
	CMPCON = 0x20;			//CMPPD=0(CMP ON),CMPOX=0,CMPHYS=1,CMPINV=0;CMPTRIG=00(Comparator interrupt=rising edge trigger),CMPDBS=00
	//CMPCON = 0x00;		//CMPPD=0(CMP ON),CMPOX=0,CMPHYS=0,CMPINV=0;CMPTRIG=00(Comparator interrupt=rising edge trigger),CMPDBS=00
	AUX3 |= DACVREFS;		//DACVREFS=1(DACVREFS = VBG 1.18V)
	DACDT = 0x00;			//0(DAC output voltage=0/256 * reference source)
}

void Prg_IO_Init_Prog(void)
{
	//P_MOS1_OFF();		//关P-MOS
	//P_CIP1 = 0;		//电容充电
	//P3MOD54 = (P3MOD54&P34MOD_Mask)|0x02<<0;	//P34 MODE = P_P(MOSctl)
	//P1MOD76= (P1MOD76&P17MOD_Mask)|0X01<<4;	//P33 MODE = OD
	P3MOD54 = (P3MOD54&0xF0)|0x02<<0;	//P34 MODE = P_P(MOSctl)
	//P3MOD32 = (P3MOD32&P33MOD_Mask)|0X03<<4;	//P33 MODE = ADC/CMP
	P1MOD54 = (P1MOD54&0xF0)|0X01<<0;	//P14 MODE = OD
//	P3MOD76 = (P3MOD76&P36MOD_Mask)|0X0A<<0;	//P36 MODE = CMP0
	//P3MOD76 = (P3MOD76&P36MOD_Mask)|0X02<<0;	//P36 MODE = P_P
}

void Prg_TM0_Init_Prog(void)
{
	TMOD = (TMOD&T0_Mask)&~GATE0&~CT0N|T0_Mode1;	//GATE0=0(TR0 CTRL),CT0N=0(TM MODE),TMOD0=01(16 Bit TM[TH0,TL0])
	TR0 = 0;		//TR0=0(TM0 STOP)
	TF0 = 0;		//TF0=0
}

void ChangeFRC(void)
{
	CLKCON = 0xF3;	//-(1),-(1),STPSCK=1,STPPCK=1;STPFCK=0(FRC RUN),SELFCK=0(CPUCLK=SRC),CLKPSC=11(系统频率为一分频)
	_nop_();
	SELFCK = 1;		//CPUCLK = FRC
}

void Prg_P_MOS_ON_Prog(void)
{
	//该段需根据原理图定义进行调整
	P_MOS_ON();
}

void Prg_P_MOS_OFF_Prog(void)
{
	//该段需根据原理图定义进行调整
	P_MOS_OFF();
}


/**
 * @brief  BM1A02 EEPROM 写函数
 * @param  addr: 写入起始地址（如0x30）
 * @param  write_buff: 待写入的数据缓冲区
 * @param  len: 写入长度（字节数）
 * @retval 0-成功，1-失败
 */
unsigned char BM1A02_EEPROM_Write(unsigned char addr, unsigned char *write_buff, unsigned char len)
{
    unsigned char i;
    // 入参合法性检查
    if(write_buff == NULL || len == 0)
    {
        return FAIL;
    }

    // 关P-MOS，使BM1A02放电
    Prg_P_MOS_OFF_Prog();
    delay_16ms();  // 充分放电16ms

    // 开P-MOS，上电并初始化
    Prg_P_MOS_ON_Prog();
    delay_4ms();   // 给芯片足够初始化时间

    // 发送复位命令，同步BM1A02
    ret = Com_reset();
    if(ret != SUCCESS)
    {
        Prg_P_MOS_OFF_Prog();  // 失败后断电
        return FAIL;
    }
		
    // 按长度逐字节写入
    for(i = 0; i < len; i++)
    {
        // 写入当前地址+偏移的1字节数据
		ret = Com_EEPWrite(addr + i, write_buff[i]);
        if(ret != SUCCESS)
        {
            Prg_P_MOS_OFF_Prog();  // 任一字节失败则整体失败
            return FAIL;
        }
    }

    // 写入完成，关P-MOS放电
    Prg_P_MOS_OFF_Prog();
    return SUCCESS;  // 全部写入成功
}

/**
 * @brief  BM1A02 EEPROM 读函数
 * @param  addr: 读取起始地址（如0x30）
 * @param  read_buff: 读取数据的缓冲区（需提前分配内存）
 * @param  len: 读取长度（字节数）
 * @retval 0-成功，1-失败
 */
unsigned char BM1A02_EEPROM_Read(unsigned char addr, unsigned char *read_buff, unsigned char len)
{
    unsigned char i;
    // 入参合法性检查
    if(read_buff == NULL || len == 0)
    {
        return FAIL;
    }

    // 关P-MOS，使BM1A02放电
    Prg_P_MOS_OFF_Prog();
    delay_16ms();  // 充分放电16ms

    // 开P-MOS，上电并初始化
    Prg_P_MOS_ON_Prog();
    delay_4ms();   // 给芯片足够初始化时间

    // 发送复位命令，同步BM1A02
    ret = Com_reset();
    if(ret != SUCCESS)
    {
        Prg_P_MOS_OFF_Prog();  // 失败后断电
        return FAIL;
    }

    // 按长度逐字节读取
    for(i = 0; i < len; i++)
    {
        // 读取当前地址+偏移的1字节数据
        ret = Com_EEPRead(addr + i);
        if(ret != SUCCESS)
        {
            Prg_P_MOS_OFF_Prog();  // 任一字节失败则整体失败
            return FAIL;
        }
        // 读取到的数据存入缓冲区（Com_data[1]是原有数据存储位置）
        read_buff[i] = Com_data[1];
    }

    // 读取完成，关P-MOS放电
    Prg_P_MOS_OFF_Prog();
    return SUCCESS;  // 全部读取成功
}

/**
 * @brief  BM1A02_EEPROM_Write_WithRetry EEPROM带重试的写函数
 * @param  addr: 写入起始地址
 * @param  write_buff: 待写入的数据缓冲区
 * @param  len: 写入长度（字节数）
 * @param  retry_cnt: 重试次数
 * @retval 0-成功，1-失败
 */
unsigned char BM1A02_EEPROM_Write_WithRetry(unsigned char addr, unsigned char *write_buff, unsigned char len, unsigned char retry_cnt)
{
    unsigned char retry = 0;
    while(retry < retry_cnt)
    {
        if(BM1A02_EEPROM_Write(addr, write_buff, len) == SUCCESS)
        {
            return SUCCESS;
        }
        retry++;
        //delay_16ms();  // 重试前再次放电
    }
    return FAIL;
}

/**
 * @brief  BM1A02_EEPROM_Read_WithRetry EEPROM带重试的读函数
 * @param  addr: 读取起始地址（如0x30）
 * @param  read_buff: 读取数据的缓冲区（需提前分配内存）
 * @param  len: 读取长度（字节数）
 * @param  retry_cnt: 重试次数
 * @retval 0-成功，1-失败
 */
unsigned char BM1A02_EEPROM_Read_WithRetry(unsigned char addr, unsigned char *read_buff, unsigned char len, unsigned char retry_cnt)
{
    unsigned char retry = 0;
    while(retry < retry_cnt)
    {
        if(BM1A02_EEPROM_Read(addr, read_buff, len) == SUCCESS)
        {
            return SUCCESS;
        }
        retry++;
        delay_16ms();  // 重试前再次放电
    }
    return FAIL;
}

//校验码计算
unsigned int Bomb_Param_CalcCheckSum(Bomb_Param_t *param)
{
		//将结构体指针转为字节指针，方便逐字节累加
    unsigned char *p = (unsigned char *)param;
    unsigned int sum = 0;
    unsigned int i;
		unsigned int calc_len;
	
    if(param == NULL)
    {
        return 0;
    }
    
    //计算除check_sum外的所有字节长度：结构体总长度 - check_sum字段长度（unsigned int=2字节）
    calc_len = sizeof(Bomb_Param_t) - sizeof(param->check_sum);

    //逐字节累加计算校验和
    for(i = 0; i < calc_len; i++)
    {
        sum += p[i];
    }

    return sum;
}

//带校验和的烟弹参数写入函数
unsigned char Bomb_Param_Write(unsigned char eeprom_addr, Bomb_Param_t *param, unsigned char retry_cnt)
{
    if(param == NULL)
    {
        return FAIL;
    }

    //计算并填充校验和
    param->check_sum = Bomb_Param_CalcCheckSum(param);

    //调用带重试的写函数，将结构体写入EEPROM
    return BM1A02_EEPROM_Write_WithRetry(
        eeprom_addr,                // EEPROM起始地址
        (unsigned char *)param,     // 结构体转字节指针
        sizeof(Bomb_Param_t),       // 结构体总长度
        retry_cnt                   // 重试次数
    );
}

//带校验和验证的烟弹参数读取函数
unsigned char Bomb_Param_Read(unsigned char eeprom_addr, Bomb_Param_t *param, unsigned char retry_cnt)
{
		unsigned int calc_sum;
		unsigned char read_ret;
    if(param == NULL)
    {
        return FAIL;
    }

			//先读取EEPROM数据到结构体
		read_ret = BM1A02_EEPROM_Read_WithRetry(
			eeprom_addr,                // EEPROM起始地址
			(unsigned char *)param,     // 结构体转字节指针
			sizeof(Bomb_Param_t),       // 结构体总长度
			retry_cnt                   // 重试次数
    );
    if(read_ret != SUCCESS)
    {
        return FAIL;
    }

    //验证校验和
    calc_sum = Bomb_Param_CalcCheckSum(param);
    if(calc_sum != param->check_sum)
    {
        //校验和不一致，数据被篡改或读取错误
        return FAIL;
    }

    return SUCCESS;
}






