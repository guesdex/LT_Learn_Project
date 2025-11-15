#include "n32g45x.h"
#include "Mode_Fun.h"
#include "Relay.h"
#include "_Communicate_with_Panel.h"


void Start_Ice_Mode(void)
{
    if(Start_flag == 1)
    {
      if(Ozone_flag == 1)
      {
        Ozone_ON();
      }
      else
      {
        Ozone_OFF();
      }
    }
}
