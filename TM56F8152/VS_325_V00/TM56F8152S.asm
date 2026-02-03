
;.CPU  TM56F8152S


.code  

	BCF     $a,$3    ; 0000, 118A
	GOTO    _L11     ; 0001, 2811

.org 0x4 
_L4:
	MOVWF   $7e      ; 0004, 00FE
	SWAPF   $3,$0    ; 0005, 0E03
	MOVWF   $71      ; 0006, 00F1
	MOVF    $4,$0    ; 0007, 0804
	MOVWF   $72      ; 0008, 00F2
	MOVF    $a,$0    ; 0009, 080A
	MOVWF   $73      ; 000A, 00F3
	BCF     $3,$5    ; 000B, 1283
	BCF     $3,$6    ; 000C, 1303
	MOVF    $7f,$0   ; 000D, 087F
	MOVWF   $74      ; 000E, 00F4
	BCF     $a,$3    ; 000F, 118A
	GOTO    _L13     ; 0010, 2813

.org 0x11 
_L11:
	BCF     $a,$3    ; 0011, 118A
	GOTO    _L94     ; 0012, 2894

.org 0x13 
_L13:
	BTFSS   $b,$4    ; 0013, 1E0B
	GOTO    _L16     ; 0014, 2816
	GOTO    _L17     ; 0015, 2817

.org 0x16 
_L16:
	GOTO    _L38     ; 0016, 2838

.org 0x17 
_L17:
	BTFSS   $c,$4    ; 0017, 1E0C
	GOTO    _L1A     ; 0018, 281A
	GOTO    _L1B     ; 0019, 281B

.org 0x1A 
_L1A:
	GOTO    _L38     ; 001A, 2838

.org 0x1B 
_L1B:
	MOVLW   $ef      ; 001B, 30EF
	MOVWF   $c       ; 001C, 008C
	MOVLW   $1       ; 001D, 3001
	MOVWF   $70      ; 001E, 00F0
	MOVF    $70,$0   ; 001F, 0870
	ADDWF   $75,$1   ; 0020, 07F5
	MOVLW   $27      ; 0021, 3027
	SUBWF   $75,$0   ; 0022, 0275
	BTFSS   $3,$0    ; 0023, 1C03
	GOTO    _L26     ; 0024, 2826
	GOTO    _L27     ; 0025, 2827

.org 0x26 
_L26:
	GOTO    _L38     ; 0026, 2838

.org 0x27 
_L27:
	CLRF    $75      ; 0027, 01F5
	MOVLW   $1       ; 0028, 3001
	MOVWF   $70      ; 0029, 00F0
	MOVF    $70,$0   ; 002A, 0870
	ADDWF   $76,$1   ; 002B, 07F6
	MOVLW   $f9      ; 002C, 30F9
	SUBWF   $76,$0   ; 002D, 0276
	BTFSS   $3,$0    ; 002E, 1C03
	GOTO    _L31     ; 002F, 2831
	GOTO    _L32     ; 0030, 2832

.org 0x31 
_L31:
	GOTO    _L38     ; 0031, 2838

.org 0x32 
_L32:
	CLRF    $76      ; 0032, 01F6
	MOVLW   $2       ; 0033, 3002
	XORWF   $5,$1    ; 0034, 0685
	GOTO    _L38     ; 0035, 2838
	GOTO    _L38     ; 0036, 2838
	GOTO    _L38     ; 0037, 2838

.org 0x38 
_L38:
	MOVF    $74,$0   ; 0038, 0874
	MOVWF   $7f      ; 0039, 00FF
	MOVF    $73,$0   ; 003A, 0873
	MOVWF   $a       ; 003B, 008A
	MOVF    $72,$0   ; 003C, 0872
	MOVWF   $4       ; 003D, 0084
	SWAPF   $71,$0   ; 003E, 0E71
	MOVWF   $3       ; 003F, 0083
	SWAPF   $7e,$1   ; 0040, 0EFE
	SWAPF   $7e,$0   ; 0041, 0E7E
	RETI             ; 0042, 0009

.org 0x43 
_L43:
	CLRF    $76      ; 0043, 01F6
	BCF     $a,$3    ; 0044, 118A
	CALL    _L5E     ; 0045, 205E
	BCF     $a,$3    ; 0046, 118A
	BCF     $a,$3    ; 0047, 118A
	CALL    _L8A     ; 0048, 208A
	BCF     $a,$3    ; 0049, 118A
	BCF     $a,$3    ; 004A, 118A
	CALL    _L79     ; 004B, 2079
	BCF     $a,$3    ; 004C, 118A
	GOTO    _L4F     ; 004D, 284F
	GOTO    _L4F     ; 004E, 284F

.org 0x4F 
_L4F:
	NOP              ; 004F, 0000
	NOP              ; 0050, 0000
	NOP              ; 0051, 0000
	NOP              ; 0052, 0000
	NOP              ; 0053, 0000
	NOP              ; 0054, 0000
	NOP              ; 0055, 0000
	NOP              ; 0056, 0000
	NOP              ; 0057, 0000
	NOP              ; 0058, 0000
	GOTO    _L4F     ; 0059, 284F
	GOTO    _L4F     ; 005A, 284F
	GOTO    _L4F     ; 005B, 284F
	BCF     $a,$3    ; 005C, 118A
	GOTO    _L11     ; 005D, 2811

.org 0x5E 
_L5E:
	BCF     $3,$5    ; 005E, 1283
	BCF     $3,$6    ; 005F, 1303
	MOVF    $f,$0    ; 0060, 080F
	ANDLW   $fc      ; 0061, 39FC
	IORLW   $3       ; 0062, 3803
	MOVWF   $f       ; 0063, 008F
	MOVF    $f,$0    ; 0064, 080F
	ANDLW   $f7      ; 0065, 39F7
	MOVWF   $f       ; 0066, 008F
	GOTO    _L68     ; 0067, 2868

.org 0x68 
_L68:
	NOP              ; 0068, 0000
	NOP              ; 0069, 0000
	NOP              ; 006A, 0000
	NOP              ; 006B, 0000
	NOP              ; 006C, 0000
	NOP              ; 006D, 0000
	NOP              ; 006E, 0000
	NOP              ; 006F, 0000
	NOP              ; 0070, 0000
	NOP              ; 0071, 0000
	BCF     $3,$5    ; 0072, 1283
	BCF     $3,$6    ; 0073, 1303
	MOVF    $f,$0    ; 0074, 080F
	ANDLW   $fb      ; 0075, 39FB
	IORLW   $4       ; 0076, 3804
	MOVWF   $f       ; 0077, 008F
	RET              ; 0078, 0008

.org 0x79 
_L79:
	BCF     $3,$5    ; 0079, 1283
	BCF     $3,$6    ; 007A, 1303
	MOVF    $11,$0   ; 007B, 0811
	ANDLW   $f0      ; 007C, 39F0
	IORLW   $3       ; 007D, 3803
	MOVWF   $11      ; 007E, 0091
	MOVLW   $9c      ; 007F, 309C
	MOVWF   $1       ; 0080, 0081
	MOVWF   $10      ; 0081, 0090
	MOVF    $11,$0   ; 0082, 0811
	ANDLW   $bf      ; 0083, 39BF
	MOVWF   $11      ; 0084, 0091
	MOVF    $b,$0    ; 0085, 080B
	ANDLW   $ef      ; 0086, 39EF
	IORLW   $10      ; 0087, 3810
	MOVWF   $b       ; 0088, 008B
	RET              ; 0089, 0008

.org 0x8A 
_L8A:
	BSF     $3,$5    ; 008A, 1683
	BCF     $3,$6    ; 008B, 1303
	MOVF    $5,$0    ; 008C, 0805
	ANDLW   $f       ; 008D, 390F
	IORLW   $10      ; 008E, 3810
	MOVWF   $5       ; 008F, 0085
	BCF     $3,$5    ; 0090, 1283
	BCF     $3,$6    ; 0091, 1303
	BCF     $5,$1    ; 0092, 1085
	RET              ; 0093, 0008

.org 0x94 
_L94:
	CLRF    $75      ; 0094, 01F5
	CLRF    $76      ; 0095, 01F6
	CLRF    $3       ; 0096, 0183
	BCF     $a,$3    ; 0097, 118A
	GOTO    _L43     ; 0098, 2843

.org 0xFE0 
_LFE0:

.org 0xFFD 
_LFFD:

.org 0xFFE 
_LFFE:
	RETLW   $0       ; 0FFE, 3400
	RETLW   $0       ; 0FFF, 3400

.end  

