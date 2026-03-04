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
	FNCALL	_sys_init,_bsp_clock_init
	FNCALL	_sys_init,_bsp_timer0_init
	FNCALL	_sys_init,_bsp_gpio_init
	FNCALL	_sys_init,_bsp_lvd_iwdg_init
	FNCALL	_bsp_clock_init,_Delay_16nop
	FNCALL	_my_main,_test
	FNROOT	_main
	FNCALL	_timer0_int,_LED_Drv
	FNCALL	_LED_Drv,_LED_PIN_ALL_Input
	FNCALL	intlevel1,_timer0_int
	global	intlevel1
	FNROOT	intlevel1
	global	_LED_Data
	global	LED_Drv@cnt
	global	LED_Drv@led_drv_step
	global	_flag_1
	global	_flag_Time1
	global	_test_cnt
	global	_time_cnt_10ms
	global	_time_cnt_1ms
	global	_time_cnt_2ms
	global	_ADCTL
psect	text439,local,class=CODE,delta=2
global __ptext439
__ptext439:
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
	global	_TM0
_TM0	set	1
	global	_TM0CTL
_TM0CTL	set	17
	global	_TM0RLD
_TM0RLD	set	16
	global	_LVDIE
_LVDIE	set	104
	global	_LVDIF
_LVDIF	set	112
	global	_PAD0
_PAD0	set	40
	global	_PAD2
_PAD2	set	42
	global	_PAD7
_PAD7	set	47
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
	global	_PDMOD54
_PDMOD54	set	156
	global	_PINMOD
_PINMOD	set	261
	file	"DEBUGFILE\main.as"
	line	#
psect cinit,class=CODE,delta=2
global start_initialization
start_initialization:

psect	bssCOMMON,class=COMMON,space=1
global __pbssCOMMON
__pbssCOMMON:
LED_Drv@cnt:
       ds      1

LED_Drv@led_drv_step:
       ds      1

_flag_1:
       ds      1

_flag_Time1:
       ds      1

_test_cnt:
       ds      1

_time_cnt_10ms:
       ds      1

_time_cnt_1ms:
       ds      1

_time_cnt_2ms:
       ds      1

psect	bssBANK0,class=BANK0,space=1
global __pbssBANK0
__pbssBANK0:
_LED_Data:
       ds      8

; Clear objects allocated to COMMON
psect cinit,class=CODE,delta=2
	clrf	((__pbssCOMMON)+0)&07Fh
	clrf	((__pbssCOMMON)+1)&07Fh
	clrf	((__pbssCOMMON)+2)&07Fh
	clrf	((__pbssCOMMON)+3)&07Fh
	clrf	((__pbssCOMMON)+4)&07Fh
	clrf	((__pbssCOMMON)+5)&07Fh
	clrf	((__pbssCOMMON)+6)&07Fh
	clrf	((__pbssCOMMON)+7)&07Fh
; Clear objects allocated to BANK0
psect cinit,class=CODE,delta=2
	clrf	((__pbssBANK0)+0)&07Fh
	clrf	((__pbssBANK0)+1)&07Fh
	clrf	((__pbssBANK0)+2)&07Fh
	clrf	((__pbssBANK0)+3)&07Fh
	clrf	((__pbssBANK0)+4)&07Fh
	clrf	((__pbssBANK0)+5)&07Fh
	clrf	((__pbssBANK0)+6)&07Fh
	clrf	((__pbssBANK0)+7)&07Fh
psect cinit,class=CODE,delta=2
global end_of_initialization

;End of C runtime variable initialization code

end_of_initialization:
clrf status
ljmp _main	;jump to C main() function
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
	global	?_test
?_test:	; 0 bytes @ 0x0
	global	?_main
?_main:	; 0 bytes @ 0x0
	global	?_timer0_int
?_timer0_int:	; 0 bytes @ 0x0
	global	??_timer0_int
??_timer0_int:	; 0 bytes @ 0x0
	global	?_LED_PIN_ALL_Input
?_LED_PIN_ALL_Input:	; 0 bytes @ 0x0
	global	??_LED_PIN_ALL_Input
??_LED_PIN_ALL_Input:	; 0 bytes @ 0x0
	global	?_Delay_16nop
?_Delay_16nop:	; 0 bytes @ 0x0
	global	?_bsp_clock_init
?_bsp_clock_init:	; 0 bytes @ 0x0
	global	?_bsp_lvd_iwdg_init
?_bsp_lvd_iwdg_init:	; 0 bytes @ 0x0
	global	?_bsp_gpio_init
?_bsp_gpio_init:	; 0 bytes @ 0x0
	global	?_bsp_timer0_init
?_bsp_timer0_init:	; 0 bytes @ 0x0
	ds	4
psect	cstackBANK0,class=BANK0,space=1
global __pcstackBANK0
__pcstackBANK0:
	global	??_sys_init
??_sys_init:	; 0 bytes @ 0x0
	global	??_my_main
??_my_main:	; 0 bytes @ 0x0
	global	??_test
??_test:	; 0 bytes @ 0x0
	global	??_main
??_main:	; 0 bytes @ 0x0
	global	??_Delay_16nop
??_Delay_16nop:	; 0 bytes @ 0x0
	global	??_bsp_clock_init
??_bsp_clock_init:	; 0 bytes @ 0x0
	global	??_bsp_lvd_iwdg_init
??_bsp_lvd_iwdg_init:	; 0 bytes @ 0x0
	global	??_bsp_gpio_init
??_bsp_gpio_init:	; 0 bytes @ 0x0
	global	??_bsp_timer0_init
??_bsp_timer0_init:	; 0 bytes @ 0x0
;;Data sizes: Strings 0, constant 0, data 0, bss 16, persistent 0 stack 0
;;Auto spaces:   Size  Autos    Used
;; COMMON          14      4      12
;; BANK0           80      0       8
;; BANK3           80      0       0
;; BANK1           80      0       0
;; BANK2           80      0       0

;;
;; Pointer list with targets:



;;
;; Critical Paths under _main in COMMON
;;
;;   None.
;;
;; Critical Paths under _timer0_int in COMMON
;;
;;   None.
;;
;; Critical Paths under _main in BANK0
;;
;;   None.
;;
;; Critical Paths under _timer0_int in BANK0
;;
;;   None.
;;
;; Critical Paths under _main in BANK3
;;
;;   None.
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
;; (0) _main                                                 0     0      0       0
;;                           _sys_init
;;                            _my_main
;; ---------------------------------------------------------------------------------
;; (1) _sys_init                                             0     0      0       0
;;                     _bsp_clock_init
;;                    _bsp_timer0_init
;;                      _bsp_gpio_init
;;                  _bsp_lvd_iwdg_init
;; ---------------------------------------------------------------------------------
;; (2) _bsp_clock_init                                       0     0      0       0
;;                        _Delay_16nop
;; ---------------------------------------------------------------------------------
;; (1) _my_main                                              0     0      0       0
;;                               _test
;; ---------------------------------------------------------------------------------
;; (2) _bsp_timer0_init                                      0     0      0       0
;; ---------------------------------------------------------------------------------
;; (2) _bsp_gpio_init                                        0     0      0       0
;; ---------------------------------------------------------------------------------
;; (2) _bsp_lvd_iwdg_init                                    0     0      0       0
;; ---------------------------------------------------------------------------------
;; (3) _Delay_16nop                                          0     0      0       0
;; ---------------------------------------------------------------------------------
;; (2) _test                                                 0     0      0       0
;; ---------------------------------------------------------------------------------
;; Estimated maximum stack depth 3
;; ---------------------------------------------------------------------------------
;; (Depth) Function   	        Calls       Base Space   Used Autos Params    Refs
;; ---------------------------------------------------------------------------------
;; (4) _timer0_int                                           4     4      0       0
;;                                              0 COMMON     4     4      0
;;                            _LED_Drv
;; ---------------------------------------------------------------------------------
;; (5) _LED_Drv                                              0     0      0       0
;;                  _LED_PIN_ALL_Input
;; ---------------------------------------------------------------------------------
;; (6) _LED_PIN_ALL_Input                                    0     0      0       0
;; ---------------------------------------------------------------------------------
;; Estimated maximum stack depth 6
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
;;     _test
;;
;; _timer0_int (ROOT)
;;   _LED_Drv
;;     _LED_PIN_ALL_Input
;;

;; Address spaces:

;;Name               Size   Autos  Total    Cost      Usage
;;BITCOMMON            E      0       0       0        0.0%
;;EEDATA             100      0       0       0        0.0%
;;NULL                 0      0       0       0        0.0%
;;CODE                 0      0       0       0        0.0%
;;COMMON               E      4       C       1       85.7%
;;BITSFR0              0      0       0       1        0.0%
;;SFR0                 0      0       0       1        0.0%
;;BITSFR1              0      0       0       2        0.0%
;;SFR1                 0      0       0       2        0.0%
;;STACK                0      0       9       2        0.0%
;;BITBANK0            50      0       0       3        0.0%
;;BANK0               50      0       8       4       10.0%
;;BITSFR3              0      0       0       4        0.0%
;;SFR3                 0      0       0       4        0.0%
;;BANK3               50      0       0       5        0.0%
;;BITSFR2              0      0       0       5        0.0%
;;SFR2                 0      0       0       5        0.0%
;;ABS                  0      0      14       6        0.0%
;;BITBANK1            50      0       0       7        0.0%
;;BANK1               50      0       0       8        0.0%
;;BITBANK3            50      0       0       9        0.0%
;;BITBANK2            50      0       0      10        0.0%
;;BANK2               50      0       0      11        0.0%
;;DATA                 0      0      1D      12        0.0%

	global	_main
psect	maintext,global,class=CODE,delta=2
global __pmaintext
__pmaintext:

;; *************** function _main *****************
;; Defined at:
;;		line 5 in file "E:\LT\Learn_project\TM56F8152\VS_325_V00\main.c"
;; Parameters:    Size  Location     Type
;;		None
;; Auto vars:     Size  Location     Type
;;		None
;; Return value:  Size  Location     Type
;;		None               void
;; Registers used:
;;		wreg, status,2, status,0, pclath, cstack
;; Tracked objects:
;;		On entry : 17F/0
;;		On exit  : 0/0
;;		Unchanged: FFE00/0
;; Data sizes:     COMMON   BANK0   BANK3   BANK1   BANK2
;;      Params:         0       0       0       0       0
;;      Locals:         0       0       0       0       0
;;      Temps:          0       0       0       0       0
;;      Totals:         0       0       0       0       0
;;Total ram usage:        0 bytes
;; Hardware stack levels required when called:    6
;; This function calls:
;;		_sys_init
;;		_my_main
;; This function is called by:
;;		Startup code after reset
;; This function uses a non-reentrant model
;;
psect	maintext
	file	"E:\LT\Learn_project\TM56F8152\VS_325_V00\main.c"
	line	5
	global	__size_of_main
	__size_of_main	equ	__end_of_main-_main
	
_main:	
	opt	stack 2
; Regs used in _main: [wreg+status,2+status,0+pclath+cstack]
	line	6
	
l7663:	
# 6 "E:\LT\Learn_project\TM56F8152\VS_325_V00\main.c"
CLRWDT ;#
psect	maintext
	line	7
	
l7665:	
;main.c: 7: INTIE = 0x00;
	clrf	(11)	;volatile
	line	8
;main.c: 8: INTIE1 = 0x00;
	bcf	status, 5	;RP0=0, select bank0
	bcf	status, 6	;RP1=0, select bank0
	clrf	(13)	;volatile
	line	10
	
l7667:	
;main.c: 10: sys_init();
	fcall	_sys_init
	line	12
	
l7669:	
;main.c: 12: my_main();
	fcall	_my_main
	line	13
	
l1397:	
	global	start
	ljmp	start
	opt stack 0
GLOBAL	__end_of_main
	__end_of_main:
;; =============== function _main ends ============

	signat	_main,88
	global	_sys_init
psect	text440,local,class=CODE,delta=2
global __ptext440
__ptext440:

;; *************** function _sys_init *****************
;; Defined at:
;;		line 177 in file "E:\LT\Learn_project\TM56F8152\VS_325_V00\sys_init.c"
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
;; This function uses a non-reentrant model
;;
psect	text440
	file	"E:\LT\Learn_project\TM56F8152\VS_325_V00\sys_init.c"
	line	177
	global	__size_of_sys_init
	__size_of_sys_init	equ	__end_of_sys_init-_sys_init
	
_sys_init:	
	opt	stack 2
; Regs used in _sys_init: [wreg+status,2+status,0+pclath+cstack]
	line	178
	
l7661:	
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
	
l5686:	
	return
	opt stack 0
GLOBAL	__end_of_sys_init
	__end_of_sys_init:
;; =============== function _sys_init ends ============

	signat	_sys_init,88
	global	_bsp_clock_init
psect	text441,local,class=CODE,delta=2
global __ptext441
__ptext441:

;; *************** function _bsp_clock_init *****************
;; Defined at:
;;		line 48 in file "E:\LT\Learn_project\TM56F8152\VS_325_V00\sys_init.c"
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
psect	text441
	file	"E:\LT\Learn_project\TM56F8152\VS_325_V00\sys_init.c"
	line	48
	global	__size_of_bsp_clock_init
	__size_of_bsp_clock_init	equ	__end_of_bsp_clock_init-_bsp_clock_init
	
_bsp_clock_init:	
	opt	stack 2
; Regs used in _bsp_clock_init: [wreg+status,2+status,0+pclath+cstack]
	line	53
	
l7649:	
;sys_init.c: 53: CLKCTL=(CLKCTL&0xFC)|0x03;
	movf	(15),w
	andlw	0FCh
	iorlw	03h
	movwf	(15)	;volatile
	line	54
	
l7651:	
;sys_init.c: 54: Delay_16nop();
	fcall	_Delay_16nop
	line	56
	
l7653:	
;sys_init.c: 56: CLKCTL=(CLKCTL&0xF7);
	bcf	status, 5	;RP0=0, select bank0
	bcf	status, 6	;RP1=0, select bank0
	bcf	(15)+(3/8),(3)&7	;volatile
	line	57
	
l7655:	
;sys_init.c: 57: Delay_16nop();
	fcall	_Delay_16nop
	line	59
	
l7657:	
;sys_init.c: 59: CLKCTL=(CLKCTL|0x04);
	bcf	status, 5	;RP0=0, select bank0
	bcf	status, 6	;RP1=0, select bank0
	bsf	(15)+(2/8),(2)&7	;volatile
	line	60
	
l7659:	
;sys_init.c: 60: Delay_16nop();
	fcall	_Delay_16nop
	line	61
	
l5671:	
	return
	opt stack 0
GLOBAL	__end_of_bsp_clock_init
	__end_of_bsp_clock_init:
;; =============== function _bsp_clock_init ends ============

	signat	_bsp_clock_init,88
	global	_my_main
psect	text442,local,class=CODE,delta=2
global __ptext442
__ptext442:

;; *************** function _my_main *****************
;; Defined at:
;;		line 86 in file "E:\LT\Learn_project\TM56F8152\VS_325_V00\function.c"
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
;;		_test
;; This function is called by:
;;		_main
;; This function uses a non-reentrant model
;;
psect	text442
	file	"E:\LT\Learn_project\TM56F8152\VS_325_V00\function.c"
	line	86
	global	__size_of_my_main
	__size_of_my_main	equ	__end_of_my_main-_my_main
	
_my_main:	
	opt	stack 3
; Regs used in _my_main: [wreg+status,2+status,0+pclath+cstack]
	line	88
;function.c: 88: while (1)
	
l2821:	
	line	90
;function.c: 89: {
;function.c: 90: if(flag_Time1._bit._bit5)
	btfss	(_flag_Time1),5
	goto	u861
	goto	u860
u861:
	goto	l2822
u860:
	line	92
	
l7643:	
;function.c: 91: {
;function.c: 92: flag_Time1._bit._bit5 = 0;
	bcf	(_flag_Time1),5
	line	93
# 93 "E:\LT\Learn_project\TM56F8152\VS_325_V00\function.c"
CLRWDT ;#
psect	text442
	line	94
	
l2822:	
	line	95
;function.c: 94: }
;function.c: 95: if(flag_Time1._bit._bit7)
	btfss	(_flag_Time1),7
	goto	u871
	goto	u870
u871:
	goto	l2821
u870:
	line	97
	
l7645:	
;function.c: 96: {
;function.c: 97: flag_Time1._bit._bit7 = 0;
	bcf	(_flag_Time1),7
	line	101
	
l7647:	
;function.c: 101: test();
	fcall	_test
	goto	l2821
	return
	opt stack 0
psect	text443,local,class=CODE,delta=2
global __ptext443
__ptext443:
	line	104
GLOBAL	__end_of_my_main
	__end_of_my_main:
;; =============== function _my_main ends ============

	signat	_my_main,88
	global	_bsp_timer0_init

;; *************** function _bsp_timer0_init *****************
;; Defined at:
;;		line 159 in file "E:\LT\Learn_project\TM56F8152\VS_325_V00\sys_init.c"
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
psect	text443
	file	"E:\LT\Learn_project\TM56F8152\VS_325_V00\sys_init.c"
	line	159
	global	__size_of_bsp_timer0_init
	__size_of_bsp_timer0_init	equ	__end_of_bsp_timer0_init-_bsp_timer0_init
	
_bsp_timer0_init:	
	opt	stack 3
; Regs used in _bsp_timer0_init: [wreg+status,2+status,0]
	line	161
	
l7631:	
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
	
l7633:	
;sys_init.c: 165: TM0CTL &= 0xF0;TM0CTL |= 0x03;
	movlw	(0F0h)
	andwf	(17),f	;volatile
	movlw	(03h)
	iorwf	(17),f	;volatile
	line	166
	
l7635:	
;sys_init.c: 166: TM0 = 256 - 50;
	movlw	(0CEh)
	movwf	(1)	;volatile
	line	167
	
l7637:	
;sys_init.c: 167: TM0RLD = 256 - 50;
	movlw	(0CEh)
	movwf	(16)	;volatile
	line	170
	
l7639:	
;sys_init.c: 170: TM0IE = 1;
	bsf	(92/8),(92)&7
	line	171
	
l7641:	
;sys_init.c: 171: TM0CTL &= 0xBF;
	bcf	(17)+(6/8),(6)&7	;volatile
	line	172
	
l5683:	
	return
	opt stack 0
GLOBAL	__end_of_bsp_timer0_init
	__end_of_bsp_timer0_init:
;; =============== function _bsp_timer0_init ends ============

	signat	_bsp_timer0_init,88
	global	_bsp_gpio_init
psect	text444,local,class=CODE,delta=2
global __ptext444
__ptext444:

;; *************** function _bsp_gpio_init *****************
;; Defined at:
;;		line 121 in file "E:\LT\Learn_project\TM56F8152\VS_325_V00\sys_init.c"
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
;;		_sys_init
;; This function uses a non-reentrant model
;;
psect	text444
	file	"E:\LT\Learn_project\TM56F8152\VS_325_V00\sys_init.c"
	line	121
	global	__size_of_bsp_gpio_init
	__size_of_bsp_gpio_init	equ	__end_of_bsp_gpio_init-_bsp_gpio_init
	
_bsp_gpio_init:	
	opt	stack 3
; Regs used in _bsp_gpio_init: [wreg+status,2+status,0]
	line	123
	
l7617:	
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
	
l7619:	
;sys_init.c: 137: PDD = 0b00000000;
	bcf	status, 5	;RP0=0, select bank0
	clrf	(7)	;volatile
	line	138
	
l7621:	
;sys_init.c: 138: PDMOD10 = PDMOD10 & 0x00 | 0x10 | 0x01;
	movlw	(011h)
	bsf	status, 5	;RP0=1, select bank1
	movwf	(144)^080h	;volatile
	line	140
	
l7623:	
;sys_init.c: 140: PINMOD &= 0xD8;
	movlw	(0D8h)
	bcf	status, 5	;RP0=0, select bank2
	bsf	status, 6	;RP1=1, select bank2
	andwf	(261)^0100h,f	;volatile
	line	144
	
l7625:	
;sys_init.c: 144: ADCTL &= 0xF8;
	movlw	(0F8h)
	bcf	status, 6	;RP1=0, select bank0
	andwf	(24),f	;volatile
	line	145
	
l7627:	
;sys_init.c: 145: ADCTL |= 0x05;
	movlw	(05h)
	iorwf	(24),f	;volatile
	line	146
	
l7629:	
;sys_init.c: 146: ADCTL2 &= 0x3F;
	movlw	(03Fh)
	andwf	(25),f	;volatile
	line	148
	
l5680:	
	return
	opt stack 0
GLOBAL	__end_of_bsp_gpio_init
	__end_of_bsp_gpio_init:
;; =============== function _bsp_gpio_init ends ============

	signat	_bsp_gpio_init,88
	global	_bsp_lvd_iwdg_init
psect	text445,local,class=CODE,delta=2
global __ptext445
__ptext445:

;; *************** function _bsp_lvd_iwdg_init *****************
;; Defined at:
;;		line 78 in file "E:\LT\Learn_project\TM56F8152\VS_325_V00\sys_init.c"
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
psect	text445
	file	"E:\LT\Learn_project\TM56F8152\VS_325_V00\sys_init.c"
	line	78
	global	__size_of_bsp_lvd_iwdg_init
	__size_of_bsp_lvd_iwdg_init	equ	__end_of_bsp_lvd_iwdg_init-_bsp_lvd_iwdg_init
	
_bsp_lvd_iwdg_init:	
	opt	stack 3
; Regs used in _bsp_lvd_iwdg_init: [wreg+status,2+status,0]
	line	79
	
l7607:	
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
	
l7609:	
;sys_init.c: 87: OPTION &= 0xF3;
	movlw	(0F3h)
	bsf	status, 5	;RP0=1, select bank1
	andwf	(129)^080h,f	;volatile
	line	88
;sys_init.c: 88: OPTION |= 0x0C;
	movlw	(0Ch)
	iorwf	(129)^080h,f	;volatile
	line	89
	
l7611:	
# 89 "E:\LT\Learn_project\TM56F8152\VS_325_V00\sys_init.c"
CLRWDT ;#
psect	text445
	line	91
	
l7613:	
;sys_init.c: 91: WKTIE = 0;
	bcf	(91/8),(91)&7
	line	92
	
l7615:	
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
	
l5674:	
	return
	opt stack 0
GLOBAL	__end_of_bsp_lvd_iwdg_init
	__end_of_bsp_lvd_iwdg_init:
;; =============== function _bsp_lvd_iwdg_init ends ============

	signat	_bsp_lvd_iwdg_init,88
	global	_Delay_16nop
psect	text446,local,class=CODE,delta=2
global __ptext446
__ptext446:

;; *************** function _Delay_16nop *****************
;; Defined at:
;;		line 11 in file "E:\LT\Learn_project\TM56F8152\VS_325_V00\sys_init.c"
;; Parameters:    Size  Location     Type
;;		None
;; Auto vars:     Size  Location     Type
;;		None
;; Return value:  Size  Location     Type
;;		None               void
;; Registers used:
;;		None
;; Tracked objects:
;;		On entry : 60/0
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
;;		_bsp_clock_init
;; This function uses a non-reentrant model
;;
psect	text446
	file	"E:\LT\Learn_project\TM56F8152\VS_325_V00\sys_init.c"
	line	11
	global	__size_of_Delay_16nop
	__size_of_Delay_16nop	equ	__end_of_Delay_16nop-_Delay_16nop
	
_Delay_16nop:	
	opt	stack 2
; Regs used in _Delay_16nop: []
	line	12
	
l7605:	
# 12 "E:\LT\Learn_project\TM56F8152\VS_325_V00\sys_init.c"
nop ;#
# 12 "E:\LT\Learn_project\TM56F8152\VS_325_V00\sys_init.c"
nop ;#
# 12 "E:\LT\Learn_project\TM56F8152\VS_325_V00\sys_init.c"
nop ;#
# 12 "E:\LT\Learn_project\TM56F8152\VS_325_V00\sys_init.c"
nop ;#
	line	13
# 13 "E:\LT\Learn_project\TM56F8152\VS_325_V00\sys_init.c"
nop ;#
# 13 "E:\LT\Learn_project\TM56F8152\VS_325_V00\sys_init.c"
nop ;#
# 13 "E:\LT\Learn_project\TM56F8152\VS_325_V00\sys_init.c"
nop ;#
# 13 "E:\LT\Learn_project\TM56F8152\VS_325_V00\sys_init.c"
nop ;#
	line	14
# 14 "E:\LT\Learn_project\TM56F8152\VS_325_V00\sys_init.c"
nop ;#
# 14 "E:\LT\Learn_project\TM56F8152\VS_325_V00\sys_init.c"
nop ;#
# 14 "E:\LT\Learn_project\TM56F8152\VS_325_V00\sys_init.c"
nop ;#
# 14 "E:\LT\Learn_project\TM56F8152\VS_325_V00\sys_init.c"
nop ;#
	line	15
# 15 "E:\LT\Learn_project\TM56F8152\VS_325_V00\sys_init.c"
nop ;#
# 15 "E:\LT\Learn_project\TM56F8152\VS_325_V00\sys_init.c"
nop ;#
# 15 "E:\LT\Learn_project\TM56F8152\VS_325_V00\sys_init.c"
nop ;#
# 15 "E:\LT\Learn_project\TM56F8152\VS_325_V00\sys_init.c"
nop ;#
psect	text446
	line	16
	
l5661:	
	return
	opt stack 0
GLOBAL	__end_of_Delay_16nop
	__end_of_Delay_16nop:
;; =============== function _Delay_16nop ends ============

	signat	_Delay_16nop,88
	global	_test
psect	text447,local,class=CODE,delta=2
global __ptext447
__ptext447:

;; *************** function _test *****************
;; Defined at:
;;		line 110 in file "E:\LT\Learn_project\TM56F8152\VS_325_V00\function.c"
;; Parameters:    Size  Location     Type
;;		None
;; Auto vars:     Size  Location     Type
;;		None
;; Return value:  Size  Location     Type
;;		None               void
;; Registers used:
;;		wreg, status,2, status,0
;; Tracked objects:
;;		On entry : 0/20
;;		On exit  : 0/0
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
;;		_my_main
;; This function uses a non-reentrant model
;;
psect	text447
	file	"E:\LT\Learn_project\TM56F8152\VS_325_V00\function.c"
	line	110
	global	__size_of_test
	__size_of_test	equ	__end_of_test-_test
	
_test:	
	opt	stack 3
; Regs used in _test: [wreg+status,2+status,0]
	line	111
	
l7593:	
;function.c: 111: test_cnt++;
	incf	(_test_cnt),f
	line	112
	
l7595:	
;function.c: 112: if(test_cnt > 100)
	movlw	(065h)
	subwf	(_test_cnt),w
	skipc
	goto	u851
	goto	u850
u851:
	goto	l2830
u850:
	line	114
	
l7597:	
;function.c: 113: {
;function.c: 114: test_cnt = 0;
	clrf	(_test_cnt)
	line	115
	
l7599:	
;function.c: 115: {LED_Data[0].Data_bit.bit3 = 1; LED_Data[0].Data_bit.bit4 = 1; LED_Data[4].Data_bit.bit4 = 1;};
	bcf	status, 5	;RP0=0, select bank0
	bcf	status, 6	;RP1=0, select bank0
	bsf	(_LED_Data),3
	
l7601:	
	bsf	(_LED_Data),4
	
l7603:	
	bsf	0+(_LED_Data)+04h,4
	line	117
	
l2830:	
	return
	opt stack 0
GLOBAL	__end_of_test
	__end_of_test:
;; =============== function _test ends ============

	signat	_test,88
	global	_timer0_int
psect	text448,local,class=CODE,delta=2
global __ptext448
__ptext448:

;; *************** function _timer0_int *****************
;; Defined at:
;;		line 24 in file "E:\LT\Learn_project\TM56F8152\VS_325_V00\main.c"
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
;; This function is called by:
;;		Interrupt level 1
;; This function uses a non-reentrant model
;;
psect	text448
	file	"E:\LT\Learn_project\TM56F8152\VS_325_V00\main.c"
	line	24
	global	__size_of_timer0_int
	__size_of_timer0_int	equ	__end_of_timer0_int-_timer0_int
	
_timer0_int:	
	opt	stack 2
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
psect	text448
	line	25
	
i1l7315:	
;main.c: 25: if(TM0IF)
	btfss	(100/8),(100)&7
	goto	u43_21
	goto	u43_20
u43_21:
	goto	i1l1407
u43_20:
	line	27
	
i1l7317:	
;main.c: 26: {
;main.c: 27: TM0IF = 0;
	bcf	(100/8),(100)&7
	line	29
	
i1l7319:	
;main.c: 29: LED_Drv();
	fcall	_LED_Drv
	line	32
	
i1l7321:	
;main.c: 32: if(time_cnt_1ms < 0xff) time_cnt_1ms++;
	movf	(_time_cnt_1ms),w
	xorlw	0FFh
	skipnz
	goto	u44_21
	goto	u44_20
u44_21:
	goto	i1l7325
u44_20:
	
i1l7323:	
	incf	(_time_cnt_1ms),f
	line	34
	
i1l7325:	
;main.c: 34: if(time_cnt_1ms == 20)
	movf	(_time_cnt_1ms),w
	xorlw	014h
	skipz
	goto	u45_21
	goto	u45_20
u45_21:
	goto	i1l1407
u45_20:
	line	36
	
i1l7327:	
;main.c: 35: {
;main.c: 36: time_cnt_1ms = 0;
	clrf	(_time_cnt_1ms)
	line	37
	
i1l7329:	
;main.c: 37: flag_Time1._bit._bit5 = 1;
	bsf	(_flag_Time1),5
	line	39
	
i1l7331:	
;main.c: 39: if(time_cnt_2ms < 0xff) time_cnt_2ms++;
	movf	(_time_cnt_2ms),w
	xorlw	0FFh
	skipnz
	goto	u46_21
	goto	u46_20
u46_21:
	goto	i1l7335
u46_20:
	
i1l7333:	
	incf	(_time_cnt_2ms),f
	line	40
	
i1l7335:	
;main.c: 40: if(time_cnt_2ms == 2)
	movf	(_time_cnt_2ms),w
	xorlw	02h
	skipz
	goto	u47_21
	goto	u47_20
u47_21:
	goto	i1l7341
u47_20:
	line	42
	
i1l7337:	
;main.c: 41: {
;main.c: 42: time_cnt_2ms = 0;
	clrf	(_time_cnt_2ms)
	line	43
	
i1l7339:	
;main.c: 43: flag_Time1._bit._bit6 = 1;
	bsf	(_flag_Time1),6
	line	46
	
i1l7341:	
;main.c: 44: }
;main.c: 46: if(time_cnt_10ms < 0xff) time_cnt_10ms++;
	movf	(_time_cnt_10ms),w
	xorlw	0FFh
	skipnz
	goto	u48_21
	goto	u48_20
u48_21:
	goto	i1l7345
u48_20:
	
i1l7343:	
	incf	(_time_cnt_10ms),f
	line	47
	
i1l7345:	
;main.c: 47: if(time_cnt_10ms == 10)
	movf	(_time_cnt_10ms),w
	xorlw	0Ah
	skipz
	goto	u49_21
	goto	u49_20
u49_21:
	goto	i1l1407
u49_20:
	line	49
	
i1l7347:	
;main.c: 48: {
;main.c: 49: time_cnt_10ms = 0;
	clrf	(_time_cnt_10ms)
	line	50
	
i1l7349:	
;main.c: 50: flag_Time1._bit._bit7 = 1;
	bsf	(_flag_Time1),7
	line	58
	
i1l1407:	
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
psect	text449,local,class=CODE,delta=2
global __ptext449
__ptext449:

;; *************** function _LED_Drv *****************
;; Defined at:
;;		line 75 in file "E:\LT\Learn_project\TM56F8152\VS_325_V00\led_drv.c"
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
psect	text449
	file	"E:\LT\Learn_project\TM56F8152\VS_325_V00\led_drv.c"
	line	75
	global	__size_of_LED_Drv
	__size_of_LED_Drv	equ	__end_of_LED_Drv-_LED_Drv
	
_LED_Drv:	
	opt	stack 2
; Regs used in _LED_Drv: [wreg-fsr0h+status,2+status,0+pclath+cstack]
	line	79
	
i1l7351:	
;led_drv.c: 76: static unsigned char led_drv_step = 0;
;led_drv.c: 77: static unsigned char cnt;
;led_drv.c: 79: if(++cnt<2) return;
	movlw	(02h)
	incf	(LED_Drv@cnt),f
	subwf	((LED_Drv@cnt)),w
	skipnc
	goto	u50_21
	goto	u50_20
u50_21:
	goto	i1l7355
u50_20:
	goto	i1l4233
	line	80
	
i1l7355:	
;led_drv.c: 80: cnt = 0;
	clrf	(LED_Drv@cnt)
	line	82
	
i1l7357:	
;led_drv.c: 82: if(flag_1._bit._bit1) return;
	btfss	(_flag_1),1
	goto	u51_21
	goto	u51_20
u51_21:
	goto	i1l7361
u51_20:
	goto	i1l4233
	line	87
	
i1l7361:	
;led_drv.c: 87: LED_PIN_ALL_Input();
	fcall	_LED_PIN_ALL_Input
	line	89
	
i1l7363:	
;led_drv.c: 89: led_drv_step++;
	incf	(LED_Drv@led_drv_step),f
	line	91
;led_drv.c: 91: switch (led_drv_step)
	goto	i1l7551
	line	93
;led_drv.c: 92: {
;led_drv.c: 93: case 1:
	
i1l4236:	
	line	95
;led_drv.c: 94: {
;led_drv.c: 95: if(LED_Data[0].Data_bit.bit0){PAD0 = 1;;PAMOD10 = PAMOD10 & 0xF0 | 0x60;;}
	bcf	status, 5	;RP0=0, select bank0
	btfss	(_LED_Data),0
	goto	u52_21
	goto	u52_20
u52_21:
	goto	i1l7369
u52_20:
	
i1l7365:	
	bsf	(40/8),(40)&7
	
i1l7367:	
	bsf	status, 5	;RP0=1, select bank1
	movf	(133)^080h,w
	andlw	0F0h
	iorlw	060h
	movwf	(133)^080h	;volatile
	line	96
	
i1l7369:	
;led_drv.c: 96: if(LED_Data[0].Data_bit.bit1){PDD1 = 1;;PDMOD10 = PDMOD10 & 0x0F | 0x06;;}
	bcf	status, 5	;RP0=0, select bank0
	btfss	(_LED_Data),1
	goto	u53_21
	goto	u53_20
u53_21:
	goto	i1l7375
u53_20:
	
i1l7371:	
	bsf	(57/8),(57)&7
	
i1l7373:	
	bsf	status, 5	;RP0=1, select bank1
	movf	(144)^080h,w
	andlw	0Fh
	iorlw	06h
	movwf	(144)^080h	;volatile
	line	97
	
i1l7375:	
;led_drv.c: 97: if(LED_Data[0].Data_bit.bit2){PDD0 = 1;;PDMOD54 = PDMOD54 & 0xF0 | 0x06;;}
	bcf	status, 5	;RP0=0, select bank0
	btfss	(_LED_Data),2
	goto	u54_21
	goto	u54_20
u54_21:
	goto	i1l7381
u54_20:
	
i1l7377:	
	bsf	(56/8),(56)&7
	
i1l7379:	
	bsf	status, 5	;RP0=1, select bank1
	movf	(156)^080h,w
	andlw	0F0h
	iorlw	06h
	movwf	(156)^080h	;volatile
	line	98
	
i1l7381:	
;led_drv.c: 98: if(LED_Data[0].Data_bit.bit3){PBD7 = 1;;PBMOD76 = PBMOD76 & 0x0F | 0x60;;}
	bcf	status, 5	;RP0=0, select bank0
	btfss	(_LED_Data),3
	goto	u55_21
	goto	u55_20
u55_21:
	goto	i1l7387
u55_20:
	
i1l7383:	
	bsf	(55/8),(55)&7
	
i1l7385:	
	bsf	status, 5	;RP0=1, select bank1
	movf	(143)^080h,w
	andlw	0Fh
	iorlw	060h
	movwf	(143)^080h	;volatile
	line	99
	
i1l7387:	
;led_drv.c: 99: if(LED_Data[0].Data_bit.bit4){PAD2 = 1;;PAMOD32 = PAMOD32 & 0xF0 | 0x06;;}
	bcf	status, 5	;RP0=0, select bank0
	btfss	(_LED_Data),4
	goto	u56_21
	goto	u56_20
u56_21:
	goto	i1l7393
u56_20:
	
i1l7389:	
	bsf	(42/8),(42)&7
	
i1l7391:	
	bsf	status, 5	;RP0=1, select bank1
	movf	(134)^080h,w
	andlw	0F0h
	iorlw	06h
	movwf	(134)^080h	;volatile
	line	101
	
i1l7393:	
;led_drv.c: 101: PAD7 = 0;;PAMOD76 = PAMOD76 & 0x0F | 0x06;;
	bcf	status, 5	;RP0=0, select bank0
	bcf	(47/8),(47)&7
	bsf	status, 5	;RP0=1, select bank1
	movf	(136)^080h,w
	andlw	0Fh
	iorlw	06h
	movwf	(136)^080h	;volatile
	line	103
;led_drv.c: 102: }
;led_drv.c: 103: break;
	goto	i1l4233
	line	104
;led_drv.c: 104: case 2:
	
i1l4243:	
	line	106
;led_drv.c: 105: {
;led_drv.c: 106: if(LED_Data[1].Data_bit.bit0){PAD7 = 1;;PAMOD76 = PAMOD76 & 0x0F | 0x06;;}
	bcf	status, 5	;RP0=0, select bank0
	btfss	0+(_LED_Data)+01h,0
	goto	u57_21
	goto	u57_20
u57_21:
	goto	i1l7399
u57_20:
	
i1l7395:	
	bsf	(47/8),(47)&7
	
i1l7397:	
	bsf	status, 5	;RP0=1, select bank1
	movf	(136)^080h,w
	andlw	0Fh
	iorlw	06h
	movwf	(136)^080h	;volatile
	line	107
	
i1l7399:	
;led_drv.c: 107: if(LED_Data[1].Data_bit.bit1){PDD1 = 1;;PDMOD10 = PDMOD10 & 0x0F | 0x06;;}
	bcf	status, 5	;RP0=0, select bank0
	btfss	0+(_LED_Data)+01h,1
	goto	u58_21
	goto	u58_20
u58_21:
	goto	i1l7405
u58_20:
	
i1l7401:	
	bsf	(57/8),(57)&7
	
i1l7403:	
	bsf	status, 5	;RP0=1, select bank1
	movf	(144)^080h,w
	andlw	0Fh
	iorlw	06h
	movwf	(144)^080h	;volatile
	line	108
	
i1l7405:	
;led_drv.c: 108: if(LED_Data[1].Data_bit.bit2){PDD0 = 1;;PDMOD54 = PDMOD54 & 0xF0 | 0x06;;}
	bcf	status, 5	;RP0=0, select bank0
	btfss	0+(_LED_Data)+01h,2
	goto	u59_21
	goto	u59_20
u59_21:
	goto	i1l7411
u59_20:
	
i1l7407:	
	bsf	(56/8),(56)&7
	
i1l7409:	
	bsf	status, 5	;RP0=1, select bank1
	movf	(156)^080h,w
	andlw	0F0h
	iorlw	06h
	movwf	(156)^080h	;volatile
	line	109
	
i1l7411:	
;led_drv.c: 109: if(LED_Data[1].Data_bit.bit3){PBD7 = 1;;PBMOD76 = PBMOD76 & 0x0F | 0x60;;}
	bcf	status, 5	;RP0=0, select bank0
	btfss	0+(_LED_Data)+01h,3
	goto	u60_21
	goto	u60_20
u60_21:
	goto	i1l7417
u60_20:
	
i1l7413:	
	bsf	(55/8),(55)&7
	
i1l7415:	
	bsf	status, 5	;RP0=1, select bank1
	movf	(143)^080h,w
	andlw	0Fh
	iorlw	060h
	movwf	(143)^080h	;volatile
	line	110
	
i1l7417:	
;led_drv.c: 110: if(LED_Data[1].Data_bit.bit4){PAD2 = 1;;PAMOD32 = PAMOD32 & 0xF0 | 0x06;;}
	bcf	status, 5	;RP0=0, select bank0
	btfss	0+(_LED_Data)+01h,4
	goto	u61_21
	goto	u61_20
u61_21:
	goto	i1l7423
u61_20:
	
i1l7419:	
	bsf	(42/8),(42)&7
	
i1l7421:	
	bsf	status, 5	;RP0=1, select bank1
	movf	(134)^080h,w
	andlw	0F0h
	iorlw	06h
	movwf	(134)^080h	;volatile
	line	112
	
i1l7423:	
;led_drv.c: 112: PAD0 = 0;;PAMOD10 = PAMOD10 & 0xF0 | 0x60;;
	bcf	status, 5	;RP0=0, select bank0
	bcf	(40/8),(40)&7
	bsf	status, 5	;RP0=1, select bank1
	movf	(133)^080h,w
	andlw	0F0h
	iorlw	060h
	movwf	(133)^080h	;volatile
	line	114
;led_drv.c: 113: }
;led_drv.c: 114: break;
	goto	i1l4233
	line	115
;led_drv.c: 115: case 3:
	
i1l4249:	
	line	117
;led_drv.c: 116: {
;led_drv.c: 117: if(LED_Data[2].Data_bit.bit0){PAD7 = 1;;PAMOD76 = PAMOD76 & 0x0F | 0x06;;}
	bcf	status, 5	;RP0=0, select bank0
	btfss	0+(_LED_Data)+02h,0
	goto	u62_21
	goto	u62_20
u62_21:
	goto	i1l7429
u62_20:
	
i1l7425:	
	bsf	(47/8),(47)&7
	
i1l7427:	
	bsf	status, 5	;RP0=1, select bank1
	movf	(136)^080h,w
	andlw	0Fh
	iorlw	06h
	movwf	(136)^080h	;volatile
	line	118
	
i1l7429:	
;led_drv.c: 118: if(LED_Data[2].Data_bit.bit1){PAD0 = 1;;PAMOD10 = PAMOD10 & 0xF0 | 0x60;;}
	bcf	status, 5	;RP0=0, select bank0
	btfss	0+(_LED_Data)+02h,1
	goto	u63_21
	goto	u63_20
u63_21:
	goto	i1l7435
u63_20:
	
i1l7431:	
	bsf	(40/8),(40)&7
	
i1l7433:	
	bsf	status, 5	;RP0=1, select bank1
	movf	(133)^080h,w
	andlw	0F0h
	iorlw	060h
	movwf	(133)^080h	;volatile
	line	119
	
i1l7435:	
;led_drv.c: 119: if(LED_Data[2].Data_bit.bit2){PDD0 = 1;;PDMOD54 = PDMOD54 & 0xF0 | 0x06;;}
	bcf	status, 5	;RP0=0, select bank0
	btfss	0+(_LED_Data)+02h,2
	goto	u64_21
	goto	u64_20
u64_21:
	goto	i1l7441
u64_20:
	
i1l7437:	
	bsf	(56/8),(56)&7
	
i1l7439:	
	bsf	status, 5	;RP0=1, select bank1
	movf	(156)^080h,w
	andlw	0F0h
	iorlw	06h
	movwf	(156)^080h	;volatile
	line	120
	
i1l7441:	
;led_drv.c: 120: if(LED_Data[2].Data_bit.bit3){PBD7 = 1;;PBMOD76 = PBMOD76 & 0x0F | 0x60;;}
	bcf	status, 5	;RP0=0, select bank0
	btfss	0+(_LED_Data)+02h,3
	goto	u65_21
	goto	u65_20
u65_21:
	goto	i1l7447
u65_20:
	
i1l7443:	
	bsf	(55/8),(55)&7
	
i1l7445:	
	bsf	status, 5	;RP0=1, select bank1
	movf	(143)^080h,w
	andlw	0Fh
	iorlw	060h
	movwf	(143)^080h	;volatile
	line	121
	
i1l7447:	
;led_drv.c: 121: if(LED_Data[2].Data_bit.bit4){PAD2 = 1;;PAMOD32 = PAMOD32 & 0xF0 | 0x06;;}
	bcf	status, 5	;RP0=0, select bank0
	btfss	0+(_LED_Data)+02h,4
	goto	u66_21
	goto	u66_20
u66_21:
	goto	i1l7453
u66_20:
	
i1l7449:	
	bsf	(42/8),(42)&7
	
i1l7451:	
	bsf	status, 5	;RP0=1, select bank1
	movf	(134)^080h,w
	andlw	0F0h
	iorlw	06h
	movwf	(134)^080h	;volatile
	line	123
	
i1l7453:	
;led_drv.c: 123: PDD1 = 0;;PDMOD10 = PDMOD10 & 0x0F | 0x06;;
	bcf	status, 5	;RP0=0, select bank0
	bcf	(57/8),(57)&7
	bsf	status, 5	;RP0=1, select bank1
	movf	(144)^080h,w
	andlw	0Fh
	iorlw	06h
	movwf	(144)^080h	;volatile
	line	125
;led_drv.c: 124: }
;led_drv.c: 125: break;
	goto	i1l4233
	line	126
;led_drv.c: 126: case 4:
	
i1l4255:	
	line	128
;led_drv.c: 127: {
;led_drv.c: 128: if(LED_Data[3].Data_bit.bit0){PAD7 = 1;;PAMOD76 = PAMOD76 & 0x0F | 0x06;;}
	bcf	status, 5	;RP0=0, select bank0
	btfss	0+(_LED_Data)+03h,0
	goto	u67_21
	goto	u67_20
u67_21:
	goto	i1l7459
u67_20:
	
i1l7455:	
	bsf	(47/8),(47)&7
	
i1l7457:	
	bsf	status, 5	;RP0=1, select bank1
	movf	(136)^080h,w
	andlw	0Fh
	iorlw	06h
	movwf	(136)^080h	;volatile
	line	129
	
i1l7459:	
;led_drv.c: 129: if(LED_Data[3].Data_bit.bit1){PAD0 = 1;;PAMOD10 = PAMOD10 & 0xF0 | 0x60;;}
	bcf	status, 5	;RP0=0, select bank0
	btfss	0+(_LED_Data)+03h,1
	goto	u68_21
	goto	u68_20
u68_21:
	goto	i1l7465
u68_20:
	
i1l7461:	
	bsf	(40/8),(40)&7
	
i1l7463:	
	bsf	status, 5	;RP0=1, select bank1
	movf	(133)^080h,w
	andlw	0F0h
	iorlw	060h
	movwf	(133)^080h	;volatile
	line	130
	
i1l7465:	
;led_drv.c: 130: if(LED_Data[3].Data_bit.bit2){PDD1 = 1;;PDMOD10 = PDMOD10 & 0x0F | 0x06;;}
	bcf	status, 5	;RP0=0, select bank0
	btfss	0+(_LED_Data)+03h,2
	goto	u69_21
	goto	u69_20
u69_21:
	goto	i1l7471
u69_20:
	
i1l7467:	
	bsf	(57/8),(57)&7
	
i1l7469:	
	bsf	status, 5	;RP0=1, select bank1
	movf	(144)^080h,w
	andlw	0Fh
	iorlw	06h
	movwf	(144)^080h	;volatile
	line	131
	
i1l7471:	
;led_drv.c: 131: if(LED_Data[3].Data_bit.bit3){PBD7 = 1;;PBMOD76 = PBMOD76 & 0x0F | 0x60;;}
	bcf	status, 5	;RP0=0, select bank0
	btfss	0+(_LED_Data)+03h,3
	goto	u70_21
	goto	u70_20
u70_21:
	goto	i1l7477
u70_20:
	
i1l7473:	
	bsf	(55/8),(55)&7
	
i1l7475:	
	bsf	status, 5	;RP0=1, select bank1
	movf	(143)^080h,w
	andlw	0Fh
	iorlw	060h
	movwf	(143)^080h	;volatile
	line	132
	
i1l7477:	
;led_drv.c: 132: if(LED_Data[3].Data_bit.bit4){PAD2 = 1;;PAMOD32 = PAMOD32 & 0xF0 | 0x06;;}
	bcf	status, 5	;RP0=0, select bank0
	btfss	0+(_LED_Data)+03h,4
	goto	u71_21
	goto	u71_20
u71_21:
	goto	i1l7483
u71_20:
	
i1l7479:	
	bsf	(42/8),(42)&7
	
i1l7481:	
	bsf	status, 5	;RP0=1, select bank1
	movf	(134)^080h,w
	andlw	0F0h
	iorlw	06h
	movwf	(134)^080h	;volatile
	line	134
	
i1l7483:	
;led_drv.c: 134: PDD0 = 0;;PDMOD54 = PDMOD54 & 0xF0 | 0x06;;
	bcf	status, 5	;RP0=0, select bank0
	bcf	(56/8),(56)&7
	bsf	status, 5	;RP0=1, select bank1
	movf	(156)^080h,w
	andlw	0F0h
	iorlw	06h
	movwf	(156)^080h	;volatile
	line	136
;led_drv.c: 135: }
;led_drv.c: 136: break;
	goto	i1l4233
	line	137
;led_drv.c: 137: case 5:
	
i1l4261:	
	line	139
;led_drv.c: 138: {
;led_drv.c: 139: if(LED_Data[4].Data_bit.bit0){PAD7 = 1;;PAMOD76 = PAMOD76 & 0x0F | 0x06;;}
	bcf	status, 5	;RP0=0, select bank0
	btfss	0+(_LED_Data)+04h,0
	goto	u72_21
	goto	u72_20
u72_21:
	goto	i1l7489
u72_20:
	
i1l7485:	
	bsf	(47/8),(47)&7
	
i1l7487:	
	bsf	status, 5	;RP0=1, select bank1
	movf	(136)^080h,w
	andlw	0Fh
	iorlw	06h
	movwf	(136)^080h	;volatile
	line	140
	
i1l7489:	
;led_drv.c: 140: if(LED_Data[4].Data_bit.bit1){PAD0 = 1;;PAMOD10 = PAMOD10 & 0xF0 | 0x60;;}
	bcf	status, 5	;RP0=0, select bank0
	btfss	0+(_LED_Data)+04h,1
	goto	u73_21
	goto	u73_20
u73_21:
	goto	i1l7495
u73_20:
	
i1l7491:	
	bsf	(40/8),(40)&7
	
i1l7493:	
	bsf	status, 5	;RP0=1, select bank1
	movf	(133)^080h,w
	andlw	0F0h
	iorlw	060h
	movwf	(133)^080h	;volatile
	line	141
	
i1l7495:	
;led_drv.c: 141: if(LED_Data[4].Data_bit.bit2){PDD1 = 1;;PDMOD10 = PDMOD10 & 0x0F | 0x06;;}
	bcf	status, 5	;RP0=0, select bank0
	btfss	0+(_LED_Data)+04h,2
	goto	u74_21
	goto	u74_20
u74_21:
	goto	i1l7501
u74_20:
	
i1l7497:	
	bsf	(57/8),(57)&7
	
i1l7499:	
	bsf	status, 5	;RP0=1, select bank1
	movf	(144)^080h,w
	andlw	0Fh
	iorlw	06h
	movwf	(144)^080h	;volatile
	line	142
	
i1l7501:	
;led_drv.c: 142: if(LED_Data[4].Data_bit.bit3){PDD0 = 1;;PDMOD54 = PDMOD54 & 0xF0 | 0x06;;}
	bcf	status, 5	;RP0=0, select bank0
	btfss	0+(_LED_Data)+04h,3
	goto	u75_21
	goto	u75_20
u75_21:
	goto	i1l7507
u75_20:
	
i1l7503:	
	bsf	(56/8),(56)&7
	
i1l7505:	
	bsf	status, 5	;RP0=1, select bank1
	movf	(156)^080h,w
	andlw	0F0h
	iorlw	06h
	movwf	(156)^080h	;volatile
	line	143
	
i1l7507:	
;led_drv.c: 143: if(LED_Data[4].Data_bit.bit4){PAD2 = 1;;PAMOD32 = PAMOD32 & 0xF0 | 0x06;;}
	bcf	status, 5	;RP0=0, select bank0
	btfss	0+(_LED_Data)+04h,4
	goto	u76_21
	goto	u76_20
u76_21:
	goto	i1l7513
u76_20:
	
i1l7509:	
	bsf	(42/8),(42)&7
	
i1l7511:	
	bsf	status, 5	;RP0=1, select bank1
	movf	(134)^080h,w
	andlw	0F0h
	iorlw	06h
	movwf	(134)^080h	;volatile
	line	145
	
i1l7513:	
;led_drv.c: 145: PBD7 = 0;;PBMOD76 = PBMOD76 & 0x0F | 0x60;;
	bcf	status, 5	;RP0=0, select bank0
	bcf	(55/8),(55)&7
	bsf	status, 5	;RP0=1, select bank1
	movf	(143)^080h,w
	andlw	0Fh
	iorlw	060h
	movwf	(143)^080h	;volatile
	line	147
;led_drv.c: 146: }
;led_drv.c: 147: break;
	goto	i1l4233
	line	148
;led_drv.c: 148: case 6:
	
i1l4267:	
	line	150
;led_drv.c: 149: {
;led_drv.c: 150: if(LED_Data[5].Data_bit.bit0){PAD7 = 1;;PAMOD76 = PAMOD76 & 0x0F | 0x06;;}
	bcf	status, 5	;RP0=0, select bank0
	btfss	0+(_LED_Data)+05h,0
	goto	u77_21
	goto	u77_20
u77_21:
	goto	i1l7519
u77_20:
	
i1l7515:	
	bsf	(47/8),(47)&7
	
i1l7517:	
	bsf	status, 5	;RP0=1, select bank1
	movf	(136)^080h,w
	andlw	0Fh
	iorlw	06h
	movwf	(136)^080h	;volatile
	line	151
	
i1l7519:	
;led_drv.c: 151: if(LED_Data[5].Data_bit.bit1){PAD0 = 1;;PAMOD10 = PAMOD10 & 0xF0 | 0x60;;}
	bcf	status, 5	;RP0=0, select bank0
	btfss	0+(_LED_Data)+05h,1
	goto	u78_21
	goto	u78_20
u78_21:
	goto	i1l7525
u78_20:
	
i1l7521:	
	bsf	(40/8),(40)&7
	
i1l7523:	
	bsf	status, 5	;RP0=1, select bank1
	movf	(133)^080h,w
	andlw	0F0h
	iorlw	060h
	movwf	(133)^080h	;volatile
	line	152
	
i1l7525:	
;led_drv.c: 152: if(LED_Data[5].Data_bit.bit2){PDD1 = 1;;PDMOD10 = PDMOD10 & 0x0F | 0x06;;}
	bcf	status, 5	;RP0=0, select bank0
	btfss	0+(_LED_Data)+05h,2
	goto	u79_21
	goto	u79_20
u79_21:
	goto	i1l7531
u79_20:
	
i1l7527:	
	bsf	(57/8),(57)&7
	
i1l7529:	
	bsf	status, 5	;RP0=1, select bank1
	movf	(144)^080h,w
	andlw	0Fh
	iorlw	06h
	movwf	(144)^080h	;volatile
	line	153
	
i1l7531:	
;led_drv.c: 153: if(LED_Data[5].Data_bit.bit3){PDD0 = 1;;PDMOD54 = PDMOD54 & 0xF0 | 0x06;;}
	bcf	status, 5	;RP0=0, select bank0
	btfss	0+(_LED_Data)+05h,3
	goto	u80_21
	goto	u80_20
u80_21:
	goto	i1l7537
u80_20:
	
i1l7533:	
	bsf	(56/8),(56)&7
	
i1l7535:	
	bsf	status, 5	;RP0=1, select bank1
	movf	(156)^080h,w
	andlw	0F0h
	iorlw	06h
	movwf	(156)^080h	;volatile
	line	154
	
i1l7537:	
;led_drv.c: 154: if(LED_Data[5].Data_bit.bit4){PBD7 = 1;;PBMOD76 = PBMOD76 & 0x0F | 0x60;;}
	bcf	status, 5	;RP0=0, select bank0
	btfss	0+(_LED_Data)+05h,4
	goto	u81_21
	goto	u81_20
u81_21:
	goto	i1l7543
u81_20:
	
i1l7539:	
	bsf	(55/8),(55)&7
	
i1l7541:	
	bsf	status, 5	;RP0=1, select bank1
	movf	(143)^080h,w
	andlw	0Fh
	iorlw	060h
	movwf	(143)^080h	;volatile
	line	156
	
i1l7543:	
;led_drv.c: 156: PAD2 = 0;;PAMOD32 = PAMOD32 & 0xF0 | 0x06;;
	bcf	status, 5	;RP0=0, select bank0
	bcf	(42/8),(42)&7
	bsf	status, 5	;RP0=1, select bank1
	movf	(134)^080h,w
	andlw	0F0h
	iorlw	06h
	movwf	(134)^080h	;volatile
	line	157
	
i1l7545:	
;led_drv.c: 157: led_drv_step=0;
	clrf	(LED_Drv@led_drv_step)
	line	159
;led_drv.c: 158: }
;led_drv.c: 159: break;
	goto	i1l4233
	line	91
	
i1l7551:	
	movf	(LED_Drv@led_drv_step),w
	; Switch size 1, requested type "space"
; Number of cases is 6, Range of values is 1 to 6
; switch strategies available:
; Name         Instructions Cycles
; simple_byte           19    10 (average)
; direct_byte           22    10 (fixed)
; jumptable            263     9 (fixed)
;	Chosen strategy is simple_byte

	opt asmopt_off
	xorlw	1^0	; case 1
	skipnz
	goto	i1l4236
	xorlw	2^1	; case 2
	skipnz
	goto	i1l4243
	xorlw	3^2	; case 3
	skipnz
	goto	i1l4249
	xorlw	4^3	; case 4
	skipnz
	goto	i1l4255
	xorlw	5^4	; case 5
	skipnz
	goto	i1l4261
	xorlw	6^5	; case 6
	skipnz
	goto	i1l4267
	goto	i1l7545
	opt asmopt_on

	line	164
	
i1l4233:	
	return
	opt stack 0
GLOBAL	__end_of_LED_Drv
	__end_of_LED_Drv:
;; =============== function _LED_Drv ends ============

	signat	_LED_Drv,88
	global	_LED_PIN_ALL_Input
psect	text450,local,class=CODE,delta=2
global __ptext450
__ptext450:

;; *************** function _LED_PIN_ALL_Input *****************
;; Defined at:
;;		line 24 in file "E:\LT\Learn_project\TM56F8152\VS_325_V00\led_drv.c"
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
psect	text450
	file	"E:\LT\Learn_project\TM56F8152\VS_325_V00\led_drv.c"
	line	24
	global	__size_of_LED_PIN_ALL_Input
	__size_of_LED_PIN_ALL_Input	equ	__end_of_LED_PIN_ALL_Input-_LED_PIN_ALL_Input
	
_LED_PIN_ALL_Input:	
	opt	stack 2
; Regs used in _LED_PIN_ALL_Input: [wreg+status,2]
	line	25
	
i1l7565:	
;led_drv.c: 25: PAD7 = 1;;PAMOD76 = PAMOD76 & 0x0F | 0x01;;
	bsf	(47/8),(47)&7
	
i1l7567:	
	bsf	status, 5	;RP0=1, select bank1
	movf	(136)^080h,w
	andlw	0Fh
	iorlw	01h
	movwf	(136)^080h	;volatile
	line	26
	
i1l7569:	
;led_drv.c: 26: PAD0 = 1;;PAMOD10 = PAMOD10 & 0xF0 | 0x10;;
	bcf	status, 5	;RP0=0, select bank0
	bsf	(40/8),(40)&7
	bsf	status, 5	;RP0=1, select bank1
	movf	(133)^080h,w
	andlw	0F0h
	iorlw	010h
	movwf	(133)^080h	;volatile
	line	27
	
i1l7571:	
;led_drv.c: 27: PDD1 = 1;;PDMOD10 = PDMOD10 & 0x0F | 0x01;;
	bcf	status, 5	;RP0=0, select bank0
	bsf	(57/8),(57)&7
	bsf	status, 5	;RP0=1, select bank1
	movf	(144)^080h,w
	andlw	0Fh
	iorlw	01h
	movwf	(144)^080h	;volatile
	line	28
	
i1l7573:	
;led_drv.c: 28: PDD0 = 1;;PDMOD54 = PDMOD54 & 0xF0 | 0x01;;
	bcf	status, 5	;RP0=0, select bank0
	bsf	(56/8),(56)&7
	bsf	status, 5	;RP0=1, select bank1
	movf	(156)^080h,w
	andlw	0F0h
	iorlw	01h
	movwf	(156)^080h	;volatile
	line	29
	
i1l7575:	
;led_drv.c: 29: PBD7 = 1;;PBMOD76 = PBMOD76 & 0x0F | 0x10;;
	bcf	status, 5	;RP0=0, select bank0
	bsf	(55/8),(55)&7
	bsf	status, 5	;RP0=1, select bank1
	movf	(143)^080h,w
	andlw	0Fh
	iorlw	010h
	movwf	(143)^080h	;volatile
	line	30
	
i1l7577:	
;led_drv.c: 30: PAD2 = 1;;PAMOD32 = PAMOD32 & 0xF0 | 0x01;;
	bcf	status, 5	;RP0=0, select bank0
	bsf	(42/8),(42)&7
	bsf	status, 5	;RP0=1, select bank1
	movf	(134)^080h,w
	andlw	0F0h
	iorlw	01h
	movwf	(134)^080h	;volatile
	line	31
	
i1l4225:	
	return
	opt stack 0
GLOBAL	__end_of_LED_PIN_ALL_Input
	__end_of_LED_PIN_ALL_Input:
;; =============== function _LED_PIN_ALL_Input ends ============

	signat	_LED_PIN_ALL_Input,88
psect	text451,local,class=CODE,delta=2
global __ptext451
__ptext451:
	global	btemp
	btemp set 07Eh

	DABS	1,126,2	;btemp
	global	wtemp0
	wtemp0 set btemp
	end
