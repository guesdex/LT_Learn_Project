#include <math.h>
#include <stdlib.h>
#include <string.h>



void zero_current_detect_init(zero_current_status_t *status)
{
    if(!status) 
        return;

    memset(status, 0, sizeof(zero_current_status_t));
}




