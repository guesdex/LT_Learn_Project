
;.CPU  TM56F8152S


.code  

	BCF     $a,$3    ; 0000, 118A
	GOTO    _L11     ; 0001, 2811

.org 0x4 
_L4:
	MOVWF   $7e      ; 0004, 00FE
	SWAPF   $3,$0    ; 0005, 0E03
	MOVWF   $78      ; 0006, 00F8
	MOVF    $4,$0    ; 0007, 0804
	MOVWF   $79      ; 0008, 00F9
	MOVF    $a,$0    ; 0009, 080A
	MOVWF   $7a      ; 000A, 00FA
	BCF     $3,$5    ; 000B, 1283
	BCF     $3,$6    ; 000C, 1303
	MOVF    $7f,$0   ; 000D, 087F
	MOVWF   $7b      ; 000E, 00FB
	BCF     $a,$3    ; 000F, 118A
	GOTO    _L13     ; 0010, 2813

.org 0x11 
_L11:
	BCF     $a,$3    ; 0011, 118A
	GOTO    _L207    ; 0012, 2A07

.org 0x13 
_L13:
	BTFSS   $c,$4    ; 0013, 1E0C
	GOTO    _L36     ; 0014, 2836
	BCF     $c,$4    ; 0015, 120C
	CALL    _L42     ; 0016, 2042
	BCF     $a,$3    ; 0017, 118A
	MOVF    $76,$0   ; 0018, 0876
	XORLW   $ff      ; 0019, 3AFF
	BTFSS   $3,$2    ; 001A, 1D03
	INCF    $76,$1   ; 001B, 0AF6
	MOVF    $76,$0   ; 001C, 0876
	XORLW   $14      ; 001D, 3A14
	BTFSS   $3,$2    ; 001E, 1D03
	GOTO    _L36     ; 001F, 2836
	CLRF    $76      ; 0020, 01F6
	BSF     $73,$5   ; 0021, 16F3
	MOVF    $77,$0   ; 0022, 0877
	XORLW   $ff      ; 0023, 3AFF
	BTFSS   $3,$2    ; 0024, 1D03
	INCF    $77,$1   ; 0025, 0AF7
	MOVF    $77,$0   ; 0026, 0877
	XORLW   $2       ; 0027, 3A02
	BTFSS   $3,$2    ; 0028, 1D03
	GOTO    _L2C     ; 0029, 282C
	CLRF    $77      ; 002A, 01F7
	BSF     $73,$6   ; 002B, 1773

.org 0x2C 
_L2C:
	MOVF    $75,$0   ; 002C, 0875
	XORLW   $ff      ; 002D, 3AFF
	BTFSS   $3,$2    ; 002E, 1D03
	INCF    $75,$1   ; 002F, 0AF5
	MOVF    $75,$0   ; 0030, 0875
	XORLW   $a       ; 0031, 3A0A
	BTFSS   $3,$2    ; 0032, 1D03
	GOTO    _L36     ; 0033, 2836
	CLRF    $75      ; 0034, 01F5
	BSF     $73,$7   ; 0035, 17F3

.org 0x36 
_L36:
	MOVF    $7b,$0   ; 0036, 087B
	BCF     $3,$5    ; 0037, 1283
	MOVWF   $7f      ; 0038, 00FF
	MOVF    $7a,$0   ; 0039, 087A
	MOVWF   $a       ; 003A, 008A
	MOVF    $79,$0   ; 003B, 0879
	MOVWF   $4       ; 003C, 0084
	SWAPF   $78,$0   ; 003D, 0E78
	MOVWF   $3       ; 003E, 0083
	SWAPF   $7e,$1   ; 003F, 0EFE
	SWAPF   $7e,$0   ; 0040, 0E7E
	RETI             ; 0041, 0009

.org 0x42 
_L42:
	MOVLW   $2       ; 0042, 3002
	INCF    $70,$1   ; 0043, 0AF0
	SUBWF   $70,$0   ; 0044, 0270
	BTFSS   $3,$0    ; 0045, 1C03
	RET              ; 0046, 0008
	CLRF    $70      ; 0047, 01F0
	BTFSC   $72,$1   ; 0048, 18F2
	RET              ; 0049, 0008
	CALL    _L130    ; 004A, 2130
	BCF     $a,$3    ; 004B, 118A
	INCF    $71,$1   ; 004C, 0AF1
	GOTO    _L11B    ; 004D, 291B

.org 0x4E 
_L4E:
	BCF     $3,$5    ; 004E, 1283
	BTFSS   $20,$0   ; 004F, 1C20
	GOTO    _L54     ; 0050, 2854
	BSF     $5,$0    ; 0051, 1405
	CALL    _L178    ; 0052, 2178
	BCF     $a,$3    ; 0053, 118A

.org 0x54 
_L54:
	BCF     $3,$5    ; 0054, 1283
	BTFSS   $20,$1   ; 0055, 1CA0
	GOTO    _L5A     ; 0056, 285A
	BSF     $7,$1    ; 0057, 1487
	CALL    _L16C    ; 0058, 216C
	BCF     $a,$3    ; 0059, 118A

.org 0x5A 
_L5A:
	BCF     $3,$5    ; 005A, 1283
	BTFSS   $20,$2   ; 005B, 1D20
	GOTO    _L60     ; 005C, 2860
	BSF     $7,$0    ; 005D, 1407
	CALL    _L166    ; 005E, 2166
	BCF     $a,$3    ; 005F, 118A

.org 0x60 
_L60:
	BCF     $3,$5    ; 0060, 1283
	BTFSS   $20,$3   ; 0061, 1DA0
	GOTO    _L66     ; 0062, 2866
	BSF     $6,$7    ; 0063, 1786
	CALL    _L15A    ; 0064, 215A
	BCF     $a,$3    ; 0065, 118A

.org 0x66 
_L66:
	BCF     $3,$5    ; 0066, 1283
	BTFSS   $20,$4   ; 0067, 1E20
	GOTO    _L6C     ; 0068, 286C
	BSF     $5,$2    ; 0069, 1505
	CALL    _L160    ; 006A, 2160
	BCF     $a,$3    ; 006B, 118A

.org 0x6C 
_L6C:
	BCF     $3,$5    ; 006C, 1283
	BCF     $5,$7    ; 006D, 1385
	CALL    _L172    ; 006E, 2172
	RET              ; 006F, 0008

.org 0x70 
_L70:
	BCF     $3,$5    ; 0070, 1283
	BTFSS   $21,$0   ; 0071, 1C21
	GOTO    _L76     ; 0072, 2876
	BSF     $5,$7    ; 0073, 1785
	CALL    _L172    ; 0074, 2172
	BCF     $a,$3    ; 0075, 118A

.org 0x76 
_L76:
	BCF     $3,$5    ; 0076, 1283
	BTFSS   $21,$1   ; 0077, 1CA1
	GOTO    _L7C     ; 0078, 287C
	BSF     $7,$1    ; 0079, 1487
	CALL    _L16C    ; 007A, 216C
	BCF     $a,$3    ; 007B, 118A

.org 0x7C 
_L7C:
	BCF     $3,$5    ; 007C, 1283
	BTFSS   $21,$2   ; 007D, 1D21
	GOTO    _L82     ; 007E, 2882
	BSF     $7,$0    ; 007F, 1407
	CALL    _L166    ; 0080, 2166
	BCF     $a,$3    ; 0081, 118A

.org 0x82 
_L82:
	BCF     $3,$5    ; 0082, 1283
	BTFSS   $21,$3   ; 0083, 1DA1
	GOTO    _L88     ; 0084, 2888
	BSF     $6,$7    ; 0085, 1786
	CALL    _L15A    ; 0086, 215A
	BCF     $a,$3    ; 0087, 118A

.org 0x88 
_L88:
	BCF     $3,$5    ; 0088, 1283
	BTFSS   $21,$4   ; 0089, 1E21
	GOTO    _L8E     ; 008A, 288E
	BSF     $5,$2    ; 008B, 1505
	CALL    _L160    ; 008C, 2160
	BCF     $a,$3    ; 008D, 118A

.org 0x8E 
_L8E:
	BCF     $3,$5    ; 008E, 1283
	BCF     $5,$0    ; 008F, 1005
	CALL    _L178    ; 0090, 2178
	RET              ; 0091, 0008

.org 0x92 
_L92:
	BCF     $3,$5    ; 0092, 1283
	BTFSS   $22,$0   ; 0093, 1C22
	GOTO    _L98     ; 0094, 2898
	BSF     $5,$7    ; 0095, 1785
	CALL    _L172    ; 0096, 2172
	BCF     $a,$3    ; 0097, 118A

.org 0x98 
_L98:
	BCF     $3,$5    ; 0098, 1283
	BTFSS   $22,$1   ; 0099, 1CA2
	GOTO    _L9E     ; 009A, 289E
	BSF     $5,$0    ; 009B, 1405
	CALL    _L178    ; 009C, 2178
	BCF     $a,$3    ; 009D, 118A

.org 0x9E 
_L9E:
	BCF     $3,$5    ; 009E, 1283
	BTFSS   $22,$2   ; 009F, 1D22
	GOTO    _LA4     ; 00A0, 28A4
	BSF     $7,$0    ; 00A1, 1407
	CALL    _L166    ; 00A2, 2166
	BCF     $a,$3    ; 00A3, 118A

.org 0xA4 
_LA4:
	BCF     $3,$5    ; 00A4, 1283
	BTFSS   $22,$3   ; 00A5, 1DA2
	GOTO    _LAA     ; 00A6, 28AA
	BSF     $6,$7    ; 00A7, 1786
	CALL    _L15A    ; 00A8, 215A
	BCF     $a,$3    ; 00A9, 118A

.org 0xAA 
_LAA:
	BCF     $3,$5    ; 00AA, 1283
	BTFSS   $22,$4   ; 00AB, 1E22
	GOTO    _LB0     ; 00AC, 28B0
	BSF     $5,$2    ; 00AD, 1505
	CALL    _L160    ; 00AE, 2160
	BCF     $a,$3    ; 00AF, 118A

.org 0xB0 
_LB0:
	BCF     $3,$5    ; 00B0, 1283
	BCF     $7,$1    ; 00B1, 1087
	CALL    _L16C    ; 00B2, 216C
	RET              ; 00B3, 0008

.org 0xB4 
_LB4:
	BCF     $3,$5    ; 00B4, 1283
	BTFSS   $23,$0   ; 00B5, 1C23
	GOTO    _LBA     ; 00B6, 28BA
	BSF     $5,$7    ; 00B7, 1785
	CALL    _L172    ; 00B8, 2172
	BCF     $a,$3    ; 00B9, 118A

.org 0xBA 
_LBA:
	BCF     $3,$5    ; 00BA, 1283
	BTFSS   $23,$1   ; 00BB, 1CA3
	GOTO    _LC0     ; 00BC, 28C0
	BSF     $5,$0    ; 00BD, 1405
	CALL    _L178    ; 00BE, 2178
	BCF     $a,$3    ; 00BF, 118A

.org 0xC0 
_LC0:
	BCF     $3,$5    ; 00C0, 1283
	BTFSS   $23,$2   ; 00C1, 1D23
	GOTO    _LC6     ; 00C2, 28C6
	BSF     $7,$1    ; 00C3, 1487
	CALL    _L16C    ; 00C4, 216C
	BCF     $a,$3    ; 00C5, 118A

.org 0xC6 
_LC6:
	BCF     $3,$5    ; 00C6, 1283
	BTFSS   $23,$3   ; 00C7, 1DA3
	GOTO    _LCC     ; 00C8, 28CC
	BSF     $6,$7    ; 00C9, 1786
	CALL    _L15A    ; 00CA, 215A
	BCF     $a,$3    ; 00CB, 118A

.org 0xCC 
_LCC:
	BCF     $3,$5    ; 00CC, 1283
	BTFSS   $23,$4   ; 00CD, 1E23
	GOTO    _LD2     ; 00CE, 28D2
	BSF     $5,$2    ; 00CF, 1505
	CALL    _L160    ; 00D0, 2160
	BCF     $a,$3    ; 00D1, 118A

.org 0xD2 
_LD2:
	BCF     $3,$5    ; 00D2, 1283
	BCF     $7,$0    ; 00D3, 1007
	CALL    _L166    ; 00D4, 2166
	RET              ; 00D5, 0008

.org 0xD6 
_LD6:
	BCF     $3,$5    ; 00D6, 1283
	BTFSS   $24,$0   ; 00D7, 1C24
	GOTO    _LDC     ; 00D8, 28DC
	BSF     $5,$7    ; 00D9, 1785
	CALL    _L172    ; 00DA, 2172
	BCF     $a,$3    ; 00DB, 118A

.org 0xDC 
_LDC:
	BCF     $3,$5    ; 00DC, 1283
	BTFSS   $24,$1   ; 00DD, 1CA4
	GOTO    _LE2     ; 00DE, 28E2
	BSF     $5,$0    ; 00DF, 1405
	CALL    _L178    ; 00E0, 2178
	BCF     $a,$3    ; 00E1, 118A

.org 0xE2 
_LE2:
	BCF     $3,$5    ; 00E2, 1283
	BTFSS   $24,$2   ; 00E3, 1D24
	GOTO    _LE8     ; 00E4, 28E8
	BSF     $7,$1    ; 00E5, 1487
	CALL    _L16C    ; 00E6, 216C
	BCF     $a,$3    ; 00E7, 118A

.org 0xE8 
_LE8:
	BCF     $3,$5    ; 00E8, 1283
	BTFSS   $24,$3   ; 00E9, 1DA4
	GOTO    _LEE     ; 00EA, 28EE
	BSF     $7,$0    ; 00EB, 1407
	CALL    _L166    ; 00EC, 2166
	BCF     $a,$3    ; 00ED, 118A

.org 0xEE 
_LEE:
	BCF     $3,$5    ; 00EE, 1283
	BTFSS   $24,$4   ; 00EF, 1E24
	GOTO    _LF4     ; 00F0, 28F4
	BSF     $5,$2    ; 00F1, 1505
	CALL    _L160    ; 00F2, 2160
	BCF     $a,$3    ; 00F3, 118A

.org 0xF4 
_LF4:
	BCF     $3,$5    ; 00F4, 1283
	BCF     $6,$7    ; 00F5, 1386
	CALL    _L15A    ; 00F6, 215A
	RET              ; 00F7, 0008

.org 0xF8 
_LF8:
	BCF     $3,$5    ; 00F8, 1283
	BTFSS   $25,$0   ; 00F9, 1C25
	GOTO    _LFE     ; 00FA, 28FE
	BSF     $5,$7    ; 00FB, 1785
	CALL    _L172    ; 00FC, 2172
	BCF     $a,$3    ; 00FD, 118A

.org 0xFE 
_LFE:
	BCF     $3,$5    ; 00FE, 1283
	BTFSS   $25,$1   ; 00FF, 1CA5
	GOTO    _L104    ; 0100, 2904
	BSF     $5,$0    ; 0101, 1405
	CALL    _L178    ; 0102, 2178
	BCF     $a,$3    ; 0103, 118A

.org 0x104 
_L104:
	BCF     $3,$5    ; 0104, 1283
	BTFSS   $25,$2   ; 0105, 1D25
	GOTO    _L10A    ; 0106, 290A
	BSF     $7,$1    ; 0107, 1487
	CALL    _L16C    ; 0108, 216C
	BCF     $a,$3    ; 0109, 118A

.org 0x10A 
_L10A:
	BCF     $3,$5    ; 010A, 1283
	BTFSS   $25,$3   ; 010B, 1DA5
	GOTO    _L110    ; 010C, 2910
	BSF     $7,$0    ; 010D, 1407
	CALL    _L166    ; 010E, 2166
	BCF     $a,$3    ; 010F, 118A

.org 0x110 
_L110:
	BCF     $3,$5    ; 0110, 1283
	BTFSS   $25,$4   ; 0111, 1E25
	GOTO    _L116    ; 0112, 2916
	BSF     $6,$7    ; 0113, 1786
	CALL    _L15A    ; 0114, 215A
	BCF     $a,$3    ; 0115, 118A

.org 0x116 
_L116:
	BCF     $3,$5    ; 0116, 1283
	BCF     $5,$2    ; 0117, 1105
	CALL    _L160    ; 0118, 2160

.org 0x119 
_L119:
	CLRF    $71      ; 0119, 01F1
	RET              ; 011A, 0008

.org 0x11B 
_L11B:
	MOVF    $71,$0   ; 011B, 0871
	XORLW   $1       ; 011C, 3A01
	BTFSC   $3,$2    ; 011D, 1903
	GOTO    _L4E     ; 011E, 284E
	XORLW   $3       ; 011F, 3A03
	BTFSC   $3,$2    ; 0120, 1903
	GOTO    _L70     ; 0121, 2870
	XORLW   $1       ; 0122, 3A01
	BTFSC   $3,$2    ; 0123, 1903
	GOTO    _L92     ; 0124, 2892
	XORLW   $7       ; 0125, 3A07
	BTFSC   $3,$2    ; 0126, 1903
	GOTO    _LB4     ; 0127, 28B4
	XORLW   $1       ; 0128, 3A01
	BTFSC   $3,$2    ; 0129, 1903
	GOTO    _LD6     ; 012A, 28D6
	XORLW   $3       ; 012B, 3A03
	BTFSC   $3,$2    ; 012C, 1903
	GOTO    _LF8     ; 012D, 28F8
	GOTO    _L119    ; 012E, 2919
	RET              ; 012F, 0008

.org 0x130 
_L130:
	BSF     $5,$7    ; 0130, 1785
	BSF     $3,$5    ; 0131, 1683
	MOVF    $8,$0    ; 0132, 0808
	ANDLW   $f       ; 0133, 390F
	IORLW   $1       ; 0134, 3801
	MOVWF   $8       ; 0135, 0088
	BCF     $3,$5    ; 0136, 1283
	BSF     $5,$0    ; 0137, 1405
	BSF     $3,$5    ; 0138, 1683
	MOVF    $5,$0    ; 0139, 0805
	ANDLW   $f0      ; 013A, 39F0
	IORLW   $10      ; 013B, 3810
	MOVWF   $5       ; 013C, 0085
	BCF     $3,$5    ; 013D, 1283
	BSF     $7,$1    ; 013E, 1487
	BSF     $3,$5    ; 013F, 1683
	MOVF    $10,$0   ; 0140, 0810
	ANDLW   $f       ; 0141, 390F
	IORLW   $1       ; 0142, 3801
	MOVWF   $10      ; 0143, 0090
	BCF     $3,$5    ; 0144, 1283
	BSF     $7,$0    ; 0145, 1407
	BSF     $3,$5    ; 0146, 1683
	MOVF    $1c,$0   ; 0147, 081C
	ANDLW   $f0      ; 0148, 39F0
	IORLW   $1       ; 0149, 3801
	MOVWF   $1c      ; 014A, 009C
	BCF     $3,$5    ; 014B, 1283
	BSF     $6,$7    ; 014C, 1786
	BSF     $3,$5    ; 014D, 1683
	MOVF    $f,$0    ; 014E, 080F
	ANDLW   $f       ; 014F, 390F
	IORLW   $10      ; 0150, 3810
	MOVWF   $f       ; 0151, 008F
	BCF     $3,$5    ; 0152, 1283
	BSF     $5,$2    ; 0153, 1505
	BSF     $3,$5    ; 0154, 1683
	MOVF    $6,$0    ; 0155, 0806
	ANDLW   $f0      ; 0156, 39F0
	IORLW   $1       ; 0157, 3801
	MOVWF   $6       ; 0158, 0086
	RET              ; 0159, 0008

.org 0x15A 
_L15A:
	BSF     $3,$5    ; 015A, 1683
	MOVF    $f,$0    ; 015B, 080F
	ANDLW   $f       ; 015C, 390F
	IORLW   $60      ; 015D, 3860
	MOVWF   $f       ; 015E, 008F
	RET              ; 015F, 0008

.org 0x160 
_L160:
	BSF     $3,$5    ; 0160, 1683
	MOVF    $6,$0    ; 0161, 0806
	ANDLW   $f0      ; 0162, 39F0
	IORLW   $6       ; 0163, 3806
	MOVWF   $6       ; 0164, 0086
	RET              ; 0165, 0008

.org 0x166 
_L166:
	BSF     $3,$5    ; 0166, 1683
	MOVF    $1c,$0   ; 0167, 081C
	ANDLW   $f0      ; 0168, 39F0
	IORLW   $6       ; 0169, 3806
	MOVWF   $1c      ; 016A, 009C
	RET              ; 016B, 0008

.org 0x16C 
_L16C:
	BSF     $3,$5    ; 016C, 1683
	MOVF    $10,$0   ; 016D, 0810
	ANDLW   $f       ; 016E, 390F
	IORLW   $6       ; 016F, 3806
	MOVWF   $10      ; 0170, 0090
	RET              ; 0171, 0008

.org 0x172 
_L172:
	BSF     $3,$5    ; 0172, 1683
	MOVF    $8,$0    ; 0173, 0808
	ANDLW   $f       ; 0174, 390F
	IORLW   $6       ; 0175, 3806
	MOVWF   $8       ; 0176, 0088
	RET              ; 0177, 0008

.org 0x178 
_L178:
	BSF     $3,$5    ; 0178, 1683
	MOVF    $5,$0    ; 0179, 0805
	ANDLW   $f0      ; 017A, 39F0
	IORLW   $60      ; 017B, 3860
	MOVWF   $5       ; 017C, 0085
	RET              ; 017D, 0008

.org 0x17E 
_L17E:
	CALL    _L195    ; 017E, 2195
	BCF     $a,$3    ; 017F, 118A
	CALL    _L185    ; 0180, 2185
	BCF     $a,$3    ; 0181, 118A
	CALL    _L1CA    ; 0182, 21CA
	BCF     $a,$3    ; 0183, 118A
	GOTO    _L1B5    ; 0184, 29B5

.org 0x185 
_L185:
	BCF     $3,$5    ; 0185, 1283
	BCF     $3,$6    ; 0186, 1303
	BSF     $11,$6   ; 0187, 1711
	BCF     $b,$4    ; 0188, 120B
	BCF     $c,$4    ; 0189, 120C
	BCF     $11,$4   ; 018A, 1211
	MOVLW   $f0      ; 018B, 30F0
	ANDWF   $11,$1   ; 018C, 0591
	MOVLW   $3       ; 018D, 3003
	IORWF   $11,$1   ; 018E, 0491
	MOVLW   $ce      ; 018F, 30CE
	MOVWF   $1       ; 0190, 0081
	MOVWF   $10      ; 0191, 0090
	BSF     $b,$4    ; 0192, 160B
	BCF     $11,$6   ; 0193, 1311
	RET              ; 0194, 0008

.org 0x195 
_L195:
	MOVF    $f,$0    ; 0195, 080F
	ANDLW   $fc      ; 0196, 39FC
	IORLW   $3       ; 0197, 3803
	MOVWF   $f       ; 0198, 008F
	CALL    _L1A4    ; 0199, 21A4
	BCF     $a,$3    ; 019A, 118A
	BCF     $3,$5    ; 019B, 1283
	BCF     $3,$6    ; 019C, 1303
	BCF     $f,$3    ; 019D, 118F
	CALL    _L1A4    ; 019E, 21A4
	BCF     $a,$3    ; 019F, 118A
	BCF     $3,$5    ; 01A0, 1283
	BCF     $3,$6    ; 01A1, 1303
	BSF     $f,$2    ; 01A2, 150F
	GOTO    _L1A4    ; 01A3, 29A4

.org 0x1A4 
_L1A4:
	NOP              ; 01A4, 0000
	NOP              ; 01A5, 0000
	NOP              ; 01A6, 0000
	NOP              ; 01A7, 0000
	NOP              ; 01A8, 0000
	NOP              ; 01A9, 0000
	NOP              ; 01AA, 0000
	NOP              ; 01AB, 0000
	NOP              ; 01AC, 0000
	NOP              ; 01AD, 0000
	NOP              ; 01AE, 0000
	NOP              ; 01AF, 0000
	NOP              ; 01B0, 0000
	NOP              ; 01B1, 0000
	NOP              ; 01B2, 0000
	NOP              ; 01B3, 0000
	RET              ; 01B4, 0008

.org 0x1B5 
_L1B5:
	BCF     $d,$0    ; 01B5, 100D
	BCF     $e,$0    ; 01B6, 100E
	BSF     $16,$6   ; 01B7, 1716
	BSF     $16,$5   ; 01B8, 1696
	BSF     $16,$4   ; 01B9, 1616
	MOVLW   $f3      ; 01BA, 30F3
	BSF     $3,$5    ; 01BB, 1683
	ANDWF   $1,$1    ; 01BC, 0581
	MOVLW   $c       ; 01BD, 300C
	IORWF   $1,$1    ; 01BE, 0481
	CLRWDT           ; 01BF, 0064
	BCF     $b,$3    ; 01C0, 118B
	BCF     $3,$5    ; 01C1, 1283
	MOVLW   $fc      ; 01C2, 30FC
	BCF     $3,$6    ; 01C3, 1303
	BCF     $c,$3    ; 01C4, 118C
	BSF     $3,$5    ; 01C5, 1683
	ANDWF   $1,$1    ; 01C6, 0581
	MOVLW   $3       ; 01C7, 3003
	IORWF   $1,$1    ; 01C8, 0481
	RET              ; 01C9, 0008

.org 0x1CA 
_L1CA:
	MOVLW   $7a      ; 01CA, 307A
	MOVWF   $5       ; 01CB, 0085
	MOVLW   $1c      ; 01CC, 301C
	BSF     $3,$5    ; 01CD, 1683
	MOVWF   $8       ; 01CE, 0088
	MOVLW   $13      ; 01CF, 3013
	MOVWF   $7       ; 01D0, 0087
	MOVLW   $81      ; 01D1, 3081
	MOVWF   $6       ; 01D2, 0086
	MOVLW   $31      ; 01D3, 3031
	MOVWF   $5       ; 01D4, 0085
	MOVLW   $7f      ; 01D5, 307F
	BCF     $3,$5    ; 01D6, 1283
	MOVWF   $6       ; 01D7, 0086
	MOVLW   $13      ; 01D8, 3013
	BSF     $3,$5    ; 01D9, 1683
	MOVWF   $f       ; 01DA, 008F
	MOVLW   $31      ; 01DB, 3031
	MOVWF   $e       ; 01DC, 008E
	MOVLW   $13      ; 01DD, 3013
	MOVWF   $d       ; 01DE, 008D
	MOVLW   $11      ; 01DF, 3011
	MOVWF   $c       ; 01E0, 008C
	BCF     $3,$5    ; 01E1, 1283
	CLRF    $7       ; 01E2, 0187
	BSF     $3,$5    ; 01E3, 1683
	MOVWF   $10      ; 01E4, 0090
	MOVLW   $d8      ; 01E5, 30D8
	BCF     $3,$5    ; 01E6, 1283
	BSF     $3,$6    ; 01E7, 1703
	ANDWF   $5,$1    ; 01E8, 0585
	MOVLW   $f8      ; 01E9, 30F8
	BCF     $3,$6    ; 01EA, 1303
	ANDWF   $18,$1   ; 01EB, 0598
	MOVLW   $5       ; 01EC, 3005
	IORWF   $18,$1   ; 01ED, 0498
	MOVLW   $3f      ; 01EE, 303F
	ANDWF   $19,$1   ; 01EF, 0599
	RET              ; 01F0, 0008

.org 0x1F1 
_L1F1:
	BTFSS   $73,$5   ; 01F1, 1EF3
	GOTO    _L1F5    ; 01F2, 29F5
	BCF     $73,$5   ; 01F3, 12F3
	CLRWDT           ; 01F4, 0064

.org 0x1F5 
_L1F5:
	BTFSS   $73,$7   ; 01F5, 1FF3
	GOTO    _L1F1    ; 01F6, 29F1
	BCF     $73,$7   ; 01F7, 13F3
	CALL    _L1FB    ; 01F8, 21FB
	BCF     $a,$3    ; 01F9, 118A
	GOTO    _L1F1    ; 01FA, 29F1

.org 0x1FB 
_L1FB:
	MOVLW   $65      ; 01FB, 3065
	INCF    $74,$1   ; 01FC, 0AF4
	SUBWF   $74,$0   ; 01FD, 0274
	BTFSS   $3,$0    ; 01FE, 1C03
	RET              ; 01FF, 0008
	CLRF    $74      ; 0200, 01F4
	BCF     $3,$5    ; 0201, 1283
	BCF     $3,$6    ; 0202, 1303
	BSF     $20,$3   ; 0203, 15A0
	BSF     $20,$4   ; 0204, 1620
	BSF     $24,$4   ; 0205, 1624
	RET              ; 0206, 0008

.org 0x207 
_L207:
	CLRF    $70      ; 0207, 01F0
	CLRF    $71      ; 0208, 01F1
	CLRF    $72      ; 0209, 01F2
	CLRF    $73      ; 020A, 01F3
	CLRF    $74      ; 020B, 01F4
	CLRF    $75      ; 020C, 01F5
	CLRF    $76      ; 020D, 01F6
	CLRF    $77      ; 020E, 01F7
	CLRF    $20      ; 020F, 01A0
	CLRF    $21      ; 0210, 01A1
	CLRF    $22      ; 0211, 01A2
	CLRF    $23      ; 0212, 01A3
	CLRF    $24      ; 0213, 01A4
	CLRF    $25      ; 0214, 01A5
	CLRF    $26      ; 0215, 01A6
	CLRF    $27      ; 0216, 01A7
	CLRF    $3       ; 0217, 0183
	BCF     $a,$3    ; 0218, 118A
	GOTO    _L21A    ; 0219, 2A1A

.org 0x21A 
_L21A:
	CLRWDT           ; 021A, 0064
	CLRF    $b       ; 021B, 018B
	BCF     $3,$5    ; 021C, 1283
	BCF     $3,$6    ; 021D, 1303
	CLRF    $d       ; 021E, 018D
	BCF     $a,$3    ; 021F, 118A
	CALL    _L17E    ; 0220, 217E
	BCF     $a,$3    ; 0221, 118A
	BCF     $a,$3    ; 0222, 118A
	CALL    _L1F1    ; 0223, 21F1
	BCF     $a,$3    ; 0224, 118A
	GOTO    _L11     ; 0225, 2811

.end  

