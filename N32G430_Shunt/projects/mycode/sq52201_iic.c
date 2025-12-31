#include "n32g430.h"
#include "sq52201_iic.h"
#include "sys_delay.h"


void sq52201_iic_init(void)
{
    GPIO_InitType GPIO_InitStructure;
    
    RCC_AHB_Peripheral_Clock_Enable(RCC_AHB_PERIPH_GPIOA);

        /* Assign default value to GPIO_InitStructure structure */
    GPIO_Structure_Initialize(&GPIO_InitStructure);
    
    /* Select the GPIO pin to control */
    GPIO_InitStructure.Pin          = SQ52201_IIC_SCL_PIN | SQ52201_IIC_SDA_PIN;
    /* Set pin mode to general push-pull output */
    GPIO_InitStructure.GPIO_Mode    = GPIO_MODE_OUT_PP;
    /* Set the pin drive current to 4MA*/
    GPIO_InitStructure.GPIO_Current = GPIO_DS_4MA;
    /* Initialize GPIO */
    GPIO_Peripheral_Initialize(GPIOA, &GPIO_InitStructure);
    
    GPIO_Pins_Set(GPIOA,SQ52201_IIC_SCL_PIN);
    GPIO_Pins_Set(GPIOA,SQ52201_IIC_SDA_PIN);
}

void IIC_SDA(u8 data)
{
    if(data){GPIOA->PBSC = SQ52201_IIC_SDA_PIN;}else{GPIOA->PBC = SQ52201_IIC_SDA_PIN;}
    systick_delay_us(10);
}

void IIC_SCL(u8 data)
{
    if(data){GPIOA->PBSC = SQ52201_IIC_SCL_PIN;}else{GPIOA->PBC = SQ52201_IIC_SCL_PIN;}
    systick_delay_us(10);
}

uint8_t IIC_R_SDA(void)
{
    return GPIO_Input_Pin_Data_Get(GPIOA,SQ52201_IIC_SDA_PIN);
}

void SQ52201_IIC_Start(void)
{
    IIC_SDA(1);
    IIC_SCL(1);
    IIC_SDA(0);
    IIC_SCL(0);
}

void SQ52201_IIC_Stop(void)
{
    IIC_SDA(0);
    IIC_SCL(1);
    IIC_SDA(1);
}

void SQ52201_IIC_SendByte(uint8_t Byte)
{
    u8 i;
    for(i=0;i<8;i++)
    {
        IIC_SDA(Byte&(0x80>>i));
        IIC_SCL(1);
        IIC_SCL(0);
    }
}

uint8_t SQ52201_IIC_ReceiveByte(void)
{
    uint8_t Byte=0;
    u8 i;
    IIC_SDA(1);
    for(i=0;i<8;i++)
    {
        IIC_SCL(1);
        Byte<<=1;
        if(IIC_R_SDA()){Byte|=0x01;}
        IIC_SCL(0);
    }
    return Byte;
}

void SQ52201_IIC_SendAck(uint8_t AckBit)
{
    IIC_SDA(AckBit);
    IIC_SCL(1);
    IIC_SCL(0);
}

uint8_t SQ52201_IIC_ReceiveAck(void)
{
    uint8_t AckBit;
    IIC_SDA(1);
    IIC_SCL(1);
    AckBit=IIC_R_SDA();
    IIC_SCL(0);
    return AckBit;
}

// void sq52201_set_reg(u8 Reg)
// {
//     SQ52201_IIC_Start();
//     SQ52201_IIC_SendByte(0x80);
//     SQ52201_IIC_ReceiveAck();
//     SQ52201_IIC_SendByte(Reg); 
//     SQ52201_IIC_ReceiveAck();
//     SQ52201_IIC_Stop();
// }

void sq52201_write_reg(u8 Reg, u16 Data)
{
    u8 Byte1,Byte2;
    Byte1 = Data/256;
    Byte2 = Data%256;
    SQ52201_IIC_Start();
    SQ52201_IIC_SendByte(0x80);
    SQ52201_IIC_ReceiveAck();
    SQ52201_IIC_SendByte(Reg);
    SQ52201_IIC_ReceiveAck();
    SQ52201_IIC_SendByte(Byte1);
    SQ52201_IIC_ReceiveAck();
    SQ52201_IIC_SendByte(Byte2);
    SQ52201_IIC_ReceiveAck();
    SQ52201_IIC_Stop();
}

u16 sq52201_read_reg(u8 Reg)
{
    u16 Data;
    u8 Byte1,Byte2;
    SQ52201_IIC_Start();
    SQ52201_IIC_SendByte(0x80);
    SQ52201_IIC_ReceiveAck();
    SQ52201_IIC_SendByte(Reg);
    SQ52201_IIC_ReceiveAck();
    SQ52201_IIC_Start();
    SQ52201_IIC_SendByte(0x81);
    SQ52201_IIC_ReceiveAck();
    Byte1 = SQ52201_IIC_ReceiveByte();
    SQ52201_IIC_SendAck(0);
    Byte2 = SQ52201_IIC_ReceiveByte();
    SQ52201_IIC_SendAck(1);
    SQ52201_IIC_Stop();
    Data = Byte1*256+Byte2;
    return Data;
}




