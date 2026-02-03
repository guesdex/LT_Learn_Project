opt subtitle "HI-TECH Software Omniscient Code Generator (Lite mode) build 9453"

opt pagewidth 120

	opt lm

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
	FNCALL	_main,_bsp_clock_init
	FNCALL	_main,_gpio_light_init
	FNCALL	_main,_timer0_init
	FNROOT	_main
	FNCALL	intlevel1,_isr_rec
	global	intlevel1
	FNROOT	intlevel1
	global	_szTemp
	global	_szTemp_absaddr
_szTemp_absaddr	set	0xFFE
	global	_szTemp
	global	_szTemp_absaddr
_szTemp_absaddr	set	0xFFE
psect	strings,class=STRING,delta=2
global __pstrings
__pstrings:
psect	_szTemp_text,class=CODE,delta=2
global __p_szTemp_text
__p_szTemp_text:
psect	strings
psect	_szTemp_text
_szTemp:
psect	strings
psect	_szTemp_text
psect	strings
psect	_szTemp_text
	retlw	0
psect	strings
psect	_szTemp_text
	retlw	0
psect	strings
psect	_szTemp_text

	global	_t100us_cnt
	global	_t4ms_cnt
	global	_CLKCTL
psect	strings
psect	_szTemp_text
_CLKCTL	set	15
	global	_INTIE
psect	strings
psect	_szTemp_text
_INTIE	set	11
	global	_INTIF
psect	strings
psect	_szTemp_text
_INTIF	set	12
	global	_TM0
psect	strings
psect	_szTemp_text
_TM0	set	1
	global	_TM0RLD
psect	strings
psect	_szTemp_text
_TM0RLD	set	16
	global	_tm0ctl
psect	strings
psect	_szTemp_text
_tm0ctl	set	17
	global	_CARRY
psect	strings
psect	_szTemp_text
_CARRY	set	24
	global	_GIE
psect	strings
psect	_szTemp_text
_GIE	set	95
	global	_PAD1
psect	strings
psect	_szTemp_text
_PAD1	set	41
	global	_TM0IE
psect	strings
psect	_szTemp_text
_TM0IE	set	92
	global	_TM0IF
psect	strings
psect	_szTemp_text
_TM0IF	set	100
	global	_PAMOD10
psect	strings
psect	_szTemp_text
_PAMOD10	set	133
	global	_EEADR
psect	strings
psect	_szTemp_text
_EEADR	set	269
	global	_EEDATA
psect	strings
psect	_szTemp_text
_EEDATA	set	268
	global	_EECON1
psect	strings
psect	_szTemp_text
_EECON1	set	396
	global	_EECON2
psect	strings
psect	_szTemp_text
_EECON2	set	397
	global	_RD
psect	strings
psect	_szTemp_text
_RD	set	3168
	global	_WR
psect	strings
psect	_szTemp_text
_WR	set	3169
	global	_WREN
psect	strings
psect	_szTemp_text
_WREN	set	3170
psect	strings
psect	_szTemp_text
psect	strings
psect	_szTemp_text
	file	"DEBUGFILE\main.as"
psect	strings
psect	_szTemp_text
	line	#
psect cinit,class=CODE,delta=2
global start_initialization
start_initialization:

psect	bssCOMMON,class=COMMON,space=1
global __pbssCOMMON
__pbssCOMMON:
_t100us_cnt:
       ds      1

_t4ms_cnt:
       ds      1

; Clear objects allocated to COMMON
psect cinit,class=CODE,delta=2
	clrf	((__pbssCOMMON)+0)&07Fh
	clrf	((__pbssCOMMON)+1)&07Fh
psect cinit,class=CODE,delta=2
global end_of_initialization

;End of C runtime variable initialization code

end_of_initialization:
clrf status
ljmp _main	;jump to C main() function
psect	cstackCOMMON,class=COMMON,space=1
global __pcstackCOMMON
__pcstackCOMMON:
	global	?_bsp_clock_init
?_bsp_clock_init:	; 0 bytes @ 0x0
	global	?_isr_rec
?_isr_rec:	; 0 bytes @ 0x0
	global	??_isr_rec
??_isr_rec:	; 0 bytes @ 0x0
	global	?_timer0_init
?_timer0_init:	; 0 bytes @ 0x0
	global	?_gpio_light_init
?_gpio_light_init:	; 0 bytes @ 0x0
	global	?_main
?_main:	; 0 bytes @ 0x0
	ds	5
	global	??_bsp_clock_init
??_bsp_clock_init:	; 0 bytes @ 0x5
	global	??_timer0_init
??_timer0_init:	; 0 bytes @ 0x5
	global	??_gpio_light_init
??_gpio_light_init:	; 0 bytes @ 0x5
	global	??_main
??_main:	; 0 bytes @ 0x5
;;Data sizes: Strings 0, constant 0, data 0, bss 2, persistent 0 stack 0
;;Auto spaces:   Size  Autos    Used
;; COMMON          14      5       7
;; BANK0           80      0       0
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
;; Critical Paths under _isr_rec in COMMON
;;
;;   None.
;;
;; Critical Paths under _main in BANK0
;;
;;   None.
;;
;; Critical Paths under _isr_rec in BANK0
;;
;;   None.
;;
;; Critical Paths under _main in BANK3
;;
;;   None.
;;
;; Critical Paths under _isr_rec in BANK3
;;
;;   None.
;;
;; Critical Paths under _main in BANK1
;;
;;   None.
;;
;; Critical Paths under _isr_rec in BANK1
;;
;;   None.
;;
;; Critical Paths under _main in BANK2
;;
;;   None.
;;
;; Critical Paths under _isr_rec in BANK2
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
;;                     _bsp_clock_init
;;                    _gpio_light_init
;;                        _timer0_init
;; ---------------------------------------------------------------------------------
;; (1) _bsp_clock_init                                       0     0      0       0
;; ---------------------------------------------------------------------------------
;; (1) _gpio_light_init                                      0     0      0       0
;; ---------------------------------------------------------------------------------
;; (1) _timer0_init                                          0     0      0       0
;; ---------------------------------------------------------------------------------
;; Estimated maximum stack depth 1
;; ---------------------------------------------------------------------------------
;; (Depth) Function   	        Calls       Base Space   Used Autos Params    Refs
;; ---------------------------------------------------------------------------------
;; (2) _isr_rec                                              5     5      0       0
;;                                              0 COMMON     5     5      0
;; ---------------------------------------------------------------------------------
;; Estimated maximum stack depth 2
;; ---------------------------------------------------------------------------------

;; Call Graph Graphs:

;; _main (ROOT)
;;   _bsp_clock_init
;;   _gpio_light_init
;;   _timer0_init
;;
;; _isr_rec (ROOT)
;;

;; Address spaces:

;;Name               Size   Autos  Total    Cost      Usage
;;BITCOMMON            E      0       0       0        0.0%
;;EEDATA             100      0       0       0        0.0%
;;NULL                 0      0       0       0        0.0%
;;CODE                 0      0       0       0        0.0%
;;COMMON               E      5       7       1       50.0%
;;BITSFR0              0      0       0       1        0.0%
;;SFR0                 0      0       0       1        0.0%
;;BITSFR1              0      0       0       2        0.0%
;;SFR1                 0      0       0       2        0.0%
;;STACK                0      0       1       2        0.0%
;;BITBANK0            50      0       0       3        0.0%
;;BANK0               50      0       0       4        0.0%
;;BITSFR3              0      0       0       4        0.0%
;;SFR3                 0      0       0       4        0.0%
;;BANK3               50      0       0       5        0.0%
;;BITSFR2              0      0       0       5        0.0%
;;SFR2                 0      0       0       5        0.0%
;;ABS                  0      0       7       6        0.0%
;;BITBANK1            50      0       0       7        0.0%
;;BANK1               50      0       0       8        0.0%
;;BITBANK3            50      0       0       9        0.0%
;;BITBANK2            50      0       0      10        0.0%
;;BANK2               50      0       0      11        0.0%
;;DATA                 0      0       8      12        0.0%

	global	_main
psect	maintext,global,class=CODE,delta=2
global __pmaintext
__pmaintext:

;; *************** function _main *****************
;; Defined at:
;;		line 88 in file "D:\tianxiang\code\RD752\资料\TM56F8152S_SDK_V_0_0_1\00_simple\01_timer0_8bit_demo\main.c"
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
;;		Unchanged: 0/0
;; Data sizes:     COMMON   BANK0   BANK3   BANK1   BANK2
;;      Params:         0       0       0       0       0
;;      Locals:         0       0       0       0       0
;;      Temps:          0       0       0       0       0
;;      Totals:         0       0       0       0       0
;;Total ram usage:        0 bytes
;; Hardware stack levels required when called:    2
;; This function calls:
;;		_bsp_clock_init
;;		_gpio_light_init
;;		_timer0_init
;; This function is called by:
;;		Startup code after reset
;; This function uses a non-reentrant model
;;
psect	maintext
	file	"D:\tianxiang\code\RD752\资料\TM56F8152S_SDK_V_0_0_1\00_simple\01_timer0_8bit_demo\main.c"
	line	88
	global	__size_of_main
	__size_of_main	equ	__end_of_main-_main
	
_main:	
	opt	stack 6
; Regs used in _main: [wreg+status,2+status,0+pclath+cstack]
	line	89
	
l5048:	
;main.c: 89: t4ms_cnt = 0;
	clrf	(_t4ms_cnt)
	line	90
	
l5050:	
;main.c: 90: bsp_clock_init();
	fcall	_bsp_clock_init
	line	91
;main.c: 91: gpio_light_init();
	fcall	_gpio_light_init
	line	92
;main.c: 92: timer0_init();
	fcall	_timer0_init
	goto	l5052
	line	93
;main.c: 93: while(1)
	
l1403:	
	goto	l5052
	line	95
;main.c: 94: {
;main.c: 95: do{ asm("nop");asm("nop");asm("nop");asm("nop");asm("nop"); asm("nop");asm("nop");asm("nop");asm("nop");asm("nop"); }while(0);
	
l1404:	
	
l5052:	
# 95 "D:\tianxiang\code\RD752\资料\TM56F8152S_SDK_V_0_0_1\00_simple\01_timer0_8bit_demo\main.c"
nop ;#
psect	maintext
	
l5054:	
# 95 "D:\tianxiang\code\RD752\资料\TM56F8152S_SDK_V_0_0_1\00_simple\01_timer0_8bit_demo\main.c"
nop ;#
psect	maintext
	
l5056:	
# 95 "D:\tianxiang\code\RD752\资料\TM56F8152S_SDK_V_0_0_1\00_simple\01_timer0_8bit_demo\main.c"
nop ;#
psect	maintext
	
l5058:	
# 95 "D:\tianxiang\code\RD752\资料\TM56F8152S_SDK_V_0_0_1\00_simple\01_timer0_8bit_demo\main.c"
nop ;#
psect	maintext
	
l5060:	
# 95 "D:\tianxiang\code\RD752\资料\TM56F8152S_SDK_V_0_0_1\00_simple\01_timer0_8bit_demo\main.c"
nop ;#
psect	maintext
	
l5062:	
# 95 "D:\tianxiang\code\RD752\资料\TM56F8152S_SDK_V_0_0_1\00_simple\01_timer0_8bit_demo\main.c"
nop ;#
psect	maintext
	
l5064:	
# 95 "D:\tianxiang\code\RD752\资料\TM56F8152S_SDK_V_0_0_1\00_simple\01_timer0_8bit_demo\main.c"
nop ;#
psect	maintext
	
l5066:	
# 95 "D:\tianxiang\code\RD752\资料\TM56F8152S_SDK_V_0_0_1\00_simple\01_timer0_8bit_demo\main.c"
nop ;#
psect	maintext
	
l5068:	
# 95 "D:\tianxiang\code\RD752\资料\TM56F8152S_SDK_V_0_0_1\00_simple\01_timer0_8bit_demo\main.c"
nop ;#
psect	maintext
	
l5070:	
# 95 "D:\tianxiang\code\RD752\资料\TM56F8152S_SDK_V_0_0_1\00_simple\01_timer0_8bit_demo\main.c"
nop ;#
psect	maintext
	goto	l5052
	
l1405:	
	goto	l5052
	line	97
	
l1406:	
	line	93
	goto	l5052
	
l1407:	
	line	98
	
l1408:	
	global	start
	ljmp	start
	opt stack 0
GLOBAL	__end_of_main
	__end_of_main:
;; =============== function _main ends ============

	signat	_main,88
	global	_bsp_clock_init
psect	text103,local,class=CODE,delta=2
global __ptext103
__ptext103:

;; *************** function _bsp_clock_init *****************
;; Defined at:
;;		line 11 in file "D:\tianxiang\code\RD752\资料\TM56F8152S_SDK_V_0_0_1\00_simple\01_timer0_8bit_demo\TM56F8152S_bsp.c"
;; Parameters:    Size  Location     Type
;;		None
;; Auto vars:     Size  Location     Type
;;		None
;; Return value:  Size  Location     Type
;;		None               void
;; Registers used:
;;		wreg, status,2
;; Tracked objects:
;;		On entry : 0/0
;;		On exit  : 0/0
;;		Unchanged: 0/0
;; Data sizes:     COMMON   BANK0   BANK3   BANK1   BANK2
;;      Params:         0       0       0       0       0
;;      Locals:         0       0       0       0       0
;;      Temps:          0       0       0       0       0
;;      Totals:         0       0       0       0       0
;;Total ram usage:        0 bytes
;; Hardware stack levels used:    1
;; Hardware stack levels required when called:    1
;; This function calls:
;;		Nothing
;; This function is called by:
;;		_main
;; This function uses a non-reentrant model
;;
psect	text103
	file	"D:\tianxiang\code\RD752\资料\TM56F8152S_SDK_V_0_0_1\00_simple\01_timer0_8bit_demo\TM56F8152S_bsp.c"
	line	11
	global	__size_of_bsp_clock_init
	__size_of_bsp_clock_init	equ	__end_of_bsp_clock_init-_bsp_clock_init
	
_bsp_clock_init:	
	opt	stack 6
; Regs used in _bsp_clock_init: [wreg+status,2]
	line	12
	
l4152:	
;TM56F8152S_bsp.c: 12: CLKCTL = (CLKCTL&~(0x03))|3<<(0);
	bcf	status, 5	;RP0=0, select bank0
	bcf	status, 6	;RP1=0, select bank0
	movf	(15),w
	andlw	0FCh
	iorlw	03h
	movwf	(15)	;volatile
	line	13
;TM56F8152S_bsp.c: 13: CLKCTL = (CLKCTL&~(0x08))|0<<(3);
	movf	(15),w
	andlw	0F7h
	movwf	(15)	;volatile
	goto	l4154
	line	15
;TM56F8152S_bsp.c: 15: do{ asm("nop");asm("nop");asm("nop");asm("nop");asm("nop"); asm("nop");asm("nop");asm("nop");asm("nop");asm("nop"); }while(0);
	
l2791:	
	
l4154:	
# 15 "D:\tianxiang\code\RD752\资料\TM56F8152S_SDK_V_0_0_1\00_simple\01_timer0_8bit_demo\TM56F8152S_bsp.c"
nop ;#
psect	text103
	
l4156:	
# 15 "D:\tianxiang\code\RD752\资料\TM56F8152S_SDK_V_0_0_1\00_simple\01_timer0_8bit_demo\TM56F8152S_bsp.c"
nop ;#
psect	text103
	
l4158:	
# 15 "D:\tianxiang\code\RD752\资料\TM56F8152S_SDK_V_0_0_1\00_simple\01_timer0_8bit_demo\TM56F8152S_bsp.c"
nop ;#
psect	text103
	
l4160:	
# 15 "D:\tianxiang\code\RD752\资料\TM56F8152S_SDK_V_0_0_1\00_simple\01_timer0_8bit_demo\TM56F8152S_bsp.c"
nop ;#
psect	text103
	
l4162:	
# 15 "D:\tianxiang\code\RD752\资料\TM56F8152S_SDK_V_0_0_1\00_simple\01_timer0_8bit_demo\TM56F8152S_bsp.c"
nop ;#
psect	text103
	
l4164:	
# 15 "D:\tianxiang\code\RD752\资料\TM56F8152S_SDK_V_0_0_1\00_simple\01_timer0_8bit_demo\TM56F8152S_bsp.c"
nop ;#
psect	text103
	
l4166:	
# 15 "D:\tianxiang\code\RD752\资料\TM56F8152S_SDK_V_0_0_1\00_simple\01_timer0_8bit_demo\TM56F8152S_bsp.c"
nop ;#
psect	text103
	
l4168:	
# 15 "D:\tianxiang\code\RD752\资料\TM56F8152S_SDK_V_0_0_1\00_simple\01_timer0_8bit_demo\TM56F8152S_bsp.c"
nop ;#
psect	text103
	
l4170:	
# 15 "D:\tianxiang\code\RD752\资料\TM56F8152S_SDK_V_0_0_1\00_simple\01_timer0_8bit_demo\TM56F8152S_bsp.c"
nop ;#
psect	text103
	
l4172:	
# 15 "D:\tianxiang\code\RD752\资料\TM56F8152S_SDK_V_0_0_1\00_simple\01_timer0_8bit_demo\TM56F8152S_bsp.c"
nop ;#
psect	text103
	
l2792:	
	line	16
;TM56F8152S_bsp.c: 16: CLKCTL = (CLKCTL&~(0x04))|1<<(2);
	bcf	status, 5	;RP0=0, select bank0
	bcf	status, 6	;RP1=0, select bank0
	movf	(15),w
	andlw	0FBh
	iorlw	04h
	movwf	(15)	;volatile
	line	17
	
l2793:	
	return
	opt stack 0
GLOBAL	__end_of_bsp_clock_init
	__end_of_bsp_clock_init:
;; =============== function _bsp_clock_init ends ============

	signat	_bsp_clock_init,88
	global	_gpio_light_init
psect	text104,local,class=CODE,delta=2
global __ptext104
__ptext104:

;; *************** function _gpio_light_init *****************
;; Defined at:
;;		line 73 in file "D:\tianxiang\code\RD752\资料\TM56F8152S_SDK_V_0_0_1\00_simple\01_timer0_8bit_demo\main.c"
;; Parameters:    Size  Location     Type
;;		None
;; Auto vars:     Size  Location     Type
;;		None
;; Return value:  Size  Location     Type
;;		None               void
;; Registers used:
;;		wreg, status,2
;; Tracked objects:
;;		On entry : 0/0
;;		On exit  : 0/0
;;		Unchanged: 0/0
;; Data sizes:     COMMON   BANK0   BANK3   BANK1   BANK2
;;      Params:         0       0       0       0       0
;;      Locals:         0       0       0       0       0
;;      Temps:          0       0       0       0       0
;;      Totals:         0       0       0       0       0
;;Total ram usage:        0 bytes
;; Hardware stack levels used:    1
;; Hardware stack levels required when called:    1
;; This function calls:
;;		Nothing
;; This function is called by:
;;		_main
;; This function uses a non-reentrant model
;;
psect	text104
	file	"D:\tianxiang\code\RD752\资料\TM56F8152S_SDK_V_0_0_1\00_simple\01_timer0_8bit_demo\main.c"
	line	73
	global	__size_of_gpio_light_init
	__size_of_gpio_light_init	equ	__end_of_gpio_light_init-_gpio_light_init
	
_gpio_light_init:	
	opt	stack 6
; Regs used in _gpio_light_init: [wreg+status,2]
	line	79
	
l4148:	
;main.c: 79: PAMOD10 = PAMOD10 & 0x0F | 0x10;PAD1 = 0;
	bsf	status, 5	;RP0=1, select bank1
	bcf	status, 6	;RP1=0, select bank1
	movf	(133)^080h,w
	andlw	0Fh
	iorlw	010h
	movwf	(133)^080h	;volatile
	
l4150:	
	bcf	status, 5	;RP0=0, select bank0
	bcf	status, 6	;RP1=0, select bank0
	bcf	(41/8),(41)&7
	line	82
	
l1400:	
	return
	opt stack 0
GLOBAL	__end_of_gpio_light_init
	__end_of_gpio_light_init:
;; =============== function _gpio_light_init ends ============

	signat	_gpio_light_init,88
	global	_timer0_init
psect	text105,local,class=CODE,delta=2
global __ptext105
__ptext105:

;; *************** function _timer0_init *****************
;; Defined at:
;;		line 60 in file "D:\tianxiang\code\RD752\资料\TM56F8152S_SDK_V_0_0_1\00_simple\01_timer0_8bit_demo\main.c"
;; Parameters:    Size  Location     Type
;;		None
;; Auto vars:     Size  Location     Type
;;		None
;; Return value:  Size  Location     Type
;;		None               void
;; Registers used:
;;		wreg, status,2
;; Tracked objects:
;;		On entry : 0/0
;;		On exit  : 0/0
;;		Unchanged: 0/0
;; Data sizes:     COMMON   BANK0   BANK3   BANK1   BANK2
;;      Params:         0       0       0       0       0
;;      Locals:         0       0       0       0       0
;;      Temps:          0       0       0       0       0
;;      Totals:         0       0       0       0       0
;;Total ram usage:        0 bytes
;; Hardware stack levels used:    1
;; Hardware stack levels required when called:    1
;; This function calls:
;;		Nothing
;; This function is called by:
;;		_main
;; This function uses a non-reentrant model
;;
psect	text105
	file	"D:\tianxiang\code\RD752\资料\TM56F8152S_SDK_V_0_0_1\00_simple\01_timer0_8bit_demo\main.c"
	line	60
	global	__size_of_timer0_init
	__size_of_timer0_init	equ	__end_of_timer0_init-_timer0_init
	
_timer0_init:	
	opt	stack 6
; Regs used in _timer0_init: [wreg+status,2]
	line	61
	
l4140:	
;main.c: 61: tm0ctl = (tm0ctl&~(0x0f))|3<<(0);
	bcf	status, 5	;RP0=0, select bank0
	bcf	status, 6	;RP1=0, select bank0
	movf	(17),w
	andlw	0F0h
	iorlw	03h
	movwf	(17)	;volatile
	line	62
	
l4142:	
;main.c: 62: TM0RLD = TM0 = 156;
	movlw	(09Ch)
	movwf	(1)	;volatile
	movwf	(16)	;volatile
	line	63
	
l4144:	
;main.c: 63: tm0ctl = (tm0ctl&~(0x40))|0<<(6);
	movf	(17),w
	andlw	0BFh
	movwf	(17)	;volatile
	line	64
	
l4146:	
;main.c: 64: INTIE = (INTIE&~(0x10))| 1<<(4);
	movf	(11),w
	andlw	0EFh
	iorlw	010h
	movwf	(11)	;volatile
	line	65
	
l1397:	
	return
	opt stack 0
GLOBAL	__end_of_timer0_init
	__end_of_timer0_init:
;; =============== function _timer0_init ends ============

	signat	_timer0_init,88
	global	_isr_rec
psect	text106,local,class=CODE,delta=2
global __ptext106
__ptext106:

;; *************** function _isr_rec *****************
;; Defined at:
;;		line 30 in file "D:\tianxiang\code\RD752\资料\TM56F8152S_SDK_V_0_0_1\00_simple\01_timer0_8bit_demo\main.c"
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
;;		On exit  : 0/0
;;		Unchanged: 0/0
;; Data sizes:     COMMON   BANK0   BANK3   BANK1   BANK2
;;      Params:         0       0       0       0       0
;;      Locals:         0       0       0       0       0
;;      Temps:          5       0       0       0       0
;;      Totals:         5       0       0       0       0
;;Total ram usage:        5 bytes
;; Hardware stack levels used:    1
;; This function calls:
;;		Nothing
;; This function is called by:
;;		Interrupt level 1
;; This function uses a non-reentrant model
;;
psect	text106
	file	"D:\tianxiang\code\RD752\资料\TM56F8152S_SDK_V_0_0_1\00_simple\01_timer0_8bit_demo\main.c"
	line	30
	global	__size_of_isr_rec
	__size_of_isr_rec	equ	__end_of_isr_rec-_isr_rec
	
_isr_rec:	
	opt	stack 6
; Regs used in _isr_rec: [wreg+status,2+status,0]
psect	intentry,class=CODE,delta=2
global __pintentry
__pintentry:
global interrupt_function
interrupt_function:
	global saved_w
	saved_w	set	btemp+0
	movwf	saved_w
	swapf	status,w
	movwf	(??_isr_rec+1)
	movf	fsr0,w
	movwf	(??_isr_rec+2)
	movf	pclath,w
	movwf	(??_isr_rec+3)
	bcf	status, 5	;RP0=0, select bank0
	bcf	status, 6	;RP1=0, select bank0
	movf	btemp+1,w
	movwf	(??_isr_rec+4)
	ljmp	_isr_rec
psect	text106
	line	31
	
i1l4120:	
;main.c: 31: if(TM0IE && TM0IF)
	btfss	(92/8),(92)&7
	goto	u1_21
	goto	u1_20
u1_21:
	goto	i1l1394
u1_20:
	
i1l4122:	
	btfss	(100/8),(100)&7
	goto	u2_21
	goto	u2_20
u2_21:
	goto	i1l1394
u2_20:
	line	33
	
i1l4124:	
;main.c: 32: {
;main.c: 33: INTIF = 0b11101111;
	movlw	(0EFh)
	movwf	(12)	;volatile
	line	34
	
i1l4126:	
;main.c: 34: t100us_cnt++;
	movlw	(01h)
	movwf	(??_isr_rec+0)+0
	movf	(??_isr_rec+0)+0,w
	addwf	(_t100us_cnt),f
	line	35
	
i1l4128:	
;main.c: 35: if (t100us_cnt >= 39)
	movlw	(027h)
	subwf	(_t100us_cnt),w
	skipc
	goto	u3_21
	goto	u3_20
u3_21:
	goto	i1l1394
u3_20:
	line	37
	
i1l4130:	
;main.c: 36: {
;main.c: 37: t100us_cnt = 0;
	clrf	(_t100us_cnt)
	line	38
	
i1l4132:	
;main.c: 38: t4ms_cnt++;
	movlw	(01h)
	movwf	(??_isr_rec+0)+0
	movf	(??_isr_rec+0)+0,w
	addwf	(_t4ms_cnt),f
	line	39
	
i1l4134:	
;main.c: 39: if (t4ms_cnt >= 249)
	movlw	(0F9h)
	subwf	(_t4ms_cnt),w
	skipc
	goto	u4_21
	goto	u4_20
u4_21:
	goto	i1l1394
u4_20:
	line	41
	
i1l4136:	
;main.c: 40: {
;main.c: 41: t4ms_cnt = 0;
	clrf	(_t4ms_cnt)
	line	42
	
i1l4138:	
;main.c: 42: PAD1 = ~PAD1;
	movlw	1<<((41)&7)
	xorwf	((41)/8),f
	goto	i1l1394
	line	44
	
i1l1393:	
	goto	i1l1394
	line	45
	
i1l1392:	
	goto	i1l1394
	line	46
	
i1l1391:	
	line	47
	
i1l1394:	
	movf	(??_isr_rec+4),w
	movwf	btemp+1
	movf	(??_isr_rec+3),w
	movwf	pclath
	movf	(??_isr_rec+2),w
	movwf	fsr0
	swapf	(??_isr_rec+1)^0FFFFFF80h,w
	movwf	status
	swapf	saved_w,f
	swapf	saved_w,w
	retfie
	opt stack 0
GLOBAL	__end_of_isr_rec
	__end_of_isr_rec:
;; =============== function _isr_rec ends ============

	signat	_isr_rec,88
psect	text107,local,class=CODE,delta=2
global __ptext107
__ptext107:
	global	btemp
	btemp set 07Eh

	DABS	1,126,2	;btemp
	global	wtemp0
	wtemp0 set btemp
	end
