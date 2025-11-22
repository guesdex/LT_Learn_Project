#ifndef __IAP_H__
#define __IAP_H__


typedef void (*iapfun)(void);

void iap_load_app(u32 appxaddr);
void iap_write_appbin(u32 appxaddr,u8 *appbuf,u32 appsize);

#endif