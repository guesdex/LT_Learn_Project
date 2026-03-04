
;.CPU  TM56F8152


.code  

	BCF     $a,$3    ; 0000, 118A
	GOTO    _L11     ; 0001, 2811
	NOP              ; 0002,   --
	NOP              ; 0003,   --
	MOVWF   $7e      ; 0004, 00FE
	SWAPF   $3,$0    ; 0005, 0E03
	MOVWF   $76      ; 0006, 00F6
	MOVF    $4,$0    ; 0007, 0804
	MOVWF   $77      ; 0008, 00F7
	MOVF    $a,$0    ; 0009, 080A
	MOVWF   $78      ; 000A, 00F8
	BCF     $3,$5    ; 000B, 1283
	BCF     $3,$6    ; 000C, 1303
	MOVF    $7f,$0   ; 000D, 087F
	MOVWF   $79      ; 000E, 00F9
	BSF     $a,$3    ; 000F, 158A
	GOTO    _LDA6    ; 0010, 2DA6

.org 0x11 
_L11:
	BSF     $a,$3    ; 0011, 158A
	GOTO    _L987    ; 0012, 2987

.org 0x13 
_L13:
	MOVF    $3f,$0   ; 0013, 083F
	XORLW   $6       ; 0014, 3A06
	BTFSC   $3,$2    ; 0015, 1903
	RET              ; 0016, 0008
	MOVLW   $e       ; 0017, 300E
	CLRF    $57      ; 0018, 01D7
	INCF    $57,$1   ; 0019, 0AD7
	CALL    _L29D    ; 001A, 229D
	BCF     $a,$3    ; 001B, 118A
	MOVF    $58,$0   ; 001C, 0858
	BSF     $3,$5    ; 001D, 1683
	BSF     $3,$6    ; 001E, 1703
	MOVWF   $26      ; 001F, 00A6
	BCF     $3,$5    ; 0020, 1283
	BCF     $3,$6    ; 0021, 1303
	MOVF    $57,$0   ; 0022, 0857
	BSF     $3,$5    ; 0023, 1683
	BSF     $3,$6    ; 0024, 1703
	MOVWF   $25      ; 0025, 00A5
	BCF     $3,$5    ; 0026, 1283
	BCF     $3,$6    ; 0027, 1303
	MOVF    $51,$0   ; 0028, 0851
	BTFSC   $3,$2    ; 0029, 1903
	GOTO    _L132    ; 002A, 2932
	BSF     $3,$5    ; 002B, 1683
	BSF     $3,$6    ; 002C, 1703
	MOVF    $26,$0   ; 002D, 0826
	BCF     $3,$5    ; 002E, 1283
	BCF     $3,$6    ; 002F, 1303
	SUBWF   $32,$0   ; 0030, 0232
	BTFSS   $3,$2    ; 0031, 1D03
	GOTO    _L39     ; 0032, 2839
	BSF     $3,$5    ; 0033, 1683
	BSF     $3,$6    ; 0034, 1703
	MOVF    $25,$0   ; 0035, 0825
	BCF     $3,$5    ; 0036, 1283
	BCF     $3,$6    ; 0037, 1303
	SUBWF   $31,$0   ; 0038, 0231

.org 0x39 
_L39:
	BSF     $3,$5    ; 0039, 1683
	BTFSC   $3,$0    ; 003A, 1803
	GOTO    _L3E     ; 003B, 283E
	CALL    _L7CC    ; 003C, 27CC
	BCF     $a,$3    ; 003D, 118A

.org 0x3E 
_L3E:
	MOVF    $34,$0   ; 003E, 0834
	BSF     $3,$5    ; 003F, 1683
	BSF     $3,$6    ; 0040, 1703
	SUBWF   $26,$0   ; 0041, 0226
	BTFSS   $3,$2    ; 0042, 1D03
	GOTO    _L4A     ; 0043, 284A
	BCF     $3,$5    ; 0044, 1283
	BCF     $3,$6    ; 0045, 1303
	MOVF    $33,$0   ; 0046, 0833
	BSF     $3,$5    ; 0047, 1683
	BSF     $3,$6    ; 0048, 1703
	SUBWF   $25,$0   ; 0049, 0225

.org 0x4A 
_L4A:
	BTFSC   $3,$0    ; 004A, 1803
	GOTO    _L4F     ; 004B, 284F
	MOVF    $26,$0   ; 004C, 0826
	CALL    _L7E3    ; 004D, 27E3
	BCF     $a,$3    ; 004E, 118A

.org 0x4F 
_L4F:
	BSF     $3,$5    ; 004F, 1683
	BSF     $3,$6    ; 0050, 1703
	MOVF    $25,$0   ; 0051, 0825
	BCF     $3,$6    ; 0052, 1303
	ADDWF   $2c,$1   ; 0053, 07AC
	BTFSC   $3,$0    ; 0054, 1803
	INCF    $2d,$1   ; 0055, 0AAD
	BSF     $3,$6    ; 0056, 1703
	MOVF    $26,$0   ; 0057, 0826
	BCF     $3,$6    ; 0058, 1303
	ADDWF   $2d,$1   ; 0059, 07AD
	BCF     $3,$5    ; 005A, 1283
	MOVLW   $a       ; 005B, 300A
	INCF    $51,$1   ; 005C, 0AD1
	SUBWF   $51,$0   ; 005D, 0251
	BTFSS   $3,$0    ; 005E, 1C03
	RET              ; 005F, 0008
	CLRF    $51      ; 0060, 01D1
	MOVF    $31,$0   ; 0061, 0831
	BSF     $3,$5    ; 0062, 1683
	SUBWF   $2c,$1   ; 0063, 02AC
	BCF     $3,$5    ; 0064, 1283
	MOVF    $32,$0   ; 0065, 0832
	BSF     $3,$5    ; 0066, 1683
	BTFSS   $3,$0    ; 0067, 1C03
	DECF    $2d,$1   ; 0068, 03AD
	SUBWF   $2d,$1   ; 0069, 02AD
	BCF     $3,$5    ; 006A, 1283
	MOVF    $33,$0   ; 006B, 0833
	BSF     $3,$5    ; 006C, 1683
	SUBWF   $2c,$1   ; 006D, 02AC
	BCF     $3,$5    ; 006E, 1283
	MOVF    $34,$0   ; 006F, 0834
	BSF     $3,$5    ; 0070, 1683
	BTFSS   $3,$0    ; 0071, 1C03
	DECF    $2d,$1   ; 0072, 03AD
	SUBWF   $2d,$1   ; 0073, 02AD
	BCF     $3,$0    ; 0074, 1003
	RRF     $2d,$1   ; 0075, 0CAD
	RRF     $2c,$1   ; 0076, 0CAC
	BCF     $3,$0    ; 0077, 1003
	RRF     $2d,$1   ; 0078, 0CAD
	RRF     $2c,$1   ; 0079, 0CAC
	BCF     $3,$0    ; 007A, 1003
	RRF     $2d,$1   ; 007B, 0CAD
	RRF     $2c,$1   ; 007C, 0CAC
	MOVF    $2d,$0   ; 007D, 082D
	BCF     $3,$5    ; 007E, 1283
	MOVWF   $65      ; 007F, 00E5
	BSF     $3,$5    ; 0080, 1683
	MOVF    $2c,$0   ; 0081, 082C
	BCF     $3,$5    ; 0082, 1283
	MOVWF   $64      ; 0083, 00E4
	CALL    _L228    ; 0084, 2228
	BCF     $a,$3    ; 0085, 118A
	MOVF    $65,$0   ; 0086, 0865
	MOVWF   $28      ; 0087, 00A8
	MOVF    $64,$0   ; 0088, 0864
	MOVWF   $27      ; 0089, 00A7
	BTFSS   $42,$0   ; 008A, 1C42
	GOTO    _L104    ; 008B, 2904
	MOVF    $27,$0   ; 008C, 0827
	ADDLW   $92      ; 008D, 3E92
	BSF     $3,$5    ; 008E, 1683
	BSF     $3,$6    ; 008F, 1703
	MOVWF   $20      ; 0090, 00A0
	BCF     $3,$5    ; 0091, 1283
	BCF     $3,$6    ; 0092, 1303
	MOVF    $28,$0   ; 0093, 0828
	BTFSC   $3,$0    ; 0094, 1803
	ADDLW   $1       ; 0095, 3E01
	ADDLW   $ff      ; 0096, 3EFF
	BSF     $3,$5    ; 0097, 1683
	BSF     $3,$6    ; 0098, 1703
	MOVWF   $21      ; 0099, 00A1
	CLRF    $22      ; 009A, 01A2
	CLRF    $23      ; 009B, 01A3
	BCF     $3,$5    ; 009C, 1283
	BCF     $3,$6    ; 009D, 1303
	MOVWF   $5f      ; 009E, 00DF
	BSF     $3,$5    ; 009F, 1683
	BSF     $3,$6    ; 00A0, 1703
	MOVF    $20,$0   ; 00A1, 0820
	BCF     $3,$5    ; 00A2, 1283
	BCF     $3,$6    ; 00A3, 1303
	MOVWF   $5e      ; 00A4, 00DE
	CALL    _L145    ; 00A5, 2145
	BCF     $a,$3    ; 00A6, 118A
	BSF     $3,$5    ; 00A7, 1683
	BSF     $3,$6    ; 00A8, 1703
	MOVWF   $24      ; 00A9, 00A4
	MOVLW   $0       ; 00AA, 3000
	BCF     $3,$5    ; 00AB, 1283
	BCF     $3,$6    ; 00AC, 1303
	SUBWF   $2a,$0   ; 00AD, 022A
	MOVLW   $64      ; 00AE, 3064
	BTFSC   $3,$2    ; 00AF, 1903
	SUBWF   $29,$0   ; 00B0, 0229
	BTFSC   $3,$0    ; 00B1, 1803
	GOTO    _LC9     ; 00B2, 28C9
	INCF    $2f,$0   ; 00B3, 0A2F
	BTFSC   $3,$2    ; 00B4, 1903
	INCF    $30,$0   ; 00B5, 0A30
	BTFSC   $3,$2    ; 00B6, 1903
	GOTO    _LBB     ; 00B7, 28BB
	INCF    $2f,$1   ; 00B8, 0AAF
	BTFSC   $3,$2    ; 00B9, 1903
	INCF    $30,$1   ; 00BA, 0AB0

.org 0xBB 
_LBB:
	MOVLW   $0       ; 00BB, 3000
	SUBWF   $30,$0   ; 00BC, 0230
	MOVLW   $64      ; 00BD, 3064
	BTFSC   $3,$2    ; 00BE, 1903

.org 0xBF 
_LBF:
	SUBWF   $2f,$0   ; 00BF, 022F

.org 0xC0 
_LC0:
	BTFSS   $3,$0    ; 00C0, 1C03
	RET              ; 00C1, 0008
	MOVLW   $64      ; 00C2, 3064
	CLRF    $2f      ; 00C3, 01AF
	CLRF    $30      ; 00C4, 01B0
	SUBWF   $3c,$0   ; 00C5, 023C
	BTFSS   $3,$0    ; 00C6, 1C03
	INCF    $3c,$1   ; 00C7, 0ABC
	RET              ; 00C8, 0008

.org 0xC9 
_LC9:
	BSF     $3,$5    ; 00C9, 1683
	BSF     $3,$6    ; 00CA, 1703
	MOVF    $24,$0   ; 00CB, 0824
	BCF     $3,$5    ; 00CC, 1283
	BCF     $3,$6    ; 00CD, 1303
	SUBWF   $3c,$0   ; 00CE, 023C
	BTFSC   $3,$0    ; 00CF, 1803
	GOTO    _LFF     ; 00D0, 28FF
	INCF    $2f,$0   ; 00D1, 0A2F
	BTFSC   $3,$2    ; 00D2, 1903
	INCF    $30,$0   ; 00D3, 0A30
	BTFSC   $3,$2    ; 00D4, 1903
	GOTO    _LD9     ; 00D5, 28D9
	INCF    $2f,$1   ; 00D6, 0AAF
	BTFSC   $3,$2    ; 00D7, 1903
	INCF    $30,$1   ; 00D8, 0AB0

.org 0xD9 
_LD9:
	MOVLW   $0       ; 00D9, 3000
	BSF     $3,$5    ; 00DA, 1683
	BSF     $3,$6    ; 00DB, 1703
	SUBWF   $23,$0   ; 00DC, 0223
	BTFSS   $3,$2    ; 00DD, 1D03
	GOTO    _LE9     ; 00DE, 28E9
	MOVLW   $0       ; 00DF, 3000
	SUBWF   $22,$0   ; 00E0, 0222
	BTFSS   $3,$2    ; 00E1, 1D03
	GOTO    _LE9     ; 00E2, 28E9
	MOVLW   $f       ; 00E3, 300F
	SUBWF   $21,$0   ; 00E4, 0221
	BTFSS   $3,$2    ; 00E5, 1D03
	GOTO    _LE9     ; 00E6, 28E9
	MOVLW   $d2      ; 00E7, 30D2
	SUBWF   $20,$0   ; 00E8, 0220

.org 0xE9 
_LE9:
	BTFSS   $3,$0    ; 00E9, 1C03
	GOTO    _LEF     ; 00EA, 28EF
	MOVLW   $96      ; 00EB, 3096
	MOVWF   $25      ; 00EC, 00A5
	CLRF    $26      ; 00ED, 01A6
	GOTO    _LF3     ; 00EE, 28F3

.org 0xEF 
_LEF:
	MOVLW   $2c      ; 00EF, 302C
	MOVWF   $25      ; 00F0, 00A5
	MOVLW   $1       ; 00F1, 3001
	MOVWF   $26      ; 00F2, 00A6

.org 0xF3 
_LF3:
	MOVF    $26,$0   ; 00F3, 0826
	BCF     $3,$5    ; 00F4, 1283
	BCF     $3,$6    ; 00F5, 1303
	SUBWF   $30,$0   ; 00F6, 0230
	BTFSS   $3,$2    ; 00F7, 1D03
	GOTO    _LC0     ; 00F8, 28C0
	BSF     $3,$5    ; 00F9, 1683
	BSF     $3,$6    ; 00FA, 1703
	MOVF    $25,$0   ; 00FB, 0825
	BCF     $3,$5    ; 00FC, 1283
	BCF     $3,$6    ; 00FD, 1303
	GOTO    _LBF     ; 00FE, 28BF

.org 0xFF 
_LFF:
	BCF     $3,$5    ; 00FF, 1283
	BCF     $3,$6    ; 0100, 1303
	CLRF    $2f      ; 0101, 01AF
	CLRF    $30      ; 0102, 01B0
	RET              ; 0103, 0008

.org 0x104 
_L104:
	MOVF    $28,$0   ; 0104, 0828
	MOVWF   $5f      ; 0105, 00DF
	MOVF    $27,$0   ; 0106, 0827
	MOVWF   $5e      ; 0107, 00DE
	CALL    _L145    ; 0108, 2145
	BCF     $a,$3    ; 0109, 118A
	BSF     $3,$5    ; 010A, 1683
	BSF     $3,$6    ; 010B, 1703
	MOVWF   $24      ; 010C, 00A4
	BCF     $3,$5    ; 010D, 1283
	BCF     $3,$6    ; 010E, 1303
	MOVF    $3c,$0   ; 010F, 083C
	BSF     $3,$5    ; 0110, 1683
	BSF     $3,$6    ; 0111, 1703
	SUBWF   $24,$0   ; 0112, 0224
	BTFSC   $3,$0    ; 0113, 1803
	GOTO    _LFF     ; 0114, 28FF
	BCF     $3,$5    ; 0115, 1283
	BCF     $3,$6    ; 0116, 1303
	INCF    $2f,$0   ; 0117, 0A2F
	BTFSC   $3,$2    ; 0118, 1903
	INCF    $30,$0   ; 0119, 0A30
	BTFSC   $3,$2    ; 011A, 1903
	GOTO    _L11F    ; 011B, 291F
	INCF    $2f,$1   ; 011C, 0AAF
	BTFSC   $3,$2    ; 011D, 1903
	INCF    $30,$1   ; 011E, 0AB0

.org 0x11F 
_L11F:
	MOVLW   $0       ; 011F, 3000
	SUBWF   $30,$0   ; 0120, 0230
	MOVLW   $f       ; 0121, 300F
	BTFSC   $3,$2    ; 0122, 1903
	SUBWF   $2f,$0   ; 0123, 022F
	BTFSS   $3,$0    ; 0124, 1C03
	RET              ; 0125, 0008
	CLRF    $2f      ; 0126, 01AF
	CLRF    $30      ; 0127, 01B0
	MOVF    $3c,$0   ; 0128, 083C
	BSF     $3,$5    ; 0129, 1683
	BSF     $3,$6    ; 012A, 1703
	SUBWF   $24,$0   ; 012B, 0224
	BTFSC   $3,$0    ; 012C, 1803
	RET              ; 012D, 0008
	BCF     $3,$5    ; 012E, 1283
	BCF     $3,$6    ; 012F, 1303
	DECF    $3c,$1   ; 0130, 03BC
	RET              ; 0131, 0008

.org 0x132 
_L132:
	BSF     $3,$5    ; 0132, 1683
	CALL    _L7CC    ; 0133, 27CC
	BCF     $a,$3    ; 0134, 118A
	BSF     $3,$5    ; 0135, 1683
	BSF     $3,$6    ; 0136, 1703
	MOVF    $26,$0   ; 0137, 0826
	CALL    _L7E3    ; 0138, 27E3
	BSF     $3,$5    ; 0139, 1683
	BSF     $3,$6    ; 013A, 1703
	MOVF    $26,$0   ; 013B, 0826
	BCF     $3,$6    ; 013C, 1303
	MOVWF   $2d      ; 013D, 00AD
	BSF     $3,$6    ; 013E, 1703
	MOVF    $25,$0   ; 013F, 0825
	BCF     $3,$6    ; 0140, 1303
	MOVWF   $2c      ; 0141, 00AC
	BCF     $3,$5    ; 0142, 1283
	INCF    $51,$1   ; 0143, 0AD1
	RET              ; 0144, 0008

.org 0x145 
_L145:
	CLRF    $6a      ; 0145, 01EA

.org 0x146 
_L146:
	MOVLW   $a       ; 0146, 300A
	SUBWF   $6a,$0   ; 0147, 026A
	BTFSC   $3,$0    ; 0148, 1803
	GOTO    _L15F    ; 0149, 295F
	BCF     $3,$0    ; 014A, 1003
	RLF     $6a,$0   ; 014B, 0D6A
	ADDLW   $1       ; 014C, 3E01
	MOVWF   $4       ; 014D, 0084
	BSF     $a,$3    ; 014E, 158A
	CALL    _L800    ; 014F, 2000
	BCF     $a,$3    ; 0150, 118A
	MOVWF   $60      ; 0151, 00E0
	BSF     $a,$3    ; 0152, 158A
	CALL    _L800    ; 0153, 2000
	BCF     $a,$3    ; 0154, 118A
	MOVWF   $61      ; 0155, 00E1
	SUBWF   $5f,$0   ; 0156, 025F
	BTFSS   $3,$2    ; 0157, 1D03
	GOTO    _L15B    ; 0158, 295B
	MOVF    $60,$0   ; 0159, 0860
	SUBWF   $5e,$0   ; 015A, 025E

.org 0x15B 
_L15B:
	BTFSS   $3,$0    ; 015B, 1C03
	GOTO    _L15F    ; 015C, 295F
	INCF    $6a,$1   ; 015D, 0AEA
	GOTO    _L146    ; 015E, 2946

.org 0x15F 
_L15F:
	MOVLW   $a       ; 015F, 300A
	MOVWF   $57      ; 0160, 00D7
	MOVF    $6a,$0   ; 0161, 086A
	CALL    _L21A    ; 0162, 221A
	BCF     $a,$3    ; 0163, 118A
	MOVWF   $65      ; 0164, 00E5
	MOVLW   $a       ; 0165, 300A
	SUBWF   $6a,$0   ; 0166, 026A
	BTFSC   $3,$0    ; 0167, 1803
	GOTO    _L1D5    ; 0168, 29D5
	MOVF    $6a,$1   ; 0169, 08EA
	BTFSS   $3,$2    ; 016A, 1D03
	GOTO    _L198    ; 016B, 2998
	MOVLW   $c       ; 016C, 300C
	SUBWF   $5f,$0   ; 016D, 025F
	MOVLW   $e5      ; 016E, 30E5
	BTFSC   $3,$2    ; 016F, 1903
	SUBWF   $5e,$0   ; 0170, 025E
	BTFSS   $3,$0    ; 0171, 1C03
	GOTO    _L1D5    ; 0172, 29D5
	MOVF    $5f,$0   ; 0173, 085F
	MOVWF   $67      ; 0174, 00E7
	MOVF    $5e,$0   ; 0175, 085E
	MOVWF   $66      ; 0176, 00E6
	MOVLW   $1c      ; 0177, 301C
	ADDWF   $66,$1   ; 0178, 07E6
	BTFSC   $3,$0    ; 0179, 1803
	INCF    $67,$1   ; 017A, 0AE7
	MOVLW   $f3      ; 017B, 30F3
	ADDWF   $67,$1   ; 017C, 07E7
	MOVLW   $a       ; 017D, 300A
	MOVWF   $57      ; 017E, 00D7
	CLRF    $58      ; 017F, 01D8
	MOVF    $67,$0   ; 0180, 0867
	MOVWF   $5a      ; 0181, 00DA
	MOVF    $66,$0   ; 0182, 0866
	MOVWF   $59      ; 0183, 00D9
	CALL    _L1D7    ; 0184, 21D7
	BCF     $a,$3    ; 0185, 118A
	MOVF    $58,$0   ; 0186, 0858
	MOVWF   $67      ; 0187, 00E7
	MOVF    $57,$0   ; 0188, 0857
	MOVWF   $66      ; 0189, 00E6
	MOVLW   $aa      ; 018A, 30AA
	MOVWF   $57      ; 018B, 00D7
	CLRF    $58      ; 018C, 01D8
	MOVF    $67,$0   ; 018D, 0867
	MOVWF   $5a      ; 018E, 00DA
	MOVF    $66,$0   ; 018F, 0866
	MOVWF   $59      ; 0190, 00D9
	CALL    _L1F0    ; 0191, 21F0
	BCF     $a,$3    ; 0192, 118A
	MOVF    $58,$0   ; 0193, 0858
	MOVWF   $67      ; 0194, 00E7
	MOVF    $57,$0   ; 0195, 0857
	MOVWF   $66      ; 0196, 00E6
	GOTO    _L1D4    ; 0197, 29D4

.org 0x198 
_L198:
	CALL    _L7ED    ; 0198, 27ED
	BSF     $a,$3    ; 0199, 158A
	CALL    _L800    ; 019A, 2000
	BCF     $a,$3    ; 019B, 118A
	MOVWF   $60      ; 019C, 00E0
	BCF     $3,$0    ; 019D, 1003
	RLF     $6a,$0   ; 019E, 0D6A
	ADDLW   $1       ; 019F, 3E01
	MOVWF   $4       ; 01A0, 0084
	BSF     $a,$3    ; 01A1, 158A
	CALL    _L800    ; 01A2, 2000
	BCF     $a,$3    ; 01A3, 118A
	MOVWF   $61      ; 01A4, 00E1
	MOVF    $60,$0   ; 01A5, 0860
	SUBWF   $61,$0   ; 01A6, 0261
	MOVWF   $64      ; 01A7, 00E4
	MOVF    $5f,$0   ; 01A8, 085F
	MOVWF   $69      ; 01A9, 00E9
	MOVF    $5e,$0   ; 01AA, 085E
	MOVWF   $68      ; 01AB, 00E8
	CALL    _L7ED    ; 01AC, 27ED
	BSF     $a,$3    ; 01AD, 158A
	CALL    _L800    ; 01AE, 2000
	BCF     $a,$3    ; 01AF, 118A
	MOVWF   $60      ; 01B0, 00E0
	BSF     $a,$3    ; 01B1, 158A
	CALL    _L800    ; 01B2, 2000
	BCF     $a,$3    ; 01B3, 118A
	MOVWF   $61      ; 01B4, 00E1
	MOVF    $60,$0   ; 01B5, 0860
	SUBWF   $68,$1   ; 01B6, 02E8
	MOVF    $61,$0   ; 01B7, 0861
	BTFSS   $3,$0    ; 01B8, 1C03
	DECF    $69,$1   ; 01B9, 03E9
	SUBWF   $69,$1   ; 01BA, 02E9
	MOVLW   $a       ; 01BB, 300A
	MOVWF   $57      ; 01BC, 00D7
	CLRF    $58      ; 01BD, 01D8
	MOVF    $69,$0   ; 01BE, 0869
	MOVWF   $5a      ; 01BF, 00DA
	MOVF    $68,$0   ; 01C0, 0868
	MOVWF   $59      ; 01C1, 00D9
	CALL    _L1D7    ; 01C2, 21D7
	BCF     $a,$3    ; 01C3, 118A
	MOVF    $58,$0   ; 01C4, 0858
	MOVWF   $69      ; 01C5, 00E9
	MOVF    $57,$0   ; 01C6, 0857
	MOVWF   $68      ; 01C7, 00E8
	MOVF    $64,$0   ; 01C8, 0864
	MOVWF   $57      ; 01C9, 00D7
	CLRF    $58      ; 01CA, 01D8
	MOVF    $69,$0   ; 01CB, 0869
	MOVWF   $5a      ; 01CC, 00DA
	MOVF    $68,$0   ; 01CD, 0868
	MOVWF   $59      ; 01CE, 00D9
	CALL    _L1F0    ; 01CF, 21F0
	MOVF    $58,$0   ; 01D0, 0858
	MOVWF   $69      ; 01D1, 00E9
	MOVF    $57,$0   ; 01D2, 0857
	MOVWF   $68      ; 01D3, 00E8

.org 0x1D4 
_L1D4:
	ADDWF   $65,$1   ; 01D4, 07E5

.org 0x1D5 
_L1D5:
	MOVF    $65,$0   ; 01D5, 0865
	RET              ; 01D6, 0008

.org 0x1D7 
_L1D7:
	CLRF    $5b      ; 01D7, 01DB
	CLRF    $5c      ; 01D8, 01DC

.org 0x1D9 
_L1D9:
	BTFSS   $57,$0   ; 01D9, 1C57
	GOTO    _L1E1    ; 01DA, 29E1
	MOVF    $59,$0   ; 01DB, 0859
	ADDWF   $5b,$1   ; 01DC, 07DB
	BTFSC   $3,$0    ; 01DD, 1803
	INCF    $5c,$1   ; 01DE, 0ADC
	MOVF    $5a,$0   ; 01DF, 085A
	ADDWF   $5c,$1   ; 01E0, 07DC

.org 0x1E1 
_L1E1:
	BCF     $3,$0    ; 01E1, 1003
	RLF     $59,$1   ; 01E2, 0DD9
	RLF     $5a,$1   ; 01E3, 0DDA
	BCF     $3,$0    ; 01E4, 1003
	RRF     $58,$1   ; 01E5, 0CD8
	RRF     $57,$1   ; 01E6, 0CD7
	MOVF    $58,$0   ; 01E7, 0858
	IORWF   $57,$0   ; 01E8, 0457
	BTFSS   $3,$2    ; 01E9, 1D03
	GOTO    _L1D9    ; 01EA, 29D9
	MOVF    $5c,$0   ; 01EB, 085C
	MOVWF   $58      ; 01EC, 00D8
	MOVF    $5b,$0   ; 01ED, 085B
	MOVWF   $57      ; 01EE, 00D7
	RET              ; 01EF, 0008

.org 0x1F0 
_L1F0:
	CLRF    $5c      ; 01F0, 01DC
	CLRF    $5d      ; 01F1, 01DD
	MOVF    $58,$0   ; 01F2, 0858
	IORWF   $57,$0   ; 01F3, 0457
	BTFSC   $3,$2    ; 01F4, 1903
	GOTO    _L215    ; 01F5, 2A15
	CLRF    $5b      ; 01F6, 01DB

.org 0x1F7 
_L1F7:
	INCF    $5b,$1   ; 01F7, 0ADB
	BTFSC   $58,$7   ; 01F8, 1BD8
	GOTO    _L1FE    ; 01F9, 29FE
	BCF     $3,$0    ; 01FA, 1003
	RLF     $57,$1   ; 01FB, 0DD7
	RLF     $58,$1   ; 01FC, 0DD8
	GOTO    _L1F7    ; 01FD, 29F7

.org 0x1FE 
_L1FE:
	BCF     $3,$0    ; 01FE, 1003
	RLF     $5c,$1   ; 01FF, 0DDC
	RLF     $5d,$1   ; 0200, 0DDD
	MOVF    $58,$0   ; 0201, 0858
	SUBWF   $5a,$0   ; 0202, 025A
	BTFSS   $3,$2    ; 0203, 1D03
	GOTO    _L207    ; 0204, 2A07
	MOVF    $57,$0   ; 0205, 0857
	SUBWF   $59,$0   ; 0206, 0259

.org 0x207 
_L207:
	BTFSS   $3,$0    ; 0207, 1C03
	GOTO    _L211    ; 0208, 2A11
	MOVF    $57,$0   ; 0209, 0857
	SUBWF   $59,$1   ; 020A, 02D9
	MOVF    $58,$0   ; 020B, 0858
	BTFSS   $3,$0    ; 020C, 1C03
	DECF    $5a,$1   ; 020D, 03DA
	SUBWF   $5a,$1   ; 020E, 02DA
	BSF     $5c,$0   ; 020F, 145C
	BCF     $3,$0    ; 0210, 1003

.org 0x211 
_L211:
	RRF     $58,$1   ; 0211, 0CD8
	RRF     $57,$1   ; 0212, 0CD7
	DECFSZ  $5b,$1   ; 0213, 0BDB
	GOTO    _L1FE    ; 0214, 29FE

.org 0x215 
_L215:
	MOVF    $5d,$0   ; 0215, 085D
	MOVWF   $58      ; 0216, 00D8
	MOVF    $5c,$0   ; 0217, 085C
	MOVWF   $57      ; 0218, 00D7
	RET              ; 0219, 0008

.org 0x21A 
_L21A:
	MOVWF   $59      ; 021A, 00D9
	CLRF    $58      ; 021B, 01D8

.org 0x21C 
_L21C:
	MOVF    $57,$0   ; 021C, 0857
	BTFSC   $59,$0   ; 021D, 1859
	ADDWF   $58,$1   ; 021E, 07D8
	BCF     $3,$0    ; 021F, 1003
	RLF     $57,$1   ; 0220, 0DD7
	BCF     $3,$0    ; 0221, 1003
	RRF     $59,$1   ; 0222, 0CD9
	MOVF    $59,$1   ; 0223, 08D9
	BTFSS   $3,$2    ; 0224, 1D03
	GOTO    _L21C    ; 0225, 2A1C
	MOVF    $58,$0   ; 0226, 0858
	RET              ; 0227, 0008

.org 0x228 
_L228:
	MOVF    $64,$0   ; 0228, 0864
	MOVWF   $57      ; 0229, 00D7
	MOVF    $65,$0   ; 022A, 0865
	MOVWF   $58      ; 022B, 00D8
	MOVLW   $4b      ; 022C, 304B
	CLRF    $59      ; 022D, 01D9
	CLRF    $5a      ; 022E, 01DA
	CLRF    $5e      ; 022F, 01DE
	MOVWF   $5d      ; 0230, 00DD
	CLRF    $5c      ; 0231, 01DC
	CLRF    $5b      ; 0232, 01DB
	CALL    _L31E    ; 0233, 231E
	MOVF    $58,$0   ; 0234, 0858
	MOVWF   $65      ; 0235, 00E5
	MOVF    $57,$0   ; 0236, 0857
	MOVWF   $64      ; 0237, 00E4
	RET              ; 0238, 0008

.org 0x239 
_L239:
	MOVLW   $2       ; 0239, 3002
	SUBWF   $47,$0   ; 023A, 0247
	BTFSS   $3,$0    ; 023B, 1C03
	GOTO    _L270    ; 023C, 2A70
	MOVF    $47,$0   ; 023D, 0847
	CALL    _L7D8    ; 023E, 27D8
	BCF     $a,$3    ; 023F, 118A
	BTFSS   $3,$2    ; 0240, 1D03
	GOTO    _L244    ; 0241, 2A44
	MOVF    $2b,$0   ; 0242, 082B
	SUBWF   $65,$0   ; 0243, 0265

.org 0x244 
_L244:
	BTFSC   $3,$0    ; 0244, 1803
	GOTO    _L270    ; 0245, 2A70
	BCF     $3,$5    ; 0246, 1283
	BCF     $3,$6    ; 0247, 1303
	BTFSS   $41,$5   ; 0248, 1EC1
	GOTO    _L270    ; 0249, 2A70
	MOVLW   $4       ; 024A, 3004
	CLRF    $57      ; 024B, 01D7
	CALL    _L29D    ; 024C, 229D
	BCF     $a,$3    ; 024D, 118A
	CALL    _L7F2    ; 024E, 27F2
	BCF     $a,$3    ; 024F, 118A
	MOVLW   $e       ; 0250, 300E
	SUBWF   $6b,$0   ; 0251, 026B
	MOVLW   $10      ; 0252, 3010
	BTFSC   $3,$2    ; 0253, 1903
	SUBWF   $6a,$0   ; 0254, 026A
	BTFSC   $3,$0    ; 0255, 1803
	GOTO    _L266    ; 0256, 2A66
	MOVLW   $4       ; 0257, 3004
	CLRF    $57      ; 0258, 01D7
	CALL    _L29D    ; 0259, 229D
	BCF     $a,$3    ; 025A, 118A
	CALL    _L7F2    ; 025B, 27F2
	BCF     $a,$3    ; 025C, 118A
	MOVLW   $e       ; 025D, 300E
	SUBWF   $6b,$0   ; 025E, 026B
	MOVLW   $10      ; 025F, 3010
	BTFSC   $3,$2    ; 0260, 1903
	SUBWF   $6a,$0   ; 0261, 026A
	BTFSC   $3,$0    ; 0262, 1803
	GOTO    _L266    ; 0263, 2A66
	CALL    _L304    ; 0264, 2304
	BCF     $a,$3    ; 0265, 118A

.org 0x266 
_L266:
	MOVLW   $a       ; 0266, 300A
	SUBWF   $47,$0   ; 0267, 0247
	BTFSC   $3,$0    ; 0268, 1803
	BTFSS   $43,$0   ; 0269, 1C43
	GOTO    _L270    ; 026A, 2A70
	MOVLW   $4       ; 026B, 3004
	BCF     $43,$0   ; 026C, 1043
	CLRF    $57      ; 026D, 01D7
	CALL    _L29D    ; 026E, 229D
	BCF     $a,$3    ; 026F, 118A

.org 0x270 
_L270:
	MOVLW   $2       ; 0270, 3002
	BCF     $3,$5    ; 0271, 1283
	BCF     $3,$6    ; 0272, 1303
	SUBWF   $47,$0   ; 0273, 0247
	BTFSS   $3,$0    ; 0274, 1C03
	RET              ; 0275, 0008
	MOVF    $47,$0   ; 0276, 0847
	CALL    _L7D8    ; 0277, 27D8
	BCF     $a,$3    ; 0278, 118A
	BTFSS   $3,$2    ; 0279, 1D03
	GOTO    _L27D    ; 027A, 2A7D
	MOVF    $2c,$0   ; 027B, 082C
	SUBWF   $65,$0   ; 027C, 0265

.org 0x27D 
_L27D:
	BTFSC   $3,$0    ; 027D, 1803
	RET              ; 027E, 0008
	BCF     $3,$5    ; 027F, 1283
	BCF     $3,$6    ; 0280, 1303
	BTFSS   $41,$6   ; 0281, 1F41
	GOTO    _L294    ; 0282, 2A94
	MOVLW   $9       ; 0283, 3009
	CLRF    $57      ; 0284, 01D7
	CALL    _L29D    ; 0285, 229D
	BCF     $a,$3    ; 0286, 118A
	MOVF    $58,$0   ; 0287, 0858
	MOVWF   $69      ; 0288, 00E9
	MOVF    $57,$0   ; 0289, 0857
	MOVWF   $68      ; 028A, 00E8
	MOVLW   $e       ; 028B, 300E
	SUBWF   $69,$0   ; 028C, 0269
	MOVLW   $10      ; 028D, 3010
	BTFSC   $3,$2    ; 028E, 1903
	SUBWF   $68,$0   ; 028F, 0268
	BTFSC   $3,$0    ; 0290, 1803
	GOTO    _L294    ; 0291, 2A94
	CALL    _L304    ; 0292, 2304
	BCF     $a,$3    ; 0293, 118A

.org 0x294 
_L294:
	MOVLW   $a       ; 0294, 300A
	SUBWF   $47,$0   ; 0295, 0247
	BTFSC   $3,$0    ; 0296, 1803
	BTFSS   $43,$0   ; 0297, 1C43
	RET              ; 0298, 0008
	MOVLW   $9       ; 0299, 3009
	BCF     $43,$0   ; 029A, 1043
	CLRF    $57      ; 029B, 01D7
	GOTO    _L29D    ; 029C, 2A9D

.org 0x29D 
_L29D:
	MOVWF   $5b      ; 029D, 00DB
	MOVLW   $10      ; 029E, 3010
	CLRF    $5f      ; 029F, 01DF
	MOVWF   $60      ; 02A0, 00E0
	MOVLW   $e0      ; 02A1, 30E0
	CLRF    $61      ; 02A2, 01E1
	CLRF    $62      ; 02A3, 01E2
	CLRF    $5c      ; 02A4, 01DC
	CLRF    $5d      ; 02A5, 01DD
	CLRF    $5e      ; 02A6, 01DE
	ANDWF   $19,$1   ; 02A7, 0599
	MOVF    $5b,$0   ; 02A8, 085B
	IORWF   $19,$1   ; 02A9, 0499

.org 0x2AA 
_L2AA:
	BSF     $18,$3   ; 02AA, 1598

.org 0x2AB 
_L2AB:
	BTFSC   $18,$3   ; 02AB, 1998
	GOTO    _L2AB    ; 02AC, 2AAB
	MOVF    $17,$0   ; 02AD, 0817
	MOVWF   $63      ; 02AE, 00E3
	MOVLW   $f0      ; 02AF, 30F0
	CLRF    $64      ; 02B0, 01E4
	SWAPF   $63,$1   ; 02B1, 0EE3
	SWAPF   $64,$1   ; 02B2, 0EE4
	ANDWF   $64,$1   ; 02B3, 05E4
	MOVF    $63,$0   ; 02B4, 0863
	ANDLW   $f       ; 02B5, 390F
	IORWF   $64,$1   ; 02B6, 04E4
	MOVLW   $f0      ; 02B7, 30F0
	ANDWF   $63,$1   ; 02B8, 05E3
	SWAPF   $18,$0   ; 02B9, 0E18
	ANDLW   $f       ; 02BA, 390F
	IORWF   $63,$1   ; 02BB, 04E3
	MOVF    $60,$0   ; 02BC, 0860
	SUBWF   $64,$0   ; 02BD, 0264
	BTFSS   $3,$2    ; 02BE, 1D03
	GOTO    _L2C2    ; 02BF, 2AC2
	MOVF    $5f,$0   ; 02C0, 085F
	SUBWF   $63,$0   ; 02C1, 0263

.org 0x2C2 
_L2C2:
	BTFSC   $3,$0    ; 02C2, 1803
	GOTO    _L2C8    ; 02C3, 2AC8
	MOVF    $64,$0   ; 02C4, 0864
	MOVWF   $60      ; 02C5, 00E0
	MOVF    $63,$0   ; 02C6, 0863
	MOVWF   $5f      ; 02C7, 00DF

.org 0x2C8 
_L2C8:
	MOVF    $62,$0   ; 02C8, 0862
	SUBWF   $64,$0   ; 02C9, 0264
	BTFSS   $3,$2    ; 02CA, 1D03
	GOTO    _L2CE    ; 02CB, 2ACE
	MOVF    $61,$0   ; 02CC, 0861
	SUBWF   $63,$0   ; 02CD, 0263

.org 0x2CE 
_L2CE:
	BTFSS   $3,$0    ; 02CE, 1C03
	GOTO    _L2D4    ; 02CF, 2AD4
	MOVF    $64,$0   ; 02D0, 0864
	MOVWF   $62      ; 02D1, 00E2
	MOVF    $63,$0   ; 02D2, 0863
	MOVWF   $61      ; 02D3, 00E1

.org 0x2D4 
_L2D4:
	MOVF    $63,$0   ; 02D4, 0863
	ADDWF   $5c,$1   ; 02D5, 07DC
	BTFSC   $3,$0    ; 02D6, 1803
	INCF    $5d,$1   ; 02D7, 0ADD
	MOVF    $64,$0   ; 02D8, 0864
	ADDWF   $5d,$1   ; 02D9, 07DD
	MOVF    $57,$0   ; 02DA, 0857
	BTFSC   $3,$2    ; 02DB, 1903
	GOTO    _L2E2    ; 02DC, 2AE2
	MOVLW   $4       ; 02DD, 3004
	INCF    $5e,$1   ; 02DE, 0ADE
	SUBWF   $5e,$0   ; 02DF, 025E
	BTFSS   $3,$0    ; 02E0, 1C03
	GOTO    _L2AA    ; 02E1, 2AAA

.org 0x2E2 
_L2E2:
	MOVF    $57,$0   ; 02E2, 0857
	BTFSC   $3,$2    ; 02E3, 1903
	GOTO    _L2FF    ; 02E4, 2AFF
	MOVF    $61,$0   ; 02E5, 0861
	ADDWF   $5f,$0   ; 02E6, 075F
	MOVWF   $59      ; 02E7, 00D9
	MOVF    $62,$0   ; 02E8, 0862
	BTFSC   $3,$0    ; 02E9, 1803
	INCF    $62,$0   ; 02EA, 0A62
	ADDWF   $60,$0   ; 02EB, 0760
	MOVWF   $5a      ; 02EC, 00DA
	COMF    $59,$1   ; 02ED, 09D9
	COMF    $5a,$1   ; 02EE, 09DA
	INCF    $59,$1   ; 02EF, 0AD9
	BTFSC   $3,$2    ; 02F0, 1903
	INCF    $5a,$1   ; 02F1, 0ADA
	MOVF    $59,$0   ; 02F2, 0859
	MOVWF   $63      ; 02F3, 00E3
	MOVF    $5a,$0   ; 02F4, 085A
	MOVWF   $64      ; 02F5, 00E4
	MOVF    $5c,$0   ; 02F6, 085C
	ADDWF   $63,$1   ; 02F7, 07E3
	BTFSC   $3,$0    ; 02F8, 1803
	INCF    $64,$1   ; 02F9, 0AE4
	MOVF    $5d,$0   ; 02FA, 085D
	ADDWF   $64,$1   ; 02FB, 07E4
	BCF     $3,$0    ; 02FC, 1003
	RRF     $64,$1   ; 02FD, 0CE4
	RRF     $63,$1   ; 02FE, 0CE3

.org 0x2FF 
_L2FF:
	MOVF    $64,$0   ; 02FF, 0864
	MOVWF   $58      ; 0300, 00D8
	MOVF    $63,$0   ; 0301, 0863
	MOVWF   $57      ; 0302, 00D7
	RET              ; 0303, 0008

.org 0x304 
_L304:
	BCF     $3,$5    ; 0304, 1283
	BCF     $41,$2   ; 0305, 1141
	CALL    _L316    ; 0306, 2316
	BCF     $a,$3    ; 0307, 118A
	MOVLW   $55      ; 0308, 3055
	BSF     $3,$5    ; 0309, 1683
	MOVWF   $28      ; 030A, 00A8
	MOVLW   $aa      ; 030B, 30AA
	MOVWF   $29      ; 030C, 00A9
	BCF     $3,$5    ; 030D, 1283
	MOVLW   $c8      ; 030E, 30C8
	CLRF    $3f      ; 030F, 01BF
	MOVWF   $57      ; 0310, 00D7
	MOVLW   $a       ; 0311, 300A
	CLRF    $58      ; 0312, 01D8
	CALL    _L53D    ; 0313, 253D
	BCF     $41,$1   ; 0314, 10C1
	RET              ; 0315, 0008

.org 0x316 
_L316:
	BCF     $3,$5    ; 0316, 1283
	BSF     $6,$4    ; 0317, 1606
	BSF     $6,$1    ; 0318, 1486
	CLRF    $45      ; 0319, 01C5
	CLRF    $46      ; 031A, 01C6
	BCF     $41,$5   ; 031B, 12C1
	BCF     $41,$6   ; 031C, 1341
	RET              ; 031D, 0008

.org 0x31E 
_L31E:
	CLRF    $5f      ; 031E, 01DF
	CLRF    $60      ; 031F, 01E0
	CLRF    $61      ; 0320, 01E1
	CLRF    $62      ; 0321, 01E2
	MOVF    $5a,$0   ; 0322, 085A
	IORWF   $59,$0   ; 0323, 0459
	IORWF   $58,$0   ; 0324, 0458
	IORWF   $57,$0   ; 0325, 0457
	BTFSC   $3,$2    ; 0326, 1903
	GOTO    _L35D    ; 0327, 2B5D
	CLRF    $63      ; 0328, 01E3

.org 0x329 
_L329:
	INCF    $63,$1   ; 0329, 0AE3
	BTFSC   $5a,$7   ; 032A, 1BDA
	GOTO    _L332    ; 032B, 2B32
	BCF     $3,$0    ; 032C, 1003
	RLF     $57,$1   ; 032D, 0DD7
	RLF     $58,$1   ; 032E, 0DD8
	RLF     $59,$1   ; 032F, 0DD9
	RLF     $5a,$1   ; 0330, 0DDA
	GOTO    _L329    ; 0331, 2B29

.org 0x332 
_L332:
	BCF     $3,$0    ; 0332, 1003
	RLF     $5f,$1   ; 0333, 0DDF
	RLF     $60,$1   ; 0334, 0DE0
	RLF     $61,$1   ; 0335, 0DE1
	RLF     $62,$1   ; 0336, 0DE2
	MOVF    $5a,$0   ; 0337, 085A
	SUBWF   $5e,$0   ; 0338, 025E
	BTFSS   $3,$2    ; 0339, 1D03
	GOTO    _L345    ; 033A, 2B45
	MOVF    $59,$0   ; 033B, 0859
	SUBWF   $5d,$0   ; 033C, 025D
	BTFSS   $3,$2    ; 033D, 1D03
	GOTO    _L345    ; 033E, 2B45
	MOVF    $58,$0   ; 033F, 0858
	SUBWF   $5c,$0   ; 0340, 025C
	BTFSS   $3,$2    ; 0341, 1D03
	GOTO    _L345    ; 0342, 2B45
	MOVF    $57,$0   ; 0343, 0857
	SUBWF   $5b,$0   ; 0344, 025B

.org 0x345 
_L345:
	BTFSS   $3,$0    ; 0345, 1C03
	GOTO    _L357    ; 0346, 2B57
	MOVF    $57,$0   ; 0347, 0857
	SUBWF   $5b,$1   ; 0348, 02DB
	MOVF    $58,$0   ; 0349, 0858
	BTFSS   $3,$0    ; 034A, 1C03
	INCFSZ  $58,$0   ; 034B, 0F58
	SUBWF   $5c,$1   ; 034C, 02DC
	MOVF    $59,$0   ; 034D, 0859
	BTFSS   $3,$0    ; 034E, 1C03
	INCFSZ  $59,$0   ; 034F, 0F59
	SUBWF   $5d,$1   ; 0350, 02DD
	MOVF    $5a,$0   ; 0351, 085A
	BTFSS   $3,$0    ; 0352, 1C03
	INCFSZ  $5a,$0   ; 0353, 0F5A
	SUBWF   $5e,$1   ; 0354, 02DE
	BSF     $5f,$0   ; 0355, 145F
	BCF     $3,$0    ; 0356, 1003

.org 0x357 
_L357:
	RRF     $5a,$1   ; 0357, 0CDA
	RRF     $59,$1   ; 0358, 0CD9
	RRF     $58,$1   ; 0359, 0CD8
	RRF     $57,$1   ; 035A, 0CD7
	DECFSZ  $63,$1   ; 035B, 0BE3
	GOTO    _L332    ; 035C, 2B32

.org 0x35D 
_L35D:
	MOVF    $62,$0   ; 035D, 0862
	MOVWF   $5a      ; 035E, 00DA
	MOVF    $61,$0   ; 035F, 0861
	MOVWF   $59      ; 0360, 00D9
	MOVF    $60,$0   ; 0361, 0860
	MOVWF   $58      ; 0362, 00D8
	MOVF    $5f,$0   ; 0363, 085F
	MOVWF   $57      ; 0364, 00D7
	RET              ; 0365, 0008

.org 0x366 
_L366:
	CALL    _L785    ; 0366, 2785
	BCF     $a,$3    ; 0367, 118A
	GOTO    _L3A2    ; 0368, 2BA2

.org 0x369 
_L369:
	MOVLW   $2c      ; 0369, 302C
	MOVWF   $57      ; 036A, 00D7
	MOVLW   $1       ; 036B, 3001
	MOVWF   $58      ; 036C, 00D8
	CALL    _L53D    ; 036D, 253D
	BCF     $a,$3    ; 036E, 118A
	CLRF    $50      ; 036F, 01D0
	INCF    $50,$1   ; 0370, 0AD0
	GOTO    _L39F    ; 0371, 2B9F

.org 0x372 
_L372:
	BTFSS   $44,$7   ; 0372, 1FC4
	GOTO    _L37F    ; 0373, 2B7F
	BCF     $44,$7   ; 0374, 13C4
	CALL    _L490    ; 0375, 2490
	BSF     $a,$3    ; 0376, 158A
	CALL    _LB33    ; 0377, 2333
	BCF     $a,$3    ; 0378, 118A
	CALL    _L3B3    ; 0379, 23B3
	BSF     $a,$3    ; 037A, 158A
	CALL    _LA8F    ; 037B, 228F
	BCF     $a,$3    ; 037C, 118A
	CALL    _L13     ; 037D, 2013
	BCF     $a,$3    ; 037E, 118A

.org 0x37F 
_L37F:
	CALL    _L7AB    ; 037F, 27AB
	BCF     $a,$3    ; 0380, 118A
	CALL    _L239    ; 0381, 2239
	BCF     $a,$3    ; 0382, 118A
	BCF     $3,$5    ; 0383, 1283
	BCF     $3,$6    ; 0384, 1303
	MOVF    $2e,$0   ; 0385, 082E
	IORWF   $2d,$0   ; 0386, 042D
	BTFSS   $3,$2    ; 0387, 1D03
	GOTO    _L38F    ; 0388, 2B8F
	BTFSS   $42,$0   ; 0389, 1C42
	GOTO    _L393    ; 038A, 2B93
	MOVF    $3d,$0   ; 038B, 083D
	XORLW   $3       ; 038C, 3A03
	BTFSC   $3,$2    ; 038D, 1903
	GOTO    _L393    ; 038E, 2B93

.org 0x38F 
_L38F:
	MOVLW   $c8      ; 038F, 30C8
	BSF     $3,$5    ; 0390, 1683
	MOVWF   $36      ; 0391, 00B6
	CLRF    $37      ; 0392, 01B7

.org 0x393 
_L393:
	BSF     $3,$5    ; 0393, 1683
	MOVF    $37,$0   ; 0394, 0837
	IORWF   $36,$0   ; 0395, 0436
	BTFSS   $3,$2    ; 0396, 1D03
	GOTO    _L39F    ; 0397, 2B9F
	MOVLW   $2       ; 0398, 3002
	BCF     $3,$5    ; 0399, 1283
	MOVWF   $50      ; 039A, 00D0
	GOTO    _L39F    ; 039B, 2B9F

.org 0x39C 
_L39C:
	BSF     $a,$3    ; 039C, 158A
	CALL    _LBDA    ; 039D, 23DA
	BCF     $a,$3    ; 039E, 118A

.org 0x39F 
_L39F:
	BCF     $3,$5    ; 039F, 1283
	BTFSC   $44,$5   ; 03A0, 1AC4
	GOTO    _L3AE    ; 03A1, 2BAE

.org 0x3A2 
_L3A2:
	MOVF    $50,$0   ; 03A2, 0850
	XORLW   $0       ; 03A3, 3A00
	BTFSC   $3,$2    ; 03A4, 1903
	GOTO    _L369    ; 03A5, 2B69
	XORLW   $1       ; 03A6, 3A01
	BTFSC   $3,$2    ; 03A7, 1903
	GOTO    _L372    ; 03A8, 2B72
	XORLW   $3       ; 03A9, 3A03
	BTFSC   $3,$2    ; 03AA, 1903
	GOTO    _L39C    ; 03AB, 2B9C
	GOTO    _L39F    ; 03AC, 2B9F
	GOTO    _L39F    ; 03AD, 2B9F

.org 0x3AE 
_L3AE:
	CLRWDT           ; 03AE, 0064
	BCF     $3,$5    ; 03AF, 1283
	BCF     $3,$6    ; 03B0, 1303
	BCF     $44,$5   ; 03B1, 12C4
	GOTO    _L3A2    ; 03B2, 2BA2

.org 0x3B3 
_L3B3:
	CALL    _L750    ; 03B3, 2750
	BCF     $a,$3    ; 03B4, 118A
	MOVWF   $68      ; 03B5, 00E8
	XORWF   $49,$0   ; 03B6, 0649
	BTFSC   $3,$2    ; 03B7, 1903
	GOTO    _L414    ; 03B8, 2C14
	MOVLW   $3       ; 03B9, 3003
	INCF    $56,$1   ; 03BA, 0AD6
	SUBWF   $56,$0   ; 03BB, 0256
	BTFSS   $3,$0    ; 03BC, 1C03
	RET              ; 03BD, 0008
	DECF    $49,$0   ; 03BE, 0349
	BTFSC   $3,$2    ; 03BF, 1903
	GOTO    _L3C6    ; 03C0, 2BC6
	DECFSZ  $68,$0   ; 03C1, 0B68
	GOTO    _L3C6    ; 03C2, 2BC6
	BCF     $43,$3   ; 03C3, 11C3
	BSF     $43,$1   ; 03C4, 14C3
	GOTO    _L3D0    ; 03C5, 2BD0

.org 0x3C6 
_L3C6:
	MOVF    $49,$0   ; 03C6, 0849
	XORLW   $2       ; 03C7, 3A02
	BTFSC   $3,$2    ; 03C8, 1903
	GOTO    _L3D2    ; 03C9, 2BD2
	MOVF    $68,$0   ; 03CA, 0868
	XORLW   $2       ; 03CB, 3A02
	BTFSS   $3,$2    ; 03CC, 1D03
	GOTO    _L3D2    ; 03CD, 2BD2
	BSF     $43,$3   ; 03CE, 15C3
	BCF     $43,$1   ; 03CF, 10C3

.org 0x3D0 
_L3D0:
	BCF     $43,$2   ; 03D0, 1143
	GOTO    _L3DD    ; 03D1, 2BDD

.org 0x3D2 
_L3D2:
	MOVF    $49,$0   ; 03D2, 0849
	XORLW   $3       ; 03D3, 3A03
	BTFSC   $3,$2    ; 03D4, 1903
	GOTO    _L3DD    ; 03D5, 2BDD
	MOVF    $68,$0   ; 03D6, 0868
	XORLW   $3       ; 03D7, 3A03
	BTFSS   $3,$2    ; 03D8, 1D03
	GOTO    _L3DD    ; 03D9, 2BDD
	BCF     $43,$3   ; 03DA, 11C3
	BCF     $43,$1   ; 03DB, 10C3
	BSF     $43,$2   ; 03DC, 1543

.org 0x3DD 
_L3DD:
	CLRF    $56      ; 03DD, 01D6
	MOVF    $68,$0   ; 03DE, 0868
	MOVWF   $49      ; 03DF, 00C9
	MOVF    $4f,$0   ; 03E0, 084F
	XORLW   $d       ; 03E1, 3A0D
	BTFSS   $3,$2    ; 03E2, 1D03
	GOTO    _L3E8    ; 03E3, 2BE8
	MOVLW   $2       ; 03E4, 3002
	SUBWF   $74,$0   ; 03E5, 0274
	BTFSS   $3,$0    ; 03E6, 1C03
	RET              ; 03E7, 0008

.org 0x3E8 
_L3E8:
	MOVF    $4f,$0   ; 03E8, 084F
	XORLW   $e       ; 03E9, 3A0E
	BTFSS   $3,$2    ; 03EA, 1D03
	GOTO    _L3F0    ; 03EB, 2BF0
	MOVLW   $2       ; 03EC, 3002
	SUBWF   $74,$0   ; 03ED, 0274
	BTFSS   $3,$0    ; 03EE, 1C03
	RET              ; 03EF, 0008

.org 0x3F0 
_L3F0:
	DECFSZ  $4f,$0   ; 03F0, 0B4F
	GOTO    _L3F3    ; 03F1, 2BF3
	RET              ; 03F2, 0008

.org 0x3F3 
_L3F3:
	MOVF    $4f,$0   ; 03F3, 084F
	XORLW   $3       ; 03F4, 3A03
	BTFSC   $3,$2    ; 03F5, 1903
	RET              ; 03F6, 0008
	BTFSC   $43,$3   ; 03F7, 19C3
	BTFSC   $43,$4   ; 03F8, 1A43
	GOTO    _L401    ; 03F9, 2C01
	MOVLW   $64      ; 03FA, 3064
	BSF     $43,$4   ; 03FB, 1643
	MOVWF   $57      ; 03FC, 00D7
	MOVLW   $d       ; 03FD, 300D
	CLRF    $58      ; 03FE, 01D8
	CALL    _L53D    ; 03FF, 253D
	BCF     $a,$3    ; 0400, 118A

.org 0x401 
_L401:
	BTFSC   $43,$2   ; 0401, 1943
	BTFSC   $43,$4   ; 0402, 1A43
	GOTO    _L40B    ; 0403, 2C0B
	MOVLW   $64      ; 0404, 3064
	BSF     $43,$4   ; 0405, 1643
	MOVWF   $57      ; 0406, 00D7
	MOVLW   $d       ; 0407, 300D
	CLRF    $58      ; 0408, 01D8
	CALL    _L53D    ; 0409, 253D
	BCF     $a,$3    ; 040A, 118A

.org 0x40B 
_L40B:
	BTFSC   $43,$1   ; 040B, 18C3
	BTFSS   $43,$4   ; 040C, 1E43
	RET              ; 040D, 0008
	MOVLW   $64      ; 040E, 3064
	BCF     $43,$4   ; 040F, 1243
	MOVWF   $57      ; 0410, 00D7
	MOVLW   $e       ; 0411, 300E
	CLRF    $58      ; 0412, 01D8
	GOTO    _L53D    ; 0413, 2D3D

.org 0x414 
_L414:
	CLRF    $56      ; 0414, 01D6
	RET              ; 0415, 0008

.org 0x416 
_L416:
	BCF     $3,$5    ; 0416, 1283
	BCF     $3,$6    ; 0417, 1303
	BTFSS   $42,$0   ; 0418, 1C42
	BTFSS   $43,$4   ; 0419, 1E43
	RET              ; 041A, 0008
	DECFSZ  $4f,$0   ; 041B, 0B4F
	GOTO    _L41E    ; 041C, 2C1E
	RET              ; 041D, 0008

.org 0x41E 
_L41E:
	MOVF    $4f,$0   ; 041E, 084F
	XORLW   $d       ; 041F, 3A0D
	BTFSS   $3,$2    ; 0420, 1D03
	GOTO    _L426    ; 0421, 2C26
	MOVLW   $2       ; 0422, 3002
	SUBWF   $74,$0   ; 0423, 0274
	BTFSS   $3,$0    ; 0424, 1C03
	RET              ; 0425, 0008

.org 0x426 
_L426:
	MOVF    $4b,$0   ; 0426, 084B
	BTFSC   $3,$2    ; 0427, 1903
	GOTO    _L45E    ; 0428, 2C5E
	MOVLW   $3       ; 0429, 3003
	INCF    $3b,$1   ; 042A, 0ABB
	SUBWF   $3b,$0   ; 042B, 023B
	BTFSC   $3,$0    ; 042C, 1803
	BTFSC   $41,$3   ; 042D, 19C1
	RET              ; 042E, 0008
	BSF     $41,$3   ; 042F, 15C1
	MOVF    $4f,$0   ; 0430, 084F
	XORLW   $3       ; 0431, 3A03
	BTFSC   $3,$2    ; 0432, 1903
	RET              ; 0433, 0008
	MOVLW   $2c      ; 0434, 302C
	BSF     $41,$2   ; 0435, 1541
	CLRF    $3f      ; 0436, 01BF
	MOVWF   $57      ; 0437, 00D7
	MOVLW   $1       ; 0438, 3001
	MOVWF   $58      ; 0439, 00D8
	MOVLW   $3       ; 043A, 3003
	CALL    _L53D    ; 043B, 253D
	BCF     $a,$3    ; 043C, 118A
	MOVLW   $57      ; 043D, 3057
	BSF     $43,$6   ; 043E, 1743
	BCF     $43,$5   ; 043F, 12C3
	BCF     $42,$4   ; 0440, 1242
	BSF     $3,$5    ; 0441, 1683
	MOVWF   $35      ; 0442, 00B5
	MOVLW   $ba      ; 0443, 30BA
	MOVWF   $34      ; 0444, 00B4
	MOVLW   $c0      ; 0445, 30C0
	MOVWF   $33      ; 0446, 00B3
	MOVLW   $80      ; 0447, 3080
	MOVWF   $32      ; 0448, 00B2
	MOVLW   $53      ; 0449, 3053
	MOVWF   $31      ; 044A, 00B1
	MOVLW   $e4      ; 044B, 30E4
	MOVWF   $30      ; 044C, 00B0
	MOVLW   $48      ; 044D, 3048
	MOVWF   $2f      ; 044E, 00AF
	MOVLW   $0       ; 044F, 3000
	CLRF    $2e      ; 0450, 01AE
	BCF     $3,$5    ; 0451, 1283
	MOVF    $4a,$1   ; 0452, 08CA
	BTFSS   $3,$2    ; 0453, 1D03
	GOTO    _L458    ; 0454, 2C58
	BSF     $43,$5   ; 0455, 16C3
	BSF     $42,$4   ; 0456, 1642
	RET              ; 0457, 0008

.org 0x458 
_L458:
	BTFSS   $42,$5   ; 0458, 1EC2
	GOTO    _L45C    ; 0459, 2C5C
	BSF     $43,$5   ; 045A, 16C3
	RET              ; 045B, 0008

.org 0x45C 
_L45C:
	BSF     $42,$4   ; 045C, 1642
	RET              ; 045D, 0008

.org 0x45E 
_L45E:
	MOVF    $3b,$0   ; 045E, 083B
	BTFSC   $3,$2    ; 045F, 1903
	GOTO    _L463    ; 0460, 2C63
	DECF    $3b,$1   ; 0461, 03BB
	RET              ; 0462, 0008

.org 0x463 
_L463:
	BTFSS   $41,$3   ; 0463, 1DC1
	RET              ; 0464, 0008
	BCF     $41,$3   ; 0465, 11C1
	MOVF    $4f,$0   ; 0466, 084F
	XORLW   $3       ; 0467, 3A03
	BTFSS   $3,$2    ; 0468, 1D03
	GOTO    _L47A    ; 0469, 2C7A
	MOVLW   $64      ; 046A, 3064
	MOVWF   $57      ; 046B, 00D7
	MOVLW   $4       ; 046C, 3004
	CLRF    $58      ; 046D, 01D8
	CALL    _L53D    ; 046E, 253D
	BCF     $a,$3    ; 046F, 118A
	MOVLW   $b       ; 0470, 300B
	SUBWF   $3c,$0   ; 0471, 023C
	BTFSC   $3,$0    ; 0472, 1803
	GOTO    _L47A    ; 0473, 2C7A
	MOVLW   $c8      ; 0474, 30C8
	MOVWF   $57      ; 0475, 00D7
	MOVLW   $9       ; 0476, 3009
	CLRF    $58      ; 0477, 01D8
	CALL    _L53D    ; 0478, 253D
	BCF     $a,$3    ; 0479, 118A

.org 0x47A 
_L47A:
	MOVLW   $55      ; 047A, 3055
	BCF     $41,$2   ; 047B, 1141
	CLRF    $3f      ; 047C, 01BF
	BSF     $3,$5    ; 047D, 1683
	MOVWF   $28      ; 047E, 00A8
	MOVLW   $aa      ; 047F, 30AA
	MOVWF   $29      ; 0480, 00A9
	CALL    _L316    ; 0481, 2316
	MOVLW   $0       ; 0482, 3000
	BCF     $43,$5   ; 0483, 12C3
	BCF     $42,$4   ; 0484, 1242
	BTFSS   $42,$5   ; 0485, 1EC2
	MOVLW   $1       ; 0486, 3001
	MOVWF   $5a      ; 0487, 00DA
	SWAPF   $5a,$1   ; 0488, 0EDA
	RLF     $5a,$1   ; 0489, 0DDA
	MOVF    $42,$0   ; 048A, 0842
	XORWF   $5a,$0   ; 048B, 065A
	ANDLW   $df      ; 048C, 39DF
	XORWF   $5a,$0   ; 048D, 065A
	MOVWF   $42      ; 048E, 00C2
	RET              ; 048F, 0008

.org 0x490 
_L490:
	MOVF    $4f,$0   ; 0490, 084F
	XORLW   $0       ; 0491, 3A00
	BTFSC   $3,$2    ; 0492, 1903
	GOTO    _L4AE    ; 0493, 2CAE
	XORLW   $1       ; 0494, 3A01
	BTFSC   $3,$2    ; 0495, 1903
	GOTO    _L4B8    ; 0496, 2CB8
	XORLW   $3       ; 0497, 3A03
	BTFSC   $3,$2    ; 0498, 1903
	GOTO    _L4D4    ; 0499, 2CD4
	XORLW   $1       ; 049A, 3A01
	BTFSC   $3,$2    ; 049B, 1903
	GOTO    _L4DE    ; 049C, 2CDE
	XORLW   $7       ; 049D, 3A07
	BTFSC   $3,$2    ; 049E, 1903
	GOTO    _L4ED    ; 049F, 2CED
	XORLW   $1       ; 04A0, 3A01
	BTFSC   $3,$2    ; 04A1, 1903
	GOTO    _L4FF    ; 04A2, 2CFF
	XORLW   $3       ; 04A3, 3A03
	BTFSC   $3,$2    ; 04A4, 1903
	GOTO    _L511    ; 04A5, 2D11
	XORLW   $b       ; 04A6, 3A0B
	BTFSC   $3,$2    ; 04A7, 1903
	GOTO    _L513    ; 04A8, 2D13
	XORLW   $3       ; 04A9, 3A03
	BTFSC   $3,$2    ; 04AA, 1903
	GOTO    _L527    ; 04AB, 2D27
	GOTO    _L539    ; 04AC, 2D39
	RET              ; 04AD, 0008

.org 0x4AE 
_L4AE:
	MOVLW   $0       ; 04AE, 3000
	CALL    _L60D    ; 04AF, 260D
	BCF     $a,$3    ; 04B0, 118A
	BTFSS   $42,$0   ; 04B1, 1C42
	RET              ; 04B2, 0008
	MOVLW   $c8      ; 04B3, 30C8
	MOVWF   $57      ; 04B4, 00D7
	MOVLW   $6       ; 04B5, 3006
	CLRF    $58      ; 04B6, 01D8
	GOTO    _L53D    ; 04B7, 2D3D

.org 0x4B8 
_L4B8:
	MOVLW   $0       ; 04B8, 3000
	SUBWF   $2e,$0   ; 04B9, 022E
	MOVLW   $9       ; 04BA, 3009
	BTFSC   $3,$2    ; 04BB, 1903
	SUBWF   $2d,$0   ; 04BC, 022D
	BTFSS   $3,$0    ; 04BD, 1C03
	GOTO    _L4C2    ; 04BE, 2CC2
	CALL    _L718    ; 04BF, 2718
	BCF     $a,$3    ; 04C0, 118A
	GOTO    _L4C5    ; 04C1, 2CC5

.org 0x4C2 
_L4C2:
	MOVLW   $0       ; 04C2, 3000
	CALL    _L60D    ; 04C3, 260D
	BCF     $a,$3    ; 04C4, 118A

.org 0x4C5 
_L4C5:
	MOVF    $2e,$0   ; 04C5, 082E
	IORWF   $2d,$0   ; 04C6, 042D
	BTFSS   $3,$2    ; 04C7, 1D03
	RET              ; 04C8, 0008
	MOVLW   $a       ; 04C9, 300A
	MOVWF   $57      ; 04CA, 00D7
	MOVLW   $0       ; 04CB, 3000
	CLRF    $58      ; 04CC, 01D8
	CALL    _L53D    ; 04CD, 253D
	BSF     $a,$3    ; 04CE, 158A
	CALL    _L9AE    ; 04CF, 21AE
	BCF     $3,$5    ; 04D0, 1283
	BCF     $3,$6    ; 04D1, 1303
	MOVWF   $3c      ; 04D2, 00BC
	RET              ; 04D3, 0008

.org 0x4D4 
_L4D4:
	CALL    _L71A    ; 04D4, 271A
	BCF     $a,$3    ; 04D5, 118A
	MOVF    $2e,$0   ; 04D6, 082E
	IORWF   $2d,$0   ; 04D7, 042D
	BTFSS   $3,$2    ; 04D8, 1D03
	RET              ; 04D9, 0008
	MOVLW   $0       ; 04DA, 3000
	CLRF    $57      ; 04DB, 01D7
	CLRF    $58      ; 04DC, 01D8
	GOTO    _L53D    ; 04DD, 2D3D

.org 0x4DE 
_L4DE:
	MOVLW   $c8      ; 04DE, 30C8
	MOVWF   $2d      ; 04DF, 00AD
	CLRF    $2e      ; 04E0, 01AE
	BSF     $a,$3    ; 04E1, 158A
	CALL    _LC9A    ; 04E2, 249A
	BCF     $a,$3    ; 04E3, 118A
	BCF     $3,$5    ; 04E4, 1283
	MOVF    $2e,$0   ; 04E5, 082E
	IORWF   $2d,$0   ; 04E6, 042D
	BTFSS   $3,$2    ; 04E7, 1D03
	RET              ; 04E8, 0008
	MOVLW   $0       ; 04E9, 3000
	CLRF    $57      ; 04EA, 01D7
	CLRF    $58      ; 04EB, 01D8
	GOTO    _L53D    ; 04EC, 2D3D

.org 0x4ED 
_L4ED:
	MOVLW   $64      ; 04ED, 3064
	MOVWF   $2d      ; 04EE, 00AD
	CLRF    $2e      ; 04EF, 01AE
	CALL    _L61D    ; 04F0, 261D
	BCF     $a,$3    ; 04F1, 118A
	XORLW   $0       ; 04F2, 3A00
	BTFSC   $3,$2    ; 04F3, 1903
	GOTO    _L4F7    ; 04F4, 2CF7
	CLRF    $2d      ; 04F5, 01AD
	CLRF    $2e      ; 04F6, 01AE

.org 0x4F7 
_L4F7:
	MOVF    $2e,$0   ; 04F7, 082E
	IORWF   $2d,$0   ; 04F8, 042D
	BTFSS   $3,$2    ; 04F9, 1D03
	RET              ; 04FA, 0008
	MOVLW   $0       ; 04FB, 3000
	CLRF    $57      ; 04FC, 01D7
	CLRF    $58      ; 04FD, 01D8
	GOTO    _L53D    ; 04FE, 2D3D

.org 0x4FF 
_L4FF:
	MOVLW   $c8      ; 04FF, 30C8
	MOVWF   $2d      ; 0500, 00AD
	CLRF    $2e      ; 0501, 01AE
	CALL    _L547    ; 0502, 2547
	BCF     $a,$3    ; 0503, 118A
	XORLW   $0       ; 0504, 3A00
	BTFSC   $3,$2    ; 0505, 1903
	GOTO    _L509    ; 0506, 2D09
	CLRF    $2d      ; 0507, 01AD
	CLRF    $2e      ; 0508, 01AE

.org 0x509 
_L509:
	MOVF    $2e,$0   ; 0509, 082E
	IORWF   $2d,$0   ; 050A, 042D
	BTFSS   $3,$2    ; 050B, 1D03
	RET              ; 050C, 0008
	MOVLW   $0       ; 050D, 3000
	CLRF    $57      ; 050E, 01D7
	CLRF    $58      ; 050F, 01D8
	GOTO    _L53D    ; 0510, 2D3D

.org 0x511 
_L511:
	BSF     $a,$3    ; 0511, 158A
	GOTO    _L9F6    ; 0512, 29F6

.org 0x513 
_L513:
	MOVLW   $64      ; 0513, 3064
	MOVWF   $2d      ; 0514, 00AD
	CLRF    $2e      ; 0515, 01AE
	CALL    _L63A    ; 0516, 263A
	BCF     $a,$3    ; 0517, 118A
	XORLW   $0       ; 0518, 3A00
	BTFSC   $3,$2    ; 0519, 1903
	GOTO    _L51D    ; 051A, 2D1D
	CLRF    $2d      ; 051B, 01AD
	CLRF    $2e      ; 051C, 01AE

.org 0x51D 
_L51D:
	MOVF    $2e,$0   ; 051D, 082E
	IORWF   $2d,$0   ; 051E, 042D
	BTFSS   $3,$2    ; 051F, 1D03
	RET              ; 0520, 0008
	MOVLW   $2c      ; 0521, 302C
	MOVWF   $57      ; 0522, 00D7
	MOVLW   $1       ; 0523, 3001
	MOVWF   $58      ; 0524, 00D8
	MOVLW   $2       ; 0525, 3002
	GOTO    _L53D    ; 0526, 2D3D

.org 0x527 
_L527:
	MOVLW   $64      ; 0527, 3064
	MOVWF   $2d      ; 0528, 00AD
	CLRF    $2e      ; 0529, 01AE
	CALL    _L6A9    ; 052A, 26A9
	BCF     $a,$3    ; 052B, 118A
	XORLW   $0       ; 052C, 3A00
	BTFSC   $3,$2    ; 052D, 1903
	GOTO    _L531    ; 052E, 2D31
	CLRF    $2d      ; 052F, 01AD
	CLRF    $2e      ; 0530, 01AE

.org 0x531 
_L531:
	MOVF    $2e,$0   ; 0531, 082E
	IORWF   $2d,$0   ; 0532, 042D
	BTFSS   $3,$2    ; 0533, 1D03
	RET              ; 0534, 0008
	MOVLW   $0       ; 0535, 3000
	CLRF    $57      ; 0536, 01D7
	CLRF    $58      ; 0537, 01D8
	GOTO    _L53D    ; 0538, 2D3D

.org 0x539 
_L539:
	MOVLW   $0       ; 0539, 3000
	CLRF    $57      ; 053A, 01D7
	CLRF    $58      ; 053B, 01D8
	GOTO    _L53D    ; 053C, 2D3D

.org 0x53D 
_L53D:
	MOVWF   $59      ; 053D, 00D9
	MOVWF   $4f      ; 053E, 00CF
	MOVF    $58,$0   ; 053F, 0858
	MOVWF   $2e      ; 0540, 00AE
	MOVF    $57,$0   ; 0541, 0857
	MOVWF   $2d      ; 0542, 00AD
	CLRF    $74      ; 0543, 01F4
	CLRF    $40      ; 0544, 01C0
	CLRF    $6c      ; 0545, 01EC
	RET              ; 0546, 0008

.org 0x547 
_L547:
	CLRF    $59      ; 0547, 01D9
	GOTO    _L603    ; 0548, 2E03

.org 0x549 
_L549:
	MOVLW   $0       ; 0549, 3000
	CALL    _L60D    ; 054A, 260D
	BCF     $a,$3    ; 054B, 118A
	INCF    $74,$1   ; 054C, 0AF4
	CLRF    $70      ; 054D, 01F0
	CLRF    $71      ; 054E, 01F1
	GOTO    _L60B    ; 054F, 2E0B

.org 0x550 
_L550:
	INCF    $70,$1   ; 0550, 0AF0
	BTFSC   $3,$2    ; 0551, 1903
	INCF    $71,$1   ; 0552, 0AF1
	MOVLW   $0       ; 0553, 3000
	SUBWF   $71,$0   ; 0554, 0271
	MOVLW   $1e      ; 0555, 301E
	BTFSC   $3,$2    ; 0556, 1903
	SUBWF   $70,$0   ; 0557, 0270
	BTFSC   $3,$0    ; 0558, 1803
	GOTO    _L55E    ; 0559, 2D5E
	MOVLW   $ff      ; 055A, 30FF
	CALL    _L60D    ; 055B, 260D
	BCF     $a,$3    ; 055C, 118A
	GOTO    _L60B    ; 055D, 2E0B

.org 0x55E 
_L55E:
	MOVLW   $0       ; 055E, 3000
	SUBWF   $71,$0   ; 055F, 0271
	MOVLW   $3c      ; 0560, 303C
	BTFSC   $3,$2    ; 0561, 1903
	SUBWF   $70,$0   ; 0562, 0270
	MOVLW   $0       ; 0563, 3000
	BTFSC   $3,$0    ; 0564, 1803
	GOTO    _L569    ; 0565, 2D69
	CALL    _L60D    ; 0566, 260D
	BCF     $a,$3    ; 0567, 118A
	GOTO    _L60B    ; 0568, 2E0B

.org 0x569 
_L569:
	SUBWF   $71,$0   ; 0569, 0271
	MOVLW   $5a      ; 056A, 305A
	BTFSC   $3,$2    ; 056B, 1903
	SUBWF   $70,$0   ; 056C, 0270
	BTFSC   $3,$0    ; 056D, 1803
	GOTO    _L573    ; 056E, 2D73
	MOVLW   $ff      ; 056F, 30FF
	CALL    _L60D    ; 0570, 260D
	BCF     $a,$3    ; 0571, 118A
	GOTO    _L60B    ; 0572, 2E0B

.org 0x573 
_L573:
	MOVLW   $0       ; 0573, 3000
	SUBWF   $71,$0   ; 0574, 0271
	MOVLW   $78      ; 0575, 3078
	BTFSC   $3,$2    ; 0576, 1903
	SUBWF   $70,$0   ; 0577, 0270
	MOVLW   $0       ; 0578, 3000
	BTFSC   $3,$0    ; 0579, 1803
	GOTO    _L57E    ; 057A, 2D7E
	CALL    _L60D    ; 057B, 260D
	BCF     $a,$3    ; 057C, 118A
	GOTO    _L60B    ; 057D, 2E0B

.org 0x57E 
_L57E:
	SUBWF   $71,$0   ; 057E, 0271
	MOVLW   $96      ; 057F, 3096
	BTFSC   $3,$2    ; 0580, 1903
	SUBWF   $70,$0   ; 0581, 0270
	BTFSC   $3,$0    ; 0582, 1803
	GOTO    _L588    ; 0583, 2D88
	MOVLW   $ff      ; 0584, 30FF
	CALL    _L60D    ; 0585, 260D
	BCF     $a,$3    ; 0586, 118A
	GOTO    _L60B    ; 0587, 2E0B

.org 0x588 
_L588:
	MOVLW   $0       ; 0588, 3000
	SUBWF   $71,$0   ; 0589, 0271
	MOVLW   $b4      ; 058A, 30B4
	BTFSC   $3,$2    ; 058B, 1903
	SUBWF   $70,$0   ; 058C, 0270
	MOVLW   $0       ; 058D, 3000
	BTFSC   $3,$0    ; 058E, 1803
	GOTO    _L593    ; 058F, 2D93
	CALL    _L60D    ; 0590, 260D
	BCF     $a,$3    ; 0591, 118A
	GOTO    _L60B    ; 0592, 2E0B

.org 0x593 
_L593:
	SUBWF   $71,$0   ; 0593, 0271
	MOVLW   $d2      ; 0594, 30D2
	BTFSC   $3,$2    ; 0595, 1903
	SUBWF   $70,$0   ; 0596, 0270
	BTFSC   $3,$0    ; 0597, 1803
	GOTO    _L59D    ; 0598, 2D9D
	MOVLW   $ff      ; 0599, 30FF
	CALL    _L60D    ; 059A, 260D
	BCF     $a,$3    ; 059B, 118A
	GOTO    _L60B    ; 059C, 2E0B

.org 0x59D 
_L59D:
	MOVLW   $0       ; 059D, 3000
	SUBWF   $71,$0   ; 059E, 0271
	MOVLW   $f0      ; 059F, 30F0
	BTFSC   $3,$2    ; 05A0, 1903
	SUBWF   $70,$0   ; 05A1, 0270
	BTFSC   $3,$0    ; 05A2, 1803
	GOTO    _L5A8    ; 05A3, 2DA8
	MOVLW   $0       ; 05A4, 3000
	CALL    _L60D    ; 05A5, 260D
	BCF     $a,$3    ; 05A6, 118A
	GOTO    _L60B    ; 05A7, 2E0B

.org 0x5A8 
_L5A8:
	MOVLW   $1       ; 05A8, 3001
	SUBWF   $71,$0   ; 05A9, 0271
	MOVLW   $e       ; 05AA, 300E
	BTFSC   $3,$2    ; 05AB, 1903
	SUBWF   $70,$0   ; 05AC, 0270
	BTFSC   $3,$0    ; 05AD, 1803
	GOTO    _L5B3    ; 05AE, 2DB3
	MOVLW   $ff      ; 05AF, 30FF
	CALL    _L60D    ; 05B0, 260D
	BCF     $a,$3    ; 05B1, 118A
	GOTO    _L60B    ; 05B2, 2E0B

.org 0x5B3 
_L5B3:
	MOVLW   $1       ; 05B3, 3001
	SUBWF   $71,$0   ; 05B4, 0271
	MOVLW   $2c      ; 05B5, 302C
	BTFSC   $3,$2    ; 05B6, 1903
	SUBWF   $70,$0   ; 05B7, 0270
	BTFSC   $3,$0    ; 05B8, 1803
	GOTO    _L5BE    ; 05B9, 2DBE
	MOVLW   $0       ; 05BA, 3000
	CALL    _L60D    ; 05BB, 260D
	BCF     $a,$3    ; 05BC, 118A
	GOTO    _L60B    ; 05BD, 2E0B

.org 0x5BE 
_L5BE:
	MOVLW   $1       ; 05BE, 3001
	SUBWF   $71,$0   ; 05BF, 0271
	MOVLW   $4a      ; 05C0, 304A
	BTFSC   $3,$2    ; 05C1, 1903
	SUBWF   $70,$0   ; 05C2, 0270
	BTFSC   $3,$0    ; 05C3, 1803
	GOTO    _L5C9    ; 05C4, 2DC9
	MOVLW   $ff      ; 05C5, 30FF
	CALL    _L60D    ; 05C6, 260D
	BCF     $a,$3    ; 05C7, 118A
	GOTO    _L60B    ; 05C8, 2E0B

.org 0x5C9 
_L5C9:
	MOVLW   $1       ; 05C9, 3001
	SUBWF   $71,$0   ; 05CA, 0271
	MOVLW   $68      ; 05CB, 3068
	BTFSC   $3,$2    ; 05CC, 1903
	SUBWF   $70,$0   ; 05CD, 0270
	BTFSC   $3,$0    ; 05CE, 1803
	GOTO    _L5D4    ; 05CF, 2DD4
	MOVLW   $0       ; 05D0, 3000
	CALL    _L60D    ; 05D1, 260D
	BCF     $a,$3    ; 05D2, 118A
	GOTO    _L60B    ; 05D3, 2E0B

.org 0x5D4 
_L5D4:
	MOVLW   $1       ; 05D4, 3001
	SUBWF   $71,$0   ; 05D5, 0271
	MOVLW   $86      ; 05D6, 3086
	BTFSC   $3,$2    ; 05D7, 1903
	SUBWF   $70,$0   ; 05D8, 0270
	BTFSC   $3,$0    ; 05D9, 1803
	GOTO    _L5DF    ; 05DA, 2DDF
	MOVLW   $ff      ; 05DB, 30FF
	CALL    _L60D    ; 05DC, 260D
	BCF     $a,$3    ; 05DD, 118A
	GOTO    _L60B    ; 05DE, 2E0B

.org 0x5DF 
_L5DF:
	MOVLW   $1       ; 05DF, 3001
	SUBWF   $71,$0   ; 05E0, 0271
	MOVLW   $a4      ; 05E1, 30A4
	BTFSC   $3,$2    ; 05E2, 1903
	SUBWF   $70,$0   ; 05E3, 0270
	BTFSC   $3,$0    ; 05E4, 1803
	GOTO    _L5EA    ; 05E5, 2DEA
	MOVLW   $0       ; 05E6, 3000
	CALL    _L60D    ; 05E7, 260D
	BCF     $a,$3    ; 05E8, 118A
	GOTO    _L60B    ; 05E9, 2E0B

.org 0x5EA 
_L5EA:
	MOVLW   $1       ; 05EA, 3001
	SUBWF   $71,$0   ; 05EB, 0271
	MOVLW   $c2      ; 05EC, 30C2
	BTFSC   $3,$2    ; 05ED, 1903
	SUBWF   $70,$0   ; 05EE, 0270
	BTFSC   $3,$0    ; 05EF, 1803
	GOTO    _L5F5    ; 05F0, 2DF5
	MOVLW   $ff      ; 05F1, 30FF
	CALL    _L60D    ; 05F2, 260D
	BCF     $a,$3    ; 05F3, 118A
	GOTO    _L60B    ; 05F4, 2E0B

.org 0x5F5 
_L5F5:
	MOVLW   $1       ; 05F5, 3001
	SUBWF   $71,$0   ; 05F6, 0271
	MOVLW   $e0      ; 05F7, 30E0
	BTFSC   $3,$2    ; 05F8, 1903
	SUBWF   $70,$0   ; 05F9, 0270
	BTFSC   $3,$0    ; 05FA, 1803
	GOTO    _L600    ; 05FB, 2E00
	MOVLW   $0       ; 05FC, 3000
	CALL    _L60D    ; 05FD, 260D
	BCF     $a,$3    ; 05FE, 118A
	GOTO    _L60B    ; 05FF, 2E0B

.org 0x600 
_L600:
	CLRF    $59      ; 0600, 01D9
	INCF    $59,$1   ; 0601, 0AD9
	GOTO    _L60B    ; 0602, 2E0B

.org 0x603 
_L603:
	MOVF    $74,$0   ; 0603, 0874
	XORLW   $0       ; 0604, 3A00
	BTFSC   $3,$2    ; 0605, 1903
	GOTO    _L549    ; 0606, 2D49
	XORLW   $1       ; 0607, 3A01
	BTFSC   $3,$2    ; 0608, 1903
	GOTO    _L550    ; 0609, 2D50
	GOTO    _L60B    ; 060A, 2E0B

.org 0x60B 
_L60B:
	MOVF    $59,$0   ; 060B, 0859
	RET              ; 060C, 0008

.org 0x60D 
_L60D:
	BCF     $3,$5    ; 060D, 1283
	BCF     $3,$6    ; 060E, 1303
	MOVWF   $57      ; 060F, 00D7
	CLRF    $58      ; 0610, 01D8

.org 0x611 
_L611:
	MOVF    $58,$0   ; 0611, 0858
	ADDLW   $20      ; 0612, 3E20
	MOVWF   $4       ; 0613, 0084
	MOVF    $57,$0   ; 0614, 0857
	BCF     $3,$7    ; 0615, 1383
	MOVWF   $0       ; 0616, 0080
	MOVLW   $7       ; 0617, 3007
	INCF    $58,$1   ; 0618, 0AD8
	SUBWF   $58,$0   ; 0619, 0258
	BTFSC   $3,$0    ; 061A, 1803
	RET              ; 061B, 0008
	GOTO    _L611    ; 061C, 2E11

.org 0x61D 
_L61D:
	CLRF    $57      ; 061D, 01D7
	GOTO    _L630    ; 061E, 2E30

.org 0x61F 
_L61F:
	CLRF    $70      ; 061F, 01F0
	CLRF    $71      ; 0620, 01F1
	INCF    $74,$1   ; 0621, 0AF4
	GOTO    _L638    ; 0622, 2E38

.org 0x623 
_L623:
	INCF    $70,$1   ; 0623, 0AF0
	BTFSC   $3,$2    ; 0624, 1903
	INCF    $71,$1   ; 0625, 0AF1
	MOVLW   $0       ; 0626, 3000
	SUBWF   $71,$0   ; 0627, 0271
	MOVLW   $97      ; 0628, 3097
	BTFSC   $3,$2    ; 0629, 1903
	SUBWF   $70,$0   ; 062A, 0270
	BTFSS   $3,$0    ; 062B, 1C03
	GOTO    _L638    ; 062C, 2E38
	CLRF    $57      ; 062D, 01D7
	INCF    $57,$1   ; 062E, 0AD7
	GOTO    _L638    ; 062F, 2E38

.org 0x630 
_L630:
	MOVF    $74,$0   ; 0630, 0874
	XORLW   $0       ; 0631, 3A00
	BTFSC   $3,$2    ; 0632, 1903
	GOTO    _L61F    ; 0633, 2E1F
	XORLW   $1       ; 0634, 3A01
	BTFSC   $3,$2    ; 0635, 1903
	GOTO    _L623    ; 0636, 2E23
	GOTO    _L638    ; 0637, 2E38

.org 0x638 
_L638:
	MOVF    $57,$0   ; 0638, 0857
	RET              ; 0639, 0008

.org 0x63A 
_L63A:
	CLRF    $59      ; 063A, 01D9
	GOTO    _L69F    ; 063B, 2E9F

.org 0x63C 
_L63C:
	MOVLW   $0       ; 063C, 3000
	CALL    _L60D    ; 063D, 260D
	BCF     $a,$3    ; 063E, 118A
	CLRF    $70      ; 063F, 01F0
	CLRF    $71      ; 0640, 01F1
	INCF    $74,$1   ; 0641, 0AF4
	GOTO    _L6A7    ; 0642, 2EA7

.org 0x643 
_L643:
	INCF    $70,$1   ; 0643, 0AF0
	BTFSC   $3,$2    ; 0644, 1903
	INCF    $71,$1   ; 0645, 0AF1
	MOVLW   $0       ; 0646, 3000
	SUBWF   $71,$0   ; 0647, 0271
	MOVLW   $6       ; 0648, 3006
	BTFSC   $3,$2    ; 0649, 1903
	SUBWF   $70,$0   ; 064A, 0270
	BTFSC   $3,$0    ; 064B, 1803
	GOTO    _L651    ; 064C, 2E51
	BSF     $20,$0   ; 064D, 1420
	BSF     $20,$1   ; 064E, 14A0
	BSF     $20,$2   ; 064F, 1520
	GOTO    _L6A7    ; 0650, 2EA7

.org 0x651 
_L651:
	MOVLW   $0       ; 0651, 3000
	SUBWF   $71,$0   ; 0652, 0271
	MOVLW   $c       ; 0653, 300C
	BTFSC   $3,$2    ; 0654, 1903
	SUBWF   $70,$0   ; 0655, 0270
	BTFSC   $3,$0    ; 0656, 1803
	GOTO    _L65E    ; 0657, 2E5E
	BSF     $21,$0   ; 0658, 1421
	BSF     $21,$1   ; 0659, 14A1
	BSF     $22,$4   ; 065A, 1622
	BSF     $24,$2   ; 065B, 1524
	BSF     $23,$0   ; 065C, 1423
	GOTO    _L6A7    ; 065D, 2EA7

.org 0x65E 
_L65E:
	MOVLW   $0       ; 065E, 3000
	SUBWF   $71,$0   ; 065F, 0271
	MOVLW   $12      ; 0660, 3012
	BTFSC   $3,$2    ; 0661, 1903
	SUBWF   $70,$0   ; 0662, 0270
	BTFSC   $3,$0    ; 0663, 1803
	GOTO    _L66F    ; 0664, 2E6F
	BSF     $22,$3   ; 0665, 15A2
	BSF     $24,$1   ; 0666, 14A4
	BSF     $24,$3   ; 0667, 15A4
	BSF     $23,$1   ; 0668, 14A3
	BSF     $21,$2   ; 0669, 1521
	BSF     $22,$2   ; 066A, 1522
	BSF     $24,$0   ; 066B, 1424
	BSF     $23,$2   ; 066C, 1523
	BSF     $21,$3   ; 066D, 15A1
	GOTO    _L6A7    ; 066E, 2EA7

.org 0x66F 
_L66F:
	MOVLW   $0       ; 066F, 3000
	SUBWF   $71,$0   ; 0670, 0271
	MOVLW   $18      ; 0671, 3018
	BTFSC   $3,$2    ; 0672, 1903
	SUBWF   $70,$0   ; 0673, 0270
	BTFSC   $3,$0    ; 0674, 1803
	GOTO    _L67C    ; 0675, 2E7C
	BSF     $23,$4   ; 0676, 1623
	BSF     $23,$3   ; 0677, 15A3
	BSF     $22,$1   ; 0678, 14A2
	BSF     $22,$0   ; 0679, 1422
	BSF     $21,$4   ; 067A, 1621
	GOTO    _L6A7    ; 067B, 2EA7

.org 0x67C 
_L67C:
	MOVLW   $0       ; 067C, 3000
	SUBWF   $71,$0   ; 067D, 0271
	MOVLW   $1e      ; 067E, 301E
	BTFSC   $3,$2    ; 067F, 1903
	SUBWF   $70,$0   ; 0680, 0270
	BTFSC   $3,$0    ; 0681, 1803
	GOTO    _L687    ; 0682, 2E87
	BSF     $20,$3   ; 0683, 15A0
	BSF     $20,$4   ; 0684, 1620
	BSF     $24,$4   ; 0685, 1624
	GOTO    _L6A7    ; 0686, 2EA7

.org 0x687 
_L687:
	MOVLW   $0       ; 0687, 3000
	SUBWF   $71,$0   ; 0688, 0271
	MOVLW   $24      ; 0689, 3024
	BTFSC   $3,$2    ; 068A, 1903
	SUBWF   $70,$0   ; 068B, 0270
	BTFSC   $3,$0    ; 068C, 1803
	GOTO    _L690    ; 068D, 2E90
	BSF     $25,$0   ; 068E, 1425
	GOTO    _L6A7    ; 068F, 2EA7

.org 0x690 
_L690:
	MOVLW   $0       ; 0690, 3000
	SUBWF   $71,$0   ; 0691, 0271
	MOVLW   $2a      ; 0692, 302A
	BTFSC   $3,$2    ; 0693, 1903
	SUBWF   $70,$0   ; 0694, 0270
	BTFSC   $3,$0    ; 0695, 1803
	GOTO    _L69C    ; 0696, 2E9C
	BSF     $25,$1   ; 0697, 14A5
	BSF     $25,$2   ; 0698, 1525
	BSF     $25,$3   ; 0699, 15A5
	BSF     $25,$4   ; 069A, 1625
	GOTO    _L6A7    ; 069B, 2EA7

.org 0x69C 
_L69C:
	CLRF    $59      ; 069C, 01D9
	INCF    $59,$1   ; 069D, 0AD9
	GOTO    _L6A7    ; 069E, 2EA7

.org 0x69F 
_L69F:
	MOVF    $74,$0   ; 069F, 0874
	XORLW   $0       ; 06A0, 3A00
	BTFSC   $3,$2    ; 06A1, 1903
	GOTO    _L63C    ; 06A2, 2E3C
	XORLW   $1       ; 06A3, 3A01
	BTFSC   $3,$2    ; 06A4, 1903
	GOTO    _L643    ; 06A5, 2E43
	GOTO    _L6A7    ; 06A6, 2EA7

.org 0x6A7 
_L6A7:
	MOVF    $59,$0   ; 06A7, 0859
	RET              ; 06A8, 0008

.org 0x6A9 
_L6A9:
	CLRF    $59      ; 06A9, 01D9
	GOTO    _L70E    ; 06AA, 2F0E

.org 0x6AB 
_L6AB:
	MOVLW   $ff      ; 06AB, 30FF
	CALL    _L60D    ; 06AC, 260D
	BCF     $a,$3    ; 06AD, 118A
	CLRF    $70      ; 06AE, 01F0
	CLRF    $71      ; 06AF, 01F1
	INCF    $74,$1   ; 06B0, 0AF4
	GOTO    _L716    ; 06B1, 2F16

.org 0x6B2 
_L6B2:
	INCF    $70,$1   ; 06B2, 0AF0
	BTFSC   $3,$2    ; 06B3, 1903
	INCF    $71,$1   ; 06B4, 0AF1
	MOVLW   $0       ; 06B5, 3000
	SUBWF   $71,$0   ; 06B6, 0271
	MOVLW   $6       ; 06B7, 3006
	BTFSC   $3,$2    ; 06B8, 1903
	SUBWF   $70,$0   ; 06B9, 0270
	BTFSC   $3,$0    ; 06BA, 1803
	GOTO    _L6C1    ; 06BB, 2EC1
	BCF     $25,$1   ; 06BC, 10A5
	BCF     $25,$2   ; 06BD, 1125
	BCF     $25,$3   ; 06BE, 11A5
	BCF     $25,$4   ; 06BF, 1225
	GOTO    _L716    ; 06C0, 2F16

.org 0x6C1 
_L6C1:
	MOVLW   $0       ; 06C1, 3000
	SUBWF   $71,$0   ; 06C2, 0271
	MOVLW   $c       ; 06C3, 300C
	BTFSC   $3,$2    ; 06C4, 1903
	SUBWF   $70,$0   ; 06C5, 0270
	BTFSC   $3,$0    ; 06C6, 1803
	GOTO    _L6CA    ; 06C7, 2ECA
	BCF     $25,$0   ; 06C8, 1025
	GOTO    _L716    ; 06C9, 2F16

.org 0x6CA 
_L6CA:
	MOVLW   $0       ; 06CA, 3000
	SUBWF   $71,$0   ; 06CB, 0271
	MOVLW   $12      ; 06CC, 3012
	BTFSC   $3,$2    ; 06CD, 1903
	SUBWF   $70,$0   ; 06CE, 0270
	BTFSC   $3,$0    ; 06CF, 1803
	GOTO    _L6D5    ; 06D0, 2ED5
	BCF     $20,$3   ; 06D1, 11A0
	BCF     $20,$4   ; 06D2, 1220
	BCF     $24,$4   ; 06D3, 1224
	GOTO    _L716    ; 06D4, 2F16

.org 0x6D5 
_L6D5:
	MOVLW   $0       ; 06D5, 3000
	SUBWF   $71,$0   ; 06D6, 0271
	MOVLW   $18      ; 06D7, 3018
	BTFSC   $3,$2    ; 06D8, 1903
	SUBWF   $70,$0   ; 06D9, 0270
	BTFSC   $3,$0    ; 06DA, 1803
	GOTO    _L6E2    ; 06DB, 2EE2
	BCF     $23,$4   ; 06DC, 1223
	BCF     $23,$3   ; 06DD, 11A3
	BCF     $22,$1   ; 06DE, 10A2
	BCF     $22,$0   ; 06DF, 1022
	BCF     $21,$4   ; 06E0, 1221
	GOTO    _L716    ; 06E1, 2F16

.org 0x6E2 
_L6E2:
	MOVLW   $0       ; 06E2, 3000
	SUBWF   $71,$0   ; 06E3, 0271
	MOVLW   $1e      ; 06E4, 301E
	BTFSC   $3,$2    ; 06E5, 1903
	SUBWF   $70,$0   ; 06E6, 0270
	BTFSC   $3,$0    ; 06E7, 1803
	GOTO    _L6F3    ; 06E8, 2EF3
	BCF     $22,$3   ; 06E9, 11A2
	BCF     $24,$1   ; 06EA, 10A4
	BCF     $24,$3   ; 06EB, 11A4
	BCF     $23,$1   ; 06EC, 10A3
	BCF     $21,$2   ; 06ED, 1121
	BCF     $22,$2   ; 06EE, 1122
	BCF     $24,$0   ; 06EF, 1024
	BCF     $23,$2   ; 06F0, 1123
	BCF     $21,$3   ; 06F1, 11A1
	GOTO    _L716    ; 06F2, 2F16

.org 0x6F3 
_L6F3:
	MOVLW   $0       ; 06F3, 3000
	SUBWF   $71,$0   ; 06F4, 0271
	MOVLW   $24      ; 06F5, 3024
	BTFSC   $3,$2    ; 06F6, 1903
	SUBWF   $70,$0   ; 06F7, 0270
	BTFSC   $3,$0    ; 06F8, 1803
	GOTO    _L700    ; 06F9, 2F00
	BCF     $21,$0   ; 06FA, 1021
	BCF     $21,$1   ; 06FB, 10A1
	BCF     $22,$4   ; 06FC, 1222
	BCF     $24,$2   ; 06FD, 1124
	BCF     $23,$0   ; 06FE, 1023
	GOTO    _L716    ; 06FF, 2F16

.org 0x700 
_L700:
	MOVLW   $0       ; 0700, 3000
	SUBWF   $71,$0   ; 0701, 0271
	MOVLW   $2a      ; 0702, 302A
	BTFSC   $3,$2    ; 0703, 1903
	SUBWF   $70,$0   ; 0704, 0270
	BTFSC   $3,$0    ; 0705, 1803
	GOTO    _L70B    ; 0706, 2F0B
	BCF     $20,$0   ; 0707, 1020
	BCF     $20,$1   ; 0708, 10A0
	BCF     $20,$2   ; 0709, 1120
	GOTO    _L716    ; 070A, 2F16

.org 0x70B 
_L70B:
	CLRF    $59      ; 070B, 01D9
	INCF    $59,$1   ; 070C, 0AD9
	GOTO    _L716    ; 070D, 2F16

.org 0x70E 
_L70E:
	MOVF    $74,$0   ; 070E, 0874
	XORLW   $0       ; 070F, 3A00
	BTFSC   $3,$2    ; 0710, 1903
	GOTO    _L6AB    ; 0711, 2EAB
	XORLW   $1       ; 0712, 3A01
	BTFSC   $3,$2    ; 0713, 1903
	GOTO    _L6B2    ; 0714, 2EB2
	GOTO    _L716    ; 0715, 2F16

.org 0x716 
_L716:
	MOVF    $59,$0   ; 0716, 0859
	RET              ; 0717, 0008

.org 0x718 
_L718:
	MOVLW   $ff      ; 0718, 30FF
	GOTO    _L60D    ; 0719, 2E0D

.org 0x71A 
_L71A:
	MOVF    $74,$0   ; 071A, 0874
	XORLW   $0       ; 071B, 3A00
	BTFSC   $3,$2    ; 071C, 1903
	GOTO    _L722    ; 071D, 2F22
	XORLW   $1       ; 071E, 3A01
	BTFSC   $3,$2    ; 071F, 1903
	GOTO    _L727    ; 0720, 2F27
	GOTO    _L74F    ; 0721, 2F4F

.org 0x722 
_L722:
	MOVLW   $0       ; 0722, 3000
	INCF    $74,$1   ; 0723, 0AF4
	CLRF    $70      ; 0724, 01F0
	CLRF    $71      ; 0725, 01F1
	GOTO    _L60D    ; 0726, 2E0D

.org 0x727 
_L727:
	MOVF    $4a,$1   ; 0727, 08CA
	BTFSS   $3,$2    ; 0728, 1D03
	GOTO    _L732    ; 0729, 2F32
	BSF     $20,$0   ; 072A, 1420
	BSF     $20,$1   ; 072B, 14A0
	BSF     $20,$2   ; 072C, 1520
	BCF     $20,$3   ; 072D, 11A0
	BCF     $20,$4   ; 072E, 1220
	BCF     $24,$4   ; 072F, 1224
	BCF     $42,$6   ; 0730, 1342
	GOTO    _L739    ; 0731, 2F39

.org 0x732 
_L732:
	BSF     $20,$3   ; 0732, 15A0
	BSF     $20,$4   ; 0733, 1620
	BSF     $24,$4   ; 0734, 1624
	BCF     $20,$0   ; 0735, 1020
	BCF     $20,$1   ; 0736, 10A0
	BCF     $20,$2   ; 0737, 1120
	BSF     $42,$6   ; 0738, 1742

.org 0x739 
_L739:
	BSF     $21,$0   ; 0739, 1421
	BSF     $21,$1   ; 073A, 14A1
	BSF     $21,$2   ; 073B, 1521
	BSF     $21,$3   ; 073C, 15A1
	BSF     $21,$4   ; 073D, 1621
	BSF     $22,$0   ; 073E, 1422
	BSF     $22,$1   ; 073F, 14A2
	BSF     $22,$2   ; 0740, 1522
	BSF     $22,$3   ; 0741, 15A2
	BSF     $22,$4   ; 0742, 1622
	BSF     $23,$0   ; 0743, 1423
	BSF     $23,$1   ; 0744, 14A3
	BSF     $23,$2   ; 0745, 1523
	BSF     $23,$3   ; 0746, 15A3
	BSF     $23,$4   ; 0747, 1623
	BSF     $24,$0   ; 0748, 1424
	BSF     $24,$1   ; 0749, 14A4
	BSF     $24,$2   ; 074A, 1524
	BSF     $24,$3   ; 074B, 15A4
	BSF     $25,$0   ; 074C, 1425
	MOVF    $3c,$0   ; 074D, 083C
	GOTO    _L7AC    ; 074E, 2FAC

.org 0x74F 
_L74F:
	RET              ; 074F, 0008

.org 0x750 
_L750:
	MOVLW   $b       ; 0750, 300B
	CLRF    $65      ; 0751, 01E5
	CLRF    $57      ; 0752, 01D7
	CALL    _L29D    ; 0753, 229D
	BCF     $a,$3    ; 0754, 118A
	MOVF    $58,$0   ; 0755, 0858
	MOVWF   $67      ; 0756, 00E7
	MOVF    $57,$0   ; 0757, 0857
	MOVWF   $66      ; 0758, 00E6
	MOVLW   $3       ; 0759, 3003
	SUBWF   $67,$0   ; 075A, 0267
	MOVLW   $21      ; 075B, 3021
	BTFSC   $3,$2    ; 075C, 1903
	SUBWF   $66,$0   ; 075D, 0266
	BTFSS   $3,$0    ; 075E, 1C03
	GOTO    _L76A    ; 075F, 2F6A
	MOVLW   $3       ; 0760, 3003
	SUBWF   $67,$0   ; 0761, 0267
	MOVLW   $84      ; 0762, 3084
	BTFSC   $3,$2    ; 0763, 1903
	SUBWF   $66,$0   ; 0764, 0266
	BTFSC   $3,$0    ; 0765, 1803
	GOTO    _L76A    ; 0766, 2F6A
	CLRF    $65      ; 0767, 01E5
	INCF    $65,$1   ; 0768, 0AE5
	GOTO    _L783    ; 0769, 2F83

.org 0x76A 
_L76A:
	MOVLW   $5       ; 076A, 3005
	SUBWF   $67,$0   ; 076B, 0267
	MOVLW   $33      ; 076C, 3033
	BTFSC   $3,$2    ; 076D, 1903
	SUBWF   $66,$0   ; 076E, 0266
	BTFSS   $3,$0    ; 076F, 1C03
	GOTO    _L77A    ; 0770, 2F7A
	MOVLW   $5       ; 0771, 3005
	SUBWF   $67,$0   ; 0772, 0267
	MOVLW   $96      ; 0773, 3096
	BTFSC   $3,$2    ; 0774, 1903
	SUBWF   $66,$0   ; 0775, 0266
	BTFSC   $3,$0    ; 0776, 1803
	GOTO    _L77A    ; 0777, 2F7A
	MOVLW   $2       ; 0778, 3002
	GOTO    _L782    ; 0779, 2F82

.org 0x77A 
_L77A:
	MOVLW   $0       ; 077A, 3000
	SUBWF   $67,$0   ; 077B, 0267
	MOVLW   $64      ; 077C, 3064
	BTFSC   $3,$2    ; 077D, 1903
	SUBWF   $66,$0   ; 077E, 0266
	BTFSC   $3,$0    ; 077F, 1803
	GOTO    _L783    ; 0780, 2F83
	MOVLW   $3       ; 0781, 3003

.org 0x782 
_L782:
	MOVWF   $65      ; 0782, 00E5

.org 0x783 
_L783:
	MOVF    $65,$0   ; 0783, 0865
	RET              ; 0784, 0008

.org 0x785 
_L785:
	BCF     $3,$5    ; 0785, 1283
	MOVLW   $c8      ; 0786, 30C8
	CLRF    $41      ; 0787, 01C1
	CLRF    $42      ; 0788, 01C2
	CLRF    $43      ; 0789, 01C3
	BSF     $3,$5    ; 078A, 1683
	MOVWF   $36      ; 078B, 00B6
	CLRF    $37      ; 078C, 01B7
	CALL    _L316    ; 078D, 2316
	BCF     $a,$3    ; 078E, 118A
	BCF     $41,$2   ; 078F, 1141
	CLRF    $3f      ; 0790, 01BF
	BSF     $3,$5    ; 0791, 1683
	MOVF    $29,$0   ; 0792, 0829
	XORLW   $55      ; 0793, 3A55
	MOVLW   $aa      ; 0794, 30AA
	BTFSC   $3,$2    ; 0795, 1903
	XORWF   $28,$0   ; 0796, 0628
	BTFSS   $3,$2    ; 0797, 1D03
	GOTO    _L79E    ; 0798, 2F9E
	MOVLW   $55      ; 0799, 3055
	MOVWF   $28      ; 079A, 00A8
	MOVLW   $aa      ; 079B, 30AA
	MOVWF   $29      ; 079C, 00A9
	GOTO    _L304    ; 079D, 2B04

.org 0x79E 
_L79E:
	BCF     $3,$5    ; 079E, 1283
	CLRF    $50      ; 079F, 01D0
	CLRF    $4a      ; 07A0, 01CA
	BCF     $43,$7   ; 07A1, 13C3
	CALL    _L750    ; 07A2, 2750
	BCF     $a,$3    ; 07A3, 118A
	MOVWF   $49      ; 07A4, 00C9
	DECFSZ  $49,$0   ; 07A5, 0B49
	GOTO    _L7A9    ; 07A6, 2FA9
	BCF     $43,$4   ; 07A7, 1243
	RET              ; 07A8, 0008

.org 0x7A9 
_L7A9:
	BSF     $43,$4   ; 07A9, 1643
	RET              ; 07AA, 0008

.org 0x7AB 
_L7AB:
	GOTO    _L416    ; 07AB, 2C16

.org 0x7AC 
_L7AC:
	MOVWF   $57      ; 07AC, 00D7
	MOVLW   $64      ; 07AD, 3064
	SUBWF   $57,$0   ; 07AE, 0257
	BTFSS   $3,$0    ; 07AF, 1C03
	GOTO    _L7B6    ; 07B0, 2FB6
	BSF     $25,$1   ; 07B1, 14A5
	BSF     $25,$2   ; 07B2, 1525
	BSF     $25,$3   ; 07B3, 15A5
	BSF     $25,$4   ; 07B4, 1625
	RET              ; 07B5, 0008

.org 0x7B6 
_L7B6:
	MOVLW   $4b      ; 07B6, 304B
	SUBWF   $57,$0   ; 07B7, 0257
	BTFSS   $3,$0    ; 07B8, 1C03
	GOTO    _L7BF    ; 07B9, 2FBF
	BSF     $25,$1   ; 07BA, 14A5
	BSF     $25,$2   ; 07BB, 1525
	BSF     $25,$3   ; 07BC, 15A5
	BCF     $25,$4   ; 07BD, 1225
	RET              ; 07BE, 0008

.org 0x7BF 
_L7BF:
	MOVLW   $32      ; 07BF, 3032
	SUBWF   $57,$0   ; 07C0, 0257
	BSF     $25,$1   ; 07C1, 14A5
	BTFSS   $3,$0    ; 07C2, 1C03
	GOTO    _L7C8    ; 07C3, 2FC8
	BSF     $25,$2   ; 07C4, 1525
	BCF     $25,$3   ; 07C5, 11A5
	BCF     $25,$4   ; 07C6, 1225
	RET              ; 07C7, 0008

.org 0x7C8 
_L7C8:
	BCF     $25,$2   ; 07C8, 1125
	BCF     $25,$3   ; 07C9, 11A5
	BCF     $25,$4   ; 07CA, 1225
	RET              ; 07CB, 0008

.org 0x7CC 
_L7CC:
	BSF     $3,$6    ; 07CC, 1703
	MOVF    $26,$0   ; 07CD, 0826
	BCF     $3,$5    ; 07CE, 1283
	BCF     $3,$6    ; 07CF, 1303
	MOVWF   $32      ; 07D0, 00B2
	BSF     $3,$5    ; 07D1, 1683
	BSF     $3,$6    ; 07D2, 1703
	MOVF    $25,$0   ; 07D3, 0825
	BCF     $3,$5    ; 07D4, 1283
	BCF     $3,$6    ; 07D5, 1303
	MOVWF   $31      ; 07D6, 00B1
	RET              ; 07D7, 0008

.org 0x7D8 
_L7D8:
	ADDLW   $3       ; 07D8, 3E03
	MOVWF   $65      ; 07D9, 00E5
	MOVLW   $0       ; 07DA, 3000
	BTFSC   $3,$0    ; 07DB, 1803
	MOVLW   $1       ; 07DC, 3001
	MOVWF   $66      ; 07DD, 00E6
	XORLW   $80      ; 07DE, 3A80
	MOVWF   $67      ; 07DF, 00E7
	MOVLW   $80      ; 07E0, 3080
	SUBWF   $67,$0   ; 07E1, 0267
	RET              ; 07E2, 0008

.org 0x7E3 
_L7E3:
	BCF     $3,$5    ; 07E3, 1283
	BCF     $3,$6    ; 07E4, 1303
	MOVWF   $34      ; 07E5, 00B4
	BSF     $3,$5    ; 07E6, 1683
	BSF     $3,$6    ; 07E7, 1703
	MOVF    $25,$0   ; 07E8, 0825
	BCF     $3,$5    ; 07E9, 1283
	BCF     $3,$6    ; 07EA, 1303
	MOVWF   $33      ; 07EB, 00B3
	RET              ; 07EC, 0008

.org 0x7ED 
_L7ED:
	BCF     $3,$0    ; 07ED, 1003
	RLF     $6a,$0   ; 07EE, 0D6A
	ADDLW   $ff      ; 07EF, 3EFF
	MOVWF   $4       ; 07F0, 0084
	RET              ; 07F1, 0008

.org 0x7F2 
_L7F2:
	MOVF    $58,$0   ; 07F2, 0858
	MOVWF   $6b      ; 07F3, 00EB
	MOVF    $57,$0   ; 07F4, 0857
	MOVWF   $6a      ; 07F5, 00EA
	RET              ; 07F6, 0008

.org 0x7F7 
_L7F7:
	CLRWDT           ; 07F7, 0064

.org 0x7F8 
_L7F8:
	CLRF    $0       ; 07F8, 0180
	INCF    $4,$1    ; 07F9, 0A84
	XORWF   $4,$0    ; 07FA, 0604
	BTFSC   $3,$2    ; 07FB, 1903
	RETLW   $0       ; 07FC, 3400
	XORWF   $4,$0    ; 07FD, 0604
	GOTO    _L7F8    ; 07FE, 2FF8
	NOP              ; 07FF,   --

.org 0x800 
_L800:
	MOVLW   $8       ; 0800, 3008
	MOVWF   $a       ; 0801, 008A
	MOVF    $4,$0    ; 0802, 0804
	INCF    $4,$1    ; 0803, 0A84
	ADDWF   $2,$1    ; 0804, 0782
	RETLW   $0       ; 0805, 3400
	RETLW   $ac      ; 0806, 34AC
	RETLW   $d       ; 0807, 340D
	RETLW   $10      ; 0808, 3410
	RETLW   $e       ; 0809, 340E
	RETLW   $42      ; 080A, 3442
	RETLW   $e       ; 080B, 340E
	RETLW   $74      ; 080C, 3474
	RETLW   $e       ; 080D, 340E
	RETLW   $92      ; 080E, 3492
	RETLW   $e       ; 080F, 340E
	RETLW   $b0      ; 0810, 34B0
	RETLW   $e       ; 0811, 340E
	RETLW   $ce      ; 0812, 34CE
	RETLW   $e       ; 0813, 340E
	RETLW   $a       ; 0814, 340A
	RETLW   $f       ; 0815, 340F
	RETLW   $5a      ; 0816, 345A
	RETLW   $f       ; 0817, 340F
	RETLW   $d2      ; 0818, 34D2
	RETLW   $f       ; 0819, 340F
	NOP              ; 081A,   --
	NOP              ; 081B,   --
	NOP              ; 081C,   --
	NOP              ; 081D,   --
	NOP              ; 081E,   --
	NOP              ; 081F,   --

.org 0x960 
_L960:
	NOP              ; 0960,   --
	NOP              ; 0961,   --
	NOP              ; 0962,   --
	NOP              ; 0963,   --
	NOP              ; 0964,   --
	NOP              ; 0965,   --
	NOP              ; 0966,   --
	NOP              ; 0967,   --
	NOP              ; 0968,   --
	NOP              ; 0969,   --
	NOP              ; 096A,   --
	NOP              ; 096B,   --
	NOP              ; 096C,   --
	NOP              ; 096D,   --
	NOP              ; 096E,   --
	NOP              ; 096F,   --
	NOP              ; 0970,   --
	NOP              ; 0971,   --
	NOP              ; 0972,   --
	NOP              ; 0973,   --
	NOP              ; 0974,   --
	NOP              ; 0975,   --
	NOP              ; 0976,   --
	NOP              ; 0977,   --
	NOP              ; 0978,   --
	NOP              ; 0979,   --
	NOP              ; 097A,   --

.org 0x97B 
_L97B:
	CLRWDT           ; 097B, 0064
	CLRF    $b       ; 097C, 018B
	BCF     $3,$5    ; 097D, 1283
	BCF     $3,$6    ; 097E, 1303
	CLRF    $d       ; 097F, 018D
	BSF     $a,$3    ; 0980, 158A
	CALL    _LC5D    ; 0981, 245D
	BSF     $a,$3    ; 0982, 158A
	BCF     $a,$3    ; 0983, 118A
	CALL    _L366    ; 0984, 2366
	BCF     $a,$3    ; 0985, 118A
	GOTO    _L11     ; 0986, 2811

.org 0x987 
_L987:
	MOVLW   $20      ; 0987, 3020
	CLRF    $70      ; 0988, 01F0
	CLRF    $71      ; 0989, 01F1
	CLRF    $72      ; 098A, 01F2
	CLRF    $73      ; 098B, 01F3
	CLRF    $74      ; 098C, 01F4
	BCF     $3,$7    ; 098D, 1383
	MOVWF   $4       ; 098E, 0084
	MOVLW   $57      ; 098F, 3057
	BCF     $a,$3    ; 0990, 118A
	CALL    _L7F7    ; 0991, 27F7
	BSF     $a,$3    ; 0992, 158A
	MOVLW   $a0      ; 0993, 30A0
	MOVWF   $4       ; 0994, 0084
	MOVLW   $ae      ; 0995, 30AE
	BCF     $a,$3    ; 0996, 118A
	CALL    _L7F7    ; 0997, 27F7
	BSF     $3,$5    ; 0998, 1683
	MOVLW   $48      ; 0999, 3048
	CLRF    $2e      ; 099A, 01AE
	MOVWF   $2f      ; 099B, 00AF
	MOVLW   $e4      ; 099C, 30E4
	MOVWF   $30      ; 099D, 00B0
	MOVLW   $53      ; 099E, 3053
	MOVWF   $31      ; 099F, 00B1
	MOVLW   $80      ; 09A0, 3080
	MOVWF   $32      ; 09A1, 00B2
	MOVLW   $c0      ; 09A2, 30C0
	MOVWF   $33      ; 09A3, 00B3
	MOVLW   $ba      ; 09A4, 30BA
	MOVWF   $34      ; 09A5, 00B4
	MOVLW   $57      ; 09A6, 3057
	MOVWF   $35      ; 09A7, 00B5
	BCF     $3,$5    ; 09A8, 1283
	MOVLW   $23      ; 09A9, 3023
	MOVWF   $6c      ; 09AA, 00EC
	CLRF    $3       ; 09AB, 0183
	BSF     $a,$3    ; 09AC, 158A
	GOTO    _L97B    ; 09AD, 297B

.org 0x9AE 
_L9AE:
	MOVLW   $e       ; 09AE, 300E
	CLRF    $57      ; 09AF, 01D7
	INCF    $57,$1   ; 09B0, 0AD7
	BCF     $a,$3    ; 09B1, 118A
	CALL    _L29D    ; 09B2, 229D
	BSF     $a,$3    ; 09B3, 158A
	MOVF    $58,$0   ; 09B4, 0858
	BSF     $3,$5    ; 09B5, 1683
	BSF     $3,$6    ; 09B6, 1703
	MOVWF   $21      ; 09B7, 00A1
	BCF     $3,$5    ; 09B8, 1283
	BCF     $3,$6    ; 09B9, 1303
	MOVF    $57,$0   ; 09BA, 0857
	BSF     $3,$5    ; 09BB, 1683
	BSF     $3,$6    ; 09BC, 1703
	MOVWF   $20      ; 09BD, 00A0
	MOVF    $21,$0   ; 09BE, 0821
	BCF     $3,$5    ; 09BF, 1283
	BCF     $3,$6    ; 09C0, 1303
	MOVWF   $65      ; 09C1, 00E5
	BSF     $3,$5    ; 09C2, 1683
	BSF     $3,$6    ; 09C3, 1703
	MOVF    $20,$0   ; 09C4, 0820
	BCF     $3,$5    ; 09C5, 1283
	BCF     $3,$6    ; 09C6, 1303
	MOVWF   $64      ; 09C7, 00E4
	BCF     $a,$3    ; 09C8, 118A
	CALL    _L228    ; 09C9, 2228
	BSF     $a,$3    ; 09CA, 158A
	MOVF    $65,$0   ; 09CB, 0865
	BSF     $3,$5    ; 09CC, 1683
	BSF     $3,$6    ; 09CD, 1703
	MOVWF   $23      ; 09CE, 00A3
	BCF     $3,$5    ; 09CF, 1283
	BCF     $3,$6    ; 09D0, 1303
	MOVF    $64,$0   ; 09D1, 0864
	BSF     $3,$5    ; 09D2, 1683
	BSF     $3,$6    ; 09D3, 1703
	MOVWF   $22      ; 09D4, 00A2
	MOVF    $23,$0   ; 09D5, 0823
	BCF     $3,$5    ; 09D6, 1283
	BCF     $3,$6    ; 09D7, 1303
	MOVWF   $5f      ; 09D8, 00DF
	BSF     $3,$5    ; 09D9, 1683
	BSF     $3,$6    ; 09DA, 1703
	MOVF    $22,$0   ; 09DB, 0822
	BCF     $3,$5    ; 09DC, 1283
	BCF     $3,$6    ; 09DD, 1303
	MOVWF   $5e      ; 09DE, 00DE
	BCF     $a,$3    ; 09DF, 118A
	CALL    _L145    ; 09E0, 2145
	BSF     $a,$3    ; 09E1, 158A
	BSF     $3,$5    ; 09E2, 1683
	BSF     $3,$6    ; 09E3, 1703
	MOVWF   $24      ; 09E4, 00A4
	XORLW   $64      ; 09E5, 3A64
	BTFSS   $3,$2    ; 09E6, 1D03
	GOTO    _L9F4    ; 09E7, 29F4
	MOVLW   $10      ; 09E8, 3010
	SUBWF   $23,$0   ; 09E9, 0223
	MOVLW   $19      ; 09EA, 3019
	BTFSC   $3,$2    ; 09EB, 1903
	SUBWF   $22,$0   ; 09EC, 0222
	BTFSC   $3,$0    ; 09ED, 1803
	GOTO    _L9F4    ; 09EE, 29F4
	MOVLW   $2       ; 09EF, 3002
	SUBWF   $24,$0   ; 09F0, 0224
	BTFSS   $3,$0    ; 09F1, 1C03
	GOTO    _L9F4    ; 09F2, 29F4
	DECF    $24,$1   ; 09F3, 03A4

.org 0x9F4 
_L9F4:
	MOVF    $24,$0   ; 09F4, 0824
	RET              ; 09F5, 0008

.org 0x9F6 
_L9F6:
	MOVF    $74,$0   ; 09F6, 0874
	XORLW   $0       ; 09F7, 3A00
	BTFSC   $3,$2    ; 09F8, 1903
	GOTO    _L9FE    ; 09F9, 29FE
	XORLW   $1       ; 09FA, 3A01
	BTFSC   $3,$2    ; 09FB, 1903
	GOTO    _LA77    ; 09FC, 2A77
	GOTO    _LA8E    ; 09FD, 2A8E

.org 0x9FE 
_L9FE:
	MOVLW   $0       ; 09FE, 3000
	BCF     $a,$3    ; 09FF, 118A
	CALL    _L60D    ; 0A00, 260D
	BSF     $a,$3    ; 0A01, 158A
	INCF    $74,$1   ; 0A02, 0AF4
	CLRF    $3d      ; 0A03, 01BD
	CLRF    $70      ; 0A04, 01F0
	CLRF    $71      ; 0A05, 01F1
	GOTO    _LA74    ; 0A06, 2A74

.org 0xA07 
_LA07:
	MOVLW   $0       ; 0A07, 3000
	SUBWF   $71,$0   ; 0A08, 0271
	MOVLW   $32      ; 0A09, 3032
	BTFSC   $3,$2    ; 0A0A, 1903
	SUBWF   $70,$0   ; 0A0B, 0270
	BTFSC   $3,$0    ; 0A0C, 1803
	GOTO    _LA10    ; 0A0D, 2A10
	BSF     $25,$0   ; 0A0E, 1425
	GOTO    _LA1B    ; 0A0F, 2A1B

.org 0xA10 
_LA10:
	MOVLW   $0       ; 0A10, 3000
	SUBWF   $71,$0   ; 0A11, 0271
	MOVLW   $64      ; 0A12, 3064
	BTFSC   $3,$2    ; 0A13, 1903
	SUBWF   $70,$0   ; 0A14, 0270
	BTFSC   $3,$0    ; 0A15, 1803
	GOTO    _LA19    ; 0A16, 2A19
	BCF     $25,$0   ; 0A17, 1025
	GOTO    _LA1B    ; 0A18, 2A1B

.org 0xA19 
_LA19:
	CLRF    $70      ; 0A19, 01F0
	CLRF    $71      ; 0A1A, 01F1

.org 0xA1B 
_LA1B:
	MOVLW   $32      ; 0A1B, 3032
	SUBWF   $3c,$0   ; 0A1C, 023C
	BTFSC   $3,$0    ; 0A1D, 1803
	GOTO    _LA4F    ; 0A1E, 2A4F
	MOVLW   $0       ; 0A1F, 3000
	SUBWF   $73,$0   ; 0A20, 0273
	MOVLW   $3e      ; 0A21, 303E
	BTFSC   $3,$2    ; 0A22, 1903
	SUBWF   $72,$0   ; 0A23, 0272
	BTFSC   $3,$0    ; 0A24, 1803
	GOTO    _LA2B    ; 0A25, 2A2B
	BSF     $25,$1   ; 0A26, 14A5
	BCF     $25,$2   ; 0A27, 1125
	BCF     $25,$3   ; 0A28, 11A5
	BCF     $25,$4   ; 0A29, 1225
	RET              ; 0A2A, 0008

.org 0xA2B 
_LA2B:
	MOVLW   $0       ; 0A2B, 3000
	SUBWF   $73,$0   ; 0A2C, 0273
	MOVLW   $7c      ; 0A2D, 307C
	BTFSC   $3,$2    ; 0A2E, 1903
	SUBWF   $72,$0   ; 0A2F, 0272
	BTFSC   $3,$0    ; 0A30, 1803
	GOTO    _LA37    ; 0A31, 2A37

.org 0xA32 
_LA32:
	BSF     $25,$1   ; 0A32, 14A5
	BSF     $25,$2   ; 0A33, 1525
	BCF     $25,$3   ; 0A34, 11A5
	BCF     $25,$4   ; 0A35, 1225
	RET              ; 0A36, 0008

.org 0xA37 
_LA37:
	MOVLW   $0       ; 0A37, 3000
	SUBWF   $73,$0   ; 0A38, 0273
	MOVLW   $ba      ; 0A39, 30BA
	BTFSC   $3,$2    ; 0A3A, 1903
	SUBWF   $72,$0   ; 0A3B, 0272
	BTFSC   $3,$0    ; 0A3C, 1803
	GOTO    _LA43    ; 0A3D, 2A43

.org 0xA3E 
_LA3E:
	BSF     $25,$1   ; 0A3E, 14A5
	BSF     $25,$2   ; 0A3F, 1525
	BSF     $25,$3   ; 0A40, 15A5
	BCF     $25,$4   ; 0A41, 1225
	RET              ; 0A42, 0008

.org 0xA43 
_LA43:
	MOVLW   $0       ; 0A43, 3000
	SUBWF   $73,$0   ; 0A44, 0273
	MOVLW   $f8      ; 0A45, 30F8

.org 0xA46 
_LA46:
	BTFSC   $3,$2    ; 0A46, 1903
	SUBWF   $72,$0   ; 0A47, 0272
	BTFSC   $3,$0    ; 0A48, 1803
	GOTO    _LA74    ; 0A49, 2A74
	BSF     $25,$1   ; 0A4A, 14A5
	BSF     $25,$2   ; 0A4B, 1525
	BSF     $25,$3   ; 0A4C, 15A5
	BSF     $25,$4   ; 0A4D, 1625
	RET              ; 0A4E, 0008

.org 0xA4F 
_LA4F:
	MOVLW   $4b      ; 0A4F, 304B
	SUBWF   $3c,$0   ; 0A50, 023C
	BTFSC   $3,$0    ; 0A51, 1803
	GOTO    _LA65    ; 0A52, 2A65
	MOVLW   $0       ; 0A53, 3000
	SUBWF   $73,$0   ; 0A54, 0273
	MOVLW   $3e      ; 0A55, 303E
	BTFSC   $3,$2    ; 0A56, 1903
	SUBWF   $72,$0   ; 0A57, 0272
	BTFSS   $3,$0    ; 0A58, 1C03
	GOTO    _LA32    ; 0A59, 2A32
	MOVLW   $0       ; 0A5A, 3000
	SUBWF   $73,$0   ; 0A5B, 0273
	MOVLW   $7c      ; 0A5C, 307C
	BTFSC   $3,$2    ; 0A5D, 1903
	SUBWF   $72,$0   ; 0A5E, 0272
	BTFSS   $3,$0    ; 0A5F, 1C03
	GOTO    _LA3E    ; 0A60, 2A3E
	MOVLW   $0       ; 0A61, 3000
	SUBWF   $73,$0   ; 0A62, 0273
	MOVLW   $ba      ; 0A63, 30BA
	GOTO    _LA46    ; 0A64, 2A46

.org 0xA65 
_LA65:
	MOVLW   $64      ; 0A65, 3064
	SUBWF   $3c,$0   ; 0A66, 023C
	BTFSC   $3,$0    ; 0A67, 1803
	RET              ; 0A68, 0008
	MOVLW   $0       ; 0A69, 3000
	SUBWF   $73,$0   ; 0A6A, 0273
	MOVLW   $3e      ; 0A6B, 303E
	BTFSC   $3,$2    ; 0A6C, 1903
	SUBWF   $72,$0   ; 0A6D, 0272
	BTFSS   $3,$0    ; 0A6E, 1C03
	GOTO    _LA3E    ; 0A6F, 2A3E
	MOVLW   $0       ; 0A70, 3000
	SUBWF   $73,$0   ; 0A71, 0273
	MOVLW   $7c      ; 0A72, 307C
	GOTO    _LA46    ; 0A73, 2A46

.org 0xA74 
_LA74:
	CLRF    $72      ; 0A74, 01F2
	CLRF    $73      ; 0A75, 01F3
	RET              ; 0A76, 0008

.org 0xA77 
_LA77:
	INCF    $70,$1   ; 0A77, 0AF0
	BTFSC   $3,$2    ; 0A78, 1903
	INCF    $71,$1   ; 0A79, 0AF1
	INCF    $72,$1   ; 0A7A, 0AF2
	BTFSC   $3,$2    ; 0A7B, 1903
	INCF    $73,$1   ; 0A7C, 0AF3
	MOVLW   $2       ; 0A7D, 3002
	SUBWF   $3d,$0   ; 0A7E, 023D
	BTFSS   $3,$0    ; 0A7F, 1C03
	GOTO    _LA07    ; 0A80, 2A07
	MOVF    $3d,$0   ; 0A81, 083D
	XORLW   $2       ; 0A82, 3A02
	BTFSS   $3,$2    ; 0A83, 1D03
	GOTO    _LA8B    ; 0A84, 2A8B
	BSF     $25,$1   ; 0A85, 14A5
	BSF     $25,$2   ; 0A86, 1525
	BSF     $25,$3   ; 0A87, 15A5
	BSF     $25,$4   ; 0A88, 1625
	BSF     $25,$0   ; 0A89, 1425
	RET              ; 0A8A, 0008

.org 0xA8B 
_LA8B:
	MOVLW   $0       ; 0A8B, 3000
	BCF     $a,$3    ; 0A8C, 118A
	GOTO    _L60D    ; 0A8D, 2E0D

.org 0xA8E 
_LA8E:
	RET              ; 0A8E, 0008

.org 0xA8F 
_LA8F:
	CALL    _LB14    ; 0A8F, 2314
	BSF     $a,$3    ; 0A90, 158A
	DECFSZ  $4f,$0   ; 0A91, 0B4F
	GOTO    _LA94    ; 0A92, 2A94
	RET              ; 0A93, 0008

.org 0xA94 
_LA94:
	BTFSS   $42,$0   ; 0A94, 1C42
	GOTO    _LAA2    ; 0A95, 2AA2
	BTFSC   $42,$1   ; 0A96, 18C2
	GOTO    _LAB6    ; 0A97, 2AB6
	BSF     $42,$1   ; 0A98, 14C2
	DECFSZ  $4f,$0   ; 0A99, 0B4F
	GOTO    _LA9C    ; 0A9A, 2A9C
	RET              ; 0A9B, 0008

.org 0xA9C 
_LA9C:
	MOVLW   $2c      ; 0A9C, 302C
	MOVWF   $57      ; 0A9D, 00D7
	MOVLW   $1       ; 0A9E, 3001
	MOVWF   $58      ; 0A9F, 00D8
	MOVLW   $6       ; 0AA0, 3006
	GOTO    _LAB0    ; 0AA1, 2AB0

.org 0xAA2 
_LAA2:
	BTFSS   $42,$1   ; 0AA2, 1CC2
	GOTO    _LAB4    ; 0AA3, 2AB4
	BCF     $42,$1   ; 0AA4, 10C2
	BTFSS   $43,$4   ; 0AA5, 1E43
	GOTO    _LAAD    ; 0AA6, 2AAD
	MOVLW   $2c      ; 0AA7, 302C
	MOVWF   $57      ; 0AA8, 00D7
	MOVLW   $1       ; 0AA9, 3001
	MOVWF   $58      ; 0AAA, 00D8
	MOVLW   $2       ; 0AAB, 3002
	GOTO    _LAB0    ; 0AAC, 2AB0

.org 0xAAD 
_LAAD:
	MOVLW   $0       ; 0AAD, 3000
	CLRF    $57      ; 0AAE, 01D7
	CLRF    $58      ; 0AAF, 01D8

.org 0xAB0 
_LAB0:
	BCF     $a,$3    ; 0AB0, 118A
	CALL    _L53D    ; 0AB1, 253D
	BSF     $a,$3    ; 0AB2, 158A
	CLRF    $3d      ; 0AB3, 01BD

.org 0xAB4 
_LAB4:
	CLRF    $37      ; 0AB4, 01B7
	CLRF    $38      ; 0AB5, 01B8

.org 0xAB6 
_LAB6:
	BTFSS   $42,$1   ; 0AB6, 1CC2
	GOTO    _LAE4    ; 0AB7, 2AE4
	MOVLW   $10      ; 0AB8, 3010
	CLRF    $65      ; 0AB9, 01E5
	SUBWF   $28,$0   ; 0ABA, 0228
	MOVLW   $37      ; 0ABB, 3037
	BTFSC   $3,$2    ; 0ABC, 1903
	SUBWF   $27,$0   ; 0ABD, 0227
	BTFSS   $3,$0    ; 0ABE, 1C03
	GOTO    _LAC2    ; 0ABF, 2AC2
	CLRF    $65      ; 0AC0, 01E5
	INCF    $65,$1   ; 0AC1, 0AE5

.org 0xAC2 
_LAC2:
	MOVF    $65,$0   ; 0AC2, 0865
	BTFSC   $3,$2    ; 0AC3, 1903
	GOTO    _LAD4    ; 0AC4, 2AD4
	MOVLW   $17      ; 0AC5, 3017
	SUBWF   $38,$0   ; 0AC6, 0238
	MOVLW   $70      ; 0AC7, 3070
	BTFSC   $3,$2    ; 0AC8, 1903
	SUBWF   $37,$0   ; 0AC9, 0237
	BTFSC   $3,$0    ; 0ACA, 1803
	GOTO    _LAD0    ; 0ACB, 2AD0
	INCF    $37,$1   ; 0ACC, 0AB7
	BTFSC   $3,$2    ; 0ACD, 1903
	INCF    $38,$1   ; 0ACE, 0AB8
	GOTO    _LAE4    ; 0ACF, 2AE4

.org 0xAD0 
_LAD0:
	BTFSC   $42,$3   ; 0AD0, 19C2
	GOTO    _LAE4    ; 0AD1, 2AE4
	BSF     $42,$3   ; 0AD2, 15C2
	GOTO    _LAE4    ; 0AD3, 2AE4

.org 0xAD4 
_LAD4:
	MOVLW   $0       ; 0AD4, 3000
	SUBWF   $38,$0   ; 0AD5, 0238
	MOVLW   $65      ; 0AD6, 3065
	BTFSC   $3,$2    ; 0AD7, 1903
	SUBWF   $37,$0   ; 0AD8, 0237
	BTFSS   $3,$0    ; 0AD9, 1C03
	GOTO    _LAE2    ; 0ADA, 2AE2
	MOVLW   $64      ; 0ADB, 3064
	SUBWF   $37,$1   ; 0ADC, 02B7
	MOVLW   $0       ; 0ADD, 3000
	BTFSS   $3,$0    ; 0ADE, 1C03
	DECF    $38,$1   ; 0ADF, 03B8
	SUBWF   $38,$1   ; 0AE0, 02B8
	GOTO    _LAE4    ; 0AE1, 2AE4

.org 0xAE2 
_LAE2:
	CLRF    $37      ; 0AE2, 01B7
	CLRF    $38      ; 0AE3, 01B8

.org 0xAE4 
_LAE4:
	BTFSS   $42,$1   ; 0AE4, 1CC2
	RET              ; 0AE5, 0008
	MOVF    $3d,$1   ; 0AE6, 08BD
	BTFSS   $3,$2    ; 0AE7, 1D03
	GOTO    _LAFC    ; 0AE8, 2AFC
	MOVLW   $10      ; 0AE9, 3010
	INCF    $3d,$1   ; 0AEA, 0ABD
	BCF     $42,$3   ; 0AEB, 11C2
	CLRF    $37      ; 0AEC, 01B7
	CLRF    $38      ; 0AED, 01B8
	MOVWF   $35      ; 0AEE, 00B5
	MOVLW   $a4      ; 0AEF, 30A4
	MOVWF   $36      ; 0AF0, 00B6

.org 0xAF1 
_LAF1:
	MOVF    $3c,$0   ; 0AF1, 083C
	XORLW   $64      ; 0AF2, 3A64
	BTFSS   $3,$2    ; 0AF3, 1D03
	RET              ; 0AF4, 0008
	MOVLW   $4a      ; 0AF5, 304A
	MOVWF   $35      ; 0AF6, 00B5
	MOVLW   $1       ; 0AF7, 3001
	MOVWF   $36      ; 0AF8, 00B6
	MOVLW   $2       ; 0AF9, 3002
	MOVWF   $3d      ; 0AFA, 00BD
	RET              ; 0AFB, 0008

.org 0xAFC 
_LAFC:
	DECFSZ  $3d,$0   ; 0AFC, 0B3D
	GOTO    _LAFF    ; 0AFD, 2AFF
	GOTO    _LAF1    ; 0AFE, 2AF1

.org 0xAFF 
_LAFF:
	MOVF    $3d,$0   ; 0AFF, 083D
	XORLW   $2       ; 0B00, 3A02
	BTFSS   $3,$2    ; 0B01, 1D03
	RET              ; 0B02, 0008
	MOVF    $36,$0   ; 0B03, 0836
	IORWF   $35,$0   ; 0B04, 0435
	BTFSC   $3,$2    ; 0B05, 1903
	GOTO    _LB0D    ; 0B06, 2B0D
	MOVLW   $1       ; 0B07, 3001
	SUBWF   $35,$1   ; 0B08, 02B5
	MOVLW   $0       ; 0B09, 3000
	BTFSS   $3,$0    ; 0B0A, 1C03
	DECF    $36,$1   ; 0B0B, 03B6
	SUBWF   $36,$1   ; 0B0C, 02B6

.org 0xB0D 
_LB0D:
	MOVF    $36,$0   ; 0B0D, 0836
	IORWF   $35,$0   ; 0B0E, 0435
	BTFSS   $3,$2    ; 0B0F, 1D03
	RET              ; 0B10, 0008
	MOVLW   $3       ; 0B11, 3003
	MOVWF   $3d      ; 0B12, 00BD
	RET              ; 0B13, 0008

.org 0xB14 
_LB14:
	MOVLW   $c       ; 0B14, 300C
	CLRF    $57      ; 0B15, 01D7
	BCF     $a,$3    ; 0B16, 118A
	CALL    _L29D    ; 0B17, 229D
	BSF     $a,$3    ; 0B18, 158A
	MOVF    $58,$0   ; 0B19, 0858
	MOVWF   $2a      ; 0B1A, 00AA
	MOVF    $57,$0   ; 0B1B, 0857
	MOVWF   $29      ; 0B1C, 00A9
	MOVLW   $7       ; 0B1D, 3007
	SUBWF   $2a,$0   ; 0B1E, 022A
	MOVLW   $d1      ; 0B1F, 30D1
	BTFSC   $3,$2    ; 0B20, 1903
	SUBWF   $29,$0   ; 0B21, 0229
	BTFSS   $3,$0    ; 0B22, 1C03
	GOTO    _LB2C    ; 0B23, 2B2C
	MOVLW   $1e      ; 0B24, 301E
	SUBWF   $52,$0   ; 0B25, 0252
	BTFSC   $3,$0    ; 0B26, 1803
	GOTO    _LB2A    ; 0B27, 2B2A
	INCF    $52,$1   ; 0B28, 0AD2
	RET              ; 0B29, 0008

.org 0xB2A 
_LB2A:
	BCF     $42,$0   ; 0B2A, 1042
	RET              ; 0B2B, 0008

.org 0xB2C 
_LB2C:
	MOVF    $52,$0   ; 0B2C, 0852
	BTFSC   $3,$2    ; 0B2D, 1903
	GOTO    _LB31    ; 0B2E, 2B31
	DECF    $52,$1   ; 0B2F, 03D2
	RET              ; 0B30, 0008

.org 0xB31 
_LB31:
	BSF     $42,$0   ; 0B31, 1442
	RET              ; 0B32, 0008

.org 0xB33 
_LB33:
	CALL    _LB72    ; 0B33, 2372
	BSF     $a,$3    ; 0B34, 158A
	MOVWF   $5a      ; 0B35, 00DA
	MOVF    $4f,$0   ; 0B36, 084F
	XORLW   $d       ; 0B37, 3A0D
	BTFSS   $3,$2    ; 0B38, 1D03
	GOTO    _LB3E    ; 0B39, 2B3E
	MOVLW   $2       ; 0B3A, 3002
	SUBWF   $74,$0   ; 0B3B, 0274
	BTFSS   $3,$0    ; 0B3C, 1C03
	RET              ; 0B3D, 0008

.org 0xB3E 
_LB3E:
	MOVF    $4f,$0   ; 0B3E, 084F
	XORLW   $e       ; 0B3F, 3A0E
	BTFSS   $3,$2    ; 0B40, 1D03
	GOTO    _LB46    ; 0B41, 2B46
	MOVLW   $2       ; 0B42, 3002
	SUBWF   $74,$0   ; 0B43, 0274
	BTFSS   $3,$0    ; 0B44, 1C03
	RET              ; 0B45, 0008

.org 0xB46 
_LB46:
	DECFSZ  $4f,$0   ; 0B46, 0B4F
	GOTO    _LB49    ; 0B47, 2B49
	RET              ; 0B48, 0008

.org 0xB49 
_LB49:
	MOVF    $4f,$0   ; 0B49, 084F
	XORLW   $3       ; 0B4A, 3A03
	BTFSC   $3,$2    ; 0B4B, 1903
	RET              ; 0B4C, 0008
	DECFSZ  $5a,$0   ; 0B4D, 0B5A
	GOTO    _LB67    ; 0B4E, 2B67
	BTFSS   $43,$4   ; 0B4F, 1E43
	RET              ; 0B50, 0008
	MOVF    $4f,$0   ; 0B51, 084F
	XORLW   $2       ; 0B52, 3A02
	BTFSS   $3,$2    ; 0B53, 1D03
	GOTO    _LB61    ; 0B54, 2B61
	INCF    $4a,$1   ; 0B55, 0ACA
	MOVLW   $2       ; 0B56, 3002
	SUBWF   $4a,$0   ; 0B57, 024A
	BTFSC   $3,$0    ; 0B58, 1803
	CLRF    $4a      ; 0B59, 01CA
	MOVLW   $2c      ; 0B5A, 302C
	MOVWF   $57      ; 0B5B, 00D7
	MOVLW   $1       ; 0B5C, 3001
	MOVWF   $58      ; 0B5D, 00D8
	MOVLW   $2       ; 0B5E, 3002
	BCF     $a,$3    ; 0B5F, 118A
	GOTO    _L53D    ; 0B60, 2D3D

.org 0xB61 
_LB61:
	MOVLW   $c8      ; 0B61, 30C8
	MOVWF   $57      ; 0B62, 00D7
	MOVLW   $2       ; 0B63, 3002
	CLRF    $58      ; 0B64, 01D8
	BCF     $a,$3    ; 0B65, 118A
	GOTO    _L53D    ; 0B66, 2D3D

.org 0xB67 
_LB67:
	MOVF    $5a,$0   ; 0B67, 085A
	XORLW   $2       ; 0B68, 3A02
	BTFSC   $3,$2    ; 0B69, 1903
	BTFSS   $43,$4   ; 0B6A, 1E43
	RET              ; 0B6B, 0008
	MOVLW   $0       ; 0B6C, 3000
	MOVF    $4b,$1   ; 0B6D, 08CB
	BTFSC   $3,$2    ; 0B6E, 1903
	MOVLW   $1       ; 0B6F, 3001
	MOVWF   $4b      ; 0B70, 00CB
	RET              ; 0B71, 0008

.org 0xB72 
_LB72:
	CLRF    $57      ; 0B72, 01D7
	CALL    _LBC4    ; 0B73, 23C4
	BSF     $a,$3    ; 0B74, 158A
	MOVWF   $58      ; 0B75, 00D8
	GOTO    _LBB1    ; 0B76, 2BB1

.org 0xB77 
_LB77:
	DECFSZ  $58,$0   ; 0B77, 0B58
	GOTO    _LB7D    ; 0B78, 2B7D
	CLRF    $55      ; 0B79, 01D5
	CLRF    $54      ; 0B7A, 01D4
	INCF    $54,$1   ; 0B7B, 0AD4
	GOTO    _LBC2    ; 0B7C, 2BC2

.org 0xB7D 
_LB7D:
	MOVF    $58,$0   ; 0B7D, 0858
	MOVWF   $57      ; 0B7E, 00D7
	GOTO    _LBC2    ; 0B7F, 2BC2

.org 0xB80 
_LB80:
	DECFSZ  $58,$0   ; 0B80, 0B58
	GOTO    _LB86    ; 0B81, 2B86
	MOVLW   $2       ; 0B82, 3002

.org 0xB83 
_LB83:
	MOVWF   $54      ; 0B83, 00D4
	CLRF    $55      ; 0B84, 01D5
	GOTO    _LBC2    ; 0B85, 2BC2

.org 0xB86 
_LB86:
	MOVLW   $28      ; 0B86, 3028
	INCF    $55,$1   ; 0B87, 0AD5
	SUBWF   $55,$0   ; 0B88, 0255
	BTFSS   $3,$0    ; 0B89, 1C03
	GOTO    _LBC2    ; 0B8A, 2BC2
	CLRF    $57      ; 0B8B, 01D7
	INCF    $57,$1   ; 0B8C, 0AD7

.org 0xB8D 
_LB8D:
	CLRF    $54      ; 0B8D, 01D4
	GOTO    _LBC2    ; 0B8E, 2BC2

.org 0xB8F 
_LB8F:
	DECFSZ  $58,$0   ; 0B8F, 0B58
	GOTO    _LB93    ; 0B90, 2B93
	MOVLW   $3       ; 0B91, 3003
	GOTO    _LB83    ; 0B92, 2B83

.org 0xB93 
_LB93:
	MOVLW   $28      ; 0B93, 3028
	INCF    $55,$1   ; 0B94, 0AD5
	SUBWF   $55,$0   ; 0B95, 0255
	BTFSS   $3,$0    ; 0B96, 1C03
	GOTO    _LBC2    ; 0B97, 2BC2
	MOVLW   $2       ; 0B98, 3002
	GOTO    _LBAF    ; 0B99, 2BAF

.org 0xB9A 
_LB9A:
	DECFSZ  $58,$0   ; 0B9A, 0B58
	GOTO    _LB9E    ; 0B9B, 2B9E
	MOVLW   $4       ; 0B9C, 3004
	GOTO    _LB83    ; 0B9D, 2B83

.org 0xB9E 
_LB9E:
	MOVLW   $28      ; 0B9E, 3028
	INCF    $55,$1   ; 0B9F, 0AD5
	SUBWF   $55,$0   ; 0BA0, 0255
	BTFSS   $3,$0    ; 0BA1, 1C03
	GOTO    _LBC2    ; 0BA2, 2BC2
	MOVLW   $3       ; 0BA3, 3003
	GOTO    _LBAF    ; 0BA4, 2BAF

.org 0xBA5 
_LBA5:
	DECFSZ  $58,$0   ; 0BA5, 0B58
	GOTO    _LBA9    ; 0BA6, 2BA9
	MOVLW   $5       ; 0BA7, 3005
	GOTO    _LBAF    ; 0BA8, 2BAF

.org 0xBA9 
_LBA9:
	MOVLW   $28      ; 0BA9, 3028
	INCF    $55,$1   ; 0BAA, 0AD5
	SUBWF   $55,$0   ; 0BAB, 0255
	BTFSS   $3,$0    ; 0BAC, 1C03
	GOTO    _LBC2    ; 0BAD, 2BC2
	MOVLW   $4       ; 0BAE, 3004

.org 0xBAF 
_LBAF:
	MOVWF   $57      ; 0BAF, 00D7
	GOTO    _LB8D    ; 0BB0, 2B8D

.org 0xBB1 
_LBB1:
	MOVF    $54,$0   ; 0BB1, 0854
	XORLW   $0       ; 0BB2, 3A00
	BTFSC   $3,$2    ; 0BB3, 1903
	GOTO    _LB77    ; 0BB4, 2B77
	XORLW   $1       ; 0BB5, 3A01
	BTFSC   $3,$2    ; 0BB6, 1903
	GOTO    _LB80    ; 0BB7, 2B80
	XORLW   $3       ; 0BB8, 3A03
	BTFSC   $3,$2    ; 0BB9, 1903
	GOTO    _LB8F    ; 0BBA, 2B8F
	XORLW   $1       ; 0BBB, 3A01
	BTFSC   $3,$2    ; 0BBC, 1903
	GOTO    _LB9A    ; 0BBD, 2B9A
	XORLW   $7       ; 0BBE, 3A07
	BTFSC   $3,$2    ; 0BBF, 1903
	GOTO    _LBA5    ; 0BC0, 2BA5
	GOTO    _LBC2    ; 0BC1, 2BC2

.org 0xBC2 
_LBC2:
	MOVF    $57,$0   ; 0BC2, 0857
	RET              ; 0BC3, 0008

.org 0xBC4 
_LBC4:
	BTFSC   $5,$3    ; 0BC4, 1985
	GOTO    _LBD0    ; 0BC5, 2BD0
	MOVLW   $3       ; 0BC6, 3003
	SUBWF   $53,$0   ; 0BC7, 0253
	BTFSC   $3,$0    ; 0BC8, 1803
	GOTO    _LBCC    ; 0BC9, 2BCC
	INCF    $53,$1   ; 0BCA, 0AD3
	RETLW   $0       ; 0BCB, 3400

.org 0xBCC 
_LBCC:
	BTFSC   $42,$7   ; 0BCC, 1BC2
	RETLW   $0       ; 0BCD, 3400
	BSF     $42,$7   ; 0BCE, 17C2
	RETLW   $0       ; 0BCF, 3400

.org 0xBD0 
_LBD0:
	MOVF    $53,$0   ; 0BD0, 0853
	BTFSC   $3,$2    ; 0BD1, 1903
	GOTO    _LBD5    ; 0BD2, 2BD5
	DECF    $53,$1   ; 0BD3, 03D3
	RETLW   $0       ; 0BD4, 3400

.org 0xBD5 
_LBD5:
	BTFSS   $42,$7   ; 0BD5, 1FC2
	RETLW   $0       ; 0BD6, 3400
	MOVLW   $1       ; 0BD7, 3001
	BCF     $42,$7   ; 0BD8, 13C2
	RET              ; 0BD9, 0008

.org 0xBDA 
_LBDA:
	BCF     $3,$5    ; 0BDA, 1283
	BTFSS   $5,$6    ; 0BDB, 1F05
	GOTO    _LBE0    ; 0BDC, 2BE0
	CLRF    $50      ; 0BDD, 01D0
	INCF    $50,$1   ; 0BDE, 0AD0
	RET              ; 0BDF, 0008

.org 0xBE0 
_LBE0:
	MOVLW   $c8      ; 0BE0, 30C8
	BCF     $41,$2   ; 0BE1, 1141
	BSF     $3,$5    ; 0BE2, 1683
	MOVWF   $36      ; 0BE3, 00B6
	MOVLW   $0       ; 0BE4, 3000
	CLRF    $37      ; 0BE5, 01B7
	BCF     $a,$3    ; 0BE6, 118A
	CALL    _L60D    ; 0BE7, 260D
	BSF     $a,$3    ; 0BE8, 158A
	BCF     $d,$0    ; 0BE9, 100D
	CALL    _LC36    ; 0BEA, 2436
	BSF     $a,$3    ; 0BEB, 158A
	BTFSC   $5,$3    ; 0BEC, 1985
	GOTO    _LBF4    ; 0BED, 2BF4
	BSF     $5,$3    ; 0BEE, 1585
	BSF     $3,$5    ; 0BEF, 1683
	MOVF    $6,$0    ; 0BF0, 0806
	ANDLW   $f       ; 0BF1, 390F
	IORLW   $90      ; 0BF2, 3890
	MOVWF   $6       ; 0BF3, 0086

.org 0xBF4 
_LBF4:
	BSF     $3,$5    ; 0BF4, 1683
	MOVF    $8,$0    ; 0BF5, 0808
	ANDLW   $f0      ; 0BF6, 39F0
	IORLW   $9       ; 0BF7, 3809
	MOVWF   $f       ; 0BF8, 008F
	BCF     $3,$5    ; 0BF9, 1283
	BSF     $6,$6    ; 0BFA, 1706
	BSF     $3,$5    ; 0BFB, 1683
	MOVF    $7,$0    ; 0BFC, 0807
	ANDLW   $f       ; 0BFD, 390F
	IORLW   $90      ; 0BFE, 3890
	MOVWF   $e       ; 0BFF, 008E
	BCF     $3,$5    ; 0C00, 1283
	BSF     $6,$5    ; 0C01, 1686
	BSF     $11,$6   ; 0C02, 1711
	BSF     $14,$6   ; 0C03, 1714
	BSF     $15,$4   ; 0C04, 1615
	BCF     $18,$3   ; 0C05, 1198
	CLRF    $b       ; 0C06, 018B
	CLRF    $d       ; 0C07, 018D
	BSF     $f,$4    ; 0C08, 160F
	CALL    _LC25    ; 0C09, 2425
	BSF     $a,$3    ; 0C0A, 158A
	SLEEP            ; 0C0B, 0063
	BCF     $3,$5    ; 0C0C, 1283
	BCF     $3,$6    ; 0C0D, 1303
	BCF     $f,$4    ; 0C0E, 120F
	CALL    _LC25    ; 0C0F, 2425
	BSF     $a,$3    ; 0C10, 158A
	CALL    _LC5D    ; 0C11, 245D
	BSF     $a,$3    ; 0C12, 158A
	CALL    _LC25    ; 0C13, 2425
	BSF     $a,$3    ; 0C14, 158A
	CALL    _LC25    ; 0C15, 2425
	BSF     $a,$3    ; 0C16, 158A
	CALL    _LC25    ; 0C17, 2425
	BSF     $a,$3    ; 0C18, 158A
	CALL    _LC25    ; 0C19, 2425
	BSF     $a,$3    ; 0C1A, 158A
	CALL    _LC25    ; 0C1B, 2425
	MOVLW   $0       ; 0C1C, 3000
	BCF     $a,$3    ; 0C1D, 118A
	CALL    _L60D    ; 0C1E, 260D
	CLRF    $50      ; 0C1F, 01D0
	INCF    $50,$1   ; 0C20, 0AD0
	BCF     $41,$2   ; 0C21, 1141
	CLRF    $3f      ; 0C22, 01BF
	BCF     $a,$3    ; 0C23, 118A
	GOTO    _L316    ; 0C24, 2B16

.org 0xC25 
_LC25:
	NOP              ; 0C25, 0000
	NOP              ; 0C26, 0000
	NOP              ; 0C27, 0000
	NOP              ; 0C28, 0000
	NOP              ; 0C29, 0000
	NOP              ; 0C2A, 0000
	NOP              ; 0C2B, 0000
	NOP              ; 0C2C, 0000
	NOP              ; 0C2D, 0000
	NOP              ; 0C2E, 0000
	NOP              ; 0C2F, 0000
	NOP              ; 0C30, 0000
	NOP              ; 0C31, 0000
	NOP              ; 0C32, 0000
	NOP              ; 0C33, 0000
	NOP              ; 0C34, 0000
	RET              ; 0C35, 0008

.org 0xC36 
_LC36:
	MOVLW   $7a      ; 0C36, 307A
	MOVWF   $5       ; 0C37, 0085
	MOVLW   $1c      ; 0C38, 301C
	BSF     $3,$5    ; 0C39, 1683
	MOVWF   $8       ; 0C3A, 0088
	MOVLW   $13      ; 0C3B, 3013
	MOVWF   $7       ; 0C3C, 0087
	MOVLW   $81      ; 0C3D, 3081
	MOVWF   $6       ; 0C3E, 0086
	MOVLW   $31      ; 0C3F, 3031
	MOVWF   $5       ; 0C40, 0085
	MOVLW   $7f      ; 0C41, 307F
	BCF     $3,$5    ; 0C42, 1283
	MOVWF   $6       ; 0C43, 0086
	MOVLW   $13      ; 0C44, 3013
	BSF     $3,$5    ; 0C45, 1683
	MOVWF   $f       ; 0C46, 008F
	MOVLW   $31      ; 0C47, 3031
	MOVWF   $e       ; 0C48, 008E
	MOVLW   $13      ; 0C49, 3013
	MOVWF   $d       ; 0C4A, 008D
	MOVLW   $11      ; 0C4B, 3011
	MOVWF   $c       ; 0C4C, 008C
	BCF     $3,$5    ; 0C4D, 1283
	CLRF    $7       ; 0C4E, 0187
	BSF     $3,$5    ; 0C4F, 1683
	MOVWF   $10      ; 0C50, 0090
	MOVLW   $d8      ; 0C51, 30D8
	BCF     $3,$5    ; 0C52, 1283
	BSF     $3,$6    ; 0C53, 1703
	ANDWF   $5,$1    ; 0C54, 0585
	MOVLW   $f8      ; 0C55, 30F8
	BCF     $3,$6    ; 0C56, 1303
	ANDWF   $18,$1   ; 0C57, 0598
	MOVLW   $5       ; 0C58, 3005
	IORWF   $18,$1   ; 0C59, 0498
	MOVLW   $3f      ; 0C5A, 303F
	ANDWF   $19,$1   ; 0C5B, 0599
	RET              ; 0C5C, 0008

.org 0xC5D 
_LC5D:
	CALL    _LC74    ; 0C5D, 2474
	BSF     $a,$3    ; 0C5E, 158A
	CALL    _LC64    ; 0C5F, 2464
	BSF     $a,$3    ; 0C60, 158A
	CALL    _LC36    ; 0C61, 2436
	BSF     $a,$3    ; 0C62, 158A
	GOTO    _LC85    ; 0C63, 2C85

.org 0xC64 
_LC64:
	BCF     $3,$5    ; 0C64, 1283
	BCF     $3,$6    ; 0C65, 1303
	BSF     $11,$6   ; 0C66, 1711
	BCF     $b,$4    ; 0C67, 120B
	BCF     $c,$4    ; 0C68, 120C
	BCF     $11,$4   ; 0C69, 1211
	MOVLW   $f0      ; 0C6A, 30F0
	ANDWF   $11,$1   ; 0C6B, 0591
	MOVLW   $3       ; 0C6C, 3003
	IORWF   $11,$1   ; 0C6D, 0491
	MOVLW   $ce      ; 0C6E, 30CE
	MOVWF   $1       ; 0C6F, 0081
	MOVWF   $10      ; 0C70, 0090
	BSF     $b,$4    ; 0C71, 160B
	BCF     $11,$6   ; 0C72, 1311
	RET              ; 0C73, 0008

.org 0xC74 
_LC74:
	BCF     $3,$5    ; 0C74, 1283
	BCF     $3,$6    ; 0C75, 1303
	MOVF    $f,$0    ; 0C76, 080F
	ANDLW   $fc      ; 0C77, 39FC
	IORLW   $3       ; 0C78, 3803
	MOVWF   $f       ; 0C79, 008F
	CALL    _LC25    ; 0C7A, 2425
	BSF     $a,$3    ; 0C7B, 158A
	BCF     $3,$5    ; 0C7C, 1283
	BCF     $3,$6    ; 0C7D, 1303
	BCF     $f,$3    ; 0C7E, 118F
	CALL    _LC25    ; 0C7F, 2425
	BSF     $a,$3    ; 0C80, 158A
	BCF     $3,$5    ; 0C81, 1283
	BCF     $3,$6    ; 0C82, 1303
	BSF     $f,$2    ; 0C83, 150F
	GOTO    _LC25    ; 0C84, 2C25

.org 0xC85 
_LC85:
	BCF     $d,$0    ; 0C85, 100D
	BCF     $e,$0    ; 0C86, 100E
	BSF     $16,$6   ; 0C87, 1716
	BSF     $16,$5   ; 0C88, 1696
	BSF     $16,$4   ; 0C89, 1616
	MOVLW   $f3      ; 0C8A, 30F3
	BSF     $3,$5    ; 0C8B, 1683
	ANDWF   $1,$1    ; 0C8C, 0581
	MOVLW   $c       ; 0C8D, 300C
	IORWF   $1,$1    ; 0C8E, 0481
	CLRWDT           ; 0C8F, 0064
	BCF     $b,$3    ; 0C90, 118B
	BCF     $3,$5    ; 0C91, 1283
	MOVLW   $fc      ; 0C92, 30FC
	BCF     $3,$6    ; 0C93, 1303
	BCF     $c,$3    ; 0C94, 118C
	BSF     $3,$5    ; 0C95, 1683
	ANDWF   $1,$1    ; 0C96, 0581
	MOVLW   $3       ; 0C97, 3003
	IORWF   $1,$1    ; 0C98, 0481
	RET              ; 0C99, 0008

.org 0xC9A 
_LC9A:
	MOVF    $74,$0   ; 0C9A, 0874
	XORLW   $0       ; 0C9B, 3A00
	BTFSC   $3,$2    ; 0C9C, 1903
	GOTO    _LCA2    ; 0C9D, 2CA2
	XORLW   $1       ; 0C9E, 3A01
	BTFSC   $3,$2    ; 0C9F, 1903
	GOTO    _LCAE    ; 0CA0, 2CAE
	GOTO    _LDA5    ; 0CA1, 2DA5

.org 0xCA2 
_LCA2:
	MOVLW   $0       ; 0CA2, 3000
	BCF     $a,$3    ; 0CA3, 118A
	CALL    _L60D    ; 0CA4, 260D
	INCF    $74,$1   ; 0CA5, 0AF4
	CLRF    $70      ; 0CA6, 01F0
	CLRF    $71      ; 0CA7, 01F1
	CLRF    $72      ; 0CA8, 01F2
	CLRF    $73      ; 0CA9, 01F3
	BSF     $3,$5    ; 0CAA, 1683
	CLRF    $2a      ; 0CAB, 01AA
	CLRF    $2b      ; 0CAC, 01AB
	RET              ; 0CAD, 0008

.org 0xCAE 
_LCAE:
	INCF    $70,$1   ; 0CAE, 0AF0
	BTFSC   $3,$2    ; 0CAF, 1903
	INCF    $71,$1   ; 0CB0, 0AF1
	INCF    $72,$1   ; 0CB1, 0AF2
	BTFSC   $3,$2    ; 0CB2, 1903
	INCF    $73,$1   ; 0CB3, 0AF3
	BTFSC   $41,$3   ; 0CB4, 19C1
	GOTO    _LCBA    ; 0CB5, 2CBA
	BSF     $3,$5    ; 0CB6, 1683
	INCF    $2a,$1   ; 0CB7, 0AAA
	BTFSC   $3,$2    ; 0CB8, 1903
	INCF    $2b,$1   ; 0CB9, 0AAB

.org 0xCBA 
_LCBA:
	MOVLW   $0       ; 0CBA, 3000
	SUBWF   $71,$0   ; 0CBB, 0271
	MOVLW   $32      ; 0CBC, 3032
	BTFSC   $3,$2    ; 0CBD, 1903
	SUBWF   $70,$0   ; 0CBE, 0270
	BTFSC   $3,$0    ; 0CBF, 1803
	GOTO    _LCC5    ; 0CC0, 2CC5
	BCF     $3,$5    ; 0CC1, 1283
	BCF     $21,$1   ; 0CC2, 10A1
	BSF     $21,$0   ; 0CC3, 1421
	GOTO    _LD2A    ; 0CC4, 2D2A

.org 0xCC5 
_LCC5:
	MOVLW   $0       ; 0CC5, 3000
	SUBWF   $71,$0   ; 0CC6, 0271
	MOVLW   $64      ; 0CC7, 3064
	BTFSC   $3,$2    ; 0CC8, 1903
	SUBWF   $70,$0   ; 0CC9, 0270
	BTFSC   $3,$0    ; 0CCA, 1803
	GOTO    _LCD0    ; 0CCB, 2CD0
	BCF     $3,$5    ; 0CCC, 1283
	BCF     $21,$0   ; 0CCD, 1021
	BSF     $22,$4   ; 0CCE, 1622
	GOTO    _LD2A    ; 0CCF, 2D2A

.org 0xCD0 
_LCD0:
	MOVLW   $0       ; 0CD0, 3000
	SUBWF   $71,$0   ; 0CD1, 0271
	MOVLW   $96      ; 0CD2, 3096
	BTFSC   $3,$2    ; 0CD3, 1903
	SUBWF   $70,$0   ; 0CD4, 0270
	BTFSC   $3,$0    ; 0CD5, 1803
	GOTO    _LCDB    ; 0CD6, 2CDB
	BCF     $3,$5    ; 0CD7, 1283
	BCF     $22,$4   ; 0CD8, 1222
	BSF     $22,$3   ; 0CD9, 15A2
	GOTO    _LD2A    ; 0CDA, 2D2A

.org 0xCDB 
_LCDB:
	MOVLW   $0       ; 0CDB, 3000
	SUBWF   $71,$0   ; 0CDC, 0271
	MOVLW   $c8      ; 0CDD, 30C8
	BTFSC   $3,$2    ; 0CDE, 1903
	SUBWF   $70,$0   ; 0CDF, 0270
	BTFSC   $3,$0    ; 0CE0, 1803
	GOTO    _LCE6    ; 0CE1, 2CE6
	BCF     $3,$5    ; 0CE2, 1283
	BCF     $22,$3   ; 0CE3, 11A2
	BSF     $22,$2   ; 0CE4, 1522
	GOTO    _LD2A    ; 0CE5, 2D2A

.org 0xCE6 
_LCE6:
	MOVLW   $0       ; 0CE6, 3000
	SUBWF   $71,$0   ; 0CE7, 0271
	MOVLW   $fa      ; 0CE8, 30FA
	BTFSC   $3,$2    ; 0CE9, 1903
	SUBWF   $70,$0   ; 0CEA, 0270
	BTFSC   $3,$0    ; 0CEB, 1803
	GOTO    _LCF1    ; 0CEC, 2CF1
	BCF     $3,$5    ; 0CED, 1283
	BCF     $22,$2   ; 0CEE, 1122
	BSF     $22,$1   ; 0CEF, 14A2
	GOTO    _LD2A    ; 0CF0, 2D2A

.org 0xCF1 
_LCF1:
	MOVLW   $1       ; 0CF1, 3001
	SUBWF   $71,$0   ; 0CF2, 0271
	MOVLW   $2c      ; 0CF3, 302C
	BTFSC   $3,$2    ; 0CF4, 1903
	SUBWF   $70,$0   ; 0CF5, 0270
	BTFSC   $3,$0    ; 0CF6, 1803
	GOTO    _LCFC    ; 0CF7, 2CFC
	BCF     $3,$5    ; 0CF8, 1283
	BCF     $22,$1   ; 0CF9, 10A2
	BSF     $22,$0   ; 0CFA, 1422
	GOTO    _LD2A    ; 0CFB, 2D2A

.org 0xCFC 
_LCFC:
	MOVLW   $1       ; 0CFC, 3001
	SUBWF   $71,$0   ; 0CFD, 0271
	MOVLW   $5e      ; 0CFE, 305E
	BTFSC   $3,$2    ; 0CFF, 1903
	SUBWF   $70,$0   ; 0D00, 0270
	BTFSC   $3,$0    ; 0D01, 1803
	GOTO    _LD07    ; 0D02, 2D07
	BCF     $3,$5    ; 0D03, 1283
	BCF     $22,$0   ; 0D04, 1022
	BSF     $21,$4   ; 0D05, 1621
	GOTO    _LD2A    ; 0D06, 2D2A

.org 0xD07 
_LD07:
	MOVLW   $1       ; 0D07, 3001
	SUBWF   $71,$0   ; 0D08, 0271
	MOVLW   $90      ; 0D09, 3090
	BTFSC   $3,$2    ; 0D0A, 1903
	SUBWF   $70,$0   ; 0D0B, 0270
	BTFSC   $3,$0    ; 0D0C, 1803
	GOTO    _LD12    ; 0D0D, 2D12
	BCF     $3,$5    ; 0D0E, 1283
	BCF     $21,$4   ; 0D0F, 1221
	BSF     $21,$3   ; 0D10, 15A1
	GOTO    _LD2A    ; 0D11, 2D2A

.org 0xD12 
_LD12:
	MOVLW   $1       ; 0D12, 3001
	SUBWF   $71,$0   ; 0D13, 0271
	MOVLW   $c2      ; 0D14, 30C2
	BTFSC   $3,$2    ; 0D15, 1903
	SUBWF   $70,$0   ; 0D16, 0270
	BTFSC   $3,$0    ; 0D17, 1803
	GOTO    _LD1D    ; 0D18, 2D1D
	BCF     $3,$5    ; 0D19, 1283
	BCF     $21,$3   ; 0D1A, 11A1
	BSF     $21,$2   ; 0D1B, 1521
	GOTO    _LD2A    ; 0D1C, 2D2A

.org 0xD1D 
_LD1D:
	MOVLW   $1       ; 0D1D, 3001
	SUBWF   $71,$0   ; 0D1E, 0271
	MOVLW   $f4      ; 0D1F, 30F4
	BTFSC   $3,$2    ; 0D20, 1903
	SUBWF   $70,$0   ; 0D21, 0270
	BTFSC   $3,$0    ; 0D22, 1803
	GOTO    _LD28    ; 0D23, 2D28
	BCF     $3,$5    ; 0D24, 1283
	BCF     $21,$2   ; 0D25, 1121
	BSF     $21,$1   ; 0D26, 14A1
	GOTO    _LD2A    ; 0D27, 2D2A

.org 0xD28 
_LD28:
	CLRF    $70      ; 0D28, 01F0
	CLRF    $71      ; 0D29, 01F1

.org 0xD2A 
_LD2A:
	MOVLW   $0       ; 0D2A, 3000
	SUBWF   $73,$0   ; 0D2B, 0273
	MOVLW   $3e      ; 0D2C, 303E
	BTFSC   $3,$2    ; 0D2D, 1903
	SUBWF   $72,$0   ; 0D2E, 0272
	BTFSC   $3,$0    ; 0D2F, 1803
	GOTO    _LD35    ; 0D30, 2D35
	BCF     $3,$5    ; 0D31, 1283
	BCF     $24,$2   ; 0D32, 1124
	BSF     $23,$0   ; 0D33, 1423
	GOTO    _LD84    ; 0D34, 2D84

.org 0xD35 
_LD35:
	MOVLW   $0       ; 0D35, 3000
	SUBWF   $73,$0   ; 0D36, 0273
	MOVLW   $7c      ; 0D37, 307C
	BTFSC   $3,$2    ; 0D38, 1903
	SUBWF   $72,$0   ; 0D39, 0272
	BTFSC   $3,$0    ; 0D3A, 1803
	GOTO    _LD40    ; 0D3B, 2D40
	BCF     $3,$5    ; 0D3C, 1283
	BCF     $23,$0   ; 0D3D, 1023
	BSF     $23,$1   ; 0D3E, 14A3
	GOTO    _LD84    ; 0D3F, 2D84

.org 0xD40 
_LD40:
	MOVLW   $0       ; 0D40, 3000
	SUBWF   $73,$0   ; 0D41, 0273
	MOVLW   $ba      ; 0D42, 30BA
	BTFSC   $3,$2    ; 0D43, 1903
	SUBWF   $72,$0   ; 0D44, 0272
	BTFSC   $3,$0    ; 0D45, 1803
	GOTO    _LD4B    ; 0D46, 2D4B
	BCF     $3,$5    ; 0D47, 1283
	BCF     $23,$1   ; 0D48, 10A3
	BSF     $23,$2   ; 0D49, 1523
	GOTO    _LD84    ; 0D4A, 2D84

.org 0xD4B 
_LD4B:
	MOVLW   $0       ; 0D4B, 3000
	SUBWF   $73,$0   ; 0D4C, 0273
	MOVLW   $f8      ; 0D4D, 30F8
	BTFSC   $3,$2    ; 0D4E, 1903
	SUBWF   $72,$0   ; 0D4F, 0272
	BTFSC   $3,$0    ; 0D50, 1803
	GOTO    _LD56    ; 0D51, 2D56
	BCF     $3,$5    ; 0D52, 1283
	BCF     $23,$2   ; 0D53, 1123
	BSF     $23,$3   ; 0D54, 15A3
	GOTO    _LD84    ; 0D55, 2D84

.org 0xD56 
_LD56:
	MOVLW   $1       ; 0D56, 3001
	SUBWF   $73,$0   ; 0D57, 0273
	MOVLW   $36      ; 0D58, 3036
	BTFSC   $3,$2    ; 0D59, 1903
	SUBWF   $72,$0   ; 0D5A, 0272
	BTFSC   $3,$0    ; 0D5B, 1803
	GOTO    _LD61    ; 0D5C, 2D61
	BCF     $3,$5    ; 0D5D, 1283
	BCF     $23,$3   ; 0D5E, 11A3
	BSF     $23,$4   ; 0D5F, 1623
	GOTO    _LD84    ; 0D60, 2D84

.org 0xD61 
_LD61:
	MOVLW   $1       ; 0D61, 3001
	SUBWF   $73,$0   ; 0D62, 0273
	MOVLW   $74      ; 0D63, 3074
	BTFSC   $3,$2    ; 0D64, 1903
	SUBWF   $72,$0   ; 0D65, 0272
	BTFSC   $3,$0    ; 0D66, 1803
	GOTO    _LD6C    ; 0D67, 2D6C
	BCF     $3,$5    ; 0D68, 1283
	BCF     $23,$4   ; 0D69, 1223
	BSF     $24,$0   ; 0D6A, 1424
	GOTO    _LD84    ; 0D6B, 2D84

.org 0xD6C 
_LD6C:
	MOVLW   $1       ; 0D6C, 3001
	SUBWF   $73,$0   ; 0D6D, 0273
	MOVLW   $b2      ; 0D6E, 30B2
	BTFSC   $3,$2    ; 0D6F, 1903
	SUBWF   $72,$0   ; 0D70, 0272
	BTFSC   $3,$0    ; 0D71, 1803
	GOTO    _LD77    ; 0D72, 2D77
	BCF     $3,$5    ; 0D73, 1283
	BCF     $24,$0   ; 0D74, 1024
	BSF     $24,$1   ; 0D75, 14A4
	GOTO    _LD84    ; 0D76, 2D84

.org 0xD77 
_LD77:
	MOVLW   $1       ; 0D77, 3001
	SUBWF   $73,$0   ; 0D78, 0273
	MOVLW   $f0      ; 0D79, 30F0
	BTFSC   $3,$2    ; 0D7A, 1903
	SUBWF   $72,$0   ; 0D7B, 0272
	BTFSC   $3,$0    ; 0D7C, 1803
	GOTO    _LD82    ; 0D7D, 2D82
	BCF     $3,$5    ; 0D7E, 1283
	BCF     $24,$1   ; 0D7F, 10A4
	BSF     $24,$2   ; 0D80, 1524
	GOTO    _LD84    ; 0D81, 2D84

.org 0xD82 
_LD82:
	CLRF    $72      ; 0D82, 01F2
	CLRF    $73      ; 0D83, 01F3

.org 0xD84 
_LD84:
	BCF     $3,$5    ; 0D84, 1283
	MOVF    $4a,$1   ; 0D85, 08CA
	BTFSS   $3,$2    ; 0D86, 1D03
	GOTO    _LD90    ; 0D87, 2D90
	BSF     $20,$0   ; 0D88, 1420
	BSF     $20,$1   ; 0D89, 14A0
	BSF     $20,$2   ; 0D8A, 1520
	BCF     $20,$3   ; 0D8B, 11A0
	BCF     $20,$4   ; 0D8C, 1220
	BCF     $24,$4   ; 0D8D, 1224
	BCF     $42,$6   ; 0D8E, 1342
	GOTO    _LD97    ; 0D8F, 2D97

.org 0xD90 
_LD90:
	BSF     $20,$3   ; 0D90, 15A0
	BSF     $20,$4   ; 0D91, 1620
	BSF     $24,$4   ; 0D92, 1624
	BCF     $20,$0   ; 0D93, 1020
	BCF     $20,$1   ; 0D94, 10A0
	BCF     $20,$2   ; 0D95, 1120
	BSF     $42,$6   ; 0D96, 1742

.org 0xD97 
_LD97:
	MOVLW   $1       ; 0D97, 3001
	BSF     $3,$5    ; 0D98, 1683
	SUBWF   $2b,$0   ; 0D99, 022B
	MOVLW   $2c      ; 0D9A, 302C
	BTFSC   $3,$2    ; 0D9B, 1903
	SUBWF   $2a,$0   ; 0D9C, 022A
	BTFSS   $3,$0    ; 0D9D, 1C03
	RET              ; 0D9E, 0008
	BCF     $3,$5    ; 0D9F, 1283
	MOVLW   $4       ; 0DA0, 3004
	CLRF    $57      ; 0DA1, 01D7
	CLRF    $58      ; 0DA2, 01D8
	BCF     $a,$3    ; 0DA3, 118A
	GOTO    _L53D    ; 0DA4, 2D3D

.org 0xDA5 
_LDA5:
	RET              ; 0DA5, 0008

.org 0xDA6 
_LDA6:
	BTFSS   $c,$4    ; 0DA6, 1E0C
	GOTO    _LDE0    ; 0DA7, 2DE0
	BCF     $c,$4    ; 0DA8, 120C
	CALL    _LE5E    ; 0DA9, 265E
	BSF     $a,$3    ; 0DAA, 158A
	CALL    _LDEC    ; 0DAB, 25EC
	BSF     $a,$3    ; 0DAC, 158A
	MOVF    $4d,$0   ; 0DAD, 084D
	XORLW   $ff      ; 0DAE, 3AFF
	BTFSS   $3,$2    ; 0DAF, 1D03
	INCF    $4d,$1   ; 0DB0, 0ACD
	MOVF    $4d,$0   ; 0DB1, 084D
	XORLW   $14      ; 0DB2, 3A14
	BTFSS   $3,$2    ; 0DB3, 1D03
	GOTO    _LDE0    ; 0DB4, 2DE0
	CLRF    $4d      ; 0DB5, 01CD
	BSF     $44,$5   ; 0DB6, 16C4
	MOVF    $4e,$0   ; 0DB7, 084E
	XORLW   $ff      ; 0DB8, 3AFF
	BTFSS   $3,$2    ; 0DB9, 1D03
	INCF    $4e,$1   ; 0DBA, 0ACE
	MOVF    $4e,$0   ; 0DBB, 084E
	XORLW   $2       ; 0DBC, 3A02
	BTFSS   $3,$2    ; 0DBD, 1D03
	GOTO    _LDC1    ; 0DBE, 2DC1
	CLRF    $4e      ; 0DBF, 01CE
	BSF     $44,$6   ; 0DC0, 1744

.org 0xDC1 
_LDC1:
	MOVF    $4c,$0   ; 0DC1, 084C
	XORLW   $ff      ; 0DC2, 3AFF
	BTFSS   $3,$2    ; 0DC3, 1D03
	INCF    $4c,$1   ; 0DC4, 0ACC
	MOVF    $4c,$0   ; 0DC5, 084C
	XORLW   $a       ; 0DC6, 3A0A
	BTFSS   $3,$2    ; 0DC7, 1D03
	GOTO    _LDE0    ; 0DC8, 2DE0
	CLRF    $4c      ; 0DC9, 01CC
	BSF     $44,$7   ; 0DCA, 17C4
	MOVF    $2e,$0   ; 0DCB, 082E
	IORWF   $2d,$0   ; 0DCC, 042D
	BTFSC   $3,$2    ; 0DCD, 1903
	GOTO    _LDD5    ; 0DCE, 2DD5
	MOVLW   $1       ; 0DCF, 3001
	SUBWF   $2d,$1   ; 0DD0, 02AD
	MOVLW   $0       ; 0DD1, 3000
	BTFSS   $3,$0    ; 0DD2, 1C03
	DECF    $2e,$1   ; 0DD3, 03AE
	SUBWF   $2e,$1   ; 0DD4, 02AE

.org 0xDD5 
_LDD5:
	BSF     $3,$5    ; 0DD5, 1683
	MOVF    $37,$0   ; 0DD6, 0837
	IORWF   $36,$0   ; 0DD7, 0436
	BTFSC   $3,$2    ; 0DD8, 1903
	GOTO    _LDE0    ; 0DD9, 2DE0
	MOVLW   $1       ; 0DDA, 3001
	SUBWF   $36,$1   ; 0DDB, 02B6
	MOVLW   $0       ; 0DDC, 3000
	BTFSS   $3,$0    ; 0DDD, 1C03
	DECF    $37,$1   ; 0DDE, 03B7
	SUBWF   $37,$1   ; 0DDF, 02B7

.org 0xDE0 
_LDE0:
	MOVF    $79,$0   ; 0DE0, 0879
	BCF     $3,$5    ; 0DE1, 1283
	MOVWF   $7f      ; 0DE2, 00FF
	MOVF    $78,$0   ; 0DE3, 0878
	MOVWF   $a       ; 0DE4, 008A
	MOVF    $77,$0   ; 0DE5, 0877
	MOVWF   $4       ; 0DE6, 0084
	SWAPF   $76,$0   ; 0DE7, 0E76
	MOVWF   $3       ; 0DE8, 0083
	SWAPF   $7e,$1   ; 0DE9, 0EFE
	SWAPF   $7e,$0   ; 0DEA, 0E7E
	RETI             ; 0DEB, 0009

.org 0xDEC 
_LDEC:
	BCF     $3,$5    ; 0DEC, 1283
	BTFSS   $41,$1   ; 0DED, 1CC1
	GOTO    _LDF1    ; 0DEE, 2DF1
	CLRF    $47      ; 0DEF, 01C7
	RET              ; 0DF0, 0008

.org 0xDF1 
_LDF1:
	MOVF    $3f,$1   ; 0DF1, 08BF
	BTFSC   $3,$2    ; 0DF2, 1903
	RET              ; 0DF3, 0008
	BTFSS   $41,$2   ; 0DF4, 1D41
	GOTO    _LE56    ; 0DF5, 2E56
	BTFSC   $41,$4   ; 0DF6, 1A41
	GOTO    _LE02    ; 0DF7, 2E02
	BSF     $41,$4   ; 0DF8, 1641
	CLRF    $3e      ; 0DF9, 01BE
	BSF     $3,$5    ; 0DFA, 1683
	MOVF    $20,$0   ; 0DFB, 0820
	BCF     $3,$5    ; 0DFC, 1283
	MOVWF   $2b      ; 0DFD, 00AB
	BSF     $3,$5    ; 0DFE, 1683
	MOVF    $22,$0   ; 0DFF, 0822
	BCF     $3,$5    ; 0E00, 1283
	MOVWF   $2c      ; 0E01, 00AC

.org 0xE02 
_LE02:
	MOVLW   $80      ; 0E02, 3080
	INCF    $48,$1   ; 0E03, 0AC8
	SUBWF   $48,$0   ; 0E04, 0248
	BTFSS   $3,$0    ; 0E05, 1C03
	GOTO    _LE23    ; 0E06, 2E23
	CLRF    $48      ; 0E07, 01C8
	BSF     $43,$0   ; 0E08, 1443
	CLRF    $3e      ; 0E09, 01BE
	BCF     $3,$0    ; 0E0A, 1003
	RRF     $45,$0   ; 0E0B, 0C45
	BSF     $3,$5    ; 0E0C, 1683
	MOVWF   $20      ; 0E0D, 00A0
	MOVLW   $1       ; 0E0E, 3001
	BCF     $3,$5    ; 0E0F, 1283
	ANDWF   $45,$0   ; 0E10, 0545
	MOVWF   $75      ; 0E11, 00F5
	BSF     $3,$5    ; 0E12, 1683
	MOVF    $20,$0   ; 0E13, 0820
	ADDWF   $75,$0   ; 0E14, 0775
	MOVWF   $21      ; 0E15, 00A1
	BCF     $3,$5    ; 0E16, 1283
	BCF     $3,$0    ; 0E17, 1003
	RRF     $46,$0   ; 0E18, 0C46
	BSF     $3,$5    ; 0E19, 1683
	MOVWF   $22      ; 0E1A, 00A2
	MOVLW   $1       ; 0E1B, 3001
	BCF     $3,$5    ; 0E1C, 1283
	ANDWF   $46,$0   ; 0E1D, 0546
	MOVWF   $75      ; 0E1E, 00F5
	BSF     $3,$5    ; 0E1F, 1683
	MOVF    $22,$0   ; 0E20, 0822
	ADDWF   $75,$0   ; 0E21, 0775
	MOVWF   $23      ; 0E22, 00A3

.org 0xE23 
_LE23:
	MOVLW   $28      ; 0E23, 3028
	BCF     $3,$5    ; 0E24, 1283
	INCF    $47,$1   ; 0E25, 0AC7
	SUBWF   $47,$0   ; 0E26, 0247
	BTFSS   $3,$0    ; 0E27, 1C03
	GOTO    _LE46    ; 0E28, 2E46
	CLRF    $47      ; 0E29, 01C7
	DECFSZ  $3e,$0   ; 0E2A, 0B3E
	GOTO    _LE33    ; 0E2B, 2E33
	BSF     $3,$5    ; 0E2C, 1683
	MOVF    $20,$0   ; 0E2D, 0820
	BCF     $3,$5    ; 0E2E, 1283
	MOVWF   $2b      ; 0E2F, 00AB
	BSF     $3,$5    ; 0E30, 1683
	MOVF    $22,$0   ; 0E31, 0822
	GOTO    _LE3B    ; 0E32, 2E3B

.org 0xE33 
_LE33:
	CLRF    $3e      ; 0E33, 01BE
	INCF    $3e,$1   ; 0E34, 0ABE
	BSF     $3,$5    ; 0E35, 1683
	MOVF    $21,$0   ; 0E36, 0821
	BCF     $3,$5    ; 0E37, 1283
	MOVWF   $2b      ; 0E38, 00AB
	BSF     $3,$5    ; 0E39, 1683
	MOVF    $23,$0   ; 0E3A, 0823

.org 0xE3B 
_LE3B:
	BCF     $3,$5    ; 0E3B, 1283
	MOVWF   $2c      ; 0E3C, 00AC
	BTFSS   $43,$5   ; 0E3D, 1EC3
	GOTO    _LE41    ; 0E3E, 2E41
	BCF     $6,$4    ; 0E3F, 1206
	BSF     $41,$5   ; 0E40, 16C1

.org 0xE41 
_LE41:
	BTFSS   $42,$4   ; 0E41, 1E42
	RET              ; 0E42, 0008
	BCF     $6,$1    ; 0E43, 1086
	BSF     $41,$6   ; 0E44, 1741
	RET              ; 0E45, 0008

.org 0xE46 
_LE46:
	MOVF    $47,$0   ; 0E46, 0847
	BTFSC   $3,$2    ; 0E47, 1903
	RET              ; 0E48, 0008
	MOVF    $2b,$0   ; 0E49, 082B
	SUBWF   $47,$0   ; 0E4A, 0247
	BTFSS   $3,$0    ; 0E4B, 1C03
	GOTO    _LE4F    ; 0E4C, 2E4F
	BSF     $6,$4    ; 0E4D, 1606
	BCF     $41,$5   ; 0E4E, 12C1

.org 0xE4F 
_LE4F:
	MOVF    $2c,$0   ; 0E4F, 082C
	SUBWF   $47,$0   ; 0E50, 0247
	BTFSS   $3,$0    ; 0E51, 1C03
	RET              ; 0E52, 0008
	BSF     $6,$1    ; 0E53, 1486
	BCF     $41,$6   ; 0E54, 1341
	RET              ; 0E55, 0008

.org 0xE56 
_LE56:
	CLRF    $47      ; 0E56, 01C7
	CLRF    $48      ; 0E57, 01C8
	BCF     $41,$5   ; 0E58, 12C1
	BCF     $41,$6   ; 0E59, 1341
	BCF     $41,$4   ; 0E5A, 1241
	BSF     $6,$4    ; 0E5B, 1606
	BSF     $6,$1    ; 0E5C, 1486
	RET              ; 0E5D, 0008

.org 0xE5E 
_LE5E:
	MOVLW   $2       ; 0E5E, 3002
	INCF    $39,$1   ; 0E5F, 0AB9
	SUBWF   $39,$0   ; 0E60, 0239
	BTFSS   $3,$0    ; 0E61, 1C03
	RET              ; 0E62, 0008
	CLRF    $39      ; 0E63, 01B9
	BTFSC   $41,$1   ; 0E64, 18C1
	RET              ; 0E65, 0008
	CALL    _LFD6    ; 0E66, 27D6
	BSF     $a,$3    ; 0E67, 158A
	BCF     $3,$5    ; 0E68, 1283
	INCF    $3a,$1   ; 0E69, 0ABA
	GOTO    _LFBB    ; 0E6A, 2FBB

.org 0xE6B 
_LE6B:
	BTFSS   $20,$0   ; 0E6B, 1C20
	GOTO    _LE73    ; 0E6C, 2E73
	BSF     $5,$0    ; 0E6D, 1405
	BSF     $3,$5    ; 0E6E, 1683
	MOVF    $5,$0    ; 0E6F, 0805
	ANDLW   $f0      ; 0E70, 39F0
	IORLW   $6       ; 0E71, 3806
	MOVWF   $5       ; 0E72, 0085

.org 0xE73 
_LE73:
	BCF     $3,$5    ; 0E73, 1283
	BTFSS   $20,$1   ; 0E74, 1CA0
	GOTO    _LE7C    ; 0E75, 2E7C
	BSF     $7,$1    ; 0E76, 1487
	BSF     $3,$5    ; 0E77, 1683
	MOVF    $10,$0   ; 0E78, 0810
	ANDLW   $f       ; 0E79, 390F
	IORLW   $60      ; 0E7A, 3860
	MOVWF   $10      ; 0E7B, 0090

.org 0xE7C 
_LE7C:
	BCF     $3,$5    ; 0E7C, 1283
	BTFSS   $20,$2   ; 0E7D, 1D20
	GOTO    _LE85    ; 0E7E, 2E85
	BSF     $7,$0    ; 0E7F, 1407
	BSF     $3,$5    ; 0E80, 1683
	MOVF    $10,$0   ; 0E81, 0810
	ANDLW   $f0      ; 0E82, 39F0
	IORLW   $6       ; 0E83, 3806
	MOVWF   $10      ; 0E84, 0090

.org 0xE85 
_LE85:
	BCF     $3,$5    ; 0E85, 1283
	BTFSS   $20,$3   ; 0E86, 1DA0
	GOTO    _LE8E    ; 0E87, 2E8E
	BSF     $6,$7    ; 0E88, 1786
	BSF     $3,$5    ; 0E89, 1683
	MOVF    $f,$0    ; 0E8A, 080F
	ANDLW   $f       ; 0E8B, 390F
	IORLW   $60      ; 0E8C, 3860
	MOVWF   $f       ; 0E8D, 008F

.org 0xE8E 
_LE8E:
	BCF     $3,$5    ; 0E8E, 1283
	BTFSS   $20,$4   ; 0E8F, 1E20
	GOTO    _LE97    ; 0E90, 2E97
	BSF     $5,$2    ; 0E91, 1505
	BSF     $3,$5    ; 0E92, 1683
	MOVF    $6,$0    ; 0E93, 0806
	ANDLW   $f0      ; 0E94, 39F0
	IORLW   $6       ; 0E95, 3806
	MOVWF   $6       ; 0E96, 0086

.org 0xE97 
_LE97:
	BCF     $3,$5    ; 0E97, 1283
	BCF     $5,$7    ; 0E98, 1385
	BSF     $3,$5    ; 0E99, 1683
	MOVF    $8,$0    ; 0E9A, 0808
	ANDLW   $f       ; 0E9B, 390F
	IORLW   $60      ; 0E9C, 3860
	MOVWF   $8       ; 0E9D, 0088
	RET              ; 0E9E, 0008

.org 0xE9F 
_LE9F:
	BTFSS   $21,$0   ; 0E9F, 1C21
	GOTO    _LEA7    ; 0EA0, 2EA7
	BSF     $5,$7    ; 0EA1, 1785
	BSF     $3,$5    ; 0EA2, 1683
	MOVF    $8,$0    ; 0EA3, 0808
	ANDLW   $f       ; 0EA4, 390F
	IORLW   $60      ; 0EA5, 3860
	MOVWF   $8       ; 0EA6, 0088

.org 0xEA7 
_LEA7:
	BCF     $3,$5    ; 0EA7, 1283
	BTFSS   $21,$1   ; 0EA8, 1CA1
	GOTO    _LEB0    ; 0EA9, 2EB0
	BSF     $7,$1    ; 0EAA, 1487
	BSF     $3,$5    ; 0EAB, 1683
	MOVF    $10,$0   ; 0EAC, 0810
	ANDLW   $f       ; 0EAD, 390F
	IORLW   $60      ; 0EAE, 3860
	MOVWF   $10      ; 0EAF, 0090

.org 0xEB0 
_LEB0:
	BCF     $3,$5    ; 0EB0, 1283
	BTFSS   $21,$2   ; 0EB1, 1D21
	GOTO    _LEB9    ; 0EB2, 2EB9
	BSF     $7,$0    ; 0EB3, 1407
	BSF     $3,$5    ; 0EB4, 1683
	MOVF    $10,$0   ; 0EB5, 0810
	ANDLW   $f0      ; 0EB6, 39F0
	IORLW   $6       ; 0EB7, 3806
	MOVWF   $10      ; 0EB8, 0090

.org 0xEB9 
_LEB9:
	BCF     $3,$5    ; 0EB9, 1283
	BTFSS   $21,$3   ; 0EBA, 1DA1
	GOTO    _LEC2    ; 0EBB, 2EC2
	BSF     $6,$7    ; 0EBC, 1786
	BSF     $3,$5    ; 0EBD, 1683
	MOVF    $f,$0    ; 0EBE, 080F
	ANDLW   $f       ; 0EBF, 390F
	IORLW   $60      ; 0EC0, 3860
	MOVWF   $f       ; 0EC1, 008F

.org 0xEC2 
_LEC2:
	BCF     $3,$5    ; 0EC2, 1283
	BTFSS   $21,$4   ; 0EC3, 1E21
	GOTO    _LECB    ; 0EC4, 2ECB
	BSF     $5,$2    ; 0EC5, 1505
	BSF     $3,$5    ; 0EC6, 1683
	MOVF    $6,$0    ; 0EC7, 0806
	ANDLW   $f0      ; 0EC8, 39F0
	IORLW   $6       ; 0EC9, 3806
	MOVWF   $6       ; 0ECA, 0086

.org 0xECB 
_LECB:
	BCF     $3,$5    ; 0ECB, 1283
	BCF     $5,$0    ; 0ECC, 1005
	BSF     $3,$5    ; 0ECD, 1683
	MOVF    $5,$0    ; 0ECE, 0805
	ANDLW   $f0      ; 0ECF, 39F0
	IORLW   $6       ; 0ED0, 3806
	MOVWF   $5       ; 0ED1, 0085
	RET              ; 0ED2, 0008

.org 0xED3 
_LED3:
	BTFSS   $22,$0   ; 0ED3, 1C22
	GOTO    _LEDB    ; 0ED4, 2EDB
	BSF     $5,$7    ; 0ED5, 1785
	BSF     $3,$5    ; 0ED6, 1683
	MOVF    $8,$0    ; 0ED7, 0808
	ANDLW   $f       ; 0ED8, 390F
	IORLW   $60      ; 0ED9, 3860
	MOVWF   $8       ; 0EDA, 0088

.org 0xEDB 
_LEDB:
	BCF     $3,$5    ; 0EDB, 1283
	BTFSS   $22,$1   ; 0EDC, 1CA2
	GOTO    _LEE4    ; 0EDD, 2EE4
	BSF     $5,$0    ; 0EDE, 1405
	BSF     $3,$5    ; 0EDF, 1683
	MOVF    $5,$0    ; 0EE0, 0805
	ANDLW   $f0      ; 0EE1, 39F0
	IORLW   $6       ; 0EE2, 3806
	MOVWF   $5       ; 0EE3, 0085

.org 0xEE4 
_LEE4:
	BCF     $3,$5    ; 0EE4, 1283
	BTFSS   $22,$2   ; 0EE5, 1D22
	GOTO    _LEED    ; 0EE6, 2EED
	BSF     $7,$0    ; 0EE7, 1407
	BSF     $3,$5    ; 0EE8, 1683
	MOVF    $10,$0   ; 0EE9, 0810
	ANDLW   $f0      ; 0EEA, 39F0
	IORLW   $6       ; 0EEB, 3806
	MOVWF   $10      ; 0EEC, 0090

.org 0xEED 
_LEED:
	BCF     $3,$5    ; 0EED, 1283
	BTFSS   $22,$3   ; 0EEE, 1DA2
	GOTO    _LEF6    ; 0EEF, 2EF6
	BSF     $6,$7    ; 0EF0, 1786
	BSF     $3,$5    ; 0EF1, 1683
	MOVF    $f,$0    ; 0EF2, 080F
	ANDLW   $f       ; 0EF3, 390F
	IORLW   $60      ; 0EF4, 3860
	MOVWF   $f       ; 0EF5, 008F

.org 0xEF6 
_LEF6:
	BCF     $3,$5    ; 0EF6, 1283
	BTFSS   $22,$4   ; 0EF7, 1E22
	GOTO    _LEFF    ; 0EF8, 2EFF
	BSF     $5,$2    ; 0EF9, 1505
	BSF     $3,$5    ; 0EFA, 1683
	MOVF    $6,$0    ; 0EFB, 0806
	ANDLW   $f0      ; 0EFC, 39F0
	IORLW   $6       ; 0EFD, 3806
	MOVWF   $6       ; 0EFE, 0086

.org 0xEFF 
_LEFF:
	BCF     $3,$5    ; 0EFF, 1283
	BCF     $7,$1    ; 0F00, 1087
	BSF     $3,$5    ; 0F01, 1683
	MOVF    $10,$0   ; 0F02, 0810
	ANDLW   $f       ; 0F03, 390F
	IORLW   $60      ; 0F04, 3860
	MOVWF   $10      ; 0F05, 0090
	RET              ; 0F06, 0008

.org 0xF07 
_LF07:
	BTFSS   $23,$0   ; 0F07, 1C23
	GOTO    _LF0F    ; 0F08, 2F0F
	BSF     $5,$7    ; 0F09, 1785
	BSF     $3,$5    ; 0F0A, 1683
	MOVF    $8,$0    ; 0F0B, 0808
	ANDLW   $f       ; 0F0C, 390F
	IORLW   $60      ; 0F0D, 3860
	MOVWF   $8       ; 0F0E, 0088

.org 0xF0F 
_LF0F:
	BCF     $3,$5    ; 0F0F, 1283
	BTFSS   $23,$2   ; 0F10, 1D23
	GOTO    _LF18    ; 0F11, 2F18
	BSF     $7,$1    ; 0F12, 1487
	BSF     $3,$5    ; 0F13, 1683
	MOVF    $10,$0   ; 0F14, 0810
	ANDLW   $f       ; 0F15, 390F
	IORLW   $60      ; 0F16, 3860
	MOVWF   $10      ; 0F17, 0090

.org 0xF18 
_LF18:
	BCF     $3,$5    ; 0F18, 1283
	BTFSS   $23,$4   ; 0F19, 1E23
	GOTO    _LF21    ; 0F1A, 2F21
	BSF     $5,$2    ; 0F1B, 1505
	BSF     $3,$5    ; 0F1C, 1683
	MOVF    $6,$0    ; 0F1D, 0806
	ANDLW   $f0      ; 0F1E, 39F0
	IORLW   $6       ; 0F1F, 3806
	MOVWF   $6       ; 0F20, 0086

.org 0xF21 
_LF21:
	BCF     $3,$5    ; 0F21, 1283
	BCF     $7,$0    ; 0F22, 1007
	BSF     $3,$5    ; 0F23, 1683
	MOVF    $10,$0   ; 0F24, 0810
	ANDLW   $f0      ; 0F25, 39F0
	IORLW   $6       ; 0F26, 3806
	MOVWF   $10      ; 0F27, 0090
	RET              ; 0F28, 0008

.org 0xF29 
_LF29:
	BTFSS   $24,$1   ; 0F29, 1CA4
	GOTO    _LF31    ; 0F2A, 2F31
	BSF     $5,$0    ; 0F2B, 1405
	BSF     $3,$5    ; 0F2C, 1683
	MOVF    $5,$0    ; 0F2D, 0805
	ANDLW   $f0      ; 0F2E, 39F0
	IORLW   $6       ; 0F2F, 3806
	MOVWF   $5       ; 0F30, 0085

.org 0xF31 
_LF31:
	BCF     $3,$5    ; 0F31, 1283
	BTFSS   $24,$3   ; 0F32, 1DA4
	GOTO    _LF3A    ; 0F33, 2F3A
	BSF     $7,$0    ; 0F34, 1407
	BSF     $3,$5    ; 0F35, 1683
	MOVF    $10,$0   ; 0F36, 0810
	ANDLW   $f0      ; 0F37, 39F0
	IORLW   $6       ; 0F38, 3806
	MOVWF   $10      ; 0F39, 0090

.org 0xF3A 
_LF3A:
	BCF     $3,$5    ; 0F3A, 1283
	BTFSS   $24,$4   ; 0F3B, 1E24
	GOTO    _LF43    ; 0F3C, 2F43
	BSF     $5,$2    ; 0F3D, 1505
	BSF     $3,$5    ; 0F3E, 1683
	MOVF    $6,$0    ; 0F3F, 0806
	ANDLW   $f0      ; 0F40, 39F0
	IORLW   $6       ; 0F41, 3806
	MOVWF   $6       ; 0F42, 0086

.org 0xF43 
_LF43:
	BCF     $3,$5    ; 0F43, 1283
	BCF     $6,$7    ; 0F44, 1386
	BSF     $3,$5    ; 0F45, 1683
	MOVF    $f,$0    ; 0F46, 080F
	ANDLW   $f       ; 0F47, 390F
	IORLW   $60      ; 0F48, 3860
	MOVWF   $f       ; 0F49, 008F
	RET              ; 0F4A, 0008

.org 0xF4B 
_LF4B:
	BTFSS   $25,$0   ; 0F4B, 1C25
	GOTO    _LF53    ; 0F4C, 2F53
	BSF     $5,$7    ; 0F4D, 1785
	BSF     $3,$5    ; 0F4E, 1683
	MOVF    $8,$0    ; 0F4F, 0808
	ANDLW   $f       ; 0F50, 390F
	IORLW   $60      ; 0F51, 3860
	MOVWF   $8       ; 0F52, 0088

.org 0xF53 
_LF53:
	BCF     $3,$5    ; 0F53, 1283
	BTFSS   $25,$1   ; 0F54, 1CA5
	GOTO    _LF5C    ; 0F55, 2F5C
	BSF     $5,$0    ; 0F56, 1405
	BSF     $3,$5    ; 0F57, 1683
	MOVF    $5,$0    ; 0F58, 0805
	ANDLW   $f0      ; 0F59, 39F0
	IORLW   $6       ; 0F5A, 3806
	MOVWF   $5       ; 0F5B, 0085

.org 0xF5C 
_LF5C:
	BCF     $3,$5    ; 0F5C, 1283
	BTFSS   $25,$2   ; 0F5D, 1D25
	GOTO    _LF65    ; 0F5E, 2F65
	BSF     $7,$1    ; 0F5F, 1487
	BSF     $3,$5    ; 0F60, 1683
	MOVF    $10,$0   ; 0F61, 0810
	ANDLW   $f       ; 0F62, 390F
	IORLW   $60      ; 0F63, 3860
	MOVWF   $10      ; 0F64, 0090

.org 0xF65 
_LF65:
	BCF     $3,$5    ; 0F65, 1283
	BTFSS   $25,$3   ; 0F66, 1DA5
	GOTO    _LF6E    ; 0F67, 2F6E
	BSF     $7,$0    ; 0F68, 1407
	BSF     $3,$5    ; 0F69, 1683
	MOVF    $10,$0   ; 0F6A, 0810
	ANDLW   $f0      ; 0F6B, 39F0
	IORLW   $6       ; 0F6C, 3806
	MOVWF   $10      ; 0F6D, 0090

.org 0xF6E 
_LF6E:
	BCF     $3,$5    ; 0F6E, 1283
	BTFSS   $25,$4   ; 0F6F, 1E25
	GOTO    _LF77    ; 0F70, 2F77
	BSF     $6,$7    ; 0F71, 1786
	BSF     $3,$5    ; 0F72, 1683
	MOVF    $f,$0    ; 0F73, 080F
	ANDLW   $f       ; 0F74, 390F
	IORLW   $60      ; 0F75, 3860
	MOVWF   $f       ; 0F76, 008F

.org 0xF77 
_LF77:
	BCF     $3,$5    ; 0F77, 1283
	BCF     $5,$2    ; 0F78, 1105
	BSF     $3,$5    ; 0F79, 1683
	MOVF    $6,$0    ; 0F7A, 0806
	ANDLW   $f0      ; 0F7B, 39F0
	IORLW   $6       ; 0F7C, 3806
	MOVWF   $6       ; 0F7D, 0086
	RET              ; 0F7E, 0008

.org 0xF7F 
_LF7F:
	BTFSS   $42,$6   ; 0F7F, 1F42
	GOTO    _LF85    ; 0F80, 2F85
	MOVLW   $65      ; 0F81, 3065
	INCF    $40,$1   ; 0F82, 0AC0
	SUBWF   $40,$0   ; 0F83, 0240
	BTFSC   $3,$0    ; 0F84, 1803

.org 0xF85 
_LF85:
	CLRF    $40      ; 0F85, 01C0
	MOVF    $6c,$0   ; 0F86, 086C
	SUBWF   $40,$0   ; 0F87, 0240
	BTFSC   $3,$0    ; 0F88, 1803
	RET              ; 0F89, 0008
	BTFSS   $23,$1   ; 0F8A, 1CA3
	GOTO    _LF92    ; 0F8B, 2F92
	BSF     $5,$0    ; 0F8C, 1405
	BSF     $3,$5    ; 0F8D, 1683
	MOVF    $5,$0    ; 0F8E, 0805
	ANDLW   $f0      ; 0F8F, 39F0
	IORLW   $6       ; 0F90, 3806
	MOVWF   $5       ; 0F91, 0085

.org 0xF92 
_LF92:
	BCF     $3,$5    ; 0F92, 1283
	BTFSS   $23,$3   ; 0F93, 1DA3
	GOTO    _LF21    ; 0F94, 2F21
	BSF     $6,$7    ; 0F95, 1786
	BSF     $3,$5    ; 0F96, 1683
	MOVF    $f,$0    ; 0F97, 080F
	ANDLW   $f       ; 0F98, 390F
	IORLW   $60      ; 0F99, 3860
	MOVWF   $f       ; 0F9A, 008F
	GOTO    _LF21    ; 0F9B, 2F21

.org 0xF9C 
_LF9C:
	MOVF    $6c,$0   ; 0F9C, 086C
	SUBWF   $40,$0   ; 0F9D, 0240
	BTFSC   $3,$0    ; 0F9E, 1803
	GOTO    _LFB8    ; 0F9F, 2FB8
	BTFSS   $24,$0   ; 0FA0, 1C24
	GOTO    _LFA8    ; 0FA1, 2FA8
	BSF     $5,$7    ; 0FA2, 1785
	BSF     $3,$5    ; 0FA3, 1683
	MOVF    $8,$0    ; 0FA4, 0808
	ANDLW   $f       ; 0FA5, 390F
	IORLW   $60      ; 0FA6, 3860
	MOVWF   $8       ; 0FA7, 0088

.org 0xFA8 
_LFA8:
	BCF     $3,$5    ; 0FA8, 1283
	BTFSS   $24,$2   ; 0FA9, 1D24
	GOTO    _LFB1    ; 0FAA, 2FB1
	BSF     $7,$1    ; 0FAB, 1487
	BSF     $3,$5    ; 0FAC, 1683
	MOVF    $10,$0   ; 0FAD, 0810
	ANDLW   $f       ; 0FAE, 390F
	IORLW   $60      ; 0FAF, 3860
	MOVWF   $10      ; 0FB0, 0090

.org 0xFB1 
_LFB1:
	BCF     $3,$5    ; 0FB1, 1283
	BCF     $6,$7    ; 0FB2, 1386
	BSF     $3,$5    ; 0FB3, 1683
	MOVF    $f,$0    ; 0FB4, 080F
	ANDLW   $f       ; 0FB5, 390F
	IORLW   $60      ; 0FB6, 3860
	MOVWF   $f       ; 0FB7, 008F

.org 0xFB8 
_LFB8:
	BCF     $3,$5    ; 0FB8, 1283
	CLRF    $3a      ; 0FB9, 01BA
	RET              ; 0FBA, 0008

.org 0xFBB 
_LFBB:
	MOVF    $3a,$0   ; 0FBB, 083A
	XORLW   $1       ; 0FBC, 3A01
	BTFSC   $3,$2    ; 0FBD, 1903
	GOTO    _LE6B    ; 0FBE, 2E6B
	XORLW   $3       ; 0FBF, 3A03
	BTFSC   $3,$2    ; 0FC0, 1903
	GOTO    _LE9F    ; 0FC1, 2E9F
	XORLW   $1       ; 0FC2, 3A01
	BTFSC   $3,$2    ; 0FC3, 1903
	GOTO    _LED3    ; 0FC4, 2ED3
	XORLW   $7       ; 0FC5, 3A07
	BTFSC   $3,$2    ; 0FC6, 1903
	GOTO    _LF07    ; 0FC7, 2F07
	XORLW   $1       ; 0FC8, 3A01
	BTFSC   $3,$2    ; 0FC9, 1903
	GOTO    _LF29    ; 0FCA, 2F29
	XORLW   $3       ; 0FCB, 3A03
	BTFSC   $3,$2    ; 0FCC, 1903
	GOTO    _LF4B    ; 0FCD, 2F4B
	XORLW   $1       ; 0FCE, 3A01
	BTFSC   $3,$2    ; 0FCF, 1903
	GOTO    _LF7F    ; 0FD0, 2F7F
	XORLW   $f       ; 0FD1, 3A0F
	BTFSC   $3,$2    ; 0FD2, 1903
	GOTO    _LF9C    ; 0FD3, 2F9C
	GOTO    _LFB8    ; 0FD4, 2FB8
	RET              ; 0FD5, 0008

.org 0xFD6 
_LFD6:
	BSF     $5,$7    ; 0FD6, 1785
	BSF     $3,$5    ; 0FD7, 1683
	MOVF    $8,$0    ; 0FD8, 0808
	ANDLW   $f       ; 0FD9, 390F
	IORLW   $10      ; 0FDA, 3810
	MOVWF   $8       ; 0FDB, 0088
	BCF     $3,$5    ; 0FDC, 1283
	BSF     $5,$0    ; 0FDD, 1405
	BSF     $3,$5    ; 0FDE, 1683
	MOVF    $5,$0    ; 0FDF, 0805
	ANDLW   $f0      ; 0FE0, 39F0
	IORLW   $1       ; 0FE1, 3801
	MOVWF   $5       ; 0FE2, 0085
	BCF     $3,$5    ; 0FE3, 1283
	BSF     $7,$1    ; 0FE4, 1487
	BSF     $3,$5    ; 0FE5, 1683
	MOVF    $10,$0   ; 0FE6, 0810
	ANDLW   $f       ; 0FE7, 390F
	IORLW   $10      ; 0FE8, 3810
	MOVWF   $10      ; 0FE9, 0090
	BCF     $3,$5    ; 0FEA, 1283
	BSF     $7,$0    ; 0FEB, 1407
	BSF     $3,$5    ; 0FEC, 1683
	MOVF    $10,$0   ; 0FED, 0810
	ANDLW   $f0      ; 0FEE, 39F0
	IORLW   $1       ; 0FEF, 3801
	MOVWF   $10      ; 0FF0, 0090
	BCF     $3,$5    ; 0FF1, 1283
	BSF     $6,$7    ; 0FF2, 1786
	BSF     $3,$5    ; 0FF3, 1683
	MOVF    $f,$0    ; 0FF4, 080F
	ANDLW   $f       ; 0FF5, 390F
	IORLW   $10      ; 0FF6, 3810
	MOVWF   $f       ; 0FF7, 008F
	BCF     $3,$5    ; 0FF8, 1283
	BSF     $5,$2    ; 0FF9, 1505
	BSF     $3,$5    ; 0FFA, 1683
	MOVF    $6,$0    ; 0FFB, 0806
	ANDLW   $f0      ; 0FFC, 39F0
	IORLW   $1       ; 0FFD, 3801
	MOVWF   $6       ; 0FFE, 0086
	RET              ; 0FFF, 0008

.end  

