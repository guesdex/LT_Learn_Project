#include "n32g45x.h"
#include "usart.h"
#include "Relay.h"
#include "delay.h"
#include "Timer.h"
#include "NTC.h"
#include "Mode_Fun.h"
#include "_Communicate_with_Panel.h"

u8 Relay_flag = 0;

int main()
{
    USART2_Init(115200);
    USART3_Init(115200);

    Timer6_Init();

    Relay_Init();

    while(1)
    {
       USART3_data_rec_update();
       Receive_with_Panel();
       Run_Fun();
       Send_to_Panel();
	}
}
