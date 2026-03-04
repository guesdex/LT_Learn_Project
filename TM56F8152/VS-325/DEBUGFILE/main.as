opt subtitle "HI-TECH Software Omniscient Code Generator (PRO mode) build 10920"

opt pagewidth 120

	opt pm

	processor	16F883
clrc	macro
	bcf	3,0
	endm
clrz	macro
	bcf	3,2
	endm
setc	macro
	bsf	3,0
	endm
setz	macro
	bsf	3,2
	endm
skipc	macro
	btfss	3,0
	endm
skipz	macro
	btfss	3,2
	endm
skipnc	macro
	btfsc	3,0
	endm
skipnz	macro
	btfsc	3,2
	endm
indf	equ	0
indf0	equ	0
pc	equ	2
pcl	equ	2
status	equ	3
fsr	equ	4
fsr0	equ	4
c	equ	1
z	equ	0
pclath	equ	10
	FNCALL	_main,_sys_init
	FNCALL	_main,_my_main
	FNCALL	_my_main,_Ram_Init
	FNCALL	_my_main,_UI_Index_Set
	FNCALL	_my_main,_lcd_mcg
	FNCALL	_my_main,_key_drv
	FNCALL	_my_main,_switch_drv
	FNCALL	_my_main,_charge_mng
	FNCALL	_my_main,_cal_bat_lev
	FNCALL	_my_main,_Heat_Function
	FNCALL	_my_main,_Load_AD_Function
	FNCALL	_my_main,_Sleep_Function
	FNCALL	_Sleep_Function,_LED_All_Set
	FNCALL	_Sleep_Function,_bsp_gpio_init
	FNCALL	_Sleep_Function,_Delay_16nop
	FNCALL	_Sleep_Function,_sys_init
	FNCALL	_Sleep_Function,_PWM_ALL_Off
	FNCALL	_lcd_mcg,_LED_All_Set
	FNCALL	_lcd_mcg,_UI_Index_Set
	FNCALL	_lcd_mcg,_Dis_PowerUp
	FNCALL	_lcd_mcg,_get_init_bat_lev
	FNCALL	_lcd_mcg,_Dis_Switch_On
	FNCALL	_lcd_mcg,_Dis_Smoke
	FNCALL	_lcd_mcg,_Dis_Smoke_Stop
	FNCALL	_lcd_mcg,_Dis_Smoke_TimeOut
	FNCALL	_lcd_mcg,_Dis_ChargerIn
	FNCALL	_lcd_mcg,_Dis_Device_On
	FNCALL	_lcd_mcg,_Dis_Device_Off
	FNCALL	_Load_AD_Function,_ADC_Sample
	FNCALL	_Load_AD_Function,_Goto_Short_Set
	FNCALL	_Heat_Function,_Puff_Function
	FNCALL	_switch_drv,_switch_read
	FNCALL	_switch_drv,_UI_Index_Set
	FNCALL	_key_drv,_key_set
	FNCALL	_key_drv,_UI_Index_Set
	FNCALL	_Ram_Init,_PWM_ALL_Off
	FNCALL	_Ram_Init,_Goto_Short_Set
	FNCALL	_Ram_Init,_switch_read
	FNCALL	_charge_mng,_charge_in_detect
	FNCALL	_charge_mng,_UI_Index_Set
	FNCALL	_cal_bat_lev,_ADC_Sample
	FNCALL	_cal_bat_lev,_cal_out_bat_volt
	FNCALL	_cal_bat_lev,_get_cur_bat_lev
	FNCALL	_get_init_bat_lev,_ADC_Sample
	FNCALL	_get_init_bat_lev,_cal_out_bat_volt
	FNCALL	_get_init_bat_lev,_get_cur_bat_lev
	FNCALL	_sys_init,_bsp_clock_init
	FNCALL	_sys_init,_bsp_timer0_init
	FNCALL	_sys_init,_bsp_gpio_init
	FNCALL	_sys_init,_bsp_lvd_iwdg_init
	FNCALL	_bsp_clock_init,_Delay_16nop
	FNCALL	_Puff_Function,_UI_Index_Set
	FNCALL	_Puff_Function,_PWM_ALL_Off
	FNCALL	_key_set,_key_scan
	FNCALL	_switch_read,_ADC_Sample
	FNCALL	_Goto_Short_Set,_PWM_ALL_Off
	FNCALL	_Goto_Short_Set,_UI_Index_Set
	FNCALL	_Dis_ChargerIn,_LED_All_Set
	FNCALL	_Dis_Smoke_TimeOut,_LED_All_Set
	FNCALL	_Dis_Smoke,_LED_All_Set
	FNCALL	_Dis_Smoke,_UI_Index_Set
	FNCALL	_Dis_Switch_On,_LED_All_Set
	FNCALL	_Dis_Switch_On,_Dis_Bat_Level
	FNCALL	_Dis_PowerUp,_LED_All_Set
	FNCALL	_Dis_Device_Off,_LED_All_Set
	FNCALL	_Dis_Device_On,_LED_All_Set
	FNCALL	_charge_in_detect,_ADC_Sample
	FNCALL	_get_cur_bat_lev,___bmul
	FNCALL	_get_cur_bat_lev,___wmul
	FNCALL	_get_cur_bat_lev,___lwdiv
	FNCALL	_cal_out_bat_volt,___lldiv
	FNROOT	_main
	FNCALL	_timer0_int,_LED_Drv
	FNCALL	_timer0_int,_Heat_PWM_Drv
	FNCALL	_LED_Drv,_LED_PIN_ALL_Input
	FNCALL	intlevel1,_timer0_int
	global	intlevel1
	FNROOT	intlevel1
	global	_dutycnt
	global	_TARGET_TAB_
psect	idataBANK0,class=CODE,space=0,delta=2
global __pidataBANK0
__pidataBANK0:
	file	"E:\LT\Learn_project\TM56F8152\VS-325\led_drv.c"
	line	26

;initializer for _dutycnt
	retlw	023h
psect	idataBANK1,class=CODE,space=0,delta=2
global __pidataBANK1
__pidataBANK1:
	file	"E:\LT\Learn_project\TM56F8152\VS-325\pwm_heat.c"
	line	153

;initializer for _TARGET_TAB_
	retlw	0
	retlw	048h
	retlw	0E4h
	retlw	053h

	retlw	080h
	retlw	0C0h
	retlw	0BAh
	retlw	057h

	global	_BAT_LEV_TAB
psect	strings,class=STRING,delta=2
global __pstrings
__pstrings:
;	global	stringdir,stringtab,__stringbase
stringtab:
;	String table - string pointers are 1 byte each
stringcode:stringdir:
movlw high(stringdir)
movwf pclath
movf fsr,w
incf fsr
	addwf pc
__stringbase:
	retlw	0
psect	strings
	file	"E:\LT\Learn_project\TM56F8152\VS-325\bat_management.c"
	line	8
_BAT_LEV_TAB:
	retlw	0ACh
	retlw	0Dh

	retlw	010h
	retlw	0Eh

	retlw	042h
	retlw	0Eh

	retlw	074h
	retlw	0Eh

	retlw	092h
	retlw	0Eh

	retlw	0B0h
	retlw	0Eh

	retlw	0CEh
	retlw	0Eh

	retlw	0Ah
	retlw	0Fh

	retlw	05Ah
	retlw	0Fh

	retlw	0D2h
	retlw	0Fh

	global	_BAT_LEV_TAB
	global	_LED_Data
	global	_bat_volt
	global	_charge_ad
	global	_cur_heat_on_time
	global	_ui_time_cnt
	global	cal_bat_lev@bat_timecnt
	global	cal_bat_lev@max_adc_bat
	global	cal_bat_lev@min_adc_bat
	global	charge_mng@full_dis_cnt
	global	charge_mng@fullcnt
	global	LED_Drv@cnt
	global	LED_Drv@led_drv_step
	global	Puff_Function@timecnt
	global	_BAT_Level
	global	_Dis_Charge_Step
	global	_F2msAorB
	global	_HeatStep
	global	_breathcnt
	global	_flag_1
	global	_flag_2
	global	_flag_3
	global	_flag_Time1
	global	_heat_pwm1_duty
	global	_heat_pwm2_duty
	global	_heat_pwm_cnt
	global	_heat_pwm_cnt_period
	global	_last_switch
	global	_out_mode
	global	_smoke_test_flag
	global	_time_cnt_10ms
	global	_time_cnt_1ms
	global	_time_cnt_2ms
	global	_ui_index
	global	_work_mode
	global	cal_bat_lev@bat_chk_deb
	global	charge_in_detect@cnt
	global	key_scan@cnt
	global	key_set@key_m
	global	key_set@key_time
	global	switch_drv@ScanCnt
	global	_ui_step_cnt
	global	_ui_step_cnt2
	global	_ui_step
	global	_heat_on_time
	global	_Buff_mV_1
	global	_Buff_mV_2
	global	_FlagSmoke
	global	_ui_step_cnt3
	global	cal_bat_lev@sum_adc_bat
	global	_ADCDH
_ADCDH	set	23
	global	_ADCTL
_ADCTL	set	24
	global	_ADCTL2
_ADCTL2	set	25
	global	_CLKCTL
_CLKCTL	set	15
	global	_INTIE
_INTIE	set	11
	global	_INTIE1
_INTIE1	set	13
	global	_LVCTL
_LVCTL	set	22
	global	_PAD
_PAD	set	5
	global	_PBD
_PBD	set	6
	global	_PDD
_PDD	set	7
	global	_T2CTL
_T2CTL	set	21
	global	_TM0
_TM0	set	1
	global	_TM0CTL
_TM0CTL	set	17
	global	_TM0RLD
_TM0RLD	set	16
	global	_TM1CTL
_TM1CTL	set	20
	global	_ADST
_ADST	set	195
	global	_LVDIE
_LVDIE	set	104
	global	_LVDIF
_LVDIF	set	112
	global	_PAD0
_PAD0	set	40
	global	_PAD2
_PAD2	set	42
	global	_PAD3
_PAD3	set	43
	global	_PAD6
_PAD6	set	46
	global	_PAD7
_PAD7	set	47
	global	_PBD1
_PBD1	set	49
	global	_PBD4
_PBD4	set	52
	global	_PBD5
_PBD5	set	53
	global	_PBD6
_PBD6	set	54
	global	_PBD7
_PBD7	set	55
	global	_PDD0
_PDD0	set	56
	global	_PDD1
_PDD1	set	57
	global	_TM0IE
_TM0IE	set	92
	global	_TM0IF
_TM0IF	set	100
	global	_WKTIE
_WKTIE	set	91
	global	_WKTIF
_WKTIF	set	99
	global	_OPTION
_OPTION	set	129
	global	_PAMOD10
_PAMOD10	set	133
	global	_PAMOD32
_PAMOD32	set	134
	global	_PAMOD54
_PAMOD54	set	135
	global	_PAMOD76
_PAMOD76	set	136
	global	_PBMOD10
_PBMOD10	set	140
	global	_PBMOD32
_PBMOD32	set	141
	global	_PBMOD54
_PBMOD54	set	142
	global	_PBMOD76
_PBMOD76	set	143
	global	_PDMOD10
_PDMOD10	set	144
	global	_PINMOD
_PINMOD	set	261
	global	_sleeptime
psect	nvBANK1,class=BANK1,space=1
global __pnvBANK1
__pnvBANK1:
_sleeptime:
       ds      2

	file	"DEBUGFILE\main.as"
	line	#
psect cinit,class=CODE,delta=2
global start_initialization
start_initialization:

psect	bssCOMMON,class=COMMON,space=1
global __pbssCOMMON
__pbssCOMMON:
_ui_step_cnt:
       ds      2

_ui_step_cnt2:
       ds      2

_ui_step:
       ds      1

psect	bssBANK0,class=BANK0,space=1
global __pbssBANK0
__pbssBANK0:
_LED_Data:
       ds      7

_bat_volt:
       ds      2

_charge_ad:
       ds      2

_cur_heat_on_time:
       ds      2

_ui_time_cnt:
       ds      2

cal_bat_lev@bat_timecnt:
       ds      2

cal_bat_lev@max_adc_bat:
       ds      2

cal_bat_lev@min_adc_bat:
       ds      2

charge_mng@full_dis_cnt:
       ds      2

charge_mng@fullcnt:
       ds      2

LED_Drv@cnt:
       ds      1

LED_Drv@led_drv_step:
       ds      1

Puff_Function@timecnt:
       ds      1

_BAT_Level:
       ds      1

_Dis_Charge_Step:
       ds      1

_F2msAorB:
       ds      1

_HeatStep:
       ds      1

_breathcnt:
       ds      1

_flag_1:
       ds      1

_flag_2:
       ds      1

_flag_3:
       ds      1

_flag_Time1:
       ds      1

_heat_pwm1_duty:
       ds      1

_heat_pwm2_duty:
       ds      1

_heat_pwm_cnt:
       ds      1

_heat_pwm_cnt_period:
       ds      1

_last_switch:
       ds      1

_out_mode:
       ds      1

_smoke_test_flag:
       ds      1

_time_cnt_10ms:
       ds      1

_time_cnt_1ms:
       ds      1

_time_cnt_2ms:
       ds      1

_ui_index:
       ds      1

_work_mode:
       ds      1

cal_bat_lev@bat_chk_deb:
       ds      1

charge_in_detect@cnt:
       ds      1

key_scan@cnt:
       ds      1

key_set@key_m:
       ds      1

key_set@key_time:
       ds      1

switch_drv@ScanCnt:
       ds      1

psect	dataBANK0,class=BANK0,space=1
global __pdataBANK0
__pdataBANK0:
	file	"E:\LT\Learn_project\TM56F8152\VS-325\led_drv.c"
	line	26
_dutycnt:
       ds      1

psect	bssBANK1,class=BANK1,space=1
global __pbssBANK1
__pbssBANK1:
_heat_on_time:
       ds      4

_Buff_mV_1:
       ds      2

_Buff_mV_2:
       ds      2

_FlagSmoke:
       ds      2

_ui_step_cnt3:
       ds      2

cal_bat_lev@sum_adc_bat:
       ds      2

psect	dataBANK1,class=BANK1,space=1
global __pdataBANK1
__pdataBANK1:
	file	"E:\LT\Learn_project\TM56F8152\VS-325\pwm_heat.c"
	line	153
_TARGET_TAB_:
       ds      8

psect clrtext,class=CODE,delta=2
global clear_ram
;	Called with FSR containing the base address, and
;	W with the last address+1
clear_ram:
	clrwdt			;clear the watchdog before getting into this loop
clrloop:
	clrf	indf		;clear RAM location pointed to by FSR
	incf	fsr,f		;increment pointer
	xorwf	fsr,w		;XOR with final address
	btfsc	status,2	;have we reached the end yet?
	retlw	0		;all done for this memory range, return
	xorwf	fsr,w		;XOR again to restore value
	goto	clrloop		;do the next byte

; Clear objects allocated to COMMON
psect cinit,class=CODE,delta=2
	clrf	((__pbssCOMMON)+0)&07Fh
	clrf	((__pbssCOMMON)+1)&07Fh
	clrf	((__pbssCOMMON)+2)&07Fh
	clrf	((__pbssCOMMON)+3)&07Fh
	clrf	((__pbssCOMMON)+4)&07Fh
; Clear objects allocated to BANK0
psect cinit,class=CODE,delta=2
	bcf	status, 7	;select IRP bank0
	movlw	low(__pbssBANK0)
	movwf	fsr
	movlw	low((__pbssBANK0)+037h)
	fcall	clear_ram
; Clear objects allocated to BANK1
psect cinit,class=CODE,delta=2
	movlw	low(__pbssBANK1)
	movwf	fsr
	movlw	low((__pbssBANK1)+0Eh)
	fcall	clear_ram
; Initialize objects allocated to BANK1
	global __pidataBANK1
psect cinit,class=CODE,delta=2
	bsf	status, 5	;RP0=1, select bank1
	fcall	__pidataBANK1+0		;fetch initializer
	movwf	__pdataBANK1+0&07fh		
	fcall	__pidataBANK1+1		;fetch initializer
	movwf	__pdataBANK1+1&07fh		
	fcall	__pidataBANK1+2		;fetch initializer
	movwf	__pdataBANK1+2&07fh		
	fcall	__pidataBANK1+3		;fetch initializer
	movwf	__pdataBANK1+3&07fh		
	fcall	__pidataBANK1+4		;fetch initializer
	movwf	__pdataBANK1+4&07fh		
	fcall	__pidataBANK1+5		;fetch initializer
	movwf	__pdataBANK1+5&07fh		
	fcall	__pidataBANK1+6		;fetch initializer
	movwf	__pdataBANK1+6&07fh		
	fcall	__pidataBANK1+7		;fetch initializer
	movwf	__pdataBANK1+7&07fh		
; Initialize objects allocated to BANK0
	global __pidataBANK0
psect cinit,class=CODE,delta=2
	bcf	status, 5	;RP0=0, select bank0
	fcall	__pidataBANK0+0		;fetch initializer
	movwf	__pdataBANK0+0&07fh		
psect cinit,class=CODE,delta=2
global end_of_initialization

;End of C runtime variable initialization code

end_of_initialization:
clrf status
ljmp _main	;jump to C main() function
psect	cstackBANK3,class=BANK3,space=1
global __pcstackBANK3
__pcstackBANK3:
	global	get_init_bat_lev@temp
get_init_bat_lev@temp:	; 2 bytes @ 0x0
	global	cal_bat_lev@bat_chk_volt
cal_bat_lev@bat_chk_volt:	; 4 bytes @ 0x0
	ds	2
	global	get_init_bat_lev@bat_volt
get_init_bat_lev@bat_volt:	; 2 bytes @ 0x2
	ds	2
	global	get_init_bat_lev@i
get_init_bat_lev@i:	; 1 bytes @ 0x4
	global	cal_bat_lev@i
cal_bat_lev@i:	; 1 bytes @ 0x4
	ds	1
	global	cal_bat_lev@temp
cal_bat_lev@temp:	; 2 bytes @ 0x5
	ds	2
psect	cstackCOMMON,class=COMMON,space=1
global __pcstackCOMMON
__pcstackCOMMON:
	global	?_sys_init
?_sys_init:	; 0 bytes @ 0x0
	global	?_my_main
?_my_main:	; 0 bytes @ 0x0
	global	?_LED_Drv
?_LED_Drv:	; 0 bytes @ 0x0
	global	??_LED_Drv
??_LED_Drv:	; 0 bytes @ 0x0
	global	?_Heat_PWM_Drv
?_Heat_PWM_Drv:	; 0 bytes @ 0x0
	global	??_Heat_PWM_Drv
??_Heat_PWM_Drv:	; 0 bytes @ 0x0
	global	?_LED_All_Set
?_LED_All_Set:	; 0 bytes @ 0x0
	global	?_Ram_Init
?_Ram_Init:	; 0 bytes @ 0x0
	global	?_key_drv
?_key_drv:	; 0 bytes @ 0x0
	global	?_switch_drv
?_switch_drv:	; 0 bytes @ 0x0
	global	?_Heat_Function
?_Heat_Function:	; 0 bytes @ 0x0
	global	?_Load_AD_Function
?_Load_AD_Function:	; 0 bytes @ 0x0
	global	?_Sleep_Function
?_Sleep_Function:	; 0 bytes @ 0x0
	global	?_PWM_ALL_Off
?_PWM_ALL_Off:	; 0 bytes @ 0x0
	global	?_Goto_Short_Set
?_Goto_Short_Set:	; 0 bytes @ 0x0
	global	?_bsp_gpio_init
?_bsp_gpio_init:	; 0 bytes @ 0x0
	global	?_Delay_16nop
?_Delay_16nop:	; 0 bytes @ 0x0
	global	?_main
?_main:	; 0 bytes @ 0x0
	global	?_timer0_int
?_timer0_int:	; 0 bytes @ 0x0
	global	?_cal_bat_lev
?_cal_bat_lev:	; 0 bytes @ 0x0
	global	?_charge_in_detect
?_charge_in_detect:	; 0 bytes @ 0x0
	global	?_charge_mng
?_charge_mng:	; 0 bytes @ 0x0
	global	?_Dis_Bat_Level
?_Dis_Bat_Level:	; 0 bytes @ 0x0
	global	?_Dis_PowerUp
?_Dis_PowerUp:	; 0 bytes @ 0x0
	global	?_Dis_Switch_On
?_Dis_Switch_On:	; 0 bytes @ 0x0
	global	?_Dis_Smoke
?_Dis_Smoke:	; 0 bytes @ 0x0
	global	?_Dis_ChargerIn
?_Dis_ChargerIn:	; 0 bytes @ 0x0
	global	?_lcd_mcg
?_lcd_mcg:	; 0 bytes @ 0x0
	global	?_LED_PIN_ALL_Input
?_LED_PIN_ALL_Input:	; 0 bytes @ 0x0
	global	??_LED_PIN_ALL_Input
??_LED_PIN_ALL_Input:	; 0 bytes @ 0x0
	global	?_Puff_Function
?_Puff_Function:	; 0 bytes @ 0x0
	global	?_bsp_clock_init
?_bsp_clock_init:	; 0 bytes @ 0x0
	global	?_bsp_lvd_iwdg_init
?_bsp_lvd_iwdg_init:	; 0 bytes @ 0x0
	global	?_bsp_timer0_init
?_bsp_timer0_init:	; 0 bytes @ 0x0
	global	?_switch_read
?_switch_read:	; 1 bytes @ 0x0
	global	?_get_init_bat_lev
?_get_init_bat_lev:	; 1 bytes @ 0x0
	global	?_Dis_Device_On
?_Dis_Device_On:	; 1 bytes @ 0x0
	global	?_Dis_Device_Off
?_Dis_Device_Off:	; 1 bytes @ 0x0
	global	?_Dis_Smoke_Stop
?_Dis_Smoke_Stop:	; 1 bytes @ 0x0
	global	?_Dis_Smoke_TimeOut
?_Dis_Smoke_TimeOut:	; 1 bytes @ 0x0
	global	?_key_scan
?_key_scan:	; 1 bytes @ 0x0
	global	?_key_set
?_key_set:	; 1 bytes @ 0x0
	ds	1
	global	??_timer0_int
??_timer0_int:	; 0 bytes @ 0x1
	ds	4
psect	cstackBANK0,class=BANK0,space=1
global __pcstackBANK0
__pcstackBANK0:
	global	??_sys_init
??_sys_init:	; 0 bytes @ 0x0
	global	?_UI_Index_Set
?_UI_Index_Set:	; 0 bytes @ 0x0
	global	??_LED_All_Set
??_LED_All_Set:	; 0 bytes @ 0x0
	global	??_PWM_ALL_Off
??_PWM_ALL_Off:	; 0 bytes @ 0x0
	global	??_bsp_gpio_init
??_bsp_gpio_init:	; 0 bytes @ 0x0
	global	??_Delay_16nop
??_Delay_16nop:	; 0 bytes @ 0x0
	global	??_Dis_Bat_Level
??_Dis_Bat_Level:	; 0 bytes @ 0x0
	global	??_Dis_Smoke_Stop
??_Dis_Smoke_Stop:	; 0 bytes @ 0x0
	global	??_key_scan
??_key_scan:	; 0 bytes @ 0x0
	global	??_key_set
??_key_set:	; 0 bytes @ 0x0
	global	??_bsp_clock_init
??_bsp_clock_init:	; 0 bytes @ 0x0
	global	??_bsp_lvd_iwdg_init
??_bsp_lvd_iwdg_init:	; 0 bytes @ 0x0
	global	??_bsp_timer0_init
??_bsp_timer0_init:	; 0 bytes @ 0x0
	global	?___bmul
?___bmul:	; 1 bytes @ 0x0
	global	?_ADC_Sample
?_ADC_Sample:	; 2 bytes @ 0x0
	global	?___wmul
?___wmul:	; 2 bytes @ 0x0
	global	?___lwdiv
?___lwdiv:	; 2 bytes @ 0x0
	global	?___lldiv
?___lldiv:	; 4 bytes @ 0x0
	global	ADC_Sample@Filter
ADC_Sample@Filter:	; 1 bytes @ 0x0
	global	Dis_Bat_Level@BAT_Level
Dis_Bat_Level@BAT_Level:	; 1 bytes @ 0x0
	global	Dis_Smoke_Stop@i
Dis_Smoke_Stop@i:	; 1 bytes @ 0x0
	global	key_set@key_return
key_set@key_return:	; 1 bytes @ 0x0
	global	LED_All_Set@disbuff
LED_All_Set@disbuff:	; 1 bytes @ 0x0
	global	___bmul@multiplicand
___bmul@multiplicand:	; 1 bytes @ 0x0
	global	UI_Index_Set@worktime
UI_Index_Set@worktime:	; 2 bytes @ 0x0
	global	___wmul@multiplier
___wmul@multiplier:	; 2 bytes @ 0x0
	global	___lwdiv@divisor
___lwdiv@divisor:	; 2 bytes @ 0x0
	global	___lldiv@divisor
___lldiv@divisor:	; 4 bytes @ 0x0
	ds	1
	global	??___bmul
??___bmul:	; 0 bytes @ 0x1
	global	key_set@key_temp
key_set@key_temp:	; 1 bytes @ 0x1
	global	LED_All_Set@i
LED_All_Set@i:	; 1 bytes @ 0x1
	global	___bmul@product
___bmul@product:	; 1 bytes @ 0x1
	ds	1
	global	??_UI_Index_Set
??_UI_Index_Set:	; 0 bytes @ 0x2
	global	??_Sleep_Function
??_Sleep_Function:	; 0 bytes @ 0x2
	global	??_ADC_Sample
??_ADC_Sample:	; 0 bytes @ 0x2
	global	??_Dis_Device_On
??_Dis_Device_On:	; 0 bytes @ 0x2
	global	??_Dis_Device_Off
??_Dis_Device_Off:	; 0 bytes @ 0x2
	global	??_Dis_PowerUp
??_Dis_PowerUp:	; 0 bytes @ 0x2
	global	??_Dis_Switch_On
??_Dis_Switch_On:	; 0 bytes @ 0x2
	global	??_Dis_Smoke_TimeOut
??_Dis_Smoke_TimeOut:	; 0 bytes @ 0x2
	global	??_Dis_ChargerIn
??_Dis_ChargerIn:	; 0 bytes @ 0x2
	global	Dis_Device_On@i
Dis_Device_On@i:	; 1 bytes @ 0x2
	global	Dis_Device_Off@i
Dis_Device_Off@i:	; 1 bytes @ 0x2
	global	Dis_Smoke_TimeOut@i
Dis_Smoke_TimeOut@i:	; 1 bytes @ 0x2
	global	UI_Index_Set@index_mode
UI_Index_Set@index_mode:	; 1 bytes @ 0x2
	global	___bmul@multiplier
___bmul@multiplier:	; 1 bytes @ 0x2
	global	___wmul@multiplicand
___wmul@multiplicand:	; 2 bytes @ 0x2
	global	___lwdiv@dividend
___lwdiv@dividend:	; 2 bytes @ 0x2
	ds	1
	global	??_key_drv
??_key_drv:	; 0 bytes @ 0x3
	global	??_Goto_Short_Set
??_Goto_Short_Set:	; 0 bytes @ 0x3
	global	??_Dis_Smoke
??_Dis_Smoke:	; 0 bytes @ 0x3
	global	??_Puff_Function
??_Puff_Function:	; 0 bytes @ 0x3
	global	key_drv@key_code
key_drv@key_code:	; 1 bytes @ 0x3
	ds	1
	global	??_Heat_Function
??_Heat_Function:	; 0 bytes @ 0x4
	global	??___wmul
??___wmul:	; 0 bytes @ 0x4
	global	??___lwdiv
??___lwdiv:	; 0 bytes @ 0x4
	global	ADC_Sample@ADC_CHx
ADC_Sample@ADC_CHx:	; 1 bytes @ 0x4
	global	___lwdiv@counter
___lwdiv@counter:	; 1 bytes @ 0x4
	global	___wmul@product
___wmul@product:	; 2 bytes @ 0x4
	global	___lldiv@dividend
___lldiv@dividend:	; 4 bytes @ 0x4
	ds	1
	global	ADC_Sample@Value_Sum
ADC_Sample@Value_Sum:	; 2 bytes @ 0x5
	global	___lwdiv@quotient
___lwdiv@quotient:	; 2 bytes @ 0x5
	ds	2
	global	?_get_cur_bat_lev
?_get_cur_bat_lev:	; 1 bytes @ 0x7
	global	ADC_Sample@i_max
ADC_Sample@i_max:	; 1 bytes @ 0x7
	global	get_cur_bat_lev@cur_bat_volt
get_cur_bat_lev@cur_bat_volt:	; 2 bytes @ 0x7
	ds	1
	global	??___lldiv
??___lldiv:	; 0 bytes @ 0x8
	global	ADC_Sample@Value_Min
ADC_Sample@Value_Min:	; 2 bytes @ 0x8
	global	___lldiv@quotient
___lldiv@quotient:	; 4 bytes @ 0x8
	ds	1
	global	??_get_cur_bat_lev
??_get_cur_bat_lev:	; 0 bytes @ 0x9
	ds	1
	global	ADC_Sample@Value_Max
ADC_Sample@Value_Max:	; 2 bytes @ 0xA
	ds	2
	global	___lldiv@counter
___lldiv@counter:	; 1 bytes @ 0xC
	global	ADC_Sample@Value
ADC_Sample@Value:	; 2 bytes @ 0xC
	ds	1
	global	?_cal_out_bat_volt
?_cal_out_bat_volt:	; 2 bytes @ 0xD
	global	get_cur_bat_lev@test_reg1
get_cur_bat_lev@test_reg1:	; 1 bytes @ 0xD
	global	cal_out_bat_volt@adc_bg
cal_out_bat_volt@adc_bg:	; 2 bytes @ 0xD
	ds	1
	global	??_Load_AD_Function
??_Load_AD_Function:	; 0 bytes @ 0xE
	global	??_switch_read
??_switch_read:	; 0 bytes @ 0xE
	global	??_charge_in_detect
??_charge_in_detect:	; 0 bytes @ 0xE
	global	??_charge_mng
??_charge_mng:	; 0 bytes @ 0xE
	global	get_cur_bat_lev@temp
get_cur_bat_lev@temp:	; 1 bytes @ 0xE
	global	charge_mng@i
charge_mng@i:	; 1 bytes @ 0xE
	global	switch_read@key_temp
switch_read@key_temp:	; 1 bytes @ 0xE
	ds	1
	global	??_cal_out_bat_volt
??_cal_out_bat_volt:	; 0 bytes @ 0xF
	global	get_cur_bat_lev@temp1
get_cur_bat_lev@temp1:	; 2 bytes @ 0xF
	global	switch_read@key_ad
switch_read@key_ad:	; 2 bytes @ 0xF
	ds	2
	global	??_Ram_Init
??_Ram_Init:	; 0 bytes @ 0x11
	global	??_switch_drv
??_switch_drv:	; 0 bytes @ 0x11
	global	switch_drv@key_temp
switch_drv@key_temp:	; 1 bytes @ 0x11
	global	get_cur_bat_lev@test_reg
get_cur_bat_lev@test_reg:	; 2 bytes @ 0x11
	global	Load_AD_Function@adbuff2
Load_AD_Function@adbuff2:	; 2 bytes @ 0x11
	ds	2
	global	get_cur_bat_lev@i
get_cur_bat_lev@i:	; 1 bytes @ 0x13
	global	Load_AD_Function@adbuff1
Load_AD_Function@adbuff1:	; 2 bytes @ 0x13
	ds	1
	global	??_get_init_bat_lev
??_get_init_bat_lev:	; 0 bytes @ 0x14
	global	??_cal_bat_lev
??_cal_bat_lev:	; 0 bytes @ 0x14
	global	??_lcd_mcg
??_lcd_mcg:	; 0 bytes @ 0x14
	ds	1
	global	??_my_main
??_my_main:	; 0 bytes @ 0x15
	global	??_main
??_main:	; 0 bytes @ 0x15
;;Data sizes: Strings 0, constant 20, data 9, bss 74, persistent 2 stack 0
;;Auto spaces:   Size  Autos    Used
;; COMMON          14      5      10
;; BANK0           80     21      77
;; BANK3           80      7       7
;; BANK1           80      0      24
;; BANK2           80      0       0

;;
;; Pointer list with targets:

;; ?___lwdiv	unsigned int  size(1) Largest target is 0
;;
;; ?___wmul	unsigned int  size(1) Largest target is 0
;;
;; ?_cal_out_bat_volt	unsigned int  size(1) Largest target is 2
;;		 -> cal_out_bat_volt@adc_bg(BANK0[2]), 
;;
;; ?___lldiv	unsigned long  size(1) Largest target is 0
;;
;; ?_ADC_Sample	unsigned int  size(1) Largest target is 0
;;


;;
;; Critical Paths under _main in COMMON
;;
;;   None.
;;
;; Critical Paths under _timer0_int in COMMON
;;
;;   _timer0_int->_Heat_PWM_Drv
;;
;; Critical Paths under _main in BANK0
;;
;;   _my_main->_Load_AD_Function
;;   _Sleep_Function->_LED_All_Set
;;   _Load_AD_Function->_ADC_Sample
;;   _Heat_Function->_Puff_Function
;;   _switch_drv->_switch_read
;;   _key_drv->_UI_Index_Set
;;   _Ram_Init->_switch_read
;;   _cal_bat_lev->_get_cur_bat_lev
;;   _get_init_bat_lev->_get_cur_bat_lev
;;   _Puff_Function->_UI_Index_Set
;;   _switch_read->_ADC_Sample
;;   _Goto_Short_Set->_UI_Index_Set
;;   _Dis_ChargerIn->_LED_All_Set
;;   _Dis_Smoke_TimeOut->_LED_All_Set
;;   _Dis_Smoke->_UI_Index_Set
;;   _Dis_Switch_On->_LED_All_Set
;;   _Dis_PowerUp->_LED_All_Set
;;   _Dis_Device_Off->_LED_All_Set
;;   _Dis_Device_On->_LED_All_Set
;;   _charge_in_detect->_ADC_Sample
;;   _get_cur_bat_lev->___lwdiv
;;   _cal_out_bat_volt->___lldiv
;;
;; Critical Paths under _timer0_int in BANK0
;;
;;   None.
;;
;; Critical Paths under _main in BANK3
;;
;;   _my_main->_cal_bat_lev
;;   _lcd_mcg->_get_init_bat_lev
;;
;; Critical Paths under _timer0_int in BANK3
;;
;;   None.
;;
;; Critical Paths under _main in BANK1
;;
;;   None.
;;
;; Critical Paths under _timer0_int in BANK1
;;
;;   None.
;;
;; Critical Paths under _main in BANK2
;;
;;   None.
;;
;; Critical Paths under _timer0_int in BANK2
;;
;;   None.

;;
;;Main: autosize = 0, tempsize = 0, incstack = 0, save=0
;;

;;
;;Call Graph Tables:
;;
;; ---------------------------------------------------------------------------------
;; (Depth) Function   	        Calls       Base Space   Used Autos Params    Refs
;; ---------------------------------------------------------------------------------
;; (0) _main                                                 0     0      0    9708
;;                           _sys_init
;;                            _my_main
;; ---------------------------------------------------------------------------------
;; (1) _my_main                                              0     0      0    9708
;;                           _Ram_Init
;;                       _UI_Index_Set
;;                            _lcd_mcg
;;                            _key_drv
;;                         _switch_drv
;;                         _charge_mng
;;                        _cal_bat_lev
;;                      _Heat_Function
;;                   _Load_AD_Function
;;                     _Sleep_Function
;; ---------------------------------------------------------------------------------
;; (2) _Sleep_Function                                       0     0      0     130
;;                        _LED_All_Set
;;                      _bsp_gpio_init
;;                        _Delay_16nop
;;                           _sys_init
;;                        _PWM_ALL_Off
;; ---------------------------------------------------------------------------------
;; (2) _lcd_mcg                                              0     0      0    3625
;;                        _LED_All_Set
;;                       _UI_Index_Set
;;                        _Dis_PowerUp
;;                   _get_init_bat_lev
;;                      _Dis_Switch_On
;;                          _Dis_Smoke
;;                     _Dis_Smoke_Stop
;;                  _Dis_Smoke_TimeOut
;;                      _Dis_ChargerIn
;;                      _Dis_Device_On
;;                     _Dis_Device_Off
;; ---------------------------------------------------------------------------------
;; (2) _Load_AD_Function                                     7     7      0     674
;;                                             14 BANK0      7     7      0
;;                         _ADC_Sample
;;                     _Goto_Short_Set
;; ---------------------------------------------------------------------------------
;; (2) _Heat_Function                                        6     6      0      62
;;                      _Puff_Function
;; ---------------------------------------------------------------------------------
;; (2) _switch_drv                                           1     1      0     931
;;                                             17 BANK0      1     1      0
;;                        _switch_read
;;                       _UI_Index_Set
;; ---------------------------------------------------------------------------------
;; (2) _key_drv                                              1     1      0     368
;;                                              3 BANK0      1     1      0
;;                            _key_set
;;                       _UI_Index_Set
;; ---------------------------------------------------------------------------------
;; (2) _Ram_Init                                             0     0      0     773
;;                        _PWM_ALL_Off
;;                     _Goto_Short_Set
;;                        _switch_read
;; ---------------------------------------------------------------------------------
;; (2) _charge_mng                                           1     1      0     609
;;                                             14 BANK0      1     1      0
;;                   _charge_in_detect
;;                       _UI_Index_Set
;; ---------------------------------------------------------------------------------
;; (2) _cal_bat_lev                                          7     7      0    2474
;;                                              0 BANK3      7     7      0
;;                         _ADC_Sample
;;                   _cal_out_bat_volt
;;                    _get_cur_bat_lev
;; ---------------------------------------------------------------------------------
;; (3) _get_init_bat_lev                                     5     5      0    2220
;;                                              0 BANK3      5     5      0
;;                         _ADC_Sample
;;                   _cal_out_bat_volt
;;                    _get_cur_bat_lev
;; ---------------------------------------------------------------------------------
;; (3) _sys_init                                             0     0      0       0
;;                     _bsp_clock_init
;;                    _bsp_timer0_init
;;                      _bsp_gpio_init
;;                  _bsp_lvd_iwdg_init
;; ---------------------------------------------------------------------------------
;; (4) _bsp_clock_init                                       0     0      0       0
;;                        _Delay_16nop
;; ---------------------------------------------------------------------------------
;; (3) _Puff_Function                                        1     1      0      62
;;                                              3 BANK0      1     1      0
;;                       _UI_Index_Set
;;                        _PWM_ALL_Off
;; ---------------------------------------------------------------------------------
;; (3) _key_set                                              2     2      0     241
;;                                              0 BANK0      2     2      0
;;                           _key_scan
;; ---------------------------------------------------------------------------------
;; (3) _switch_read                                          3     3      0     711
;;                                             14 BANK0      3     3      0
;;                         _ADC_Sample
;; ---------------------------------------------------------------------------------
;; (3) _Goto_Short_Set                                       0     0      0      62
;;                        _PWM_ALL_Off
;;                       _UI_Index_Set
;; ---------------------------------------------------------------------------------
;; (3) _Dis_ChargerIn                                        0     0      0     130
;;                        _LED_All_Set
;; ---------------------------------------------------------------------------------
;; (3) _Dis_Smoke_TimeOut                                    1     1      0     167
;;                                              2 BANK0      1     1      0
;;                        _LED_All_Set
;; ---------------------------------------------------------------------------------
;; (3) _Dis_Smoke                                            0     0      0     192
;;                        _LED_All_Set
;;                       _UI_Index_Set
;; ---------------------------------------------------------------------------------
;; (3) _Dis_Switch_On                                        0     0      0     223
;;                        _LED_All_Set
;;                      _Dis_Bat_Level
;; ---------------------------------------------------------------------------------
;; (3) _Dis_PowerUp                                          0     0      0     130
;;                        _LED_All_Set
;; ---------------------------------------------------------------------------------
;; (3) _Dis_Device_Off                                       1     1      0     167
;;                                              2 BANK0      1     1      0
;;                        _LED_All_Set
;; ---------------------------------------------------------------------------------
;; (3) _Dis_Device_On                                        1     1      0     167
;;                                              2 BANK0      1     1      0
;;                        _LED_All_Set
;; ---------------------------------------------------------------------------------
;; (3) _charge_in_detect                                     0     0      0     510
;;                         _ADC_Sample
;; ---------------------------------------------------------------------------------
;; (3) _get_cur_bat_lev                                     13    11      2    1240
;;                                              7 BANK0     13    11      2
;;                             ___bmul
;;                             ___wmul
;;                            ___lwdiv
;; ---------------------------------------------------------------------------------
;; (3) _cal_out_bat_volt                                     2     0      2     272
;;                                             13 BANK0      2     0      2
;;                            ___lldiv
;; ---------------------------------------------------------------------------------
;; (4) ___lldiv                                             13     5      8     241
;;                                              0 BANK0     13     5      8
;; ---------------------------------------------------------------------------------
;; (4) ___lwdiv                                              7     3      4     241
;;                                              0 BANK0      7     3      4
;; ---------------------------------------------------------------------------------
;; (4) ___wmul                                               6     2      4     136
;;                                              0 BANK0      6     2      4
;; ---------------------------------------------------------------------------------
;; (4) ___bmul                                               3     2      1     136
;;                                              0 BANK0      3     2      1
;; ---------------------------------------------------------------------------------
;; (4) _bsp_timer0_init                                      0     0      0       0
;; ---------------------------------------------------------------------------------
;; (4) _bsp_lvd_iwdg_init                                    0     0      0       0
;; ---------------------------------------------------------------------------------
;; (5) _Delay_16nop                                          0     0      0       0
;; ---------------------------------------------------------------------------------
;; (4) _bsp_gpio_init                                        0     0      0       0
;; ---------------------------------------------------------------------------------
;; (4) _key_scan                                             0     0      0       0
;; ---------------------------------------------------------------------------------
;; (3) _PWM_ALL_Off                                          0     0      0       0
;; ---------------------------------------------------------------------------------
;; (3) _Dis_Smoke_Stop                                       1     1      0      37
;;                                              0 BANK0      1     1      0
;; ---------------------------------------------------------------------------------
;; (3) _LED_All_Set                                          2     2      0     130
;;                                              0 BANK0      2     2      0
;; ---------------------------------------------------------------------------------
;; (4) _Dis_Bat_Level                                        1     1      0      93
;;                                              0 BANK0      1     1      0
;; ---------------------------------------------------------------------------------
;; (4) _UI_Index_Set                                         3     1      2      62
;;                                              0 BANK0      3     1      2
;; ---------------------------------------------------------------------------------
;; (3) _ADC_Sample                                          14    12      2     510
;;                                              0 BANK0     14    12      2
;; ---------------------------------------------------------------------------------
;; Estimated maximum stack depth 5
;; ---------------------------------------------------------------------------------
;; (Depth) Function   	        Calls       Base Space   Used Autos Params    Refs
;; ---------------------------------------------------------------------------------
;; (6) _timer0_int                                           4     4      0       0
;;                                              1 COMMON     4     4      0
;;                            _LED_Drv
;;                       _Heat_PWM_Drv
;; ---------------------------------------------------------------------------------
;; (7) _LED_Drv                                              0     0      0       0
;;                  _LED_PIN_ALL_Input
;; ---------------------------------------------------------------------------------
;; (8) _LED_PIN_ALL_Input                                    0     0      0       0
;; ---------------------------------------------------------------------------------
;; (7) _Heat_PWM_Drv                                         1     1      0       0
;;                                              0 COMMON     1     1      0
;; ---------------------------------------------------------------------------------
;; Estimated maximum stack depth 8
;; ---------------------------------------------------------------------------------

;; Call Graph Graphs:

;; _main (ROOT)
;;   _sys_init
;;     _bsp_clock_init
;;       _Delay_16nop
;;     _bsp_timer0_init
;;     _bsp_gpio_init
;;     _bsp_lvd_iwdg_init
;;   _my_main
;;     _Ram_Init
;;       _PWM_ALL_Off
;;       _Goto_Short_Set
;;         _PWM_ALL_Off
;;         _UI_Index_Set
;;       _switch_read
;;         _ADC_Sample
;;     _UI_Index_Set
;;     _lcd_mcg
;;       _LED_All_Set
;;       _UI_Index_Set
;;       _Dis_PowerUp
;;         _LED_All_Set
;;       _get_init_bat_lev
;;         _ADC_Sample
;;         _cal_out_bat_volt
;;           ___lldiv
;;         _get_cur_bat_lev
;;           ___bmul
;;           ___wmul
;;           ___lwdiv
;;       _Dis_Switch_On
;;         _LED_All_Set
;;         _Dis_Bat_Level
;;       _Dis_Smoke
;;         _LED_All_Set
;;         _UI_Index_Set
;;       _Dis_Smoke_Stop
;;       _Dis_Smoke_TimeOut
;;         _LED_All_Set
;;       _Dis_ChargerIn
;;         _LED_All_Set
;;       _Dis_Device_On
;;         _LED_All_Set
;;       _Dis_Device_Off
;;         _LED_All_Set
;;     _key_drv
;;       _key_set
;;         _key_scan
;;       _UI_Index_Set
;;     _switch_drv
;;       _switch_read
;;         _ADC_Sample
;;       _UI_Index_Set
;;     _charge_mng
;;       _charge_in_detect
;;         _ADC_Sample
;;       _UI_Index_Set
;;     _cal_bat_lev
;;       _ADC_Sample
;;       _cal_out_bat_volt
;;         ___lldiv
;;       _get_cur_bat_lev
;;         ___bmul
;;         ___wmul
;;         ___lwdiv
;;     _Heat_Function
;;       _Puff_Function
;;         _UI_Index_Set
;;         _PWM_ALL_Off
;;     _Load_AD_Function
;;       _ADC_Sample
;;       _Goto_Short_Set
;;         _PWM_ALL_Off
;;         _UI_Index_Set
;;     _Sleep_Function
;;       _LED_All_Set
;;       _bsp_gpio_init
;;       _Delay_16nop
;;       _sys_init
;;         _bsp_clock_init
;;           _Delay_16nop
;;         _bsp_timer0_init
;;         _bsp_gpio_init
;;         _bsp_lvd_iwdg_init
;;       _PWM_ALL_Off
;;
;; _timer0_int (ROOT)
;;   _LED_Drv
;;     _LED_PIN_ALL_Input
;;   _Heat_PWM_Drv
;;

;; Address spaces:

;;Name               Size   Autos  Total    Cost      Usage
;;BANK3               50      7       7       5        8.8%
;;BITBANK3            50      0       0       9        0.0%
;;SFR3                 0      0       0       4        0.0%
;;BITSFR3              0      0       0       4        0.0%
;;BANK2               50      0       0      11        0.0%
;;BITBANK2            50      0       0      10        0.0%
;;SFR2                 0      0       0       5        0.0%
;;BITSFR2              0      0       0       5        0.0%
;;SFR1                 0      0       0       2        0.0%
;;BITSFR1              0      0       0       2        0.0%
;;BANK1               50      0      18       8       30.0%
;;BITBANK1            50      0       0       7        0.0%
;;CODE                 0      0       0       0        0.0%
;;DATA                 0      0      81      12        0.0%
;;ABS                  0      0      76       6        0.0%
;;NULL                 0      0       0       0        0.0%
;;STACK                0      0       B       2        0.0%
;;BANK0               50     15      4D       4       96.3%
;;BITBANK0            50      0       0       3        0.0%
;;SFR0                 0      0       0       1        0.0%
;;BITSFR0              0      0       0       1        0.0%
;;COMMON               E      5       A       1       71.4%
;;BITCOMMON            E      0       0       0        0.0%
;;EEDATA              80      0       0       0        0.0%

	global	_main
psect	maintext,global,class=CODE,delta=2
global __pmaintext
__pmaintext:

;; *************** function _main *****************
;; Defined at:
;;		line 5 in file "E:\LT\Learn_project\TM56F8152\VS-325\main.c"
;; Parameters:    Size  Location     Type
;;		None
;; Auto vars:     Size  Location     Type
;;		None
;; Return value:  Size  Location     Type
;;		None               void
;; Registers used:
;;		wreg, fsr0l, fsr0h, status,2, status,0, btemp+1, pclath, cstack
;; Tracked objects:
;;		On entry : 17F/0
;;		On exit  : 60/0
;;		Unchanged: FFE00/0
;; Data sizes:     COMMON   BANK0   BANK3   BANK1   BANK2
;;      Params:         0       0       0       0       0
;;      Locals:         0       0       0       0       0
;;      Temps:          0       0       0       0       0
;;      Totals:         0       0       0       0       0
;;Total ram usage:        0 bytes
;; Hardware stack levels required when called:    8
;; This function calls:
;;		_sys_init
;;		_my_main
;; This function is called by:
;;		Startup code after reset
;; This function uses a non-reentrant model
;;
psect	maintext
	file	"E:\LT\Learn_project\TM56F8152\VS-325\main.c"
	line	5
	global	__size_of_main
	__size_of_main	equ	__end_of_main-_main
	
_main:	
	opt	stack 0
; Regs used in _main: [wreg-fsr0h+status,2+status,0+btemp+1+pclath+cstack]
	line	6
	
l24895:	
# 6 "E:\LT\Learn_project\TM56F8152\VS-325\main.c"
CLRWDT ;#
psect	maintext
	line	7
	
l24897:	
;main.c: 7: INTIE = 0x00;
	clrf	(11)	;volatile
	line	8
;main.c: 8: INTIE1 = 0x00;
	bcf	status, 5	;RP0=0, select bank0
	bcf	status, 6	;RP1=0, select bank0
	clrf	(13)	;volatile
	line	10
	
l24899:	
;main.c: 10: sys_init();
	fcall	_sys_init
	line	12
	
l24901:	
;main.c: 12: my_main();
	fcall	_my_main
	line	13
	
l1619:	
	global	start
	ljmp	start
	opt stack 0
GLOBAL	__end_of_main
	__end_of_main:
;; =============== function _main ends ============

	signat	_main,88
	global	_my_main
psect	text1390,local,class=CODE,delta=2
global __ptext1390
__ptext1390:

;; *************** function _my_main *****************
;; Defined at:
;;		line 32 in file "E:\LT\Learn_project\TM56F8152\VS-325\function.c"
;; Parameters:    Size  Location     Type
;;		None
;; Auto vars:     Size  Location     Type
;;		None
;; Return value:  Size  Location     Type
;;		None               void
;; Registers used:
;;		wreg, fsr0l, fsr0h, status,2, status,0, btemp+1, pclath, cstack
;; Tracked objects:
;;		On entry : 60/20
;;		On exit  : 60/0
;;		Unchanged: FFE00/0
;; Data sizes:     COMMON   BANK0   BANK3   BANK1   BANK2
;;      Params:         0       0       0       0       0
;;      Locals:         0       0       0       0       0
;;      Temps:          0       0       0       0       0
;;      Totals:         0       0       0       0       0
;;Total ram usage:        0 bytes
;; Hardware stack levels used:    1
;; Hardware stack levels required when called:    7
;; This function calls:
;;		_Ram_Init
;;		_UI_Index_Set
;;		_lcd_mcg
;;		_key_drv
;;		_switch_drv
;;		_charge_mng
;;		_cal_bat_lev
;;		_Heat_Function
;;		_Load_AD_Function
;;		_Sleep_Function
;; This function is called by:
;;		_main
;; This function uses a non-reentrant model
;;
psect	text1390
	file	"E:\LT\Learn_project\TM56F8152\VS-325\function.c"
	line	32
	global	__size_of_my_main
	__size_of_my_main	equ	__end_of_my_main-_my_main
	
_my_main:	
	opt	stack 0
; Regs used in _my_main: [wreg-fsr0h+status,2+status,0+btemp+1+pclath+cstack]
	line	33
	
l24853:	
;function.c: 33: Ram_Init();
	fcall	_Ram_Init
	goto	l24891
	line	40
	
l24855:	
;function.c: 39: {
;function.c: 40: UI_Index_Set(UI_POWER_UP,(unsigned int)(3*100));
	movlw	low(012Ch)
	movwf	(?_UI_Index_Set)
	movlw	high(012Ch)
	movwf	((?_UI_Index_Set))+1
	movlw	(01h)
	fcall	_UI_Index_Set
	line	41
	
l24857:	
;function.c: 41: work_mode = 1;
	clrf	(_work_mode)
	incf	(_work_mode),f
	line	43
;function.c: 42: }
;function.c: 43: break;
	goto	l10058
	line	49
;function.c: 47: {
	
l10060:	
	line	50
;function.c: 49: }
;function.c: 50: if(flag_Time1._bit._bit7)
	btfss	(_flag_Time1),7
	goto	u8381
	goto	u8380
u8381:
	goto	l24871
u8380:
	line	52
	
l24859:	
;function.c: 51: {
;function.c: 52: flag_Time1._bit._bit7 = 0;
	bcf	(_flag_Time1),7
	line	53
	
l24861:	
;function.c: 53: lcd_mcg();
	fcall	_lcd_mcg
	line	54
	
l24863:	
;function.c: 54: key_drv();
	fcall	_key_drv
	line	55
	
l24865:	
;function.c: 55: switch_drv();
	fcall	_switch_drv
	line	56
	
l24867:	
;function.c: 56: charge_mng();
	fcall	_charge_mng
	line	57
	
l24869:	
;function.c: 57: cal_bat_lev();
	fcall	_cal_bat_lev
	line	59
	
l24871:	
;function.c: 58: }
;function.c: 59: Heat_Function();
	fcall	_Heat_Function
	line	60
	
l24873:	
;function.c: 60: Load_AD_Function();
	fcall	_Load_AD_Function
	line	63
	
l24875:	
;function.c: 63: if(ui_time_cnt > 0 || (flag_2._bit._bit0 && Dis_Charge_Step != 3))
	bcf	status, 5	;RP0=0, select bank0
	bcf	status, 6	;RP1=0, select bank0
	movf	((_ui_time_cnt+1)),w
	iorwf	((_ui_time_cnt)),w
	skipz
	goto	u8391
	goto	u8390
u8391:
	goto	l24881
u8390:
	
l24877:	
	btfss	(_flag_2),0
	goto	u8401
	goto	u8400
u8401:
	goto	l24883
u8400:
	
l24879:	
	movf	(_Dis_Charge_Step),w
	xorlw	03h
	skipnz
	goto	u8411
	goto	u8410
u8411:
	goto	l24883
u8410:
	line	65
	
l24881:	
;function.c: 64: {
;function.c: 65: sleeptime = 200;
	movlw	0C8h
	bsf	status, 5	;RP0=1, select bank1
	movwf	(_sleeptime)^080h
	clrf	(_sleeptime+1)^080h
	line	67
	
l24883:	
;function.c: 66: }
;function.c: 67: if(sleeptime == 0) work_mode = 2;
	bsf	status, 5	;RP0=1, select bank1
	movf	((_sleeptime+1)^080h),w
	iorwf	((_sleeptime)^080h),w
	skipz
	goto	u8421
	goto	u8420
u8421:
	goto	l10058
u8420:
	
l24885:	
	movlw	(02h)
	bcf	status, 5	;RP0=0, select bank0
	movwf	(_work_mode)
	goto	l10058
	line	73
	
l24887:	
;function.c: 72: {
;function.c: 73: Sleep_Function();
	fcall	_Sleep_Function
	line	75
;function.c: 74: }
;function.c: 75: break;
	goto	l10058
	line	36
	
l24891:	
	movf	(_work_mode),w
	; Switch size 1, requested type "space"
; Number of cases is 3, Range of values is 0 to 2
; switch strategies available:
; Name         Instructions Cycles
; simple_byte           10     6 (average)
; direct_byte           13     7 (fixed)
; jumptable            260     6 (fixed)
; rangetable             7     6 (fixed)
; spacedrange           12     9 (fixed)
; locatedrange           3     3 (fixed)
;	Chosen strategy is simple_byte

	opt asmopt_off
	xorlw	0^0	; case 0
	skipnz
	goto	l24855
	xorlw	1^0	; case 1
	skipnz
	goto	l10060
	xorlw	2^1	; case 2
	skipnz
	goto	l24887
	goto	l10058
	opt asmopt_on

	line	76
	
l10058:	
	line	77
;function.c: 77: if(flag_Time1._bit._bit5)
	bcf	status, 5	;RP0=0, select bank0
	btfss	(_flag_Time1),5
	goto	u8431
	goto	u8430
u8431:
	goto	l24891
u8430:
	line	79
	
l24893:	
# 79 "E:\LT\Learn_project\TM56F8152\VS-325\function.c"
CLRWDT ;#
psect	text1390
	line	80
;function.c: 80: flag_Time1._bit._bit5 = 0;
	bcf	status, 5	;RP0=0, select bank0
	bcf	status, 6	;RP1=0, select bank0
	bcf	(_flag_Time1),5
	goto	l24891
	return
	opt stack 0
psect	text1391,local,class=CODE,delta=2
global __ptext1391
__ptext1391:
	line	83
GLOBAL	__end_of_my_main
	__end_of_my_main:
;; =============== function _my_main ends ============

	signat	_my_main,88
	global	_Sleep_Function

;; *************** function _Sleep_Function *****************
;; Defined at:
;;		line 20 in file "E:\LT\Learn_project\TM56F8152\VS-325\sleep.c"
;; Parameters:    Size  Location     Type
;;		None
;; Auto vars:     Size  Location     Type
;;		None
;; Return value:  Size  Location     Type
;;		None               void
;; Registers used:
;;		wreg, fsr0l, fsr0h, status,2, status,0, pclath, cstack
;; Tracked objects:
;;		On entry : 40/0
;;		On exit  : 60/0
;;		Unchanged: FFE00/0
;; Data sizes:     COMMON   BANK0   BANK3   BANK1   BANK2
;;      Params:         0       0       0       0       0
;;      Locals:         0       0       0       0       0
;;      Temps:          0       0       0       0       0
;;      Totals:         0       0       0       0       0
;;Total ram usage:        0 bytes
;; Hardware stack levels used:    1
;; Hardware stack levels required when called:    6
;; This function calls:
;;		_LED_All_Set
;;		_bsp_gpio_init
;;		_Delay_16nop
;;		_sys_init
;;		_PWM_ALL_Off
;; This function is called by:
;;		_my_main
;; This function uses a non-reentrant model
;;
psect	text1391
	file	"E:\LT\Learn_project\TM56F8152\VS-325\sleep.c"
	line	20
	global	__size_of_Sleep_Function
	__size_of_Sleep_Function	equ	__end_of_Sleep_Function-_Sleep_Function
	
_Sleep_Function:	
	opt	stack 0
; Regs used in _Sleep_Function: [wreg-fsr0h+status,2+status,0+pclath+cstack]
	line	21
	
l24787:	
;sleep.c: 21: if(PAD6)
	bcf	status, 5	;RP0=0, select bank0
	btfss	(46/8),(46)&7
	goto	u8361
	goto	u8360
u8361:
	goto	l16778
u8360:
	line	23
	
l24789:	
;sleep.c: 22: {
;sleep.c: 23: work_mode = 1;
	clrf	(_work_mode)
	incf	(_work_mode),f
	line	24
;sleep.c: 24: return;
	goto	l16779
	line	25
	
l16778:	
	line	29
;sleep.c: 25: }
;sleep.c: 29: flag_1._bit._bit2=0;
	bcf	(_flag_1),2
	line	31
	
l24791:	
;sleep.c: 31: sleeptime = 200;
	movlw	0C8h
	bsf	status, 5	;RP0=1, select bank1
	movwf	(_sleeptime)^080h
	clrf	(_sleeptime+1)^080h
	line	33
	
l24793:	
;sleep.c: 33: LED_All_Set(0x00);
	movlw	(0)
	fcall	_LED_All_Set
	line	35
	
l24795:	
;sleep.c: 35: LVDIE = 0;
	bcf	(104/8),(104)&7
	line	37
	
l24797:	
;sleep.c: 37: bsp_gpio_init();
	fcall	_bsp_gpio_init
	line	39
	
l24799:	
;sleep.c: 39: if(PAD3 == 0)
	btfsc	(43/8),(43)&7
	goto	u8371
	goto	u8370
u8371:
	goto	l16780
u8370:
	line	41
	
l24801:	
;sleep.c: 40: {
;sleep.c: 41: PAD3 = 1;
	bsf	(43/8),(43)&7
	line	42
	
l24803:	
;sleep.c: 42: PAMOD32 = PAMOD32&0x0F | 0x90;
	bsf	status, 5	;RP0=1, select bank1
	movf	(134)^080h,w
	andlw	0Fh
	iorlw	090h
	movwf	(134)^080h	;volatile
	line	43
	
l16780:	
	line	45
;sleep.c: 43: }
;sleep.c: 45: PBMOD76 = PAMOD76 & 0xF0 | 0x09; PBD6 = 1;
	bsf	status, 5	;RP0=1, select bank1
	movf	(136)^080h,w
	andlw	0F0h
	iorlw	09h
	movwf	(143)^080h	;volatile
	
l24805:	
	bcf	status, 5	;RP0=0, select bank0
	bsf	(54/8),(54)&7
	line	46
;sleep.c: 46: PBMOD54 = PAMOD54 & 0x0F | 0x90; PBD5 = 1;
	bsf	status, 5	;RP0=1, select bank1
	movf	(135)^080h,w
	andlw	0Fh
	iorlw	090h
	movwf	(142)^080h	;volatile
	
l24807:	
	bcf	status, 5	;RP0=0, select bank0
	bsf	(53/8),(53)&7
	line	48
	
l24809:	
;sleep.c: 48: TM0CTL |= 0x40;TM1CTL |= 0x40;T2CTL |= 0x10;
	bsf	(17)+(6/8),(6)&7	;volatile
	
l24811:	
	bsf	(20)+(6/8),(6)&7	;volatile
	
l24813:	
	bsf	(21)+(4/8),(4)&7	;volatile
	line	50
	
l24815:	
;sleep.c: 50: ADST = 0;
	bcf	(195/8),(195)&7
	line	52
	
l24817:	
;sleep.c: 52: INTIE = 0x00;
	clrf	(11)	;volatile
	line	53
	
l24819:	
;sleep.c: 53: INTIE1 = 0x00;
	clrf	(13)	;volatile
	line	55
	
l24821:	
;sleep.c: 55: CLKCTL = (CLKCTL|0x10);
	bsf	(15)+(4/8),(4)&7	;volatile
	line	57
	
l24823:	
;sleep.c: 57: Delay_16nop();
	fcall	_Delay_16nop
	line	59
	
l24825:	
# 59 "E:\LT\Learn_project\TM56F8152\VS-325\sleep.c"
sleep ;#
psect	text1391
	line	61
	
l24827:	
;sleep.c: 61: CLKCTL = (CLKCTL&0xEF);
	bcf	status, 5	;RP0=0, select bank0
	bcf	status, 6	;RP1=0, select bank0
	bcf	(15)+(4/8),(4)&7	;volatile
	line	63
	
l24829:	
;sleep.c: 63: Delay_16nop();
	fcall	_Delay_16nop
	line	67
	
l24831:	
;sleep.c: 67: sys_init();
	fcall	_sys_init
	line	69
	
l24833:	
;sleep.c: 69: Delay_16nop();Delay_16nop();Delay_16nop();Delay_16nop();Delay_16nop();
	fcall	_Delay_16nop
	
l24835:	
	fcall	_Delay_16nop
	
l24837:	
	fcall	_Delay_16nop
	
l24839:	
	fcall	_Delay_16nop
	
l24841:	
	fcall	_Delay_16nop
	line	71
	
l24843:	
;sleep.c: 71: LED_All_Set(0x00);
	movlw	(0)
	fcall	_LED_All_Set
	line	72
	
l24845:	
;sleep.c: 72: work_mode = 1;
	clrf	(_work_mode)
	incf	(_work_mode),f
	line	73
	
l24847:	
;sleep.c: 73: flag_1._bit._bit2=0;
	bcf	(_flag_1),2
	line	74
	
l24849:	
;sleep.c: 74: HeatStep=HEAT_STEP_OFF;
	clrf	(_HeatStep)
	line	75
	
l24851:	
;sleep.c: 75: PWM_ALL_Off();
	fcall	_PWM_ALL_Off
	line	76
	
l16779:	
	return
	opt stack 0
GLOBAL	__end_of_Sleep_Function
	__end_of_Sleep_Function:
;; =============== function _Sleep_Function ends ============

	signat	_Sleep_Function,88
	global	_lcd_mcg
psect	text1392,local,class=CODE,delta=2
global __ptext1392
__ptext1392:

;; *************** function _lcd_mcg *****************
;; Defined at:
;;		line 490 in file "E:\LT\Learn_project\TM56F8152\VS-325\display.c"
;; Parameters:    Size  Location     Type
;;		None
;; Auto vars:     Size  Location     Type
;;		None
;; Return value:  Size  Location     Type
;;		None               void
;; Registers used:
;;		wreg, fsr0l, fsr0h, status,2, status,0, btemp+1, pclath, cstack
;; Tracked objects:
;;		On entry : 60/0
;;		On exit  : 60/0
;;		Unchanged: FFE9F/0
;; Data sizes:     COMMON   BANK0   BANK3   BANK1   BANK2
;;      Params:         0       0       0       0       0
;;      Locals:         0       0       0       0       0
;;      Temps:          0       0       0       0       0
;;      Totals:         0       0       0       0       0
;;Total ram usage:        0 bytes
;; Hardware stack levels used:    1
;; Hardware stack levels required when called:    6
;; This function calls:
;;		_LED_All_Set
;;		_UI_Index_Set
;;		_Dis_PowerUp
;;		_get_init_bat_lev
;;		_Dis_Switch_On
;;		_Dis_Smoke
;;		_Dis_Smoke_Stop
;;		_Dis_Smoke_TimeOut
;;		_Dis_ChargerIn
;;		_Dis_Device_On
;;		_Dis_Device_Off
;; This function is called by:
;;		_my_main
;; This function uses a non-reentrant model
;;
psect	text1392
	file	"E:\LT\Learn_project\TM56F8152\VS-325\display.c"
	line	490
	global	__size_of_lcd_mcg
	__size_of_lcd_mcg	equ	__end_of_lcd_mcg-_lcd_mcg
	
_lcd_mcg:	
	opt	stack 0
; Regs used in _lcd_mcg: [wreg-fsr0h+status,2+status,0+btemp+1+pclath+cstack]
	line	491
	
l24705:	
;display.c: 491: switch(ui_index)
	goto	l24785
	line	495
	
l24707:	
;display.c: 494: {
;display.c: 495: LED_All_Set(0x00);
	movlw	(0)
	fcall	_LED_All_Set
	line	496
	
l24709:	
;display.c: 496: if(flag_2._bit._bit0)
	btfss	(_flag_2),0
	goto	u8231
	goto	u8230
u8231:
	goto	l8406
u8230:
	line	498
	
l24711:	
;display.c: 497: {
;display.c: 498: UI_Index_Set(UI_CHARGER_IN,(unsigned int)(2*100));
	movlw	0C8h
	movwf	(?_UI_Index_Set)
	clrf	(?_UI_Index_Set+1)
	movlw	(06h)
	fcall	_UI_Index_Set
	goto	l8406
	line	504
	
l24713:	
;display.c: 503: {
;display.c: 504: if(ui_time_cnt>8)
	movlw	high(09h)
	subwf	(_ui_time_cnt+1),w
	movlw	low(09h)
	skipnz
	subwf	(_ui_time_cnt),w
	skipc
	goto	u8241
	goto	u8240
u8241:
	goto	l24717
u8240:
	line	505
	
l24715:	
;display.c: 505: Dis_PowerUp();
	fcall	_Dis_PowerUp
	goto	l24719
	line	507
	
l24717:	
;display.c: 506: else
;display.c: 507: LED_All_Set(0x00);
	movlw	(0)
	fcall	_LED_All_Set
	line	508
	
l24719:	
;display.c: 508: if(ui_time_cnt==0)
	movf	((_ui_time_cnt+1)),w
	iorwf	((_ui_time_cnt)),w
	skipz
	goto	u8251
	goto	u8250
u8251:
	goto	l8406
u8250:
	line	510
	
l24721:	
;display.c: 509: {
;display.c: 510: UI_Index_Set(UI_OFF,(unsigned int)(0.1*100));
	movlw	0Ah
	movwf	(?_UI_Index_Set)
	clrf	(?_UI_Index_Set+1)
	movlw	(0)
	fcall	_UI_Index_Set
	line	511
	
l24723:	
;display.c: 511: BAT_Level = get_init_bat_lev();
	fcall	_get_init_bat_lev
	bcf	status, 5	;RP0=0, select bank0
	bcf	status, 6	;RP1=0, select bank0
	movwf	(_BAT_Level)	;volatile
	goto	l8406
	line	517
	
l24725:	
;display.c: 516: {
;display.c: 517: Dis_Switch_On();
	fcall	_Dis_Switch_On
	line	518
	
l24727:	
;display.c: 518: if(ui_time_cnt==0)
	movf	((_ui_time_cnt+1)),w
	iorwf	((_ui_time_cnt)),w
	skipz
	goto	u8261
	goto	u8260
u8261:
	goto	l8406
u8260:
	line	520
	
l24729:	
;display.c: 519: {
;display.c: 520: UI_Index_Set(UI_OFF,(unsigned int)(0*100));
	clrf	(?_UI_Index_Set)
	clrf	(?_UI_Index_Set+1)
	movlw	(0)
	fcall	_UI_Index_Set
	goto	l8406
	line	526
	
l24731:	
;display.c: 525: {
;display.c: 526: ui_time_cnt = (unsigned int)(2*100);
	movlw	0C8h
	movwf	(_ui_time_cnt)
	clrf	(_ui_time_cnt+1)
	line	527
	
l24733:	
;display.c: 527: Dis_Smoke();
	fcall	_Dis_Smoke
	line	528
	
l24735:	
;display.c: 528: if(ui_time_cnt==0)
	bcf	status, 5	;RP0=0, select bank0
	movf	((_ui_time_cnt+1)),w
	iorwf	((_ui_time_cnt)),w
	skipz
	goto	u8271
	goto	u8270
u8271:
	goto	l8406
u8270:
	line	530
	
l24737:	
;display.c: 529: {
;display.c: 530: UI_Index_Set(UI_OFF,(unsigned int)(0*100));
	clrf	(?_UI_Index_Set)
	clrf	(?_UI_Index_Set+1)
	movlw	(0)
	fcall	_UI_Index_Set
	goto	l8406
	line	536
	
l24739:	
;display.c: 535: {
;display.c: 536: ui_time_cnt = (unsigned int)(1*100);
	movlw	064h
	movwf	(_ui_time_cnt)
	clrf	(_ui_time_cnt+1)
	line	537
	
l24741:	
;display.c: 537: if(Dis_Smoke_Stop())
	fcall	_Dis_Smoke_Stop
	xorlw	0
	skipnz
	goto	u8281
	goto	u8280
u8281:
	goto	l24745
u8280:
	line	539
	
l24743:	
;display.c: 538: {
;display.c: 539: ui_time_cnt = 0;
	clrf	(_ui_time_cnt)
	clrf	(_ui_time_cnt+1)
	line	541
	
l24745:	
;display.c: 540: }
;display.c: 541: if(ui_time_cnt==0)
	movf	((_ui_time_cnt+1)),w
	iorwf	((_ui_time_cnt)),w
	skipz
	goto	u8291
	goto	u8290
u8291:
	goto	l8406
u8290:
	line	543
	
l24747:	
;display.c: 542: {
;display.c: 543: UI_Index_Set(UI_OFF,(unsigned int)(0*100));
	clrf	(?_UI_Index_Set)
	clrf	(?_UI_Index_Set+1)
	movlw	(0)
	fcall	_UI_Index_Set
	goto	l8406
	line	549
	
l24749:	
;display.c: 548: {
;display.c: 549: ui_time_cnt = (unsigned int)(2*100);
	movlw	0C8h
	movwf	(_ui_time_cnt)
	clrf	(_ui_time_cnt+1)
	line	550
	
l24751:	
;display.c: 550: if(Dis_Smoke_TimeOut())
	fcall	_Dis_Smoke_TimeOut
	xorlw	0
	skipnz
	goto	u8301
	goto	u8300
u8301:
	goto	l24755
u8300:
	line	552
	
l24753:	
;display.c: 551: {
;display.c: 552: ui_time_cnt = 0;
	clrf	(_ui_time_cnt)
	clrf	(_ui_time_cnt+1)
	line	554
	
l24755:	
;display.c: 553: }
;display.c: 554: if(ui_time_cnt==0)
	movf	((_ui_time_cnt+1)),w
	iorwf	((_ui_time_cnt)),w
	skipz
	goto	u8311
	goto	u8310
u8311:
	goto	l8406
u8310:
	line	556
	
l24757:	
;display.c: 555: {
;display.c: 556: UI_Index_Set(UI_OFF,(unsigned int)(0*100));
	clrf	(?_UI_Index_Set)
	clrf	(?_UI_Index_Set+1)
	movlw	(0)
	fcall	_UI_Index_Set
	goto	l8406
	line	562
	
l24759:	
;display.c: 561: {
;display.c: 562: Dis_ChargerIn();
	fcall	_Dis_ChargerIn
	line	564
;display.c: 563: }
;display.c: 564: break;
	goto	l8406
	line	620
	
l24761:	
;display.c: 619: {
;display.c: 620: ui_time_cnt = (unsigned int)(1*100);
	movlw	064h
	movwf	(_ui_time_cnt)
	clrf	(_ui_time_cnt+1)
	line	621
	
l24763:	
;display.c: 621: if(Dis_Device_On())
	fcall	_Dis_Device_On
	xorlw	0
	skipnz
	goto	u8321
	goto	u8320
u8321:
	goto	l24767
u8320:
	line	623
	
l24765:	
;display.c: 622: {
;display.c: 623: ui_time_cnt = 0;
	clrf	(_ui_time_cnt)
	clrf	(_ui_time_cnt+1)
	line	625
	
l24767:	
;display.c: 624: }
;display.c: 625: if(ui_time_cnt==0)
	movf	((_ui_time_cnt+1)),w
	iorwf	((_ui_time_cnt)),w
	skipz
	goto	u8331
	goto	u8330
u8331:
	goto	l8406
u8330:
	line	627
	
l24769:	
;display.c: 626: {
;display.c: 627: UI_Index_Set(UI_MAIN,(unsigned int)(3*100));
	movlw	low(012Ch)
	movwf	(?_UI_Index_Set)
	movlw	high(012Ch)
	movwf	((?_UI_Index_Set))+1
	movlw	(02h)
	fcall	_UI_Index_Set
	goto	l8406
	line	633
	
l24771:	
;display.c: 632: {
;display.c: 633: ui_time_cnt = (unsigned int)(1*100);
	movlw	064h
	movwf	(_ui_time_cnt)
	clrf	(_ui_time_cnt+1)
	line	634
	
l24773:	
;display.c: 634: if(Dis_Device_Off())
	fcall	_Dis_Device_Off
	xorlw	0
	skipnz
	goto	u8341
	goto	u8340
u8341:
	goto	l24777
u8340:
	line	636
	
l24775:	
;display.c: 635: {
;display.c: 636: ui_time_cnt = 0;
	clrf	(_ui_time_cnt)
	clrf	(_ui_time_cnt+1)
	line	638
	
l24777:	
;display.c: 637: }
;display.c: 638: if(ui_time_cnt==0)
	movf	((_ui_time_cnt+1)),w
	iorwf	((_ui_time_cnt)),w
	skipz
	goto	u8351
	goto	u8350
u8351:
	goto	l8406
u8350:
	line	640
	
l24779:	
;display.c: 639: {
;display.c: 640: UI_Index_Set(UI_OFF,(unsigned int)(0*100));
	clrf	(?_UI_Index_Set)
	clrf	(?_UI_Index_Set+1)
	movlw	(0)
	fcall	_UI_Index_Set
	goto	l8406
	line	646
	
l24781:	
;display.c: 645: {
;display.c: 646: UI_Index_Set(UI_OFF,(unsigned int)(0*100));
	clrf	(?_UI_Index_Set)
	clrf	(?_UI_Index_Set+1)
	movlw	(0)
	fcall	_UI_Index_Set
	line	648
;display.c: 647: }
;display.c: 648: break;
	goto	l8406
	line	491
	
l24785:	
	movf	(_ui_index),w
	; Switch size 1, requested type "space"
; Number of cases is 9, Range of values is 0 to 14
; switch strategies available:
; Name         Instructions Cycles
; simple_byte           28    15 (average)
; direct_byte           37     7 (fixed)
; jumptable            260     6 (fixed)
; rangetable            19     6 (fixed)
; spacedrange           36     9 (fixed)
; locatedrange          15     3 (fixed)
;	Chosen strategy is simple_byte

	opt asmopt_off
	xorlw	0^0	; case 0
	skipnz
	goto	l24707
	xorlw	1^0	; case 1
	skipnz
	goto	l24713
	xorlw	2^1	; case 2
	skipnz
	goto	l24725
	xorlw	3^2	; case 3
	skipnz
	goto	l24731
	xorlw	4^3	; case 4
	skipnz
	goto	l24739
	xorlw	5^4	; case 5
	skipnz
	goto	l24749
	xorlw	6^5	; case 6
	skipnz
	goto	l24759
	xorlw	13^6	; case 13
	skipnz
	goto	l24761
	xorlw	14^13	; case 14
	skipnz
	goto	l24771
	goto	l24781
	opt asmopt_on

	line	650
	
l8406:	
	return
	opt stack 0
GLOBAL	__end_of_lcd_mcg
	__end_of_lcd_mcg:
;; =============== function _lcd_mcg ends ============

	signat	_lcd_mcg,88
	global	_Load_AD_Function
psect	text1393,local,class=CODE,delta=2
global __ptext1393
__ptext1393:

;; *************** function _Load_AD_Function *****************
;; Defined at:
;;		line 493 in file "E:\LT\Learn_project\TM56F8152\VS-325\pwm_heat.c"
;; Parameters:    Size  Location     Type
;;		None
;; Auto vars:     Size  Location     Type
;;  adbuff1         2   19[BANK0 ] unsigned int 
;;  adbuff2         2   17[BANK0 ] unsigned int 
;; Return value:  Size  Location     Type
;;		None               void
;; Registers used:
;;		wreg, status,2, status,0, pclath, cstack
;; Tracked objects:
;;		On entry : 60/0
;;		On exit  : 0/0
;;		Unchanged: FFE00/0
;; Data sizes:     COMMON   BANK0   BANK3   BANK1   BANK2
;;      Params:         0       0       0       0       0
;;      Locals:         0       4       0       0       0
;;      Temps:          0       3       0       0       0
;;      Totals:         0       7       0       0       0
;;Total ram usage:        7 bytes
;; Hardware stack levels used:    1
;; Hardware stack levels required when called:    5
;; This function calls:
;;		_ADC_Sample
;;		_Goto_Short_Set
;; This function is called by:
;;		_my_main
;; This function uses a non-reentrant model
;;
psect	text1393
	file	"E:\LT\Learn_project\TM56F8152\VS-325\pwm_heat.c"
	line	493
	global	__size_of_Load_AD_Function
	__size_of_Load_AD_Function	equ	__end_of_Load_AD_Function-_Load_AD_Function
	
_Load_AD_Function:	
	opt	stack 1
; Regs used in _Load_AD_Function: [wreg+status,2+status,0+pclath+cstack]
	line	497
	
l24661:	
;pwm_heat.c: 494: unsigned int adbuff1;
;pwm_heat.c: 495: unsigned int adbuff2;
;pwm_heat.c: 497: if((2<=heat_pwm_cnt)&&((heat_pwm_cnt+3)<(cur_heat_on_time[0])))
	movlw	(02h)
	subwf	(_heat_pwm_cnt),w
	skipc
	goto	u8101
	goto	u8100
u8101:
	goto	l24685
u8100:
	
l24663:	
	movf	(_heat_pwm_cnt),w
	addlw	low(03h)
	movwf	(??_Load_AD_Function+0)+0
	movlw	high(03h)
	skipnc
	movlw	(high(03h)+1)&0ffh
	movwf	((??_Load_AD_Function+0)+0)+1
	movf	1+(??_Load_AD_Function+0)+0,w
	xorlw	80h
	movwf	(??_Load_AD_Function+2)+0
	movlw	80h
	subwf	(??_Load_AD_Function+2)+0,w
	skipz
	goto	u8115
	movf	(_cur_heat_on_time),w
	subwf	0+(??_Load_AD_Function+0)+0,w
u8115:

	skipnc
	goto	u8111
	goto	u8110
u8111:
	goto	l24685
u8110:
	line	499
	
l24665:	
;pwm_heat.c: 498: {
;pwm_heat.c: 499: if(flag_1._bit._bit5)
	bcf	status, 5	;RP0=0, select bank0
	bcf	status, 6	;RP1=0, select bank0
	btfss	(_flag_1),5
	goto	u8121
	goto	u8120
u8121:
	goto	l24685
u8120:
	line	501
	
l24667:	
;pwm_heat.c: 500: {
;pwm_heat.c: 501: adbuff1=ADC_Sample(0x04, 0);
	clrf	(?_ADC_Sample)
	movlw	(04h)
	fcall	_ADC_Sample
	movf	(1+(?_ADC_Sample)),w
	movwf	(Load_AD_Function@adbuff1+1)
	movf	(0+(?_ADC_Sample)),w
	movwf	(Load_AD_Function@adbuff1)
	line	502
	
l24669:	
;pwm_heat.c: 502: if(adbuff1<3600)
	movlw	high(0E10h)
	subwf	(Load_AD_Function@adbuff1+1),w
	movlw	low(0E10h)
	skipnz
	subwf	(Load_AD_Function@adbuff1),w
	skipnc
	goto	u8131
	goto	u8130
u8131:
	goto	l24677
u8130:
	line	504
	
l24671:	
;pwm_heat.c: 503: {
;pwm_heat.c: 504: adbuff1=ADC_Sample(0x04, 0);
	clrf	(?_ADC_Sample)
	movlw	(04h)
	fcall	_ADC_Sample
	movf	(1+(?_ADC_Sample)),w
	movwf	(Load_AD_Function@adbuff1+1)
	movf	(0+(?_ADC_Sample)),w
	movwf	(Load_AD_Function@adbuff1)
	line	505
	
l24673:	
;pwm_heat.c: 505: if(adbuff1<3600)
	movlw	high(0E10h)
	subwf	(Load_AD_Function@adbuff1+1),w
	movlw	low(0E10h)
	skipnz
	subwf	(Load_AD_Function@adbuff1),w
	skipnc
	goto	u8141
	goto	u8140
u8141:
	goto	l24677
u8140:
	line	507
	
l24675:	
;pwm_heat.c: 506: {
;pwm_heat.c: 507: Goto_Short_Set();
	fcall	_Goto_Short_Set
	line	511
	
l24677:	
;pwm_heat.c: 508: }
;pwm_heat.c: 509: }
;pwm_heat.c: 511: if(heat_pwm_cnt>=10)
	movlw	(0Ah)
	subwf	(_heat_pwm_cnt),w
	skipc
	goto	u8151
	goto	u8150
u8151:
	goto	l24685
u8150:
	line	513
	
l24679:	
;pwm_heat.c: 512: {
;pwm_heat.c: 513: if(flag_3._bit._bit0==1)
	btfss	(_flag_3),0
	goto	u8161
	goto	u8160
u8161:
	goto	l15157
u8160:
	line	515
	
l24681:	
;pwm_heat.c: 514: {
;pwm_heat.c: 515: flag_3._bit._bit0=0;
	bcf	(_flag_3),0
	line	516
	
l24683:	
;pwm_heat.c: 516: buff1 = ADC_Sample(0x04,0);
	clrf	(?_ADC_Sample)
	movlw	(04h)
	fcall	_ADC_Sample
	goto	l24685
	line	519
	
l15157:	
	line	522
	
l24685:	
;pwm_heat.c: 517: }
;pwm_heat.c: 518: }
;pwm_heat.c: 519: }
;pwm_heat.c: 520: }
;pwm_heat.c: 522: if((2<=heat_pwm_cnt)&&((heat_pwm_cnt+3)<(cur_heat_on_time[1])))
	movlw	(02h)
	bcf	status, 5	;RP0=0, select bank0
	bcf	status, 6	;RP1=0, select bank0
	subwf	(_heat_pwm_cnt),w
	skipc
	goto	u8171
	goto	u8170
u8171:
	goto	l15167
u8170:
	
l24687:	
	movf	(_heat_pwm_cnt),w
	addlw	low(03h)
	movwf	(??_Load_AD_Function+0)+0
	movlw	high(03h)
	skipnc
	movlw	(high(03h)+1)&0ffh
	movwf	((??_Load_AD_Function+0)+0)+1
	movf	1+(??_Load_AD_Function+0)+0,w
	xorlw	80h
	movwf	(??_Load_AD_Function+2)+0
	movlw	80h
	subwf	(??_Load_AD_Function+2)+0,w
	skipz
	goto	u8185
	movf	0+(_cur_heat_on_time)+01h,w
	subwf	0+(??_Load_AD_Function+0)+0,w
u8185:

	skipnc
	goto	u8181
	goto	u8180
u8181:
	goto	l15167
u8180:
	line	524
	
l24689:	
;pwm_heat.c: 523: {
;pwm_heat.c: 524: if(flag_1._bit._bit6)
	bcf	status, 5	;RP0=0, select bank0
	bcf	status, 6	;RP1=0, select bank0
	btfss	(_flag_1),6
	goto	u8191
	goto	u8190
u8191:
	goto	l24697
u8190:
	line	526
	
l24691:	
;pwm_heat.c: 525: {
;pwm_heat.c: 526: adbuff2=ADC_Sample(0x09, 0);
	clrf	(?_ADC_Sample)
	movlw	(09h)
	fcall	_ADC_Sample
	movf	(1+(?_ADC_Sample)),w
	movwf	(Load_AD_Function@adbuff2+1)
	movf	(0+(?_ADC_Sample)),w
	movwf	(Load_AD_Function@adbuff2)
	line	527
	
l24693:	
;pwm_heat.c: 527: if(adbuff2<3600)
	movlw	high(0E10h)
	subwf	(Load_AD_Function@adbuff2+1),w
	movlw	low(0E10h)
	skipnz
	subwf	(Load_AD_Function@adbuff2),w
	skipnc
	goto	u8201
	goto	u8200
u8201:
	goto	l24697
u8200:
	line	529
	
l24695:	
;pwm_heat.c: 528: {
;pwm_heat.c: 529: Goto_Short_Set();
	fcall	_Goto_Short_Set
	line	533
	
l24697:	
;pwm_heat.c: 530: }
;pwm_heat.c: 531: }
;pwm_heat.c: 533: if(heat_pwm_cnt>=10)
	movlw	(0Ah)
	subwf	(_heat_pwm_cnt),w
	skipc
	goto	u8211
	goto	u8210
u8211:
	goto	l15167
u8210:
	line	535
	
l24699:	
;pwm_heat.c: 534: {
;pwm_heat.c: 535: if(flag_3._bit._bit0==1)
	btfss	(_flag_3),0
	goto	u8221
	goto	u8220
u8221:
	goto	l15167
u8220:
	line	537
	
l24701:	
;pwm_heat.c: 536: {
;pwm_heat.c: 537: flag_3._bit._bit0=0;
	bcf	(_flag_3),0
	line	538
	
l24703:	
;pwm_heat.c: 538: buff2 = ADC_Sample(0x09,0);
	clrf	(?_ADC_Sample)
	movlw	(09h)
	fcall	_ADC_Sample
	line	542
	
l15167:	
	return
	opt stack 0
GLOBAL	__end_of_Load_AD_Function
	__end_of_Load_AD_Function:
;; =============== function _Load_AD_Function ends ============

	signat	_Load_AD_Function,88
	global	_Heat_Function
psect	text1394,local,class=CODE,delta=2
global __ptext1394
__ptext1394:

;; *************** function _Heat_Function *****************
;; Defined at:
;;		line 343 in file "E:\LT\Learn_project\TM56F8152\VS-325\pwm_heat.c"
;; Parameters:    Size  Location     Type
;;		None
;; Auto vars:     Size  Location     Type
;;  target_power    4    0        unsigned long 
;;  Buff_mV         2    0        unsigned int 
;; Return value:  Size  Location     Type
;;		None               void
;; Registers used:
;;		wreg, status,2, status,0, pclath, cstack
;; Tracked objects:
;;		On entry : 0/0
;;		On exit  : 60/0
;;		Unchanged: FFF9F/0
;; Data sizes:     COMMON   BANK0   BANK3   BANK1   BANK2
;;      Params:         0       0       0       0       0
;;      Locals:         0       0       0       0       0
;;      Temps:          0       0       0       0       0
;;      Totals:         0       0       0       0       0
;;Total ram usage:        0 bytes
;; Hardware stack levels used:    1
;; Hardware stack levels required when called:    5
;; This function calls:
;;		_Puff_Function
;; This function is called by:
;;		_my_main
;; This function uses a non-reentrant model
;;
psect	text1394
	file	"E:\LT\Learn_project\TM56F8152\VS-325\pwm_heat.c"
	line	343
	global	__size_of_Heat_Function
	__size_of_Heat_Function	equ	__end_of_Heat_Function-_Heat_Function
	
_Heat_Function:	
	opt	stack 1
; Regs used in _Heat_Function: [wreg+status,2+status,0+pclath+cstack]
	line	348
	
l24659:	
;pwm_heat.c: 344: unsigned int Buff_mV;
;pwm_heat.c: 345: unsigned long target_power_buff;
;pwm_heat.c: 348: Puff_Function();
	fcall	_Puff_Function
	line	479
	
l15153:	
	return
	opt stack 0
GLOBAL	__end_of_Heat_Function
	__end_of_Heat_Function:
;; =============== function _Heat_Function ends ============

	signat	_Heat_Function,88
	global	_switch_drv
psect	text1395,local,class=CODE,delta=2
global __ptext1395
__ptext1395:

;; *************** function _switch_drv *****************
;; Defined at:
;;		line 210 in file "E:\LT\Learn_project\TM56F8152\VS-325\key.c"
;; Parameters:    Size  Location     Type
;;		None
;; Auto vars:     Size  Location     Type
;;  key_temp        1   17[BANK0 ] unsigned char 
;; Return value:  Size  Location     Type
;;		None               void
;; Registers used:
;;		wreg, status,2, status,0, pclath, cstack
;; Tracked objects:
;;		On entry : 60/0
;;		On exit  : 60/0
;;		Unchanged: FFF9F/0
;; Data sizes:     COMMON   BANK0   BANK3   BANK1   BANK2
;;      Params:         0       0       0       0       0
;;      Locals:         0       1       0       0       0
;;      Temps:          0       0       0       0       0
;;      Totals:         0       1       0       0       0
;;Total ram usage:        1 bytes
;; Hardware stack levels used:    1
;; Hardware stack levels required when called:    5
;; This function calls:
;;		_switch_read
;;		_UI_Index_Set
;; This function is called by:
;;		_my_main
;; This function uses a non-reentrant model
;;
psect	text1395
	file	"E:\LT\Learn_project\TM56F8152\VS-325\key.c"
	line	210
	global	__size_of_switch_drv
	__size_of_switch_drv	equ	__end_of_switch_drv-_switch_drv
	
_switch_drv:	
	opt	stack 1
; Regs used in _switch_drv: [wreg+status,2+status,0+pclath+cstack]
	line	214
	
l24589:	
;key.c: 211: static unsigned char ScanCnt = 0;
;key.c: 212: unsigned char key_temp;
;key.c: 214: key_temp = switch_read();
	fcall	_switch_read
	movwf	(switch_drv@key_temp)
	line	215
	
l24591:	
;key.c: 215: if(last_switch != key_temp)
	movf	(_last_switch),w
	xorwf	(switch_drv@key_temp),w
	skipnz
	goto	u7901
	goto	u7900
u7901:
	goto	l24657
u7900:
	line	217
	
l24593:	
;key.c: 216: {
;key.c: 217: ScanCnt++;
	incf	(switch_drv@ScanCnt),f
	line	218
	
l24595:	
;key.c: 218: if(ScanCnt >= 3)
	movlw	(03h)
	subwf	(switch_drv@ScanCnt),w
	skipc
	goto	u7911
	goto	u7910
u7911:
	goto	l11778
u7910:
	line	220
	
l24597:	
;key.c: 219: {
;key.c: 220: if(last_switch != 1 && key_temp == 1)
	decf	(_last_switch),w
	skipnz
	goto	u7921
	goto	u7920
u7921:
	goto	l24603
u7920:
	
l24599:	
	decf	(switch_drv@key_temp),w
	skipz
	goto	u7931
	goto	u7930
u7931:
	goto	l24603
u7930:
	line	222
	
l24601:	
;key.c: 221: {
;key.c: 222: flag_3._bit._bit3 = 0;
	bcf	(_flag_3),3
	line	223
;key.c: 223: flag_3._bit._bit1 = 1;
	bsf	(_flag_3),1
	line	224
;key.c: 224: flag_3._bit._bit2 = 0;
	bcf	(_flag_3),2
	line	225
;key.c: 225: }
	goto	l24615
	line	226
	
l24603:	
;key.c: 226: else if(last_switch != 2 && key_temp == 2)
	movf	(_last_switch),w
	xorlw	02h
	skipnz
	goto	u7941
	goto	u7940
u7941:
	goto	l24609
u7940:
	
l24605:	
	movf	(switch_drv@key_temp),w
	xorlw	02h
	skipz
	goto	u7951
	goto	u7950
u7951:
	goto	l24609
u7950:
	line	228
	
l24607:	
;key.c: 227: {
;key.c: 228: flag_3._bit._bit3 = 1;
	bsf	(_flag_3),3
	line	229
;key.c: 229: flag_3._bit._bit1 = 0;
	bcf	(_flag_3),1
	line	230
;key.c: 230: flag_3._bit._bit2 = 0;
	bcf	(_flag_3),2
	line	231
;key.c: 231: }
	goto	l24615
	line	232
	
l24609:	
;key.c: 232: else if(last_switch != 3 && key_temp == 3)
	movf	(_last_switch),w
	xorlw	03h
	skipnz
	goto	u7961
	goto	u7960
u7961:
	goto	l24615
u7960:
	
l24611:	
	movf	(switch_drv@key_temp),w
	xorlw	03h
	skipz
	goto	u7971
	goto	u7970
u7971:
	goto	l24615
u7970:
	line	234
	
l24613:	
;key.c: 233: {
;key.c: 234: flag_3._bit._bit3 = 0;
	bcf	(_flag_3),3
	line	235
;key.c: 235: flag_3._bit._bit1 = 0;
	bcf	(_flag_3),1
	line	236
;key.c: 236: flag_3._bit._bit2 = 1;
	bsf	(_flag_3),2
	line	239
	
l24615:	
;key.c: 237: }
;key.c: 239: ScanCnt = 0;
	clrf	(switch_drv@ScanCnt)
	line	240
	
l24617:	
;key.c: 240: last_switch = key_temp;
	movf	(switch_drv@key_temp),w
	movwf	(_last_switch)
	line	242
	
l24619:	
;key.c: 242: if((ui_index == UI_DEVICE_ON)&&(ui_step<2) || (ui_index == UI_DEVICE_OFF)&&(ui_step<2))return;
	movf	(_ui_index),w
	xorlw	0Dh
	skipz
	goto	u7981
	goto	u7980
u7981:
	goto	l24623
u7980:
	
l24621:	
	movlw	(02h)
	subwf	(_ui_step),w
	skipc
	goto	u7991
	goto	u7990
u7991:
	goto	l11778
u7990:
	
l24623:	
	movf	(_ui_index),w
	xorlw	0Eh
	skipz
	goto	u8001
	goto	u8000
u8001:
	goto	l24627
u8000:
	
l24625:	
	movlw	(02h)
	subwf	(_ui_step),w
	skipnc
	goto	u8011
	goto	u8010
u8011:
	goto	l24627
u8010:
	goto	l11778
	
l11775:	
	goto	l11778
	line	243
	
l24627:	
;key.c: 243: if(ui_index == UI_POWER_UP)return;
	decf	(_ui_index),w
	skipz
	goto	u8021
	goto	u8020
u8021:
	goto	l24631
u8020:
	goto	l11778
	line	244
	
l24631:	
;key.c: 244: if(ui_index == UI_SMOKE) return;
	movf	(_ui_index),w
	xorlw	03h
	skipz
	goto	u8031
	goto	u8030
u8031:
	goto	l11780
u8030:
	goto	l11778
	
l11780:	
	line	246
;key.c: 246: if(flag_3._bit._bit3 == 1)
	btfss	(_flag_3),3
	goto	u8041
	goto	u8040
u8041:
	goto	l24641
u8040:
	line	248
	
l24635:	
;key.c: 247: {
;key.c: 248: if(flag_3._bit._bit4 == DEVICE_OFF)
	btfsc	(_flag_3),4
	goto	u8051
	goto	u8050
u8051:
	goto	l24641
u8050:
	line	250
	
l24637:	
;key.c: 249: {
;key.c: 250: flag_3._bit._bit4 = DEVICE_ON;
	bsf	(_flag_3),4
	line	251
	
l24639:	
;key.c: 251: UI_Index_Set(UI_DEVICE_ON,(unsigned int)(1*100));
	movlw	064h
	movwf	(?_UI_Index_Set)
	clrf	(?_UI_Index_Set+1)
	movlw	(0Dh)
	fcall	_UI_Index_Set
	line	254
	
l24641:	
;key.c: 252: }
;key.c: 253: }
;key.c: 254: if(flag_3._bit._bit2 == 1)
	btfss	(_flag_3),2
	goto	u8061
	goto	u8060
u8061:
	goto	l24649
u8060:
	line	256
	
l24643:	
;key.c: 255: {
;key.c: 256: if(flag_3._bit._bit4 == DEVICE_OFF)
	btfsc	(_flag_3),4
	goto	u8071
	goto	u8070
u8071:
	goto	l24649
u8070:
	line	258
	
l24645:	
;key.c: 257: {
;key.c: 258: flag_3._bit._bit4 = DEVICE_ON;
	bsf	(_flag_3),4
	line	259
	
l24647:	
;key.c: 259: UI_Index_Set(UI_DEVICE_ON,(unsigned int)(1*100));
	movlw	064h
	movwf	(?_UI_Index_Set)
	clrf	(?_UI_Index_Set+1)
	movlw	(0Dh)
	fcall	_UI_Index_Set
	line	262
	
l24649:	
;key.c: 260: }
;key.c: 261: }
;key.c: 262: if(flag_3._bit._bit1 == 1)
	btfss	(_flag_3),1
	goto	u8081
	goto	u8080
u8081:
	goto	l11778
u8080:
	line	264
	
l24651:	
;key.c: 263: {
;key.c: 264: if(flag_3._bit._bit4 == DEVICE_ON)
	btfss	(_flag_3),4
	goto	u8091
	goto	u8090
u8091:
	goto	l11775
u8090:
	line	266
	
l24653:	
;key.c: 265: {
;key.c: 266: flag_3._bit._bit4 = DEVICE_OFF;
	bcf	(_flag_3),4
	line	267
	
l24655:	
;key.c: 267: UI_Index_Set(UI_DEVICE_OFF,(unsigned int)(1*100));
	movlw	064h
	movwf	(?_UI_Index_Set)
	clrf	(?_UI_Index_Set+1)
	movlw	(0Eh)
	fcall	_UI_Index_Set
	goto	l11778
	line	274
	
l24657:	
;key.c: 272: else
;key.c: 273: {
;key.c: 274: ScanCnt = 0;
	clrf	(switch_drv@ScanCnt)
	line	277
	
l11778:	
	return
	opt stack 0
GLOBAL	__end_of_switch_drv
	__end_of_switch_drv:
;; =============== function _switch_drv ends ============

	signat	_switch_drv,88
	global	_key_drv
psect	text1396,local,class=CODE,delta=2
global __ptext1396
__ptext1396:

;; *************** function _key_drv *****************
;; Defined at:
;;		line 149 in file "E:\LT\Learn_project\TM56F8152\VS-325\key.c"
;; Parameters:    Size  Location     Type
;;		None
;; Auto vars:     Size  Location     Type
;;  key_code        1    3[BANK0 ] unsigned char 
;; Return value:  Size  Location     Type
;;		None               void
;; Registers used:
;;		wreg, fsr0l, fsr0h, status,2, status,0, pclath, cstack
;; Tracked objects:
;;		On entry : 60/0
;;		On exit  : 60/0
;;		Unchanged: FFF9F/0
;; Data sizes:     COMMON   BANK0   BANK3   BANK1   BANK2
;;      Params:         0       0       0       0       0
;;      Locals:         0       1       0       0       0
;;      Temps:          0       0       0       0       0
;;      Totals:         0       1       0       0       0
;;Total ram usage:        1 bytes
;; Hardware stack levels used:    1
;; Hardware stack levels required when called:    5
;; This function calls:
;;		_key_set
;;		_UI_Index_Set
;; This function is called by:
;;		_my_main
;; This function uses a non-reentrant model
;;
psect	text1396
	file	"E:\LT\Learn_project\TM56F8152\VS-325\key.c"
	line	149
	global	__size_of_key_drv
	__size_of_key_drv	equ	__end_of_key_drv-_key_drv
	
_key_drv:	
	opt	stack 1
; Regs used in _key_drv: [wreg-fsr0h+status,2+status,0+pclath+cstack]
	line	150
	
l24549:	
;key.c: 150: unsigned char key_code = key_set();
	fcall	_key_set
	movwf	(key_drv@key_code)
	line	152
	
l24551:	
;key.c: 152: if((ui_index == UI_DEVICE_ON)&&(ui_step<2) || (ui_index == UI_DEVICE_OFF)&&(ui_step<2))return;
	movf	(_ui_index),w
	xorlw	0Dh
	skipz
	goto	u7781
	goto	u7780
u7781:
	goto	l24555
u7780:
	
l24553:	
	movlw	(02h)
	subwf	(_ui_step),w
	skipc
	goto	u7791
	goto	u7790
u7791:
	goto	l11743
u7790:
	
l24555:	
	movf	(_ui_index),w
	xorlw	0Eh
	skipz
	goto	u7801
	goto	u7800
u7801:
	goto	l24559
u7800:
	
l24557:	
	movlw	(02h)
	subwf	(_ui_step),w
	skipnc
	goto	u7811
	goto	u7810
u7811:
	goto	l24559
u7810:
	goto	l11743
	line	153
	
l24559:	
;key.c: 153: if(ui_index == UI_POWER_UP)return;
	decf	(_ui_index),w
	skipz
	goto	u7821
	goto	u7820
u7821:
	goto	l24563
u7820:
	goto	l11743
	line	154
	
l24563:	
;key.c: 154: if(ui_index == UI_SMOKE) return;
	movf	(_ui_index),w
	xorlw	03h
	skipz
	goto	u7831
	goto	u7830
u7831:
	goto	l24567
u7830:
	goto	l11743
	line	156
	
l24567:	
;key.c: 156: if(key_code == 1)
	decf	(key_drv@key_code),w
	skipz
	goto	u7841
	goto	u7840
u7841:
	goto	l24583
u7840:
	line	158
	
l24569:	
;key.c: 157: {
;key.c: 158: if(flag_3._bit._bit4==DEVICE_ON)
	btfss	(_flag_3),4
	goto	u7851
	goto	u7850
u7851:
	goto	l11743
u7850:
	line	160
	
l24571:	
;key.c: 159: {
;key.c: 160: if(ui_index == UI_MAIN)
	movf	(_ui_index),w
	xorlw	02h
	skipz
	goto	u7861
	goto	u7860
u7861:
	goto	l24581
u7860:
	line	162
	
l24573:	
;key.c: 161: {
;key.c: 162: out_mode++;
	incf	(_out_mode),f	;volatile
	line	163
	
l24575:	
;key.c: 163: if(out_mode>=2)out_mode = 0;
	movlw	(02h)
	subwf	(_out_mode),w	;volatile
	skipc
	goto	u7871
	goto	u7870
u7871:
	goto	l24579
u7870:
	
l24577:	
	clrf	(_out_mode)	;volatile
	line	164
	
l24579:	
;key.c: 164: UI_Index_Set(UI_MAIN,(unsigned int)(3*100));
	movlw	low(012Ch)
	movwf	(?_UI_Index_Set)
	movlw	high(012Ch)
	movwf	((?_UI_Index_Set))+1
	movlw	(02h)
	fcall	_UI_Index_Set
	line	165
;key.c: 165: }
	goto	l11743
	line	168
	
l24581:	
;key.c: 166: else
;key.c: 167: {
;key.c: 168: UI_Index_Set(UI_MAIN,(unsigned int)(2*100));
	movlw	0C8h
	movwf	(?_UI_Index_Set)
	clrf	(?_UI_Index_Set+1)
	movlw	(02h)
	fcall	_UI_Index_Set
	goto	l11743
	line	172
	
l24583:	
;key.c: 172: else if(key_code == 2)
	movf	(key_drv@key_code),w
	xorlw	02h
	skipz
	goto	u7881
	goto	u7880
u7881:
	goto	l11743
u7880:
	line	174
	
l24585:	
;key.c: 173: {
;key.c: 174: if(flag_3._bit._bit4==DEVICE_ON)
	btfss	(_flag_3),4
	goto	u7891
	goto	u7890
u7891:
	goto	l11743
u7890:
	line	176
	
l24587:	
;key.c: 175: {
;key.c: 176: smoke_test_flag = !smoke_test_flag;
	movf	(_smoke_test_flag)
	movlw	0
	skipnz
	movlw	1
	movwf	(_smoke_test_flag)
	line	179
	
l11743:	
	return
	opt stack 0
GLOBAL	__end_of_key_drv
	__end_of_key_drv:
;; =============== function _key_drv ends ============

	signat	_key_drv,88
	global	_Ram_Init
psect	text1397,local,class=CODE,delta=2
global __ptext1397
__ptext1397:

;; *************** function _Ram_Init *****************
;; Defined at:
;;		line 118 in file "E:\LT\Learn_project\TM56F8152\VS-325\function.c"
;; Parameters:    Size  Location     Type
;;		None
;; Auto vars:     Size  Location     Type
;;		None
;; Return value:  Size  Location     Type
;;		None               void
;; Registers used:
;;		wreg, status,2, status,0, pclath, cstack
;; Tracked objects:
;;		On entry : 60/20
;;		On exit  : 60/0
;;		Unchanged: FFF9F/0
;; Data sizes:     COMMON   BANK0   BANK3   BANK1   BANK2
;;      Params:         0       0       0       0       0
;;      Locals:         0       0       0       0       0
;;      Temps:          0       0       0       0       0
;;      Totals:         0       0       0       0       0
;;Total ram usage:        0 bytes
;; Hardware stack levels used:    1
;; Hardware stack levels required when called:    5
;; This function calls:
;;		_PWM_ALL_Off
;;		_Goto_Short_Set
;;		_switch_read
;; This function is called by:
;;		_my_main
;; This function uses a non-reentrant model
;;
psect	text1397
	file	"E:\LT\Learn_project\TM56F8152\VS-325\function.c"
	line	118
	global	__size_of_Ram_Init
	__size_of_Ram_Init	equ	__end_of_Ram_Init-_Ram_Init
	
_Ram_Init:	
	opt	stack 1
; Regs used in _Ram_Init: [wreg+status,2+status,0+pclath+cstack]
	line	119
	
l24523:	
;function.c: 119: flag_1.all8bit = 0;
	bcf	status, 5	;RP0=0, select bank0
	clrf	(_flag_1)
	line	120
;function.c: 120: flag_2.all8bit = 0;
	clrf	(_flag_2)
	line	121
;function.c: 121: flag_3.all8bit = 0;
	clrf	(_flag_3)
	line	123
	
l24525:	
;function.c: 123: sleeptime=200;
	movlw	0C8h
	bsf	status, 5	;RP0=1, select bank1
	movwf	(_sleeptime)^080h
	clrf	(_sleeptime+1)^080h
	line	124
	
l24527:	
;function.c: 124: PWM_ALL_Off();
	fcall	_PWM_ALL_Off
	line	125
	
l24529:	
;function.c: 125: flag_1._bit._bit2=0;
	bcf	(_flag_1),2
	line	126
	
l24531:	
;function.c: 126: HeatStep=HEAT_STEP_OFF;
	clrf	(_HeatStep)
	line	129
	
l24533:	
;function.c: 129: if(FlagSmoke==0x55AA)
	bsf	status, 5	;RP0=1, select bank1
		movf	(_FlagSmoke+1)^080h,w	;volatile
	xorlw	85
	movlw	170
	skipnz
	xorwf	(_FlagSmoke)^080h,w	;volatile

	skipz
	goto	u7761
	goto	u7760
u7761:
	goto	l24539
u7760:
	line	131
	
l24535:	
;function.c: 130: {
;function.c: 131: FlagSmoke=0xAA55;
	movlw	low(0AA55h)
	movwf	(_FlagSmoke)^080h	;volatile
	movlw	high(0AA55h)
	movwf	((_FlagSmoke)^080h)+1	;volatile
	line	133
	
l24537:	
;function.c: 133: Goto_Short_Set();
	fcall	_Goto_Short_Set
	line	134
;function.c: 134: }
	goto	l10086
	line	138
	
l24539:	
;function.c: 135: else
;function.c: 136: {
;function.c: 138: work_mode = 0;
	bcf	status, 5	;RP0=0, select bank0
	clrf	(_work_mode)
	line	139
;function.c: 139: out_mode = 0;
	clrf	(_out_mode)	;volatile
	line	141
	
l24541:	
;function.c: 141: flag_3._bit._bit7=0;
	bcf	(_flag_3),7
	line	144
	
l24543:	
;function.c: 144: last_switch = switch_read();
	fcall	_switch_read
	movwf	(_last_switch)
	line	145
	
l24545:	
;function.c: 145: if(last_switch == 1)
	decf	(_last_switch),w
	skipz
	goto	u7771
	goto	u7770
u7771:
	goto	l10084
u7770:
	line	147
	
l24547:	
;function.c: 146: {
;function.c: 147: flag_3._bit._bit4=DEVICE_OFF;
	bcf	(_flag_3),4
	line	148
;function.c: 148: }
	goto	l10086
	line	149
	
l10084:	
	line	151
;function.c: 149: else
;function.c: 150: {
;function.c: 151: flag_3._bit._bit4=DEVICE_ON;
	bsf	(_flag_3),4
	line	154
	
l10086:	
	return
	opt stack 0
GLOBAL	__end_of_Ram_Init
	__end_of_Ram_Init:
;; =============== function _Ram_Init ends ============

	signat	_Ram_Init,88
	global	_charge_mng
psect	text1398,local,class=CODE,delta=2
global __ptext1398
__ptext1398:

;; *************** function _charge_mng *****************
;; Defined at:
;;		line 44 in file "E:\LT\Learn_project\TM56F8152\VS-325\charge.c"
;; Parameters:    Size  Location     Type
;;		None
;; Auto vars:     Size  Location     Type
;;  i               1   14[BANK0 ] unsigned char 
;; Return value:  Size  Location     Type
;;		None               void
;; Registers used:
;;		wreg, status,2, status,0, pclath, cstack
;; Tracked objects:
;;		On entry : 60/0
;;		On exit  : 60/0
;;		Unchanged: FFF9F/0
;; Data sizes:     COMMON   BANK0   BANK3   BANK1   BANK2
;;      Params:         0       0       0       0       0
;;      Locals:         0       1       0       0       0
;;      Temps:          0       0       0       0       0
;;      Totals:         0       1       0       0       0
;;Total ram usage:        1 bytes
;; Hardware stack levels used:    1
;; Hardware stack levels required when called:    5
;; This function calls:
;;		_charge_in_detect
;;		_UI_Index_Set
;; This function is called by:
;;		_my_main
;; This function uses a non-reentrant model
;;
psect	text1398
	file	"E:\LT\Learn_project\TM56F8152\VS-325\charge.c"
	line	44
	global	__size_of_charge_mng
	__size_of_charge_mng	equ	__end_of_charge_mng-_charge_mng
	
_charge_mng:	
	opt	stack 1
; Regs used in _charge_mng: [wreg+status,2+status,0+pclath+cstack]
	line	50
	
l24439:	
;charge.c: 45: unsigned char i;
;charge.c: 46: static unsigned int fullcnt = 0;
;charge.c: 47: static unsigned int full_dis_cnt = 0;
;charge.c: 50: charge_in_detect();
	fcall	_charge_in_detect
	line	52
	
l24441:	
;charge.c: 52: if(ui_index == UI_POWER_UP) return;
	decf	(_ui_index),w
	skipz
	goto	u7561
	goto	u7560
u7561:
	goto	l6520
u7560:
	goto	l6521
	
l24443:	
	goto	l6521
	
l6520:	
	line	55
;charge.c: 55: if(flag_2._bit._bit0)
	btfss	(_flag_2),0
	goto	u7571
	goto	u7570
u7571:
	goto	l6522
u7570:
	line	57
	
l24445:	
;charge.c: 56: {
;charge.c: 57: if(flag_2._bit._bit1 == 0)
	btfsc	(_flag_2),1
	goto	u7581
	goto	u7580
u7581:
	goto	l24469
u7580:
	line	59
	
l24447:	
;charge.c: 58: {
;charge.c: 59: flag_2._bit._bit1 = 1;
	bsf	(_flag_2),1
	line	61
	
l24449:	
;charge.c: 61: if(ui_index == UI_POWER_UP) return;
	decf	(_ui_index),w
	skipz
	goto	u7591
	goto	u7590
u7591:
	goto	l24453
u7590:
	goto	l6521
	line	63
	
l24453:	
;charge.c: 63: UI_Index_Set(UI_CHARGER_IN,(unsigned int)(3*100));
	movlw	low(012Ch)
	movwf	(?_UI_Index_Set)
	movlw	high(012Ch)
	movwf	((?_UI_Index_Set))+1
	movlw	(06h)
	fcall	_UI_Index_Set
	line	65
	
l24455:	
;charge.c: 65: Dis_Charge_Step = 0;
	clrf	(_Dis_Charge_Step)
	line	66
	
l24457:	
;charge.c: 66: fullcnt = 0;
	clrf	(charge_mng@fullcnt)
	clrf	(charge_mng@fullcnt+1)
	goto	l24469
	line	69
	
l6522:	
	line	71
;charge.c: 69: else
;charge.c: 70: {
;charge.c: 71: if(flag_2._bit._bit1 == 1)
	btfss	(_flag_2),1
	goto	u7601
	goto	u7600
u7601:
	goto	l24457
u7600:
	line	73
	
l24459:	
;charge.c: 72: {
;charge.c: 73: flag_2._bit._bit1 = 0;
	bcf	(_flag_2),1
	line	74
;charge.c: 74: if(flag_3._bit._bit4 == DEVICE_ON)
	btfss	(_flag_3),4
	goto	u7611
	goto	u7610
u7611:
	goto	l24463
u7610:
	line	76
	
l24461:	
;charge.c: 75: {
;charge.c: 76: UI_Index_Set(UI_MAIN, (unsigned int)(3*100));
	movlw	low(012Ch)
	movwf	(?_UI_Index_Set)
	movlw	high(012Ch)
	movwf	((?_UI_Index_Set))+1
	movlw	(02h)
	fcall	_UI_Index_Set
	line	77
;charge.c: 77: }
	goto	l24455
	line	80
	
l24463:	
;charge.c: 78: else
;charge.c: 79: {
;charge.c: 80: UI_Index_Set(UI_OFF,(unsigned int)(0*100));
	clrf	(?_UI_Index_Set)
	clrf	(?_UI_Index_Set+1)
	movlw	(0)
	fcall	_UI_Index_Set
	goto	l24455
	line	88
	
l24469:	
;charge.c: 85: }
;charge.c: 88: if(flag_2._bit._bit1)
	btfss	(_flag_2),1
	goto	u7621
	goto	u7620
u7621:
	goto	l24491
u7620:
	line	90
	
l24471:	
;charge.c: 89: {
;charge.c: 90: i=0;
	clrf	(charge_mng@i)
	line	92
	
l24473:	
;charge.c: 92: if(bat_volt>(unsigned int)(4.150*1000))
	movlw	high(01037h)
	subwf	(_bat_volt+1),w	;volatile
	movlw	low(01037h)
	skipnz
	subwf	(_bat_volt),w	;volatile
	skipc
	goto	u7631
	goto	u7630
u7631:
	goto	l24477
u7630:
	line	94
	
l24475:	
;charge.c: 93: {
;charge.c: 94: i=1;
	clrf	(charge_mng@i)
	incf	(charge_mng@i),f
	line	97
	
l24477:	
;charge.c: 95: }
;charge.c: 97: if(i)
	movf	(charge_mng@i),w
	skipz
	goto	u7640
	goto	l24485
u7640:
	line	99
	
l24479:	
;charge.c: 98: {
;charge.c: 99: if(fullcnt<6000)fullcnt++;
	movlw	high(01770h)
	subwf	(charge_mng@fullcnt+1),w
	movlw	low(01770h)
	skipnz
	subwf	(charge_mng@fullcnt),w
	skipnc
	goto	u7651
	goto	u7650
u7651:
	goto	l6532
u7650:
	
l24481:	
	incf	(charge_mng@fullcnt),f
	skipnz
	incf	(charge_mng@fullcnt+1),f
	goto	l24491
	line	100
	
l6532:	
	line	102
;charge.c: 100: else
;charge.c: 101: {
;charge.c: 102: if(flag_2._bit._bit3==0)
	btfsc	(_flag_2),3
	goto	u7661
	goto	u7660
u7661:
	goto	l6535
u7660:
	line	104
	
l24483:	
;charge.c: 103: {
;charge.c: 104: flag_2._bit._bit3=1;
	bsf	(_flag_2),3
	goto	l24491
	line	110
	
l24485:	
;charge.c: 108: else
;charge.c: 109: {
;charge.c: 110: if(fullcnt>100)
	movlw	high(065h)
	subwf	(charge_mng@fullcnt+1),w
	movlw	low(065h)
	skipnz
	subwf	(charge_mng@fullcnt),w
	skipc
	goto	u7671
	goto	u7670
u7671:
	goto	l24489
u7670:
	line	111
	
l24487:	
;charge.c: 111: fullcnt-=100;
	movlw	low(064h)
	subwf	(charge_mng@fullcnt),f
	movlw	high(064h)
	skipc
	decf	(charge_mng@fullcnt+1),f
	subwf	(charge_mng@fullcnt+1),f
	goto	l24491
	line	113
	
l24489:	
;charge.c: 112: else
;charge.c: 113: fullcnt=0;
	clrf	(charge_mng@fullcnt)
	clrf	(charge_mng@fullcnt+1)
	goto	l24491
	line	115
	
l6535:	
	line	118
	
l24491:	
;charge.c: 115: }
;charge.c: 116: }
;charge.c: 118: if(flag_2._bit._bit1)
	btfss	(_flag_2),1
	goto	u7681
	goto	u7680
u7681:
	goto	l6521
u7680:
	line	120
	
l24493:	
;charge.c: 119: {
;charge.c: 120: if(Dis_Charge_Step==0)
	movf	(_Dis_Charge_Step),f
	skipz
	goto	u7691
	goto	u7690
u7691:
	goto	l24507
u7690:
	line	122
	
l24495:	
;charge.c: 121: {
;charge.c: 122: Dis_Charge_Step++;
	incf	(_Dis_Charge_Step),f
	line	123
	
l24497:	
;charge.c: 123: flag_2._bit._bit3=0;
	bcf	(_flag_2),3
	line	124
	
l24499:	
;charge.c: 124: fullcnt=0;
	clrf	(charge_mng@fullcnt)
	clrf	(charge_mng@fullcnt+1)
	line	125
	
l24501:	
;charge.c: 125: full_dis_cnt=42000;
	movlw	low(0A410h)
	movwf	(charge_mng@full_dis_cnt)
	movlw	high(0A410h)
	movwf	((charge_mng@full_dis_cnt))+1
	line	126
	
l24503:	
;charge.c: 126: if(BAT_Level==100)
	movf	(_BAT_Level),w	;volatile
	xorlw	064h
	skipz
	goto	u7701
	goto	u7700
u7701:
	goto	l6521
u7700:
	line	128
	
l24505:	
;charge.c: 127: {
;charge.c: 128: full_dis_cnt=330;
	movlw	low(014Ah)
	movwf	(charge_mng@full_dis_cnt)
	movlw	high(014Ah)
	movwf	((charge_mng@full_dis_cnt))+1
	line	129
;charge.c: 129: Dis_Charge_Step=2;
	movlw	(02h)
	movwf	(_Dis_Charge_Step)
	goto	l6521
	line	132
	
l24507:	
;charge.c: 132: else if(Dis_Charge_Step==1)
	decf	(_Dis_Charge_Step),w
	skipz
	goto	u7711
	goto	u7710
u7711:
	goto	l24513
u7710:
	line	134
	
l24509:	
;charge.c: 133: {
;charge.c: 134: if(BAT_Level==100)
	movf	(_BAT_Level),w	;volatile
	xorlw	064h
	skipz
	goto	u7721
	goto	u7720
u7721:
	goto	l6521
u7720:
	goto	l24505
	line	140
	
l24513:	
;charge.c: 140: else if(Dis_Charge_Step==2)
	movf	(_Dis_Charge_Step),w
	xorlw	02h
	skipz
	goto	u7731
	goto	u7730
u7731:
	goto	l24443
u7730:
	line	142
	
l24515:	
;charge.c: 141: {
;charge.c: 142: if(full_dis_cnt)full_dis_cnt--;
	movf	(charge_mng@full_dis_cnt+1),w
	iorwf	(charge_mng@full_dis_cnt),w
	skipnz
	goto	u7741
	goto	u7740
u7741:
	goto	l24519
u7740:
	
l24517:	
	movlw	low(01h)
	subwf	(charge_mng@full_dis_cnt),f
	movlw	high(01h)
	skipc
	decf	(charge_mng@full_dis_cnt+1),f
	subwf	(charge_mng@full_dis_cnt+1),f
	line	143
	
l24519:	
;charge.c: 143: if(full_dis_cnt==0)
	movf	((charge_mng@full_dis_cnt+1)),w
	iorwf	((charge_mng@full_dis_cnt)),w
	skipz
	goto	u7751
	goto	u7750
u7751:
	goto	l6521
u7750:
	line	145
	
l24521:	
;charge.c: 144: {
;charge.c: 145: Dis_Charge_Step=3;
	movlw	(03h)
	movwf	(_Dis_Charge_Step)
	line	149
	
l6521:	
	return
	opt stack 0
GLOBAL	__end_of_charge_mng
	__end_of_charge_mng:
;; =============== function _charge_mng ends ============

	signat	_charge_mng,88
	global	_cal_bat_lev
psect	text1399,local,class=CODE,delta=2
global __ptext1399
__ptext1399:

;; *************** function _cal_bat_lev *****************
;; Defined at:
;;		line 134 in file "E:\LT\Learn_project\TM56F8152\VS-325\bat_management.c"
;; Parameters:    Size  Location     Type
;;		None
;; Auto vars:     Size  Location     Type
;;  bat_chk_volt    4    0[BANK3 ] unsigned long 
;;  temp            2    5[BANK3 ] unsigned int 
;;  i               1    4[BANK3 ] unsigned char 
;; Return value:  Size  Location     Type
;;		None               void
;; Registers used:
;;		wreg, fsr0l, fsr0h, status,2, status,0, btemp+1, pclath, cstack
;; Tracked objects:
;;		On entry : 60/0
;;		On exit  : 0/0
;;		Unchanged: FFF9F/0
;; Data sizes:     COMMON   BANK0   BANK3   BANK1   BANK2
;;      Params:         0       0       0       0       0
;;      Locals:         0       0       7       0       0
;;      Temps:          0       0       0       0       0
;;      Totals:         0       0       7       0       0
;;Total ram usage:        7 bytes
;; Hardware stack levels used:    1
;; Hardware stack levels required when called:    5
;; This function calls:
;;		_ADC_Sample
;;		_cal_out_bat_volt
;;		_get_cur_bat_lev
;; This function is called by:
;;		_my_main
;; This function uses a non-reentrant model
;;
psect	text1399
	file	"E:\LT\Learn_project\TM56F8152\VS-325\bat_management.c"
	line	134
	global	__size_of_cal_bat_lev
	__size_of_cal_bat_lev	equ	__end_of_cal_bat_lev-_cal_bat_lev
	
_cal_bat_lev:	
	opt	stack 1
; Regs used in _cal_bat_lev: [wreg-fsr0h+status,2+status,0+btemp+1+pclath+cstack]
	line	144
	
l24349:	
;bat_management.c: 135: static unsigned char bat_chk_deb = 0;
;bat_management.c: 136: static unsigned int sum_adc_bat;
;bat_management.c: 137: static unsigned int max_adc_bat;
;bat_management.c: 138: static unsigned int min_adc_bat;
;bat_management.c: 139: static unsigned int bat_timecnt = 0;
;bat_management.c: 140: unsigned int temp;
;bat_management.c: 141: unsigned long bat_chk_volt;
;bat_management.c: 142: unsigned char i;
;bat_management.c: 144: if(HeatStep == HEAT_STEP_PWM) return;
	movf	(_HeatStep),w
	xorlw	06h
	skipz
	goto	u7371
	goto	u7370
u7371:
	goto	l24353
u7370:
	goto	l4872
	
l24351:	
	goto	l4872
	line	147
	
l24353:	
;bat_management.c: 147: temp = ADC_Sample(0x0E,1);
	clrf	(?_ADC_Sample)
	incf	(?_ADC_Sample),f
	movlw	(0Eh)
	fcall	_ADC_Sample
	movf	(1+(?_ADC_Sample)),w
	bsf	status, 5	;RP0=1, select bank3
	bsf	status, 6	;RP1=1, select bank3
	movwf	(cal_bat_lev@temp+1)^0180h
	bcf	status, 5	;RP0=0, select bank0
	bcf	status, 6	;RP1=0, select bank0
	movf	(0+(?_ADC_Sample)),w
	bsf	status, 5	;RP0=1, select bank3
	bsf	status, 6	;RP1=1, select bank3
	movwf	(cal_bat_lev@temp)^0180h
	line	148
	
l24355:	
;bat_management.c: 148: if(bat_chk_deb)
	bcf	status, 5	;RP0=0, select bank0
	bcf	status, 6	;RP1=0, select bank0
	movf	(cal_bat_lev@bat_chk_deb),w
	skipz
	goto	u7380
	goto	l24435
u7380:
	line	150
	
l24357:	
;bat_management.c: 149: {
;bat_management.c: 150: if(max_adc_bat<temp) max_adc_bat = temp;
	bsf	status, 5	;RP0=1, select bank3
	bsf	status, 6	;RP1=1, select bank3
	movf	(cal_bat_lev@temp+1)^0180h,w
	bcf	status, 5	;RP0=0, select bank0
	bcf	status, 6	;RP1=0, select bank0
	subwf	(cal_bat_lev@max_adc_bat+1),w
	skipz
	goto	u7395
	bsf	status, 5	;RP0=1, select bank3
	bsf	status, 6	;RP1=1, select bank3
	movf	(cal_bat_lev@temp)^0180h,w
	bcf	status, 5	;RP0=0, select bank0
	bcf	status, 6	;RP1=0, select bank0
	subwf	(cal_bat_lev@max_adc_bat),w
u7395:
	skipnc
	goto	u7391
	goto	u7390
u7391:
	goto	l4874
u7390:
	
l24359:	
	bsf	status, 5	;RP0=1, select bank3
	bsf	status, 6	;RP1=1, select bank3
	movf	(cal_bat_lev@temp+1)^0180h,w
	bcf	status, 5	;RP0=0, select bank0
	bcf	status, 6	;RP1=0, select bank0
	movwf	(cal_bat_lev@max_adc_bat+1)
	bsf	status, 5	;RP0=1, select bank3
	bsf	status, 6	;RP1=1, select bank3
	movf	(cal_bat_lev@temp)^0180h,w
	bcf	status, 5	;RP0=0, select bank0
	bcf	status, 6	;RP1=0, select bank0
	movwf	(cal_bat_lev@max_adc_bat)
	
l4874:	
	line	151
;bat_management.c: 151: if(min_adc_bat>temp) min_adc_bat = temp;
	movf	(cal_bat_lev@min_adc_bat+1),w
	bsf	status, 5	;RP0=1, select bank3
	bsf	status, 6	;RP1=1, select bank3
	subwf	(cal_bat_lev@temp+1)^0180h,w
	skipz
	goto	u7405
	bcf	status, 5	;RP0=0, select bank0
	bcf	status, 6	;RP1=0, select bank0
	movf	(cal_bat_lev@min_adc_bat),w
	bsf	status, 5	;RP0=1, select bank3
	bsf	status, 6	;RP1=1, select bank3
	subwf	(cal_bat_lev@temp)^0180h,w
u7405:
	skipnc
	goto	u7401
	goto	u7400
u7401:
	goto	l4875
u7400:
	
l24361:	
	movf	(cal_bat_lev@temp+1)^0180h,w
	bcf	status, 5	;RP0=0, select bank0
	bcf	status, 6	;RP1=0, select bank0
	movwf	(cal_bat_lev@min_adc_bat+1)
	bsf	status, 5	;RP0=1, select bank3
	bsf	status, 6	;RP1=1, select bank3
	movf	(cal_bat_lev@temp)^0180h,w
	bcf	status, 5	;RP0=0, select bank0
	bcf	status, 6	;RP1=0, select bank0
	movwf	(cal_bat_lev@min_adc_bat)
	
l4875:	
	line	152
;bat_management.c: 152: sum_adc_bat += temp;
	bsf	status, 5	;RP0=1, select bank3
	bsf	status, 6	;RP1=1, select bank3
	movf	(cal_bat_lev@temp)^0180h,w
	bcf	status, 6	;RP1=0, select bank1
	addwf	(cal_bat_lev@sum_adc_bat)^080h,f
	skipnc
	incf	(cal_bat_lev@sum_adc_bat+1)^080h,f
	bsf	status, 6	;RP1=1, select bank3
	movf	(cal_bat_lev@temp+1)^0180h,w
	bcf	status, 6	;RP1=0, select bank1
	addwf	(cal_bat_lev@sum_adc_bat+1)^080h,f
	line	153
	
l24363:	
;bat_management.c: 153: bat_chk_deb++;
	bcf	status, 5	;RP0=0, select bank0
	incf	(cal_bat_lev@bat_chk_deb),f
	line	154
	
l24365:	
;bat_management.c: 154: if(bat_chk_deb>=10)
	movlw	(0Ah)
	subwf	(cal_bat_lev@bat_chk_deb),w
	skipc
	goto	u7411
	goto	u7410
u7411:
	goto	l4872
u7410:
	line	156
	
l24367:	
;bat_management.c: 155: {
;bat_management.c: 156: bat_chk_deb = 0;
	clrf	(cal_bat_lev@bat_chk_deb)
	line	157
	
l24369:	
;bat_management.c: 157: sum_adc_bat -= max_adc_bat;
	movf	(cal_bat_lev@max_adc_bat),w
	bsf	status, 5	;RP0=1, select bank1
	subwf	(cal_bat_lev@sum_adc_bat)^080h,f
	bcf	status, 5	;RP0=0, select bank0
	movf	(cal_bat_lev@max_adc_bat+1),w
	bsf	status, 5	;RP0=1, select bank1
	skipc
	decf	(cal_bat_lev@sum_adc_bat+1)^080h,f
	subwf	(cal_bat_lev@sum_adc_bat+1)^080h,f
	line	158
	
l24371:	
;bat_management.c: 158: sum_adc_bat -= min_adc_bat;
	bcf	status, 5	;RP0=0, select bank0
	movf	(cal_bat_lev@min_adc_bat),w
	bsf	status, 5	;RP0=1, select bank1
	subwf	(cal_bat_lev@sum_adc_bat)^080h,f
	bcf	status, 5	;RP0=0, select bank0
	movf	(cal_bat_lev@min_adc_bat+1),w
	bsf	status, 5	;RP0=1, select bank1
	skipc
	decf	(cal_bat_lev@sum_adc_bat+1)^080h,f
	subwf	(cal_bat_lev@sum_adc_bat+1)^080h,f
	line	159
	
l24373:	
;bat_management.c: 159: sum_adc_bat >>= 3;
	clrc
	rrf	(cal_bat_lev@sum_adc_bat+1)^080h,f
	rrf	(cal_bat_lev@sum_adc_bat)^080h,f
	clrc
	rrf	(cal_bat_lev@sum_adc_bat+1)^080h,f
	rrf	(cal_bat_lev@sum_adc_bat)^080h,f
	clrc
	rrf	(cal_bat_lev@sum_adc_bat+1)^080h,f
	rrf	(cal_bat_lev@sum_adc_bat)^080h,f
	line	160
	
l24375:	
;bat_management.c: 160: bat_volt = cal_out_bat_volt(sum_adc_bat);
	movf	(cal_bat_lev@sum_adc_bat+1)^080h,w
	bcf	status, 5	;RP0=0, select bank0
	movwf	(?_cal_out_bat_volt+1)
	bsf	status, 5	;RP0=1, select bank1
	movf	(cal_bat_lev@sum_adc_bat)^080h,w
	bcf	status, 5	;RP0=0, select bank0
	movwf	(?_cal_out_bat_volt)
	fcall	_cal_out_bat_volt
	movf	(1+(?_cal_out_bat_volt)),w
	movwf	(_bat_volt+1)	;volatile
	movf	(0+(?_cal_out_bat_volt)),w
	movwf	(_bat_volt)	;volatile
	line	163
	
l24377:	
;bat_management.c: 163: if(flag_2._bit._bit0)
	btfss	(_flag_2),0
	goto	u7421
	goto	u7420
u7421:
	goto	l24417
u7420:
	line	166
	
l24379:	
;bat_management.c: 164: {
;bat_management.c: 166: bat_chk_volt = bat_volt - 110;
	movf	(_bat_volt),w	;volatile
	addlw	low(0FF92h)
	bsf	status, 5	;RP0=1, select bank3
	bsf	status, 6	;RP1=1, select bank3
	movwf	(cal_bat_lev@bat_chk_volt)^0180h
	bcf	status, 5	;RP0=0, select bank0
	bcf	status, 6	;RP1=0, select bank0
	movf	(_bat_volt+1),w	;volatile
	skipnc
	addlw	1
	addlw	high(0FF92h)
	bsf	status, 5	;RP0=1, select bank3
	bsf	status, 6	;RP1=1, select bank3
	movwf	1+(cal_bat_lev@bat_chk_volt)^0180h
	clrf	2+(cal_bat_lev@bat_chk_volt)^0180h
	clrf	3+(cal_bat_lev@bat_chk_volt)^0180h
	line	167
	
l24381:	
;bat_management.c: 167: i = get_cur_bat_lev(bat_chk_volt);
	movf	(cal_bat_lev@bat_chk_volt+1)^0180h,w
	bcf	status, 5	;RP0=0, select bank0
	bcf	status, 6	;RP1=0, select bank0
	movwf	(?_get_cur_bat_lev+1)
	bsf	status, 5	;RP0=1, select bank3
	bsf	status, 6	;RP1=1, select bank3
	movf	(cal_bat_lev@bat_chk_volt)^0180h,w
	bcf	status, 5	;RP0=0, select bank0
	bcf	status, 6	;RP1=0, select bank0
	movwf	(?_get_cur_bat_lev)
	fcall	_get_cur_bat_lev
	bsf	status, 5	;RP0=1, select bank3
	bsf	status, 6	;RP1=1, select bank3
	movwf	(cal_bat_lev@i)^0180h
	line	169
	
l24383:	
;bat_management.c: 169: if(charge_ad < 100)
	movlw	high(064h)
	bcf	status, 5	;RP0=0, select bank0
	bcf	status, 6	;RP1=0, select bank0
	subwf	(_charge_ad+1),w
	movlw	low(064h)
	skipnz
	subwf	(_charge_ad),w
	skipnc
	goto	u7431
	goto	u7430
u7431:
	goto	l24397
u7430:
	line	171
	
l24385:	
;bat_management.c: 170: {
;bat_management.c: 171: if(bat_timecnt < 0xffff) bat_timecnt++;
	incf	(cal_bat_lev@bat_timecnt),w
	skipnz
	incf	(cal_bat_lev@bat_timecnt+1),w

	skipnz
	goto	u7441
	goto	u7440
u7441:
	goto	l24389
u7440:
	
l24387:	
	incf	(cal_bat_lev@bat_timecnt),f
	skipnz
	incf	(cal_bat_lev@bat_timecnt+1),f
	line	172
	
l24389:	
;bat_management.c: 172: if(bat_timecnt >= 100)
	movlw	high(064h)
	subwf	(cal_bat_lev@bat_timecnt+1),w
	movlw	low(064h)
	skipnz
	subwf	(cal_bat_lev@bat_timecnt),w
	skipc
	goto	u7451
	goto	u7450
u7451:
	goto	l4872
u7450:
	line	174
	
l24391:	
;bat_management.c: 173: {
;bat_management.c: 174: bat_timecnt = 0;
	clrf	(cal_bat_lev@bat_timecnt)
	clrf	(cal_bat_lev@bat_timecnt+1)
	line	175
	
l24393:	
;bat_management.c: 175: if(BAT_Level < 100) BAT_Level++;
	movlw	(064h)
	subwf	(_BAT_Level),w	;volatile
	skipnc
	goto	u7461
	goto	u7460
u7461:
	goto	l24351
u7460:
	
l24395:	
	incf	(_BAT_Level),f	;volatile
	goto	l4872
	line	180
	
l24397:	
;bat_management.c: 178: else
;bat_management.c: 179: {
;bat_management.c: 180: if(i > BAT_Level)
	bsf	status, 5	;RP0=1, select bank3
	bsf	status, 6	;RP1=1, select bank3
	movf	(cal_bat_lev@i)^0180h,w
	bcf	status, 5	;RP0=0, select bank0
	bcf	status, 6	;RP1=0, select bank0
	subwf	(_BAT_Level),w	;volatile
	skipnc
	goto	u7471
	goto	u7470
u7471:
	goto	l24415
u7470:
	line	182
	
l24399:	
;bat_management.c: 181: {
;bat_management.c: 182: if(bat_timecnt < 0xffff) bat_timecnt++;
	incf	(cal_bat_lev@bat_timecnt),w
	skipnz
	incf	(cal_bat_lev@bat_timecnt+1),w

	skipnz
	goto	u7481
	goto	u7480
u7481:
	goto	l24403
u7480:
	
l24401:	
	incf	(cal_bat_lev@bat_timecnt),f
	skipnz
	incf	(cal_bat_lev@bat_timecnt+1),f
	line	183
	
l24403:	
;bat_management.c: 183: if(bat_chk_volt >= 4050)
	movlw	0
	bsf	status, 5	;RP0=1, select bank3
	bsf	status, 6	;RP1=1, select bank3
	subwf	(cal_bat_lev@bat_chk_volt+3)^0180h,w
	skipz
	goto	u7495
	movlw	0
	subwf	(cal_bat_lev@bat_chk_volt+2)^0180h,w
	skipz
	goto	u7495
	movlw	0Fh
	subwf	(cal_bat_lev@bat_chk_volt+1)^0180h,w
	skipz
	goto	u7495
	movlw	0D2h
	subwf	(cal_bat_lev@bat_chk_volt)^0180h,w
u7495:
	skipc
	goto	u7491
	goto	u7490
u7491:
	goto	l24407
u7490:
	line	184
	
l24405:	
;bat_management.c: 184: temp = 150;
	movlw	096h
	movwf	(cal_bat_lev@temp)^0180h
	clrf	(cal_bat_lev@temp+1)^0180h
	goto	l4886
	line	186
	
l24407:	
;bat_management.c: 185: else
;bat_management.c: 186: temp = 300;
	movlw	low(012Ch)
	movwf	(cal_bat_lev@temp)^0180h
	movlw	high(012Ch)
	movwf	((cal_bat_lev@temp)^0180h)+1
	
l4886:	
	line	187
;bat_management.c: 187: if(bat_timecnt >= temp)
	movf	(cal_bat_lev@temp+1)^0180h,w
	bcf	status, 5	;RP0=0, select bank0
	bcf	status, 6	;RP1=0, select bank0
	subwf	(cal_bat_lev@bat_timecnt+1),w
	skipz
	goto	u7505
	bsf	status, 5	;RP0=1, select bank3
	bsf	status, 6	;RP1=1, select bank3
	movf	(cal_bat_lev@temp)^0180h,w
	bcf	status, 5	;RP0=0, select bank0
	bcf	status, 6	;RP1=0, select bank0
	subwf	(cal_bat_lev@bat_timecnt),w
u7505:
	skipc
	goto	u7501
	goto	u7500
u7501:
	goto	l4872
u7500:
	line	189
	
l24409:	
;bat_management.c: 188: {
;bat_management.c: 189: bat_timecnt = 0;
	clrf	(cal_bat_lev@bat_timecnt)
	clrf	(cal_bat_lev@bat_timecnt+1)
	line	190
	
l24411:	
;bat_management.c: 190: if(BAT_Level < 100) BAT_Level++;
	movlw	(064h)
	subwf	(_BAT_Level),w	;volatile
	skipnc
	goto	u7511
	goto	u7510
u7511:
	goto	l24351
u7510:
	goto	l24395
	line	195
	
l24415:	
;bat_management.c: 193: else
;bat_management.c: 194: {
;bat_management.c: 195: bat_timecnt = 0;
	bcf	status, 5	;RP0=0, select bank0
	bcf	status, 6	;RP1=0, select bank0
	clrf	(cal_bat_lev@bat_timecnt)
	clrf	(cal_bat_lev@bat_timecnt+1)
	goto	l4872
	line	202
	
l24417:	
;bat_management.c: 200: else
;bat_management.c: 201: {
;bat_management.c: 202: i = get_cur_bat_lev(bat_volt);
	movf	(_bat_volt+1),w	;volatile
	movwf	(?_get_cur_bat_lev+1)
	movf	(_bat_volt),w	;volatile
	movwf	(?_get_cur_bat_lev)
	fcall	_get_cur_bat_lev
	bsf	status, 5	;RP0=1, select bank3
	bsf	status, 6	;RP1=1, select bank3
	movwf	(cal_bat_lev@i)^0180h
	line	203
	
l24419:	
;bat_management.c: 203: if(i < BAT_Level)
	bcf	status, 5	;RP0=0, select bank0
	bcf	status, 6	;RP1=0, select bank0
	movf	(_BAT_Level),w	;volatile
	bsf	status, 5	;RP0=1, select bank3
	bsf	status, 6	;RP1=1, select bank3
	subwf	(cal_bat_lev@i)^0180h,w
	skipnc
	goto	u7521
	goto	u7520
u7521:
	goto	l24415
u7520:
	line	205
	
l24421:	
;bat_management.c: 204: {
;bat_management.c: 205: if(bat_timecnt < 0xffff) bat_timecnt++;
	bcf	status, 5	;RP0=0, select bank0
	bcf	status, 6	;RP1=0, select bank0
	incf	(cal_bat_lev@bat_timecnt),w
	skipnz
	incf	(cal_bat_lev@bat_timecnt+1),w

	skipnz
	goto	u7531
	goto	u7530
u7531:
	goto	l24425
u7530:
	
l24423:	
	incf	(cal_bat_lev@bat_timecnt),f
	skipnz
	incf	(cal_bat_lev@bat_timecnt+1),f
	line	206
	
l24425:	
;bat_management.c: 206: if(bat_timecnt >= 15)
	movlw	high(0Fh)
	subwf	(cal_bat_lev@bat_timecnt+1),w
	movlw	low(0Fh)
	skipnz
	subwf	(cal_bat_lev@bat_timecnt),w
	skipc
	goto	u7541
	goto	u7540
u7541:
	goto	l4872
u7540:
	line	208
	
l24427:	
;bat_management.c: 207: {
;bat_management.c: 208: bat_timecnt = 0;
	clrf	(cal_bat_lev@bat_timecnt)
	clrf	(cal_bat_lev@bat_timecnt+1)
	line	209
	
l24429:	
;bat_management.c: 209: if(i < BAT_Level) BAT_Level --;
	movf	(_BAT_Level),w	;volatile
	bsf	status, 5	;RP0=1, select bank3
	bsf	status, 6	;RP1=1, select bank3
	subwf	(cal_bat_lev@i)^0180h,w
	skipnc
	goto	u7551
	goto	u7550
u7551:
	goto	l24351
u7550:
	
l24431:	
	bcf	status, 5	;RP0=0, select bank0
	bcf	status, 6	;RP1=0, select bank0
	decf	(_BAT_Level),f	;volatile
	goto	l4872
	line	221
	
l24435:	
;bat_management.c: 219: else
;bat_management.c: 220: {
;bat_management.c: 221: max_adc_bat = temp;
	bsf	status, 5	;RP0=1, select bank3
	bsf	status, 6	;RP1=1, select bank3
	movf	(cal_bat_lev@temp+1)^0180h,w
	bcf	status, 5	;RP0=0, select bank0
	bcf	status, 6	;RP1=0, select bank0
	movwf	(cal_bat_lev@max_adc_bat+1)
	bsf	status, 5	;RP0=1, select bank3
	bsf	status, 6	;RP1=1, select bank3
	movf	(cal_bat_lev@temp)^0180h,w
	bcf	status, 5	;RP0=0, select bank0
	bcf	status, 6	;RP1=0, select bank0
	movwf	(cal_bat_lev@max_adc_bat)
	line	222
;bat_management.c: 222: min_adc_bat = temp;
	bsf	status, 5	;RP0=1, select bank3
	bsf	status, 6	;RP1=1, select bank3
	movf	(cal_bat_lev@temp+1)^0180h,w
	bcf	status, 5	;RP0=0, select bank0
	bcf	status, 6	;RP1=0, select bank0
	movwf	(cal_bat_lev@min_adc_bat+1)
	bsf	status, 5	;RP0=1, select bank3
	bsf	status, 6	;RP1=1, select bank3
	movf	(cal_bat_lev@temp)^0180h,w
	bcf	status, 5	;RP0=0, select bank0
	bcf	status, 6	;RP1=0, select bank0
	movwf	(cal_bat_lev@min_adc_bat)
	line	223
;bat_management.c: 223: sum_adc_bat = temp;
	bsf	status, 5	;RP0=1, select bank3
	bsf	status, 6	;RP1=1, select bank3
	movf	(cal_bat_lev@temp+1)^0180h,w
	bcf	status, 6	;RP1=0, select bank1
	movwf	(cal_bat_lev@sum_adc_bat+1)^080h
	bsf	status, 6	;RP1=1, select bank3
	movf	(cal_bat_lev@temp)^0180h,w
	bcf	status, 6	;RP1=0, select bank1
	movwf	(cal_bat_lev@sum_adc_bat)^080h
	line	224
	
l24437:	
;bat_management.c: 224: bat_chk_deb++;
	bcf	status, 5	;RP0=0, select bank0
	incf	(cal_bat_lev@bat_chk_deb),f
	line	226
	
l4872:	
	return
	opt stack 0
GLOBAL	__end_of_cal_bat_lev
	__end_of_cal_bat_lev:
;; =============== function _cal_bat_lev ends ============

	signat	_cal_bat_lev,88
	global	_get_init_bat_lev
psect	text1400,local,class=CODE,delta=2
global __ptext1400
__ptext1400:

;; *************** function _get_init_bat_lev *****************
;; Defined at:
;;		line 101 in file "E:\LT\Learn_project\TM56F8152\VS-325\bat_management.c"
;; Parameters:    Size  Location     Type
;;		None
;; Auto vars:     Size  Location     Type
;;  bat_volt        2    2[BANK3 ] unsigned int 
;;  temp            2    0[BANK3 ] unsigned int 
;;  i               1    4[BANK3 ] unsigned char 
;; Return value:  Size  Location     Type
;;                  1    wreg      unsigned char 
;; Registers used:
;;		wreg, fsr0l, fsr0h, status,2, status,0, btemp+1, pclath, cstack
;; Tracked objects:
;;		On entry : 160/0
;;		On exit  : 160/60
;;		Unchanged: FFE9F/0
;; Data sizes:     COMMON   BANK0   BANK3   BANK1   BANK2
;;      Params:         0       0       0       0       0
;;      Locals:         0       0       5       0       0
;;      Temps:          0       0       0       0       0
;;      Totals:         0       0       5       0       0
;;Total ram usage:        5 bytes
;; Hardware stack levels used:    1
;; Hardware stack levels required when called:    5
;; This function calls:
;;		_ADC_Sample
;;		_cal_out_bat_volt
;;		_get_cur_bat_lev
;; This function is called by:
;;		_lcd_mcg
;; This function uses a non-reentrant model
;;
psect	text1400
	file	"E:\LT\Learn_project\TM56F8152\VS-325\bat_management.c"
	line	101
	global	__size_of_get_init_bat_lev
	__size_of_get_init_bat_lev	equ	__end_of_get_init_bat_lev-_get_init_bat_lev
	
_get_init_bat_lev:	
	opt	stack 0
; Regs used in _get_init_bat_lev: [wreg-fsr0h+status,2+status,0+btemp+1+pclath+cstack]
	line	105
	
l24331:	
;bat_management.c: 102: unsigned char i;
;bat_management.c: 103: unsigned int temp;
;bat_management.c: 104: unsigned int bat_volt;
;bat_management.c: 105: temp = ADC_Sample(0x0E,1);
	clrf	(?_ADC_Sample)
	incf	(?_ADC_Sample),f
	movlw	(0Eh)
	fcall	_ADC_Sample
	movf	(1+(?_ADC_Sample)),w
	bsf	status, 5	;RP0=1, select bank3
	bsf	status, 6	;RP1=1, select bank3
	movwf	(get_init_bat_lev@temp+1)^0180h
	bcf	status, 5	;RP0=0, select bank0
	bcf	status, 6	;RP1=0, select bank0
	movf	(0+(?_ADC_Sample)),w
	bsf	status, 5	;RP0=1, select bank3
	bsf	status, 6	;RP1=1, select bank3
	movwf	(get_init_bat_lev@temp)^0180h
	line	106
;bat_management.c: 106: bat_volt = cal_out_bat_volt(temp);
	movf	(get_init_bat_lev@temp+1)^0180h,w
	bcf	status, 5	;RP0=0, select bank0
	bcf	status, 6	;RP1=0, select bank0
	movwf	(?_cal_out_bat_volt+1)
	bsf	status, 5	;RP0=1, select bank3
	bsf	status, 6	;RP1=1, select bank3
	movf	(get_init_bat_lev@temp)^0180h,w
	bcf	status, 5	;RP0=0, select bank0
	bcf	status, 6	;RP1=0, select bank0
	movwf	(?_cal_out_bat_volt)
	fcall	_cal_out_bat_volt
	movf	(1+(?_cal_out_bat_volt)),w
	bsf	status, 5	;RP0=1, select bank3
	bsf	status, 6	;RP1=1, select bank3
	movwf	(get_init_bat_lev@bat_volt+1)^0180h
	bcf	status, 5	;RP0=0, select bank0
	bcf	status, 6	;RP1=0, select bank0
	movf	(0+(?_cal_out_bat_volt)),w
	bsf	status, 5	;RP0=1, select bank3
	bsf	status, 6	;RP1=1, select bank3
	movwf	(get_init_bat_lev@bat_volt)^0180h
	line	108
	
l24333:	
;bat_management.c: 108: i = get_cur_bat_lev(bat_volt);
	movf	(get_init_bat_lev@bat_volt+1)^0180h,w
	bcf	status, 5	;RP0=0, select bank0
	bcf	status, 6	;RP1=0, select bank0
	movwf	(?_get_cur_bat_lev+1)
	bsf	status, 5	;RP0=1, select bank3
	bsf	status, 6	;RP1=1, select bank3
	movf	(get_init_bat_lev@bat_volt)^0180h,w
	bcf	status, 5	;RP0=0, select bank0
	bcf	status, 6	;RP1=0, select bank0
	movwf	(?_get_cur_bat_lev)
	fcall	_get_cur_bat_lev
	bsf	status, 5	;RP0=1, select bank3
	bsf	status, 6	;RP1=1, select bank3
	movwf	(get_init_bat_lev@i)^0180h
	line	110
	
l24335:	
;bat_management.c: 110: if(i==100)
	movf	(get_init_bat_lev@i)^0180h,w
	xorlw	064h
	skipz
	goto	u7341
	goto	u7340
u7341:
	goto	l24345
u7340:
	line	112
	
l24337:	
;bat_management.c: 111: {
;bat_management.c: 112: if(bat_volt>(unsigned int)(4.120*1000))
	movlw	high(01019h)
	subwf	(get_init_bat_lev@bat_volt+1)^0180h,w
	movlw	low(01019h)
	skipnz
	subwf	(get_init_bat_lev@bat_volt)^0180h,w
	skipc
	goto	u7351
	goto	u7350
u7351:
	goto	l24341
u7350:
	goto	l24345
	line	118
	
l24341:	
;bat_management.c: 116: else
;bat_management.c: 117: {
;bat_management.c: 118: if(i>1)i-=1;
	movlw	(02h)
	subwf	(get_init_bat_lev@i)^0180h,w
	skipc
	goto	u7361
	goto	u7360
u7361:
	goto	l24345
u7360:
	
l24343:	
	decf	(get_init_bat_lev@i)^0180h,f
	line	121
	
l24345:	
;bat_management.c: 119: }
;bat_management.c: 120: }
;bat_management.c: 121: return i;
	movf	(get_init_bat_lev@i)^0180h,w
	line	122
	
l4858:	
	return
	opt stack 0
GLOBAL	__end_of_get_init_bat_lev
	__end_of_get_init_bat_lev:
;; =============== function _get_init_bat_lev ends ============

	signat	_get_init_bat_lev,89
	global	_sys_init
psect	text1401,local,class=CODE,delta=2
global __ptext1401
__ptext1401:

;; *************** function _sys_init *****************
;; Defined at:
;;		line 177 in file "E:\LT\Learn_project\TM56F8152\VS-325\sys_init.c"
;; Parameters:    Size  Location     Type
;;		None
;; Auto vars:     Size  Location     Type
;;		None
;; Return value:  Size  Location     Type
;;		None               void
;; Registers used:
;;		wreg, status,2, status,0, pclath, cstack
;; Tracked objects:
;;		On entry : 0/0
;;		On exit  : 60/20
;;		Unchanged: FFE00/0
;; Data sizes:     COMMON   BANK0   BANK3   BANK1   BANK2
;;      Params:         0       0       0       0       0
;;      Locals:         0       0       0       0       0
;;      Temps:          0       0       0       0       0
;;      Totals:         0       0       0       0       0
;;Total ram usage:        0 bytes
;; Hardware stack levels used:    1
;; Hardware stack levels required when called:    5
;; This function calls:
;;		_bsp_clock_init
;;		_bsp_timer0_init
;;		_bsp_gpio_init
;;		_bsp_lvd_iwdg_init
;; This function is called by:
;;		_main
;;		_Sleep_Function
;; This function uses a non-reentrant model
;;
psect	text1401
	file	"E:\LT\Learn_project\TM56F8152\VS-325\sys_init.c"
	line	177
	global	__size_of_sys_init
	__size_of_sys_init	equ	__end_of_sys_init-_sys_init
	
_sys_init:	
	opt	stack 0
; Regs used in _sys_init: [wreg+status,2+status,0+pclath+cstack]
	line	178
	
l24329:	
;sys_init.c: 178: bsp_clock_init();
	fcall	_bsp_clock_init
	line	179
;sys_init.c: 179: bsp_timer0_init();
	fcall	_bsp_timer0_init
	line	180
;sys_init.c: 180: bsp_gpio_init();
	fcall	_bsp_gpio_init
	line	182
;sys_init.c: 182: bsp_lvd_iwdg_init();
	fcall	_bsp_lvd_iwdg_init
	line	183
	
l18396:	
	return
	opt stack 0
GLOBAL	__end_of_sys_init
	__end_of_sys_init:
;; =============== function _sys_init ends ============

	signat	_sys_init,88
	global	_bsp_clock_init
psect	text1402,local,class=CODE,delta=2
global __ptext1402
__ptext1402:

;; *************** function _bsp_clock_init *****************
;; Defined at:
;;		line 48 in file "E:\LT\Learn_project\TM56F8152\VS-325\sys_init.c"
;; Parameters:    Size  Location     Type
;;		None
;; Auto vars:     Size  Location     Type
;;		None
;; Return value:  Size  Location     Type
;;		None               void
;; Registers used:
;;		wreg, status,2, status,0, pclath, cstack
;; Tracked objects:
;;		On entry : 0/0
;;		On exit  : 0/0
;;		Unchanged: FFE00/0
;; Data sizes:     COMMON   BANK0   BANK3   BANK1   BANK2
;;      Params:         0       0       0       0       0
;;      Locals:         0       0       0       0       0
;;      Temps:          0       0       0       0       0
;;      Totals:         0       0       0       0       0
;;Total ram usage:        0 bytes
;; Hardware stack levels used:    1
;; Hardware stack levels required when called:    4
;; This function calls:
;;		_Delay_16nop
;; This function is called by:
;;		_sys_init
;; This function uses a non-reentrant model
;;
psect	text1402
	file	"E:\LT\Learn_project\TM56F8152\VS-325\sys_init.c"
	line	48
	global	__size_of_bsp_clock_init
	__size_of_bsp_clock_init	equ	__end_of_bsp_clock_init-_bsp_clock_init
	
_bsp_clock_init:	
	opt	stack 0
; Regs used in _bsp_clock_init: [wreg+status,2+status,0+pclath+cstack]
	line	53
	
l24317:	
;sys_init.c: 53: CLKCTL = (CLKCTL&0xFC)|0x03;
	bcf	status, 5	;RP0=0, select bank0
	bcf	status, 6	;RP1=0, select bank0
	movf	(15),w
	andlw	0FCh
	iorlw	03h
	movwf	(15)	;volatile
	line	54
	
l24319:	
;sys_init.c: 54: Delay_16nop();
	fcall	_Delay_16nop
	line	56
	
l24321:	
;sys_init.c: 56: CLKCTL = (CLKCTL&0xF7);
	bcf	status, 5	;RP0=0, select bank0
	bcf	status, 6	;RP1=0, select bank0
	bcf	(15)+(3/8),(3)&7	;volatile
	line	57
	
l24323:	
;sys_init.c: 57: Delay_16nop();
	fcall	_Delay_16nop
	line	59
	
l24325:	
;sys_init.c: 59: CLKCTL = (CLKCTL|0x04);
	bcf	status, 5	;RP0=0, select bank0
	bcf	status, 6	;RP1=0, select bank0
	bsf	(15)+(2/8),(2)&7	;volatile
	line	60
	
l24327:	
;sys_init.c: 60: Delay_16nop();
	fcall	_Delay_16nop
	line	61
	
l18381:	
	return
	opt stack 0
GLOBAL	__end_of_bsp_clock_init
	__end_of_bsp_clock_init:
;; =============== function _bsp_clock_init ends ============

	signat	_bsp_clock_init,88
	global	_Puff_Function
psect	text1403,local,class=CODE,delta=2
global __ptext1403
__ptext1403:

;; *************** function _Puff_Function *****************
;; Defined at:
;;		line 163 in file "E:\LT\Learn_project\TM56F8152\VS-325\pwm_heat.c"
;; Parameters:    Size  Location     Type
;;		None
;; Auto vars:     Size  Location     Type
;;		None
;; Return value:  Size  Location     Type
;;		None               void
;; Registers used:
;;		wreg, status,2, status,0, pclath, cstack
;; Tracked objects:
;;		On entry : 0/0
;;		On exit  : 60/0
;;		Unchanged: FFF9F/0
;; Data sizes:     COMMON   BANK0   BANK3   BANK1   BANK2
;;      Params:         0       0       0       0       0
;;      Locals:         0       0       0       0       0
;;      Temps:          0       1       0       0       0
;;      Totals:         0       1       0       0       0
;;Total ram usage:        1 bytes
;; Hardware stack levels used:    1
;; Hardware stack levels required when called:    4
;; This function calls:
;;		_UI_Index_Set
;;		_PWM_ALL_Off
;; This function is called by:
;;		_Heat_Function
;; This function uses a non-reentrant model
;;
psect	text1403
	file	"E:\LT\Learn_project\TM56F8152\VS-325\pwm_heat.c"
	line	163
	global	__size_of_Puff_Function
	__size_of_Puff_Function	equ	__end_of_Puff_Function-_Puff_Function
	
_Puff_Function:	
	opt	stack 1
; Regs used in _Puff_Function: [wreg+status,2+status,0+pclath+cstack]
	line	166
	
l24243:	
;pwm_heat.c: 164: static unsigned char timecnt;
;pwm_heat.c: 166: if(flag_2._bit._bit0 || flag_3._bit._bit4 == DEVICE_OFF) return;
	bcf	status, 5	;RP0=0, select bank0
	bcf	status, 6	;RP1=0, select bank0
	btfsc	(_flag_2),0
	goto	u7191
	goto	u7190
u7191:
	goto	l15124
u7190:
	
l24245:	
	btfsc	(_flag_3),4
	goto	u7201
	goto	u7200
u7201:
	goto	l24247
u7200:
	goto	l15124
	line	167
	
l24247:	
;pwm_heat.c: 167: if(ui_index == UI_POWER_UP) return;
	decf	(_ui_index),w
	skipz
	goto	u7211
	goto	u7210
u7211:
	goto	l24251
u7210:
	goto	l15124
	line	168
	
l24251:	
;pwm_heat.c: 168: if((ui_index == UI_DEVICE_ON)&&(ui_step < 2)) return;
	movf	(_ui_index),w
	xorlw	0Dh
	skipz
	goto	u7221
	goto	u7220
u7221:
	goto	l24257
u7220:
	
l24253:	
	movlw	(02h)
	subwf	(_ui_step),w
	skipnc
	goto	u7231
	goto	u7230
u7231:
	goto	l24257
u7230:
	goto	l15124
	line	171
	
l24257:	
;pwm_heat.c: 171: if(smoke_test_flag)
	movf	(_smoke_test_flag),w
	skipz
	goto	u7240
	goto	l24289
u7240:
	line	173
	
l24259:	
;pwm_heat.c: 172: {
;pwm_heat.c: 173: if(++timecnt < 3);
	movlw	(03h)
	incf	(Puff_Function@timecnt),f
	subwf	((Puff_Function@timecnt)),w
	skipnc
	goto	u7251
	goto	u7250
u7251:
	goto	l15128
u7250:
	goto	l15124
	line	174
	
l15128:	
	line	176
;pwm_heat.c: 174: else
;pwm_heat.c: 175: {
;pwm_heat.c: 176: if(flag_1._bit._bit3 == 0)
	btfsc	(_flag_1),3
	goto	u7261
	goto	u7260
u7261:
	goto	l15124
u7260:
	line	178
	
l24263:	
;pwm_heat.c: 177: {
;pwm_heat.c: 178: flag_1._bit._bit3 = 1;
	bsf	(_flag_1),3
	line	180
	
l24265:	
;pwm_heat.c: 180: if(ui_index != UI_SMOKE)
	movf	(_ui_index),w
	xorlw	03h
	skipnz
	goto	u7271
	goto	u7270
u7271:
	goto	l15124
u7270:
	line	182
	
l24267:	
;pwm_heat.c: 183: Smoke_Time=0;
	bsf	(_flag_1),2
	line	184
	
l24269:	
;pwm_heat.c: 184: HeatStep = HEAT_STEP_OFF;
	clrf	(_HeatStep)
	line	185
	
l24271:	
;pwm_heat.c: 185: UI_Index_Set(UI_SMOKE, (unsigned int)(3*100));
	movlw	low(012Ch)
	movwf	(?_UI_Index_Set)
	movlw	high(012Ch)
	movwf	((?_UI_Index_Set))+1
	movlw	(03h)
	fcall	_UI_Index_Set
	line	186
	
l24273:	
;pwm_heat.c: 186: flag_3._bit._bit6 = 1;
	bsf	(_flag_3),6
	line	187
	
l24275:	
;pwm_heat.c: 187: flag_3._bit._bit5 = 0;
	bcf	(_flag_3),5
	line	188
	
l24277:	
;pwm_heat.c: 188: flag_2._bit._bit4 = 0;
	bcf	(_flag_2),4
	line	189
	
l24279:	
;pwm_heat.c: 189: TARGET_TAB_[1] = (unsigned long)((3391UL) * (3391UL) * 128);
	movlw	057h
	bsf	status, 5	;RP0=1, select bank1
	movwf	3+(_TARGET_TAB_)^080h+04h
	movlw	0BAh
	movwf	2+(_TARGET_TAB_)^080h+04h
	movlw	0C0h
	movwf	1+(_TARGET_TAB_)^080h+04h
	movlw	080h
	movwf	0+(_TARGET_TAB_)^080h+04h

	line	190
	
l24281:	
;pwm_heat.c: 190: TARGET_TAB_[0] = (unsigned long)((3316UL) * (3316UL) * 128);
	movlw	053h
	movwf	(_TARGET_TAB_+3)^080h
	movlw	0E4h
	movwf	(_TARGET_TAB_+2)^080h
	movlw	048h
	movwf	(_TARGET_TAB_+1)^080h
	movlw	0
	movwf	(_TARGET_TAB_)^080h

	line	191
	
l24283:	
;pwm_heat.c: 191: if(out_mode == 0)
	bcf	status, 5	;RP0=0, select bank0
	movf	(_out_mode),f
	skipz	;volatile
	goto	u7281
	goto	u7280
u7281:
	goto	l15132
u7280:
	line	193
	
l24285:	
;pwm_heat.c: 192: {
;pwm_heat.c: 193: flag_3._bit._bit5 = 1;
	bsf	(_flag_3),5
	line	194
;pwm_heat.c: 194: flag_2._bit._bit4 = 1;
	bsf	(_flag_2),4
	line	195
;pwm_heat.c: 195: }
	goto	l15124
	line	196
	
l15132:	
	line	198
;pwm_heat.c: 196: else
;pwm_heat.c: 197: {
;pwm_heat.c: 198: if(flag_2._bit._bit5) flag_3._bit._bit5 = 1;
	btfss	(_flag_2),5
	goto	u7291
	goto	u7290
u7291:
	goto	l15134
u7290:
	
l24287:	
	bsf	(_flag_3),5
	goto	l15124
	line	199
	
l15134:	
;pwm_heat.c: 199: else flag_2._bit._bit4 = 1;
	bsf	(_flag_2),4
	goto	l15124
	line	207
	
l24289:	
;pwm_heat.c: 205: else
;pwm_heat.c: 206: {
;pwm_heat.c: 207: if(timecnt) timecnt--;
	movf	(Puff_Function@timecnt),w
	skipz
	goto	u7300
	goto	l15137
u7300:
	
l24291:	
	decf	(Puff_Function@timecnt),f
	goto	l15124
	line	208
	
l15137:	
	line	210
;pwm_heat.c: 208: else
;pwm_heat.c: 209: {
;pwm_heat.c: 210: if(flag_1._bit._bit3)
	btfss	(_flag_1),3
	goto	u7311
	goto	u7310
u7311:
	goto	l15124
u7310:
	line	212
	
l24293:	
;pwm_heat.c: 211: {
;pwm_heat.c: 212: flag_1._bit._bit3 = 0;
	bcf	(_flag_1),3
	line	214
	
l24295:	
;pwm_heat.c: 214: if(ui_index==UI_SMOKE)
	movf	(_ui_index),w
	xorlw	03h
	skipz
	goto	u7321
	goto	u7320
u7321:
	goto	l24303
u7320:
	line	216
	
l24297:	
;pwm_heat.c: 215: {
;pwm_heat.c: 216: UI_Index_Set(UI_SMOKE_STOP, (unsigned int)(1*100));
	movlw	064h
	movwf	(?_UI_Index_Set)
	clrf	(?_UI_Index_Set+1)
	movlw	(04h)
	fcall	_UI_Index_Set
	line	217
	
l24299:	
;pwm_heat.c: 217: if(BAT_Level <= 10)
	movlw	(0Bh)
	subwf	(_BAT_Level),w	;volatile
	skipnc
	goto	u7331
	goto	u7330
u7331:
	goto	l24303
u7330:
	line	219
	
l24301:	
;pwm_heat.c: 218: {
;pwm_heat.c: 219: UI_Index_Set(UI_LOW_BAT, (unsigned int)(2*100));
	movlw	0C8h
	movwf	(?_UI_Index_Set)
	clrf	(?_UI_Index_Set+1)
	movlw	(09h)
	fcall	_UI_Index_Set
	line	222
	
l24303:	
;pwm_heat.c: 220: }
;pwm_heat.c: 221: }
;pwm_heat.c: 222: flag_1._bit._bit2 = 0;
	bcf	(_flag_1),2
	line	223
	
l24305:	
;pwm_heat.c: 223: HeatStep = HEAT_STEP_OFF;
	clrf	(_HeatStep)
	line	224
	
l24307:	
;pwm_heat.c: 224: FlagSmoke = 0xAA55;
	movlw	low(0AA55h)
	bsf	status, 5	;RP0=1, select bank1
	movwf	(_FlagSmoke)^080h	;volatile
	movlw	high(0AA55h)
	movwf	((_FlagSmoke)^080h)+1	;volatile
	line	225
	
l24309:	
;pwm_heat.c: 225: PWM_ALL_Off();
	fcall	_PWM_ALL_Off
	line	226
	
l24311:	
;pwm_heat.c: 226: flag_3._bit._bit5 = 0;
	bcf	(_flag_3),5
	line	227
	
l24313:	
;pwm_heat.c: 227: flag_2._bit._bit4 = 0;
	bcf	(_flag_2),4
	line	228
	
l24315:	
;pwm_heat.c: 228: flag_2._bit._bit5 = !flag_2._bit._bit5;
	movlw	0
	btfss	(_flag_2),5
	movlw	1
	movwf	(??_Puff_Function+0)+0
	swapf	(??_Puff_Function+0)+0,f
	rlf	(??_Puff_Function+0)+0,f
	movf	(_flag_2),w
	xorwf	(??_Puff_Function+0)+0,w
	andlw	not (((1<<1)-1)<<5)
	xorwf	(??_Puff_Function+0)+0,w
	movwf	(_flag_2)
	line	232
	
l15124:	
	return
	opt stack 0
GLOBAL	__end_of_Puff_Function
	__end_of_Puff_Function:
;; =============== function _Puff_Function ends ============

	signat	_Puff_Function,88
	global	_key_set
psect	text1404,local,class=CODE,delta=2
global __ptext1404
__ptext1404:

;; *************** function _key_set *****************
;; Defined at:
;;		line 55 in file "E:\LT\Learn_project\TM56F8152\VS-325\key.c"
;; Parameters:    Size  Location     Type
;;		None
;; Auto vars:     Size  Location     Type
;;  key_temp        1    1[BANK0 ] unsigned char 
;;  key_return      1    0[BANK0 ] unsigned char 
;; Return value:  Size  Location     Type
;;                  1    wreg      unsigned char 
;; Registers used:
;;		wreg, fsr0l, fsr0h, status,2, status,0, pclath, cstack
;; Tracked objects:
;;		On entry : 60/0
;;		On exit  : 60/0
;;		Unchanged: FFF9F/0
;; Data sizes:     COMMON   BANK0   BANK3   BANK1   BANK2
;;      Params:         0       0       0       0       0
;;      Locals:         0       2       0       0       0
;;      Temps:          0       0       0       0       0
;;      Totals:         0       2       0       0       0
;;Total ram usage:        2 bytes
;; Hardware stack levels used:    1
;; Hardware stack levels required when called:    4
;; This function calls:
;;		_key_scan
;; This function is called by:
;;		_key_drv
;; This function uses a non-reentrant model
;;
psect	text1404
	file	"E:\LT\Learn_project\TM56F8152\VS-325\key.c"
	line	55
	global	__size_of_key_set
	__size_of_key_set	equ	__end_of_key_set-_key_set
	
_key_set:	
	opt	stack 1
; Regs used in _key_set: [wreg-fsr0h+status,2+status,0+pclath+cstack]
	line	57
	
l24175:	
;key.c: 56: static unsigned char key_m = 0,key_time = 0;
;key.c: 57: unsigned char key_return = 0,key_temp;
	clrf	(key_set@key_return)
	line	59
	
l24177:	
;key.c: 59: key_temp = key_scan();
	fcall	_key_scan
	movwf	(key_set@key_temp)
	line	61
;key.c: 61: switch(key_m)
	goto	l24237
	line	64
	
l24179:	
;key.c: 64: if(key_temp == 1)
	decf	(key_set@key_temp),w
	skipz
	goto	u7101
	goto	u7100
u7101:
	goto	l24185
u7100:
	line	66
	
l24181:	
;key.c: 65: {
;key.c: 66: key_time = 0;
	clrf	(key_set@key_time)
	line	67
	
l24183:	
;key.c: 67: key_m = 1;
	clrf	(key_set@key_m)
	incf	(key_set@key_m),f
	line	68
;key.c: 68: }
	goto	l24239
	line	70
	
l24185:	
;key.c: 69: else
;key.c: 70: key_return = key_temp;
	movf	(key_set@key_temp),w
	movwf	(key_set@key_return)
	goto	l24239
	line	74
	
l24187:	
;key.c: 74: if(key_temp == 1)
	decf	(key_set@key_temp),w
	skipz
	goto	u7111
	goto	u7110
u7111:
	goto	l24193
u7110:
	line	76
	
l24189:	
;key.c: 75: {
;key.c: 76: key_m = 2;
	movlw	(02h)
	movwf	(key_set@key_m)
	line	77
	
l24191:	
;key.c: 77: key_time = 0;
	clrf	(key_set@key_time)
	line	78
;key.c: 78: }
	goto	l24239
	line	81
	
l24193:	
;key.c: 79: else
;key.c: 80: {
;key.c: 81: if(++key_time >= 40)
	movlw	(028h)
	incf	(key_set@key_time),f
	subwf	((key_set@key_time)),w
	skipc
	goto	u7121
	goto	u7120
u7121:
	goto	l24239
u7120:
	line	83
	
l24195:	
;key.c: 82: {
;key.c: 83: key_return = 1;
	clrf	(key_set@key_return)
	incf	(key_set@key_return),f
	line	84
	
l24197:	
;key.c: 84: key_m = 0;
	clrf	(key_set@key_m)
	goto	l24239
	line	90
	
l24199:	
;key.c: 90: if(key_temp == 1)
	decf	(key_set@key_temp),w
	skipz
	goto	u7131
	goto	u7130
u7131:
	goto	l24205
u7130:
	line	92
	
l24201:	
;key.c: 91: {
;key.c: 92: key_m = 3;
	movlw	(03h)
	movwf	(key_set@key_m)
	goto	l24191
	line	97
	
l24205:	
;key.c: 95: else
;key.c: 96: {
;key.c: 97: if(++key_time >= 40)
	movlw	(028h)
	incf	(key_set@key_time),f
	subwf	((key_set@key_time)),w
	skipc
	goto	u7141
	goto	u7140
u7141:
	goto	l24239
u7140:
	line	99
	
l24207:	
;key.c: 98: {
;key.c: 99: key_return = 2;
	movlw	(02h)
	movwf	(key_set@key_return)
	goto	l24197
	line	106
	
l24211:	
;key.c: 106: if(key_temp == 1)
	decf	(key_set@key_temp),w
	skipz
	goto	u7151
	goto	u7150
u7151:
	goto	l24217
u7150:
	line	108
	
l24213:	
;key.c: 107: {
;key.c: 108: key_m = 4;
	movlw	(04h)
	movwf	(key_set@key_m)
	goto	l24191
	line	113
	
l24217:	
;key.c: 111: else
;key.c: 112: {
;key.c: 113: if(++key_time >= 40)
	movlw	(028h)
	incf	(key_set@key_time),f
	subwf	((key_set@key_time)),w
	skipc
	goto	u7161
	goto	u7160
u7161:
	goto	l24239
u7160:
	line	115
	
l24219:	
;key.c: 114: {
;key.c: 115: key_return = 3;
	movlw	(03h)
	movwf	(key_set@key_return)
	goto	l24197
	line	122
	
l24223:	
;key.c: 122: if(key_temp == 1)
	decf	(key_set@key_temp),w
	skipz
	goto	u7171
	goto	u7170
u7171:
	goto	l24229
u7170:
	line	124
	
l24225:	
;key.c: 123: {
;key.c: 124: key_return = 5;
	movlw	(05h)
	movwf	(key_set@key_return)
	goto	l24197
	line	129
	
l24229:	
;key.c: 127: else
;key.c: 128: {
;key.c: 129: if(++key_time >= 40)
	movlw	(028h)
	incf	(key_set@key_time),f
	subwf	((key_set@key_time)),w
	skipc
	goto	u7181
	goto	u7180
u7181:
	goto	l24239
u7180:
	line	131
	
l24231:	
;key.c: 130: {
;key.c: 131: key_return = 4;
	movlw	(04h)
	movwf	(key_set@key_return)
	goto	l24197
	line	61
	
l24237:	
	movf	(key_set@key_m),w
	; Switch size 1, requested type "space"
; Number of cases is 5, Range of values is 0 to 4
; switch strategies available:
; Name         Instructions Cycles
; simple_byte           16     9 (average)
; direct_byte           17     7 (fixed)
; jumptable            260     6 (fixed)
; rangetable             9     6 (fixed)
; spacedrange           16     9 (fixed)
; locatedrange           5     3 (fixed)
;	Chosen strategy is simple_byte

	opt asmopt_off
	xorlw	0^0	; case 0
	skipnz
	goto	l24179
	xorlw	1^0	; case 1
	skipnz
	goto	l24187
	xorlw	2^1	; case 2
	skipnz
	goto	l24199
	xorlw	3^2	; case 3
	skipnz
	goto	l24211
	xorlw	4^3	; case 4
	skipnz
	goto	l24223
	goto	l24239
	opt asmopt_on

	line	137
	
l24239:	
;key.c: 137: return key_return;
	movf	(key_set@key_return),w
	line	138
	
l11735:	
	return
	opt stack 0
GLOBAL	__end_of_key_set
	__end_of_key_set:
;; =============== function _key_set ends ============

	signat	_key_set,89
	global	_switch_read
psect	text1405,local,class=CODE,delta=2
global __ptext1405
__ptext1405:

;; *************** function _switch_read *****************
;; Defined at:
;;		line 191 in file "E:\LT\Learn_project\TM56F8152\VS-325\key.c"
;; Parameters:    Size  Location     Type
;;		None
;; Auto vars:     Size  Location     Type
;;  key_ad          2   15[BANK0 ] unsigned int 
;;  key_temp        1   14[BANK0 ] unsigned char 
;; Return value:  Size  Location     Type
;;                  1    wreg      unsigned char 
;; Registers used:
;;		wreg, status,2, status,0, pclath, cstack
;; Tracked objects:
;;		On entry : 60/0
;;		On exit  : 60/0
;;		Unchanged: FFF9F/0
;; Data sizes:     COMMON   BANK0   BANK3   BANK1   BANK2
;;      Params:         0       0       0       0       0
;;      Locals:         0       3       0       0       0
;;      Temps:          0       0       0       0       0
;;      Totals:         0       3       0       0       0
;;Total ram usage:        3 bytes
;; Hardware stack levels used:    1
;; Hardware stack levels required when called:    4
;; This function calls:
;;		_ADC_Sample
;; This function is called by:
;;		_Ram_Init
;;		_switch_drv
;; This function uses a non-reentrant model
;;
psect	text1405
	file	"E:\LT\Learn_project\TM56F8152\VS-325\key.c"
	line	191
	global	__size_of_switch_read
	__size_of_switch_read	equ	__end_of_switch_read-_switch_read
	
_switch_read:	
	opt	stack 1
; Regs used in _switch_read: [wreg+status,2+status,0+pclath+cstack]
	line	192
	
l24153:	
;key.c: 192: unsigned char key_temp = 0;
	clrf	(switch_read@key_temp)
	line	193
	
l24155:	
;key.c: 193: unsigned int key_ad = ADC_Sample(0x0B,0);
	clrf	(?_ADC_Sample)
	movlw	(0Bh)
	fcall	_ADC_Sample
	movf	(1+(?_ADC_Sample)),w
	movwf	(switch_read@key_ad+1)
	movf	(0+(?_ADC_Sample)),w
	movwf	(switch_read@key_ad)
	line	194
	
l24157:	
;key.c: 194: if(800 < key_ad && key_ad< 900) key_temp = 1;
	movlw	high(0321h)
	subwf	(switch_read@key_ad+1),w
	movlw	low(0321h)
	skipnz
	subwf	(switch_read@key_ad),w
	skipc
	goto	u7051
	goto	u7050
u7051:
	goto	l24163
u7050:
	
l24159:	
	movlw	high(0384h)
	subwf	(switch_read@key_ad+1),w
	movlw	low(0384h)
	skipnz
	subwf	(switch_read@key_ad),w
	skipnc
	goto	u7061
	goto	u7060
u7061:
	goto	l24163
u7060:
	
l24161:	
	clrf	(switch_read@key_temp)
	incf	(switch_read@key_temp),f
	goto	l11757
	line	195
	
l24163:	
;key.c: 195: else if(1330 < key_ad && key_ad< 1430) key_temp = 2;
	movlw	high(0533h)
	subwf	(switch_read@key_ad+1),w
	movlw	low(0533h)
	skipnz
	subwf	(switch_read@key_ad),w
	skipc
	goto	u7071
	goto	u7070
u7071:
	goto	l24169
u7070:
	
l24165:	
	movlw	high(0596h)
	subwf	(switch_read@key_ad+1),w
	movlw	low(0596h)
	skipnz
	subwf	(switch_read@key_ad),w
	skipnc
	goto	u7081
	goto	u7080
u7081:
	goto	l24169
u7080:
	
l24167:	
	movlw	(02h)
	movwf	(switch_read@key_temp)
	goto	l11757
	line	196
	
l24169:	
;key.c: 196: else if(key_ad < 100) key_temp = 3;
	movlw	high(064h)
	subwf	(switch_read@key_ad+1),w
	movlw	low(064h)
	skipnz
	subwf	(switch_read@key_ad),w
	skipnc
	goto	u7091
	goto	u7090
u7091:
	goto	l11757
u7090:
	
l24171:	
	movlw	(03h)
	movwf	(switch_read@key_temp)
	line	198
	
l11757:	
;key.c: 198: return key_temp;
	movf	(switch_read@key_temp),w
	line	199
	
l11761:	
	return
	opt stack 0
GLOBAL	__end_of_switch_read
	__end_of_switch_read:
;; =============== function _switch_read ends ============

	signat	_switch_read,89
	global	_Goto_Short_Set
psect	text1406,local,class=CODE,delta=2
global __ptext1406
__ptext1406:

;; *************** function _Goto_Short_Set *****************
;; Defined at:
;;		line 323 in file "E:\LT\Learn_project\TM56F8152\VS-325\pwm_heat.c"
;; Parameters:    Size  Location     Type
;;		None
;; Auto vars:     Size  Location     Type
;;		None
;; Return value:  Size  Location     Type
;;		None               void
;; Registers used:
;;		wreg, status,2, status,0, pclath, cstack
;; Tracked objects:
;;		On entry : 40/0
;;		On exit  : 60/0
;;		Unchanged: FFF9F/0
;; Data sizes:     COMMON   BANK0   BANK3   BANK1   BANK2
;;      Params:         0       0       0       0       0
;;      Locals:         0       0       0       0       0
;;      Temps:          0       0       0       0       0
;;      Totals:         0       0       0       0       0
;;Total ram usage:        0 bytes
;; Hardware stack levels used:    1
;; Hardware stack levels required when called:    4
;; This function calls:
;;		_PWM_ALL_Off
;;		_UI_Index_Set
;; This function is called by:
;;		_Ram_Init
;;		_Load_AD_Function
;; This function uses a non-reentrant model
;;
psect	text1406
	file	"E:\LT\Learn_project\TM56F8152\VS-325\pwm_heat.c"
	line	323
	global	__size_of_Goto_Short_Set
	__size_of_Goto_Short_Set	equ	__end_of_Goto_Short_Set-_Goto_Short_Set
	
_Goto_Short_Set:	
	opt	stack 1
; Regs used in _Goto_Short_Set: [wreg+status,2+status,0+pclath+cstack]
	line	324
	
l24141:	
;pwm_heat.c: 324: flag_1._bit._bit2=0;
	bcf	status, 5	;RP0=0, select bank0
	bcf	(_flag_1),2
	line	325
	
l24143:	
;pwm_heat.c: 325: PWM_ALL_Off();
	fcall	_PWM_ALL_Off
	line	326
	
l24145:	
;pwm_heat.c: 326: FlagSmoke = 0xAA55;
	movlw	low(0AA55h)
	bsf	status, 5	;RP0=1, select bank1
	movwf	(_FlagSmoke)^080h	;volatile
	movlw	high(0AA55h)
	movwf	((_FlagSmoke)^080h)+1	;volatile
	line	327
	
l24147:	
;pwm_heat.c: 327: HeatStep=HEAT_STEP_OFF;
	bcf	status, 5	;RP0=0, select bank0
	clrf	(_HeatStep)
	line	328
	
l24149:	
;pwm_heat.c: 328: UI_Index_Set(UI_SHORT,(unsigned int)(2*100));
	movlw	0C8h
	movwf	(?_UI_Index_Set)
	clrf	(?_UI_Index_Set+1)
	movlw	(0Ah)
	fcall	_UI_Index_Set
	line	329
	
l24151:	
;pwm_heat.c: 329: flag_1._bit._bit1=0;
	bcf	(_flag_1),1
	line	330
	
l15150:	
	return
	opt stack 0
GLOBAL	__end_of_Goto_Short_Set
	__end_of_Goto_Short_Set:
;; =============== function _Goto_Short_Set ends ============

	signat	_Goto_Short_Set,88
	global	_Dis_ChargerIn
psect	text1407,local,class=CODE,delta=2
global __ptext1407
__ptext1407:

;; *************** function _Dis_ChargerIn *****************
;; Defined at:
;;		line 367 in file "E:\LT\Learn_project\TM56F8152\VS-325\display.c"
;; Parameters:    Size  Location     Type
;;		None
;; Auto vars:     Size  Location     Type
;;		None
;; Return value:  Size  Location     Type
;;		None               void
;; Registers used:
;;		wreg, fsr0l, fsr0h, status,2, status,0, pclath, cstack
;; Tracked objects:
;;		On entry : 60/0
;;		On exit  : 60/0
;;		Unchanged: FFE9F/0
;; Data sizes:     COMMON   BANK0   BANK3   BANK1   BANK2
;;      Params:         0       0       0       0       0
;;      Locals:         0       0       0       0       0
;;      Temps:          0       0       0       0       0
;;      Totals:         0       0       0       0       0
;;Total ram usage:        0 bytes
;; Hardware stack levels used:    1
;; Hardware stack levels required when called:    4
;; This function calls:
;;		_LED_All_Set
;; This function is called by:
;;		_lcd_mcg
;; This function uses a non-reentrant model
;;
psect	text1407
	file	"E:\LT\Learn_project\TM56F8152\VS-325\display.c"
	line	367
	global	__size_of_Dis_ChargerIn
	__size_of_Dis_ChargerIn	equ	__end_of_Dis_ChargerIn-_Dis_ChargerIn
	
_Dis_ChargerIn:	
	opt	stack 1
; Regs used in _Dis_ChargerIn: [wreg-fsr0h+status,2+status,0+pclath+cstack]
	line	368
	
l24057:	
;display.c: 368: switch (ui_step)
	goto	l24139
	line	372
	
l24059:	
;display.c: 371: {
;display.c: 372: LED_All_Set(0x00);
	movlw	(0)
	fcall	_LED_All_Set
	line	373
	
l24061:	
;display.c: 373: ui_step++;
	incf	(_ui_step),f
	line	374
	
l24063:	
;display.c: 374: Dis_Charge_Step=0;
	clrf	(_Dis_Charge_Step)
	line	375
	
l24065:	
;display.c: 375: ui_step_cnt=0;
	clrf	(_ui_step_cnt)
	clrf	(_ui_step_cnt+1)
	line	376
	
l24067:	
;display.c: 376: ui_step_cnt2=0;
	clrf	(_ui_step_cnt2)
	clrf	(_ui_step_cnt2+1)
	line	378
;display.c: 377: }
;display.c: 378: break;
	goto	l8374
	line	381
	
l24069:	
;display.c: 380: {
;display.c: 381: ui_step_cnt++;
	incf	(_ui_step_cnt),f
	skipnz
	incf	(_ui_step_cnt+1),f
	line	382
;display.c: 382: ui_step_cnt2++;
	incf	(_ui_step_cnt2),f
	skipnz
	incf	(_ui_step_cnt2+1),f
	line	383
	
l24071:	
;display.c: 383: if(Dis_Charge_Step < 2)
	movlw	(02h)
	subwf	(_Dis_Charge_Step),w
	skipnc
	goto	u6891
	goto	u6890
u6891:
	goto	l24131
u6890:
	line	385
	
l24073:	
;display.c: 384: {
;display.c: 385: if(ui_step_cnt<1*50){LED_Data[5].Data_bit.bit0=1;}
	movlw	high(032h)
	subwf	(_ui_step_cnt+1),w
	movlw	low(032h)
	skipnz
	subwf	(_ui_step_cnt),w
	skipnc
	goto	u6901
	goto	u6900
u6901:
	goto	l24077
u6900:
	
l24075:	
	bsf	0+(_LED_Data)+05h,0
	goto	l24083
	line	386
	
l24077:	
;display.c: 386: else if(ui_step_cnt<2*50){LED_Data[5].Data_bit.bit0=0;}
	movlw	high(064h)
	subwf	(_ui_step_cnt+1),w
	movlw	low(064h)
	skipnz
	subwf	(_ui_step_cnt),w
	skipnc
	goto	u6911
	goto	u6910
u6911:
	goto	l24081
u6910:
	
l24079:	
	bcf	0+(_LED_Data)+05h,0
	goto	l24083
	line	387
	
l24081:	
;display.c: 387: else {ui_step_cnt=0;}
	clrf	(_ui_step_cnt)
	clrf	(_ui_step_cnt+1)
	line	389
	
l24083:	
;display.c: 389: if(BAT_Level<50)
	movlw	(032h)
	subwf	(_BAT_Level),w	;volatile
	skipnc
	goto	u6921
	goto	u6920
u6921:
	goto	l24103
u6920:
	line	391
	
l24085:	
;display.c: 390: {
;display.c: 391: if(ui_step_cnt2<1*62){LED_Data[5].Data_bit.bit1=1;LED_Data[5].Data_bit.bit2=0;LED_Data[5].Data_bit.bit3=0;LED_Data[5].Data_bit.bit4=0;}
	movlw	high(03Eh)
	subwf	(_ui_step_cnt2+1),w
	movlw	low(03Eh)
	skipnz
	subwf	(_ui_step_cnt2),w
	skipnc
	goto	u6931
	goto	u6930
u6931:
	goto	l24089
u6930:
	
l24087:	
	bsf	0+(_LED_Data)+05h,1
	bcf	0+(_LED_Data)+05h,2
	bcf	0+(_LED_Data)+05h,3
	bcf	0+(_LED_Data)+05h,4
	goto	l8374
	line	392
	
l24089:	
;display.c: 392: else if(ui_step_cnt2<2*62){LED_Data[5].Data_bit.bit1=1;LED_Data[5].Data_bit.bit2=1;LED_Data[5].Data_bit.bit3=0;LED_Data[5].Data_bit.bit4=0;}
	movlw	high(07Ch)
	subwf	(_ui_step_cnt2+1),w
	movlw	low(07Ch)
	skipnz
	subwf	(_ui_step_cnt2),w
	skipnc
	goto	u6941
	goto	u6940
u6941:
	goto	l24093
u6940:
	
l24091:	
	bsf	0+(_LED_Data)+05h,1
	bsf	0+(_LED_Data)+05h,2
	bcf	0+(_LED_Data)+05h,3
	bcf	0+(_LED_Data)+05h,4
	goto	l8374
	line	393
	
l24093:	
;display.c: 393: else if(ui_step_cnt2<3*62){LED_Data[5].Data_bit.bit1=1;LED_Data[5].Data_bit.bit2=1;LED_Data[5].Data_bit.bit3=1;LED_Data[5].Data_bit.bit4=0;}
	movlw	high(0BAh)
	subwf	(_ui_step_cnt2+1),w
	movlw	low(0BAh)
	skipnz
	subwf	(_ui_step_cnt2),w
	skipnc
	goto	u6951
	goto	u6950
u6951:
	goto	l24097
u6950:
	
l24095:	
	bsf	0+(_LED_Data)+05h,1
	bsf	0+(_LED_Data)+05h,2
	bsf	0+(_LED_Data)+05h,3
	bcf	0+(_LED_Data)+05h,4
	goto	l8374
	line	394
	
l24097:	
;display.c: 394: else if(ui_step_cnt2<4*62){LED_Data[5].Data_bit.bit1=1;LED_Data[5].Data_bit.bit2=1;LED_Data[5].Data_bit.bit3=1;LED_Data[5].Data_bit.bit4=1;}
	movlw	high(0F8h)
	subwf	(_ui_step_cnt2+1),w
	movlw	low(0F8h)
	skipnz
	subwf	(_ui_step_cnt2),w
	skipnc
	goto	u6961
	goto	u6960
u6961:
	goto	l24067
u6960:
	
l24099:	
	bsf	0+(_LED_Data)+05h,1
	bsf	0+(_LED_Data)+05h,2
	bsf	0+(_LED_Data)+05h,3
	bsf	0+(_LED_Data)+05h,4
	goto	l8374
	line	397
	
l24103:	
;display.c: 397: else if(BAT_Level<75)
	movlw	(04Bh)
	subwf	(_BAT_Level),w	;volatile
	skipnc
	goto	u6971
	goto	u6970
u6971:
	goto	l24119
u6970:
	line	399
	
l24105:	
;display.c: 398: {
;display.c: 399: if(ui_step_cnt2<1*62){LED_Data[5].Data_bit.bit1=1;LED_Data[5].Data_bit.bit2=1;LED_Data[5].Data_bit.bit3=0;LED_Data[5].Data_bit.bit4=0;}
	movlw	high(03Eh)
	subwf	(_ui_step_cnt2+1),w
	movlw	low(03Eh)
	skipnz
	subwf	(_ui_step_cnt2),w
	skipnc
	goto	u6981
	goto	u6980
u6981:
	goto	l24109
u6980:
	goto	l24091
	line	400
	
l24109:	
;display.c: 400: else if(ui_step_cnt2<2*62){LED_Data[5].Data_bit.bit1=1;LED_Data[5].Data_bit.bit2=1;LED_Data[5].Data_bit.bit3=1;LED_Data[5].Data_bit.bit4=0;}
	movlw	high(07Ch)
	subwf	(_ui_step_cnt2+1),w
	movlw	low(07Ch)
	skipnz
	subwf	(_ui_step_cnt2),w
	skipnc
	goto	u6991
	goto	u6990
u6991:
	goto	l24113
u6990:
	goto	l24095
	line	401
	
l24113:	
;display.c: 401: else if(ui_step_cnt2<3*62){LED_Data[5].Data_bit.bit1=1;LED_Data[5].Data_bit.bit2=1;LED_Data[5].Data_bit.bit3=1;LED_Data[5].Data_bit.bit4=1;}
	movlw	high(0BAh)
	subwf	(_ui_step_cnt2+1),w
	movlw	low(0BAh)
	skipnz
	subwf	(_ui_step_cnt2),w
	skipnc
	goto	u7001
	goto	u7000
u7001:
	goto	l24067
u7000:
	goto	l24099
	line	404
	
l24119:	
;display.c: 404: else if(BAT_Level<100)
	movlw	(064h)
	subwf	(_BAT_Level),w	;volatile
	skipnc
	goto	u7011
	goto	u7010
u7011:
	goto	l8356
u7010:
	line	406
	
l24121:	
;display.c: 405: {
;display.c: 406: if(ui_step_cnt2<1*62){LED_Data[5].Data_bit.bit1=1;LED_Data[5].Data_bit.bit2=1;LED_Data[5].Data_bit.bit3=1;LED_Data[5].Data_bit.bit4=0;}
	movlw	high(03Eh)
	subwf	(_ui_step_cnt2+1),w
	movlw	low(03Eh)
	skipnz
	subwf	(_ui_step_cnt2),w
	skipnc
	goto	u7021
	goto	u7020
u7021:
	goto	l24125
u7020:
	goto	l24095
	line	407
	
l24125:	
;display.c: 407: else if(ui_step_cnt2<2*62){LED_Data[5].Data_bit.bit1=1;LED_Data[5].Data_bit.bit2=1;LED_Data[5].Data_bit.bit3=1;LED_Data[5].Data_bit.bit4=1;}
	movlw	high(07Ch)
	subwf	(_ui_step_cnt2+1),w
	movlw	low(07Ch)
	skipnz
	subwf	(_ui_step_cnt2),w
	skipnc
	goto	u7031
	goto	u7030
u7031:
	goto	l24067
u7030:
	goto	l24099
	line	410
	
l8356:	
;display.c: 409: }
;display.c: 410: }
	goto	l8374
	line	411
	
l24131:	
;display.c: 411: else if(Dis_Charge_Step == 2)
	movf	(_Dis_Charge_Step),w
	xorlw	02h
	skipz
	goto	u7041
	goto	u7040
u7041:
	goto	l24135
u7040:
	line	413
	
l24133:	
;display.c: 412: {
;display.c: 413: {LED_Data[5].Data_bit.bit1 = 1; LED_Data[5].Data_bit.bit2 = 1; LED_Data[5].Data_bit.bit3 = 1; LED_Data[5].Data_bit.bit4 = 1;};
	bsf	0+(_LED_Data)+05h,1
	bsf	0+(_LED_Data)+05h,2
	bsf	0+(_LED_Data)+05h,3
	bsf	0+(_LED_Data)+05h,4
	line	414
;display.c: 414: {LED_Data[5].Data_bit.bit0 = 1;};
	bsf	0+(_LED_Data)+05h,0
	line	415
;display.c: 415: }
	goto	l8374
	line	418
	
l24135:	
;display.c: 416: else
;display.c: 417: {
;display.c: 418: LED_All_Set(0x00);
	movlw	(0)
	fcall	_LED_All_Set
	goto	l8374
	line	368
	
l24139:	
	movf	(_ui_step),w
	; Switch size 1, requested type "space"
; Number of cases is 2, Range of values is 0 to 1
; switch strategies available:
; Name         Instructions Cycles
; simple_byte            7     4 (average)
; direct_byte           11     7 (fixed)
; jumptable            260     6 (fixed)
; rangetable             6     6 (fixed)
; spacedrange           10     9 (fixed)
; locatedrange           2     3 (fixed)
;	Chosen strategy is simple_byte

	opt asmopt_off
	xorlw	0^0	; case 0
	skipnz
	goto	l24059
	xorlw	1^0	; case 1
	skipnz
	goto	l24069
	goto	l8374
	opt asmopt_on

	line	424
	
l8374:	
	return
	opt stack 0
GLOBAL	__end_of_Dis_ChargerIn
	__end_of_Dis_ChargerIn:
;; =============== function _Dis_ChargerIn ends ============

	signat	_Dis_ChargerIn,88
	global	_Dis_Smoke_TimeOut
psect	text1408,local,class=CODE,delta=2
global __ptext1408
__ptext1408:

;; *************** function _Dis_Smoke_TimeOut *****************
;; Defined at:
;;		line 324 in file "E:\LT\Learn_project\TM56F8152\VS-325\display.c"
;; Parameters:    Size  Location     Type
;;		None
;; Auto vars:     Size  Location     Type
;;  i               1    2[BANK0 ] unsigned char 
;; Return value:  Size  Location     Type
;;                  1    wreg      unsigned char 
;; Registers used:
;;		wreg, fsr0l, fsr0h, status,2, status,0, pclath, cstack
;; Tracked objects:
;;		On entry : 60/0
;;		On exit  : 60/0
;;		Unchanged: FFE9F/0
;; Data sizes:     COMMON   BANK0   BANK3   BANK1   BANK2
;;      Params:         0       0       0       0       0
;;      Locals:         0       1       0       0       0
;;      Temps:          0       0       0       0       0
;;      Totals:         0       1       0       0       0
;;Total ram usage:        1 bytes
;; Hardware stack levels used:    1
;; Hardware stack levels required when called:    4
;; This function calls:
;;		_LED_All_Set
;; This function is called by:
;;		_lcd_mcg
;; This function uses a non-reentrant model
;;
psect	text1408
	file	"E:\LT\Learn_project\TM56F8152\VS-325\display.c"
	line	324
	global	__size_of_Dis_Smoke_TimeOut
	__size_of_Dis_Smoke_TimeOut	equ	__end_of_Dis_Smoke_TimeOut-_Dis_Smoke_TimeOut
	
_Dis_Smoke_TimeOut:	
	opt	stack 1
; Regs used in _Dis_Smoke_TimeOut: [wreg-fsr0h+status,2+status,0+pclath+cstack]
	line	325
	
l23975:	
;display.c: 325: unsigned char i = 0;
	clrf	(Dis_Smoke_TimeOut@i)
	line	326
;display.c: 326: switch (ui_step)
	goto	l24051
	line	330
	
l23977:	
;display.c: 329: {
;display.c: 330: LED_All_Set(0x00);
	movlw	(0)
	fcall	_LED_All_Set
	line	331
	
l23979:	
;display.c: 331: ui_step++;
	incf	(_ui_step),f
	line	332
	
l23981:	
;display.c: 332: ui_step_cnt = 0;
	clrf	(_ui_step_cnt)
	clrf	(_ui_step_cnt+1)
	line	334
;display.c: 333: }
;display.c: 334: break;
	goto	l24053
	line	337
	
l23983:	
;display.c: 336: {
;display.c: 337: ui_step_cnt++;
	incf	(_ui_step_cnt),f
	skipnz
	incf	(_ui_step_cnt+1),f
	line	338
	
l23985:	
;display.c: 338: if (ui_step_cnt<1*30){LED_All_Set(0xff);}
	movlw	high(01Eh)
	subwf	(_ui_step_cnt+1),w
	movlw	low(01Eh)
	skipnz
	subwf	(_ui_step_cnt),w
	skipnc
	goto	u6731
	goto	u6730
u6731:
	goto	l23989
u6730:
	
l23987:	
	movlw	(0FFh)
	fcall	_LED_All_Set
	goto	l24053
	line	339
	
l23989:	
;display.c: 339: else if(ui_step_cnt<2*30){LED_All_Set(0x00);}
	movlw	high(03Ch)
	subwf	(_ui_step_cnt+1),w
	movlw	low(03Ch)
	skipnz
	subwf	(_ui_step_cnt),w
	skipnc
	goto	u6741
	goto	u6740
u6741:
	goto	l23993
u6740:
	
l23991:	
	movlw	(0)
	fcall	_LED_All_Set
	goto	l24053
	line	340
	
l23993:	
;display.c: 340: else if(ui_step_cnt<3*30){LED_All_Set(0xff);}
	movlw	high(05Ah)
	subwf	(_ui_step_cnt+1),w
	movlw	low(05Ah)
	skipnz
	subwf	(_ui_step_cnt),w
	skipnc
	goto	u6751
	goto	u6750
u6751:
	goto	l23997
u6750:
	
l23995:	
	movlw	(0FFh)
	fcall	_LED_All_Set
	goto	l24053
	line	341
	
l23997:	
;display.c: 341: else if(ui_step_cnt<4*30){LED_All_Set(0x00);}
	movlw	high(078h)
	subwf	(_ui_step_cnt+1),w
	movlw	low(078h)
	skipnz
	subwf	(_ui_step_cnt),w
	skipnc
	goto	u6761
	goto	u6760
u6761:
	goto	l24001
u6760:
	
l23999:	
	movlw	(0)
	fcall	_LED_All_Set
	goto	l24053
	line	342
	
l24001:	
;display.c: 342: else if(ui_step_cnt<5*30){LED_All_Set(0xff);}
	movlw	high(096h)
	subwf	(_ui_step_cnt+1),w
	movlw	low(096h)
	skipnz
	subwf	(_ui_step_cnt),w
	skipnc
	goto	u6771
	goto	u6770
u6771:
	goto	l24005
u6770:
	
l24003:	
	movlw	(0FFh)
	fcall	_LED_All_Set
	goto	l24053
	line	343
	
l24005:	
;display.c: 343: else if(ui_step_cnt<6*30){LED_All_Set(0x00);}
	movlw	high(0B4h)
	subwf	(_ui_step_cnt+1),w
	movlw	low(0B4h)
	skipnz
	subwf	(_ui_step_cnt),w
	skipnc
	goto	u6781
	goto	u6780
u6781:
	goto	l24009
u6780:
	
l24007:	
	movlw	(0)
	fcall	_LED_All_Set
	goto	l24053
	line	344
	
l24009:	
;display.c: 344: else if(ui_step_cnt<7*30){LED_All_Set(0xff);}
	movlw	high(0D2h)
	subwf	(_ui_step_cnt+1),w
	movlw	low(0D2h)
	skipnz
	subwf	(_ui_step_cnt),w
	skipnc
	goto	u6791
	goto	u6790
u6791:
	goto	l24013
u6790:
	
l24011:	
	movlw	(0FFh)
	fcall	_LED_All_Set
	goto	l24053
	line	345
	
l24013:	
;display.c: 345: else if(ui_step_cnt<8*30){LED_All_Set(0x00);}
	movlw	high(0F0h)
	subwf	(_ui_step_cnt+1),w
	movlw	low(0F0h)
	skipnz
	subwf	(_ui_step_cnt),w
	skipnc
	goto	u6801
	goto	u6800
u6801:
	goto	l24017
u6800:
	
l24015:	
	movlw	(0)
	fcall	_LED_All_Set
	goto	l24053
	line	346
	
l24017:	
;display.c: 346: else if(ui_step_cnt<9*30){LED_All_Set(0xff);}
	movlw	high(010Eh)
	subwf	(_ui_step_cnt+1),w
	movlw	low(010Eh)
	skipnz
	subwf	(_ui_step_cnt),w
	skipnc
	goto	u6811
	goto	u6810
u6811:
	goto	l24021
u6810:
	
l24019:	
	movlw	(0FFh)
	fcall	_LED_All_Set
	goto	l24053
	line	347
	
l24021:	
;display.c: 347: else if(ui_step_cnt<10*30){LED_All_Set(0x00);}
	movlw	high(012Ch)
	subwf	(_ui_step_cnt+1),w
	movlw	low(012Ch)
	skipnz
	subwf	(_ui_step_cnt),w
	skipnc
	goto	u6821
	goto	u6820
u6821:
	goto	l24025
u6820:
	
l24023:	
	movlw	(0)
	fcall	_LED_All_Set
	goto	l24053
	line	348
	
l24025:	
;display.c: 348: else if(ui_step_cnt<11*30){LED_All_Set(0xff);}
	movlw	high(014Ah)
	subwf	(_ui_step_cnt+1),w
	movlw	low(014Ah)
	skipnz
	subwf	(_ui_step_cnt),w
	skipnc
	goto	u6831
	goto	u6830
u6831:
	goto	l24029
u6830:
	
l24027:	
	movlw	(0FFh)
	fcall	_LED_All_Set
	goto	l24053
	line	349
	
l24029:	
;display.c: 349: else if(ui_step_cnt<12*30){LED_All_Set(0x00);}
	movlw	high(0168h)
	subwf	(_ui_step_cnt+1),w
	movlw	low(0168h)
	skipnz
	subwf	(_ui_step_cnt),w
	skipnc
	goto	u6841
	goto	u6840
u6841:
	goto	l24033
u6840:
	
l24031:	
	movlw	(0)
	fcall	_LED_All_Set
	goto	l24053
	line	350
	
l24033:	
;display.c: 350: else if(ui_step_cnt<13*30){LED_All_Set(0xff);}
	movlw	high(0186h)
	subwf	(_ui_step_cnt+1),w
	movlw	low(0186h)
	skipnz
	subwf	(_ui_step_cnt),w
	skipnc
	goto	u6851
	goto	u6850
u6851:
	goto	l24037
u6850:
	
l24035:	
	movlw	(0FFh)
	fcall	_LED_All_Set
	goto	l24053
	line	351
	
l24037:	
;display.c: 351: else if(ui_step_cnt<14*30){LED_All_Set(0x00);}
	movlw	high(01A4h)
	subwf	(_ui_step_cnt+1),w
	movlw	low(01A4h)
	skipnz
	subwf	(_ui_step_cnt),w
	skipnc
	goto	u6861
	goto	u6860
u6861:
	goto	l24041
u6860:
	
l24039:	
	movlw	(0)
	fcall	_LED_All_Set
	goto	l24053
	line	352
	
l24041:	
;display.c: 352: else if(ui_step_cnt<15*30){LED_All_Set(0xff);}
	movlw	high(01C2h)
	subwf	(_ui_step_cnt+1),w
	movlw	low(01C2h)
	skipnz
	subwf	(_ui_step_cnt),w
	skipnc
	goto	u6871
	goto	u6870
u6871:
	goto	l24045
u6870:
	
l24043:	
	movlw	(0FFh)
	fcall	_LED_All_Set
	goto	l24053
	line	353
	
l24045:	
;display.c: 353: else if(ui_step_cnt<16*30){LED_All_Set(0x00);}
	movlw	high(01E0h)
	subwf	(_ui_step_cnt+1),w
	movlw	low(01E0h)
	skipnz
	subwf	(_ui_step_cnt),w
	skipnc
	goto	u6881
	goto	u6880
u6881:
	goto	l8332
u6880:
	
l24047:	
	movlw	(0)
	fcall	_LED_All_Set
	goto	l24053
	line	354
	
l8332:	
;display.c: 354: else {i=1;}
	clrf	(Dis_Smoke_TimeOut@i)
	incf	(Dis_Smoke_TimeOut@i),f
	goto	l24053
	line	326
	
l24051:	
	movf	(_ui_step),w
	; Switch size 1, requested type "space"
; Number of cases is 2, Range of values is 0 to 1
; switch strategies available:
; Name         Instructions Cycles
; simple_byte            7     4 (average)
; direct_byte           11     7 (fixed)
; jumptable            260     6 (fixed)
; rangetable             6     6 (fixed)
; spacedrange           10     9 (fixed)
; locatedrange           2     3 (fixed)
;	Chosen strategy is simple_byte

	opt asmopt_off
	xorlw	0^0	; case 0
	skipnz
	goto	l23977
	xorlw	1^0	; case 1
	skipnz
	goto	l23983
	goto	l24053
	opt asmopt_on

	line	360
	
l24053:	
;display.c: 360: return i;
	movf	(Dis_Smoke_TimeOut@i),w
	line	361
	
l8335:	
	return
	opt stack 0
GLOBAL	__end_of_Dis_Smoke_TimeOut
	__end_of_Dis_Smoke_TimeOut:
;; =============== function _Dis_Smoke_TimeOut ends ============

	signat	_Dis_Smoke_TimeOut,89
	global	_Dis_Smoke
psect	text1409,local,class=CODE,delta=2
global __ptext1409
__ptext1409:

;; *************** function _Dis_Smoke *****************
;; Defined at:
;;		line 239 in file "E:\LT\Learn_project\TM56F8152\VS-325\display.c"
;; Parameters:    Size  Location     Type
;;		None
;; Auto vars:     Size  Location     Type
;;		None
;; Return value:  Size  Location     Type
;;		None               void
;; Registers used:
;;		wreg, fsr0l, fsr0h, status,2, status,0, pclath, cstack
;; Tracked objects:
;;		On entry : 60/0
;;		On exit  : 40/0
;;		Unchanged: FFE9F/0
;; Data sizes:     COMMON   BANK0   BANK3   BANK1   BANK2
;;      Params:         0       0       0       0       0
;;      Locals:         0       0       0       0       0
;;      Temps:          0       0       0       0       0
;;      Totals:         0       0       0       0       0
;;Total ram usage:        0 bytes
;; Hardware stack levels used:    1
;; Hardware stack levels required when called:    4
;; This function calls:
;;		_LED_All_Set
;;		_UI_Index_Set
;; This function is called by:
;;		_lcd_mcg
;; This function uses a non-reentrant model
;;
psect	text1409
	file	"E:\LT\Learn_project\TM56F8152\VS-325\display.c"
	line	239
	global	__size_of_Dis_Smoke
	__size_of_Dis_Smoke	equ	__end_of_Dis_Smoke-_Dis_Smoke
	
_Dis_Smoke:	
	opt	stack 1
; Regs used in _Dis_Smoke: [wreg-fsr0h+status,2+status,0+pclath+cstack]
	line	241
	
l23869:	
;display.c: 241: switch(ui_step)
	goto	l23973
	line	245
	
l23871:	
;display.c: 244: {
;display.c: 245: LED_All_Set(0x00);
	movlw	(0)
	fcall	_LED_All_Set
	line	246
	
l23873:	
;display.c: 246: ui_step++;
	incf	(_ui_step),f
	line	247
	
l23875:	
;display.c: 247: ui_step_cnt = 0;
	clrf	(_ui_step_cnt)
	clrf	(_ui_step_cnt+1)
	line	248
	
l23877:	
;display.c: 248: ui_step_cnt2 = 0;
	clrf	(_ui_step_cnt2)
	clrf	(_ui_step_cnt2+1)
	line	249
	
l23879:	
;display.c: 249: ui_step_cnt3 = 0;
	bsf	status, 5	;RP0=1, select bank1
	clrf	(_ui_step_cnt3)^080h
	clrf	(_ui_step_cnt3+1)^080h
	line	251
;display.c: 250: }
;display.c: 251: break;
	goto	l8285
	line	254
	
l23881:	
;display.c: 253: {
;display.c: 254: ui_step_cnt++;
	incf	(_ui_step_cnt),f
	skipnz
	incf	(_ui_step_cnt+1),f
	line	255
;display.c: 255: ui_step_cnt2++;
	incf	(_ui_step_cnt2),f
	skipnz
	incf	(_ui_step_cnt2+1),f
	line	256
	
l23883:	
;display.c: 256: if(flag_1._bit._bit3 == 0) ui_step_cnt3++;
	btfsc	(_flag_1),3
	goto	u6521
	goto	u6520
u6521:
	goto	l23887
u6520:
	
l23885:	
	bsf	status, 5	;RP0=1, select bank1
	incf	(_ui_step_cnt3)^080h,f
	skipnz
	incf	(_ui_step_cnt3+1)^080h,f
	line	258
	
l23887:	
;display.c: 258: if (ui_step_cnt<1*50){LED_Data[1].Data_bit.bit1=0;LED_Data[1].Data_bit.bit0=1;}
	movlw	high(032h)
	subwf	(_ui_step_cnt+1),w
	movlw	low(032h)
	skipnz
	subwf	(_ui_step_cnt),w
	skipnc
	goto	u6531
	goto	u6530
u6531:
	goto	l23891
u6530:
	
l23889:	
	bcf	status, 5	;RP0=0, select bank0
	bcf	0+(_LED_Data)+01h,1
	bsf	0+(_LED_Data)+01h,0
	goto	l23929
	line	259
	
l23891:	
;display.c: 259: else if(ui_step_cnt<2*50){LED_Data[1].Data_bit.bit0=0;LED_Data[2].Data_bit.bit4=1;}
	movlw	high(064h)
	subwf	(_ui_step_cnt+1),w
	movlw	low(064h)
	skipnz
	subwf	(_ui_step_cnt),w
	skipnc
	goto	u6541
	goto	u6540
u6541:
	goto	l23895
u6540:
	
l23893:	
	bcf	status, 5	;RP0=0, select bank0
	bcf	0+(_LED_Data)+01h,0
	bsf	0+(_LED_Data)+02h,4
	goto	l23929
	line	260
	
l23895:	
;display.c: 260: else if(ui_step_cnt<3*50){LED_Data[2].Data_bit.bit4=0;LED_Data[2].Data_bit.bit3=1;}
	movlw	high(096h)
	subwf	(_ui_step_cnt+1),w
	movlw	low(096h)
	skipnz
	subwf	(_ui_step_cnt),w
	skipnc
	goto	u6551
	goto	u6550
u6551:
	goto	l23899
u6550:
	
l23897:	
	bcf	status, 5	;RP0=0, select bank0
	bcf	0+(_LED_Data)+02h,4
	bsf	0+(_LED_Data)+02h,3
	goto	l23929
	line	261
	
l23899:	
;display.c: 261: else if(ui_step_cnt<4*50){LED_Data[2].Data_bit.bit3=0;LED_Data[2].Data_bit.bit2=1;}
	movlw	high(0C8h)
	subwf	(_ui_step_cnt+1),w
	movlw	low(0C8h)
	skipnz
	subwf	(_ui_step_cnt),w
	skipnc
	goto	u6561
	goto	u6560
u6561:
	goto	l23903
u6560:
	
l23901:	
	bcf	status, 5	;RP0=0, select bank0
	bcf	0+(_LED_Data)+02h,3
	bsf	0+(_LED_Data)+02h,2
	goto	l23929
	line	262
	
l23903:	
;display.c: 262: else if(ui_step_cnt<5*50){LED_Data[2].Data_bit.bit2=0;LED_Data[2].Data_bit.bit1=1;}
	movlw	high(0FAh)
	subwf	(_ui_step_cnt+1),w
	movlw	low(0FAh)
	skipnz
	subwf	(_ui_step_cnt),w
	skipnc
	goto	u6571
	goto	u6570
u6571:
	goto	l23907
u6570:
	
l23905:	
	bcf	status, 5	;RP0=0, select bank0
	bcf	0+(_LED_Data)+02h,2
	bsf	0+(_LED_Data)+02h,1
	goto	l23929
	line	263
	
l23907:	
;display.c: 263: else if(ui_step_cnt<6*50){LED_Data[2].Data_bit.bit1=0;LED_Data[2].Data_bit.bit0=1;}
	movlw	high(012Ch)
	subwf	(_ui_step_cnt+1),w
	movlw	low(012Ch)
	skipnz
	subwf	(_ui_step_cnt),w
	skipnc
	goto	u6581
	goto	u6580
u6581:
	goto	l23911
u6580:
	
l23909:	
	bcf	status, 5	;RP0=0, select bank0
	bcf	0+(_LED_Data)+02h,1
	bsf	0+(_LED_Data)+02h,0
	goto	l23929
	line	264
	
l23911:	
;display.c: 264: else if(ui_step_cnt<7*50){LED_Data[2].Data_bit.bit0=0;LED_Data[1].Data_bit.bit4=1;}
	movlw	high(015Eh)
	subwf	(_ui_step_cnt+1),w
	movlw	low(015Eh)
	skipnz
	subwf	(_ui_step_cnt),w
	skipnc
	goto	u6591
	goto	u6590
u6591:
	goto	l23915
u6590:
	
l23913:	
	bcf	status, 5	;RP0=0, select bank0
	bcf	0+(_LED_Data)+02h,0
	bsf	0+(_LED_Data)+01h,4
	goto	l23929
	line	265
	
l23915:	
;display.c: 265: else if(ui_step_cnt<8*50){LED_Data[1].Data_bit.bit4=0;LED_Data[1].Data_bit.bit3=1;}
	movlw	high(0190h)
	subwf	(_ui_step_cnt+1),w
	movlw	low(0190h)
	skipnz
	subwf	(_ui_step_cnt),w
	skipnc
	goto	u6601
	goto	u6600
u6601:
	goto	l23919
u6600:
	
l23917:	
	bcf	status, 5	;RP0=0, select bank0
	bcf	0+(_LED_Data)+01h,4
	bsf	0+(_LED_Data)+01h,3
	goto	l23929
	line	266
	
l23919:	
;display.c: 266: else if(ui_step_cnt<9*50){LED_Data[1].Data_bit.bit3=0;LED_Data[1].Data_bit.bit2=1;}
	movlw	high(01C2h)
	subwf	(_ui_step_cnt+1),w
	movlw	low(01C2h)
	skipnz
	subwf	(_ui_step_cnt),w
	skipnc
	goto	u6611
	goto	u6610
u6611:
	goto	l23923
u6610:
	
l23921:	
	bcf	status, 5	;RP0=0, select bank0
	bcf	0+(_LED_Data)+01h,3
	bsf	0+(_LED_Data)+01h,2
	goto	l23929
	line	267
	
l23923:	
;display.c: 267: else if(ui_step_cnt<10*50){LED_Data[1].Data_bit.bit2=0;LED_Data[1].Data_bit.bit1=1;}
	movlw	high(01F4h)
	subwf	(_ui_step_cnt+1),w
	movlw	low(01F4h)
	skipnz
	subwf	(_ui_step_cnt),w
	skipnc
	goto	u6621
	goto	u6620
u6621:
	goto	l23927
u6620:
	
l23925:	
	bcf	status, 5	;RP0=0, select bank0
	bcf	0+(_LED_Data)+01h,2
	bsf	0+(_LED_Data)+01h,1
	goto	l23929
	line	268
	
l23927:	
;display.c: 268: else {ui_step_cnt=0;}
	clrf	(_ui_step_cnt)
	clrf	(_ui_step_cnt+1)
	line	270
	
l23929:	
;display.c: 270: if (ui_step_cnt2<1*62){LED_Data[4].Data_bit.bit2=0;LED_Data[3].Data_bit.bit0=1;}
	movlw	high(03Eh)
	subwf	(_ui_step_cnt2+1),w
	movlw	low(03Eh)
	skipnz
	subwf	(_ui_step_cnt2),w
	skipnc
	goto	u6631
	goto	u6630
u6631:
	goto	l23933
u6630:
	
l23931:	
	bcf	status, 5	;RP0=0, select bank0
	bcf	0+(_LED_Data)+04h,2
	bsf	0+(_LED_Data)+03h,0
	goto	l23963
	line	271
	
l23933:	
;display.c: 271: else if(ui_step_cnt2<2*62){LED_Data[3].Data_bit.bit0=0;LED_Data[3].Data_bit.bit1=1;}
	movlw	high(07Ch)
	subwf	(_ui_step_cnt2+1),w
	movlw	low(07Ch)
	skipnz
	subwf	(_ui_step_cnt2),w
	skipnc
	goto	u6641
	goto	u6640
u6641:
	goto	l23937
u6640:
	
l23935:	
	bcf	status, 5	;RP0=0, select bank0
	bcf	0+(_LED_Data)+03h,0
	bsf	0+(_LED_Data)+03h,1
	goto	l23963
	line	272
	
l23937:	
;display.c: 272: else if(ui_step_cnt2<3*62){LED_Data[3].Data_bit.bit1=0;LED_Data[3].Data_bit.bit2=1;}
	movlw	high(0BAh)
	subwf	(_ui_step_cnt2+1),w
	movlw	low(0BAh)
	skipnz
	subwf	(_ui_step_cnt2),w
	skipnc
	goto	u6651
	goto	u6650
u6651:
	goto	l23941
u6650:
	
l23939:	
	bcf	status, 5	;RP0=0, select bank0
	bcf	0+(_LED_Data)+03h,1
	bsf	0+(_LED_Data)+03h,2
	goto	l23963
	line	273
	
l23941:	
;display.c: 273: else if(ui_step_cnt2<4*62){LED_Data[3].Data_bit.bit2=0;LED_Data[3].Data_bit.bit3=1;}
	movlw	high(0F8h)
	subwf	(_ui_step_cnt2+1),w
	movlw	low(0F8h)
	skipnz
	subwf	(_ui_step_cnt2),w
	skipnc
	goto	u6661
	goto	u6660
u6661:
	goto	l23945
u6660:
	
l23943:	
	bcf	status, 5	;RP0=0, select bank0
	bcf	0+(_LED_Data)+03h,2
	bsf	0+(_LED_Data)+03h,3
	goto	l23963
	line	274
	
l23945:	
;display.c: 274: else if(ui_step_cnt2<5*62){LED_Data[3].Data_bit.bit3=0;LED_Data[3].Data_bit.bit4=1;}
	movlw	high(0136h)
	subwf	(_ui_step_cnt2+1),w
	movlw	low(0136h)
	skipnz
	subwf	(_ui_step_cnt2),w
	skipnc
	goto	u6671
	goto	u6670
u6671:
	goto	l23949
u6670:
	
l23947:	
	bcf	status, 5	;RP0=0, select bank0
	bcf	0+(_LED_Data)+03h,3
	bsf	0+(_LED_Data)+03h,4
	goto	l23963
	line	275
	
l23949:	
;display.c: 275: else if(ui_step_cnt2<6*62){LED_Data[3].Data_bit.bit4=0;LED_Data[4].Data_bit.bit0=1;}
	movlw	high(0174h)
	subwf	(_ui_step_cnt2+1),w
	movlw	low(0174h)
	skipnz
	subwf	(_ui_step_cnt2),w
	skipnc
	goto	u6681
	goto	u6680
u6681:
	goto	l23953
u6680:
	
l23951:	
	bcf	status, 5	;RP0=0, select bank0
	bcf	0+(_LED_Data)+03h,4
	bsf	0+(_LED_Data)+04h,0
	goto	l23963
	line	276
	
l23953:	
;display.c: 276: else if(ui_step_cnt2<7*62){LED_Data[4].Data_bit.bit0=0;LED_Data[4].Data_bit.bit1=1;}
	movlw	high(01B2h)
	subwf	(_ui_step_cnt2+1),w
	movlw	low(01B2h)
	skipnz
	subwf	(_ui_step_cnt2),w
	skipnc
	goto	u6691
	goto	u6690
u6691:
	goto	l23957
u6690:
	
l23955:	
	bcf	status, 5	;RP0=0, select bank0
	bcf	0+(_LED_Data)+04h,0
	bsf	0+(_LED_Data)+04h,1
	goto	l23963
	line	277
	
l23957:	
;display.c: 277: else if(ui_step_cnt2<8*62){LED_Data[4].Data_bit.bit1=0;LED_Data[4].Data_bit.bit2=1;}
	movlw	high(01F0h)
	subwf	(_ui_step_cnt2+1),w
	movlw	low(01F0h)
	skipnz
	subwf	(_ui_step_cnt2),w
	skipnc
	goto	u6701
	goto	u6700
u6701:
	goto	l23961
u6700:
	
l23959:	
	bcf	status, 5	;RP0=0, select bank0
	bcf	0+(_LED_Data)+04h,1
	bsf	0+(_LED_Data)+04h,2
	goto	l23963
	line	278
	
l23961:	
;display.c: 278: else {ui_step_cnt2=0;}
	clrf	(_ui_step_cnt2)
	clrf	(_ui_step_cnt2+1)
	line	280
	
l23963:	
;display.c: 280: if(out_mode == 0)
	bcf	status, 5	;RP0=0, select bank0
	movf	(_out_mode),f
	skipz	;volatile
	goto	u6711
	goto	u6710
u6711:
	goto	l8281
u6710:
	line	282
	
l23965:	
;display.c: 281: {
;display.c: 282: {LED_Data[0].Data_bit.bit0 = 1; LED_Data[0].Data_bit.bit1 = 1; LED_Data[0].Data_bit.bit2 = 1;};{LED_Data[0].Data_bit.bit3 = 0; LED_Data[0].Data_bit.bit4 = 0; LED_Data[4].Data_bit.bit4 = 0;};flag_2._bit._bit6 = 0;
	bsf	(_LED_Data),0
	bsf	(_LED_Data),1
	bsf	(_LED_Data),2
	bcf	(_LED_Data),3
	bcf	(_LED_Data),4
	bcf	0+(_LED_Data)+04h,4
	bcf	(_flag_2),6
	line	283
;display.c: 283: }
	goto	l23967
	line	284
	
l8281:	
	line	286
;display.c: 284: else
;display.c: 285: {
;display.c: 286: {LED_Data[0].Data_bit.bit3 = 1; LED_Data[0].Data_bit.bit4 = 1; LED_Data[4].Data_bit.bit4 = 1;};{LED_Data[0].Data_bit.bit0 = 0; LED_Data[0].Data_bit.bit1 = 0; LED_Data[0].Data_bit.bit2 = 0;};flag_2._bit._bit6 = 1;
	bsf	(_LED_Data),3
	bsf	(_LED_Data),4
	bsf	0+(_LED_Data)+04h,4
	bcf	(_LED_Data),0
	bcf	(_LED_Data),1
	bcf	(_LED_Data),2
	bsf	(_flag_2),6
	line	289
	
l23967:	
;display.c: 287: }
;display.c: 289: if(ui_step_cnt3>=300) UI_Index_Set(UI_SMOKE_STOP, (unsigned int)(0*100));
	movlw	high(012Ch)
	bsf	status, 5	;RP0=1, select bank1
	subwf	(_ui_step_cnt3+1)^080h,w
	movlw	low(012Ch)
	skipnz
	subwf	(_ui_step_cnt3)^080h,w
	skipc
	goto	u6721
	goto	u6720
u6721:
	goto	l8285
u6720:
	
l23969:	
	bcf	status, 5	;RP0=0, select bank0
	clrf	(?_UI_Index_Set)
	clrf	(?_UI_Index_Set+1)
	movlw	(04h)
	fcall	_UI_Index_Set
	goto	l8285
	line	241
	
l23973:	
	movf	(_ui_step),w
	; Switch size 1, requested type "space"
; Number of cases is 2, Range of values is 0 to 1
; switch strategies available:
; Name         Instructions Cycles
; simple_byte            7     4 (average)
; direct_byte           11     7 (fixed)
; jumptable            260     6 (fixed)
; rangetable             6     6 (fixed)
; spacedrange           10     9 (fixed)
; locatedrange           2     3 (fixed)
;	Chosen strategy is simple_byte

	opt asmopt_off
	xorlw	0^0	; case 0
	skipnz
	goto	l23871
	xorlw	1^0	; case 1
	skipnz
	goto	l23881
	goto	l8285
	opt asmopt_on

	line	295
	
l8285:	
	return
	opt stack 0
GLOBAL	__end_of_Dis_Smoke
	__end_of_Dis_Smoke:
;; =============== function _Dis_Smoke ends ============

	signat	_Dis_Smoke,88
	global	_Dis_Switch_On
psect	text1410,local,class=CODE,delta=2
global __ptext1410
__ptext1410:

;; *************** function _Dis_Switch_On *****************
;; Defined at:
;;		line 196 in file "E:\LT\Learn_project\TM56F8152\VS-325\display.c"
;; Parameters:    Size  Location     Type
;;		None
;; Auto vars:     Size  Location     Type
;;		None
;; Return value:  Size  Location     Type
;;		None               void
;; Registers used:
;;		wreg, fsr0l, fsr0h, status,2, status,0, pclath, cstack
;; Tracked objects:
;;		On entry : 60/0
;;		On exit  : 60/0
;;		Unchanged: FFE9F/0
;; Data sizes:     COMMON   BANK0   BANK3   BANK1   BANK2
;;      Params:         0       0       0       0       0
;;      Locals:         0       0       0       0       0
;;      Temps:          0       0       0       0       0
;;      Totals:         0       0       0       0       0
;;Total ram usage:        0 bytes
;; Hardware stack levels used:    1
;; Hardware stack levels required when called:    4
;; This function calls:
;;		_LED_All_Set
;;		_Dis_Bat_Level
;; This function is called by:
;;		_lcd_mcg
;; This function uses a non-reentrant model
;;
psect	text1410
	file	"E:\LT\Learn_project\TM56F8152\VS-325\display.c"
	line	196
	global	__size_of_Dis_Switch_On
	__size_of_Dis_Switch_On	equ	__end_of_Dis_Switch_On-_Dis_Switch_On
	
_Dis_Switch_On:	
	opt	stack 1
; Regs used in _Dis_Switch_On: [wreg-fsr0h+status,2+status,0+pclath+cstack]
	line	197
	
l23851:	
;display.c: 197: switch(ui_step)
	goto	l23867
	line	203
	
l23853:	
;display.c: 200: {
;display.c: 203: ui_step++;
	incf	(_ui_step),f
	line	204
	
l23855:	
;display.c: 204: ui_step_cnt = 0;
	clrf	(_ui_step_cnt)
	clrf	(_ui_step_cnt+1)
	line	205
	
l23857:	
;display.c: 205: LED_All_Set(0x00);
	movlw	(0)
	fcall	_LED_All_Set
	line	207
;display.c: 206: }
;display.c: 207: break;
	goto	l8237
	line	210
	
l23859:	
;display.c: 209: {
;display.c: 210: if(out_mode == 0)
	movf	(_out_mode),f
	skipz	;volatile
	goto	u6511
	goto	u6510
u6511:
	goto	l8234
u6510:
	line	212
	
l23861:	
;display.c: 211: {
;display.c: 212: {LED_Data[0].Data_bit.bit0 = 1; LED_Data[0].Data_bit.bit1 = 1; LED_Data[0].Data_bit.bit2 = 1;};{LED_Data[0].Data_bit.bit3 = 0; LED_Data[0].Data_bit.bit4 = 0; LED_Data[4].Data_bit.bit4 = 0;};
	bsf	(_LED_Data),0
	bsf	(_LED_Data),1
	bsf	(_LED_Data),2
	bcf	(_LED_Data),3
	bcf	(_LED_Data),4
	bcf	0+(_LED_Data)+04h,4
	line	213
;display.c: 213: flag_2._bit._bit6 = 0;
	bcf	(_flag_2),6
	line	214
;display.c: 214: }
	goto	l8235
	line	215
	
l8234:	
	line	217
;display.c: 215: else
;display.c: 216: {
;display.c: 217: {LED_Data[0].Data_bit.bit3 = 1; LED_Data[0].Data_bit.bit4 = 1; LED_Data[4].Data_bit.bit4 = 1;};{LED_Data[0].Data_bit.bit0 = 0; LED_Data[0].Data_bit.bit1 = 0; LED_Data[0].Data_bit.bit2 = 0;};
	bsf	(_LED_Data),3
	bsf	(_LED_Data),4
	bsf	0+(_LED_Data)+04h,4
	bcf	(_LED_Data),0
	bcf	(_LED_Data),1
	bcf	(_LED_Data),2
	line	218
;display.c: 218: flag_2._bit._bit6 = 1;
	bsf	(_flag_2),6
	line	219
	
l8235:	
	line	220
;display.c: 219: }
;display.c: 220: {LED_Data[1].Data_bit.bit0 = 1; LED_Data[1].Data_bit.bit1 = 1; LED_Data[1].Data_bit.bit2 = 1; LED_Data[1].Data_bit.bit3 = 1; LED_Data[1].Data_bit.bit4 = 1; LED_Data[2].Data_bit.bit0 = 1; LED_Data[2].Data_bit.bit1 = 1; LED_Data[2].Data_bit.bit2 = 1; L
	bsf	0+(_LED_Data)+01h,0
	bsf	0+(_LED_Data)+01h,1
	bsf	0+(_LED_Data)+01h,2
	bsf	0+(_LED_Data)+01h,3
	bsf	0+(_LED_Data)+01h,4
	bsf	0+(_LED_Data)+02h,0
	bsf	0+(_LED_Data)+02h,1
	bsf	0+(_LED_Data)+02h,2
	bsf	0+(_LED_Data)+02h,3
	bsf	0+(_LED_Data)+02h,4
	line	221
;display.c: 221: {LED_Data[3].Data_bit.bit0 = 1; LED_Data[3].Data_bit.bit1 = 1; LED_Data[3].Data_bit.bit2 = 1; LED_Data[3].Data_bit.bit3 = 1; LED_Data[3].Data_bit.bit4 = 1; LED_Data[4].Data_bit.bit0 = 1; LED_Data[4].Data_bit.bit1 = 1; LED_Data[4].Data_bit.bit2 = 1;};
	bsf	0+(_LED_Data)+03h,0
	bsf	0+(_LED_Data)+03h,1
	bsf	0+(_LED_Data)+03h,2
	bsf	0+(_LED_Data)+03h,3
	bsf	0+(_LED_Data)+03h,4
	bsf	0+(_LED_Data)+04h,0
	bsf	0+(_LED_Data)+04h,1
	bsf	0+(_LED_Data)+04h,2
	line	222
;display.c: 222: {LED_Data[4].Data_bit.bit3 = 1;};
	bsf	0+(_LED_Data)+04h,3
	line	223
;display.c: 223: {LED_Data[5].Data_bit.bit0 = 1;};
	bsf	0+(_LED_Data)+05h,0
	line	224
	
l23863:	
;display.c: 224: Dis_Bat_Level(BAT_Level);
	movf	(_BAT_Level),w	;volatile
	fcall	_Dis_Bat_Level
	line	226
;display.c: 225: }
;display.c: 226: break;
	goto	l8237
	line	197
	
l23867:	
	movf	(_ui_step),w
	; Switch size 1, requested type "space"
; Number of cases is 2, Range of values is 0 to 1
; switch strategies available:
; Name         Instructions Cycles
; simple_byte            7     4 (average)
; direct_byte           11     7 (fixed)
; jumptable            260     6 (fixed)
; rangetable             6     6 (fixed)
; spacedrange           10     9 (fixed)
; locatedrange           2     3 (fixed)
;	Chosen strategy is simple_byte

	opt asmopt_off
	xorlw	0^0	; case 0
	skipnz
	goto	l23853
	xorlw	1^0	; case 1
	skipnz
	goto	l23859
	goto	l8237
	opt asmopt_on

	line	231
	
l8237:	
	return
	opt stack 0
GLOBAL	__end_of_Dis_Switch_On
	__end_of_Dis_Switch_On:
;; =============== function _Dis_Switch_On ends ============

	signat	_Dis_Switch_On,88
	global	_Dis_PowerUp
psect	text1411,local,class=CODE,delta=2
global __ptext1411
__ptext1411:

;; *************** function _Dis_PowerUp *****************
;; Defined at:
;;		line 101 in file "E:\LT\Learn_project\TM56F8152\VS-325\display.c"
;; Parameters:    Size  Location     Type
;;		None
;; Auto vars:     Size  Location     Type
;;		None
;; Return value:  Size  Location     Type
;;		None               void
;; Registers used:
;;		wreg, fsr0l, fsr0h, status,2, status,0, pclath, cstack
;; Tracked objects:
;;		On entry : 60/0
;;		On exit  : 160/0
;;		Unchanged: FFE9F/0
;; Data sizes:     COMMON   BANK0   BANK3   BANK1   BANK2
;;      Params:         0       0       0       0       0
;;      Locals:         0       0       0       0       0
;;      Temps:          0       0       0       0       0
;;      Totals:         0       0       0       0       0
;;Total ram usage:        0 bytes
;; Hardware stack levels used:    1
;; Hardware stack levels required when called:    4
;; This function calls:
;;		_LED_All_Set
;; This function is called by:
;;		_lcd_mcg
;; This function uses a non-reentrant model
;;
psect	text1411
	file	"E:\LT\Learn_project\TM56F8152\VS-325\display.c"
	line	101
	global	__size_of_Dis_PowerUp
	__size_of_Dis_PowerUp	equ	__end_of_Dis_PowerUp-_Dis_PowerUp
	
_Dis_PowerUp:	
	opt	stack 1
; Regs used in _Dis_PowerUp: [wreg-fsr0h+status,2+status,0+pclath+cstack]
	line	102
	
l23849:	
;display.c: 102: LED_All_Set(0xff);
	movlw	(0FFh)
	fcall	_LED_All_Set
	line	103
	
l8227:	
	return
	opt stack 0
GLOBAL	__end_of_Dis_PowerUp
	__end_of_Dis_PowerUp:
;; =============== function _Dis_PowerUp ends ============

	signat	_Dis_PowerUp,88
	global	_Dis_Device_Off
psect	text1412,local,class=CODE,delta=2
global __ptext1412
__ptext1412:

;; *************** function _Dis_Device_Off *****************
;; Defined at:
;;		line 70 in file "E:\LT\Learn_project\TM56F8152\VS-325\display.c"
;; Parameters:    Size  Location     Type
;;		None
;; Auto vars:     Size  Location     Type
;;  i               1    2[BANK0 ] unsigned char 
;; Return value:  Size  Location     Type
;;                  1    wreg      unsigned char 
;; Registers used:
;;		wreg, fsr0l, fsr0h, status,2, status,0, pclath, cstack
;; Tracked objects:
;;		On entry : 60/0
;;		On exit  : 60/0
;;		Unchanged: FFE9F/0
;; Data sizes:     COMMON   BANK0   BANK3   BANK1   BANK2
;;      Params:         0       0       0       0       0
;;      Locals:         0       1       0       0       0
;;      Temps:          0       0       0       0       0
;;      Totals:         0       1       0       0       0
;;Total ram usage:        1 bytes
;; Hardware stack levels used:    1
;; Hardware stack levels required when called:    4
;; This function calls:
;;		_LED_All_Set
;; This function is called by:
;;		_lcd_mcg
;; This function uses a non-reentrant model
;;
psect	text1412
	file	"E:\LT\Learn_project\TM56F8152\VS-325\display.c"
	line	70
	global	__size_of_Dis_Device_Off
	__size_of_Dis_Device_Off	equ	__end_of_Dis_Device_Off-_Dis_Device_Off
	
_Dis_Device_Off:	
	opt	stack 1
; Regs used in _Dis_Device_Off: [wreg-fsr0h+status,2+status,0+pclath+cstack]
	line	71
	
l23803:	
;display.c: 71: unsigned char i = 0;
	clrf	(Dis_Device_Off@i)
	line	72
;display.c: 72: switch(ui_step)
	goto	l23843
	line	76
	
l23805:	
;display.c: 75: {
;display.c: 76: LED_All_Set(0xff);
	movlw	(0FFh)
	fcall	_LED_All_Set
	line	77
	
l23807:	
;display.c: 77: ui_step_cnt = 0;
	clrf	(_ui_step_cnt)
	clrf	(_ui_step_cnt+1)
	line	78
	
l23809:	
;display.c: 78: ui_step++;
	incf	(_ui_step),f
	line	80
;display.c: 79: }
;display.c: 80: break;
	goto	l23845
	line	83
	
l23811:	
;display.c: 82: {
;display.c: 83: ui_step_cnt++;
	incf	(_ui_step_cnt),f
	skipnz
	incf	(_ui_step_cnt+1),f
	line	84
	
l23813:	
;display.c: 84: if(ui_step_cnt<1*6){LED_Data[5].Data_bit.bit1=0;LED_Data[5].Data_bit.bit2=0;LED_Data[5].Data_bit.bit3=0;LED_Data[5].Data_bit.bit4=0;}
	movlw	high(06h)
	subwf	(_ui_step_cnt+1),w
	movlw	low(06h)
	skipnz
	subwf	(_ui_step_cnt),w
	skipnc
	goto	u6441
	goto	u6440
u6441:
	goto	l23817
u6440:
	
l23815:	
	bcf	0+(_LED_Data)+05h,1
	bcf	0+(_LED_Data)+05h,2
	bcf	0+(_LED_Data)+05h,3
	bcf	0+(_LED_Data)+05h,4
	goto	l23845
	line	85
	
l23817:	
;display.c: 85: else if(ui_step_cnt<2*6){LED_Data[5].Data_bit.bit0=0;}
	movlw	high(0Ch)
	subwf	(_ui_step_cnt+1),w
	movlw	low(0Ch)
	skipnz
	subwf	(_ui_step_cnt),w
	skipnc
	goto	u6451
	goto	u6450
u6451:
	goto	l23821
u6450:
	
l23819:	
	bcf	0+(_LED_Data)+05h,0
	goto	l23845
	line	86
	
l23821:	
;display.c: 86: else if(ui_step_cnt<3*6){LED_Data[0].Data_bit.bit3=0;LED_Data[0].Data_bit.bit4=0;LED_Data[4].Data_bit.bit4=0;}
	movlw	high(012h)
	subwf	(_ui_step_cnt+1),w
	movlw	low(012h)
	skipnz
	subwf	(_ui_step_cnt),w
	skipnc
	goto	u6461
	goto	u6460
u6461:
	goto	l23825
u6460:
	
l23823:	
	bcf	(_LED_Data),3
	bcf	(_LED_Data),4
	bcf	0+(_LED_Data)+04h,4
	goto	l23845
	line	87
	
l23825:	
;display.c: 87: else if(ui_step_cnt<4*6){LED_Data[3].Data_bit.bit4=0;LED_Data[3].Data_bit.bit3=0;LED_Data[2].Data_bit.bit1=0;LED_Data[2].Data_bit.bit0=0;LED_Data[1].Data_bit.bit4=0;}
	movlw	high(018h)
	subwf	(_ui_step_cnt+1),w
	movlw	low(018h)
	skipnz
	subwf	(_ui_step_cnt),w
	skipnc
	goto	u6471
	goto	u6470
u6471:
	goto	l23829
u6470:
	
l23827:	
	bcf	0+(_LED_Data)+03h,4
	bcf	0+(_LED_Data)+03h,3
	bcf	0+(_LED_Data)+02h,1
	bcf	0+(_LED_Data)+02h,0
	bcf	0+(_LED_Data)+01h,4
	goto	l23845
	line	88
	
l23829:	
;display.c: 88: else if(ui_step_cnt<5*6){LED_Data[2].Data_bit.bit3=0;LED_Data[4].Data_bit.bit1=0;LED_Data[4].Data_bit.bit3=0;LED_Data[3].Data_bit.bit1=0;LED_Data[1].Data_bit.bit2=0;LED_Data[2].Data_bit.bit2=0;LED_Data[4].Data_bit.bit0=0;LED_Data[3].Data_bit.bit2=0;L
	movlw	high(01Eh)
	subwf	(_ui_step_cnt+1),w
	movlw	low(01Eh)
	skipnz
	subwf	(_ui_step_cnt),w
	skipnc
	goto	u6481
	goto	u6480
u6481:
	goto	l23833
u6480:
	
l23831:	
	bcf	0+(_LED_Data)+02h,3
	bcf	0+(_LED_Data)+04h,1
	bcf	0+(_LED_Data)+04h,3
	bcf	0+(_LED_Data)+03h,1
	bcf	0+(_LED_Data)+01h,2
	bcf	0+(_LED_Data)+02h,2
	bcf	0+(_LED_Data)+04h,0
	bcf	0+(_LED_Data)+03h,2
	bcf	0+(_LED_Data)+01h,3
	goto	l23845
	line	89
	
l23833:	
;display.c: 89: else if(ui_step_cnt<6*6){LED_Data[1].Data_bit.bit0=0;LED_Data[1].Data_bit.bit1=0;LED_Data[2].Data_bit.bit4=0;LED_Data[4].Data_bit.bit2=0;LED_Data[3].Data_bit.bit0=0;}
	movlw	high(024h)
	subwf	(_ui_step_cnt+1),w
	movlw	low(024h)
	skipnz
	subwf	(_ui_step_cnt),w
	skipnc
	goto	u6491
	goto	u6490
u6491:
	goto	l23837
u6490:
	
l23835:	
	bcf	0+(_LED_Data)+01h,0
	bcf	0+(_LED_Data)+01h,1
	bcf	0+(_LED_Data)+02h,4
	bcf	0+(_LED_Data)+04h,2
	bcf	0+(_LED_Data)+03h,0
	goto	l23845
	line	90
	
l23837:	
;display.c: 90: else if(ui_step_cnt<7*6){LED_Data[0].Data_bit.bit0=0;LED_Data[0].Data_bit.bit1=0;LED_Data[0].Data_bit.bit2=0;}
	movlw	high(02Ah)
	subwf	(_ui_step_cnt+1),w
	movlw	low(02Ah)
	skipnz
	subwf	(_ui_step_cnt),w
	skipnc
	goto	u6501
	goto	u6500
u6501:
	goto	l8221
u6500:
	
l23839:	
	bcf	(_LED_Data),0
	bcf	(_LED_Data),1
	bcf	(_LED_Data),2
	goto	l23845
	line	91
	
l8221:	
;display.c: 91: else {i=1;}
	clrf	(Dis_Device_Off@i)
	incf	(Dis_Device_Off@i),f
	goto	l23845
	line	72
	
l23843:	
	movf	(_ui_step),w
	; Switch size 1, requested type "space"
; Number of cases is 2, Range of values is 0 to 1
; switch strategies available:
; Name         Instructions Cycles
; simple_byte            7     4 (average)
; direct_byte           11     7 (fixed)
; jumptable            260     6 (fixed)
; rangetable             6     6 (fixed)
; spacedrange           10     9 (fixed)
; locatedrange           2     3 (fixed)
;	Chosen strategy is simple_byte

	opt asmopt_off
	xorlw	0^0	; case 0
	skipnz
	goto	l23805
	xorlw	1^0	; case 1
	skipnz
	goto	l23811
	goto	l23845
	opt asmopt_on

	line	97
	
l23845:	
;display.c: 97: return i;
	movf	(Dis_Device_Off@i),w
	line	98
	
l8224:	
	return
	opt stack 0
GLOBAL	__end_of_Dis_Device_Off
	__end_of_Dis_Device_Off:
;; =============== function _Dis_Device_Off ends ============

	signat	_Dis_Device_Off,89
	global	_Dis_Device_On
psect	text1413,local,class=CODE,delta=2
global __ptext1413
__ptext1413:

;; *************** function _Dis_Device_On *****************
;; Defined at:
;;		line 39 in file "E:\LT\Learn_project\TM56F8152\VS-325\display.c"
;; Parameters:    Size  Location     Type
;;		None
;; Auto vars:     Size  Location     Type
;;  i               1    2[BANK0 ] unsigned char 
;; Return value:  Size  Location     Type
;;                  1    wreg      unsigned char 
;; Registers used:
;;		wreg, fsr0l, fsr0h, status,2, status,0, pclath, cstack
;; Tracked objects:
;;		On entry : 60/0
;;		On exit  : 60/0
;;		Unchanged: FFE9F/0
;; Data sizes:     COMMON   BANK0   BANK3   BANK1   BANK2
;;      Params:         0       0       0       0       0
;;      Locals:         0       1       0       0       0
;;      Temps:          0       0       0       0       0
;;      Totals:         0       1       0       0       0
;;Total ram usage:        1 bytes
;; Hardware stack levels used:    1
;; Hardware stack levels required when called:    4
;; This function calls:
;;		_LED_All_Set
;; This function is called by:
;;		_lcd_mcg
;; This function uses a non-reentrant model
;;
psect	text1413
	file	"E:\LT\Learn_project\TM56F8152\VS-325\display.c"
	line	39
	global	__size_of_Dis_Device_On
	__size_of_Dis_Device_On	equ	__end_of_Dis_Device_On-_Dis_Device_On
	
_Dis_Device_On:	
	opt	stack 1
; Regs used in _Dis_Device_On: [wreg-fsr0h+status,2+status,0+pclath+cstack]
	line	40
	
l23757:	
;display.c: 40: unsigned char i = 0;
	clrf	(Dis_Device_On@i)
	line	41
;display.c: 41: switch(ui_step)
	goto	l23797
	line	45
	
l23759:	
;display.c: 44: {
;display.c: 45: LED_All_Set(0X00);
	movlw	(0)
	fcall	_LED_All_Set
	line	46
	
l23761:	
;display.c: 46: ui_step_cnt = 0;
	clrf	(_ui_step_cnt)
	clrf	(_ui_step_cnt+1)
	line	47
	
l23763:	
;display.c: 47: ui_step++;
	incf	(_ui_step),f
	line	49
;display.c: 48: }
;display.c: 49: break;
	goto	l23799
	line	52
	
l23765:	
;display.c: 51: {
;display.c: 52: ui_step_cnt++;
	incf	(_ui_step_cnt),f
	skipnz
	incf	(_ui_step_cnt+1),f
	line	53
	
l23767:	
;display.c: 53: if (ui_step_cnt<1*6){LED_Data[0].Data_bit.bit0=1;LED_Data[0].Data_bit.bit1=1;LED_Data[0].Data_bit.bit2=1;}
	movlw	high(06h)
	subwf	(_ui_step_cnt+1),w
	movlw	low(06h)
	skipnz
	subwf	(_ui_step_cnt),w
	skipnc
	goto	u6371
	goto	u6370
u6371:
	goto	l23771
u6370:
	
l23769:	
	bsf	(_LED_Data),0
	bsf	(_LED_Data),1
	bsf	(_LED_Data),2
	goto	l23799
	line	54
	
l23771:	
;display.c: 54: else if(ui_step_cnt<2*6){LED_Data[1].Data_bit.bit0=1;LED_Data[1].Data_bit.bit1=1;LED_Data[2].Data_bit.bit4=1;LED_Data[4].Data_bit.bit2=1;LED_Data[3].Data_bit.bit0=1;}
	movlw	high(0Ch)
	subwf	(_ui_step_cnt+1),w
	movlw	low(0Ch)
	skipnz
	subwf	(_ui_step_cnt),w
	skipnc
	goto	u6381
	goto	u6380
u6381:
	goto	l23775
u6380:
	
l23773:	
	bsf	0+(_LED_Data)+01h,0
	bsf	0+(_LED_Data)+01h,1
	bsf	0+(_LED_Data)+02h,4
	bsf	0+(_LED_Data)+04h,2
	bsf	0+(_LED_Data)+03h,0
	goto	l23799
	line	55
	
l23775:	
;display.c: 55: else if(ui_step_cnt<3*6){LED_Data[2].Data_bit.bit3=1;LED_Data[4].Data_bit.bit1=1;LED_Data[4].Data_bit.bit3=1;LED_Data[3].Data_bit.bit1=1;LED_Data[1].Data_bit.bit2=1;LED_Data[2].Data_bit.bit2=1;LED_Data[4].Data_bit.bit0=1;LED_Data[3].Data_bit.bit2=1;L
	movlw	high(012h)
	subwf	(_ui_step_cnt+1),w
	movlw	low(012h)
	skipnz
	subwf	(_ui_step_cnt),w
	skipnc
	goto	u6391
	goto	u6390
u6391:
	goto	l23779
u6390:
	
l23777:	
	bsf	0+(_LED_Data)+02h,3
	bsf	0+(_LED_Data)+04h,1
	bsf	0+(_LED_Data)+04h,3
	bsf	0+(_LED_Data)+03h,1
	bsf	0+(_LED_Data)+01h,2
	bsf	0+(_LED_Data)+02h,2
	bsf	0+(_LED_Data)+04h,0
	bsf	0+(_LED_Data)+03h,2
	bsf	0+(_LED_Data)+01h,3
	goto	l23799
	line	56
	
l23779:	
;display.c: 56: else if(ui_step_cnt<4*6){LED_Data[3].Data_bit.bit4=1;LED_Data[3].Data_bit.bit3=1;LED_Data[2].Data_bit.bit1=1;LED_Data[2].Data_bit.bit0=1;LED_Data[1].Data_bit.bit4=1;}
	movlw	high(018h)
	subwf	(_ui_step_cnt+1),w
	movlw	low(018h)
	skipnz
	subwf	(_ui_step_cnt),w
	skipnc
	goto	u6401
	goto	u6400
u6401:
	goto	l23783
u6400:
	
l23781:	
	bsf	0+(_LED_Data)+03h,4
	bsf	0+(_LED_Data)+03h,3
	bsf	0+(_LED_Data)+02h,1
	bsf	0+(_LED_Data)+02h,0
	bsf	0+(_LED_Data)+01h,4
	goto	l23799
	line	57
	
l23783:	
;display.c: 57: else if(ui_step_cnt<5*6){LED_Data[0].Data_bit.bit3=1;LED_Data[0].Data_bit.bit4=1;LED_Data[4].Data_bit.bit4=1;}
	movlw	high(01Eh)
	subwf	(_ui_step_cnt+1),w
	movlw	low(01Eh)
	skipnz
	subwf	(_ui_step_cnt),w
	skipnc
	goto	u6411
	goto	u6410
u6411:
	goto	l23787
u6410:
	
l23785:	
	bsf	(_LED_Data),3
	bsf	(_LED_Data),4
	bsf	0+(_LED_Data)+04h,4
	goto	l23799
	line	58
	
l23787:	
;display.c: 58: else if(ui_step_cnt<6*6){LED_Data[5].Data_bit.bit0=1;}
	movlw	high(024h)
	subwf	(_ui_step_cnt+1),w
	movlw	low(024h)
	skipnz
	subwf	(_ui_step_cnt),w
	skipnc
	goto	u6421
	goto	u6420
u6421:
	goto	l23791
u6420:
	
l23789:	
	bsf	0+(_LED_Data)+05h,0
	goto	l23799
	line	59
	
l23791:	
;display.c: 59: else if(ui_step_cnt<7*6){LED_Data[5].Data_bit.bit1=1;LED_Data[5].Data_bit.bit2=1;LED_Data[5].Data_bit.bit3=1;LED_Data[5].Data_bit.bit4=1;}
	movlw	high(02Ah)
	subwf	(_ui_step_cnt+1),w
	movlw	low(02Ah)
	skipnz
	subwf	(_ui_step_cnt),w
	skipnc
	goto	u6431
	goto	u6430
u6431:
	goto	l8199
u6430:
	
l23793:	
	bsf	0+(_LED_Data)+05h,1
	bsf	0+(_LED_Data)+05h,2
	bsf	0+(_LED_Data)+05h,3
	bsf	0+(_LED_Data)+05h,4
	goto	l23799
	line	60
	
l8199:	
;display.c: 60: else {i=1;}
	clrf	(Dis_Device_On@i)
	incf	(Dis_Device_On@i),f
	goto	l23799
	line	41
	
l23797:	
	movf	(_ui_step),w
	; Switch size 1, requested type "space"
; Number of cases is 2, Range of values is 0 to 1
; switch strategies available:
; Name         Instructions Cycles
; simple_byte            7     4 (average)
; direct_byte           11     7 (fixed)
; jumptable            260     6 (fixed)
; rangetable             6     6 (fixed)
; spacedrange           10     9 (fixed)
; locatedrange           2     3 (fixed)
;	Chosen strategy is simple_byte

	opt asmopt_off
	xorlw	0^0	; case 0
	skipnz
	goto	l23759
	xorlw	1^0	; case 1
	skipnz
	goto	l23765
	goto	l23799
	opt asmopt_on

	line	66
	
l23799:	
;display.c: 66: return i;
	movf	(Dis_Device_On@i),w
	line	67
	
l8202:	
	return
	opt stack 0
GLOBAL	__end_of_Dis_Device_On
	__end_of_Dis_Device_On:
;; =============== function _Dis_Device_On ends ============

	signat	_Dis_Device_On,89
	global	_charge_in_detect
psect	text1414,local,class=CODE,delta=2
global __ptext1414
__ptext1414:

;; *************** function _charge_in_detect *****************
;; Defined at:
;;		line 17 in file "E:\LT\Learn_project\TM56F8152\VS-325\charge.c"
;; Parameters:    Size  Location     Type
;;		None
;; Auto vars:     Size  Location     Type
;;		None
;; Return value:  Size  Location     Type
;;		None               void
;; Registers used:
;;		wreg, status,2, status,0, pclath, cstack
;; Tracked objects:
;;		On entry : 60/0
;;		On exit  : 60/0
;;		Unchanged: FFF9F/0
;; Data sizes:     COMMON   BANK0   BANK3   BANK1   BANK2
;;      Params:         0       0       0       0       0
;;      Locals:         0       0       0       0       0
;;      Temps:          0       0       0       0       0
;;      Totals:         0       0       0       0       0
;;Total ram usage:        0 bytes
;; Hardware stack levels used:    1
;; Hardware stack levels required when called:    4
;; This function calls:
;;		_ADC_Sample
;; This function is called by:
;;		_charge_mng
;; This function uses a non-reentrant model
;;
psect	text1414
	file	"E:\LT\Learn_project\TM56F8152\VS-325\charge.c"
	line	17
	global	__size_of_charge_in_detect
	__size_of_charge_in_detect	equ	__end_of_charge_in_detect-_charge_in_detect
	
_charge_in_detect:	
	opt	stack 1
; Regs used in _charge_in_detect: [wreg+status,2+status,0+pclath+cstack]
	line	20
	
l23745:	
;charge.c: 18: static unsigned char cnt=0;
;charge.c: 20: charge_ad = ADC_Sample(0x0C,0);
	clrf	(?_ADC_Sample)
	movlw	(0Ch)
	fcall	_ADC_Sample
	movf	(1+(?_ADC_Sample)),w
	movwf	(_charge_ad+1)
	movf	(0+(?_ADC_Sample)),w
	movwf	(_charge_ad)
	line	22
	
l23747:	
;charge.c: 22: if(charge_ad > 2000)
	movlw	high(07D1h)
	subwf	(_charge_ad+1),w
	movlw	low(07D1h)
	skipnz
	subwf	(_charge_ad),w
	skipc
	goto	u6341
	goto	u6340
u6341:
	goto	l23753
u6340:
	line	24
	
l23749:	
;charge.c: 23: {
;charge.c: 24: if(cnt < 30)cnt++;
	movlw	(01Eh)
	subwf	(charge_in_detect@cnt),w
	skipnc
	goto	u6351
	goto	u6350
u6351:
	goto	l6508
u6350:
	
l23751:	
	incf	(charge_in_detect@cnt),f
	goto	l6513
	line	25
	
l6508:	
;charge.c: 25: else flag_2._bit._bit0 = 0;
	bcf	(_flag_2),0
	goto	l6513
	line	29
	
l23753:	
;charge.c: 27: else
;charge.c: 28: {
;charge.c: 29: if(cnt)cnt--;
	movf	(charge_in_detect@cnt),w
	skipz
	goto	u6360
	goto	l6511
u6360:
	
l23755:	
	decf	(charge_in_detect@cnt),f
	goto	l6513
	line	30
	
l6511:	
;charge.c: 30: else flag_2._bit._bit0 = 1;
	bsf	(_flag_2),0
	line	32
	
l6513:	
	return
	opt stack 0
GLOBAL	__end_of_charge_in_detect
	__end_of_charge_in_detect:
;; =============== function _charge_in_detect ends ============

	signat	_charge_in_detect,88
	global	_get_cur_bat_lev
psect	text1415,local,class=CODE,delta=2
global __ptext1415
__ptext1415:

;; *************** function _get_cur_bat_lev *****************
;; Defined at:
;;		line 50 in file "E:\LT\Learn_project\TM56F8152\VS-325\bat_management.c"
;; Parameters:    Size  Location     Type
;;  cur_bat_volt    2    7[BANK0 ] unsigned int 
;; Auto vars:     Size  Location     Type
;;  test_reg        2   17[BANK0 ] unsigned int 
;;  temp1           2   15[BANK0 ] unsigned int 
;;  temp0           2    0        unsigned int 
;;  i               1   19[BANK0 ] unsigned char 
;;  temp            1   14[BANK0 ] unsigned char 
;;  test_reg1       1   13[BANK0 ] unsigned char 
;; Return value:  Size  Location     Type
;;                  1    wreg      unsigned char 
;; Registers used:
;;		wreg, fsr0l, fsr0h, status,2, status,0, btemp+1, pclath, cstack
;; Tracked objects:
;;		On entry : 60/0
;;		On exit  : 60/0
;;		Unchanged: FFF9F/0
;; Data sizes:     COMMON   BANK0   BANK3   BANK1   BANK2
;;      Params:         0       2       0       0       0
;;      Locals:         0       9       0       0       0
;;      Temps:          0       2       0       0       0
;;      Totals:         0      13       0       0       0
;;Total ram usage:       13 bytes
;; Hardware stack levels used:    1
;; Hardware stack levels required when called:    4
;; This function calls:
;;		___bmul
;;		___wmul
;;		___lwdiv
;; This function is called by:
;;		_get_init_bat_lev
;;		_cal_bat_lev
;; This function uses a non-reentrant model
;;
psect	text1415
	file	"E:\LT\Learn_project\TM56F8152\VS-325\bat_management.c"
	line	50
	global	__size_of_get_cur_bat_lev
	__size_of_get_cur_bat_lev	equ	__end_of_get_cur_bat_lev-_get_cur_bat_lev
	
_get_cur_bat_lev:	
	opt	stack 1
; Regs used in _get_cur_bat_lev: [wreg-fsr0h+status,2+status,0+btemp+1+pclath+cstack]
	line	58
	
l23699:	
;bat_management.c: 51: unsigned char i;
;bat_management.c: 52: unsigned int temp0;
;bat_management.c: 53: unsigned char temp;
;bat_management.c: 54: unsigned int temp1;
;bat_management.c: 55: unsigned int test_reg;
;bat_management.c: 56: unsigned char test_reg1;
;bat_management.c: 58: for(i=0; i<10; i++)
	clrf	(get_cur_bat_lev@i)
	
l23701:	
	movlw	(0Ah)
	subwf	(get_cur_bat_lev@i),w
	skipc
	goto	u6291
	goto	u6290
u6291:
	goto	l23705
u6290:
	goto	l23713
	line	60
	
l23705:	
;bat_management.c: 59: {
;bat_management.c: 60: if(cur_bat_volt < BAT_LEV_TAB[i])
	clrc
	rlf	(get_cur_bat_lev@i),w
	addlw	low((_BAT_LEV_TAB-__stringbase))
	movwf	fsr0
	fcall	stringdir
	movwf	(??_get_cur_bat_lev+0)+0
	fcall	stringdir
	movwf	(??_get_cur_bat_lev+0)+0+1
	movf	1+(??_get_cur_bat_lev+0)+0,w
	subwf	(get_cur_bat_lev@cur_bat_volt+1),w
	skipz
	goto	u6305
	movf	0+(??_get_cur_bat_lev+0)+0,w
	subwf	(get_cur_bat_lev@cur_bat_volt),w
u6305:
	skipnc
	goto	u6301
	goto	u6300
u6301:
	goto	l23709
u6300:
	goto	l23713
	line	58
	
l23709:	
	incf	(get_cur_bat_lev@i),f
	goto	l23701
	line	65
	
l23713:	
;bat_management.c: 63: }
;bat_management.c: 64: }
;bat_management.c: 65: temp = i*10;
	movlw	(0Ah)
	movwf	(?___bmul)
	movf	(get_cur_bat_lev@i),w
	fcall	___bmul
	movwf	(get_cur_bat_lev@temp)
	line	66
	
l23715:	
;bat_management.c: 66: if(i < 10)
	movlw	(0Ah)
	subwf	(get_cur_bat_lev@i),w
	skipnc
	goto	u6311
	goto	u6310
u6311:
	goto	l23741
u6310:
	line	68
	
l23717:	
;bat_management.c: 67: {
;bat_management.c: 68: if(i == 0)
	movf	(get_cur_bat_lev@i),f
	skipz
	goto	u6321
	goto	u6320
u6321:
	goto	l23729
u6320:
	line	70
	
l23719:	
;bat_management.c: 69: {
;bat_management.c: 70: if(cur_bat_volt > 3300UL)
	movlw	high(0CE5h)
	subwf	(get_cur_bat_lev@cur_bat_volt+1),w
	movlw	low(0CE5h)
	skipnz
	subwf	(get_cur_bat_lev@cur_bat_volt),w
	skipc
	goto	u6331
	goto	u6330
u6331:
	goto	l23741
u6330:
	line	72
	
l23721:	
	line	73
;bat_management.c: 73: temp1 = cur_bat_volt - 3300UL;
	movf	(get_cur_bat_lev@cur_bat_volt+1),w
	movwf	(get_cur_bat_lev@temp1+1)
	movf	(get_cur_bat_lev@cur_bat_volt),w
	movwf	(get_cur_bat_lev@temp1)
	movlw	low(0F31Ch)
	addwf	(get_cur_bat_lev@temp1),f
	skipnc
	incf	(get_cur_bat_lev@temp1+1),f
	movlw	high(0F31Ch)
	addwf	(get_cur_bat_lev@temp1+1),f
	line	74
	
l23723:	
;bat_management.c: 74: temp1 *= 10;
	movlw	0Ah
	movwf	(?___wmul)
	clrf	(?___wmul+1)
	movf	(get_cur_bat_lev@temp1+1),w
	movwf	1+(?___wmul)+02h
	movf	(get_cur_bat_lev@temp1),w
	movwf	0+(?___wmul)+02h
	fcall	___wmul
	movf	(1+(?___wmul)),w
	movwf	(get_cur_bat_lev@temp1+1)
	movf	(0+(?___wmul)),w
	movwf	(get_cur_bat_lev@temp1)
	line	75
	
l23725:	
;bat_management.c: 75: temp1 /= temp0;
	movlw	0AAh
	movwf	(?___lwdiv)
	clrf	(?___lwdiv+1)
	movf	(get_cur_bat_lev@temp1+1),w
	movwf	1+(?___lwdiv)+02h
	movf	(get_cur_bat_lev@temp1),w
	movwf	0+(?___lwdiv)+02h
	fcall	___lwdiv
	movf	(1+(?___lwdiv)),w
	movwf	(get_cur_bat_lev@temp1+1)
	movf	(0+(?___lwdiv)),w
	movwf	(get_cur_bat_lev@temp1)
	line	76
	
l23727:	
;bat_management.c: 76: temp += temp1;
	movf	(get_cur_bat_lev@temp1),w
	addwf	(get_cur_bat_lev@temp),f
	goto	l23741
	line	81
	
l23729:	
;bat_management.c: 79: else
;bat_management.c: 80: {
;bat_management.c: 81: test_reg1 = BAT_LEV_TAB[i] - BAT_LEV_TAB[i-1];
	clrc
	rlf	(get_cur_bat_lev@i),w
	addlw	low((_BAT_LEV_TAB-__stringbase)+-2)
	movwf	fsr0
	fcall	stringdir
	movwf	(??_get_cur_bat_lev+0)+0
	clrc
	rlf	(get_cur_bat_lev@i),w
	addlw	low((_BAT_LEV_TAB-__stringbase))
	movwf	fsr0
	fcall	stringdir
	movwf	(??_get_cur_bat_lev+1)+0
	movf	(??_get_cur_bat_lev+0)+0,w
	subwf	(??_get_cur_bat_lev+1)+0,w
	movwf	(get_cur_bat_lev@test_reg1)
	line	82
	
l23731:	
;bat_management.c: 82: test_reg = cur_bat_volt - BAT_LEV_TAB[i-1];
	movf	(get_cur_bat_lev@cur_bat_volt+1),w
	movwf	(get_cur_bat_lev@test_reg+1)
	movf	(get_cur_bat_lev@cur_bat_volt),w
	movwf	(get_cur_bat_lev@test_reg)
	
l23733:	
	clrc
	rlf	(get_cur_bat_lev@i),w
	addlw	low((_BAT_LEV_TAB-__stringbase)+-2)
	movwf	fsr0
	fcall	stringdir
	movwf	(??_get_cur_bat_lev+0)+0
	fcall	stringdir
	movwf	(??_get_cur_bat_lev+0)+0+1
	movf	0+(??_get_cur_bat_lev+0)+0,w
	subwf	(get_cur_bat_lev@test_reg),f
	movf	1+(??_get_cur_bat_lev+0)+0,w
	skipc
	decf	(get_cur_bat_lev@test_reg+1),f
	subwf	(get_cur_bat_lev@test_reg+1),f
	line	83
	
l23735:	
;bat_management.c: 83: test_reg *= 10;
	movlw	0Ah
	movwf	(?___wmul)
	clrf	(?___wmul+1)
	movf	(get_cur_bat_lev@test_reg+1),w
	movwf	1+(?___wmul)+02h
	movf	(get_cur_bat_lev@test_reg),w
	movwf	0+(?___wmul)+02h
	fcall	___wmul
	movf	(1+(?___wmul)),w
	movwf	(get_cur_bat_lev@test_reg+1)
	movf	(0+(?___wmul)),w
	movwf	(get_cur_bat_lev@test_reg)
	line	84
	
l23737:	
;bat_management.c: 84: test_reg /= test_reg1;
	movf	(get_cur_bat_lev@test_reg1),w
	movwf	(?___lwdiv)
	clrf	(?___lwdiv+1)
	movf	(get_cur_bat_lev@test_reg+1),w
	movwf	1+(?___lwdiv)+02h
	movf	(get_cur_bat_lev@test_reg),w
	movwf	0+(?___lwdiv)+02h
	fcall	___lwdiv
	movf	(1+(?___lwdiv)),w
	movwf	(get_cur_bat_lev@test_reg+1)
	movf	(0+(?___lwdiv)),w
	movwf	(get_cur_bat_lev@test_reg)
	line	85
	
l23739:	
;bat_management.c: 85: temp += test_reg;
	movf	(get_cur_bat_lev@test_reg),w
	addwf	(get_cur_bat_lev@temp),f
	line	88
	
l23741:	
;bat_management.c: 86: }
;bat_management.c: 87: }
;bat_management.c: 88: return temp;
	movf	(get_cur_bat_lev@temp),w
	line	89
	
l4851:	
	return
	opt stack 0
GLOBAL	__end_of_get_cur_bat_lev
	__end_of_get_cur_bat_lev:
;; =============== function _get_cur_bat_lev ends ============

	signat	_get_cur_bat_lev,4217
	global	_cal_out_bat_volt
psect	text1416,local,class=CODE,delta=2
global __ptext1416
__ptext1416:

;; *************** function _cal_out_bat_volt *****************
;; Defined at:
;;		line 32 in file "E:\LT\Learn_project\TM56F8152\VS-325\bat_management.c"
;; Parameters:    Size  Location     Type
;;  adc_bg          2   13[BANK0 ] unsigned int 
;; Auto vars:     Size  Location     Type
;;		None
;; Return value:  Size  Location     Type
;;                  2   13[BANK0 ] unsigned int 
;; Registers used:
;;		wreg, status,2, status,0, pclath, cstack
;; Tracked objects:
;;		On entry : 60/0
;;		On exit  : 60/0
;;		Unchanged: FFF9F/0
;; Data sizes:     COMMON   BANK0   BANK3   BANK1   BANK2
;;      Params:         0       2       0       0       0
;;      Locals:         0       0       0       0       0
;;      Temps:          0       0       0       0       0
;;      Totals:         0       2       0       0       0
;;Total ram usage:        2 bytes
;; Hardware stack levels used:    1
;; Hardware stack levels required when called:    4
;; This function calls:
;;		___lldiv
;; This function is called by:
;;		_get_init_bat_lev
;;		_cal_bat_lev
;; This function uses a non-reentrant model
;;
psect	text1416
	file	"E:\LT\Learn_project\TM56F8152\VS-325\bat_management.c"
	line	32
	global	__size_of_cal_out_bat_volt
	__size_of_cal_out_bat_volt	equ	__end_of_cal_out_bat_volt-_cal_out_bat_volt
	
_cal_out_bat_volt:	
	opt	stack 1
; Regs used in _cal_out_bat_volt: [wreg+status,2+status,0+pclath+cstack]
	line	37
	
l23695:	
;bat_management.c: 37: return 4915200UL / adc_bg;
	movf	(cal_out_bat_volt@adc_bg),w
	movwf	(?___lldiv)
	movf	(cal_out_bat_volt@adc_bg+1),w
	movwf	((?___lldiv))+1
	clrf	2+((?___lldiv))
	clrf	3+((?___lldiv))
	movlw	0
	movwf	3+(?___lldiv)+04h
	movlw	04Bh
	movwf	2+(?___lldiv)+04h
	movlw	0
	movwf	1+(?___lldiv)+04h
	movlw	0
	movwf	0+(?___lldiv)+04h

	fcall	___lldiv
	movf	1+(((0+(?___lldiv)))),w
	movwf	(?_cal_out_bat_volt+1)
	movf	0+(((0+(?___lldiv)))),w
	movwf	(?_cal_out_bat_volt)
	line	38
	
l4841:	
	return
	opt stack 0
GLOBAL	__end_of_cal_out_bat_volt
	__end_of_cal_out_bat_volt:
;; =============== function _cal_out_bat_volt ends ============

	signat	_cal_out_bat_volt,4218
	global	___lldiv
psect	text1417,local,class=CODE,delta=2
global __ptext1417
__ptext1417:

;; *************** function ___lldiv *****************
;; Defined at:
;;		line 5 in file "E:\LT\Soft\HI-TECH Software\PICC\9.83\sources\lldiv.c"
;; Parameters:    Size  Location     Type
;;  divisor         4    0[BANK0 ] unsigned long 
;;  dividend        4    4[BANK0 ] unsigned long 
;; Auto vars:     Size  Location     Type
;;  quotient        4    8[BANK0 ] unsigned long 
;;  counter         1   12[BANK0 ] unsigned char 
;; Return value:  Size  Location     Type
;;                  4    0[BANK0 ] unsigned long 
;; Registers used:
;;		wreg, status,2, status,0
;; Tracked objects:
;;		On entry : 60/0
;;		On exit  : 60/0
;;		Unchanged: FFF9F/0
;; Data sizes:     COMMON   BANK0   BANK3   BANK1   BANK2
;;      Params:         0       8       0       0       0
;;      Locals:         0       5       0       0       0
;;      Temps:          0       0       0       0       0
;;      Totals:         0      13       0       0       0
;;Total ram usage:       13 bytes
;; Hardware stack levels used:    1
;; Hardware stack levels required when called:    3
;; This function calls:
;;		Nothing
;; This function is called by:
;;		_cal_out_bat_volt
;; This function uses a non-reentrant model
;;
psect	text1417
	file	"E:\LT\Soft\HI-TECH Software\PICC\9.83\sources\lldiv.c"
	line	5
	global	__size_of___lldiv
	__size_of___lldiv	equ	__end_of___lldiv-___lldiv
	
___lldiv:	
	opt	stack 1
; Regs used in ___lldiv: [wreg+status,2+status,0]
	line	9
	
l23669:	
	clrf	(___lldiv@quotient)
	clrf	(___lldiv@quotient+1)
	clrf	(___lldiv@quotient+2)
	clrf	(___lldiv@quotient+3)
	line	10
	
l23671:	
	movf	(___lldiv@divisor+3),w
	iorwf	(___lldiv@divisor+2),w
	iorwf	(___lldiv@divisor+1),w
	iorwf	(___lldiv@divisor),w
	skipnz
	goto	u6251
	goto	u6250
u6251:
	goto	l23691
u6250:
	line	11
	
l23673:	
	clrf	(___lldiv@counter)
	incf	(___lldiv@counter),f
	line	12
	goto	l23677
	line	13
	
l23675:	
	clrc
	rlf	(___lldiv@divisor),f
	rlf	(___lldiv@divisor+1),f
	rlf	(___lldiv@divisor+2),f
	rlf	(___lldiv@divisor+3),f
	line	14
	incf	(___lldiv@counter),f
	line	12
	
l23677:	
	btfss	(___lldiv@divisor+3),(31)&7
	goto	u6261
	goto	u6260
u6261:
	goto	l23675
u6260:
	line	17
	
l23679:	
	clrc
	rlf	(___lldiv@quotient),f
	rlf	(___lldiv@quotient+1),f
	rlf	(___lldiv@quotient+2),f
	rlf	(___lldiv@quotient+3),f
	line	18
	
l23681:	
	movf	(___lldiv@divisor+3),w
	subwf	(___lldiv@dividend+3),w
	skipz
	goto	u6275
	movf	(___lldiv@divisor+2),w
	subwf	(___lldiv@dividend+2),w
	skipz
	goto	u6275
	movf	(___lldiv@divisor+1),w
	subwf	(___lldiv@dividend+1),w
	skipz
	goto	u6275
	movf	(___lldiv@divisor),w
	subwf	(___lldiv@dividend),w
u6275:
	skipc
	goto	u6271
	goto	u6270
u6271:
	goto	l23687
u6270:
	line	19
	
l23683:	
	movf	(___lldiv@divisor),w
	subwf	(___lldiv@dividend),f
	movf	(___lldiv@divisor+1),w
	skipc
	incfsz	(___lldiv@divisor+1),w
	subwf	(___lldiv@dividend+1),f
	movf	(___lldiv@divisor+2),w
	skipc
	incfsz	(___lldiv@divisor+2),w
	subwf	(___lldiv@dividend+2),f
	movf	(___lldiv@divisor+3),w
	skipc
	incfsz	(___lldiv@divisor+3),w
	subwf	(___lldiv@dividend+3),f
	line	20
	
l23685:	
	bsf	(___lldiv@quotient)+(0/8),(0)&7
	line	22
	
l23687:	
	clrc
	rrf	(___lldiv@divisor+3),f
	rrf	(___lldiv@divisor+2),f
	rrf	(___lldiv@divisor+1),f
	rrf	(___lldiv@divisor),f
	line	23
	
l23689:	
	decfsz	(___lldiv@counter),f
	goto	u6281
	goto	u6280
u6281:
	goto	l23679
u6280:
	line	25
	
l23691:	
	movf	(___lldiv@quotient+3),w
	movwf	(?___lldiv+3)
	movf	(___lldiv@quotient+2),w
	movwf	(?___lldiv+2)
	movf	(___lldiv@quotient+1),w
	movwf	(?___lldiv+1)
	movf	(___lldiv@quotient),w
	movwf	(?___lldiv)

	line	26
	
l19510:	
	return
	opt stack 0
GLOBAL	__end_of___lldiv
	__end_of___lldiv:
;; =============== function ___lldiv ends ============

	signat	___lldiv,8316
	global	___lwdiv
psect	text1418,local,class=CODE,delta=2
global __ptext1418
__ptext1418:

;; *************** function ___lwdiv *****************
;; Defined at:
;;		line 5 in file "E:\LT\Soft\HI-TECH Software\PICC\9.83\sources\lwdiv.c"
;; Parameters:    Size  Location     Type
;;  divisor         2    0[BANK0 ] unsigned int 
;;  dividend        2    2[BANK0 ] unsigned int 
;; Auto vars:     Size  Location     Type
;;  quotient        2    5[BANK0 ] unsigned int 
;;  counter         1    4[BANK0 ] unsigned char 
;; Return value:  Size  Location     Type
;;                  2    0[BANK0 ] unsigned int 
;; Registers used:
;;		wreg, status,2, status,0
;; Tracked objects:
;;		On entry : 60/0
;;		On exit  : 60/0
;;		Unchanged: FFF9F/0
;; Data sizes:     COMMON   BANK0   BANK3   BANK1   BANK2
;;      Params:         0       4       0       0       0
;;      Locals:         0       3       0       0       0
;;      Temps:          0       0       0       0       0
;;      Totals:         0       7       0       0       0
;;Total ram usage:        7 bytes
;; Hardware stack levels used:    1
;; Hardware stack levels required when called:    3
;; This function calls:
;;		Nothing
;; This function is called by:
;;		_get_cur_bat_lev
;; This function uses a non-reentrant model
;;
psect	text1418
	file	"E:\LT\Soft\HI-TECH Software\PICC\9.83\sources\lwdiv.c"
	line	5
	global	__size_of___lwdiv
	__size_of___lwdiv	equ	__end_of___lwdiv-___lwdiv
	
___lwdiv:	
	opt	stack 1
; Regs used in ___lwdiv: [wreg+status,2+status,0]
	line	9
	
l23643:	
	clrf	(___lwdiv@quotient)
	clrf	(___lwdiv@quotient+1)
	line	10
	
l23645:	
	movf	(___lwdiv@divisor+1),w
	iorwf	(___lwdiv@divisor),w
	skipnz
	goto	u6211
	goto	u6210
u6211:
	goto	l23665
u6210:
	line	11
	
l23647:	
	clrf	(___lwdiv@counter)
	incf	(___lwdiv@counter),f
	line	12
	goto	l23651
	line	13
	
l23649:	
	clrc
	rlf	(___lwdiv@divisor),f
	rlf	(___lwdiv@divisor+1),f
	line	14
	incf	(___lwdiv@counter),f
	line	12
	
l23651:	
	btfss	(___lwdiv@divisor+1),(15)&7
	goto	u6221
	goto	u6220
u6221:
	goto	l23649
u6220:
	line	17
	
l23653:	
	clrc
	rlf	(___lwdiv@quotient),f
	rlf	(___lwdiv@quotient+1),f
	line	18
	
l23655:	
	movf	(___lwdiv@divisor+1),w
	subwf	(___lwdiv@dividend+1),w
	skipz
	goto	u6235
	movf	(___lwdiv@divisor),w
	subwf	(___lwdiv@dividend),w
u6235:
	skipc
	goto	u6231
	goto	u6230
u6231:
	goto	l23661
u6230:
	line	19
	
l23657:	
	movf	(___lwdiv@divisor),w
	subwf	(___lwdiv@dividend),f
	movf	(___lwdiv@divisor+1),w
	skipc
	decf	(___lwdiv@dividend+1),f
	subwf	(___lwdiv@dividend+1),f
	line	20
	
l23659:	
	bsf	(___lwdiv@quotient)+(0/8),(0)&7
	line	22
	
l23661:	
	clrc
	rrf	(___lwdiv@divisor+1),f
	rrf	(___lwdiv@divisor),f
	line	23
	
l23663:	
	decfsz	(___lwdiv@counter),f
	goto	u6241
	goto	u6240
u6241:
	goto	l23653
u6240:
	line	25
	
l23665:	
	movf	(___lwdiv@quotient+1),w
	movwf	(?___lwdiv+1)
	movf	(___lwdiv@quotient),w
	movwf	(?___lwdiv)
	line	26
	
l19344:	
	return
	opt stack 0
GLOBAL	__end_of___lwdiv
	__end_of___lwdiv:
;; =============== function ___lwdiv ends ============

	signat	___lwdiv,8314
	global	___wmul
psect	text1419,local,class=CODE,delta=2
global __ptext1419
__ptext1419:

;; *************** function ___wmul *****************
;; Defined at:
;;		line 3 in file "E:\LT\Soft\HI-TECH Software\PICC\9.83\sources\wmul.c"
;; Parameters:    Size  Location     Type
;;  multiplier      2    0[BANK0 ] unsigned int 
;;  multiplicand    2    2[BANK0 ] unsigned int 
;; Auto vars:     Size  Location     Type
;;  product         2    4[BANK0 ] unsigned int 
;; Return value:  Size  Location     Type
;;                  2    0[BANK0 ] unsigned int 
;; Registers used:
;;		wreg, status,2, status,0
;; Tracked objects:
;;		On entry : 60/0
;;		On exit  : 60/0
;;		Unchanged: FFF9F/0
;; Data sizes:     COMMON   BANK0   BANK3   BANK1   BANK2
;;      Params:         0       4       0       0       0
;;      Locals:         0       2       0       0       0
;;      Temps:          0       0       0       0       0
;;      Totals:         0       6       0       0       0
;;Total ram usage:        6 bytes
;; Hardware stack levels used:    1
;; Hardware stack levels required when called:    3
;; This function calls:
;;		Nothing
;; This function is called by:
;;		_get_cur_bat_lev
;; This function uses a non-reentrant model
;;
psect	text1419
	file	"E:\LT\Soft\HI-TECH Software\PICC\9.83\sources\wmul.c"
	line	3
	global	__size_of___wmul
	__size_of___wmul	equ	__end_of___wmul-___wmul
	
___wmul:	
	opt	stack 1
; Regs used in ___wmul: [wreg+status,2+status,0]
	line	4
	
l23627:	
	clrf	(___wmul@product)
	clrf	(___wmul@product+1)
	line	7
	
l23629:	
	btfss	(___wmul@multiplier),(0)&7
	goto	u6191
	goto	u6190
u6191:
	goto	l23633
u6190:
	line	8
	
l23631:	
	movf	(___wmul@multiplicand),w
	addwf	(___wmul@product),f
	skipnc
	incf	(___wmul@product+1),f
	movf	(___wmul@multiplicand+1),w
	addwf	(___wmul@product+1),f
	line	9
	
l23633:	
	clrc
	rlf	(___wmul@multiplicand),f
	rlf	(___wmul@multiplicand+1),f
	line	10
	
l23635:	
	clrc
	rrf	(___wmul@multiplier+1),f
	rrf	(___wmul@multiplier),f
	line	11
	
l23637:	
	movf	((___wmul@multiplier+1)),w
	iorwf	((___wmul@multiplier)),w
	skipz
	goto	u6201
	goto	u6200
u6201:
	goto	l23629
u6200:
	line	12
	
l23639:	
	movf	(___wmul@product+1),w
	movwf	(?___wmul+1)
	movf	(___wmul@product),w
	movwf	(?___wmul)
	line	13
	
l19334:	
	return
	opt stack 0
GLOBAL	__end_of___wmul
	__end_of___wmul:
;; =============== function ___wmul ends ============

	signat	___wmul,8314
	global	___bmul
psect	text1420,local,class=CODE,delta=2
global __ptext1420
__ptext1420:

;; *************** function ___bmul *****************
;; Defined at:
;;		line 3 in file "E:\LT\Soft\HI-TECH Software\PICC\9.83\sources\bmul.c"
;; Parameters:    Size  Location     Type
;;  multiplier      1    wreg     unsigned char 
;;  multiplicand    1    0[BANK0 ] unsigned char 
;; Auto vars:     Size  Location     Type
;;  multiplier      1    2[BANK0 ] unsigned char 
;;  product         1    1[BANK0 ] unsigned char 
;; Return value:  Size  Location     Type
;;                  1    wreg      unsigned char 
;; Registers used:
;;		wreg, status,2, status,0
;; Tracked objects:
;;		On entry : 60/0
;;		On exit  : 60/0
;;		Unchanged: FFF9F/0
;; Data sizes:     COMMON   BANK0   BANK3   BANK1   BANK2
;;      Params:         0       1       0       0       0
;;      Locals:         0       2       0       0       0
;;      Temps:          0       0       0       0       0
;;      Totals:         0       3       0       0       0
;;Total ram usage:        3 bytes
;; Hardware stack levels used:    1
;; Hardware stack levels required when called:    3
;; This function calls:
;;		Nothing
;; This function is called by:
;;		_get_cur_bat_lev
;; This function uses a non-reentrant model
;;
psect	text1420
	file	"E:\LT\Soft\HI-TECH Software\PICC\9.83\sources\bmul.c"
	line	3
	global	__size_of___bmul
	__size_of___bmul	equ	__end_of___bmul-___bmul
	
___bmul:	
	opt	stack 1
; Regs used in ___bmul: [wreg+status,2+status,0]
;___bmul@multiplier stored from wreg
	movwf	(___bmul@multiplier)
	line	4
	
l23611:	
	clrf	(___bmul@product)
	line	7
	
l23613:	
	btfss	(___bmul@multiplier),(0)&7
	goto	u6171
	goto	u6170
u6171:
	goto	l23617
u6170:
	line	8
	
l23615:	
	movf	(___bmul@multiplicand),w
	addwf	(___bmul@product),f
	line	9
	
l23617:	
	clrc
	rlf	(___bmul@multiplicand),f
	line	10
	
l23619:	
	clrc
	rrf	(___bmul@multiplier),f
	line	11
	
l23621:	
	movf	(___bmul@multiplier),f
	skipz
	goto	u6181
	goto	u6180
u6181:
	goto	l23613
u6180:
	line	12
	
l23623:	
	movf	(___bmul@product),w
	line	13
	
l19328:	
	return
	opt stack 0
GLOBAL	__end_of___bmul
	__end_of___bmul:
;; =============== function ___bmul ends ============

	signat	___bmul,8313
	global	_bsp_timer0_init
psect	text1421,local,class=CODE,delta=2
global __ptext1421
__ptext1421:

;; *************** function _bsp_timer0_init *****************
;; Defined at:
;;		line 159 in file "E:\LT\Learn_project\TM56F8152\VS-325\sys_init.c"
;; Parameters:    Size  Location     Type
;;		None
;; Auto vars:     Size  Location     Type
;;		None
;; Return value:  Size  Location     Type
;;		None               void
;; Registers used:
;;		wreg, status,2, status,0
;; Tracked objects:
;;		On entry : 0/0
;;		On exit  : 60/0
;;		Unchanged: FFF9F/0
;; Data sizes:     COMMON   BANK0   BANK3   BANK1   BANK2
;;      Params:         0       0       0       0       0
;;      Locals:         0       0       0       0       0
;;      Temps:          0       0       0       0       0
;;      Totals:         0       0       0       0       0
;;Total ram usage:        0 bytes
;; Hardware stack levels used:    1
;; Hardware stack levels required when called:    3
;; This function calls:
;;		Nothing
;; This function is called by:
;;		_sys_init
;; This function uses a non-reentrant model
;;
psect	text1421
	file	"E:\LT\Learn_project\TM56F8152\VS-325\sys_init.c"
	line	159
	global	__size_of_bsp_timer0_init
	__size_of_bsp_timer0_init	equ	__end_of_bsp_timer0_init-_bsp_timer0_init
	
_bsp_timer0_init:	
	opt	stack 1
; Regs used in _bsp_timer0_init: [wreg+status,2+status,0]
	line	161
	
l23599:	
;sys_init.c: 161: TM0CTL |= 0x40;
	bcf	status, 5	;RP0=0, select bank0
	bcf	status, 6	;RP1=0, select bank0
	bsf	(17)+(6/8),(6)&7	;volatile
	line	162
;sys_init.c: 162: TM0IE = 0;
	bcf	(92/8),(92)&7
	line	163
;sys_init.c: 163: TM0IF = 0;
	bcf	(100/8),(100)&7
	line	164
;sys_init.c: 164: TM0CTL &= 0xEF;
	bcf	(17)+(4/8),(4)&7	;volatile
	line	165
	
l23601:	
;sys_init.c: 165: TM0CTL &= 0xF0;TM0CTL |= 0x03;
	movlw	(0F0h)
	andwf	(17),f	;volatile
	movlw	(03h)
	iorwf	(17),f	;volatile
	line	166
	
l23603:	
;sys_init.c: 166: TM0 = 256 - 50;
	movlw	(0CEh)
	movwf	(1)	;volatile
	line	167
	
l23605:	
;sys_init.c: 167: TM0RLD = 256 - 50;
	movlw	(0CEh)
	movwf	(16)	;volatile
	line	170
	
l23607:	
;sys_init.c: 170: TM0IE = 1;
	bsf	(92/8),(92)&7
	line	171
	
l23609:	
;sys_init.c: 171: TM0CTL &= 0xBF;
	bcf	(17)+(6/8),(6)&7	;volatile
	line	172
	
l18393:	
	return
	opt stack 0
GLOBAL	__end_of_bsp_timer0_init
	__end_of_bsp_timer0_init:
;; =============== function _bsp_timer0_init ends ============

	signat	_bsp_timer0_init,88
	global	_bsp_lvd_iwdg_init
psect	text1422,local,class=CODE,delta=2
global __ptext1422
__ptext1422:

;; *************** function _bsp_lvd_iwdg_init *****************
;; Defined at:
;;		line 78 in file "E:\LT\Learn_project\TM56F8152\VS-325\sys_init.c"
;; Parameters:    Size  Location     Type
;;		None
;; Auto vars:     Size  Location     Type
;;		None
;; Return value:  Size  Location     Type
;;		None               void
;; Registers used:
;;		wreg, status,2, status,0
;; Tracked objects:
;;		On entry : 60/0
;;		On exit  : 60/20
;;		Unchanged: FFE00/0
;; Data sizes:     COMMON   BANK0   BANK3   BANK1   BANK2
;;      Params:         0       0       0       0       0
;;      Locals:         0       0       0       0       0
;;      Temps:          0       0       0       0       0
;;      Totals:         0       0       0       0       0
;;Total ram usage:        0 bytes
;; Hardware stack levels used:    1
;; Hardware stack levels required when called:    3
;; This function calls:
;;		Nothing
;; This function is called by:
;;		_sys_init
;; This function uses a non-reentrant model
;;
psect	text1422
	file	"E:\LT\Learn_project\TM56F8152\VS-325\sys_init.c"
	line	78
	global	__size_of_bsp_lvd_iwdg_init
	__size_of_bsp_lvd_iwdg_init	equ	__end_of_bsp_lvd_iwdg_init-_bsp_lvd_iwdg_init
	
_bsp_lvd_iwdg_init:	
	opt	stack 1
; Regs used in _bsp_lvd_iwdg_init: [wreg+status,2+status,0]
	line	79
	
l23589:	
;sys_init.c: 79: LVDIE = 0;
	bcf	(104/8),(104)&7
	line	80
;sys_init.c: 80: LVDIF = 0;
	bcf	(112/8),(112)&7
	line	82
;sys_init.c: 82: LVCTL |= 0x40;
	bsf	(22)+(6/8),(6)&7	;volatile
	line	83
;sys_init.c: 83: LVCTL |= 0x20;
	bsf	(22)+(5/8),(5)&7	;volatile
	line	84
;sys_init.c: 84: LVCTL |= 0x10;
	bsf	(22)+(4/8),(4)&7	;volatile
	line	87
	
l23591:	
;sys_init.c: 87: OPTION &= 0xF3;
	movlw	(0F3h)
	bsf	status, 5	;RP0=1, select bank1
	andwf	(129)^080h,f	;volatile
	line	88
;sys_init.c: 88: OPTION |= 0x0C;
	movlw	(0Ch)
	iorwf	(129)^080h,f	;volatile
	line	89
	
l23593:	
# 89 "E:\LT\Learn_project\TM56F8152\VS-325\sys_init.c"
CLRWDT ;#
psect	text1422
	line	91
	
l23595:	
;sys_init.c: 91: WKTIE = 0;
	bcf	(91/8),(91)&7
	line	92
	
l23597:	
;sys_init.c: 92: WKTIF = 0;
	bcf	status, 5	;RP0=0, select bank0
	bcf	status, 6	;RP1=0, select bank0
	bcf	(99/8),(99)&7
	line	93
;sys_init.c: 93: OPTION &= 0xFC;
	movlw	(0FCh)
	bsf	status, 5	;RP0=1, select bank1
	andwf	(129)^080h,f	;volatile
	line	94
;sys_init.c: 94: OPTION |= 0x03;
	movlw	(03h)
	iorwf	(129)^080h,f	;volatile
	line	95
	
l18384:	
	return
	opt stack 0
GLOBAL	__end_of_bsp_lvd_iwdg_init
	__end_of_bsp_lvd_iwdg_init:
;; =============== function _bsp_lvd_iwdg_init ends ============

	signat	_bsp_lvd_iwdg_init,88
	global	_Delay_16nop
psect	text1423,local,class=CODE,delta=2
global __ptext1423
__ptext1423:

;; *************** function _Delay_16nop *****************
;; Defined at:
;;		line 11 in file "E:\LT\Learn_project\TM56F8152\VS-325\sys_init.c"
;; Parameters:    Size  Location     Type
;;		None
;; Auto vars:     Size  Location     Type
;;		None
;; Return value:  Size  Location     Type
;;		None               void
;; Registers used:
;;		None
;; Tracked objects:
;;		On entry : 0/0
;;		On exit  : 0/0
;;		Unchanged: FFE00/0
;; Data sizes:     COMMON   BANK0   BANK3   BANK1   BANK2
;;      Params:         0       0       0       0       0
;;      Locals:         0       0       0       0       0
;;      Temps:          0       0       0       0       0
;;      Totals:         0       0       0       0       0
;;Total ram usage:        0 bytes
;; Hardware stack levels used:    1
;; Hardware stack levels required when called:    3
;; This function calls:
;;		Nothing
;; This function is called by:
;;		_Sleep_Function
;;		_bsp_clock_init
;; This function uses a non-reentrant model
;;
psect	text1423
	file	"E:\LT\Learn_project\TM56F8152\VS-325\sys_init.c"
	line	11
	global	__size_of_Delay_16nop
	__size_of_Delay_16nop	equ	__end_of_Delay_16nop-_Delay_16nop
	
_Delay_16nop:	
	opt	stack 0
; Regs used in _Delay_16nop: []
	line	12
	
l23587:	
# 12 "E:\LT\Learn_project\TM56F8152\VS-325\sys_init.c"
nop ;#
# 12 "E:\LT\Learn_project\TM56F8152\VS-325\sys_init.c"
nop ;#
# 12 "E:\LT\Learn_project\TM56F8152\VS-325\sys_init.c"
nop ;#
# 12 "E:\LT\Learn_project\TM56F8152\VS-325\sys_init.c"
nop ;#
	line	13
# 13 "E:\LT\Learn_project\TM56F8152\VS-325\sys_init.c"
nop ;#
# 13 "E:\LT\Learn_project\TM56F8152\VS-325\sys_init.c"
nop ;#
# 13 "E:\LT\Learn_project\TM56F8152\VS-325\sys_init.c"
nop ;#
# 13 "E:\LT\Learn_project\TM56F8152\VS-325\sys_init.c"
nop ;#
	line	14
# 14 "E:\LT\Learn_project\TM56F8152\VS-325\sys_init.c"
nop ;#
# 14 "E:\LT\Learn_project\TM56F8152\VS-325\sys_init.c"
nop ;#
# 14 "E:\LT\Learn_project\TM56F8152\VS-325\sys_init.c"
nop ;#
# 14 "E:\LT\Learn_project\TM56F8152\VS-325\sys_init.c"
nop ;#
	line	15
# 15 "E:\LT\Learn_project\TM56F8152\VS-325\sys_init.c"
nop ;#
# 15 "E:\LT\Learn_project\TM56F8152\VS-325\sys_init.c"
nop ;#
# 15 "E:\LT\Learn_project\TM56F8152\VS-325\sys_init.c"
nop ;#
# 15 "E:\LT\Learn_project\TM56F8152\VS-325\sys_init.c"
nop ;#
psect	text1423
	line	16
	
l18371:	
	return
	opt stack 0
GLOBAL	__end_of_Delay_16nop
	__end_of_Delay_16nop:
;; =============== function _Delay_16nop ends ============

	signat	_Delay_16nop,88
	global	_bsp_gpio_init
psect	text1424,local,class=CODE,delta=2
global __ptext1424
__ptext1424:

;; *************** function _bsp_gpio_init *****************
;; Defined at:
;;		line 121 in file "E:\LT\Learn_project\TM56F8152\VS-325\sys_init.c"
;; Parameters:    Size  Location     Type
;;		None
;; Auto vars:     Size  Location     Type
;;		None
;; Return value:  Size  Location     Type
;;		None               void
;; Registers used:
;;		wreg, status,2, status,0
;; Tracked objects:
;;		On entry : 60/0
;;		On exit  : 60/0
;;		Unchanged: FFF9F/0
;; Data sizes:     COMMON   BANK0   BANK3   BANK1   BANK2
;;      Params:         0       0       0       0       0
;;      Locals:         0       0       0       0       0
;;      Temps:          0       0       0       0       0
;;      Totals:         0       0       0       0       0
;;Total ram usage:        0 bytes
;; Hardware stack levels used:    1
;; Hardware stack levels required when called:    3
;; This function calls:
;;		Nothing
;; This function is called by:
;;		_Sleep_Function
;;		_sys_init
;; This function uses a non-reentrant model
;;
psect	text1424
	file	"E:\LT\Learn_project\TM56F8152\VS-325\sys_init.c"
	line	121
	global	__size_of_bsp_gpio_init
	__size_of_bsp_gpio_init	equ	__end_of_bsp_gpio_init-_bsp_gpio_init
	
_bsp_gpio_init:	
	opt	stack 1
; Regs used in _bsp_gpio_init: [wreg+status,2+status,0]
	line	123
	
l23573:	
;sys_init.c: 123: PAD = 0b01111010;
	movlw	(07Ah)
	movwf	(5)	;volatile
	line	124
;sys_init.c: 124: PAMOD76 = PAMOD76 & 0x00 | 0x10 | 0x0C;
	movlw	(01Ch)
	bsf	status, 5	;RP0=1, select bank1
	movwf	(136)^080h	;volatile
	line	125
;sys_init.c: 125: PAMOD54 = PAMOD54 & 0x00 | 0x10 | 0x03;
	movlw	(013h)
	movwf	(135)^080h	;volatile
	line	126
;sys_init.c: 126: PAMOD32 = PAMOD32 & 0x00 | 0x80 | 0x01;
	movlw	(081h)
	movwf	(134)^080h	;volatile
	line	127
;sys_init.c: 127: PAMOD10 = PAMOD10 & 0x00 | 0x30 | 0x01;
	movlw	(031h)
	movwf	(133)^080h	;volatile
	line	130
;sys_init.c: 130: PBD = 0b01111111;
	movlw	(07Fh)
	bcf	status, 5	;RP0=0, select bank0
	movwf	(6)	;volatile
	line	131
;sys_init.c: 131: PBMOD76 = PBMOD76 & 0x00 | 0x10 | 0x03;
	movlw	(013h)
	bsf	status, 5	;RP0=1, select bank1
	movwf	(143)^080h	;volatile
	line	132
;sys_init.c: 132: PBMOD54 = PBMOD54 & 0x00 | 0x30 | 0x01;
	movlw	(031h)
	movwf	(142)^080h	;volatile
	line	133
;sys_init.c: 133: PBMOD32 = PBMOD32 & 0x00 | 0x10 | 0x03;
	movlw	(013h)
	movwf	(141)^080h	;volatile
	line	134
;sys_init.c: 134: PBMOD10 = PBMOD10 & 0x00 | 0x10 | 0x01;
	movlw	(011h)
	movwf	(140)^080h	;volatile
	line	137
	
l23575:	
;sys_init.c: 137: PDD = 0b00000000;
	bcf	status, 5	;RP0=0, select bank0
	clrf	(7)	;volatile
	line	138
	
l23577:	
;sys_init.c: 138: PDMOD10 = PDMOD10 & 0x00 | 0x10 | 0x01;
	movlw	(011h)
	bsf	status, 5	;RP0=1, select bank1
	movwf	(144)^080h	;volatile
	line	140
	
l23579:	
;sys_init.c: 140: PINMOD &= 0xD8;
	movlw	(0D8h)
	bcf	status, 5	;RP0=0, select bank2
	bsf	status, 6	;RP1=1, select bank2
	andwf	(261)^0100h,f	;volatile
	line	144
	
l23581:	
;sys_init.c: 144: ADCTL &= 0xF8;
	movlw	(0F8h)
	bcf	status, 6	;RP1=0, select bank0
	andwf	(24),f	;volatile
	line	145
	
l23583:	
;sys_init.c: 145: ADCTL |= 0x05;
	movlw	(05h)
	iorwf	(24),f	;volatile
	line	146
	
l23585:	
;sys_init.c: 146: ADCTL2 &= 0x3F;
	movlw	(03Fh)
	andwf	(25),f	;volatile
	line	148
	
l18390:	
	return
	opt stack 0
GLOBAL	__end_of_bsp_gpio_init
	__end_of_bsp_gpio_init:
;; =============== function _bsp_gpio_init ends ============

	signat	_bsp_gpio_init,88
	global	_key_scan
psect	text1425,local,class=CODE,delta=2
global __ptext1425
__ptext1425:

;; *************** function _key_scan *****************
;; Defined at:
;;		line 16 in file "E:\LT\Learn_project\TM56F8152\VS-325\key.c"
;; Parameters:    Size  Location     Type
;;		None
;; Auto vars:     Size  Location     Type
;;		None
;; Return value:  Size  Location     Type
;;                  1    wreg      unsigned char 
;; Registers used:
;;		wreg, status,2, status,0
;; Tracked objects:
;;		On entry : 60/0
;;		On exit  : 60/0
;;		Unchanged: FFF9F/0
;; Data sizes:     COMMON   BANK0   BANK3   BANK1   BANK2
;;      Params:         0       0       0       0       0
;;      Locals:         0       0       0       0       0
;;      Temps:          0       0       0       0       0
;;      Totals:         0       0       0       0       0
;;Total ram usage:        0 bytes
;; Hardware stack levels used:    1
;; Hardware stack levels required when called:    3
;; This function calls:
;;		Nothing
;; This function is called by:
;;		_key_set
;; This function uses a non-reentrant model
;;
psect	text1425
	file	"E:\LT\Learn_project\TM56F8152\VS-325\key.c"
	line	16
	global	__size_of_key_scan
	__size_of_key_scan	equ	__end_of_key_scan-_key_scan
	
_key_scan:	
	opt	stack 1
; Regs used in _key_scan: [wreg+status,2+status,0]
	line	19
	
l23551:	
;key.c: 17: static unsigned char cnt = 0;
;key.c: 19: if(PAD3 == 0)
	btfsc	(43/8),(43)&7
	goto	u6121
	goto	u6120
u6121:
	goto	l23559
u6120:
	line	21
	
l23553:	
;key.c: 20: {
;key.c: 21: if(cnt<3)cnt++;
	movlw	(03h)
	subwf	(key_scan@cnt),w
	skipnc
	goto	u6131
	goto	u6130
u6131:
	goto	l11700
u6130:
	
l23555:	
	incf	(key_scan@cnt),f
	goto	l11703
	line	22
	
l11700:	
	line	24
;key.c: 22: else
;key.c: 23: {
;key.c: 24: if(flag_2._bit._bit7 == 0)
	btfsc	(_flag_2),7
	goto	u6141
	goto	u6140
u6141:
	goto	l11703
u6140:
	line	26
	
l23557:	
;key.c: 25: {
;key.c: 26: flag_2._bit._bit7 = 1;
	bsf	(_flag_2),7
	goto	l11703
	line	32
	
l23559:	
;key.c: 30: else
;key.c: 31: {
;key.c: 32: if(cnt)cnt--;
	movf	(key_scan@cnt),w
	skipz
	goto	u6150
	goto	l11704
u6150:
	
l23561:	
	decf	(key_scan@cnt),f
	goto	l11703
	line	33
	
l11704:	
	line	35
;key.c: 33: else
;key.c: 34: {
;key.c: 35: if(flag_2._bit._bit7 == 1)
	btfss	(_flag_2),7
	goto	u6161
	goto	u6160
u6161:
	goto	l11703
u6160:
	line	37
	
l23563:	
;key.c: 36: {
;key.c: 37: flag_2._bit._bit7 = 0;
	bcf	(_flag_2),7
	line	38
	
l23565:	
;key.c: 38: return 1;
	movlw	(01h)
	goto	l11707
	line	42
	
l11703:	
	line	43
;key.c: 40: }
;key.c: 41: }
;key.c: 42: }
;key.c: 43: return 0;
	movlw	(0)
	line	44
	
l11707:	
	return
	opt stack 0
GLOBAL	__end_of_key_scan
	__end_of_key_scan:
;; =============== function _key_scan ends ============

	signat	_key_scan,89
	global	_PWM_ALL_Off
psect	text1426,local,class=CODE,delta=2
global __ptext1426
__ptext1426:

;; *************** function _PWM_ALL_Off *****************
;; Defined at:
;;		line 113 in file "E:\LT\Learn_project\TM56F8152\VS-325\pwm_heat.c"
;; Parameters:    Size  Location     Type
;;		None
;; Auto vars:     Size  Location     Type
;;		None
;; Return value:  Size  Location     Type
;;		None               void
;; Registers used:
;;		status,2
;; Tracked objects:
;;		On entry : 40/0
;;		On exit  : 60/0
;;		Unchanged: FFF9F/0
;; Data sizes:     COMMON   BANK0   BANK3   BANK1   BANK2
;;      Params:         0       0       0       0       0
;;      Locals:         0       0       0       0       0
;;      Temps:          0       0       0       0       0
;;      Totals:         0       0       0       0       0
;;Total ram usage:        0 bytes
;; Hardware stack levels used:    1
;; Hardware stack levels required when called:    3
;; This function calls:
;;		Nothing
;; This function is called by:
;;		_Ram_Init
;;		_Puff_Function
;;		_Goto_Short_Set
;;		_Sleep_Function
;; This function uses a non-reentrant model
;;
psect	text1426
	file	"E:\LT\Learn_project\TM56F8152\VS-325\pwm_heat.c"
	line	113
	global	__size_of_PWM_ALL_Off
	__size_of_PWM_ALL_Off	equ	__end_of_PWM_ALL_Off-_PWM_ALL_Off
	
_PWM_ALL_Off:	
	opt	stack 2
; Regs used in _PWM_ALL_Off: [status,2]
	line	114
	
l23543:	
;pwm_heat.c: 114: PBD4=1;
	bcf	status, 5	;RP0=0, select bank0
	bsf	(52/8),(52)&7
	line	115
;pwm_heat.c: 115: PBD1=1;
	bsf	(49/8),(49)&7
	line	117
	
l23545:	
;pwm_heat.c: 117: heat_pwm1_duty = 0;
	clrf	(_heat_pwm1_duty)
	line	118
;pwm_heat.c: 118: heat_pwm2_duty = 0;
	clrf	(_heat_pwm2_duty)
	line	120
	
l23547:	
;pwm_heat.c: 120: flag_1._bit._bit5 = 0;
	bcf	(_flag_1),5
	line	121
	
l23549:	
;pwm_heat.c: 121: flag_1._bit._bit6 = 0;
	bcf	(_flag_1),6
	line	125
	
l15111:	
	return
	opt stack 0
GLOBAL	__end_of_PWM_ALL_Off
	__end_of_PWM_ALL_Off:
;; =============== function _PWM_ALL_Off ends ============

	signat	_PWM_ALL_Off,88
	global	_Dis_Smoke_Stop
psect	text1427,local,class=CODE,delta=2
global __ptext1427
__ptext1427:

;; *************** function _Dis_Smoke_Stop *****************
;; Defined at:
;;		line 298 in file "E:\LT\Learn_project\TM56F8152\VS-325\display.c"
;; Parameters:    Size  Location     Type
;;		None
;; Auto vars:     Size  Location     Type
;;  i               1    0[BANK0 ] unsigned char 
;; Return value:  Size  Location     Type
;;                  1    wreg      unsigned char 
;; Registers used:
;;		wreg, fsr0l, fsr0h, status,2, status,0
;; Tracked objects:
;;		On entry : 60/0
;;		On exit  : 60/0
;;		Unchanged: FFF9F/0
;; Data sizes:     COMMON   BANK0   BANK3   BANK1   BANK2
;;      Params:         0       0       0       0       0
;;      Locals:         0       1       0       0       0
;;      Temps:          0       0       0       0       0
;;      Totals:         0       1       0       0       0
;;Total ram usage:        1 bytes
;; Hardware stack levels used:    1
;; Hardware stack levels required when called:    3
;; This function calls:
;;		Nothing
;; This function is called by:
;;		_lcd_mcg
;; This function uses a non-reentrant model
;;
psect	text1427
	file	"E:\LT\Learn_project\TM56F8152\VS-325\display.c"
	line	298
	global	__size_of_Dis_Smoke_Stop
	__size_of_Dis_Smoke_Stop	equ	__end_of_Dis_Smoke_Stop-_Dis_Smoke_Stop
	
_Dis_Smoke_Stop:	
	opt	stack 2
; Regs used in _Dis_Smoke_Stop: [wreg-fsr0h+status,2+status,0]
	line	299
	
l23523:	
;display.c: 299: unsigned char i = 0;
	clrf	(Dis_Smoke_Stop@i)
	line	300
;display.c: 300: switch(ui_step)
	goto	l23537
	line	304
	
l23525:	
;display.c: 303: {
;display.c: 304: ui_step_cnt = 0;
	clrf	(_ui_step_cnt)
	clrf	(_ui_step_cnt+1)
	line	305
	
l23527:	
;display.c: 305: ui_step++;
	incf	(_ui_step),f
	line	307
;display.c: 306: }
;display.c: 307: break;
	goto	l23539
	line	310
	
l23529:	
;display.c: 309: {
;display.c: 310: ui_step_cnt++;
	incf	(_ui_step_cnt),f
	skipnz
	incf	(_ui_step_cnt+1),f
	line	311
	
l23531:	
;display.c: 311: if(ui_step_cnt<=150){}
	movlw	high(097h)
	subwf	(_ui_step_cnt+1),w
	movlw	low(097h)
	skipnz
	subwf	(_ui_step_cnt),w
	skipnc
	goto	u6111
	goto	u6110
u6111:
	goto	l8292
u6110:
	goto	l23539
	line	312
	
l8292:	
;display.c: 312: else {i=1;}
	clrf	(Dis_Smoke_Stop@i)
	incf	(Dis_Smoke_Stop@i),f
	goto	l23539
	line	300
	
l23537:	
	movf	(_ui_step),w
	; Switch size 1, requested type "space"
; Number of cases is 2, Range of values is 0 to 1
; switch strategies available:
; Name         Instructions Cycles
; simple_byte            7     4 (average)
; direct_byte           11     7 (fixed)
; jumptable            260     6 (fixed)
; rangetable             6     6 (fixed)
; spacedrange           10     9 (fixed)
; locatedrange           2     3 (fixed)
;	Chosen strategy is simple_byte

	opt asmopt_off
	xorlw	0^0	; case 0
	skipnz
	goto	l23525
	xorlw	1^0	; case 1
	skipnz
	goto	l23529
	goto	l23539
	opt asmopt_on

	line	318
	
l23539:	
;display.c: 318: return i;
	movf	(Dis_Smoke_Stop@i),w
	line	319
	
l8295:	
	return
	opt stack 0
GLOBAL	__end_of_Dis_Smoke_Stop
	__end_of_Dis_Smoke_Stop:
;; =============== function _Dis_Smoke_Stop ends ============

	signat	_Dis_Smoke_Stop,89
	global	_LED_All_Set
psect	text1428,local,class=CODE,delta=2
global __ptext1428
__ptext1428:

;; *************** function _LED_All_Set *****************
;; Defined at:
;;		line 155 in file "E:\LT\Learn_project\TM56F8152\VS-325\led_drv.c"
;; Parameters:    Size  Location     Type
;;  disbuff         1    wreg     unsigned char 
;; Auto vars:     Size  Location     Type
;;  disbuff         1    0[BANK0 ] unsigned char 
;;  i               1    1[BANK0 ] unsigned char 
;; Return value:  Size  Location     Type
;;		None               void
;; Registers used:
;;		wreg, fsr0l, fsr0h, status,2, status,0
;; Tracked objects:
;;		On entry : 0/20
;;		On exit  : 160/0
;;		Unchanged: FFE9F/0
;; Data sizes:     COMMON   BANK0   BANK3   BANK1   BANK2
;;      Params:         0       0       0       0       0
;;      Locals:         0       2       0       0       0
;;      Temps:          0       0       0       0       0
;;      Totals:         0       2       0       0       0
;;Total ram usage:        2 bytes
;; Hardware stack levels used:    1
;; Hardware stack levels required when called:    3
;; This function calls:
;;		Nothing
;; This function is called by:
;;		_Dis_Device_On
;;		_Dis_Device_Off
;;		_Dis_PowerUp
;;		_Dis_Switch_On
;;		_Dis_Smoke
;;		_Dis_Smoke_TimeOut
;;		_Dis_ChargerIn
;;		_lcd_mcg
;;		_Sleep_Function
;; This function uses a non-reentrant model
;;
psect	text1428
	file	"E:\LT\Learn_project\TM56F8152\VS-325\led_drv.c"
	line	155
	global	__size_of_LED_All_Set
	__size_of_LED_All_Set	equ	__end_of_LED_All_Set-_LED_All_Set
	
_LED_All_Set:	
	opt	stack 2
; Regs used in _LED_All_Set: [wreg-fsr0h+status,2+status,0]
;LED_All_Set@disbuff stored from wreg
	line	157
	bcf	status, 5	;RP0=0, select bank0
	bcf	status, 6	;RP1=0, select bank0
	movwf	(LED_All_Set@disbuff)
	
l23511:	
;led_drv.c: 156: unsigned char i;
;led_drv.c: 157: for(i=0;i<7;i++)
	clrf	(LED_All_Set@i)
	line	159
	
l23517:	
;led_drv.c: 158: {
;led_drv.c: 159: LED_Data[i].data1 = disbuff;
	movf	(LED_All_Set@i),w
	addlw	_LED_Data&0ffh
	movwf	fsr0
	movf	(LED_All_Set@disbuff),w
	bcf	status, 7	;select IRP bank0
	movwf	indf
	line	157
	
l23519:	
	incf	(LED_All_Set@i),f
	
l23521:	
	movlw	(07h)
	subwf	(LED_All_Set@i),w
	skipc
	goto	u6101
	goto	u6100
u6101:
	goto	l23517
u6100:
	line	161
	
l13448:	
	return
	opt stack 0
GLOBAL	__end_of_LED_All_Set
	__end_of_LED_All_Set:
;; =============== function _LED_All_Set ends ============

	signat	_LED_All_Set,4216
	global	_Dis_Bat_Level
psect	text1429,local,class=CODE,delta=2
global __ptext1429
__ptext1429:

;; *************** function _Dis_Bat_Level *****************
;; Defined at:
;;		line 16 in file "E:\LT\Learn_project\TM56F8152\VS-325\display.c"
;; Parameters:    Size  Location     Type
;;  BAT_Level       1    wreg     unsigned char 
;; Auto vars:     Size  Location     Type
;;  BAT_Level       1    0[BANK0 ] unsigned char 
;; Return value:  Size  Location     Type
;;		None               void
;; Registers used:
;;		wreg
;; Tracked objects:
;;		On entry : 60/0
;;		On exit  : 60/0
;;		Unchanged: FFF9F/0
;; Data sizes:     COMMON   BANK0   BANK3   BANK1   BANK2
;;      Params:         0       0       0       0       0
;;      Locals:         0       1       0       0       0
;;      Temps:          0       0       0       0       0
;;      Totals:         0       1       0       0       0
;;Total ram usage:        1 bytes
;; Hardware stack levels used:    1
;; Hardware stack levels required when called:    3
;; This function calls:
;;		Nothing
;; This function is called by:
;;		_Dis_Switch_On
;; This function uses a non-reentrant model
;;
psect	text1429
	file	"E:\LT\Learn_project\TM56F8152\VS-325\display.c"
	line	16
	global	__size_of_Dis_Bat_Level
	__size_of_Dis_Bat_Level	equ	__end_of_Dis_Bat_Level-_Dis_Bat_Level
	
_Dis_Bat_Level:	
	opt	stack 1
; Regs used in _Dis_Bat_Level: [wreg]
;Dis_Bat_Level@BAT_Level stored from wreg
	movwf	(Dis_Bat_Level@BAT_Level)
	line	17
	
l23499:	
;display.c: 17: if(BAT_Level >= 100)
	movlw	(064h)
	subwf	(Dis_Bat_Level@BAT_Level),w
	skipc
	goto	u6071
	goto	u6070
u6071:
	goto	l23503
u6070:
	line	19
	
l23501:	
;display.c: 18: {
;display.c: 19: LED_Data[5].Data_bit.bit1=1;LED_Data[5].Data_bit.bit2=1;LED_Data[5].Data_bit.bit3=1;LED_Data[5].Data_bit.bit4=1;
	bsf	0+(_LED_Data)+05h,1
	bsf	0+(_LED_Data)+05h,2
	bsf	0+(_LED_Data)+05h,3
	bsf	0+(_LED_Data)+05h,4
	line	20
;display.c: 20: }
	goto	l8180
	line	21
	
l23503:	
;display.c: 21: else if(BAT_Level >= 75)
	movlw	(04Bh)
	subwf	(Dis_Bat_Level@BAT_Level),w
	skipc
	goto	u6081
	goto	u6080
u6081:
	goto	l23507
u6080:
	line	23
	
l23505:	
;display.c: 22: {
;display.c: 23: LED_Data[5].Data_bit.bit1=1;LED_Data[5].Data_bit.bit2=1;LED_Data[5].Data_bit.bit3=1;LED_Data[5].Data_bit.bit4=0;
	bsf	0+(_LED_Data)+05h,1
	bsf	0+(_LED_Data)+05h,2
	bsf	0+(_LED_Data)+05h,3
	bcf	0+(_LED_Data)+05h,4
	line	24
;display.c: 24: }
	goto	l8180
	line	25
	
l23507:	
;display.c: 25: else if(BAT_Level >= 50)
	movlw	(032h)
	subwf	(Dis_Bat_Level@BAT_Level),w
	skipc
	goto	u6091
	goto	u6090
u6091:
	goto	l8178
u6090:
	line	27
	
l23509:	
;display.c: 26: {
;display.c: 27: LED_Data[5].Data_bit.bit1=1;LED_Data[5].Data_bit.bit2=1;LED_Data[5].Data_bit.bit3=0;LED_Data[5].Data_bit.bit4=0;
	bsf	0+(_LED_Data)+05h,1
	bsf	0+(_LED_Data)+05h,2
	bcf	0+(_LED_Data)+05h,3
	bcf	0+(_LED_Data)+05h,4
	line	28
;display.c: 28: }
	goto	l8180
	line	29
	
l8178:	
	line	31
;display.c: 29: else
;display.c: 30: {
;display.c: 31: LED_Data[5].Data_bit.bit1=1;LED_Data[5].Data_bit.bit2=0;LED_Data[5].Data_bit.bit3=0;LED_Data[5].Data_bit.bit4=0;
	bsf	0+(_LED_Data)+05h,1
	bcf	0+(_LED_Data)+05h,2
	bcf	0+(_LED_Data)+05h,3
	bcf	0+(_LED_Data)+05h,4
	line	33
	
l8180:	
	return
	opt stack 0
GLOBAL	__end_of_Dis_Bat_Level
	__end_of_Dis_Bat_Level:
;; =============== function _Dis_Bat_Level ends ============

	signat	_Dis_Bat_Level,4216
	global	_UI_Index_Set
psect	text1430,local,class=CODE,delta=2
global __ptext1430
__ptext1430:

;; *************** function _UI_Index_Set *****************
;; Defined at:
;;		line 479 in file "E:\LT\Learn_project\TM56F8152\VS-325\display.c"
;; Parameters:    Size  Location     Type
;;  index_mode      1    wreg     enum E2458
;;  worktime        2    0[BANK0 ] unsigned int 
;; Auto vars:     Size  Location     Type
;;  index_mode      1    2[BANK0 ] enum E2458
;; Return value:  Size  Location     Type
;;		None               void
;; Registers used:
;;		wreg, status,2
;; Tracked objects:
;;		On entry : 60/0
;;		On exit  : 60/0
;;		Unchanged: FFF9F/0
;; Data sizes:     COMMON   BANK0   BANK3   BANK1   BANK2
;;      Params:         0       2       0       0       0
;;      Locals:         0       1       0       0       0
;;      Temps:          0       0       0       0       0
;;      Totals:         0       3       0       0       0
;;Total ram usage:        3 bytes
;; Hardware stack levels used:    1
;; Hardware stack levels required when called:    3
;; This function calls:
;;		Nothing
;; This function is called by:
;;		_charge_mng
;;		_Dis_Smoke
;;		_lcd_mcg
;;		_my_main
;;		_key_drv
;;		_switch_drv
;;		_Puff_Function
;;		_Goto_Short_Set
;; This function uses a non-reentrant model
;;
psect	text1430
	file	"E:\LT\Learn_project\TM56F8152\VS-325\display.c"
	line	479
	global	__size_of_UI_Index_Set
	__size_of_UI_Index_Set	equ	__end_of_UI_Index_Set-_UI_Index_Set
	
_UI_Index_Set:	
	opt	stack 1
; Regs used in _UI_Index_Set: [wreg+status,2]
;UI_Index_Set@index_mode stored from wreg
	movwf	(UI_Index_Set@index_mode)
	line	480
	
l23491:	
;display.c: 480: ui_index = index_mode;
	movf	(UI_Index_Set@index_mode),w
	movwf	(_ui_index)
	line	481
;display.c: 481: ui_time_cnt = worktime;
	movf	(UI_Index_Set@worktime+1),w
	movwf	(_ui_time_cnt+1)
	movf	(UI_Index_Set@worktime),w
	movwf	(_ui_time_cnt)
	line	482
	
l23493:	
;display.c: 482: ui_step = 0;
	clrf	(_ui_step)
	line	483
	
l23495:	
;display.c: 483: breathcnt = 0;
	clrf	(_breathcnt)
	line	484
	
l23497:	
;display.c: 484: dutycnt = 0;
	clrf	(_dutycnt)
	line	485
	
l8377:	
	return
	opt stack 0
GLOBAL	__end_of_UI_Index_Set
	__end_of_UI_Index_Set:
;; =============== function _UI_Index_Set ends ============

	signat	_UI_Index_Set,8312
	global	_ADC_Sample
psect	text1431,local,class=CODE,delta=2
global __ptext1431
__ptext1431:

;; *************** function _ADC_Sample *****************
;; Defined at:
;;		line 12 in file "E:\LT\Learn_project\TM56F8152\VS-325\adc_drv.c"
;; Parameters:    Size  Location     Type
;;  ADC_CHx         1    wreg     unsigned char 
;;  Filter          1    0[BANK0 ] unsigned char 
;; Auto vars:     Size  Location     Type
;;  ADC_CHx         1    4[BANK0 ] unsigned char 
;;  Value           2   12[BANK0 ] unsigned int 
;;  Value_Max       2   10[BANK0 ] unsigned int 
;;  Value_Min       2    8[BANK0 ] unsigned int 
;;  Value_Sum       2    5[BANK0 ] unsigned int 
;;  i_max           1    7[BANK0 ] unsigned char 
;; Return value:  Size  Location     Type
;;                  2    0[BANK0 ] unsigned int 
;; Registers used:
;;		wreg, status,2, status,0
;; Tracked objects:
;;		On entry : 60/0
;;		On exit  : 60/0
;;		Unchanged: FFF9F/0
;; Data sizes:     COMMON   BANK0   BANK3   BANK1   BANK2
;;      Params:         0       2       0       0       0
;;      Locals:         0      10       0       0       0
;;      Temps:          0       2       0       0       0
;;      Totals:         0      14       0       0       0
;;Total ram usage:       14 bytes
;; Hardware stack levels used:    1
;; Hardware stack levels required when called:    3
;; This function calls:
;;		Nothing
;; This function is called by:
;;		_get_init_bat_lev
;;		_cal_bat_lev
;;		_charge_in_detect
;;		_switch_read
;;		_Load_AD_Function
;; This function uses a non-reentrant model
;;
psect	text1431
	file	"E:\LT\Learn_project\TM56F8152\VS-325\adc_drv.c"
	line	12
	global	__size_of_ADC_Sample
	__size_of_ADC_Sample	equ	__end_of_ADC_Sample-_ADC_Sample
	
_ADC_Sample:	
	opt	stack 2
; Regs used in _ADC_Sample: [wreg+status,2+status,0]
;ADC_Sample@ADC_CHx stored from wreg
	movwf	(ADC_Sample@ADC_CHx)
	line	13
	
l23449:	
	
l23451:	
	movlw	low(01000h)
	movwf	(ADC_Sample@Value_Min)
	movlw	high(01000h)
	movwf	((ADC_Sample@Value_Min))+1
	
l23453:	
	clrf	(ADC_Sample@Value_Max)
	clrf	(ADC_Sample@Value_Max+1)
	
l23455:	
	clrf	(ADC_Sample@Value_Sum)
	clrf	(ADC_Sample@Value_Sum+1)
	line	14
	
l23457:	
;adc_drv.c: 14: unsigned char i_max = 0;
	clrf	(ADC_Sample@i_max)
	line	16
	
l23459:	
;adc_drv.c: 16: ADCTL2 &= 0xE0;
	movlw	(0E0h)
	andwf	(25),f	;volatile
	line	17
	
l23461:	
;adc_drv.c: 17: ADCTL2 |= ADC_CHx;
	movf	(ADC_Sample@ADC_CHx),w
	iorwf	(25),f	;volatile
	line	21
	
l23463:	
;adc_drv.c: 20: {
;adc_drv.c: 21: ADST = 1;
	bsf	(195/8),(195)&7
	line	22
;adc_drv.c: 22: while(ADST);
	
l3225:	
	btfsc	(195/8),(195)&7
	goto	u6011
	goto	u6010
u6011:
	goto	l3225
u6010:
	line	23
	
l23465:	
;adc_drv.c: 23: Value = ADCDH;
	movf	(23),w	;volatile
	movwf	(ADC_Sample@Value)
	clrf	(ADC_Sample@Value+1)
	line	24
;adc_drv.c: 24: Value <<= 4;
	swapf	(ADC_Sample@Value),f
	swapf	(ADC_Sample@Value+1),f
	movlw	0f0h
	andwf	(ADC_Sample@Value+1),f
	movf	(ADC_Sample@Value),w
	andlw	0fh
	iorwf	(ADC_Sample@Value+1),f
	movlw	0f0h
	andwf	(ADC_Sample@Value),f
	line	25
	
l23467:	
;adc_drv.c: 25: Value |= (ADCTL>>4);
	swapf	(24),w	;volatile
	andlw	(0ffh shr 4) & 0ffh
	iorwf	(ADC_Sample@Value),f
	line	27
	
l23469:	
;adc_drv.c: 27: if(Value<Value_Min) Value_Min = Value;
	movf	(ADC_Sample@Value_Min+1),w
	subwf	(ADC_Sample@Value+1),w
	skipz
	goto	u6025
	movf	(ADC_Sample@Value_Min),w
	subwf	(ADC_Sample@Value),w
u6025:
	skipnc
	goto	u6021
	goto	u6020
u6021:
	goto	l3228
u6020:
	
l23471:	
	movf	(ADC_Sample@Value+1),w
	movwf	(ADC_Sample@Value_Min+1)
	movf	(ADC_Sample@Value),w
	movwf	(ADC_Sample@Value_Min)
	
l3228:	
	line	28
;adc_drv.c: 28: if(Value>=Value_Max) Value_Max = Value;
	movf	(ADC_Sample@Value_Max+1),w
	subwf	(ADC_Sample@Value+1),w
	skipz
	goto	u6035
	movf	(ADC_Sample@Value_Max),w
	subwf	(ADC_Sample@Value),w
u6035:
	skipc
	goto	u6031
	goto	u6030
u6031:
	goto	l3229
u6030:
	
l23473:	
	movf	(ADC_Sample@Value+1),w
	movwf	(ADC_Sample@Value_Max+1)
	movf	(ADC_Sample@Value),w
	movwf	(ADC_Sample@Value_Max)
	
l3229:	
	line	29
;adc_drv.c: 29: Value_Sum += Value;
	movf	(ADC_Sample@Value),w
	addwf	(ADC_Sample@Value_Sum),f
	skipnc
	incf	(ADC_Sample@Value_Sum+1),f
	movf	(ADC_Sample@Value+1),w
	addwf	(ADC_Sample@Value_Sum+1),f
	line	31
;adc_drv.c: 31: if(Filter)
	movf	(ADC_Sample@Filter),w
	skipz
	goto	u6040
	goto	l23481
u6040:
	line	33
	
l23475:	
;adc_drv.c: 32: {
;adc_drv.c: 33: i_max++;
	incf	(ADC_Sample@i_max),f
	line	34
	
l23477:	
;adc_drv.c: 34: if(i_max >= 4) break;
	movlw	(04h)
	subwf	(ADC_Sample@i_max),w
	skipc
	goto	u6051
	goto	u6050
u6051:
	goto	l23463
u6050:
	line	39
	
l23481:	
;adc_drv.c: 37: }
;adc_drv.c: 39: if(Filter) Value = (Value_Sum-Value_Min-Value_Max)>>1;
	movf	(ADC_Sample@Filter),w
	skipz
	goto	u6060
	goto	l23487
u6060:
	
l23483:	
	movf	(ADC_Sample@Value_Max),w
	addwf	(ADC_Sample@Value_Min),w
	movwf	(??_ADC_Sample+0)+0
	movf	(ADC_Sample@Value_Max+1),w
	skipnc
	incf	(ADC_Sample@Value_Max+1),w
	addwf	(ADC_Sample@Value_Min+1),w
	movwf	1+(??_ADC_Sample+0)+0
	comf	(??_ADC_Sample+0)+0,f
	comf	(??_ADC_Sample+0)+1,f
	incf	(??_ADC_Sample+0)+0,f
	skipnz
	incf	(??_ADC_Sample+0)+1,f
	movf	0+(??_ADC_Sample+0)+0,w
	movwf	(ADC_Sample@Value)
	movf	1+(??_ADC_Sample+0)+0,w
	movwf	(ADC_Sample@Value+1)
	
l23485:	
	movf	(ADC_Sample@Value_Sum),w
	addwf	(ADC_Sample@Value),f
	skipnc
	incf	(ADC_Sample@Value+1),f
	movf	(ADC_Sample@Value_Sum+1),w
	addwf	(ADC_Sample@Value+1),f
	clrc
	rrf	(ADC_Sample@Value+1),f
	rrf	(ADC_Sample@Value),f
	line	41
	
l23487:	
;adc_drv.c: 41: return Value;
	movf	(ADC_Sample@Value+1),w
	movwf	(?_ADC_Sample+1)
	movf	(ADC_Sample@Value),w
	movwf	(?_ADC_Sample)
	line	42
	
l3236:	
	return
	opt stack 0
GLOBAL	__end_of_ADC_Sample
	__end_of_ADC_Sample:
;; =============== function _ADC_Sample ends ============

	signat	_ADC_Sample,8314
	global	_timer0_int
psect	text1432,local,class=CODE,delta=2
global __ptext1432
__ptext1432:

;; *************** function _timer0_int *****************
;; Defined at:
;;		line 24 in file "E:\LT\Learn_project\TM56F8152\VS-325\main.c"
;; Parameters:    Size  Location     Type
;;		None
;; Auto vars:     Size  Location     Type
;;		None
;; Return value:  Size  Location     Type
;;		None               void
;; Registers used:
;;		wreg, fsr0l, fsr0h, fsr1l, fsr1h, status,2, status,0, btemp+1, pclath, cstack
;; Tracked objects:
;;		On entry : 0/0
;;		On exit  : 60/0
;;		Unchanged: FFF9F/0
;; Data sizes:     COMMON   BANK0   BANK3   BANK1   BANK2
;;      Params:         0       0       0       0       0
;;      Locals:         0       0       0       0       0
;;      Temps:          4       0       0       0       0
;;      Totals:         4       0       0       0       0
;;Total ram usage:        4 bytes
;; Hardware stack levels used:    1
;; Hardware stack levels required when called:    2
;; This function calls:
;;		_LED_Drv
;;		_Heat_PWM_Drv
;; This function is called by:
;;		Interrupt level 1
;; This function uses a non-reentrant model
;;
psect	text1432
	file	"E:\LT\Learn_project\TM56F8152\VS-325\main.c"
	line	24
	global	__size_of_timer0_int
	__size_of_timer0_int	equ	__end_of_timer0_int-_timer0_int
	
_timer0_int:	
	opt	stack 0
; Regs used in _timer0_int: [allreg]
psect	intentry,class=CODE,delta=2
global __pintentry
__pintentry:
global interrupt_function
interrupt_function:
	global saved_w
	saved_w	set	btemp+0
	movwf	saved_w
	swapf	status,w
	movwf	(??_timer0_int+0)
	movf	fsr0,w
	movwf	(??_timer0_int+1)
	movf	pclath,w
	movwf	(??_timer0_int+2)
	bcf	status, 5	;RP0=0, select bank0
	bcf	status, 6	;RP1=0, select bank0
	movf	btemp+1,w
	movwf	(??_timer0_int+3)
	ljmp	_timer0_int
psect	text1432
	line	25
	
i1l21631:	
;main.c: 25: if(TM0IF)
	btfss	(100/8),(100)&7
	goto	u301_21
	goto	u301_20
u301_21:
	goto	i1l1633
u301_20:
	line	27
	
i1l21633:	
;main.c: 26: {
;main.c: 27: TM0IF = 0;
	bcf	(100/8),(100)&7
	line	29
	
i1l21635:	
;main.c: 29: LED_Drv();
	fcall	_LED_Drv
	line	30
	
i1l21637:	
;main.c: 30: Heat_PWM_Drv();
	fcall	_Heat_PWM_Drv
	line	32
	
i1l21639:	
;main.c: 32: if(time_cnt_1ms < 0xff) time_cnt_1ms++;
	movf	(_time_cnt_1ms),w
	xorlw	0FFh
	skipnz
	goto	u302_21
	goto	u302_20
u302_21:
	goto	i1l21643
u302_20:
	
i1l21641:	
	incf	(_time_cnt_1ms),f
	line	34
	
i1l21643:	
;main.c: 34: if(time_cnt_1ms == 20)
	movf	(_time_cnt_1ms),w
	xorlw	014h
	skipz
	goto	u303_21
	goto	u303_20
u303_21:
	goto	i1l1633
u303_20:
	line	36
	
i1l21645:	
;main.c: 35: {
;main.c: 36: time_cnt_1ms = 0;
	clrf	(_time_cnt_1ms)
	line	37
	
i1l21647:	
;main.c: 37: flag_Time1._bit._bit5 = 1;
	bsf	(_flag_Time1),5
	line	39
	
i1l21649:	
;main.c: 39: if(time_cnt_2ms < 0xff) time_cnt_2ms++;
	movf	(_time_cnt_2ms),w
	xorlw	0FFh
	skipnz
	goto	u304_21
	goto	u304_20
u304_21:
	goto	i1l21653
u304_20:
	
i1l21651:	
	incf	(_time_cnt_2ms),f
	line	40
	
i1l21653:	
;main.c: 40: if(time_cnt_2ms == 2)
	movf	(_time_cnt_2ms),w
	xorlw	02h
	skipz
	goto	u305_21
	goto	u305_20
u305_21:
	goto	i1l21659
u305_20:
	line	42
	
i1l21655:	
;main.c: 41: {
;main.c: 42: time_cnt_2ms = 0;
	clrf	(_time_cnt_2ms)
	line	43
	
i1l21657:	
;main.c: 43: flag_Time1._bit._bit6 = 1;
	bsf	(_flag_Time1),6
	line	46
	
i1l21659:	
;main.c: 44: }
;main.c: 46: if(time_cnt_10ms < 0xff) time_cnt_10ms++;
	movf	(_time_cnt_10ms),w
	xorlw	0FFh
	skipnz
	goto	u306_21
	goto	u306_20
u306_21:
	goto	i1l21663
u306_20:
	
i1l21661:	
	incf	(_time_cnt_10ms),f
	line	47
	
i1l21663:	
;main.c: 47: if(time_cnt_10ms == 10)
	movf	(_time_cnt_10ms),w
	xorlw	0Ah
	skipz
	goto	u307_21
	goto	u307_20
u307_21:
	goto	i1l1633
u307_20:
	line	49
	
i1l21665:	
;main.c: 48: {
;main.c: 49: time_cnt_10ms = 0;
	clrf	(_time_cnt_10ms)
	line	50
	
i1l21667:	
;main.c: 50: flag_Time1._bit._bit7 = 1;
	bsf	(_flag_Time1),7
	line	52
	
i1l21669:	
;main.c: 52: if(ui_time_cnt) ui_time_cnt--;
	movf	(_ui_time_cnt+1),w
	iorwf	(_ui_time_cnt),w
	skipnz
	goto	u308_21
	goto	u308_20
u308_21:
	goto	i1l1629
u308_20:
	
i1l21671:	
	movlw	low(01h)
	subwf	(_ui_time_cnt),f
	movlw	high(01h)
	skipc
	decf	(_ui_time_cnt+1),f
	subwf	(_ui_time_cnt+1),f
	
i1l1629:	
	line	53
;main.c: 53: if(sleeptime) sleeptime--;
	bsf	status, 5	;RP0=1, select bank1
	movf	(_sleeptime+1)^080h,w
	iorwf	(_sleeptime)^080h,w
	skipnz
	goto	u309_21
	goto	u309_20
u309_21:
	goto	i1l21677
u309_20:
	
i1l21673:	
	movlw	low(01h)
	subwf	(_sleeptime)^080h,f
	movlw	high(01h)
	skipc
	decf	(_sleeptime+1)^080h,f
	subwf	(_sleeptime+1)^080h,f
	goto	i1l1633
	line	55
	
i1l21677:	
	line	59
	
i1l1633:	
	movf	(??_timer0_int+3),w
	bcf	status, 5	;RP0=0, select bank0
	movwf	btemp+1
	movf	(??_timer0_int+2),w
	movwf	pclath
	movf	(??_timer0_int+1),w
	movwf	fsr0
	swapf	(??_timer0_int+0)^0FFFFFF80h,w
	movwf	status
	swapf	saved_w,f
	swapf	saved_w,w
	retfie
	opt stack 0
GLOBAL	__end_of_timer0_int
	__end_of_timer0_int:
;; =============== function _timer0_int ends ============

	signat	_timer0_int,88
	global	_LED_Drv
psect	text1433,local,class=CODE,delta=2
global __ptext1433
__ptext1433:

;; *************** function _LED_Drv *****************
;; Defined at:
;;		line 37 in file "E:\LT\Learn_project\TM56F8152\VS-325\led_drv.c"
;; Parameters:    Size  Location     Type
;;		None
;; Auto vars:     Size  Location     Type
;;		None
;; Return value:  Size  Location     Type
;;		None               void
;; Registers used:
;;		wreg, fsr0l, fsr0h, status,2, status,0, pclath, cstack
;; Tracked objects:
;;		On entry : 60/0
;;		On exit  : 40/0
;;		Unchanged: FFF9F/0
;; Data sizes:     COMMON   BANK0   BANK3   BANK1   BANK2
;;      Params:         0       0       0       0       0
;;      Locals:         0       0       0       0       0
;;      Temps:          0       0       0       0       0
;;      Totals:         0       0       0       0       0
;;Total ram usage:        0 bytes
;; Hardware stack levels used:    1
;; Hardware stack levels required when called:    1
;; This function calls:
;;		_LED_PIN_ALL_Input
;; This function is called by:
;;		_timer0_int
;; This function uses a non-reentrant model
;;
psect	text1433
	file	"E:\LT\Learn_project\TM56F8152\VS-325\led_drv.c"
	line	37
	global	__size_of_LED_Drv
	__size_of_LED_Drv	equ	__end_of_LED_Drv-_LED_Drv
	
_LED_Drv:	
	opt	stack 0
; Regs used in _LED_Drv: [wreg-fsr0h+status,2+status,0+pclath+cstack]
	line	41
	
i1l21679:	
;led_drv.c: 38: static unsigned char led_drv_step = 0;
;led_drv.c: 39: static unsigned char cnt;
;led_drv.c: 41: if(++cnt<2) return;
	movlw	(02h)
	incf	(LED_Drv@cnt),f
	subwf	((LED_Drv@cnt)),w
	skipnc
	goto	u310_21
	goto	u310_20
u310_21:
	goto	i1l21683
u310_20:
	goto	i1l13396
	line	42
	
i1l21683:	
;led_drv.c: 42: cnt = 0;
	clrf	(LED_Drv@cnt)
	line	44
	
i1l21685:	
;led_drv.c: 44: if(flag_1._bit._bit1) return;
	btfss	(_flag_1),1
	goto	u311_21
	goto	u311_20
u311_21:
	goto	i1l21689
u311_20:
	goto	i1l13396
	line	46
	
i1l21689:	
;led_drv.c: 46: LED_PIN_ALL_Input();
	fcall	_LED_PIN_ALL_Input
	line	48
	
i1l21691:	
;led_drv.c: 48: led_drv_step++;
	bcf	status, 5	;RP0=0, select bank0
	incf	(LED_Drv@led_drv_step),f
	line	50
;led_drv.c: 50: switch (led_drv_step)
	goto	i1l21895
	line	52
;led_drv.c: 51: {
;led_drv.c: 52: case 1:
	
i1l13399:	
	line	54
;led_drv.c: 53: {
;led_drv.c: 54: if(LED_Data[0].Data_bit.bit0){PAD0 = 1;;PAMOD10 = PAMOD10 & 0xF0 | 0x06;;}
	btfss	(_LED_Data),0
	goto	u312_21
	goto	u312_20
u312_21:
	goto	i1l21697
u312_20:
	
i1l21693:	
	bsf	(40/8),(40)&7
	
i1l21695:	
	bsf	status, 5	;RP0=1, select bank1
	movf	(133)^080h,w
	andlw	0F0h
	iorlw	06h
	movwf	(133)^080h	;volatile
	line	55
	
i1l21697:	
;led_drv.c: 55: if(LED_Data[0].Data_bit.bit1){PDD1 = 1;;PDMOD10 = PDMOD10 & 0x0F | 0x60;;}
	bcf	status, 5	;RP0=0, select bank0
	btfss	(_LED_Data),1
	goto	u313_21
	goto	u313_20
u313_21:
	goto	i1l21703
u313_20:
	
i1l21699:	
	bsf	(57/8),(57)&7
	
i1l21701:	
	bsf	status, 5	;RP0=1, select bank1
	movf	(144)^080h,w
	andlw	0Fh
	iorlw	060h
	movwf	(144)^080h	;volatile
	line	56
	
i1l21703:	
;led_drv.c: 56: if(LED_Data[0].Data_bit.bit2){PDD0 = 1;;PDMOD10 = PDMOD10 & 0xF0 | 0x06;;}
	bcf	status, 5	;RP0=0, select bank0
	btfss	(_LED_Data),2
	goto	u314_21
	goto	u314_20
u314_21:
	goto	i1l21709
u314_20:
	
i1l21705:	
	bsf	(56/8),(56)&7
	
i1l21707:	
	bsf	status, 5	;RP0=1, select bank1
	movf	(144)^080h,w
	andlw	0F0h
	iorlw	06h
	movwf	(144)^080h	;volatile
	line	57
	
i1l21709:	
;led_drv.c: 57: if(LED_Data[0].Data_bit.bit3){PBD7 = 1;;PBMOD76 = PBMOD76 & 0x0F | 0x60;;}
	bcf	status, 5	;RP0=0, select bank0
	btfss	(_LED_Data),3
	goto	u315_21
	goto	u315_20
u315_21:
	goto	i1l21715
u315_20:
	
i1l21711:	
	bsf	(55/8),(55)&7
	
i1l21713:	
	bsf	status, 5	;RP0=1, select bank1
	movf	(143)^080h,w
	andlw	0Fh
	iorlw	060h
	movwf	(143)^080h	;volatile
	line	58
	
i1l21715:	
;led_drv.c: 58: if(LED_Data[0].Data_bit.bit4){PAD2 = 1;;PAMOD32 = PAMOD32 & 0xF0 | 0x06;;}
	bcf	status, 5	;RP0=0, select bank0
	btfss	(_LED_Data),4
	goto	u316_21
	goto	u316_20
u316_21:
	goto	i1l21721
u316_20:
	
i1l21717:	
	bsf	(42/8),(42)&7
	
i1l21719:	
	bsf	status, 5	;RP0=1, select bank1
	movf	(134)^080h,w
	andlw	0F0h
	iorlw	06h
	movwf	(134)^080h	;volatile
	line	60
	
i1l21721:	
;led_drv.c: 60: PAD7 = 0;;PAMOD76 = PAMOD76 & 0x0F | 0x60;;
	bcf	status, 5	;RP0=0, select bank0
	bcf	(47/8),(47)&7
	bsf	status, 5	;RP0=1, select bank1
	movf	(136)^080h,w
	andlw	0Fh
	iorlw	060h
	movwf	(136)^080h	;volatile
	line	62
;led_drv.c: 61: }
;led_drv.c: 62: break;
	goto	i1l13396
	line	63
;led_drv.c: 63: case 2:
	
i1l13406:	
	line	65
;led_drv.c: 64: {
;led_drv.c: 65: if(LED_Data[1].Data_bit.bit0){PAD7 = 1;;PAMOD76 = PAMOD76 & 0x0F | 0x60;;}
	btfss	0+(_LED_Data)+01h,0
	goto	u317_21
	goto	u317_20
u317_21:
	goto	i1l21727
u317_20:
	
i1l21723:	
	bsf	(47/8),(47)&7
	
i1l21725:	
	bsf	status, 5	;RP0=1, select bank1
	movf	(136)^080h,w
	andlw	0Fh
	iorlw	060h
	movwf	(136)^080h	;volatile
	line	66
	
i1l21727:	
;led_drv.c: 66: if(LED_Data[1].Data_bit.bit1){PDD1 = 1;;PDMOD10 = PDMOD10 & 0x0F | 0x60;;}
	bcf	status, 5	;RP0=0, select bank0
	btfss	0+(_LED_Data)+01h,1
	goto	u318_21
	goto	u318_20
u318_21:
	goto	i1l21733
u318_20:
	
i1l21729:	
	bsf	(57/8),(57)&7
	
i1l21731:	
	bsf	status, 5	;RP0=1, select bank1
	movf	(144)^080h,w
	andlw	0Fh
	iorlw	060h
	movwf	(144)^080h	;volatile
	line	67
	
i1l21733:	
;led_drv.c: 67: if(LED_Data[1].Data_bit.bit2){PDD0 = 1;;PDMOD10 = PDMOD10 & 0xF0 | 0x06;;}
	bcf	status, 5	;RP0=0, select bank0
	btfss	0+(_LED_Data)+01h,2
	goto	u319_21
	goto	u319_20
u319_21:
	goto	i1l21739
u319_20:
	
i1l21735:	
	bsf	(56/8),(56)&7
	
i1l21737:	
	bsf	status, 5	;RP0=1, select bank1
	movf	(144)^080h,w
	andlw	0F0h
	iorlw	06h
	movwf	(144)^080h	;volatile
	line	68
	
i1l21739:	
;led_drv.c: 68: if(LED_Data[1].Data_bit.bit3){PBD7 = 1;;PBMOD76 = PBMOD76 & 0x0F | 0x60;;}
	bcf	status, 5	;RP0=0, select bank0
	btfss	0+(_LED_Data)+01h,3
	goto	u320_21
	goto	u320_20
u320_21:
	goto	i1l21745
u320_20:
	
i1l21741:	
	bsf	(55/8),(55)&7
	
i1l21743:	
	bsf	status, 5	;RP0=1, select bank1
	movf	(143)^080h,w
	andlw	0Fh
	iorlw	060h
	movwf	(143)^080h	;volatile
	line	69
	
i1l21745:	
;led_drv.c: 69: if(LED_Data[1].Data_bit.bit4){PAD2 = 1;;PAMOD32 = PAMOD32 & 0xF0 | 0x06;;}
	bcf	status, 5	;RP0=0, select bank0
	btfss	0+(_LED_Data)+01h,4
	goto	u321_21
	goto	u321_20
u321_21:
	goto	i1l21751
u321_20:
	
i1l21747:	
	bsf	(42/8),(42)&7
	
i1l21749:	
	bsf	status, 5	;RP0=1, select bank1
	movf	(134)^080h,w
	andlw	0F0h
	iorlw	06h
	movwf	(134)^080h	;volatile
	line	71
	
i1l21751:	
;led_drv.c: 71: PAD0 = 0;;PAMOD10 = PAMOD10 & 0xF0 | 0x06;;
	bcf	status, 5	;RP0=0, select bank0
	bcf	(40/8),(40)&7
	bsf	status, 5	;RP0=1, select bank1
	movf	(133)^080h,w
	andlw	0F0h
	iorlw	06h
	movwf	(133)^080h	;volatile
	line	73
;led_drv.c: 72: }
;led_drv.c: 73: break;
	goto	i1l13396
	line	74
;led_drv.c: 74: case 3:
	
i1l13412:	
	line	76
;led_drv.c: 75: {
;led_drv.c: 76: if(LED_Data[2].Data_bit.bit0){PAD7 = 1;;PAMOD76 = PAMOD76 & 0x0F | 0x60;;}
	btfss	0+(_LED_Data)+02h,0
	goto	u322_21
	goto	u322_20
u322_21:
	goto	i1l21757
u322_20:
	
i1l21753:	
	bsf	(47/8),(47)&7
	
i1l21755:	
	bsf	status, 5	;RP0=1, select bank1
	movf	(136)^080h,w
	andlw	0Fh
	iorlw	060h
	movwf	(136)^080h	;volatile
	line	77
	
i1l21757:	
;led_drv.c: 77: if(LED_Data[2].Data_bit.bit1){PAD0 = 1;;PAMOD10 = PAMOD10 & 0xF0 | 0x06;;}
	bcf	status, 5	;RP0=0, select bank0
	btfss	0+(_LED_Data)+02h,1
	goto	u323_21
	goto	u323_20
u323_21:
	goto	i1l21763
u323_20:
	
i1l21759:	
	bsf	(40/8),(40)&7
	
i1l21761:	
	bsf	status, 5	;RP0=1, select bank1
	movf	(133)^080h,w
	andlw	0F0h
	iorlw	06h
	movwf	(133)^080h	;volatile
	line	78
	
i1l21763:	
;led_drv.c: 78: if(LED_Data[2].Data_bit.bit2){PDD0 = 1;;PDMOD10 = PDMOD10 & 0xF0 | 0x06;;}
	bcf	status, 5	;RP0=0, select bank0
	btfss	0+(_LED_Data)+02h,2
	goto	u324_21
	goto	u324_20
u324_21:
	goto	i1l21769
u324_20:
	
i1l21765:	
	bsf	(56/8),(56)&7
	
i1l21767:	
	bsf	status, 5	;RP0=1, select bank1
	movf	(144)^080h,w
	andlw	0F0h
	iorlw	06h
	movwf	(144)^080h	;volatile
	line	79
	
i1l21769:	
;led_drv.c: 79: if(LED_Data[2].Data_bit.bit3){PBD7 = 1;;PBMOD76 = PBMOD76 & 0x0F | 0x60;;}
	bcf	status, 5	;RP0=0, select bank0
	btfss	0+(_LED_Data)+02h,3
	goto	u325_21
	goto	u325_20
u325_21:
	goto	i1l21775
u325_20:
	
i1l21771:	
	bsf	(55/8),(55)&7
	
i1l21773:	
	bsf	status, 5	;RP0=1, select bank1
	movf	(143)^080h,w
	andlw	0Fh
	iorlw	060h
	movwf	(143)^080h	;volatile
	line	80
	
i1l21775:	
;led_drv.c: 80: if(LED_Data[2].Data_bit.bit4){PAD2 = 1;;PAMOD32 = PAMOD32 & 0xF0 | 0x06;;}
	bcf	status, 5	;RP0=0, select bank0
	btfss	0+(_LED_Data)+02h,4
	goto	u326_21
	goto	u326_20
u326_21:
	goto	i1l21781
u326_20:
	
i1l21777:	
	bsf	(42/8),(42)&7
	
i1l21779:	
	bsf	status, 5	;RP0=1, select bank1
	movf	(134)^080h,w
	andlw	0F0h
	iorlw	06h
	movwf	(134)^080h	;volatile
	line	82
	
i1l21781:	
;led_drv.c: 82: PDD1 = 0;;PDMOD10 = PDMOD10 & 0x0F | 0x60;;
	bcf	status, 5	;RP0=0, select bank0
	bcf	(57/8),(57)&7
	bsf	status, 5	;RP0=1, select bank1
	movf	(144)^080h,w
	andlw	0Fh
	iorlw	060h
	movwf	(144)^080h	;volatile
	line	84
;led_drv.c: 83: }
;led_drv.c: 84: break;
	goto	i1l13396
	line	85
;led_drv.c: 85: case 4:
	
i1l13418:	
	line	87
;led_drv.c: 86: {
;led_drv.c: 87: if(LED_Data[3].Data_bit.bit0){PAD7 = 1;;PAMOD76 = PAMOD76 & 0x0F | 0x60;;}
	btfss	0+(_LED_Data)+03h,0
	goto	u327_21
	goto	u327_20
u327_21:
	goto	i1l21787
u327_20:
	
i1l21783:	
	bsf	(47/8),(47)&7
	
i1l21785:	
	bsf	status, 5	;RP0=1, select bank1
	movf	(136)^080h,w
	andlw	0Fh
	iorlw	060h
	movwf	(136)^080h	;volatile
	line	89
	
i1l21787:	
;led_drv.c: 89: if(LED_Data[3].Data_bit.bit2){PDD1 = 1;;PDMOD10 = PDMOD10 & 0x0F | 0x60;;}
	bcf	status, 5	;RP0=0, select bank0
	btfss	0+(_LED_Data)+03h,2
	goto	u328_21
	goto	u328_20
u328_21:
	goto	i1l21793
u328_20:
	
i1l21789:	
	bsf	(57/8),(57)&7
	
i1l21791:	
	bsf	status, 5	;RP0=1, select bank1
	movf	(144)^080h,w
	andlw	0Fh
	iorlw	060h
	movwf	(144)^080h	;volatile
	line	91
	
i1l21793:	
;led_drv.c: 91: if(LED_Data[3].Data_bit.bit4){PAD2 = 1;;PAMOD32 = PAMOD32 & 0xF0 | 0x06;;}
	bcf	status, 5	;RP0=0, select bank0
	btfss	0+(_LED_Data)+03h,4
	goto	u329_21
	goto	u329_20
u329_21:
	goto	i1l21799
u329_20:
	
i1l21795:	
	bsf	(42/8),(42)&7
	
i1l21797:	
	bsf	status, 5	;RP0=1, select bank1
	movf	(134)^080h,w
	andlw	0F0h
	iorlw	06h
	movwf	(134)^080h	;volatile
	line	93
	
i1l21799:	
;led_drv.c: 93: PDD0 = 0;;PDMOD10 = PDMOD10 & 0xF0 | 0x06;;
	bcf	status, 5	;RP0=0, select bank0
	bcf	(56/8),(56)&7
	bsf	status, 5	;RP0=1, select bank1
	movf	(144)^080h,w
	andlw	0F0h
	iorlw	06h
	movwf	(144)^080h	;volatile
	line	95
;led_drv.c: 94: }
;led_drv.c: 95: break;
	goto	i1l13396
	line	96
;led_drv.c: 96: case 5:
	
i1l13422:	
	line	99
;led_drv.c: 97: {
;led_drv.c: 99: if(LED_Data[4].Data_bit.bit1){PAD0 = 1;;PAMOD10 = PAMOD10 & 0xF0 | 0x06;;}
	btfss	0+(_LED_Data)+04h,1
	goto	u330_21
	goto	u330_20
u330_21:
	goto	i1l21805
u330_20:
	
i1l21801:	
	bsf	(40/8),(40)&7
	
i1l21803:	
	bsf	status, 5	;RP0=1, select bank1
	movf	(133)^080h,w
	andlw	0F0h
	iorlw	06h
	movwf	(133)^080h	;volatile
	line	101
	
i1l21805:	
;led_drv.c: 101: if(LED_Data[4].Data_bit.bit3){PDD0 = 1;;PDMOD10 = PDMOD10 & 0xF0 | 0x06;;}
	bcf	status, 5	;RP0=0, select bank0
	btfss	0+(_LED_Data)+04h,3
	goto	u331_21
	goto	u331_20
u331_21:
	goto	i1l21811
u331_20:
	
i1l21807:	
	bsf	(56/8),(56)&7
	
i1l21809:	
	bsf	status, 5	;RP0=1, select bank1
	movf	(144)^080h,w
	andlw	0F0h
	iorlw	06h
	movwf	(144)^080h	;volatile
	line	102
	
i1l21811:	
;led_drv.c: 102: if(LED_Data[4].Data_bit.bit4){PAD2 = 1;;PAMOD32 = PAMOD32 & 0xF0 | 0x06;;}
	bcf	status, 5	;RP0=0, select bank0
	btfss	0+(_LED_Data)+04h,4
	goto	u332_21
	goto	u332_20
u332_21:
	goto	i1l21817
u332_20:
	
i1l21813:	
	bsf	(42/8),(42)&7
	
i1l21815:	
	bsf	status, 5	;RP0=1, select bank1
	movf	(134)^080h,w
	andlw	0F0h
	iorlw	06h
	movwf	(134)^080h	;volatile
	line	104
	
i1l21817:	
;led_drv.c: 104: PBD7 = 0;;PBMOD76 = PBMOD76 & 0x0F | 0x60;;
	bcf	status, 5	;RP0=0, select bank0
	bcf	(55/8),(55)&7
	bsf	status, 5	;RP0=1, select bank1
	movf	(143)^080h,w
	andlw	0Fh
	iorlw	060h
	movwf	(143)^080h	;volatile
	line	106
;led_drv.c: 105: }
;led_drv.c: 106: break;
	goto	i1l13396
	line	107
;led_drv.c: 107: case 6:
	
i1l13426:	
	line	109
;led_drv.c: 108: {
;led_drv.c: 109: if(LED_Data[5].Data_bit.bit0){PAD7 = 1;;PAMOD76 = PAMOD76 & 0x0F | 0x60;;}
	btfss	0+(_LED_Data)+05h,0
	goto	u333_21
	goto	u333_20
u333_21:
	goto	i1l21823
u333_20:
	
i1l21819:	
	bsf	(47/8),(47)&7
	
i1l21821:	
	bsf	status, 5	;RP0=1, select bank1
	movf	(136)^080h,w
	andlw	0Fh
	iorlw	060h
	movwf	(136)^080h	;volatile
	line	110
	
i1l21823:	
;led_drv.c: 110: if(LED_Data[5].Data_bit.bit1){PAD0 = 1;;PAMOD10 = PAMOD10 & 0xF0 | 0x06;;}
	bcf	status, 5	;RP0=0, select bank0
	btfss	0+(_LED_Data)+05h,1
	goto	u334_21
	goto	u334_20
u334_21:
	goto	i1l21829
u334_20:
	
i1l21825:	
	bsf	(40/8),(40)&7
	
i1l21827:	
	bsf	status, 5	;RP0=1, select bank1
	movf	(133)^080h,w
	andlw	0F0h
	iorlw	06h
	movwf	(133)^080h	;volatile
	line	111
	
i1l21829:	
;led_drv.c: 111: if(LED_Data[5].Data_bit.bit2){PDD1 = 1;;PDMOD10 = PDMOD10 & 0x0F | 0x60;;}
	bcf	status, 5	;RP0=0, select bank0
	btfss	0+(_LED_Data)+05h,2
	goto	u335_21
	goto	u335_20
u335_21:
	goto	i1l21835
u335_20:
	
i1l21831:	
	bsf	(57/8),(57)&7
	
i1l21833:	
	bsf	status, 5	;RP0=1, select bank1
	movf	(144)^080h,w
	andlw	0Fh
	iorlw	060h
	movwf	(144)^080h	;volatile
	line	112
	
i1l21835:	
;led_drv.c: 112: if(LED_Data[5].Data_bit.bit3){PDD0 = 1;;PDMOD10 = PDMOD10 & 0xF0 | 0x06;;}
	bcf	status, 5	;RP0=0, select bank0
	btfss	0+(_LED_Data)+05h,3
	goto	u336_21
	goto	u336_20
u336_21:
	goto	i1l21841
u336_20:
	
i1l21837:	
	bsf	(56/8),(56)&7
	
i1l21839:	
	bsf	status, 5	;RP0=1, select bank1
	movf	(144)^080h,w
	andlw	0F0h
	iorlw	06h
	movwf	(144)^080h	;volatile
	line	113
	
i1l21841:	
;led_drv.c: 113: if(LED_Data[5].Data_bit.bit4){PBD7 = 1;;PBMOD76 = PBMOD76 & 0x0F | 0x60;;}
	bcf	status, 5	;RP0=0, select bank0
	btfss	0+(_LED_Data)+05h,4
	goto	u337_21
	goto	u337_20
u337_21:
	goto	i1l21847
u337_20:
	
i1l21843:	
	bsf	(55/8),(55)&7
	
i1l21845:	
	bsf	status, 5	;RP0=1, select bank1
	movf	(143)^080h,w
	andlw	0Fh
	iorlw	060h
	movwf	(143)^080h	;volatile
	line	115
	
i1l21847:	
;led_drv.c: 115: PAD2 = 0;;PAMOD32 = PAMOD32 & 0xF0 | 0x06;;
	bcf	status, 5	;RP0=0, select bank0
	bcf	(42/8),(42)&7
	bsf	status, 5	;RP0=1, select bank1
	movf	(134)^080h,w
	andlw	0F0h
	iorlw	06h
	movwf	(134)^080h	;volatile
	line	117
;led_drv.c: 116: }
;led_drv.c: 117: break;
	goto	i1l13396
	line	118
;led_drv.c: 118: case 7:
	
i1l13432:	
	line	121
;led_drv.c: 119: {
;led_drv.c: 121: if(flag_2._bit._bit6)
	btfss	(_flag_2),6
	goto	u338_21
	goto	u338_20
u338_21:
	goto	i1l21853
u338_20:
	line	123
	
i1l21849:	
;led_drv.c: 122: {
;led_drv.c: 123: breathcnt++;
	incf	(_breathcnt),f
	line	124
	
i1l21851:	
;led_drv.c: 124: if(breathcnt > 100) breathcnt = 0;
	movlw	(065h)
	subwf	(_breathcnt),w
	skipc
	goto	u339_21
	goto	u339_20
u339_21:
	goto	i1l21857
u339_20:
	
i1l21853:	
	clrf	(_breathcnt)
	line	127
	
i1l21857:	
;led_drv.c: 127: if(breathcnt < dutycnt)
	movf	(_dutycnt),w
	subwf	(_breathcnt),w
	skipnc
	goto	u340_21
	goto	u340_20
u340_21:
	goto	i1l13396
u340_20:
	line	129
	
i1l21859:	
;led_drv.c: 128: {
;led_drv.c: 129: if(LED_Data[3].Data_bit.bit1){PAD0 = 1;;PAMOD10 = PAMOD10 & 0xF0 | 0x06;;}
	btfss	0+(_LED_Data)+03h,1
	goto	u341_21
	goto	u341_20
u341_21:
	goto	i1l21865
u341_20:
	
i1l21861:	
	bsf	(40/8),(40)&7
	
i1l21863:	
	bsf	status, 5	;RP0=1, select bank1
	movf	(133)^080h,w
	andlw	0F0h
	iorlw	06h
	movwf	(133)^080h	;volatile
	line	130
	
i1l21865:	
;led_drv.c: 130: if(LED_Data[3].Data_bit.bit3){PBD7 = 1;;PBMOD76 = PBMOD76 & 0x0F | 0x60;;}
	bcf	status, 5	;RP0=0, select bank0
	btfss	0+(_LED_Data)+03h,3
	goto	u342_21
	goto	u342_20
u342_21:
	goto	i1l21799
u342_20:
	
i1l21867:	
	bsf	(55/8),(55)&7
	
i1l21869:	
	bsf	status, 5	;RP0=1, select bank1
	movf	(143)^080h,w
	andlw	0Fh
	iorlw	060h
	movwf	(143)^080h	;volatile
	goto	i1l21799
	line	137
	
i1l21873:	
;led_drv.c: 136: {
;led_drv.c: 137: if(breathcnt < dutycnt)
	movf	(_dutycnt),w
	subwf	(_breathcnt),w
	skipnc
	goto	u343_21
	goto	u343_20
u343_21:
	goto	i1l21889
u343_20:
	line	139
	
i1l21875:	
;led_drv.c: 138: {
;led_drv.c: 139: if(LED_Data[4].Data_bit.bit0){PAD7 = 1;;PAMOD76 = PAMOD76 & 0x0F | 0x60;;}
	btfss	0+(_LED_Data)+04h,0
	goto	u344_21
	goto	u344_20
u344_21:
	goto	i1l21881
u344_20:
	
i1l21877:	
	bsf	(47/8),(47)&7
	
i1l21879:	
	bsf	status, 5	;RP0=1, select bank1
	movf	(136)^080h,w
	andlw	0Fh
	iorlw	060h
	movwf	(136)^080h	;volatile
	line	140
	
i1l21881:	
;led_drv.c: 140: if(LED_Data[4].Data_bit.bit2){PDD1 = 1;;PDMOD10 = PDMOD10 & 0x0F | 0x60;;}
	bcf	status, 5	;RP0=0, select bank0
	btfss	0+(_LED_Data)+04h,2
	goto	u345_21
	goto	u345_20
u345_21:
	goto	i1l21887
u345_20:
	
i1l21883:	
	bsf	(57/8),(57)&7
	
i1l21885:	
	bsf	status, 5	;RP0=1, select bank1
	movf	(144)^080h,w
	andlw	0Fh
	iorlw	060h
	movwf	(144)^080h	;volatile
	line	141
	
i1l21887:	
;led_drv.c: 141: PBD7 = 0;;PBMOD76 = PBMOD76 & 0x0F | 0x60;;
	bcf	status, 5	;RP0=0, select bank0
	bcf	(55/8),(55)&7
	bsf	status, 5	;RP0=1, select bank1
	movf	(143)^080h,w
	andlw	0Fh
	iorlw	060h
	movwf	(143)^080h	;volatile
	line	143
	
i1l21889:	
;led_drv.c: 142: }
;led_drv.c: 143: led_drv_step=0;
	bcf	status, 5	;RP0=0, select bank0
	clrf	(LED_Drv@led_drv_step)
	line	145
;led_drv.c: 144: }
;led_drv.c: 145: break;
	goto	i1l13396
	line	50
	
i1l21895:	
	movf	(LED_Drv@led_drv_step),w
	; Switch size 1, requested type "space"
; Number of cases is 8, Range of values is 1 to 8
; switch strategies available:
; Name         Instructions Cycles
; simple_byte           25    13 (average)
; direct_byte           26    10 (fixed)
; jumptable            263     9 (fixed)
;	Chosen strategy is simple_byte

	opt asmopt_off
	xorlw	1^0	; case 1
	skipnz
	goto	i1l13399
	xorlw	2^1	; case 2
	skipnz
	goto	i1l13406
	xorlw	3^2	; case 3
	skipnz
	goto	i1l13412
	xorlw	4^3	; case 4
	skipnz
	goto	i1l13418
	xorlw	5^4	; case 5
	skipnz
	goto	i1l13422
	xorlw	6^5	; case 6
	skipnz
	goto	i1l13426
	xorlw	7^6	; case 7
	skipnz
	goto	i1l13432
	xorlw	8^7	; case 8
	skipnz
	goto	i1l21873
	goto	i1l21889
	opt asmopt_on

	line	150
	
i1l13396:	
	return
	opt stack 0
GLOBAL	__end_of_LED_Drv
	__end_of_LED_Drv:
;; =============== function _LED_Drv ends ============

	signat	_LED_Drv,88
	global	_LED_PIN_ALL_Input
psect	text1434,local,class=CODE,delta=2
global __ptext1434
__ptext1434:

;; *************** function _LED_PIN_ALL_Input *****************
;; Defined at:
;;		line 15 in file "E:\LT\Learn_project\TM56F8152\VS-325\led_drv.c"
;; Parameters:    Size  Location     Type
;;		None
;; Auto vars:     Size  Location     Type
;;		None
;; Return value:  Size  Location     Type
;;		None               void
;; Registers used:
;;		wreg, status,2
;; Tracked objects:
;;		On entry : 60/0
;;		On exit  : 60/20
;;		Unchanged: FFF9F/0
;; Data sizes:     COMMON   BANK0   BANK3   BANK1   BANK2
;;      Params:         0       0       0       0       0
;;      Locals:         0       0       0       0       0
;;      Temps:          0       0       0       0       0
;;      Totals:         0       0       0       0       0
;;Total ram usage:        0 bytes
;; Hardware stack levels used:    1
;; This function calls:
;;		Nothing
;; This function is called by:
;;		_LED_Drv
;; This function uses a non-reentrant model
;;
psect	text1434
	file	"E:\LT\Learn_project\TM56F8152\VS-325\led_drv.c"
	line	15
	global	__size_of_LED_PIN_ALL_Input
	__size_of_LED_PIN_ALL_Input	equ	__end_of_LED_PIN_ALL_Input-_LED_PIN_ALL_Input
	
_LED_PIN_ALL_Input:	
	opt	stack 0
; Regs used in _LED_PIN_ALL_Input: [wreg+status,2]
	line	16
	
i1l22093:	
;led_drv.c: 16: PAD7 = 1;;PAMOD76 = PAMOD76 & 0x0F | 0x10;;
	bsf	(47/8),(47)&7
	
i1l22095:	
	bsf	status, 5	;RP0=1, select bank1
	movf	(136)^080h,w
	andlw	0Fh
	iorlw	010h
	movwf	(136)^080h	;volatile
	line	17
	
i1l22097:	
;led_drv.c: 17: PAD0 = 1;;PAMOD10 = PAMOD10 & 0xF0 | 0x01;;
	bcf	status, 5	;RP0=0, select bank0
	bsf	(40/8),(40)&7
	bsf	status, 5	;RP0=1, select bank1
	movf	(133)^080h,w
	andlw	0F0h
	iorlw	01h
	movwf	(133)^080h	;volatile
	line	18
	
i1l22099:	
;led_drv.c: 18: PDD1 = 1;;PDMOD10 = PDMOD10 & 0x0F | 0x10;;
	bcf	status, 5	;RP0=0, select bank0
	bsf	(57/8),(57)&7
	bsf	status, 5	;RP0=1, select bank1
	movf	(144)^080h,w
	andlw	0Fh
	iorlw	010h
	movwf	(144)^080h	;volatile
	line	19
	
i1l22101:	
;led_drv.c: 19: PDD0 = 1;;PDMOD10 = PDMOD10 & 0xF0 | 0x01;;
	bcf	status, 5	;RP0=0, select bank0
	bsf	(56/8),(56)&7
	bsf	status, 5	;RP0=1, select bank1
	movf	(144)^080h,w
	andlw	0F0h
	iorlw	01h
	movwf	(144)^080h	;volatile
	line	20
	
i1l22103:	
;led_drv.c: 20: PBD7 = 1;;PBMOD76 = PBMOD76 & 0x0F | 0x10;;
	bcf	status, 5	;RP0=0, select bank0
	bsf	(55/8),(55)&7
	bsf	status, 5	;RP0=1, select bank1
	movf	(143)^080h,w
	andlw	0Fh
	iorlw	010h
	movwf	(143)^080h	;volatile
	line	21
	
i1l22105:	
;led_drv.c: 21: PAD2 = 1;;PAMOD32 = PAMOD32 & 0xF0 | 0x01;;
	bcf	status, 5	;RP0=0, select bank0
	bsf	(42/8),(42)&7
	bsf	status, 5	;RP0=1, select bank1
	movf	(134)^080h,w
	andlw	0F0h
	iorlw	01h
	movwf	(134)^080h	;volatile
	line	22
	
i1l13388:	
	return
	opt stack 0
GLOBAL	__end_of_LED_PIN_ALL_Input
	__end_of_LED_PIN_ALL_Input:
;; =============== function _LED_PIN_ALL_Input ends ============

	signat	_LED_PIN_ALL_Input,88
	global	_Heat_PWM_Drv
psect	text1435,local,class=CODE,delta=2
global __ptext1435
__ptext1435:

;; *************** function _Heat_PWM_Drv *****************
;; Defined at:
;;		line 25 in file "E:\LT\Learn_project\TM56F8152\VS-325\pwm_heat.c"
;; Parameters:    Size  Location     Type
;;		None
;; Auto vars:     Size  Location     Type
;;		None
;; Return value:  Size  Location     Type
;;		None               void
;; Registers used:
;;		wreg, status,2, status,0
;; Tracked objects:
;;		On entry : 40/0
;;		On exit  : 60/0
;;		Unchanged: FFF9F/0
;; Data sizes:     COMMON   BANK0   BANK3   BANK1   BANK2
;;      Params:         0       0       0       0       0
;;      Locals:         0       0       0       0       0
;;      Temps:          1       0       0       0       0
;;      Totals:         1       0       0       0       0
;;Total ram usage:        1 bytes
;; Hardware stack levels used:    1
;; This function calls:
;;		Nothing
;; This function is called by:
;;		_timer0_int
;; This function uses a non-reentrant model
;;
psect	text1435
	file	"E:\LT\Learn_project\TM56F8152\VS-325\pwm_heat.c"
	line	25
	global	__size_of_Heat_PWM_Drv
	__size_of_Heat_PWM_Drv	equ	__end_of_Heat_PWM_Drv-_Heat_PWM_Drv
	
_Heat_PWM_Drv:	
	opt	stack 1
; Regs used in _Heat_PWM_Drv: [wreg+status,2+status,0]
	line	26
	
i1l21897:	
;pwm_heat.c: 26: if(flag_1._bit._bit1)
	bcf	status, 5	;RP0=0, select bank0
	btfss	(_flag_1),1
	goto	u346_21
	goto	u346_20
u346_21:
	goto	i1l21903
u346_20:
	line	28
	
i1l21899:	
;pwm_heat.c: 27: {
;pwm_heat.c: 28: heat_pwm_cnt=0;
	clrf	(_heat_pwm_cnt)
	goto	i1l15094
	line	29
	
i1l21901:	
;pwm_heat.c: 29: return;
	goto	i1l15094
	line	31
	
i1l21903:	
;pwm_heat.c: 30: }
;pwm_heat.c: 31: if(HeatStep==HEAT_STEP_OFF) return;
	movf	(_HeatStep),f
	skipz
	goto	u347_21
	goto	u347_20
u347_21:
	goto	i1l15095
u347_20:
	goto	i1l15094
	
i1l15095:	
	line	33
;pwm_heat.c: 33: if(flag_1._bit._bit2)
	btfss	(_flag_1),2
	goto	u348_21
	goto	u348_20
u348_21:
	goto	i1l21957
u348_20:
	line	36
	
i1l21907:	
;pwm_heat.c: 34: {
;pwm_heat.c: 36: if(flag_1._bit._bit4 == 0)
	btfsc	(_flag_1),4
	goto	u349_21
	goto	u349_20
u349_21:
	goto	i1l21917
u349_20:
	line	38
	
i1l21909:	
;pwm_heat.c: 37: {
;pwm_heat.c: 38: flag_1._bit._bit4 = 1;
	bsf	(_flag_1),4
	line	39
	
i1l21911:	
;pwm_heat.c: 39: F2msAorB = 0;
	clrf	(_F2msAorB)
	line	40
	
i1l21913:	
;pwm_heat.c: 40: cur_heat_on_time[0] = heat_on_time[0];
	bsf	status, 5	;RP0=1, select bank1
	movf	(_heat_on_time)^080h,w
	bcf	status, 5	;RP0=0, select bank0
	movwf	(_cur_heat_on_time)
	line	41
	
i1l21915:	
;pwm_heat.c: 41: cur_heat_on_time[1] = heat_on_time[2];
	bsf	status, 5	;RP0=1, select bank1
	movf	0+(_heat_on_time)^080h+02h,w
	bcf	status, 5	;RP0=0, select bank0
	movwf	0+(_cur_heat_on_time)+01h
	line	45
	
i1l21917:	
;pwm_heat.c: 42: }
;pwm_heat.c: 45: if(++heat_pwm_cnt_period >= 128)
	movlw	(080h)
	incf	(_heat_pwm_cnt_period),f
	subwf	((_heat_pwm_cnt_period)),w
	skipc
	goto	u350_21
	goto	u350_20
u350_21:
	goto	i1l21931
u350_20:
	line	47
	
i1l21919:	
;pwm_heat.c: 46: {
;pwm_heat.c: 47: heat_pwm_cnt_period = 0;
	clrf	(_heat_pwm_cnt_period)
	line	48
	
i1l21921:	
;pwm_heat.c: 48: flag_3._bit._bit0 = 1;
	bsf	(_flag_3),0
	line	49
;pwm_heat.c: 49: F2msAorB = 0;
	clrf	(_F2msAorB)
	line	50
	
i1l21923:	
;pwm_heat.c: 50: heat_on_time[0] = heat_pwm1_duty/2;
	clrc
	rrf	(_heat_pwm1_duty),w
	bsf	status, 5	;RP0=1, select bank1
	movwf	(_heat_on_time)^080h
	line	51
	
i1l21925:	
;pwm_heat.c: 51: heat_on_time[1] = heat_on_time[0] + heat_pwm1_duty%2;
	movlw	(01h)
	bcf	status, 5	;RP0=0, select bank0
	andwf	(_heat_pwm1_duty),w
	movwf	(??_Heat_PWM_Drv+0)+0
	bsf	status, 5	;RP0=1, select bank1
	movf	(_heat_on_time)^080h,w
	addwf	0+(??_Heat_PWM_Drv+0)+0,w
	movwf	0+(_heat_on_time)^080h+01h
	line	52
	
i1l21927:	
;pwm_heat.c: 52: heat_on_time[2] = heat_pwm2_duty/2;
	bcf	status, 5	;RP0=0, select bank0
	clrc
	rrf	(_heat_pwm2_duty),w
	bsf	status, 5	;RP0=1, select bank1
	movwf	0+(_heat_on_time)^080h+02h
	line	53
	
i1l21929:	
;pwm_heat.c: 53: heat_on_time[3] = heat_on_time[2] + heat_pwm2_duty%2;
	movlw	(01h)
	bcf	status, 5	;RP0=0, select bank0
	andwf	(_heat_pwm2_duty),w
	movwf	(??_Heat_PWM_Drv+0)+0
	bsf	status, 5	;RP0=1, select bank1
	movf	0+(_heat_on_time)^080h+02h,w
	addwf	0+(??_Heat_PWM_Drv+0)+0,w
	movwf	0+(_heat_on_time)^080h+03h
	line	57
	
i1l21931:	
;pwm_heat.c: 54: }
;pwm_heat.c: 57: if(++heat_pwm_cnt >= 40)
	movlw	(028h)
	bcf	status, 5	;RP0=0, select bank0
	incf	(_heat_pwm_cnt),f
	subwf	((_heat_pwm_cnt)),w
	skipc
	goto	u351_21
	goto	u351_20
u351_21:
	goto	i1l21947
u351_20:
	line	59
	
i1l21933:	
;pwm_heat.c: 58: {
;pwm_heat.c: 59: heat_pwm_cnt = 0;
	clrf	(_heat_pwm_cnt)
	line	60
	
i1l21935:	
;pwm_heat.c: 60: if(F2msAorB == 1)
	decf	(_F2msAorB),w
	skipz
	goto	u352_21
	goto	u352_20
u352_21:
	goto	i1l15100
u352_20:
	line	62
	
i1l21937:	
;pwm_heat.c: 61: {
;pwm_heat.c: 62: cur_heat_on_time[0] = heat_on_time[0];
	bsf	status, 5	;RP0=1, select bank1
	movf	(_heat_on_time)^080h,w
	bcf	status, 5	;RP0=0, select bank0
	movwf	(_cur_heat_on_time)
	line	63
;pwm_heat.c: 63: cur_heat_on_time[1] = heat_on_time[2];
	bsf	status, 5	;RP0=1, select bank1
	movf	0+(_heat_on_time)^080h+02h,w
	bcf	status, 5	;RP0=0, select bank0
	movwf	0+(_cur_heat_on_time)+01h
	line	64
;pwm_heat.c: 64: }
	goto	i1l21941
	line	65
	
i1l15100:	
	line	67
;pwm_heat.c: 65: else
;pwm_heat.c: 66: {
;pwm_heat.c: 67: F2msAorB = 1;
	clrf	(_F2msAorB)
	incf	(_F2msAorB),f
	line	68
	
i1l21939:	
;pwm_heat.c: 68: cur_heat_on_time[0] = heat_on_time[1];
	bsf	status, 5	;RP0=1, select bank1
	movf	0+(_heat_on_time)^080h+01h,w
	bcf	status, 5	;RP0=0, select bank0
	movwf	(_cur_heat_on_time)
	line	69
;pwm_heat.c: 69: cur_heat_on_time[1] = heat_on_time[3];
	bsf	status, 5	;RP0=1, select bank1
	movf	0+(_heat_on_time)^080h+03h,w
	bcf	status, 5	;RP0=0, select bank0
	movwf	0+(_cur_heat_on_time)+01h
	line	71
	
i1l21941:	
;pwm_heat.c: 70: }
;pwm_heat.c: 71: if(flag_3._bit._bit5)
	btfss	(_flag_3),5
	goto	u353_21
	goto	u353_20
u353_21:
	goto	i1l15102
u353_20:
	line	73
	
i1l21943:	
;pwm_heat.c: 72: {
;pwm_heat.c: 73: PBD4=0;
	bcf	(52/8),(52)&7
	line	74
;pwm_heat.c: 74: flag_1._bit._bit5 = 1;
	bsf	(_flag_1),5
	line	75
	
i1l15102:	
	line	76
;pwm_heat.c: 75: }
;pwm_heat.c: 76: if(flag_2._bit._bit4)
	btfss	(_flag_2),4
	goto	u354_21
	goto	u354_20
u354_21:
	goto	i1l15094
u354_20:
	line	78
	
i1l21945:	
;pwm_heat.c: 77: {
;pwm_heat.c: 78: PBD1=0;
	bcf	(49/8),(49)&7
	line	79
;pwm_heat.c: 79: flag_1._bit._bit6 = 1;
	bsf	(_flag_1),6
	goto	i1l15094
	line	84
	
i1l21947:	
;pwm_heat.c: 82: else
;pwm_heat.c: 83: {
;pwm_heat.c: 84: if(heat_pwm_cnt)
	movf	(_heat_pwm_cnt),w
	skipz
	goto	u355_20
	goto	i1l15094
u355_20:
	line	86
	
i1l21949:	
;pwm_heat.c: 85: {
;pwm_heat.c: 86: if(heat_pwm_cnt >= cur_heat_on_time[0])
	movf	(_cur_heat_on_time),w
	subwf	(_heat_pwm_cnt),w
	skipc
	goto	u356_21
	goto	u356_20
u356_21:
	goto	i1l21953
u356_20:
	line	88
	
i1l21951:	
;pwm_heat.c: 87: {
;pwm_heat.c: 88: PBD4=1;
	bsf	(52/8),(52)&7
	line	89
;pwm_heat.c: 89: flag_1._bit._bit5 = 0;
	bcf	(_flag_1),5
	line	91
	
i1l21953:	
;pwm_heat.c: 90: }
;pwm_heat.c: 91: if(heat_pwm_cnt >= cur_heat_on_time[1])
	movf	0+(_cur_heat_on_time)+01h,w
	subwf	(_heat_pwm_cnt),w
	skipc
	goto	u357_21
	goto	u357_20
u357_21:
	goto	i1l21901
u357_20:
	line	93
	
i1l21955:	
;pwm_heat.c: 92: {
;pwm_heat.c: 93: PBD1=1;
	bsf	(49/8),(49)&7
	line	94
;pwm_heat.c: 94: flag_1._bit._bit6 = 0;
	bcf	(_flag_1),6
	goto	i1l15094
	line	101
	
i1l21957:	
;pwm_heat.c: 99: else
;pwm_heat.c: 100: {
;pwm_heat.c: 101: heat_pwm_cnt = 0;
	clrf	(_heat_pwm_cnt)
	line	102
;pwm_heat.c: 102: heat_pwm_cnt_period = 0;
	clrf	(_heat_pwm_cnt_period)
	line	103
	
i1l21959:	
;pwm_heat.c: 103: flag_1._bit._bit5 = 0;
	bcf	(_flag_1),5
	line	104
	
i1l21961:	
;pwm_heat.c: 104: flag_1._bit._bit6 = 0;
	bcf	(_flag_1),6
	line	105
	
i1l21963:	
;pwm_heat.c: 105: flag_1._bit._bit4 = 0;
	bcf	(_flag_1),4
	line	106
	
i1l21965:	
;pwm_heat.c: 106: PBD4=1;
	bsf	(52/8),(52)&7
	line	107
	
i1l21967:	
;pwm_heat.c: 107: PBD1=1;
	bsf	(49/8),(49)&7
	line	109
	
i1l15094:	
	return
	opt stack 0
GLOBAL	__end_of_Heat_PWM_Drv
	__end_of_Heat_PWM_Drv:
;; =============== function _Heat_PWM_Drv ends ============

	signat	_Heat_PWM_Drv,88
psect	text1436,local,class=CODE,delta=2
global __ptext1436
__ptext1436:
	global	btemp
	btemp set 07Eh

	DABS	1,126,2	;btemp
	global	wtemp0
	wtemp0 set btemp
	end
