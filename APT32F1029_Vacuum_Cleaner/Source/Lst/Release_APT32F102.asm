
.//Obj/Release_APT32F102.elf:     file format elf32-csky-little


Disassembly of section .text:

00000000 <vector_table>:
void tk_parameter_init(void)
{
/****************************************************
//TK parameter define
*****************************************************/
	TK_IO_ENABLE=TCH_EN(6)|TCH_EN(7)|TCH_EN(8)|TCH_EN(9)|TCH_EN(10)|TCH_EN(11)|TCH_EN(12)|TCH_EN(13);	
       0:	0000010c 	.long	0x0000010c
       4:	00003022 	.long	0x00003022
	TK_senprd[0]=50;								//TCH0 scan period = TCH0 sens
       8:	00003012 	.long	0x00003012
	TK_senprd[11]=50;								//TCH11 scan period = TCH11 sens
	TK_senprd[12]=50;								//TCH12 scan period = TCH12 sens
	TK_senprd[13]=50;								//TCH13 scan period = TCH13 sens
	TK_senprd[14]=50;								//TCH14 scan period = TCH14 sens
	TK_senprd[15]=50;								//TCH15 scan period = TCH15 sens
	TK_senprd[16]=50;								//TCH16 scan period = TCH16 sens
       c:	00000184 	.long	0x00000184
	TK_senprd[1]=50;								//TCH1 scan period = TCH1 sens
      10:	0000301a 	.long	0x0000301a
	TK_senprd[3]=50;								//TCH3 scan period = TCH3 sens
      14:	00002fd8 	.long	0x00002fd8
	TK_senprd[5]=50;								//TCH5 scan period = TCH5 sens
      18:	00000184 	.long	0x00000184
	TK_senprd[7]=50;								//TCH7 scan period = TCH7 sens
      1c:	0000300a 	.long	0x0000300a
	TK_senprd[9]=50;								//TCH9 scan period = TCH9 sens
      20:	00003002 	.long	0x00003002
	TK_senprd[11]=50;								//TCH11 scan period = TCH11 sens
      24:	00000184 	.long	0x00000184
	TK_senprd[13]=50;								//TCH13 scan period = TCH13 sens
      28:	00000184 	.long	0x00000184
	TK_senprd[15]=50;								//TCH15 scan period = TCH15 sens
      2c:	00000184 	.long	0x00000184
	TK_Triggerlevel[0]=60;							//TCH0 TK_Trigger level
      30:	00000184 	.long	0x00000184
      34:	00000184 	.long	0x00000184
	TK_Triggerlevel[1]=60;							//TCH1 TK_Trigger level
	TK_Triggerlevel[2]=60;							//TCH2 TK_Trigger level
      38:	00000184 	.long	0x00000184
	TK_Triggerlevel[3]=60;							//TCH3 TK_Trigger level
	TK_Triggerlevel[4]=60;							//TCH4 TK_Trigger level
      3c:	00000184 	.long	0x00000184
	TK_Triggerlevel[5]=60;							//TCH5 TK_Trigger level
	TK_Triggerlevel[6]=60;							//TCH6 TK_Trigger level
      40:	00002ffa 	.long	0x00002ffa
	TK_Triggerlevel[7]=60;							//TCH7 TK_Trigger level
	TK_Triggerlevel[8]=60;							//TCH8 TK_Trigger level
      44:	00002ff2 	.long	0x00002ff2
	TK_Triggerlevel[9]=60;							//TCH9 TK_Trigger level
	TK_Triggerlevel[10]=60;							//TCH10 TK_Trigger level
      48:	00002fea 	.long	0x00002fea
	TK_Triggerlevel[11]=60;							//TCH11 TK_Trigger level
	TK_Triggerlevel[12]=60;							//TCH12 TK_Trigger level
      4c:	00002fe2 	.long	0x00002fe2
	TK_Triggerlevel[13]=60;							//TCH13 TK_Trigger level
	TK_Triggerlevel[14]=60;							//TCH14 TK_Trigger level
	TK_Triggerlevel[15]=60;							//TCH15 TK_Trigger level
      50:	00000184 	.long	0x00000184
	TK_Triggerlevel[16]=60;							//TCH16 TK_Trigger level
	Press_debounce_data=5;							//Press debounce 1~10
      54:	00000184 	.long	0x00000184
      58:	00000184 	.long	0x00000184
	Release_debounce_data=5;						//Release debounce 1~10
      5c:	00000184 	.long	0x00000184
	Key_mode=0;										//Key mode 0=single key 1=multi key
      60:	00000184 	.long	0x00000184
	MultiTimes_Filter=0;							//MultiTimes Filter,>4 ENABLE <4 DISABLE
      64:	00000184 	.long	0x00000184
	Valid_Key_Num=4;								//Valid Key number when touched
      68:	00000184 	.long	0x00000184
      6c:	00000184 	.long	0x00000184
	Base_Speed=10;									//baseline update speed
      70:	00000184 	.long	0x00000184
	TK_longpress_time=16;							//longpress rebuild time = _TK_longpress_time1*1s  0=disable
      74:	00000184 	.long	0x00000184
      78:	00000184 	.long	0x00000184
	TK_BaseCnt=59999;								//10ms  TK_BaseCnt=10ms*48M/8-1,this register need to modify when mcu's Freq changed
      7c:	00002fda 	.long	0x00002fda
/****************************************************
//TK function define
*****************************************************/
	TK_Lowpower_mode=DISABLE;						//touch key can goto sleep when TK lowpower mode enable
      80:	00004828 	.long	0x00004828
      84:	00002780 	.long	0x00002780
	TK_Lowpower_level=2;							//0=20ms 1=50ms 2=100ms 3=150ms 4=200ms,Scan interval when sleep
      88:	00002878 	.long	0x00002878
	TK_Wakeup_level=50;								//touch key Trigger level in sleep
      8c:	000028e0 	.long	0x000028e0
      90:	00002948 	.long	0x00002948
/****************************************************
//TK special parameter define
*****************************************************/
	TK_PSEL_MODE=TK_PSEL_AVDD;						//tk power sel:TK_PSEL_FVR/TK_PSEL_AVDD   when select TK_PSEL_FVR PA0.2(TCH3) need a 104 cap
      94:	00000184 	.long	0x00000184
	TK_FVR_LEVEL=TK_FVR_4096V;						//FVR level:TK_FVR_2048V/TK_FVR_4096V
      98:	00002af0 	.long	0x00002af0
	TK_EC_LEVEL=TK_EC_3V;							//C0 voltage sel:TK_EC_1V/TK_EC_2V/TK_EC_3V/TK_EC_3_6V
      9c:	00002df8 	.long	0x00002df8
      a0:	00002e28 	.long	0x00002e28
	TK_icon[0]=4;									//TCH0 TK Scan icon
      a4:	00002b24 	.long	0x00002b24
      a8:	00000184 	.long	0x00000184
	TK_icon[1]=4;									//TCH1 TK Scan icon
	TK_icon[2]=4;									//TCH2 TK Scan icon
      ac:	00000184 	.long	0x00000184
	TK_icon[3]=4;									//TCH3 TK Scan icon
	TK_icon[4]=4;									//TCH4 TK Scan icon
      b0:	00002ba4 	.long	0x00002ba4
	TK_icon[5]=4;									//TCH5 TK Scan icon
	TK_icon[6]=4;									//TCH6 TK Scan icon
      b4:	00002c14 	.long	0x00002c14
	TK_icon[7]=4;									//TCH7 TK Scan icon
	TK_icon[8]=4;									//TCH8 TK Scan icon
      b8:	00003108 	.long	0x00003108
	TK_icon[9]=4;									//TCH9 TK Scan icon
	TK_icon[10]=4;									//TCH10 TK Scan icon
      bc:	00002c50 	.long	0x00002c50
	TK_icon[11]=4;									//TCH11 TK Scan icon
	TK_icon[12]=4;									//TCH12 TK Scan icon
      c0:	00000184 	.long	0x00000184
	TK_icon[13]=4;									//TCH13 TK Scan icon
	TK_icon[14]=4;									//TCH14 TK Scan icon
      c4:	00003032 	.long	0x00003032
	TK_Wheel_Seq[0]=14;								
	TK_Wheel_Seq[1]=0;
	TK_Wheel_Seq[2]=15;
	TK_Wheel_Seq[3]=1;	
#endif
      c8:	00000184 	.long	0x00000184
      cc:	00002c8c 	.long	0x00002c8c
      d0:	00002d74 	.long	0x00002d74
      d4:	00002e58 	.long	0x00002e58
      d8:	00002ea0 	.long	0x00002ea0
      dc:	00002efc 	.long	0x00002efc
      e0:	0000302a 	.long	0x0000302a
      e4:	00004788 	.long	0x00004788
      e8:	00002f5c 	.long	0x00002f5c
      ec:	00000184 	.long	0x00000184
      f0:	00003300 	.long	0x00003300
      f4:	00002f90 	.long	0x00002f90
      f8:	00000184 	.long	0x00000184
      fc:	00000184 	.long	0x00000184
     100:	55aa0005 	.long	0x55aa0005
	...

0000010c <__start>:
//  .long __start
__start:

	
  //initialize all registers
  movi r0, 0
     10c:	3000      	movi      	r0, 0
  movi r1, 0
     10e:	3100      	movi      	r1, 0
  movi r2, 0
     110:	3200      	movi      	r2, 0
  movi r3, 0
     112:	3300      	movi      	r3, 0
  movi r4, 0
     114:	3400      	movi      	r4, 0
  movi r5, 0
     116:	3500      	movi      	r5, 0
  movi r6, 0
     118:	3600      	movi      	r6, 0
  movi r7, 0
     11a:	3700      	movi      	r7, 0
  //movi r13, 0
  //movi r14, 0
  //movi r15, 0

//set VBR
  lrw r2, vector_table
     11c:	105b      	lrw      	r2, 0x0	// 188 <DummyHandler+0x4>
  mtcr r2, cr<1,0>
     11e:	c0026421 	mtcr      	r2, cr<1, 0>

//enable EE bit of psr
  mfcr r2, cr<0,0>
     122:	c0006022 	mfcr      	r2, cr<0, 0>
  bseti r2, r2, 8
     126:	3aa8      	bseti      	r2, 8
  mtcr r2, cr<0,0>
     128:	c0026420 	mtcr      	r2, cr<0, 0>
//  st.w    r2, (r1,0x4)
//  movi    r2, 0x1
//  st.w    r2, (r1,0x0)

//disable power peak 
  lrw     r1, 0xe000ef90
     12c:	1038      	lrw      	r1, 0xe000ef90	// 18c <DummyHandler+0x8>
  movi    r2, 0x0
     12e:	3200      	movi      	r2, 0
  st.w    r2, (r1, 0x0)
     130:	b140      	st.w      	r2, (r1, 0x0)



//initialize kernel stack
  lrw  r7, __kernel_stack
     132:	10f8      	lrw      	r7, 0x20000ff8	// 190 <DummyHandler+0xc>
  mov r14,r7
     134:	6f9f      	mov      	r14, r7
  subi r6,r7,0x4
     136:	5fcf      	subi      	r6, r7, 4

  //lrw  r3, 0x40
  lrw  r3, 0x04
     138:	3304      	movi      	r3, 4
	
  subu r4, r7, r3
     13a:	5f8d      	subu      	r4, r7, r3
  lrw  r5, 0x0
     13c:	3500      	movi      	r5, 0

0000013e <INIT_KERLE_STACK>:
INIT_KERLE_STACK:
  addi r4, 0x4
     13e:	2403      	addi      	r4, 4
  st.w r5, (r4)
     140:	b4a0      	st.w      	r5, (r4, 0x0)
  //cmphs r7, r4
  cmphs r6, r4
     142:	6518      	cmphs      	r6, r4
  bt  INIT_KERLE_STACK
     144:	0bfd      	bt      	0x13e	// 13e <INIT_KERLE_STACK>

00000146 <__to_main>:
        
__to_main:
  lrw r0,__main
     146:	1014      	lrw      	r0, 0x1ac0	// 194 <DummyHandler+0x10>
  jsr r0
     148:	7bc1      	jsr      	r0
  mov r0, r0
     14a:	6c03      	mov      	r0, r0
  mov r0, r0
     14c:	6c03      	mov      	r0, r0


  
  lrw r15, __exit
     14e:	ea8f0013 	lrw      	r15, 0x160	// 198 <DummyHandler+0x14>
  lrw r0,main
     152:	1013      	lrw      	r0, 0x303c	// 19c <DummyHandler+0x18>
  jmp r0
     154:	7800      	jmp      	r0
  mov r0, r0
     156:	6c03      	mov      	r0, r0
  mov r0, r0
     158:	6c03      	mov      	r0, r0
  mov r0, r0
     15a:	6c03      	mov      	r0, r0
  mov r0, r0
     15c:	6c03      	mov      	r0, r0
  mov r0, r0
     15e:	6c03      	mov      	r0, r0

00000160 <__exit>:

.export __exit
__exit:

  lrw r4, 0x20003000
     160:	1090      	lrw      	r4, 0x20003000	// 1a0 <DummyHandler+0x1c>
  //lrw r5, 0x0
  mov r5, r0
     162:	6d43      	mov      	r5, r0
  st.w r5, (r4)
     164:	b4a0      	st.w      	r5, (r4, 0x0)

  mfcr r1, cr<0,0>
     166:	c0006021 	mfcr      	r1, cr<0, 0>
  lrw  r1, 0xFFFF
     16a:	102f      	lrw      	r1, 0xffff	// 1a4 <DummyHandler+0x20>
  mtcr r1, cr<11,0>
     16c:	c001642b 	mtcr      	r1, cr<11, 0>
  lrw     r1, 0xFFF
     170:	102e      	lrw      	r1, 0xfff	// 1a8 <DummyHandler+0x24>
  movi    r0, 0x0
     172:	3000      	movi      	r0, 0
  st      r1, (r0)
     174:	b020      	st.w      	r1, (r0, 0x0)

00000176 <__fail>:

.export __fail
__fail:
  lrw  r1, 0xEEEE
     176:	102e      	lrw      	r1, 0xeeee	// 1ac <DummyHandler+0x28>
  mtcr r1, cr<11,0>
     178:	c001642b 	mtcr      	r1, cr<11, 0>
  lrw     r1, 0xEEE
     17c:	102d      	lrw      	r1, 0xeee	// 1b0 <DummyHandler+0x2c>
  movi    r0, 0x0
     17e:	3000      	movi      	r0, 0
  st      r1, (r0)
     180:	b020      	st.w      	r1, (r0, 0x0)

00000182 <__dummy>:

__dummy:
  br      __fail
     182:	07fa      	br      	0x176	// 176 <__fail>

00000184 <DummyHandler>:

.export DummyHandler
DummyHandler:
  br      __fail
     184:	07f9      	br      	0x176	// 176 <__fail>
     186:	0000      	.short	0x0000
     188:	00000000 	.long	0x00000000
     18c:	e000ef90 	.long	0xe000ef90
     190:	20000ff8 	.long	0x20000ff8
     194:	00001ac0 	.long	0x00001ac0
     198:	00000160 	.long	0x00000160
     19c:	0000303c 	.long	0x0000303c
     1a0:	20003000 	.long	0x20003000
     1a4:	0000ffff 	.long	0x0000ffff
     1a8:	00000fff 	.long	0x00000fff
     1ac:	0000eeee 	.long	0x0000eeee
     1b0:	00000eee 	.long	0x00000eee

000001b4 <__GI_pow>:
     1b4:	14d4      	push      	r4-r7, r15
     1b6:	142d      	subi      	r14, r14, 52
     1b8:	b860      	st.w      	r3, (r14, 0x0)
     1ba:	4361      	lsli      	r3, r3, 1
     1bc:	4b81      	lsri      	r4, r3, 1
     1be:	b842      	st.w      	r2, (r14, 0x8)
     1c0:	6c90      	or      	r2, r4
     1c2:	3a40      	cmpnei      	r2, 0
     1c4:	6dc3      	mov      	r7, r0
     1c6:	6d87      	mov      	r6, r1
     1c8:	0803      	bt      	0x1ce	// 1ce <__GI_pow+0x1a>
     1ca:	e8000462 	br      	0xa8e	// a8e <__GI_pow+0x8da>
     1ce:	41a1      	lsli      	r5, r1, 1
     1d0:	4da1      	lsri      	r5, r5, 1
     1d2:	0055      	lrw      	r2, 0x7ff00000	// 578 <__GI_pow+0x3c4>
     1d4:	6549      	cmplt      	r2, r5
     1d6:	080c      	bt      	0x1ee	// 1ee <__GI_pow+0x3a>
     1d8:	6496      	cmpne      	r5, r2
     1da:	0803      	bt      	0x1e0	// 1e0 <__GI_pow+0x2c>
     1dc:	3840      	cmpnei      	r0, 0
     1de:	0808      	bt      	0x1ee	// 1ee <__GI_pow+0x3a>
     1e0:	6509      	cmplt      	r2, r4
     1e2:	0806      	bt      	0x1ee	// 1ee <__GI_pow+0x3a>
     1e4:	6492      	cmpne      	r4, r2
     1e6:	080e      	bt      	0x202	// 202 <__GI_pow+0x4e>
     1e8:	9802      	ld.w      	r0, (r14, 0x8)
     1ea:	3840      	cmpnei      	r0, 0
     1ec:	0c0b      	bf      	0x202	// 202 <__GI_pow+0x4e>
     1ee:	9842      	ld.w      	r2, (r14, 0x8)
     1f0:	9860      	ld.w      	r3, (r14, 0x0)
     1f2:	6c1f      	mov      	r0, r7
     1f4:	6c5b      	mov      	r1, r6
     1f6:	e0000713 	bsr      	0x101c	// 101c <__adddf3>
     1fa:	6d03      	mov      	r4, r0
     1fc:	6c13      	mov      	r0, r4
     1fe:	140d      	addi      	r14, r14, 52
     200:	1494      	pop      	r4-r7, r15
     202:	3edf      	btsti      	r6, 31
     204:	0c51      	bf      	0x2a6	// 2a6 <__GI_pow+0xf2>
     206:	0121      	lrw      	r1, 0x43400000	// 57c <__GI_pow+0x3c8>
     208:	2900      	subi      	r1, 1
     20a:	6505      	cmplt      	r1, r4
     20c:	084b      	bt      	0x2a2	// 2a2 <__GI_pow+0xee>
     20e:	0162      	lrw      	r3, 0x3ff00000	// 580 <__GI_pow+0x3cc>
     210:	2b00      	subi      	r3, 1
     212:	650d      	cmplt      	r3, r4
     214:	0c49      	bf      	0x2a6	// 2a6 <__GI_pow+0xf2>
     216:	5454      	asri      	r2, r4, 20
     218:	0104      	lrw      	r0, 0xfffffc01	// 584 <__GI_pow+0x3d0>
     21a:	6080      	addu      	r2, r0
     21c:	3a34      	cmplti      	r2, 21
     21e:	0821      	bt      	0x260	// 260 <__GI_pow+0xac>
     220:	3334      	movi      	r3, 52
     222:	60ca      	subu      	r3, r2
     224:	9842      	ld.w      	r2, (r14, 0x8)
     226:	708d      	lsr      	r2, r3
     228:	6c4b      	mov      	r1, r2
     22a:	704c      	lsl      	r1, r3
     22c:	9802      	ld.w      	r0, (r14, 0x8)
     22e:	6442      	cmpne      	r0, r1
     230:	083b      	bt      	0x2a6	// 2a6 <__GI_pow+0xf2>
     232:	3101      	movi      	r1, 1
     234:	6884      	and      	r2, r1
     236:	3302      	movi      	r3, 2
     238:	5b49      	subu      	r2, r3, r2
     23a:	9802      	ld.w      	r0, (r14, 0x8)
     23c:	3840      	cmpnei      	r0, 0
     23e:	b841      	st.w      	r2, (r14, 0x4)
     240:	0862      	bt      	0x304	// 304 <__GI_pow+0x150>
     242:	0151      	lrw      	r2, 0x7ff00000	// 578 <__GI_pow+0x3c4>
     244:	6492      	cmpne      	r4, r2
     246:	081f      	bt      	0x284	// 284 <__GI_pow+0xd0>
     248:	012f      	lrw      	r1, 0xc0100000	// 588 <__GI_pow+0x3d4>
     24a:	6054      	addu      	r1, r5
     24c:	6dc4      	or      	r7, r1
     24e:	3f40      	cmpnei      	r7, 0
     250:	082d      	bt      	0x2aa	// 2aa <__GI_pow+0xf6>
     252:	9860      	ld.w      	r3, (r14, 0x0)
     254:	3200      	movi      	r2, 0
     256:	6c4f      	mov      	r1, r3
     258:	3000      	movi      	r0, 0
     25a:	e00006f9 	bsr      	0x104c	// 104c <__subdf3>
     25e:	07ce      	br      	0x1fa	// 1fa <__GI_pow+0x46>
     260:	9822      	ld.w      	r1, (r14, 0x8)
     262:	3940      	cmpnei      	r1, 0
     264:	084e      	bt      	0x300	// 300 <__GI_pow+0x14c>
     266:	3114      	movi      	r1, 20
     268:	604a      	subu      	r1, r2
     26a:	6c93      	mov      	r2, r4
     26c:	7086      	asr      	r2, r1
     26e:	6c0b      	mov      	r0, r2
     270:	7004      	lsl      	r0, r1
     272:	6412      	cmpne      	r4, r0
     274:	0c03      	bf      	0x27a	// 27a <__GI_pow+0xc6>
     276:	e8000471 	br      	0xb58	// b58 <__GI_pow+0x9a4>
     27a:	3101      	movi      	r1, 1
     27c:	6884      	and      	r2, r1
     27e:	3002      	movi      	r0, 2
     280:	5869      	subu      	r3, r0, r2
     282:	b861      	st.w      	r3, (r14, 0x4)
     284:	0220      	lrw      	r1, 0x3ff00000	// 580 <__GI_pow+0x3cc>
     286:	6452      	cmpne      	r4, r1
     288:	0825      	bt      	0x2d2	// 2d2 <__GI_pow+0x11e>
     28a:	9880      	ld.w      	r4, (r14, 0x0)
     28c:	3cdf      	btsti      	r4, 31
     28e:	0803      	bt      	0x294	// 294 <__GI_pow+0xe0>
     290:	e8000407 	br      	0xa9e	// a9e <__GI_pow+0x8ea>
     294:	6c9f      	mov      	r2, r7
     296:	6cdb      	mov      	r3, r6
     298:	3000      	movi      	r0, 0
     29a:	0225      	lrw      	r1, 0x3ff00000	// 580 <__GI_pow+0x3cc>
     29c:	e000080e 	bsr      	0x12b8	// 12b8 <__divdf3>
     2a0:	07ad      	br      	0x1fa	// 1fa <__GI_pow+0x46>
     2a2:	3202      	movi      	r2, 2
     2a4:	07cb      	br      	0x23a	// 23a <__GI_pow+0x86>
     2a6:	3200      	movi      	r2, 0
     2a8:	07c9      	br      	0x23a	// 23a <__GI_pow+0x86>
     2aa:	0269      	lrw      	r3, 0x3ff00000	// 580 <__GI_pow+0x3cc>
     2ac:	2b00      	subi      	r3, 1
     2ae:	654d      	cmplt      	r3, r5
     2b0:	9800      	ld.w      	r0, (r14, 0x0)
     2b2:	0c08      	bf      	0x2c2	// 2c2 <__GI_pow+0x10e>
     2b4:	38df      	btsti      	r0, 31
     2b6:	0803      	bt      	0x2bc	// 2bc <__GI_pow+0x108>
     2b8:	e80003ef 	br      	0xa96	// a96 <__GI_pow+0x8e2>
     2bc:	3400      	movi      	r4, 0
     2be:	3100      	movi      	r1, 0
     2c0:	079e      	br      	0x1fc	// 1fc <__GI_pow+0x48>
     2c2:	38df      	btsti      	r0, 31
     2c4:	0ffc      	bf      	0x2bc	// 2bc <__GI_pow+0x108>
     2c6:	3400      	movi      	r4, 0
     2c8:	6c43      	mov      	r1, r0
     2ca:	3280      	movi      	r2, 128
     2cc:	4278      	lsli      	r3, r2, 24
     2ce:	604c      	addu      	r1, r3
     2d0:	0796      	br      	0x1fc	// 1fc <__GI_pow+0x48>
     2d2:	3380      	movi      	r3, 128
     2d4:	4317      	lsli      	r0, r3, 23
     2d6:	9840      	ld.w      	r2, (r14, 0x0)
     2d8:	640a      	cmpne      	r2, r0
     2da:	0808      	bt      	0x2ea	// 2ea <__GI_pow+0x136>
     2dc:	6c9f      	mov      	r2, r7
     2de:	6cdb      	mov      	r3, r6
     2e0:	6c1f      	mov      	r0, r7
     2e2:	6c5b      	mov      	r1, r6
     2e4:	e00006d0 	bsr      	0x1084	// 1084 <__muldf3>
     2e8:	0789      	br      	0x1fa	// 1fa <__GI_pow+0x46>
     2ea:	0276      	lrw      	r3, 0x3fe00000	// 58c <__GI_pow+0x3d8>
     2ec:	9820      	ld.w      	r1, (r14, 0x0)
     2ee:	64c6      	cmpne      	r1, r3
     2f0:	080a      	bt      	0x304	// 304 <__GI_pow+0x150>
     2f2:	3edf      	btsti      	r6, 31
     2f4:	0808      	bt      	0x304	// 304 <__GI_pow+0x150>
     2f6:	6c1f      	mov      	r0, r7
     2f8:	6c5b      	mov      	r1, r6
     2fa:	e0000445 	bsr      	0xb84	// b84 <__GI_sqrt>
     2fe:	077e      	br      	0x1fa	// 1fa <__GI_pow+0x46>
     300:	3300      	movi      	r3, 0
     302:	b861      	st.w      	r3, (r14, 0x4)
     304:	6c1f      	mov      	r0, r7
     306:	6c5b      	mov      	r1, r6
     308:	b883      	st.w      	r4, (r14, 0xc)
     30a:	e000042a 	bsr      	0xb5e	// b5e <__GI_fabs>
     30e:	3f40      	cmpnei      	r7, 0
     310:	6d03      	mov      	r4, r0
     312:	9863      	ld.w      	r3, (r14, 0xc)
     314:	0826      	bt      	0x360	// 360 <__GI_pow+0x1ac>
     316:	3d40      	cmpnei      	r5, 0
     318:	0c05      	bf      	0x322	// 322 <__GI_pow+0x16e>
     31a:	4642      	lsli      	r2, r6, 2
     31c:	0302      	lrw      	r0, 0xffc00000	// 590 <__GI_pow+0x3dc>
     31e:	640a      	cmpne      	r2, r0
     320:	0820      	bt      	0x360	// 360 <__GI_pow+0x1ac>
     322:	9840      	ld.w      	r2, (r14, 0x0)
     324:	3adf      	btsti      	r2, 31
     326:	0c08      	bf      	0x336	// 336 <__GI_pow+0x182>
     328:	6c93      	mov      	r2, r4
     32a:	6cc7      	mov      	r3, r1
     32c:	3000      	movi      	r0, 0
     32e:	032a      	lrw      	r1, 0x3ff00000	// 580 <__GI_pow+0x3cc>
     330:	e00007c4 	bsr      	0x12b8	// 12b8 <__divdf3>
     334:	6d03      	mov      	r4, r0
     336:	3edf      	btsti      	r6, 31
     338:	0f62      	bf      	0x1fc	// 1fc <__GI_pow+0x48>
     33a:	036b      	lrw      	r3, 0xc0100000	// 588 <__GI_pow+0x3d4>
     33c:	614c      	addu      	r5, r3
     33e:	9801      	ld.w      	r0, (r14, 0x4)
     340:	6d40      	or      	r5, r0
     342:	3d40      	cmpnei      	r5, 0
     344:	080a      	bt      	0x358	// 358 <__GI_pow+0x1a4>
     346:	6c93      	mov      	r2, r4
     348:	6cc7      	mov      	r3, r1
     34a:	6c0b      	mov      	r0, r2
     34c:	6c4f      	mov      	r1, r3
     34e:	e000067f 	bsr      	0x104c	// 104c <__subdf3>
     352:	6c83      	mov      	r2, r0
     354:	6cc7      	mov      	r3, r1
     356:	07a3      	br      	0x29c	// 29c <__GI_pow+0xe8>
     358:	9841      	ld.w      	r2, (r14, 0x4)
     35a:	3a41      	cmpnei      	r2, 1
     35c:	0b50      	bt      	0x1fc	// 1fc <__GI_pow+0x48>
     35e:	07b6      	br      	0x2ca	// 2ca <__GI_pow+0x116>
     360:	4e5f      	lsri      	r2, r6, 31
     362:	2a00      	subi      	r2, 1
     364:	b847      	st.w      	r2, (r14, 0x1c)
     366:	9807      	ld.w      	r0, (r14, 0x1c)
     368:	9841      	ld.w      	r2, (r14, 0x4)
     36a:	6c80      	or      	r2, r0
     36c:	3a40      	cmpnei      	r2, 0
     36e:	0804      	bt      	0x376	// 376 <__GI_pow+0x1c2>
     370:	6c9f      	mov      	r2, r7
     372:	6cdb      	mov      	r3, r6
     374:	07eb      	br      	0x34a	// 34a <__GI_pow+0x196>
     376:	0357      	lrw      	r2, 0x41e00000	// 594 <__GI_pow+0x3e0>
     378:	64c9      	cmplt      	r2, r3
     37a:	0cbf      	bf      	0x4f8	// 4f8 <__GI_pow+0x344>
     37c:	0358      	lrw      	r2, 0x43f00000	// 598 <__GI_pow+0x3e4>
     37e:	64c9      	cmplt      	r2, r3
     380:	037f      	lrw      	r3, 0x3ff00000	// 580 <__GI_pow+0x3cc>
     382:	0c0c      	bf      	0x39a	// 39a <__GI_pow+0x1e6>
     384:	2b00      	subi      	r3, 1
     386:	654d      	cmplt      	r3, r5
     388:	080f      	bt      	0x3a6	// 3a6 <__GI_pow+0x1f2>
     38a:	9820      	ld.w      	r1, (r14, 0x0)
     38c:	39df      	btsti      	r1, 31
     38e:	0f97      	bf      	0x2bc	// 2bc <__GI_pow+0x108>
     390:	035c      	lrw      	r2, 0x8800759c	// 59c <__GI_pow+0x3e8>
     392:	037b      	lrw      	r3, 0x7e37e43c	// 5a0 <__GI_pow+0x3ec>
     394:	6c0b      	mov      	r0, r2
     396:	6c4f      	mov      	r1, r3
     398:	07a6      	br      	0x2e4	// 2e4 <__GI_pow+0x130>
     39a:	2b01      	subi      	r3, 2
     39c:	654d      	cmplt      	r3, r5
     39e:	0ff6      	bf      	0x38a	// 38a <__GI_pow+0x1d6>
     3a0:	1318      	lrw      	r0, 0x3ff00000	// 580 <__GI_pow+0x3cc>
     3a2:	6541      	cmplt      	r0, r5
     3a4:	0c05      	bf      	0x3ae	// 3ae <__GI_pow+0x1fa>
     3a6:	9800      	ld.w      	r0, (r14, 0x0)
     3a8:	3820      	cmplti      	r0, 1
     3aa:	0ff3      	bf      	0x390	// 390 <__GI_pow+0x1dc>
     3ac:	0788      	br      	0x2bc	// 2bc <__GI_pow+0x108>
     3ae:	3200      	movi      	r2, 0
     3b0:	1374      	lrw      	r3, 0x3ff00000	// 580 <__GI_pow+0x3cc>
     3b2:	6c1f      	mov      	r0, r7
     3b4:	6c5b      	mov      	r1, r6
     3b6:	36c0      	movi      	r6, 192
     3b8:	e000064a 	bsr      	0x104c	// 104c <__subdf3>
     3bc:	4657      	lsli      	r2, r6, 23
     3be:	137a      	lrw      	r3, 0x3ff71547	// 5a4 <__GI_pow+0x3f0>
     3c0:	6d43      	mov      	r5, r0
     3c2:	6d07      	mov      	r4, r1
     3c4:	e0000660 	bsr      	0x1084	// 1084 <__muldf3>
     3c8:	6dc3      	mov      	r7, r0
     3ca:	6d87      	mov      	r6, r1
     3cc:	1357      	lrw      	r2, 0xf85ddf44	// 5a8 <__GI_pow+0x3f4>
     3ce:	1378      	lrw      	r3, 0x3e54ae0b	// 5ac <__GI_pow+0x3f8>
     3d0:	6c17      	mov      	r0, r5
     3d2:	6c53      	mov      	r1, r4
     3d4:	e0000658 	bsr      	0x1084	// 1084 <__muldf3>
     3d8:	b803      	st.w      	r0, (r14, 0xc)
     3da:	b824      	st.w      	r1, (r14, 0x10)
     3dc:	3200      	movi      	r2, 0
     3de:	1375      	lrw      	r3, 0x3fd00000	// 5b0 <__GI_pow+0x3fc>
     3e0:	6c17      	mov      	r0, r5
     3e2:	6c53      	mov      	r1, r4
     3e4:	e0000650 	bsr      	0x1084	// 1084 <__muldf3>
     3e8:	6c83      	mov      	r2, r0
     3ea:	6cc7      	mov      	r3, r1
     3ec:	1312      	lrw      	r0, 0x55555555	// 5b4 <__GI_pow+0x400>
     3ee:	1333      	lrw      	r1, 0x3fd55555	// 5b8 <__GI_pow+0x404>
     3f0:	e000062e 	bsr      	0x104c	// 104c <__subdf3>
     3f4:	6c97      	mov      	r2, r5
     3f6:	6cd3      	mov      	r3, r4
     3f8:	e0000646 	bsr      	0x1084	// 1084 <__muldf3>
     3fc:	6c83      	mov      	r2, r0
     3fe:	6cc7      	mov      	r3, r1
     400:	3000      	movi      	r0, 0
     402:	1323      	lrw      	r1, 0x3fe00000	// 58c <__GI_pow+0x3d8>
     404:	e0000624 	bsr      	0x104c	// 104c <__subdf3>
     408:	b805      	st.w      	r0, (r14, 0x14)
     40a:	6c97      	mov      	r2, r5
     40c:	6cd3      	mov      	r3, r4
     40e:	b826      	st.w      	r1, (r14, 0x18)
     410:	6c17      	mov      	r0, r5
     412:	6c53      	mov      	r1, r4
     414:	e0000638 	bsr      	0x1084	// 1084 <__muldf3>
     418:	6c83      	mov      	r2, r0
     41a:	6cc7      	mov      	r3, r1
     41c:	9805      	ld.w      	r0, (r14, 0x14)
     41e:	9826      	ld.w      	r1, (r14, 0x18)
     420:	e0000632 	bsr      	0x1084	// 1084 <__muldf3>
     424:	1346      	lrw      	r2, 0x652b82fe	// 5bc <__GI_pow+0x408>
     426:	1360      	lrw      	r3, 0x3ff71547	// 5a4 <__GI_pow+0x3f0>
     428:	e000062e 	bsr      	0x1084	// 1084 <__muldf3>
     42c:	6c83      	mov      	r2, r0
     42e:	6cc7      	mov      	r3, r1
     430:	9803      	ld.w      	r0, (r14, 0xc)
     432:	9824      	ld.w      	r1, (r14, 0x10)
     434:	e000060c 	bsr      	0x104c	// 104c <__subdf3>
     438:	6c83      	mov      	r2, r0
     43a:	6cc7      	mov      	r3, r1
     43c:	6d43      	mov      	r5, r0
     43e:	6d07      	mov      	r4, r1
     440:	6c1f      	mov      	r0, r7
     442:	6c5b      	mov      	r1, r6
     444:	e00005ec 	bsr      	0x101c	// 101c <__adddf3>
     448:	6c9f      	mov      	r2, r7
     44a:	6cdb      	mov      	r3, r6
     44c:	3000      	movi      	r0, 0
     44e:	b823      	st.w      	r1, (r14, 0xc)
     450:	e00005fe 	bsr      	0x104c	// 104c <__subdf3>
     454:	6c83      	mov      	r2, r0
     456:	6cc7      	mov      	r3, r1
     458:	6c17      	mov      	r0, r5
     45a:	6c53      	mov      	r1, r4
     45c:	e00005f8 	bsr      	0x104c	// 104c <__subdf3>
     460:	6d07      	mov      	r4, r1
     462:	9821      	ld.w      	r1, (r14, 0x4)
     464:	2900      	subi      	r1, 1
     466:	9847      	ld.w      	r2, (r14, 0x1c)
     468:	6c48      	or      	r1, r2
     46a:	3940      	cmpnei      	r1, 0
     46c:	6d43      	mov      	r5, r0
     46e:	0c02      	bf      	0x472	// 472 <__GI_pow+0x2be>
     470:	05f0      	br      	0x850	// 850 <__GI_pow+0x69c>
     472:	1274      	lrw      	r3, 0xbff00000	// 5c0 <__GI_pow+0x40c>
     474:	b861      	st.w      	r3, (r14, 0x4)
     476:	9860      	ld.w      	r3, (r14, 0x0)
     478:	3200      	movi      	r2, 0
     47a:	9802      	ld.w      	r0, (r14, 0x8)
     47c:	6c4f      	mov      	r1, r3
     47e:	e00005e7 	bsr      	0x104c	// 104c <__subdf3>
     482:	9863      	ld.w      	r3, (r14, 0xc)
     484:	3200      	movi      	r2, 0
     486:	e00005ff 	bsr      	0x1084	// 1084 <__muldf3>
     48a:	6dc3      	mov      	r7, r0
     48c:	6d87      	mov      	r6, r1
     48e:	9842      	ld.w      	r2, (r14, 0x8)
     490:	9860      	ld.w      	r3, (r14, 0x0)
     492:	6c17      	mov      	r0, r5
     494:	6c53      	mov      	r1, r4
     496:	e00005f7 	bsr      	0x1084	// 1084 <__muldf3>
     49a:	6c83      	mov      	r2, r0
     49c:	6cc7      	mov      	r3, r1
     49e:	6c1f      	mov      	r0, r7
     4a0:	6c5b      	mov      	r1, r6
     4a2:	e00005bd 	bsr      	0x101c	// 101c <__adddf3>
     4a6:	6dc3      	mov      	r7, r0
     4a8:	9860      	ld.w      	r3, (r14, 0x0)
     4aa:	6d87      	mov      	r6, r1
     4ac:	3200      	movi      	r2, 0
     4ae:	9823      	ld.w      	r1, (r14, 0xc)
     4b0:	3000      	movi      	r0, 0
     4b2:	e00005e9 	bsr      	0x1084	// 1084 <__muldf3>
     4b6:	b802      	st.w      	r0, (r14, 0x8)
     4b8:	b803      	st.w      	r0, (r14, 0xc)
     4ba:	b824      	st.w      	r1, (r14, 0x10)
     4bc:	6c83      	mov      	r2, r0
     4be:	6cc7      	mov      	r3, r1
     4c0:	6d47      	mov      	r5, r1
     4c2:	6c1f      	mov      	r0, r7
     4c4:	6c5b      	mov      	r1, r6
     4c6:	e00005ab 	bsr      	0x101c	// 101c <__adddf3>
     4ca:	6d07      	mov      	r4, r1
     4cc:	113e      	lrw      	r1, 0x40900000	// 5c4 <__GI_pow+0x410>
     4ce:	2900      	subi      	r1, 1
     4d0:	6505      	cmplt      	r1, r4
     4d2:	b800      	st.w      	r0, (r14, 0x0)
     4d4:	0803      	bt      	0x4da	// 4da <__GI_pow+0x326>
     4d6:	e80002b3 	br      	0xa3c	// a3c <__GI_pow+0x888>
     4da:	117c      	lrw      	r3, 0xbf700000	// 5c8 <__GI_pow+0x414>
     4dc:	60d0      	addu      	r3, r4
     4de:	6cc0      	or      	r3, r0
     4e0:	3b40      	cmpnei      	r3, 0
     4e2:	0802      	bt      	0x4e6	// 4e6 <__GI_pow+0x332>
     4e4:	05b8      	br      	0x854	// 854 <__GI_pow+0x6a0>
     4e6:	114e      	lrw      	r2, 0x8800759c	// 59c <__GI_pow+0x3e8>
     4e8:	116e      	lrw      	r3, 0x7e37e43c	// 5a0 <__GI_pow+0x3ec>
     4ea:	3000      	movi      	r0, 0
     4ec:	9821      	ld.w      	r1, (r14, 0x4)
     4ee:	e00005cb 	bsr      	0x1084	// 1084 <__muldf3>
     4f2:	114b      	lrw      	r2, 0x8800759c	// 59c <__GI_pow+0x3e8>
     4f4:	116b      	lrw      	r3, 0x7e37e43c	// 5a0 <__GI_pow+0x3ec>
     4f6:	06f7      	br      	0x2e4	// 2e4 <__GI_pow+0x130>
     4f8:	11d5      	lrw      	r6, 0xfffff	// 5cc <__GI_pow+0x418>
     4fa:	6559      	cmplt      	r6, r5
     4fc:	09a6      	bt      	0x848	// 848 <__GI_pow+0x694>
     4fe:	6c13      	mov      	r0, r4
     500:	3200      	movi      	r2, 0
     502:	107f      	lrw      	r3, 0x43400000	// 57c <__GI_pow+0x3c8>
     504:	e00005c0 	bsr      	0x1084	// 1084 <__muldf3>
     508:	3700      	movi      	r7, 0
     50a:	6d03      	mov      	r4, r0
     50c:	6d47      	mov      	r5, r1
     50e:	2f34      	subi      	r7, 53
     510:	5514      	asri      	r0, r5, 20
     512:	103d      	lrw      	r1, 0xfffffc01	// 584 <__GI_pow+0x3d0>
     514:	45ac      	lsli      	r5, r5, 12
     516:	4d4c      	lsri      	r2, r5, 12
     518:	6004      	addu      	r0, r1
     51a:	116e      	lrw      	r3, 0x3988e	// 5d0 <__GI_pow+0x41c>
     51c:	601c      	addu      	r0, r7
     51e:	648d      	cmplt      	r3, r2
     520:	10f8      	lrw      	r7, 0x3ff00000	// 580 <__GI_pow+0x3cc>
     522:	b804      	st.w      	r0, (r14, 0x10)
     524:	6dc8      	or      	r7, r2
     526:	0c09      	bf      	0x538	// 538 <__GI_pow+0x384>
     528:	11cb      	lrw      	r6, 0xbb679	// 5d4 <__GI_pow+0x420>
     52a:	6499      	cmplt      	r6, r2
     52c:	0d90      	bf      	0x84c	// 84c <__GI_pow+0x698>
     52e:	6c83      	mov      	r2, r0
     530:	2200      	addi      	r2, 1
     532:	110a      	lrw      	r0, 0xfff00000	// 5d8 <__GI_pow+0x424>
     534:	b844      	st.w      	r2, (r14, 0x10)
     536:	61c0      	addu      	r7, r0
     538:	3500      	movi      	r5, 0
     53a:	45c3      	lsli      	r6, r5, 3
     53c:	1168      	lrw      	r3, 0x4c4c	// 5dc <__GI_pow+0x428>
     53e:	4523      	lsli      	r1, r5, 3
     540:	60d8      	addu      	r3, r6
     542:	9340      	ld.w      	r2, (r3, 0x0)
     544:	b828      	st.w      	r1, (r14, 0x20)
     546:	9361      	ld.w      	r3, (r3, 0x4)
     548:	6c13      	mov      	r0, r4
     54a:	6c5f      	mov      	r1, r7
     54c:	b845      	st.w      	r2, (r14, 0x14)
     54e:	b866      	st.w      	r3, (r14, 0x18)
     550:	e000057e 	bsr      	0x104c	// 104c <__subdf3>
     554:	b809      	st.w      	r0, (r14, 0x24)
     556:	9845      	ld.w      	r2, (r14, 0x14)
     558:	9866      	ld.w      	r3, (r14, 0x18)
     55a:	b82a      	st.w      	r1, (r14, 0x28)
     55c:	6c13      	mov      	r0, r4
     55e:	6c5f      	mov      	r1, r7
     560:	e000055e 	bsr      	0x101c	// 101c <__adddf3>
     564:	6c83      	mov      	r2, r0
     566:	6cc7      	mov      	r3, r1
     568:	3000      	movi      	r0, 0
     56a:	1026      	lrw      	r1, 0x3ff00000	// 580 <__GI_pow+0x3cc>
     56c:	e00006a6 	bsr      	0x12b8	// 12b8 <__divdf3>
     570:	6c83      	mov      	r2, r0
     572:	6cc7      	mov      	r3, r1
     574:	0436      	br      	0x5e0	// 5e0 <__GI_pow+0x42c>
     576:	0000      	bkpt
     578:	7ff00000 	.long	0x7ff00000
     57c:	43400000 	.long	0x43400000
     580:	3ff00000 	.long	0x3ff00000
     584:	fffffc01 	.long	0xfffffc01
     588:	c0100000 	.long	0xc0100000
     58c:	3fe00000 	.long	0x3fe00000
     590:	ffc00000 	.long	0xffc00000
     594:	41e00000 	.long	0x41e00000
     598:	43f00000 	.long	0x43f00000
     59c:	8800759c 	.long	0x8800759c
     5a0:	7e37e43c 	.long	0x7e37e43c
     5a4:	3ff71547 	.long	0x3ff71547
     5a8:	f85ddf44 	.long	0xf85ddf44
     5ac:	3e54ae0b 	.long	0x3e54ae0b
     5b0:	3fd00000 	.long	0x3fd00000
     5b4:	55555555 	.long	0x55555555
     5b8:	3fd55555 	.long	0x3fd55555
     5bc:	652b82fe 	.long	0x652b82fe
     5c0:	bff00000 	.long	0xbff00000
     5c4:	40900000 	.long	0x40900000
     5c8:	bf700000 	.long	0xbf700000
     5cc:	000fffff 	.long	0x000fffff
     5d0:	0003988e 	.long	0x0003988e
     5d4:	000bb679 	.long	0x000bb679
     5d8:	fff00000 	.long	0xfff00000
     5dc:	00004c4c 	.long	0x00004c4c
     5e0:	b80b      	st.w      	r0, (r14, 0x2c)
     5e2:	b82c      	st.w      	r1, (r14, 0x30)
     5e4:	9809      	ld.w      	r0, (r14, 0x24)
     5e6:	982a      	ld.w      	r1, (r14, 0x28)
     5e8:	e000054e 	bsr      	0x1084	// 1084 <__muldf3>
     5ec:	b803      	st.w      	r0, (r14, 0xc)
     5ee:	3280      	movi      	r2, 128
     5f0:	5701      	asri      	r0, r7, 1
     5f2:	6d87      	mov      	r6, r1
     5f4:	38bd      	bseti      	r0, 29
     5f6:	422c      	lsli      	r1, r2, 12
     5f8:	6004      	addu      	r0, r1
     5fa:	45b2      	lsli      	r5, r5, 18
     5fc:	6140      	addu      	r5, r0
     5fe:	6cd7      	mov      	r3, r5
     600:	3200      	movi      	r2, 0
     602:	6c5b      	mov      	r1, r6
     604:	3000      	movi      	r0, 0
     606:	e000053f 	bsr      	0x1084	// 1084 <__muldf3>
     60a:	6c83      	mov      	r2, r0
     60c:	6cc7      	mov      	r3, r1
     60e:	9809      	ld.w      	r0, (r14, 0x24)
     610:	982a      	ld.w      	r1, (r14, 0x28)
     612:	e000051d 	bsr      	0x104c	// 104c <__subdf3>
     616:	b809      	st.w      	r0, (r14, 0x24)
     618:	9845      	ld.w      	r2, (r14, 0x14)
     61a:	9866      	ld.w      	r3, (r14, 0x18)
     61c:	b82a      	st.w      	r1, (r14, 0x28)
     61e:	3000      	movi      	r0, 0
     620:	6c57      	mov      	r1, r5
     622:	e0000515 	bsr      	0x104c	// 104c <__subdf3>
     626:	6c83      	mov      	r2, r0
     628:	6cc7      	mov      	r3, r1
     62a:	6c13      	mov      	r0, r4
     62c:	6c5f      	mov      	r1, r7
     62e:	e000050f 	bsr      	0x104c	// 104c <__subdf3>
     632:	6cdb      	mov      	r3, r6
     634:	3200      	movi      	r2, 0
     636:	e0000527 	bsr      	0x1084	// 1084 <__muldf3>
     63a:	6c83      	mov      	r2, r0
     63c:	6cc7      	mov      	r3, r1
     63e:	9809      	ld.w      	r0, (r14, 0x24)
     640:	982a      	ld.w      	r1, (r14, 0x28)
     642:	e0000505 	bsr      	0x104c	// 104c <__subdf3>
     646:	984b      	ld.w      	r2, (r14, 0x2c)
     648:	986c      	ld.w      	r3, (r14, 0x30)
     64a:	e000051d 	bsr      	0x1084	// 1084 <__muldf3>
     64e:	9843      	ld.w      	r2, (r14, 0xc)
     650:	6cdb      	mov      	r3, r6
     652:	b805      	st.w      	r0, (r14, 0x14)
     654:	b826      	st.w      	r1, (r14, 0x18)
     656:	6c0b      	mov      	r0, r2
     658:	6c5b      	mov      	r1, r6
     65a:	e0000515 	bsr      	0x1084	// 1084 <__muldf3>
     65e:	ea820113 	lrw      	r2, 0x4a454eef	// aa8 <__GI_pow+0x8f4>
     662:	ea830113 	lrw      	r3, 0x3fca7e28	// aac <__GI_pow+0x8f8>
     666:	6d43      	mov      	r5, r0
     668:	6d07      	mov      	r4, r1
     66a:	e000050d 	bsr      	0x1084	// 1084 <__muldf3>
     66e:	ea820111 	lrw      	r2, 0x93c9db65	// ab0 <__GI_pow+0x8fc>
     672:	ea830111 	lrw      	r3, 0x3fcd864a	// ab4 <__GI_pow+0x900>
     676:	e00004d3 	bsr      	0x101c	// 101c <__adddf3>
     67a:	6c97      	mov      	r2, r5
     67c:	6cd3      	mov      	r3, r4
     67e:	e0000503 	bsr      	0x1084	// 1084 <__muldf3>
     682:	ea82010e 	lrw      	r2, 0xa91d4101	// ab8 <__GI_pow+0x904>
     686:	ea83010e 	lrw      	r3, 0x3fd17460	// abc <__GI_pow+0x908>
     68a:	e00004c9 	bsr      	0x101c	// 101c <__adddf3>
     68e:	6c97      	mov      	r2, r5
     690:	6cd3      	mov      	r3, r4
     692:	e00004f9 	bsr      	0x1084	// 1084 <__muldf3>
     696:	ea82010b 	lrw      	r2, 0x518f264d	// ac0 <__GI_pow+0x90c>
     69a:	ea83010b 	lrw      	r3, 0x3fd55555	// ac4 <__GI_pow+0x910>
     69e:	e00004bf 	bsr      	0x101c	// 101c <__adddf3>
     6a2:	6c97      	mov      	r2, r5
     6a4:	6cd3      	mov      	r3, r4
     6a6:	e00004ef 	bsr      	0x1084	// 1084 <__muldf3>
     6aa:	ea820108 	lrw      	r2, 0xdb6fabff	// ac8 <__GI_pow+0x914>
     6ae:	ea830108 	lrw      	r3, 0x3fdb6db6	// acc <__GI_pow+0x918>
     6b2:	e00004b5 	bsr      	0x101c	// 101c <__adddf3>
     6b6:	6c97      	mov      	r2, r5
     6b8:	6cd3      	mov      	r3, r4
     6ba:	e00004e5 	bsr      	0x1084	// 1084 <__muldf3>
     6be:	ea820105 	lrw      	r2, 0x33333303	// ad0 <__GI_pow+0x91c>
     6c2:	ea830105 	lrw      	r3, 0x3fe33333	// ad4 <__GI_pow+0x920>
     6c6:	e00004ab 	bsr      	0x101c	// 101c <__adddf3>
     6ca:	6dc3      	mov      	r7, r0
     6cc:	6c97      	mov      	r2, r5
     6ce:	6cd3      	mov      	r3, r4
     6d0:	b829      	st.w      	r1, (r14, 0x24)
     6d2:	6c17      	mov      	r0, r5
     6d4:	6c53      	mov      	r1, r4
     6d6:	e00004d7 	bsr      	0x1084	// 1084 <__muldf3>
     6da:	6c83      	mov      	r2, r0
     6dc:	6cc7      	mov      	r3, r1
     6de:	6c1f      	mov      	r0, r7
     6e0:	9829      	ld.w      	r1, (r14, 0x24)
     6e2:	e00004d1 	bsr      	0x1084	// 1084 <__muldf3>
     6e6:	6d43      	mov      	r5, r0
     6e8:	6d07      	mov      	r4, r1
     6ea:	6cdb      	mov      	r3, r6
     6ec:	3200      	movi      	r2, 0
     6ee:	9803      	ld.w      	r0, (r14, 0xc)
     6f0:	6c5b      	mov      	r1, r6
     6f2:	e0000495 	bsr      	0x101c	// 101c <__adddf3>
     6f6:	9845      	ld.w      	r2, (r14, 0x14)
     6f8:	9866      	ld.w      	r3, (r14, 0x18)
     6fa:	e00004c5 	bsr      	0x1084	// 1084 <__muldf3>
     6fe:	6c97      	mov      	r2, r5
     700:	6cd3      	mov      	r3, r4
     702:	e000048d 	bsr      	0x101c	// 101c <__adddf3>
     706:	6d43      	mov      	r5, r0
     708:	6cdb      	mov      	r3, r6
     70a:	b829      	st.w      	r1, (r14, 0x24)
     70c:	3200      	movi      	r2, 0
     70e:	6c5b      	mov      	r1, r6
     710:	3000      	movi      	r0, 0
     712:	e00004b9 	bsr      	0x1084	// 1084 <__muldf3>
     716:	3200      	movi      	r2, 0
     718:	006f      	lrw      	r3, 0x40080000	// ad8 <__GI_pow+0x924>
     71a:	6dc3      	mov      	r7, r0
     71c:	b82a      	st.w      	r1, (r14, 0x28)
     71e:	e000047f 	bsr      	0x101c	// 101c <__adddf3>
     722:	6c97      	mov      	r2, r5
     724:	9869      	ld.w      	r3, (r14, 0x24)
     726:	e000047b 	bsr      	0x101c	// 101c <__adddf3>
     72a:	6d07      	mov      	r4, r1
     72c:	6cc7      	mov      	r3, r1
     72e:	3200      	movi      	r2, 0
     730:	6c5b      	mov      	r1, r6
     732:	3000      	movi      	r0, 0
     734:	e00004a8 	bsr      	0x1084	// 1084 <__muldf3>
     738:	b80b      	st.w      	r0, (r14, 0x2c)
     73a:	b82c      	st.w      	r1, (r14, 0x30)
     73c:	3200      	movi      	r2, 0
     73e:	0078      	lrw      	r3, 0x40080000	// ad8 <__GI_pow+0x924>
     740:	6c53      	mov      	r1, r4
     742:	3000      	movi      	r0, 0
     744:	e0000484 	bsr      	0x104c	// 104c <__subdf3>
     748:	6c9f      	mov      	r2, r7
     74a:	986a      	ld.w      	r3, (r14, 0x28)
     74c:	e0000480 	bsr      	0x104c	// 104c <__subdf3>
     750:	6c83      	mov      	r2, r0
     752:	6cc7      	mov      	r3, r1
     754:	6c17      	mov      	r0, r5
     756:	9829      	ld.w      	r1, (r14, 0x24)
     758:	e000047a 	bsr      	0x104c	// 104c <__subdf3>
     75c:	9843      	ld.w      	r2, (r14, 0xc)
     75e:	6cdb      	mov      	r3, r6
     760:	e0000492 	bsr      	0x1084	// 1084 <__muldf3>
     764:	6d83      	mov      	r6, r0
     766:	6d47      	mov      	r5, r1
     768:	6cd3      	mov      	r3, r4
     76a:	3200      	movi      	r2, 0
     76c:	9805      	ld.w      	r0, (r14, 0x14)
     76e:	9826      	ld.w      	r1, (r14, 0x18)
     770:	e000048a 	bsr      	0x1084	// 1084 <__muldf3>
     774:	6c83      	mov      	r2, r0
     776:	6cc7      	mov      	r3, r1
     778:	6c1b      	mov      	r0, r6
     77a:	6c57      	mov      	r1, r5
     77c:	e0000450 	bsr      	0x101c	// 101c <__adddf3>
     780:	6dc3      	mov      	r7, r0
     782:	6d87      	mov      	r6, r1
     784:	6c83      	mov      	r2, r0
     786:	6cc7      	mov      	r3, r1
     788:	980b      	ld.w      	r0, (r14, 0x2c)
     78a:	982c      	ld.w      	r1, (r14, 0x30)
     78c:	e0000448 	bsr      	0x101c	// 101c <__adddf3>
     790:	33e0      	movi      	r3, 224
     792:	4358      	lsli      	r2, r3, 24
     794:	3000      	movi      	r0, 0
     796:	016d      	lrw      	r3, 0x3feec709	// adc <__GI_pow+0x928>
     798:	6d07      	mov      	r4, r1
     79a:	e0000475 	bsr      	0x1084	// 1084 <__muldf3>
     79e:	b805      	st.w      	r0, (r14, 0x14)
     7a0:	b826      	st.w      	r1, (r14, 0x18)
     7a2:	984b      	ld.w      	r2, (r14, 0x2c)
     7a4:	986c      	ld.w      	r3, (r14, 0x30)
     7a6:	6c53      	mov      	r1, r4
     7a8:	3000      	movi      	r0, 0
     7aa:	e0000451 	bsr      	0x104c	// 104c <__subdf3>
     7ae:	6c83      	mov      	r2, r0
     7b0:	6cc7      	mov      	r3, r1
     7b2:	6c1f      	mov      	r0, r7
     7b4:	6c5b      	mov      	r1, r6
     7b6:	e000044b 	bsr      	0x104c	// 104c <__subdf3>
     7ba:	0155      	lrw      	r2, 0xdc3a03fd	// ae0 <__GI_pow+0x92c>
     7bc:	0177      	lrw      	r3, 0x3feec709	// adc <__GI_pow+0x928>
     7be:	e0000463 	bsr      	0x1084	// 1084 <__muldf3>
     7c2:	6dc3      	mov      	r7, r0
     7c4:	6d47      	mov      	r5, r1
     7c6:	0157      	lrw      	r2, 0x145b01f5	// ae4 <__GI_pow+0x930>
     7c8:	0177      	lrw      	r3, 0xbe3e2fe0	// ae8 <__GI_pow+0x934>
     7ca:	6c53      	mov      	r1, r4
     7cc:	3000      	movi      	r0, 0
     7ce:	e000045b 	bsr      	0x1084	// 1084 <__muldf3>
     7d2:	6c83      	mov      	r2, r0
     7d4:	6cc7      	mov      	r3, r1
     7d6:	6c1f      	mov      	r0, r7
     7d8:	6c57      	mov      	r1, r5
     7da:	e0000421 	bsr      	0x101c	// 101c <__adddf3>
     7de:	01db      	lrw      	r6, 0x4c4c	// aec <__GI_pow+0x938>
     7e0:	9848      	ld.w      	r2, (r14, 0x20)
     7e2:	6188      	addu      	r6, r2
     7e4:	9644      	ld.w      	r2, (r6, 0x10)
     7e6:	9665      	ld.w      	r3, (r6, 0x14)
     7e8:	e000041a 	bsr      	0x101c	// 101c <__adddf3>
     7ec:	b809      	st.w      	r0, (r14, 0x24)
     7ee:	9804      	ld.w      	r0, (r14, 0x10)
     7f0:	b82a      	st.w      	r1, (r14, 0x28)
     7f2:	e0000667 	bsr      	0x14c0	// 14c0 <__floatsidf>
     7f6:	6d83      	mov      	r6, r0
     7f8:	0202      	lrw      	r0, 0x4c4c	// aec <__GI_pow+0x938>
     7fa:	6d47      	mov      	r5, r1
     7fc:	201f      	addi      	r0, 32
     7fe:	9828      	ld.w      	r1, (r14, 0x20)
     800:	6004      	addu      	r0, r1
     802:	9080      	ld.w      	r4, (r0, 0x0)
     804:	90e1      	ld.w      	r7, (r0, 0x4)
     806:	9849      	ld.w      	r2, (r14, 0x24)
     808:	986a      	ld.w      	r3, (r14, 0x28)
     80a:	9805      	ld.w      	r0, (r14, 0x14)
     80c:	9826      	ld.w      	r1, (r14, 0x18)
     80e:	e0000407 	bsr      	0x101c	// 101c <__adddf3>
     812:	6c93      	mov      	r2, r4
     814:	6cdf      	mov      	r3, r7
     816:	e0000403 	bsr      	0x101c	// 101c <__adddf3>
     81a:	6c9b      	mov      	r2, r6
     81c:	6cd7      	mov      	r3, r5
     81e:	e00003ff 	bsr      	0x101c	// 101c <__adddf3>
     822:	6c9b      	mov      	r2, r6
     824:	6cd7      	mov      	r3, r5
     826:	3000      	movi      	r0, 0
     828:	b823      	st.w      	r1, (r14, 0xc)
     82a:	e0000411 	bsr      	0x104c	// 104c <__subdf3>
     82e:	6c93      	mov      	r2, r4
     830:	6cdf      	mov      	r3, r7
     832:	e000040d 	bsr      	0x104c	// 104c <__subdf3>
     836:	9845      	ld.w      	r2, (r14, 0x14)
     838:	9866      	ld.w      	r3, (r14, 0x18)
     83a:	e0000409 	bsr      	0x104c	// 104c <__subdf3>
     83e:	6c83      	mov      	r2, r0
     840:	6cc7      	mov      	r3, r1
     842:	9809      	ld.w      	r0, (r14, 0x24)
     844:	982a      	ld.w      	r1, (r14, 0x28)
     846:	060b      	br      	0x45c	// 45c <__GI_pow+0x2a8>
     848:	3700      	movi      	r7, 0
     84a:	0663      	br      	0x510	// 510 <__GI_pow+0x35c>
     84c:	3501      	movi      	r5, 1
     84e:	0676      	br      	0x53a	// 53a <__GI_pow+0x386>
     850:	0277      	lrw      	r3, 0x3ff00000	// af0 <__GI_pow+0x93c>
     852:	0611      	br      	0x474	// 474 <__GI_pow+0x2c0>
     854:	0257      	lrw      	r2, 0x652b82fe	// af4 <__GI_pow+0x940>
     856:	0276      	lrw      	r3, 0x3c971547	// af8 <__GI_pow+0x944>
     858:	6c1f      	mov      	r0, r7
     85a:	6c5b      	mov      	r1, r6
     85c:	e00003e0 	bsr      	0x101c	// 101c <__adddf3>
     860:	b805      	st.w      	r0, (r14, 0x14)
     862:	b826      	st.w      	r1, (r14, 0x18)
     864:	9842      	ld.w      	r2, (r14, 0x8)
     866:	6cd7      	mov      	r3, r5
     868:	9800      	ld.w      	r0, (r14, 0x0)
     86a:	6c53      	mov      	r1, r4
     86c:	e00003f0 	bsr      	0x104c	// 104c <__subdf3>
     870:	6c83      	mov      	r2, r0
     872:	6cc7      	mov      	r3, r1
     874:	9805      	ld.w      	r0, (r14, 0x14)
     876:	9826      	ld.w      	r1, (r14, 0x18)
     878:	e00005ca 	bsr      	0x140c	// 140c <__gtdf2>
     87c:	3820      	cmplti      	r0, 1
     87e:	0802      	bt      	0x882	// 882 <__GI_pow+0x6ce>
     880:	0633      	br      	0x4e6	// 4e6 <__GI_pow+0x332>
     882:	4421      	lsli      	r1, r4, 1
     884:	4901      	lsri      	r0, r1, 1
     886:	0361      	lrw      	r3, 0x3fe00000	// afc <__GI_pow+0x948>
     888:	640d      	cmplt      	r3, r0
     88a:	0cfd      	bf      	0xa84	// a84 <__GI_pow+0x8d0>
     88c:	5034      	asri      	r1, r0, 20
     88e:	0342      	lrw      	r2, 0xfffffc02	// b00 <__GI_pow+0x94c>
     890:	3080      	movi      	r0, 128
     892:	6048      	addu      	r1, r2
     894:	404d      	lsli      	r2, r0, 13
     896:	7086      	asr      	r2, r1
     898:	6090      	addu      	r2, r4
     89a:	4261      	lsli      	r3, r2, 1
     89c:	4b35      	lsri      	r1, r3, 21
     89e:	0305      	lrw      	r0, 0xfffffc01	// b04 <__GI_pow+0x950>
     8a0:	6040      	addu      	r1, r0
     8a2:	0365      	lrw      	r3, 0xfffff	// b08 <__GI_pow+0x954>
     8a4:	70c6      	asr      	r3, r1
     8a6:	6c0b      	mov      	r0, r2
     8a8:	680d      	andn      	r0, r3
     8aa:	424c      	lsli      	r2, r2, 12
     8ac:	6cc3      	mov      	r3, r0
     8ae:	4a4c      	lsri      	r2, r2, 12
     8b0:	3014      	movi      	r0, 20
     8b2:	3ab4      	bseti      	r2, 20
     8b4:	5825      	subu      	r1, r0, r1
     8b6:	7086      	asr      	r2, r1
     8b8:	3cdf      	btsti      	r4, 31
     8ba:	b840      	st.w      	r2, (r14, 0x0)
     8bc:	0c05      	bf      	0x8c6	// 8c6 <__GI_pow+0x712>
     8be:	9840      	ld.w      	r2, (r14, 0x0)
     8c0:	3400      	movi      	r4, 0
     8c2:	610a      	subu      	r4, r2
     8c4:	b880      	st.w      	r4, (r14, 0x0)
     8c6:	3200      	movi      	r2, 0
     8c8:	9802      	ld.w      	r0, (r14, 0x8)
     8ca:	6c57      	mov      	r1, r5
     8cc:	e00003c0 	bsr      	0x104c	// 104c <__subdf3>
     8d0:	b803      	st.w      	r0, (r14, 0xc)
     8d2:	b824      	st.w      	r1, (r14, 0x10)
     8d4:	9803      	ld.w      	r0, (r14, 0xc)
     8d6:	6c9f      	mov      	r2, r7
     8d8:	6cdb      	mov      	r3, r6
     8da:	9824      	ld.w      	r1, (r14, 0x10)
     8dc:	e00003a0 	bsr      	0x101c	// 101c <__adddf3>
     8e0:	3200      	movi      	r2, 0
     8e2:	0374      	lrw      	r3, 0x3fe62e43	// b0c <__GI_pow+0x958>
     8e4:	3000      	movi      	r0, 0
     8e6:	6d07      	mov      	r4, r1
     8e8:	e00003ce 	bsr      	0x1084	// 1084 <__muldf3>
     8ec:	6d47      	mov      	r5, r1
     8ee:	9843      	ld.w      	r2, (r14, 0xc)
     8f0:	9864      	ld.w      	r3, (r14, 0x10)
     8f2:	b802      	st.w      	r0, (r14, 0x8)
     8f4:	6c53      	mov      	r1, r4
     8f6:	3000      	movi      	r0, 0
     8f8:	e00003aa 	bsr      	0x104c	// 104c <__subdf3>
     8fc:	6c83      	mov      	r2, r0
     8fe:	6cc7      	mov      	r3, r1
     900:	6c1f      	mov      	r0, r7
     902:	6c5b      	mov      	r1, r6
     904:	e00003a4 	bsr      	0x104c	// 104c <__subdf3>
     908:	035d      	lrw      	r2, 0xfefa39ef	// b10 <__GI_pow+0x95c>
     90a:	037c      	lrw      	r3, 0x3fe62e42	// b14 <__GI_pow+0x960>
     90c:	e00003bc 	bsr      	0x1084	// 1084 <__muldf3>
     910:	6dc3      	mov      	r7, r0
     912:	6d87      	mov      	r6, r1
     914:	035e      	lrw      	r2, 0xca86c39	// b18 <__GI_pow+0x964>
     916:	037d      	lrw      	r3, 0xbe205c61	// b1c <__GI_pow+0x968>
     918:	6c53      	mov      	r1, r4
     91a:	3000      	movi      	r0, 0
     91c:	e00003b4 	bsr      	0x1084	// 1084 <__muldf3>
     920:	6c83      	mov      	r2, r0
     922:	6cc7      	mov      	r3, r1
     924:	6c1f      	mov      	r0, r7
     926:	6c5b      	mov      	r1, r6
     928:	e000037a 	bsr      	0x101c	// 101c <__adddf3>
     92c:	6d07      	mov      	r4, r1
     92e:	6c83      	mov      	r2, r0
     930:	6cc7      	mov      	r3, r1
     932:	b803      	st.w      	r0, (r14, 0xc)
     934:	6c57      	mov      	r1, r5
     936:	9802      	ld.w      	r0, (r14, 0x8)
     938:	e0000372 	bsr      	0x101c	// 101c <__adddf3>
     93c:	9842      	ld.w      	r2, (r14, 0x8)
     93e:	6cd7      	mov      	r3, r5
     940:	6dc3      	mov      	r7, r0
     942:	6d87      	mov      	r6, r1
     944:	e0000384 	bsr      	0x104c	// 104c <__subdf3>
     948:	6c83      	mov      	r2, r0
     94a:	6cc7      	mov      	r3, r1
     94c:	9803      	ld.w      	r0, (r14, 0xc)
     94e:	6c53      	mov      	r1, r4
     950:	e000037e 	bsr      	0x104c	// 104c <__subdf3>
     954:	b802      	st.w      	r0, (r14, 0x8)
     956:	b823      	st.w      	r1, (r14, 0xc)
     958:	6c9f      	mov      	r2, r7
     95a:	6cdb      	mov      	r3, r6
     95c:	6c1f      	mov      	r0, r7
     95e:	6c5b      	mov      	r1, r6
     960:	e0000392 	bsr      	0x1084	// 1084 <__muldf3>
     964:	134f      	lrw      	r2, 0x72bea4d0	// b20 <__GI_pow+0x96c>
     966:	1370      	lrw      	r3, 0x3e663769	// b24 <__GI_pow+0x970>
     968:	6d43      	mov      	r5, r0
     96a:	6d07      	mov      	r4, r1
     96c:	e000038c 	bsr      	0x1084	// 1084 <__muldf3>
     970:	134e      	lrw      	r2, 0xc5d26bf1	// b28 <__GI_pow+0x974>
     972:	136f      	lrw      	r3, 0x3ebbbd41	// b2c <__GI_pow+0x978>
     974:	e000036c 	bsr      	0x104c	// 104c <__subdf3>
     978:	6c97      	mov      	r2, r5
     97a:	6cd3      	mov      	r3, r4
     97c:	e0000384 	bsr      	0x1084	// 1084 <__muldf3>
     980:	134c      	lrw      	r2, 0xaf25de2c	// b30 <__GI_pow+0x97c>
     982:	136d      	lrw      	r3, 0x3f11566a	// b34 <__GI_pow+0x980>
     984:	e000034c 	bsr      	0x101c	// 101c <__adddf3>
     988:	6c97      	mov      	r2, r5
     98a:	6cd3      	mov      	r3, r4
     98c:	e000037c 	bsr      	0x1084	// 1084 <__muldf3>
     990:	134a      	lrw      	r2, 0x16bebd93	// b38 <__GI_pow+0x984>
     992:	136b      	lrw      	r3, 0x3f66c16c	// b3c <__GI_pow+0x988>
     994:	e000035c 	bsr      	0x104c	// 104c <__subdf3>
     998:	6c97      	mov      	r2, r5
     99a:	6cd3      	mov      	r3, r4
     99c:	e0000374 	bsr      	0x1084	// 1084 <__muldf3>
     9a0:	1348      	lrw      	r2, 0x5555553e	// b40 <__GI_pow+0x98c>
     9a2:	1369      	lrw      	r3, 0x3fc55555	// b44 <__GI_pow+0x990>
     9a4:	e000033c 	bsr      	0x101c	// 101c <__adddf3>
     9a8:	6c97      	mov      	r2, r5
     9aa:	6cd3      	mov      	r3, r4
     9ac:	e000036c 	bsr      	0x1084	// 1084 <__muldf3>
     9b0:	6c83      	mov      	r2, r0
     9b2:	6cc7      	mov      	r3, r1
     9b4:	6c1f      	mov      	r0, r7
     9b6:	6c5b      	mov      	r1, r6
     9b8:	e000034a 	bsr      	0x104c	// 104c <__subdf3>
     9bc:	6d43      	mov      	r5, r0
     9be:	6d07      	mov      	r4, r1
     9c0:	6c83      	mov      	r2, r0
     9c2:	6cc7      	mov      	r3, r1
     9c4:	6c1f      	mov      	r0, r7
     9c6:	6c5b      	mov      	r1, r6
     9c8:	e000035e 	bsr      	0x1084	// 1084 <__muldf3>
     9cc:	3380      	movi      	r3, 128
     9ce:	b804      	st.w      	r0, (r14, 0x10)
     9d0:	b825      	st.w      	r1, (r14, 0x14)
     9d2:	3200      	movi      	r2, 0
     9d4:	4377      	lsli      	r3, r3, 23
     9d6:	6c17      	mov      	r0, r5
     9d8:	6c53      	mov      	r1, r4
     9da:	e0000339 	bsr      	0x104c	// 104c <__subdf3>
     9de:	6c83      	mov      	r2, r0
     9e0:	6cc7      	mov      	r3, r1
     9e2:	9804      	ld.w      	r0, (r14, 0x10)
     9e4:	9825      	ld.w      	r1, (r14, 0x14)
     9e6:	e0000469 	bsr      	0x12b8	// 12b8 <__divdf3>
     9ea:	6d07      	mov      	r4, r1
     9ec:	6d43      	mov      	r5, r0
     9ee:	9842      	ld.w      	r2, (r14, 0x8)
     9f0:	9863      	ld.w      	r3, (r14, 0xc)
     9f2:	6c1f      	mov      	r0, r7
     9f4:	6c5b      	mov      	r1, r6
     9f6:	e0000347 	bsr      	0x1084	// 1084 <__muldf3>
     9fa:	9842      	ld.w      	r2, (r14, 0x8)
     9fc:	9863      	ld.w      	r3, (r14, 0xc)
     9fe:	e000030f 	bsr      	0x101c	// 101c <__adddf3>
     a02:	6c83      	mov      	r2, r0
     a04:	6cc7      	mov      	r3, r1
     a06:	6c17      	mov      	r0, r5
     a08:	6c53      	mov      	r1, r4
     a0a:	e0000321 	bsr      	0x104c	// 104c <__subdf3>
     a0e:	6c9f      	mov      	r2, r7
     a10:	6cdb      	mov      	r3, r6
     a12:	e000031d 	bsr      	0x104c	// 104c <__subdf3>
     a16:	6c83      	mov      	r2, r0
     a18:	6cc7      	mov      	r3, r1
     a1a:	3000      	movi      	r0, 0
     a1c:	1135      	lrw      	r1, 0x3ff00000	// af0 <__GI_pow+0x93c>
     a1e:	e0000317 	bsr      	0x104c	// 104c <__subdf3>
     a22:	9840      	ld.w      	r2, (r14, 0x0)
     a24:	4274      	lsli      	r3, r2, 20
     a26:	60c4      	addu      	r3, r1
     a28:	5394      	asri      	r4, r3, 20
     a2a:	3c20      	cmplti      	r4, 1
     a2c:	0c2f      	bf      	0xa8a	// a8a <__GI_pow+0x8d6>
     a2e:	9840      	ld.w      	r2, (r14, 0x0)
     a30:	e000009a 	bsr      	0xb64	// b64 <__GI_scalbn>
     a34:	3200      	movi      	r2, 0
     a36:	9861      	ld.w      	r3, (r14, 0x4)
     a38:	e800fc56 	br      	0x2e4	// 2e4 <__GI_pow+0x130>
     a3c:	4401      	lsli      	r0, r4, 1
     a3e:	4861      	lsri      	r3, r0, 1
     a40:	1242      	lrw      	r2, 0x4090cbff	// b48 <__GI_pow+0x994>
     a42:	64c9      	cmplt      	r2, r3
     a44:	0f1f      	bf      	0x882	// 882 <__GI_pow+0x6ce>
     a46:	1222      	lrw      	r1, 0x3f6f3400	// b4c <__GI_pow+0x998>
     a48:	6050      	addu      	r1, r4
     a4a:	9800      	ld.w      	r0, (r14, 0x0)
     a4c:	6c40      	or      	r1, r0
     a4e:	3940      	cmpnei      	r1, 0
     a50:	0c0b      	bf      	0xa66	// a66 <__GI_pow+0x8b2>
     a52:	1240      	lrw      	r2, 0xc2f8f359	// b50 <__GI_pow+0x99c>
     a54:	1260      	lrw      	r3, 0x1a56e1f	// b54 <__GI_pow+0x9a0>
     a56:	3000      	movi      	r0, 0
     a58:	9821      	ld.w      	r1, (r14, 0x4)
     a5a:	e0000315 	bsr      	0x1084	// 1084 <__muldf3>
     a5e:	115d      	lrw      	r2, 0xc2f8f359	// b50 <__GI_pow+0x99c>
     a60:	117d      	lrw      	r3, 0x1a56e1f	// b54 <__GI_pow+0x9a0>
     a62:	e800fc41 	br      	0x2e4	// 2e4 <__GI_pow+0x130>
     a66:	9842      	ld.w      	r2, (r14, 0x8)
     a68:	6cd7      	mov      	r3, r5
     a6a:	9800      	ld.w      	r0, (r14, 0x0)
     a6c:	6c53      	mov      	r1, r4
     a6e:	e00002ef 	bsr      	0x104c	// 104c <__subdf3>
     a72:	6c83      	mov      	r2, r0
     a74:	6cc7      	mov      	r3, r1
     a76:	6c1f      	mov      	r0, r7
     a78:	6c5b      	mov      	r1, r6
     a7a:	e0000505 	bsr      	0x1484	// 1484 <__ledf2>
     a7e:	3820      	cmplti      	r0, 1
     a80:	0f01      	bf      	0x882	// 882 <__GI_pow+0x6ce>
     a82:	07e8      	br      	0xa52	// a52 <__GI_pow+0x89e>
     a84:	3500      	movi      	r5, 0
     a86:	b8a0      	st.w      	r5, (r14, 0x0)
     a88:	0726      	br      	0x8d4	// 8d4 <__GI_pow+0x720>
     a8a:	6c4f      	mov      	r1, r3
     a8c:	07d4      	br      	0xa34	// a34 <__GI_pow+0x880>
     a8e:	3400      	movi      	r4, 0
     a90:	1038      	lrw      	r1, 0x3ff00000	// af0 <__GI_pow+0x93c>
     a92:	e800fbb5 	br      	0x1fc	// 1fc <__GI_pow+0x48>
     a96:	3400      	movi      	r4, 0
     a98:	9820      	ld.w      	r1, (r14, 0x0)
     a9a:	e800fbb1 	br      	0x1fc	// 1fc <__GI_pow+0x48>
     a9e:	6d1f      	mov      	r4, r7
     aa0:	6c5b      	mov      	r1, r6
     aa2:	e800fbad 	br      	0x1fc	// 1fc <__GI_pow+0x48>
     aa6:	0000      	bkpt
     aa8:	4a454eef 	.long	0x4a454eef
     aac:	3fca7e28 	.long	0x3fca7e28
     ab0:	93c9db65 	.long	0x93c9db65
     ab4:	3fcd864a 	.long	0x3fcd864a
     ab8:	a91d4101 	.long	0xa91d4101
     abc:	3fd17460 	.long	0x3fd17460
     ac0:	518f264d 	.long	0x518f264d
     ac4:	3fd55555 	.long	0x3fd55555
     ac8:	db6fabff 	.long	0xdb6fabff
     acc:	3fdb6db6 	.long	0x3fdb6db6
     ad0:	33333303 	.long	0x33333303
     ad4:	3fe33333 	.long	0x3fe33333
     ad8:	40080000 	.long	0x40080000
     adc:	3feec709 	.long	0x3feec709
     ae0:	dc3a03fd 	.long	0xdc3a03fd
     ae4:	145b01f5 	.long	0x145b01f5
     ae8:	be3e2fe0 	.long	0xbe3e2fe0
     aec:	00004c4c 	.long	0x00004c4c
     af0:	3ff00000 	.long	0x3ff00000
     af4:	652b82fe 	.long	0x652b82fe
     af8:	3c971547 	.long	0x3c971547
     afc:	3fe00000 	.long	0x3fe00000
     b00:	fffffc02 	.long	0xfffffc02
     b04:	fffffc01 	.long	0xfffffc01
     b08:	000fffff 	.long	0x000fffff
     b0c:	3fe62e43 	.long	0x3fe62e43
     b10:	fefa39ef 	.long	0xfefa39ef
     b14:	3fe62e42 	.long	0x3fe62e42
     b18:	0ca86c39 	.long	0x0ca86c39
     b1c:	be205c61 	.long	0xbe205c61
     b20:	72bea4d0 	.long	0x72bea4d0
     b24:	3e663769 	.long	0x3e663769
     b28:	c5d26bf1 	.long	0xc5d26bf1
     b2c:	3ebbbd41 	.long	0x3ebbbd41
     b30:	af25de2c 	.long	0xaf25de2c
     b34:	3f11566a 	.long	0x3f11566a
     b38:	16bebd93 	.long	0x16bebd93
     b3c:	3f66c16c 	.long	0x3f66c16c
     b40:	5555553e 	.long	0x5555553e
     b44:	3fc55555 	.long	0x3fc55555
     b48:	4090cbff 	.long	0x4090cbff
     b4c:	3f6f3400 	.long	0x3f6f3400
     b50:	c2f8f359 	.long	0xc2f8f359
     b54:	01a56e1f 	.long	0x01a56e1f
     b58:	3300      	movi      	r3, 0
     b5a:	e800fb94 	br      	0x282	// 282 <__GI_pow+0xce>

00000b5e <__GI_fabs>:
     b5e:	4121      	lsli      	r1, r1, 1
     b60:	4921      	lsri      	r1, r1, 1
     b62:	783c      	jmp      	r15

00000b64 <__GI_scalbn>:
     b64:	14c1      	push      	r4
     b66:	6cc7      	mov      	r3, r1
     b68:	6cc0      	or      	r3, r0
     b6a:	3b40      	cmpnei      	r3, 0
     b6c:	0c08      	bf      	0xb7c	// b7c <__GI_scalbn+0x18>
     b6e:	1065      	lrw      	r3, 0x7ff00000	// b80 <__GI_scalbn+0x1c>
     b70:	6d07      	mov      	r4, r1
     b72:	690c      	and      	r4, r3
     b74:	4254      	lsli      	r2, r2, 20
     b76:	6090      	addu      	r2, r4
     b78:	684d      	andn      	r1, r3
     b7a:	6c48      	or      	r1, r2
     b7c:	1481      	pop      	r4
     b7e:	0000      	bkpt
     b80:	7ff00000 	.long	0x7ff00000

00000b84 <__GI_sqrt>:
     b84:	14d4      	push      	r4-r7, r15
     b86:	1423      	subi      	r14, r14, 12
     b88:	127a      	lrw      	r3, 0x7ff00000	// cf0 <__GI_sqrt+0x16c>
     b8a:	6d43      	mov      	r5, r0
     b8c:	6d07      	mov      	r4, r1
     b8e:	6c07      	mov      	r0, r1
     b90:	684c      	and      	r1, r3
     b92:	64c6      	cmpne      	r1, r3
     b94:	6c97      	mov      	r2, r5
     b96:	0812      	bt      	0xbba	// bba <__GI_sqrt+0x36>
     b98:	6cd3      	mov      	r3, r4
     b9a:	6c17      	mov      	r0, r5
     b9c:	6c53      	mov      	r1, r4
     b9e:	e0000273 	bsr      	0x1084	// 1084 <__muldf3>
     ba2:	6c83      	mov      	r2, r0
     ba4:	6cc7      	mov      	r3, r1
     ba6:	6c17      	mov      	r0, r5
     ba8:	6c53      	mov      	r1, r4
     baa:	e0000239 	bsr      	0x101c	// 101c <__adddf3>
     bae:	6d43      	mov      	r5, r0
     bb0:	6d07      	mov      	r4, r1
     bb2:	6c17      	mov      	r0, r5
     bb4:	6c53      	mov      	r1, r4
     bb6:	1403      	addi      	r14, r14, 12
     bb8:	1494      	pop      	r4-r7, r15
     bba:	3c20      	cmplti      	r4, 1
     bbc:	0c13      	bf      	0xbe2	// be2 <__GI_sqrt+0x5e>
     bbe:	4461      	lsli      	r3, r4, 1
     bc0:	4b21      	lsri      	r1, r3, 1
     bc2:	6c54      	or      	r1, r5
     bc4:	3940      	cmpnei      	r1, 0
     bc6:	0ff6      	bf      	0xbb2	// bb2 <__GI_sqrt+0x2e>
     bc8:	3c40      	cmpnei      	r4, 0
     bca:	0c0c      	bf      	0xbe2	// be2 <__GI_sqrt+0x5e>
     bcc:	6c97      	mov      	r2, r5
     bce:	6cd3      	mov      	r3, r4
     bd0:	6c17      	mov      	r0, r5
     bd2:	6c53      	mov      	r1, r4
     bd4:	e000023c 	bsr      	0x104c	// 104c <__subdf3>
     bd8:	6c83      	mov      	r2, r0
     bda:	6cc7      	mov      	r3, r1
     bdc:	e000036e 	bsr      	0x12b8	// 12b8 <__divdf3>
     be0:	07e7      	br      	0xbae	// bae <__GI_sqrt+0x2a>
     be2:	5494      	asri      	r4, r4, 20
     be4:	3c40      	cmpnei      	r4, 0
     be6:	0812      	bt      	0xc0a	// c0a <__GI_sqrt+0x86>
     be8:	3840      	cmpnei      	r0, 0
     bea:	0c76      	bf      	0xcd6	// cd6 <__GI_sqrt+0x152>
     bec:	3580      	movi      	r5, 128
     bee:	3300      	movi      	r3, 0
     bf0:	452d      	lsli      	r1, r5, 13
     bf2:	6d83      	mov      	r6, r0
     bf4:	6984      	and      	r6, r1
     bf6:	3e40      	cmpnei      	r6, 0
     bf8:	0c73      	bf      	0xcde	// cde <__GI_sqrt+0x15a>
     bfa:	5b23      	subi      	r1, r3, 1
     bfc:	3620      	movi      	r6, 32
     bfe:	6106      	subu      	r4, r1
     c00:	618e      	subu      	r6, r3
     c02:	6c4b      	mov      	r1, r2
     c04:	7059      	lsr      	r1, r6
     c06:	6c04      	or      	r0, r1
     c08:	708c      	lsl      	r2, r3
     c0a:	117b      	lrw      	r3, 0xfffffc01	// cf4 <__GI_sqrt+0x170>
     c0c:	610c      	addu      	r4, r3
     c0e:	3601      	movi      	r6, 1
     c10:	400c      	lsli      	r0, r0, 12
     c12:	6990      	and      	r6, r4
     c14:	480c      	lsri      	r0, r0, 12
     c16:	3e40      	cmpnei      	r6, 0
     c18:	38b4      	bseti      	r0, 20
     c1a:	0c05      	bf      	0xc24	// c24 <__GI_sqrt+0xa0>
     c1c:	4a3f      	lsri      	r1, r2, 31
     c1e:	40a1      	lsli      	r5, r0, 1
     c20:	5914      	addu      	r0, r1, r5
     c22:	4241      	lsli      	r2, r2, 1
     c24:	4a7f      	lsri      	r3, r2, 31
     c26:	60c0      	addu      	r3, r0
     c28:	5481      	asri      	r4, r4, 1
     c2a:	3680      	movi      	r6, 128
     c2c:	3100      	movi      	r1, 0
     c2e:	60c0      	addu      	r3, r0
     c30:	b882      	st.w      	r4, (r14, 0x8)
     c32:	4241      	lsli      	r2, r2, 1
     c34:	3516      	movi      	r5, 22
     c36:	460e      	lsli      	r0, r6, 14
     c38:	b820      	st.w      	r1, (r14, 0x0)
     c3a:	5980      	addu      	r4, r1, r0
     c3c:	650d      	cmplt      	r3, r4
     c3e:	0806      	bt      	0xc4a	// c4a <__GI_sqrt+0xc6>
     c40:	98c0      	ld.w      	r6, (r14, 0x0)
     c42:	6180      	addu      	r6, r0
     c44:	5c20      	addu      	r1, r4, r0
     c46:	60d2      	subu      	r3, r4
     c48:	b8c0      	st.w      	r6, (r14, 0x0)
     c4a:	2d00      	subi      	r5, 1
     c4c:	4a9f      	lsri      	r4, r2, 31
     c4e:	4361      	lsli      	r3, r3, 1
     c50:	3d40      	cmpnei      	r5, 0
     c52:	60d0      	addu      	r3, r4
     c54:	4241      	lsli      	r2, r2, 1
     c56:	4801      	lsri      	r0, r0, 1
     c58:	0bf1      	bt      	0xc3a	// c3a <__GI_sqrt+0xb6>
     c5a:	3620      	movi      	r6, 32
     c5c:	3480      	movi      	r4, 128
     c5e:	3000      	movi      	r0, 0
     c60:	b8c1      	st.w      	r6, (r14, 0x4)
     c62:	4498      	lsli      	r4, r4, 24
     c64:	64c5      	cmplt      	r1, r3
     c66:	5cd4      	addu      	r6, r4, r5
     c68:	0805      	bt      	0xc72	// c72 <__GI_sqrt+0xee>
     c6a:	644e      	cmpne      	r3, r1
     c6c:	0810      	bt      	0xc8c	// c8c <__GI_sqrt+0x108>
     c6e:	6588      	cmphs      	r2, r6
     c70:	0c0e      	bf      	0xc8c	// c8c <__GI_sqrt+0x108>
     c72:	3edf      	btsti      	r6, 31
     c74:	5eb0      	addu      	r5, r6, r4
     c76:	0c37      	bf      	0xce4	// ce4 <__GI_sqrt+0x160>
     c78:	3ddf      	btsti      	r5, 31
     c7a:	0835      	bt      	0xce4	// ce4 <__GI_sqrt+0x160>
     c7c:	59e2      	addi      	r7, r1, 1
     c7e:	6588      	cmphs      	r2, r6
     c80:	60c6      	subu      	r3, r1
     c82:	0802      	bt      	0xc86	// c86 <__GI_sqrt+0x102>
     c84:	2b00      	subi      	r3, 1
     c86:	609a      	subu      	r2, r6
     c88:	6010      	addu      	r0, r4
     c8a:	6c5f      	mov      	r1, r7
     c8c:	4adf      	lsri      	r6, r2, 31
     c8e:	618c      	addu      	r6, r3
     c90:	60d8      	addu      	r3, r6
     c92:	98c1      	ld.w      	r6, (r14, 0x4)
     c94:	2e00      	subi      	r6, 1
     c96:	3e40      	cmpnei      	r6, 0
     c98:	4241      	lsli      	r2, r2, 1
     c9a:	4c81      	lsri      	r4, r4, 1
     c9c:	b8c1      	st.w      	r6, (r14, 0x4)
     c9e:	0be3      	bt      	0xc64	// c64 <__GI_sqrt+0xe0>
     ca0:	6cc8      	or      	r3, r2
     ca2:	3b40      	cmpnei      	r3, 0
     ca4:	0c09      	bf      	0xcb6	// cb6 <__GI_sqrt+0x132>
     ca6:	3300      	movi      	r3, 0
     ca8:	2b00      	subi      	r3, 1
     caa:	64c2      	cmpne      	r0, r3
     cac:	081e      	bt      	0xce8	// ce8 <__GI_sqrt+0x164>
     cae:	9800      	ld.w      	r0, (r14, 0x0)
     cb0:	2000      	addi      	r0, 1
     cb2:	b800      	st.w      	r0, (r14, 0x0)
     cb4:	3000      	movi      	r0, 0
     cb6:	3401      	movi      	r4, 1
     cb8:	9860      	ld.w      	r3, (r14, 0x0)
     cba:	98a0      	ld.w      	r5, (r14, 0x0)
     cbc:	690c      	and      	r4, r3
     cbe:	5541      	asri      	r2, r5, 1
     cc0:	102e      	lrw      	r1, 0x3fe00000	// cf8 <__GI_sqrt+0x174>
     cc2:	3c40      	cmpnei      	r4, 0
     cc4:	6048      	addu      	r1, r2
     cc6:	4801      	lsri      	r0, r0, 1
     cc8:	0c02      	bf      	0xccc	// ccc <__GI_sqrt+0x148>
     cca:	38bf      	bseti      	r0, 31
     ccc:	98a2      	ld.w      	r5, (r14, 0x8)
     cce:	4594      	lsli      	r4, r5, 20
     cd0:	6104      	addu      	r4, r1
     cd2:	6d43      	mov      	r5, r0
     cd4:	076f      	br      	0xbb2	// bb2 <__GI_sqrt+0x2e>
     cd6:	4a0b      	lsri      	r0, r2, 11
     cd8:	2c14      	subi      	r4, 21
     cda:	4255      	lsli      	r2, r2, 21
     cdc:	0786      	br      	0xbe8	// be8 <__GI_sqrt+0x64>
     cde:	4001      	lsli      	r0, r0, 1
     ce0:	2300      	addi      	r3, 1
     ce2:	0788      	br      	0xbf2	// bf2 <__GI_sqrt+0x6e>
     ce4:	6dc7      	mov      	r7, r1
     ce6:	07cc      	br      	0xc7e	// c7e <__GI_sqrt+0xfa>
     ce8:	2000      	addi      	r0, 1
     cea:	3880      	bclri      	r0, 0
     cec:	07e5      	br      	0xcb6	// cb6 <__GI_sqrt+0x132>
     cee:	0000      	bkpt
     cf0:	7ff00000 	.long	0x7ff00000
     cf4:	fffffc01 	.long	0xfffffc01
     cf8:	3fe00000 	.long	0x3fe00000

00000cfc <___gnu_csky_case_uqi>:
     cfc:	1421      	subi      	r14, r14, 4
     cfe:	b820      	st.w      	r1, (r14, 0x0)
     d00:	6c7f      	mov      	r1, r15
     d02:	6040      	addu      	r1, r0
     d04:	8120      	ld.b      	r1, (r1, 0x0)
     d06:	4121      	lsli      	r1, r1, 1
     d08:	63c4      	addu      	r15, r1
     d0a:	9820      	ld.w      	r1, (r14, 0x0)
     d0c:	1401      	addi      	r14, r14, 4
     d0e:	783c      	jmp      	r15

00000d10 <__fixunsdfsi>:
     d10:	14d2      	push      	r4-r5, r15
     d12:	3200      	movi      	r2, 0
     d14:	106c      	lrw      	r3, 0x41e00000	// d44 <__fixunsdfsi+0x34>
     d16:	6d43      	mov      	r5, r0
     d18:	6d07      	mov      	r4, r1
     d1a:	e0000397 	bsr      	0x1448	// 1448 <__gedf2>
     d1e:	38df      	btsti      	r0, 31
     d20:	0c06      	bf      	0xd2c	// d2c <__fixunsdfsi+0x1c>
     d22:	6c17      	mov      	r0, r5
     d24:	6c53      	mov      	r1, r4
     d26:	e0000405 	bsr      	0x1530	// 1530 <__fixdfsi>
     d2a:	1492      	pop      	r4-r5, r15
     d2c:	3200      	movi      	r2, 0
     d2e:	1066      	lrw      	r3, 0x41e00000	// d44 <__fixunsdfsi+0x34>
     d30:	6c17      	mov      	r0, r5
     d32:	6c53      	mov      	r1, r4
     d34:	e000018c 	bsr      	0x104c	// 104c <__subdf3>
     d38:	e00003fc 	bsr      	0x1530	// 1530 <__fixdfsi>
     d3c:	3380      	movi      	r3, 128
     d3e:	4378      	lsli      	r3, r3, 24
     d40:	600c      	addu      	r0, r3
     d42:	1492      	pop      	r4-r5, r15
     d44:	41e00000 	.long	0x41e00000

00000d48 <_fpadd_parts>:
     d48:	14c4      	push      	r4-r7
     d4a:	142a      	subi      	r14, r14, 40
     d4c:	9060      	ld.w      	r3, (r0, 0x0)
     d4e:	3b01      	cmphsi      	r3, 2
     d50:	6dcb      	mov      	r7, r2
     d52:	0c67      	bf      	0xe20	// e20 <_fpadd_parts+0xd8>
     d54:	9140      	ld.w      	r2, (r1, 0x0)
     d56:	3a01      	cmphsi      	r2, 2
     d58:	0c66      	bf      	0xe24	// e24 <_fpadd_parts+0xdc>
     d5a:	3b44      	cmpnei      	r3, 4
     d5c:	0cde      	bf      	0xf18	// f18 <_fpadd_parts+0x1d0>
     d5e:	3a44      	cmpnei      	r2, 4
     d60:	0c62      	bf      	0xe24	// e24 <_fpadd_parts+0xdc>
     d62:	3a42      	cmpnei      	r2, 2
     d64:	0cb7      	bf      	0xed2	// ed2 <_fpadd_parts+0x18a>
     d66:	3b42      	cmpnei      	r3, 2
     d68:	0c5e      	bf      	0xe24	// e24 <_fpadd_parts+0xdc>
     d6a:	9043      	ld.w      	r2, (r0, 0xc)
     d6c:	9064      	ld.w      	r3, (r0, 0x10)
     d6e:	9082      	ld.w      	r4, (r0, 0x8)
     d70:	91a2      	ld.w      	r5, (r1, 0x8)
     d72:	b842      	st.w      	r2, (r14, 0x8)
     d74:	b863      	st.w      	r3, (r14, 0xc)
     d76:	9143      	ld.w      	r2, (r1, 0xc)
     d78:	9164      	ld.w      	r3, (r1, 0x10)
     d7a:	b840      	st.w      	r2, (r14, 0x0)
     d7c:	b861      	st.w      	r3, (r14, 0x4)
     d7e:	5c75      	subu      	r3, r4, r5
     d80:	3bdf      	btsti      	r3, 31
     d82:	6c8f      	mov      	r2, r3
     d84:	08d2      	bt      	0xf28	// f28 <_fpadd_parts+0x1e0>
     d86:	363f      	movi      	r6, 63
     d88:	6499      	cmplt      	r6, r2
     d8a:	0c50      	bf      	0xe2a	// e2a <_fpadd_parts+0xe2>
     d8c:	6515      	cmplt      	r5, r4
     d8e:	0cbf      	bf      	0xf0c	// f0c <_fpadd_parts+0x1c4>
     d90:	3200      	movi      	r2, 0
     d92:	3300      	movi      	r3, 0
     d94:	b840      	st.w      	r2, (r14, 0x0)
     d96:	b861      	st.w      	r3, (r14, 0x4)
     d98:	9061      	ld.w      	r3, (r0, 0x4)
     d9a:	9141      	ld.w      	r2, (r1, 0x4)
     d9c:	648e      	cmpne      	r3, r2
     d9e:	0c78      	bf      	0xe8e	// e8e <_fpadd_parts+0x146>
     da0:	3b40      	cmpnei      	r3, 0
     da2:	0cad      	bf      	0xefc	// efc <_fpadd_parts+0x1b4>
     da4:	9800      	ld.w      	r0, (r14, 0x0)
     da6:	9821      	ld.w      	r1, (r14, 0x4)
     da8:	9842      	ld.w      	r2, (r14, 0x8)
     daa:	9863      	ld.w      	r3, (r14, 0xc)
     dac:	6400      	cmphs      	r0, r0
     dae:	600b      	subc      	r0, r2
     db0:	604f      	subc      	r1, r3
     db2:	39df      	btsti      	r1, 31
     db4:	08bd      	bt      	0xf2e	// f2e <_fpadd_parts+0x1e6>
     db6:	3300      	movi      	r3, 0
     db8:	b761      	st.w      	r3, (r7, 0x4)
     dba:	b782      	st.w      	r4, (r7, 0x8)
     dbc:	6c83      	mov      	r2, r0
     dbe:	6cc7      	mov      	r3, r1
     dc0:	b703      	st.w      	r0, (r7, 0xc)
     dc2:	b724      	st.w      	r1, (r7, 0x10)
     dc4:	3000      	movi      	r0, 0
     dc6:	3100      	movi      	r1, 0
     dc8:	2800      	subi      	r0, 1
     dca:	2900      	subi      	r1, 1
     dcc:	6401      	cmplt      	r0, r0
     dce:	6009      	addc      	r0, r2
     dd0:	604d      	addc      	r1, r3
     dd2:	038f      	lrw      	r4, 0xfffffff	// 1010 <_fpadd_parts+0x2c8>
     dd4:	6450      	cmphs      	r4, r1
     dd6:	0c67      	bf      	0xea4	// ea4 <_fpadd_parts+0x15c>
     dd8:	6506      	cmpne      	r1, r4
     dda:	0cfd      	bf      	0xfd4	// fd4 <_fpadd_parts+0x28c>
     ddc:	3000      	movi      	r0, 0
     dde:	9722      	ld.w      	r1, (r7, 0x8)
     de0:	2801      	subi      	r0, 2
     de2:	2900      	subi      	r1, 1
     de4:	03d4      	lrw      	r6, 0xfffffff	// 1010 <_fpadd_parts+0x2c8>
     de6:	b802      	st.w      	r0, (r14, 0x8)
     de8:	b8e0      	st.w      	r7, (r14, 0x0)
     dea:	0403      	br      	0xdf0	// df0 <_fpadd_parts+0xa8>
     dec:	6596      	cmpne      	r5, r6
     dee:	0c83      	bf      	0xef4	// ef4 <_fpadd_parts+0x1ac>
     df0:	4301      	lsli      	r0, r3, 1
     df2:	4a9f      	lsri      	r4, r2, 31
     df4:	6d00      	or      	r4, r0
     df6:	42a1      	lsli      	r5, r2, 1
     df8:	6c97      	mov      	r2, r5
     dfa:	6cd3      	mov      	r3, r4
     dfc:	3500      	movi      	r5, 0
     dfe:	3400      	movi      	r4, 0
     e00:	2c00      	subi      	r4, 1
     e02:	2d00      	subi      	r5, 1
     e04:	6511      	cmplt      	r4, r4
     e06:	6109      	addc      	r4, r2
     e08:	614d      	addc      	r5, r3
     e0a:	6558      	cmphs      	r6, r5
     e0c:	6c07      	mov      	r0, r1
     e0e:	2900      	subi      	r1, 1
     e10:	0bee      	bt      	0xdec	// dec <_fpadd_parts+0xa4>
     e12:	98e0      	ld.w      	r7, (r14, 0x0)
     e14:	b743      	st.w      	r2, (r7, 0xc)
     e16:	b764      	st.w      	r3, (r7, 0x10)
     e18:	3303      	movi      	r3, 3
     e1a:	b702      	st.w      	r0, (r7, 0x8)
     e1c:	b760      	st.w      	r3, (r7, 0x0)
     e1e:	6c1f      	mov      	r0, r7
     e20:	140a      	addi      	r14, r14, 40
     e22:	1484      	pop      	r4-r7
     e24:	6c07      	mov      	r0, r1
     e26:	140a      	addi      	r14, r14, 40
     e28:	1484      	pop      	r4-r7
     e2a:	3b20      	cmplti      	r3, 1
     e2c:	088c      	bt      	0xf44	// f44 <_fpadd_parts+0x1fc>
     e2e:	3300      	movi      	r3, 0
     e30:	2b1f      	subi      	r3, 32
     e32:	60c8      	addu      	r3, r2
     e34:	3bdf      	btsti      	r3, 31
     e36:	b866      	st.w      	r3, (r14, 0x18)
     e38:	08bb      	bt      	0xfae	// fae <_fpadd_parts+0x266>
     e3a:	98a1      	ld.w      	r5, (r14, 0x4)
     e3c:	714d      	lsr      	r5, r3
     e3e:	b8a4      	st.w      	r5, (r14, 0x10)
     e40:	3500      	movi      	r5, 0
     e42:	b8a5      	st.w      	r5, (r14, 0x14)
     e44:	9866      	ld.w      	r3, (r14, 0x18)
     e46:	3bdf      	btsti      	r3, 31
     e48:	3500      	movi      	r5, 0
     e4a:	3600      	movi      	r6, 0
     e4c:	08ad      	bt      	0xfa6	// fa6 <_fpadd_parts+0x25e>
     e4e:	3201      	movi      	r2, 1
     e50:	708c      	lsl      	r2, r3
     e52:	6d8b      	mov      	r6, r2
     e54:	3200      	movi      	r2, 0
     e56:	3300      	movi      	r3, 0
     e58:	2a00      	subi      	r2, 1
     e5a:	2b00      	subi      	r3, 1
     e5c:	6489      	cmplt      	r2, r2
     e5e:	6095      	addc      	r2, r5
     e60:	60d9      	addc      	r3, r6
     e62:	98a0      	ld.w      	r5, (r14, 0x0)
     e64:	98c1      	ld.w      	r6, (r14, 0x4)
     e66:	6948      	and      	r5, r2
     e68:	698c      	and      	r6, r3
     e6a:	6c97      	mov      	r2, r5
     e6c:	6cdb      	mov      	r3, r6
     e6e:	6c8c      	or      	r2, r3
     e70:	3a40      	cmpnei      	r2, 0
     e72:	3500      	movi      	r5, 0
     e74:	6155      	addc      	r5, r5
     e76:	6c97      	mov      	r2, r5
     e78:	3300      	movi      	r3, 0
     e7a:	98a4      	ld.w      	r5, (r14, 0x10)
     e7c:	98c5      	ld.w      	r6, (r14, 0x14)
     e7e:	6d48      	or      	r5, r2
     e80:	6d8c      	or      	r6, r3
     e82:	9061      	ld.w      	r3, (r0, 0x4)
     e84:	9141      	ld.w      	r2, (r1, 0x4)
     e86:	648e      	cmpne      	r3, r2
     e88:	b8a0      	st.w      	r5, (r14, 0x0)
     e8a:	b8c1      	st.w      	r6, (r14, 0x4)
     e8c:	0b8a      	bt      	0xda0	// da0 <_fpadd_parts+0x58>
     e8e:	b761      	st.w      	r3, (r7, 0x4)
     e90:	9800      	ld.w      	r0, (r14, 0x0)
     e92:	9821      	ld.w      	r1, (r14, 0x4)
     e94:	9842      	ld.w      	r2, (r14, 0x8)
     e96:	9863      	ld.w      	r3, (r14, 0xc)
     e98:	6489      	cmplt      	r2, r2
     e9a:	6081      	addc      	r2, r0
     e9c:	60c5      	addc      	r3, r1
     e9e:	b782      	st.w      	r4, (r7, 0x8)
     ea0:	b743      	st.w      	r2, (r7, 0xc)
     ea2:	b764      	st.w      	r3, (r7, 0x10)
     ea4:	3103      	movi      	r1, 3
     ea6:	b720      	st.w      	r1, (r7, 0x0)
     ea8:	123b      	lrw      	r1, 0x1fffffff	// 1014 <_fpadd_parts+0x2cc>
     eaa:	64c4      	cmphs      	r1, r3
     eac:	0810      	bt      	0xecc	// ecc <_fpadd_parts+0x184>
     eae:	439f      	lsli      	r4, r3, 31
     eb0:	4a01      	lsri      	r0, r2, 1
     eb2:	6c10      	or      	r0, r4
     eb4:	3500      	movi      	r5, 0
     eb6:	3401      	movi      	r4, 1
     eb8:	4b21      	lsri      	r1, r3, 1
     eba:	6890      	and      	r2, r4
     ebc:	68d4      	and      	r3, r5
     ebe:	6c80      	or      	r2, r0
     ec0:	6cc4      	or      	r3, r1
     ec2:	b743      	st.w      	r2, (r7, 0xc)
     ec4:	b764      	st.w      	r3, (r7, 0x10)
     ec6:	9762      	ld.w      	r3, (r7, 0x8)
     ec8:	2300      	addi      	r3, 1
     eca:	b762      	st.w      	r3, (r7, 0x8)
     ecc:	6c1f      	mov      	r0, r7
     ece:	140a      	addi      	r14, r14, 40
     ed0:	1484      	pop      	r4-r7
     ed2:	3b42      	cmpnei      	r3, 2
     ed4:	0ba6      	bt      	0xe20	// e20 <_fpadd_parts+0xd8>
     ed6:	b760      	st.w      	r3, (r7, 0x0)
     ed8:	9061      	ld.w      	r3, (r0, 0x4)
     eda:	b761      	st.w      	r3, (r7, 0x4)
     edc:	9062      	ld.w      	r3, (r0, 0x8)
     ede:	b762      	st.w      	r3, (r7, 0x8)
     ee0:	9063      	ld.w      	r3, (r0, 0xc)
     ee2:	b763      	st.w      	r3, (r7, 0xc)
     ee4:	9064      	ld.w      	r3, (r0, 0x10)
     ee6:	9141      	ld.w      	r2, (r1, 0x4)
     ee8:	b764      	st.w      	r3, (r7, 0x10)
     eea:	9061      	ld.w      	r3, (r0, 0x4)
     eec:	68c8      	and      	r3, r2
     eee:	b761      	st.w      	r3, (r7, 0x4)
     ef0:	6c1f      	mov      	r0, r7
     ef2:	0797      	br      	0xe20	// e20 <_fpadd_parts+0xd8>
     ef4:	98e2      	ld.w      	r7, (r14, 0x8)
     ef6:	651c      	cmphs      	r7, r4
     ef8:	0b7c      	bt      	0xdf0	// df0 <_fpadd_parts+0xa8>
     efa:	078c      	br      	0xe12	// e12 <_fpadd_parts+0xca>
     efc:	9802      	ld.w      	r0, (r14, 0x8)
     efe:	9823      	ld.w      	r1, (r14, 0xc)
     f00:	9840      	ld.w      	r2, (r14, 0x0)
     f02:	9861      	ld.w      	r3, (r14, 0x4)
     f04:	6400      	cmphs      	r0, r0
     f06:	600b      	subc      	r0, r2
     f08:	604f      	subc      	r1, r3
     f0a:	0754      	br      	0xdb2	// db2 <_fpadd_parts+0x6a>
     f0c:	3200      	movi      	r2, 0
     f0e:	3300      	movi      	r3, 0
     f10:	6d17      	mov      	r4, r5
     f12:	b842      	st.w      	r2, (r14, 0x8)
     f14:	b863      	st.w      	r3, (r14, 0xc)
     f16:	0741      	br      	0xd98	// d98 <_fpadd_parts+0x50>
     f18:	3a44      	cmpnei      	r2, 4
     f1a:	0b83      	bt      	0xe20	// e20 <_fpadd_parts+0xd8>
     f1c:	9041      	ld.w      	r2, (r0, 0x4)
     f1e:	9161      	ld.w      	r3, (r1, 0x4)
     f20:	64ca      	cmpne      	r2, r3
     f22:	0f7f      	bf      	0xe20	// e20 <_fpadd_parts+0xd8>
     f24:	111d      	lrw      	r0, 0x4c7c	// 1018 <_fpadd_parts+0x2d0>
     f26:	077d      	br      	0xe20	// e20 <_fpadd_parts+0xd8>
     f28:	3200      	movi      	r2, 0
     f2a:	608e      	subu      	r2, r3
     f2c:	072d      	br      	0xd86	// d86 <_fpadd_parts+0x3e>
     f2e:	3301      	movi      	r3, 1
     f30:	b761      	st.w      	r3, (r7, 0x4)
     f32:	3200      	movi      	r2, 0
     f34:	3300      	movi      	r3, 0
     f36:	6488      	cmphs      	r2, r2
     f38:	6083      	subc      	r2, r0
     f3a:	60c7      	subc      	r3, r1
     f3c:	b782      	st.w      	r4, (r7, 0x8)
     f3e:	b743      	st.w      	r2, (r7, 0xc)
     f40:	b764      	st.w      	r3, (r7, 0x10)
     f42:	0741      	br      	0xdc4	// dc4 <_fpadd_parts+0x7c>
     f44:	3b40      	cmpnei      	r3, 0
     f46:	0f29      	bf      	0xd98	// d98 <_fpadd_parts+0x50>
     f48:	3300      	movi      	r3, 0
     f4a:	2b1f      	subi      	r3, 32
     f4c:	60c8      	addu      	r3, r2
     f4e:	3bdf      	btsti      	r3, 31
     f50:	6108      	addu      	r4, r2
     f52:	b866      	st.w      	r3, (r14, 0x18)
     f54:	0849      	bt      	0xfe6	// fe6 <_fpadd_parts+0x29e>
     f56:	9863      	ld.w      	r3, (r14, 0xc)
     f58:	98a6      	ld.w      	r5, (r14, 0x18)
     f5a:	70d5      	lsr      	r3, r5
     f5c:	b864      	st.w      	r3, (r14, 0x10)
     f5e:	3300      	movi      	r3, 0
     f60:	b865      	st.w      	r3, (r14, 0x14)
     f62:	9866      	ld.w      	r3, (r14, 0x18)
     f64:	3bdf      	btsti      	r3, 31
     f66:	3500      	movi      	r5, 0
     f68:	3600      	movi      	r6, 0
     f6a:	083a      	bt      	0xfde	// fde <_fpadd_parts+0x296>
     f6c:	3201      	movi      	r2, 1
     f6e:	708c      	lsl      	r2, r3
     f70:	6d8b      	mov      	r6, r2
     f72:	3200      	movi      	r2, 0
     f74:	3300      	movi      	r3, 0
     f76:	2a00      	subi      	r2, 1
     f78:	2b00      	subi      	r3, 1
     f7a:	6489      	cmplt      	r2, r2
     f7c:	6095      	addc      	r2, r5
     f7e:	60d9      	addc      	r3, r6
     f80:	98a2      	ld.w      	r5, (r14, 0x8)
     f82:	98c3      	ld.w      	r6, (r14, 0xc)
     f84:	6948      	and      	r5, r2
     f86:	698c      	and      	r6, r3
     f88:	6c97      	mov      	r2, r5
     f8a:	6cdb      	mov      	r3, r6
     f8c:	6c8c      	or      	r2, r3
     f8e:	3a40      	cmpnei      	r2, 0
     f90:	3500      	movi      	r5, 0
     f92:	6155      	addc      	r5, r5
     f94:	6c97      	mov      	r2, r5
     f96:	3300      	movi      	r3, 0
     f98:	98a4      	ld.w      	r5, (r14, 0x10)
     f9a:	98c5      	ld.w      	r6, (r14, 0x14)
     f9c:	6d48      	or      	r5, r2
     f9e:	6d8c      	or      	r6, r3
     fa0:	b8a2      	st.w      	r5, (r14, 0x8)
     fa2:	b8c3      	st.w      	r6, (r14, 0xc)
     fa4:	06fa      	br      	0xd98	// d98 <_fpadd_parts+0x50>
     fa6:	3301      	movi      	r3, 1
     fa8:	70c8      	lsl      	r3, r2
     faa:	6d4f      	mov      	r5, r3
     fac:	0754      	br      	0xe54	// e54 <_fpadd_parts+0x10c>
     fae:	9861      	ld.w      	r3, (r14, 0x4)
     fb0:	361f      	movi      	r6, 31
     fb2:	43a1      	lsli      	r5, r3, 1
     fb4:	618a      	subu      	r6, r2
     fb6:	7158      	lsl      	r5, r6
     fb8:	b8a9      	st.w      	r5, (r14, 0x24)
     fba:	98a0      	ld.w      	r5, (r14, 0x0)
     fbc:	98c1      	ld.w      	r6, (r14, 0x4)
     fbe:	b8a7      	st.w      	r5, (r14, 0x1c)
     fc0:	b8c8      	st.w      	r6, (r14, 0x20)
     fc2:	9867      	ld.w      	r3, (r14, 0x1c)
     fc4:	70c9      	lsr      	r3, r2
     fc6:	98a9      	ld.w      	r5, (r14, 0x24)
     fc8:	6cd4      	or      	r3, r5
     fca:	b864      	st.w      	r3, (r14, 0x10)
     fcc:	9868      	ld.w      	r3, (r14, 0x20)
     fce:	70c9      	lsr      	r3, r2
     fd0:	b865      	st.w      	r3, (r14, 0x14)
     fd2:	0739      	br      	0xe44	// e44 <_fpadd_parts+0xfc>
     fd4:	3100      	movi      	r1, 0
     fd6:	2901      	subi      	r1, 2
     fd8:	6404      	cmphs      	r1, r0
     fda:	0b01      	bt      	0xddc	// ddc <_fpadd_parts+0x94>
     fdc:	0764      	br      	0xea4	// ea4 <_fpadd_parts+0x15c>
     fde:	3301      	movi      	r3, 1
     fe0:	70c8      	lsl      	r3, r2
     fe2:	6d4f      	mov      	r5, r3
     fe4:	07c7      	br      	0xf72	// f72 <_fpadd_parts+0x22a>
     fe6:	9863      	ld.w      	r3, (r14, 0xc)
     fe8:	43c1      	lsli      	r6, r3, 1
     fea:	351f      	movi      	r5, 31
     fec:	5d69      	subu      	r3, r5, r2
     fee:	6d5b      	mov      	r5, r6
     ff0:	714c      	lsl      	r5, r3
     ff2:	b8a9      	st.w      	r5, (r14, 0x24)
     ff4:	98a2      	ld.w      	r5, (r14, 0x8)
     ff6:	98c3      	ld.w      	r6, (r14, 0xc)
     ff8:	b8a7      	st.w      	r5, (r14, 0x1c)
     ffa:	b8c8      	st.w      	r6, (r14, 0x20)
     ffc:	9867      	ld.w      	r3, (r14, 0x1c)
     ffe:	70c9      	lsr      	r3, r2
    1000:	98a9      	ld.w      	r5, (r14, 0x24)
    1002:	6cd4      	or      	r3, r5
    1004:	b864      	st.w      	r3, (r14, 0x10)
    1006:	9868      	ld.w      	r3, (r14, 0x20)
    1008:	70c9      	lsr      	r3, r2
    100a:	b865      	st.w      	r3, (r14, 0x14)
    100c:	07ab      	br      	0xf62	// f62 <_fpadd_parts+0x21a>
    100e:	0000      	bkpt
    1010:	0fffffff 	.long	0x0fffffff
    1014:	1fffffff 	.long	0x1fffffff
    1018:	00004c7c 	.long	0x00004c7c

0000101c <__adddf3>:
    101c:	14d0      	push      	r15
    101e:	1433      	subi      	r14, r14, 76
    1020:	b800      	st.w      	r0, (r14, 0x0)
    1022:	b821      	st.w      	r1, (r14, 0x4)
    1024:	6c3b      	mov      	r0, r14
    1026:	1904      	addi      	r1, r14, 16
    1028:	b863      	st.w      	r3, (r14, 0xc)
    102a:	b842      	st.w      	r2, (r14, 0x8)
    102c:	e00003f4 	bsr      	0x1814	// 1814 <__unpack_d>
    1030:	1909      	addi      	r1, r14, 36
    1032:	1802      	addi      	r0, r14, 8
    1034:	e00003f0 	bsr      	0x1814	// 1814 <__unpack_d>
    1038:	1a0e      	addi      	r2, r14, 56
    103a:	1909      	addi      	r1, r14, 36
    103c:	1804      	addi      	r0, r14, 16
    103e:	e3fffe85 	bsr      	0xd48	// d48 <_fpadd_parts>
    1042:	e000031b 	bsr      	0x1678	// 1678 <__pack_d>
    1046:	1413      	addi      	r14, r14, 76
    1048:	1490      	pop      	r15
	...

0000104c <__subdf3>:
    104c:	14d0      	push      	r15
    104e:	1433      	subi      	r14, r14, 76
    1050:	b800      	st.w      	r0, (r14, 0x0)
    1052:	b821      	st.w      	r1, (r14, 0x4)
    1054:	6c3b      	mov      	r0, r14
    1056:	1904      	addi      	r1, r14, 16
    1058:	b842      	st.w      	r2, (r14, 0x8)
    105a:	b863      	st.w      	r3, (r14, 0xc)
    105c:	e00003dc 	bsr      	0x1814	// 1814 <__unpack_d>
    1060:	1909      	addi      	r1, r14, 36
    1062:	1802      	addi      	r0, r14, 8
    1064:	e00003d8 	bsr      	0x1814	// 1814 <__unpack_d>
    1068:	986a      	ld.w      	r3, (r14, 0x28)
    106a:	3201      	movi      	r2, 1
    106c:	6cc9      	xor      	r3, r2
    106e:	1909      	addi      	r1, r14, 36
    1070:	1a0e      	addi      	r2, r14, 56
    1072:	1804      	addi      	r0, r14, 16
    1074:	b86a      	st.w      	r3, (r14, 0x28)
    1076:	e3fffe69 	bsr      	0xd48	// d48 <_fpadd_parts>
    107a:	e00002ff 	bsr      	0x1678	// 1678 <__pack_d>
    107e:	1413      	addi      	r14, r14, 76
    1080:	1490      	pop      	r15
	...

00001084 <__muldf3>:
    1084:	14d4      	push      	r4-r7, r15
    1086:	143b      	subi      	r14, r14, 108
    1088:	b808      	st.w      	r0, (r14, 0x20)
    108a:	b829      	st.w      	r1, (r14, 0x24)
    108c:	1808      	addi      	r0, r14, 32
    108e:	190c      	addi      	r1, r14, 48
    1090:	b86b      	st.w      	r3, (r14, 0x2c)
    1092:	b84a      	st.w      	r2, (r14, 0x28)
    1094:	e00003c0 	bsr      	0x1814	// 1814 <__unpack_d>
    1098:	1911      	addi      	r1, r14, 68
    109a:	180a      	addi      	r0, r14, 40
    109c:	e00003bc 	bsr      	0x1814	// 1814 <__unpack_d>
    10a0:	986c      	ld.w      	r3, (r14, 0x30)
    10a2:	3b01      	cmphsi      	r3, 2
    10a4:	0cac      	bf      	0x11fc	// 11fc <__muldf3+0x178>
    10a6:	9851      	ld.w      	r2, (r14, 0x44)
    10a8:	3a01      	cmphsi      	r2, 2
    10aa:	0c9c      	bf      	0x11e2	// 11e2 <__muldf3+0x15e>
    10ac:	3b44      	cmpnei      	r3, 4
    10ae:	0ca5      	bf      	0x11f8	// 11f8 <__muldf3+0x174>
    10b0:	3a44      	cmpnei      	r2, 4
    10b2:	0c96      	bf      	0x11de	// 11de <__muldf3+0x15a>
    10b4:	3b42      	cmpnei      	r3, 2
    10b6:	0ca3      	bf      	0x11fc	// 11fc <__muldf3+0x178>
    10b8:	3a42      	cmpnei      	r2, 2
    10ba:	0c94      	bf      	0x11e2	// 11e2 <__muldf3+0x15e>
    10bc:	98ef      	ld.w      	r7, (r14, 0x3c)
    10be:	98b4      	ld.w      	r5, (r14, 0x50)
    10c0:	9875      	ld.w      	r3, (r14, 0x54)
    10c2:	6d8f      	mov      	r6, r3
    10c4:	6c9f      	mov      	r2, r7
    10c6:	3300      	movi      	r3, 0
    10c8:	6c17      	mov      	r0, r5
    10ca:	3100      	movi      	r1, 0
    10cc:	e0000294 	bsr      	0x15f4	// 15f4 <__muldi3>
    10d0:	b804      	st.w      	r0, (r14, 0x10)
    10d2:	b825      	st.w      	r1, (r14, 0x14)
    10d4:	6c9f      	mov      	r2, r7
    10d6:	3300      	movi      	r3, 0
    10d8:	6c1b      	mov      	r0, r6
    10da:	3100      	movi      	r1, 0
    10dc:	9890      	ld.w      	r4, (r14, 0x40)
    10de:	b8c2      	st.w      	r6, (r14, 0x8)
    10e0:	e000028a 	bsr      	0x15f4	// 15f4 <__muldi3>
    10e4:	6d83      	mov      	r6, r0
    10e6:	6dc7      	mov      	r7, r1
    10e8:	9842      	ld.w      	r2, (r14, 0x8)
    10ea:	3300      	movi      	r3, 0
    10ec:	6c13      	mov      	r0, r4
    10ee:	3100      	movi      	r1, 0
    10f0:	e0000282 	bsr      	0x15f4	// 15f4 <__muldi3>
    10f4:	b806      	st.w      	r0, (r14, 0x18)
    10f6:	b827      	st.w      	r1, (r14, 0x1c)
    10f8:	6c97      	mov      	r2, r5
    10fa:	3300      	movi      	r3, 0
    10fc:	6c13      	mov      	r0, r4
    10fe:	3100      	movi      	r1, 0
    1100:	e000027a 	bsr      	0x15f4	// 15f4 <__muldi3>
    1104:	6401      	cmplt      	r0, r0
    1106:	6019      	addc      	r0, r6
    1108:	605d      	addc      	r1, r7
    110a:	65c4      	cmphs      	r1, r7
    110c:	0c91      	bf      	0x122e	// 122e <__muldf3+0x1aa>
    110e:	645e      	cmpne      	r7, r1
    1110:	0c8d      	bf      	0x122a	// 122a <__muldf3+0x1a6>
    1112:	3300      	movi      	r3, 0
    1114:	3400      	movi      	r4, 0
    1116:	b862      	st.w      	r3, (r14, 0x8)
    1118:	b883      	st.w      	r4, (r14, 0xc)
    111a:	9884      	ld.w      	r4, (r14, 0x10)
    111c:	98a5      	ld.w      	r5, (r14, 0x14)
    111e:	3600      	movi      	r6, 0
    1120:	6dc3      	mov      	r7, r0
    1122:	6c93      	mov      	r2, r4
    1124:	6cd7      	mov      	r3, r5
    1126:	6489      	cmplt      	r2, r2
    1128:	6099      	addc      	r2, r6
    112a:	60dd      	addc      	r3, r7
    112c:	6d8b      	mov      	r6, r2
    112e:	6dcf      	mov      	r7, r3
    1130:	6c93      	mov      	r2, r4
    1132:	6cd7      	mov      	r3, r5
    1134:	64dc      	cmphs      	r7, r3
    1136:	0c70      	bf      	0x1216	// 1216 <__muldf3+0x192>
    1138:	65ce      	cmpne      	r3, r7
    113a:	0c6c      	bf      	0x1212	// 1212 <__muldf3+0x18e>
    113c:	6c87      	mov      	r2, r1
    113e:	3300      	movi      	r3, 0
    1140:	9806      	ld.w      	r0, (r14, 0x18)
    1142:	9827      	ld.w      	r1, (r14, 0x1c)
    1144:	6401      	cmplt      	r0, r0
    1146:	6009      	addc      	r0, r2
    1148:	604d      	addc      	r1, r3
    114a:	6c83      	mov      	r2, r0
    114c:	6cc7      	mov      	r3, r1
    114e:	9802      	ld.w      	r0, (r14, 0x8)
    1150:	9823      	ld.w      	r1, (r14, 0xc)
    1152:	6401      	cmplt      	r0, r0
    1154:	6009      	addc      	r0, r2
    1156:	604d      	addc      	r1, r3
    1158:	6c83      	mov      	r2, r0
    115a:	6cc7      	mov      	r3, r1
    115c:	988e      	ld.w      	r4, (r14, 0x38)
    115e:	9833      	ld.w      	r1, (r14, 0x4c)
    1160:	6104      	addu      	r4, r1
    1162:	5c2e      	addi      	r1, r4, 4
    1164:	b838      	st.w      	r1, (r14, 0x60)
    1166:	980d      	ld.w      	r0, (r14, 0x34)
    1168:	9832      	ld.w      	r1, (r14, 0x48)
    116a:	6442      	cmpne      	r0, r1
    116c:	12b0      	lrw      	r5, 0x1fffffff	// 12ac <__muldf3+0x228>
    116e:	3100      	movi      	r1, 0
    1170:	6045      	addc      	r1, r1
    1172:	64d4      	cmphs      	r5, r3
    1174:	b837      	st.w      	r1, (r14, 0x5c)
    1176:	0879      	bt      	0x1268	// 1268 <__muldf3+0x1e4>
    1178:	2404      	addi      	r4, 5
    117a:	b8a4      	st.w      	r5, (r14, 0x10)
    117c:	3001      	movi      	r0, 1
    117e:	3100      	movi      	r1, 0
    1180:	6808      	and      	r0, r2
    1182:	684c      	and      	r1, r3
    1184:	6c04      	or      	r0, r1
    1186:	3840      	cmpnei      	r0, 0
    1188:	b882      	st.w      	r4, (r14, 0x8)
    118a:	0c0e      	bf      	0x11a6	// 11a6 <__muldf3+0x122>
    118c:	473f      	lsli      	r1, r7, 31
    118e:	4e01      	lsri      	r0, r6, 1
    1190:	6c04      	or      	r0, r1
    1192:	4f21      	lsri      	r1, r7, 1
    1194:	b800      	st.w      	r0, (r14, 0x0)
    1196:	b821      	st.w      	r1, (r14, 0x4)
    1198:	3180      	movi      	r1, 128
    119a:	98c0      	ld.w      	r6, (r14, 0x0)
    119c:	98e1      	ld.w      	r7, (r14, 0x4)
    119e:	3000      	movi      	r0, 0
    11a0:	4138      	lsli      	r1, r1, 24
    11a2:	6d80      	or      	r6, r0
    11a4:	6dc4      	or      	r7, r1
    11a6:	4b21      	lsri      	r1, r3, 1
    11a8:	43bf      	lsli      	r5, r3, 31
    11aa:	4a01      	lsri      	r0, r2, 1
    11ac:	6cc7      	mov      	r3, r1
    11ae:	9824      	ld.w      	r1, (r14, 0x10)
    11b0:	6d40      	or      	r5, r0
    11b2:	64c4      	cmphs      	r1, r3
    11b4:	6c97      	mov      	r2, r5
    11b6:	2400      	addi      	r4, 1
    11b8:	0fe2      	bf      	0x117c	// 117c <__muldf3+0xf8>
    11ba:	9822      	ld.w      	r1, (r14, 0x8)
    11bc:	b838      	st.w      	r1, (r14, 0x60)
    11be:	30ff      	movi      	r0, 255
    11c0:	3100      	movi      	r1, 0
    11c2:	6808      	and      	r0, r2
    11c4:	684c      	and      	r1, r3
    11c6:	3480      	movi      	r4, 128
    11c8:	6502      	cmpne      	r0, r4
    11ca:	0c37      	bf      	0x1238	// 1238 <__muldf3+0x1b4>
    11cc:	b859      	st.w      	r2, (r14, 0x64)
    11ce:	b87a      	st.w      	r3, (r14, 0x68)
    11d0:	3303      	movi      	r3, 3
    11d2:	b876      	st.w      	r3, (r14, 0x58)
    11d4:	1816      	addi      	r0, r14, 88
    11d6:	e0000251 	bsr      	0x1678	// 1678 <__pack_d>
    11da:	141b      	addi      	r14, r14, 108
    11dc:	1494      	pop      	r4-r7, r15
    11de:	3b42      	cmpnei      	r3, 2
    11e0:	0c42      	bf      	0x1264	// 1264 <__muldf3+0x1e0>
    11e2:	9872      	ld.w      	r3, (r14, 0x48)
    11e4:	984d      	ld.w      	r2, (r14, 0x34)
    11e6:	64ca      	cmpne      	r2, r3
    11e8:	3300      	movi      	r3, 0
    11ea:	60cd      	addc      	r3, r3
    11ec:	1811      	addi      	r0, r14, 68
    11ee:	b872      	st.w      	r3, (r14, 0x48)
    11f0:	e0000244 	bsr      	0x1678	// 1678 <__pack_d>
    11f4:	141b      	addi      	r14, r14, 108
    11f6:	1494      	pop      	r4-r7, r15
    11f8:	3a42      	cmpnei      	r2, 2
    11fa:	0c35      	bf      	0x1264	// 1264 <__muldf3+0x1e0>
    11fc:	984d      	ld.w      	r2, (r14, 0x34)
    11fe:	9872      	ld.w      	r3, (r14, 0x48)
    1200:	64ca      	cmpne      	r2, r3
    1202:	3300      	movi      	r3, 0
    1204:	60cd      	addc      	r3, r3
    1206:	180c      	addi      	r0, r14, 48
    1208:	b86d      	st.w      	r3, (r14, 0x34)
    120a:	e0000237 	bsr      	0x1678	// 1678 <__pack_d>
    120e:	141b      	addi      	r14, r14, 108
    1210:	1494      	pop      	r4-r7, r15
    1212:	6498      	cmphs      	r6, r2
    1214:	0b94      	bt      	0x113c	// 113c <__muldf3+0xb8>
    1216:	9882      	ld.w      	r4, (r14, 0x8)
    1218:	98a3      	ld.w      	r5, (r14, 0xc)
    121a:	3201      	movi      	r2, 1
    121c:	3300      	movi      	r3, 0
    121e:	6511      	cmplt      	r4, r4
    1220:	6109      	addc      	r4, r2
    1222:	614d      	addc      	r5, r3
    1224:	b882      	st.w      	r4, (r14, 0x8)
    1226:	b8a3      	st.w      	r5, (r14, 0xc)
    1228:	078a      	br      	0x113c	// 113c <__muldf3+0xb8>
    122a:	6580      	cmphs      	r0, r6
    122c:	0b73      	bt      	0x1112	// 1112 <__muldf3+0x8e>
    122e:	3300      	movi      	r3, 0
    1230:	3401      	movi      	r4, 1
    1232:	b862      	st.w      	r3, (r14, 0x8)
    1234:	b883      	st.w      	r4, (r14, 0xc)
    1236:	0772      	br      	0x111a	// 111a <__muldf3+0x96>
    1238:	3940      	cmpnei      	r1, 0
    123a:	0bc9      	bt      	0x11cc	// 11cc <__muldf3+0x148>
    123c:	3180      	movi      	r1, 128
    123e:	4121      	lsli      	r1, r1, 1
    1240:	6848      	and      	r1, r2
    1242:	3940      	cmpnei      	r1, 0
    1244:	0bc4      	bt      	0x11cc	// 11cc <__muldf3+0x148>
    1246:	6c5b      	mov      	r1, r6
    1248:	6c5c      	or      	r1, r7
    124a:	3940      	cmpnei      	r1, 0
    124c:	0fc0      	bf      	0x11cc	// 11cc <__muldf3+0x148>
    124e:	3080      	movi      	r0, 128
    1250:	3100      	movi      	r1, 0
    1252:	6401      	cmplt      	r0, r0
    1254:	6009      	addc      	r0, r2
    1256:	604d      	addc      	r1, r3
    1258:	34ff      	movi      	r4, 255
    125a:	6d43      	mov      	r5, r0
    125c:	6951      	andn      	r5, r4
    125e:	6c97      	mov      	r2, r5
    1260:	6cc7      	mov      	r3, r1
    1262:	07b5      	br      	0x11cc	// 11cc <__muldf3+0x148>
    1264:	1013      	lrw      	r0, 0x4c7c	// 12b0 <__muldf3+0x22c>
    1266:	07b8      	br      	0x11d6	// 11d6 <__muldf3+0x152>
    1268:	1033      	lrw      	r1, 0xfffffff	// 12b4 <__muldf3+0x230>
    126a:	64c4      	cmphs      	r1, r3
    126c:	0fa9      	bf      	0x11be	// 11be <__muldf3+0x13a>
    126e:	2402      	addi      	r4, 3
    1270:	b822      	st.w      	r1, (r14, 0x8)
    1272:	4a1f      	lsri      	r0, r2, 31
    1274:	4321      	lsli      	r1, r3, 1
    1276:	42a1      	lsli      	r5, r2, 1
    1278:	6c04      	or      	r0, r1
    127a:	3fdf      	btsti      	r7, 31
    127c:	b880      	st.w      	r4, (r14, 0x0)
    127e:	6c97      	mov      	r2, r5
    1280:	6cc3      	mov      	r3, r0
    1282:	0c07      	bf      	0x1290	// 1290 <__muldf3+0x20c>
    1284:	3001      	movi      	r0, 1
    1286:	3100      	movi      	r1, 0
    1288:	6c08      	or      	r0, r2
    128a:	6c4c      	or      	r1, r3
    128c:	6c83      	mov      	r2, r0
    128e:	6cc7      	mov      	r3, r1
    1290:	4721      	lsli      	r1, r7, 1
    1292:	4e1f      	lsri      	r0, r6, 31
    1294:	6c04      	or      	r0, r1
    1296:	9822      	ld.w      	r1, (r14, 0x8)
    1298:	46a1      	lsli      	r5, r6, 1
    129a:	64c4      	cmphs      	r1, r3
    129c:	6d97      	mov      	r6, r5
    129e:	6dc3      	mov      	r7, r0
    12a0:	2c00      	subi      	r4, 1
    12a2:	0be8      	bt      	0x1272	// 1272 <__muldf3+0x1ee>
    12a4:	9820      	ld.w      	r1, (r14, 0x0)
    12a6:	b838      	st.w      	r1, (r14, 0x60)
    12a8:	078b      	br      	0x11be	// 11be <__muldf3+0x13a>
    12aa:	0000      	bkpt
    12ac:	1fffffff 	.long	0x1fffffff
    12b0:	00004c7c 	.long	0x00004c7c
    12b4:	0fffffff 	.long	0x0fffffff

000012b8 <__divdf3>:
    12b8:	14d4      	push      	r4-r7, r15
    12ba:	1432      	subi      	r14, r14, 72
    12bc:	b804      	st.w      	r0, (r14, 0x10)
    12be:	b825      	st.w      	r1, (r14, 0x14)
    12c0:	1804      	addi      	r0, r14, 16
    12c2:	1908      	addi      	r1, r14, 32
    12c4:	b867      	st.w      	r3, (r14, 0x1c)
    12c6:	b846      	st.w      	r2, (r14, 0x18)
    12c8:	e00002a6 	bsr      	0x1814	// 1814 <__unpack_d>
    12cc:	190d      	addi      	r1, r14, 52
    12ce:	1806      	addi      	r0, r14, 24
    12d0:	e00002a2 	bsr      	0x1814	// 1814 <__unpack_d>
    12d4:	9868      	ld.w      	r3, (r14, 0x20)
    12d6:	3b01      	cmphsi      	r3, 2
    12d8:	0c66      	bf      	0x13a4	// 13a4 <__divdf3+0xec>
    12da:	982d      	ld.w      	r1, (r14, 0x34)
    12dc:	3901      	cmphsi      	r1, 2
    12de:	0c92      	bf      	0x1402	// 1402 <__divdf3+0x14a>
    12e0:	9849      	ld.w      	r2, (r14, 0x24)
    12e2:	980e      	ld.w      	r0, (r14, 0x38)
    12e4:	6c81      	xor      	r2, r0
    12e6:	3b44      	cmpnei      	r3, 4
    12e8:	b849      	st.w      	r2, (r14, 0x24)
    12ea:	0c62      	bf      	0x13ae	// 13ae <__divdf3+0xf6>
    12ec:	3b42      	cmpnei      	r3, 2
    12ee:	0c60      	bf      	0x13ae	// 13ae <__divdf3+0xf6>
    12f0:	3944      	cmpnei      	r1, 4
    12f2:	0c62      	bf      	0x13b6	// 13b6 <__divdf3+0xfe>
    12f4:	3942      	cmpnei      	r1, 2
    12f6:	0c82      	bf      	0x13fa	// 13fa <__divdf3+0x142>
    12f8:	982a      	ld.w      	r1, (r14, 0x28)
    12fa:	986f      	ld.w      	r3, (r14, 0x3c)
    12fc:	604e      	subu      	r1, r3
    12fe:	9890      	ld.w      	r4, (r14, 0x40)
    1300:	98b1      	ld.w      	r5, (r14, 0x44)
    1302:	984b      	ld.w      	r2, (r14, 0x2c)
    1304:	986c      	ld.w      	r3, (r14, 0x30)
    1306:	654c      	cmphs      	r3, r5
    1308:	b82a      	st.w      	r1, (r14, 0x28)
    130a:	6d93      	mov      	r6, r4
    130c:	6dd7      	mov      	r7, r5
    130e:	0c05      	bf      	0x1318	// 1318 <__divdf3+0x60>
    1310:	64d6      	cmpne      	r5, r3
    1312:	080b      	bt      	0x1328	// 1328 <__divdf3+0x70>
    1314:	6508      	cmphs      	r2, r4
    1316:	0809      	bt      	0x1328	// 1328 <__divdf3+0x70>
    1318:	4a9f      	lsri      	r4, r2, 31
    131a:	4301      	lsli      	r0, r3, 1
    131c:	42a1      	lsli      	r5, r2, 1
    131e:	6d00      	or      	r4, r0
    1320:	2900      	subi      	r1, 1
    1322:	6c97      	mov      	r2, r5
    1324:	6cd3      	mov      	r3, r4
    1326:	b82a      	st.w      	r1, (r14, 0x28)
    1328:	3000      	movi      	r0, 0
    132a:	3100      	movi      	r1, 0
    132c:	b802      	st.w      	r0, (r14, 0x8)
    132e:	b823      	st.w      	r1, (r14, 0xc)
    1330:	3180      	movi      	r1, 128
    1332:	343d      	movi      	r4, 61
    1334:	3000      	movi      	r0, 0
    1336:	4135      	lsli      	r1, r1, 21
    1338:	b8c0      	st.w      	r6, (r14, 0x0)
    133a:	b8e1      	st.w      	r7, (r14, 0x4)
    133c:	98a0      	ld.w      	r5, (r14, 0x0)
    133e:	98c1      	ld.w      	r6, (r14, 0x4)
    1340:	658c      	cmphs      	r3, r6
    1342:	0c10      	bf      	0x1362	// 1362 <__divdf3+0xaa>
    1344:	64da      	cmpne      	r6, r3
    1346:	0803      	bt      	0x134c	// 134c <__divdf3+0x94>
    1348:	6548      	cmphs      	r2, r5
    134a:	0c0c      	bf      	0x1362	// 1362 <__divdf3+0xaa>
    134c:	98a2      	ld.w      	r5, (r14, 0x8)
    134e:	98c3      	ld.w      	r6, (r14, 0xc)
    1350:	6d40      	or      	r5, r0
    1352:	6d84      	or      	r6, r1
    1354:	b8a2      	st.w      	r5, (r14, 0x8)
    1356:	b8c3      	st.w      	r6, (r14, 0xc)
    1358:	98a0      	ld.w      	r5, (r14, 0x0)
    135a:	98c1      	ld.w      	r6, (r14, 0x4)
    135c:	6488      	cmphs      	r2, r2
    135e:	6097      	subc      	r2, r5
    1360:	60db      	subc      	r3, r6
    1362:	41bf      	lsli      	r5, r1, 31
    1364:	48e1      	lsri      	r7, r0, 1
    1366:	6d97      	mov      	r6, r5
    1368:	49a1      	lsri      	r5, r1, 1
    136a:	6d9c      	or      	r6, r7
    136c:	6c57      	mov      	r1, r5
    136e:	4abf      	lsri      	r5, r2, 31
    1370:	6c1b      	mov      	r0, r6
    1372:	2c00      	subi      	r4, 1
    1374:	6d97      	mov      	r6, r5
    1376:	43a1      	lsli      	r5, r3, 1
    1378:	6d94      	or      	r6, r5
    137a:	4261      	lsli      	r3, r2, 1
    137c:	3c40      	cmpnei      	r4, 0
    137e:	6dcf      	mov      	r7, r3
    1380:	6c8f      	mov      	r2, r3
    1382:	6cdb      	mov      	r3, r6
    1384:	0bdc      	bt      	0x133c	// 133c <__divdf3+0x84>
    1386:	30ff      	movi      	r0, 255
    1388:	3100      	movi      	r1, 0
    138a:	9882      	ld.w      	r4, (r14, 0x8)
    138c:	98a3      	ld.w      	r5, (r14, 0xc)
    138e:	6900      	and      	r4, r0
    1390:	6944      	and      	r5, r1
    1392:	6c13      	mov      	r0, r4
    1394:	6c57      	mov      	r1, r5
    1396:	3480      	movi      	r4, 128
    1398:	6502      	cmpne      	r0, r4
    139a:	0c15      	bf      	0x13c4	// 13c4 <__divdf3+0x10c>
    139c:	9862      	ld.w      	r3, (r14, 0x8)
    139e:	9883      	ld.w      	r4, (r14, 0xc)
    13a0:	b86b      	st.w      	r3, (r14, 0x2c)
    13a2:	b88c      	st.w      	r4, (r14, 0x30)
    13a4:	1808      	addi      	r0, r14, 32
    13a6:	e0000169 	bsr      	0x1678	// 1678 <__pack_d>
    13aa:	1412      	addi      	r14, r14, 72
    13ac:	1494      	pop      	r4-r7, r15
    13ae:	644e      	cmpne      	r3, r1
    13b0:	0bfa      	bt      	0x13a4	// 13a4 <__divdf3+0xec>
    13b2:	1016      	lrw      	r0, 0x4c7c	// 1408 <__divdf3+0x150>
    13b4:	07f9      	br      	0x13a6	// 13a6 <__divdf3+0xee>
    13b6:	3300      	movi      	r3, 0
    13b8:	3400      	movi      	r4, 0
    13ba:	b86b      	st.w      	r3, (r14, 0x2c)
    13bc:	b88c      	st.w      	r4, (r14, 0x30)
    13be:	b86a      	st.w      	r3, (r14, 0x28)
    13c0:	1808      	addi      	r0, r14, 32
    13c2:	07f2      	br      	0x13a6	// 13a6 <__divdf3+0xee>
    13c4:	3940      	cmpnei      	r1, 0
    13c6:	0beb      	bt      	0x139c	// 139c <__divdf3+0xe4>
    13c8:	3180      	movi      	r1, 128
    13ca:	4121      	lsli      	r1, r1, 1
    13cc:	9882      	ld.w      	r4, (r14, 0x8)
    13ce:	98a3      	ld.w      	r5, (r14, 0xc)
    13d0:	6850      	and      	r1, r4
    13d2:	3940      	cmpnei      	r1, 0
    13d4:	0be4      	bt      	0x139c	// 139c <__divdf3+0xe4>
    13d6:	6c98      	or      	r2, r6
    13d8:	3a40      	cmpnei      	r2, 0
    13da:	0fe1      	bf      	0x139c	// 139c <__divdf3+0xe4>
    13dc:	3280      	movi      	r2, 128
    13de:	3300      	movi      	r3, 0
    13e0:	6c13      	mov      	r0, r4
    13e2:	6c57      	mov      	r1, r5
    13e4:	6401      	cmplt      	r0, r0
    13e6:	6009      	addc      	r0, r2
    13e8:	604d      	addc      	r1, r3
    13ea:	6c83      	mov      	r2, r0
    13ec:	6cc7      	mov      	r3, r1
    13ee:	6c0b      	mov      	r0, r2
    13f0:	31ff      	movi      	r1, 255
    13f2:	6805      	andn      	r0, r1
    13f4:	b802      	st.w      	r0, (r14, 0x8)
    13f6:	b863      	st.w      	r3, (r14, 0xc)
    13f8:	07d2      	br      	0x139c	// 139c <__divdf3+0xe4>
    13fa:	3304      	movi      	r3, 4
    13fc:	b868      	st.w      	r3, (r14, 0x20)
    13fe:	1808      	addi      	r0, r14, 32
    1400:	07d3      	br      	0x13a6	// 13a6 <__divdf3+0xee>
    1402:	180d      	addi      	r0, r14, 52
    1404:	07d1      	br      	0x13a6	// 13a6 <__divdf3+0xee>
    1406:	0000      	bkpt
    1408:	00004c7c 	.long	0x00004c7c

0000140c <__gtdf2>:
    140c:	14d0      	push      	r15
    140e:	142e      	subi      	r14, r14, 56
    1410:	b800      	st.w      	r0, (r14, 0x0)
    1412:	b821      	st.w      	r1, (r14, 0x4)
    1414:	6c3b      	mov      	r0, r14
    1416:	1904      	addi      	r1, r14, 16
    1418:	b863      	st.w      	r3, (r14, 0xc)
    141a:	b842      	st.w      	r2, (r14, 0x8)
    141c:	e00001fc 	bsr      	0x1814	// 1814 <__unpack_d>
    1420:	1909      	addi      	r1, r14, 36
    1422:	1802      	addi      	r0, r14, 8
    1424:	e00001f8 	bsr      	0x1814	// 1814 <__unpack_d>
    1428:	9864      	ld.w      	r3, (r14, 0x10)
    142a:	3b01      	cmphsi      	r3, 2
    142c:	0c0a      	bf      	0x1440	// 1440 <__gtdf2+0x34>
    142e:	9869      	ld.w      	r3, (r14, 0x24)
    1430:	3b01      	cmphsi      	r3, 2
    1432:	0c07      	bf      	0x1440	// 1440 <__gtdf2+0x34>
    1434:	1909      	addi      	r1, r14, 36
    1436:	1804      	addi      	r0, r14, 16
    1438:	e0000250 	bsr      	0x18d8	// 18d8 <__fpcmp_parts_d>
    143c:	140e      	addi      	r14, r14, 56
    143e:	1490      	pop      	r15
    1440:	3000      	movi      	r0, 0
    1442:	2800      	subi      	r0, 1
    1444:	140e      	addi      	r14, r14, 56
    1446:	1490      	pop      	r15

00001448 <__gedf2>:
    1448:	14d0      	push      	r15
    144a:	142e      	subi      	r14, r14, 56
    144c:	b800      	st.w      	r0, (r14, 0x0)
    144e:	b821      	st.w      	r1, (r14, 0x4)
    1450:	6c3b      	mov      	r0, r14
    1452:	1904      	addi      	r1, r14, 16
    1454:	b863      	st.w      	r3, (r14, 0xc)
    1456:	b842      	st.w      	r2, (r14, 0x8)
    1458:	e00001de 	bsr      	0x1814	// 1814 <__unpack_d>
    145c:	1909      	addi      	r1, r14, 36
    145e:	1802      	addi      	r0, r14, 8
    1460:	e00001da 	bsr      	0x1814	// 1814 <__unpack_d>
    1464:	9864      	ld.w      	r3, (r14, 0x10)
    1466:	3b01      	cmphsi      	r3, 2
    1468:	0c0a      	bf      	0x147c	// 147c <__gedf2+0x34>
    146a:	9869      	ld.w      	r3, (r14, 0x24)
    146c:	3b01      	cmphsi      	r3, 2
    146e:	0c07      	bf      	0x147c	// 147c <__gedf2+0x34>
    1470:	1909      	addi      	r1, r14, 36
    1472:	1804      	addi      	r0, r14, 16
    1474:	e0000232 	bsr      	0x18d8	// 18d8 <__fpcmp_parts_d>
    1478:	140e      	addi      	r14, r14, 56
    147a:	1490      	pop      	r15
    147c:	3000      	movi      	r0, 0
    147e:	2800      	subi      	r0, 1
    1480:	140e      	addi      	r14, r14, 56
    1482:	1490      	pop      	r15

00001484 <__ledf2>:
    1484:	14d0      	push      	r15
    1486:	142e      	subi      	r14, r14, 56
    1488:	b800      	st.w      	r0, (r14, 0x0)
    148a:	b821      	st.w      	r1, (r14, 0x4)
    148c:	6c3b      	mov      	r0, r14
    148e:	1904      	addi      	r1, r14, 16
    1490:	b863      	st.w      	r3, (r14, 0xc)
    1492:	b842      	st.w      	r2, (r14, 0x8)
    1494:	e00001c0 	bsr      	0x1814	// 1814 <__unpack_d>
    1498:	1909      	addi      	r1, r14, 36
    149a:	1802      	addi      	r0, r14, 8
    149c:	e00001bc 	bsr      	0x1814	// 1814 <__unpack_d>
    14a0:	9864      	ld.w      	r3, (r14, 0x10)
    14a2:	3b01      	cmphsi      	r3, 2
    14a4:	0c0a      	bf      	0x14b8	// 14b8 <__ledf2+0x34>
    14a6:	9869      	ld.w      	r3, (r14, 0x24)
    14a8:	3b01      	cmphsi      	r3, 2
    14aa:	0c07      	bf      	0x14b8	// 14b8 <__ledf2+0x34>
    14ac:	1909      	addi      	r1, r14, 36
    14ae:	1804      	addi      	r0, r14, 16
    14b0:	e0000214 	bsr      	0x18d8	// 18d8 <__fpcmp_parts_d>
    14b4:	140e      	addi      	r14, r14, 56
    14b6:	1490      	pop      	r15
    14b8:	3001      	movi      	r0, 1
    14ba:	140e      	addi      	r14, r14, 56
    14bc:	1490      	pop      	r15
	...

000014c0 <__floatsidf>:
    14c0:	14d1      	push      	r4, r15
    14c2:	1425      	subi      	r14, r14, 20
    14c4:	3303      	movi      	r3, 3
    14c6:	b860      	st.w      	r3, (r14, 0x0)
    14c8:	3840      	cmpnei      	r0, 0
    14ca:	487f      	lsri      	r3, r0, 31
    14cc:	b861      	st.w      	r3, (r14, 0x4)
    14ce:	0808      	bt      	0x14de	// 14de <__floatsidf+0x1e>
    14d0:	3302      	movi      	r3, 2
    14d2:	b860      	st.w      	r3, (r14, 0x0)
    14d4:	6c3b      	mov      	r0, r14
    14d6:	e00000d1 	bsr      	0x1678	// 1678 <__pack_d>
    14da:	1405      	addi      	r14, r14, 20
    14dc:	1491      	pop      	r4, r15
    14de:	38df      	btsti      	r0, 31
    14e0:	0812      	bt      	0x1504	// 1504 <__floatsidf+0x44>
    14e2:	6d03      	mov      	r4, r0
    14e4:	6c13      	mov      	r0, r4
    14e6:	e00000a9 	bsr      	0x1638	// 1638 <__clzsi2>
    14ea:	321d      	movi      	r2, 29
    14ec:	6080      	addu      	r2, r0
    14ee:	2802      	subi      	r0, 3
    14f0:	38df      	btsti      	r0, 31
    14f2:	0810      	bt      	0x1512	// 1512 <__floatsidf+0x52>
    14f4:	7100      	lsl      	r4, r0
    14f6:	3300      	movi      	r3, 0
    14f8:	b884      	st.w      	r4, (r14, 0x10)
    14fa:	b863      	st.w      	r3, (r14, 0xc)
    14fc:	333c      	movi      	r3, 60
    14fe:	60ca      	subu      	r3, r2
    1500:	b862      	st.w      	r3, (r14, 0x8)
    1502:	07e9      	br      	0x14d4	// 14d4 <__floatsidf+0x14>
    1504:	3380      	movi      	r3, 128
    1506:	4378      	lsli      	r3, r3, 24
    1508:	64c2      	cmpne      	r0, r3
    150a:	0c0d      	bf      	0x1524	// 1524 <__floatsidf+0x64>
    150c:	3400      	movi      	r4, 0
    150e:	6102      	subu      	r4, r0
    1510:	07ea      	br      	0x14e4	// 14e4 <__floatsidf+0x24>
    1512:	311f      	movi      	r1, 31
    1514:	4c61      	lsri      	r3, r4, 1
    1516:	604a      	subu      	r1, r2
    1518:	6c13      	mov      	r0, r4
    151a:	70c5      	lsr      	r3, r1
    151c:	7008      	lsl      	r0, r2
    151e:	b864      	st.w      	r3, (r14, 0x10)
    1520:	b803      	st.w      	r0, (r14, 0xc)
    1522:	07ed      	br      	0x14fc	// 14fc <__floatsidf+0x3c>
    1524:	3000      	movi      	r0, 0
    1526:	1022      	lrw      	r1, 0xc1e00000	// 152c <__floatsidf+0x6c>
    1528:	07d9      	br      	0x14da	// 14da <__floatsidf+0x1a>
    152a:	0000      	bkpt
    152c:	c1e00000 	.long	0xc1e00000

00001530 <__fixdfsi>:
    1530:	14d0      	push      	r15
    1532:	1427      	subi      	r14, r14, 28
    1534:	b800      	st.w      	r0, (r14, 0x0)
    1536:	b821      	st.w      	r1, (r14, 0x4)
    1538:	6c3b      	mov      	r0, r14
    153a:	1902      	addi      	r1, r14, 8
    153c:	e000016c 	bsr      	0x1814	// 1814 <__unpack_d>
    1540:	9862      	ld.w      	r3, (r14, 0x8)
    1542:	3b02      	cmphsi      	r3, 3
    1544:	0c20      	bf      	0x1584	// 1584 <__fixdfsi+0x54>
    1546:	3b44      	cmpnei      	r3, 4
    1548:	0c16      	bf      	0x1574	// 1574 <__fixdfsi+0x44>
    154a:	9864      	ld.w      	r3, (r14, 0x10)
    154c:	3bdf      	btsti      	r3, 31
    154e:	081b      	bt      	0x1584	// 1584 <__fixdfsi+0x54>
    1550:	3b3e      	cmplti      	r3, 31
    1552:	0c11      	bf      	0x1574	// 1574 <__fixdfsi+0x44>
    1554:	323c      	movi      	r2, 60
    1556:	5a6d      	subu      	r3, r2, r3
    1558:	3200      	movi      	r2, 0
    155a:	2a1f      	subi      	r2, 32
    155c:	608c      	addu      	r2, r3
    155e:	3adf      	btsti      	r2, 31
    1560:	0815      	bt      	0x158a	// 158a <__fixdfsi+0x5a>
    1562:	9806      	ld.w      	r0, (r14, 0x18)
    1564:	7009      	lsr      	r0, r2
    1566:	9863      	ld.w      	r3, (r14, 0xc)
    1568:	3b40      	cmpnei      	r3, 0
    156a:	0c0b      	bf      	0x1580	// 1580 <__fixdfsi+0x50>
    156c:	3300      	movi      	r3, 0
    156e:	5b01      	subu      	r0, r3, r0
    1570:	1407      	addi      	r14, r14, 28
    1572:	1490      	pop      	r15
    1574:	9863      	ld.w      	r3, (r14, 0xc)
    1576:	3b40      	cmpnei      	r3, 0
    1578:	3000      	movi      	r0, 0
    157a:	6001      	addc      	r0, r0
    157c:	1068      	lrw      	r3, 0x7fffffff	// 159c <__fixdfsi+0x6c>
    157e:	600c      	addu      	r0, r3
    1580:	1407      	addi      	r14, r14, 28
    1582:	1490      	pop      	r15
    1584:	3000      	movi      	r0, 0
    1586:	1407      	addi      	r14, r14, 28
    1588:	1490      	pop      	r15
    158a:	9846      	ld.w      	r2, (r14, 0x18)
    158c:	311f      	movi      	r1, 31
    158e:	4241      	lsli      	r2, r2, 1
    1590:	604e      	subu      	r1, r3
    1592:	9805      	ld.w      	r0, (r14, 0x14)
    1594:	7084      	lsl      	r2, r1
    1596:	700d      	lsr      	r0, r3
    1598:	6c08      	or      	r0, r2
    159a:	07e6      	br      	0x1566	// 1566 <__fixdfsi+0x36>
    159c:	7fffffff 	.long	0x7fffffff

000015a0 <__floatunsidf>:
    15a0:	14d2      	push      	r4-r5, r15
    15a2:	1425      	subi      	r14, r14, 20
    15a4:	3840      	cmpnei      	r0, 0
    15a6:	3500      	movi      	r5, 0
    15a8:	6d03      	mov      	r4, r0
    15aa:	b8a1      	st.w      	r5, (r14, 0x4)
    15ac:	0c15      	bf      	0x15d6	// 15d6 <__floatunsidf+0x36>
    15ae:	3303      	movi      	r3, 3
    15b0:	b860      	st.w      	r3, (r14, 0x0)
    15b2:	e0000043 	bsr      	0x1638	// 1638 <__clzsi2>
    15b6:	321d      	movi      	r2, 29
    15b8:	6080      	addu      	r2, r0
    15ba:	2802      	subi      	r0, 3
    15bc:	38df      	btsti      	r0, 31
    15be:	0813      	bt      	0x15e4	// 15e4 <__floatunsidf+0x44>
    15c0:	7100      	lsl      	r4, r0
    15c2:	b884      	st.w      	r4, (r14, 0x10)
    15c4:	b8a3      	st.w      	r5, (r14, 0xc)
    15c6:	333c      	movi      	r3, 60
    15c8:	60ca      	subu      	r3, r2
    15ca:	6c3b      	mov      	r0, r14
    15cc:	b862      	st.w      	r3, (r14, 0x8)
    15ce:	e0000055 	bsr      	0x1678	// 1678 <__pack_d>
    15d2:	1405      	addi      	r14, r14, 20
    15d4:	1492      	pop      	r4-r5, r15
    15d6:	3302      	movi      	r3, 2
    15d8:	6c3b      	mov      	r0, r14
    15da:	b860      	st.w      	r3, (r14, 0x0)
    15dc:	e000004e 	bsr      	0x1678	// 1678 <__pack_d>
    15e0:	1405      	addi      	r14, r14, 20
    15e2:	1492      	pop      	r4-r5, r15
    15e4:	311f      	movi      	r1, 31
    15e6:	4c61      	lsri      	r3, r4, 1
    15e8:	604a      	subu      	r1, r2
    15ea:	70c5      	lsr      	r3, r1
    15ec:	7108      	lsl      	r4, r2
    15ee:	b864      	st.w      	r3, (r14, 0x10)
    15f0:	b883      	st.w      	r4, (r14, 0xc)
    15f2:	07ea      	br      	0x15c6	// 15c6 <__floatunsidf+0x26>

000015f4 <__muldi3>:
    15f4:	14c4      	push      	r4-r7
    15f6:	1421      	subi      	r14, r14, 4
    15f8:	7501      	zexth      	r4, r0
    15fa:	48b0      	lsri      	r5, r0, 16
    15fc:	75c9      	zexth      	r7, r2
    15fe:	6d83      	mov      	r6, r0
    1600:	b820      	st.w      	r1, (r14, 0x0)
    1602:	6c13      	mov      	r0, r4
    1604:	4a30      	lsri      	r1, r2, 16
    1606:	7c1c      	mult      	r0, r7
    1608:	7d04      	mult      	r4, r1
    160a:	7dd4      	mult      	r7, r5
    160c:	611c      	addu      	r4, r7
    160e:	7d44      	mult      	r5, r1
    1610:	4830      	lsri      	r1, r0, 16
    1612:	6104      	addu      	r4, r1
    1614:	65d0      	cmphs      	r4, r7
    1616:	0804      	bt      	0x161e	// 161e <__muldi3+0x2a>
    1618:	3180      	movi      	r1, 128
    161a:	4129      	lsli      	r1, r1, 9
    161c:	6144      	addu      	r5, r1
    161e:	4c30      	lsri      	r1, r4, 16
    1620:	7cd8      	mult      	r3, r6
    1622:	6144      	addu      	r5, r1
    1624:	6c4f      	mov      	r1, r3
    1626:	9860      	ld.w      	r3, (r14, 0x0)
    1628:	7cc8      	mult      	r3, r2
    162a:	4490      	lsli      	r4, r4, 16
    162c:	604c      	addu      	r1, r3
    162e:	7401      	zexth      	r0, r0
    1630:	6010      	addu      	r0, r4
    1632:	6054      	addu      	r1, r5
    1634:	1401      	addi      	r14, r14, 4
    1636:	1484      	pop      	r4-r7

00001638 <__clzsi2>:
    1638:	106d      	lrw      	r3, 0xffff	// 166c <__clzsi2+0x34>
    163a:	640c      	cmphs      	r3, r0
    163c:	0c07      	bf      	0x164a	// 164a <__clzsi2+0x12>
    163e:	33ff      	movi      	r3, 255
    1640:	640c      	cmphs      	r3, r0
    1642:	0c0f      	bf      	0x1660	// 1660 <__clzsi2+0x28>
    1644:	3320      	movi      	r3, 32
    1646:	3200      	movi      	r2, 0
    1648:	0406      	br      	0x1654	// 1654 <__clzsi2+0x1c>
    164a:	106a      	lrw      	r3, 0xffffff	// 1670 <__clzsi2+0x38>
    164c:	640c      	cmphs      	r3, r0
    164e:	080c      	bt      	0x1666	// 1666 <__clzsi2+0x2e>
    1650:	3308      	movi      	r3, 8
    1652:	3218      	movi      	r2, 24
    1654:	7009      	lsr      	r0, r2
    1656:	1048      	lrw      	r2, 0x4c90	// 1674 <__clzsi2+0x3c>
    1658:	6008      	addu      	r0, r2
    165a:	8040      	ld.b      	r2, (r0, 0x0)
    165c:	5b09      	subu      	r0, r3, r2
    165e:	783c      	jmp      	r15
    1660:	3318      	movi      	r3, 24
    1662:	3208      	movi      	r2, 8
    1664:	07f8      	br      	0x1654	// 1654 <__clzsi2+0x1c>
    1666:	3310      	movi      	r3, 16
    1668:	3210      	movi      	r2, 16
    166a:	07f5      	br      	0x1654	// 1654 <__clzsi2+0x1c>
    166c:	0000ffff 	.long	0x0000ffff
    1670:	00ffffff 	.long	0x00ffffff
    1674:	00004c90 	.long	0x00004c90

00001678 <__pack_d>:
    1678:	14c4      	push      	r4-r7
    167a:	1422      	subi      	r14, r14, 8
    167c:	9060      	ld.w      	r3, (r0, 0x0)
    167e:	3b01      	cmphsi      	r3, 2
    1680:	90c3      	ld.w      	r6, (r0, 0xc)
    1682:	90e4      	ld.w      	r7, (r0, 0x10)
    1684:	9021      	ld.w      	r1, (r0, 0x4)
    1686:	0c46      	bf      	0x1712	// 1712 <__pack_d+0x9a>
    1688:	3b44      	cmpnei      	r3, 4
    168a:	0c40      	bf      	0x170a	// 170a <__pack_d+0x92>
    168c:	3b42      	cmpnei      	r3, 2
    168e:	0c27      	bf      	0x16dc	// 16dc <__pack_d+0x64>
    1690:	6cdb      	mov      	r3, r6
    1692:	6cdc      	or      	r3, r7
    1694:	3b40      	cmpnei      	r3, 0
    1696:	0c23      	bf      	0x16dc	// 16dc <__pack_d+0x64>
    1698:	9062      	ld.w      	r3, (r0, 0x8)
    169a:	125a      	lrw      	r2, 0xfffffc02	// 1800 <__pack_d+0x188>
    169c:	648d      	cmplt      	r3, r2
    169e:	0855      	bt      	0x1748	// 1748 <__pack_d+0xd0>
    16a0:	1259      	lrw      	r2, 0x3ff	// 1804 <__pack_d+0x18c>
    16a2:	64c9      	cmplt      	r2, r3
    16a4:	0833      	bt      	0x170a	// 170a <__pack_d+0x92>
    16a6:	34ff      	movi      	r4, 255
    16a8:	3500      	movi      	r5, 0
    16aa:	6918      	and      	r4, r6
    16ac:	695c      	and      	r5, r7
    16ae:	3280      	movi      	r2, 128
    16b0:	6492      	cmpne      	r4, r2
    16b2:	0c3f      	bf      	0x1730	// 1730 <__pack_d+0xb8>
    16b4:	347f      	movi      	r4, 127
    16b6:	3500      	movi      	r5, 0
    16b8:	6599      	cmplt      	r6, r6
    16ba:	6191      	addc      	r6, r4
    16bc:	61d5      	addc      	r7, r5
    16be:	1253      	lrw      	r2, 0x1fffffff	// 1808 <__pack_d+0x190>
    16c0:	65c8      	cmphs      	r2, r7
    16c2:	0c1a      	bf      	0x16f6	// 16f6 <__pack_d+0x7e>
    16c4:	1290      	lrw      	r4, 0x3ff	// 1804 <__pack_d+0x18c>
    16c6:	610c      	addu      	r4, r3
    16c8:	4718      	lsli      	r0, r7, 24
    16ca:	4f68      	lsri      	r3, r7, 8
    16cc:	4e48      	lsri      	r2, r6, 8
    16ce:	6c80      	or      	r2, r0
    16d0:	430c      	lsli      	r0, r3, 12
    16d2:	486c      	lsri      	r3, r0, 12
    16d4:	120e      	lrw      	r0, 0x7ff	// 180c <__pack_d+0x194>
    16d6:	6d4b      	mov      	r5, r2
    16d8:	6900      	and      	r4, r0
    16da:	0404      	br      	0x16e2	// 16e2 <__pack_d+0x6a>
    16dc:	3400      	movi      	r4, 0
    16de:	3200      	movi      	r2, 0
    16e0:	3300      	movi      	r3, 0
    16e2:	430c      	lsli      	r0, r3, 12
    16e4:	480c      	lsri      	r0, r0, 12
    16e6:	4474      	lsli      	r3, r4, 20
    16e8:	419f      	lsli      	r4, r1, 31
    16ea:	6c43      	mov      	r1, r0
    16ec:	6c4c      	or      	r1, r3
    16ee:	6c50      	or      	r1, r4
    16f0:	6c0b      	mov      	r0, r2
    16f2:	1402      	addi      	r14, r14, 8
    16f4:	1484      	pop      	r4-r7
    16f6:	479f      	lsli      	r4, r7, 31
    16f8:	4e01      	lsri      	r0, r6, 1
    16fa:	6d00      	or      	r4, r0
    16fc:	6d93      	mov      	r6, r4
    16fe:	3480      	movi      	r4, 128
    1700:	4f41      	lsri      	r2, r7, 1
    1702:	4483      	lsli      	r4, r4, 3
    1704:	6dcb      	mov      	r7, r2
    1706:	610c      	addu      	r4, r3
    1708:	07e0      	br      	0x16c8	// 16c8 <__pack_d+0x50>
    170a:	1281      	lrw      	r4, 0x7ff	// 180c <__pack_d+0x194>
    170c:	3200      	movi      	r2, 0
    170e:	3300      	movi      	r3, 0
    1710:	07e9      	br      	0x16e2	// 16e2 <__pack_d+0x6a>
    1712:	4e08      	lsri      	r0, r6, 8
    1714:	4798      	lsli      	r4, r7, 24
    1716:	6d00      	or      	r4, r0
    1718:	3580      	movi      	r5, 128
    171a:	4705      	lsli      	r0, r7, 5
    171c:	6c93      	mov      	r2, r4
    171e:	486d      	lsri      	r3, r0, 13
    1720:	3400      	movi      	r4, 0
    1722:	45ac      	lsli      	r5, r5, 12
    1724:	6c90      	or      	r2, r4
    1726:	6cd4      	or      	r3, r5
    1728:	430c      	lsli      	r0, r3, 12
    172a:	486c      	lsri      	r3, r0, 12
    172c:	1198      	lrw      	r4, 0x7ff	// 180c <__pack_d+0x194>
    172e:	07da      	br      	0x16e2	// 16e2 <__pack_d+0x6a>
    1730:	3d40      	cmpnei      	r5, 0
    1732:	0bc1      	bt      	0x16b4	// 16b4 <__pack_d+0x3c>
    1734:	4241      	lsli      	r2, r2, 1
    1736:	6898      	and      	r2, r6
    1738:	3a40      	cmpnei      	r2, 0
    173a:	0fc2      	bf      	0x16be	// 16be <__pack_d+0x46>
    173c:	3480      	movi      	r4, 128
    173e:	3500      	movi      	r5, 0
    1740:	6599      	cmplt      	r6, r6
    1742:	6191      	addc      	r6, r4
    1744:	61d5      	addc      	r7, r5
    1746:	07bc      	br      	0x16be	// 16be <__pack_d+0x46>
    1748:	5a6d      	subu      	r3, r2, r3
    174a:	3238      	movi      	r2, 56
    174c:	64c9      	cmplt      	r2, r3
    174e:	0bc7      	bt      	0x16dc	// 16dc <__pack_d+0x64>
    1750:	3200      	movi      	r2, 0
    1752:	2a1f      	subi      	r2, 32
    1754:	608c      	addu      	r2, r3
    1756:	3adf      	btsti      	r2, 31
    1758:	0848      	bt      	0x17e8	// 17e8 <__pack_d+0x170>
    175a:	6c1f      	mov      	r0, r7
    175c:	7009      	lsr      	r0, r2
    175e:	b800      	st.w      	r0, (r14, 0x0)
    1760:	3000      	movi      	r0, 0
    1762:	b801      	st.w      	r0, (r14, 0x4)
    1764:	3adf      	btsti      	r2, 31
    1766:	083c      	bt      	0x17de	// 17de <__pack_d+0x166>
    1768:	3301      	movi      	r3, 1
    176a:	70c8      	lsl      	r3, r2
    176c:	6d4f      	mov      	r5, r3
    176e:	3300      	movi      	r3, 0
    1770:	6d0f      	mov      	r4, r3
    1772:	3200      	movi      	r2, 0
    1774:	3300      	movi      	r3, 0
    1776:	2a00      	subi      	r2, 1
    1778:	2b00      	subi      	r3, 1
    177a:	6511      	cmplt      	r4, r4
    177c:	6109      	addc      	r4, r2
    177e:	614d      	addc      	r5, r3
    1780:	6990      	and      	r6, r4
    1782:	69d4      	and      	r7, r5
    1784:	6d9c      	or      	r6, r7
    1786:	3e40      	cmpnei      	r6, 0
    1788:	3000      	movi      	r0, 0
    178a:	6001      	addc      	r0, r0
    178c:	6c83      	mov      	r2, r0
    178e:	3300      	movi      	r3, 0
    1790:	9880      	ld.w      	r4, (r14, 0x0)
    1792:	98a1      	ld.w      	r5, (r14, 0x4)
    1794:	6d08      	or      	r4, r2
    1796:	6d4c      	or      	r5, r3
    1798:	32ff      	movi      	r2, 255
    179a:	3300      	movi      	r3, 0
    179c:	6890      	and      	r2, r4
    179e:	68d4      	and      	r3, r5
    17a0:	3080      	movi      	r0, 128
    17a2:	640a      	cmpne      	r2, r0
    17a4:	081b      	bt      	0x17da	// 17da <__pack_d+0x162>
    17a6:	3b40      	cmpnei      	r3, 0
    17a8:	0819      	bt      	0x17da	// 17da <__pack_d+0x162>
    17aa:	3380      	movi      	r3, 128
    17ac:	4361      	lsli      	r3, r3, 1
    17ae:	68d0      	and      	r3, r4
    17b0:	3b40      	cmpnei      	r3, 0
    17b2:	0c06      	bf      	0x17be	// 17be <__pack_d+0x146>
    17b4:	3280      	movi      	r2, 128
    17b6:	3300      	movi      	r3, 0
    17b8:	6511      	cmplt      	r4, r4
    17ba:	6109      	addc      	r4, r2
    17bc:	614d      	addc      	r5, r3
    17be:	4518      	lsli      	r0, r5, 24
    17c0:	4c48      	lsri      	r2, r4, 8
    17c2:	4d68      	lsri      	r3, r5, 8
    17c4:	1093      	lrw      	r4, 0xfffffff	// 1810 <__pack_d+0x198>
    17c6:	6c80      	or      	r2, r0
    17c8:	6550      	cmphs      	r4, r5
    17ca:	430c      	lsli      	r0, r3, 12
    17cc:	486c      	lsri      	r3, r0, 12
    17ce:	3001      	movi      	r0, 1
    17d0:	0c02      	bf      	0x17d4	// 17d4 <__pack_d+0x15c>
    17d2:	3000      	movi      	r0, 0
    17d4:	108e      	lrw      	r4, 0x7ff	// 180c <__pack_d+0x194>
    17d6:	6900      	and      	r4, r0
    17d8:	0785      	br      	0x16e2	// 16e2 <__pack_d+0x6a>
    17da:	327f      	movi      	r2, 127
    17dc:	07ed      	br      	0x17b6	// 17b6 <__pack_d+0x13e>
    17de:	3201      	movi      	r2, 1
    17e0:	708c      	lsl      	r2, r3
    17e2:	3500      	movi      	r5, 0
    17e4:	6d0b      	mov      	r4, r2
    17e6:	07c6      	br      	0x1772	// 1772 <__pack_d+0xfa>
    17e8:	341f      	movi      	r4, 31
    17ea:	610e      	subu      	r4, r3
    17ec:	4701      	lsli      	r0, r7, 1
    17ee:	7010      	lsl      	r0, r4
    17f0:	6d1b      	mov      	r4, r6
    17f2:	710d      	lsr      	r4, r3
    17f4:	6d00      	or      	r4, r0
    17f6:	6c1f      	mov      	r0, r7
    17f8:	700d      	lsr      	r0, r3
    17fa:	b880      	st.w      	r4, (r14, 0x0)
    17fc:	b801      	st.w      	r0, (r14, 0x4)
    17fe:	07b3      	br      	0x1764	// 1764 <__pack_d+0xec>
    1800:	fffffc02 	.long	0xfffffc02
    1804:	000003ff 	.long	0x000003ff
    1808:	1fffffff 	.long	0x1fffffff
    180c:	000007ff 	.long	0x000007ff
    1810:	0fffffff 	.long	0x0fffffff

00001814 <__unpack_d>:
    1814:	1423      	subi      	r14, r14, 12
    1816:	b880      	st.w      	r4, (r14, 0x0)
    1818:	b8c1      	st.w      	r6, (r14, 0x4)
    181a:	b8e2      	st.w      	r7, (r14, 0x8)
    181c:	8843      	ld.h      	r2, (r0, 0x6)
    181e:	4251      	lsli      	r2, r2, 17
    1820:	9061      	ld.w      	r3, (r0, 0x4)
    1822:	9080      	ld.w      	r4, (r0, 0x0)
    1824:	4a55      	lsri      	r2, r2, 21
    1826:	8007      	ld.b      	r0, (r0, 0x7)
    1828:	436c      	lsli      	r3, r3, 12
    182a:	4807      	lsri      	r0, r0, 7
    182c:	3a40      	cmpnei      	r2, 0
    182e:	4b6c      	lsri      	r3, r3, 12
    1830:	b101      	st.w      	r0, (r1, 0x4)
    1832:	0819      	bt      	0x1864	// 1864 <__unpack_d+0x50>
    1834:	6c93      	mov      	r2, r4
    1836:	6c8c      	or      	r2, r3
    1838:	3a40      	cmpnei      	r2, 0
    183a:	0c2d      	bf      	0x1894	// 1894 <__unpack_d+0x80>
    183c:	4c58      	lsri      	r2, r4, 24
    183e:	4368      	lsli      	r3, r3, 8
    1840:	6cc8      	or      	r3, r2
    1842:	3203      	movi      	r2, 3
    1844:	4408      	lsli      	r0, r4, 8
    1846:	b140      	st.w      	r2, (r1, 0x0)
    1848:	1181      	lrw      	r4, 0xfffffc01	// 18cc <__unpack_d+0xb8>
    184a:	11c2      	lrw      	r6, 0xfffffff	// 18d0 <__unpack_d+0xbc>
    184c:	485f      	lsri      	r2, r0, 31
    184e:	4361      	lsli      	r3, r3, 1
    1850:	6cc8      	or      	r3, r2
    1852:	64d8      	cmphs      	r6, r3
    1854:	6c93      	mov      	r2, r4
    1856:	4001      	lsli      	r0, r0, 1
    1858:	2c00      	subi      	r4, 1
    185a:	0bf9      	bt      	0x184c	// 184c <__unpack_d+0x38>
    185c:	b142      	st.w      	r2, (r1, 0x8)
    185e:	b103      	st.w      	r0, (r1, 0xc)
    1860:	b164      	st.w      	r3, (r1, 0x10)
    1862:	0414      	br      	0x188a	// 188a <__unpack_d+0x76>
    1864:	101c      	lrw      	r0, 0x7ff	// 18d4 <__unpack_d+0xc0>
    1866:	640a      	cmpne      	r2, r0
    1868:	0c19      	bf      	0x189a	// 189a <__unpack_d+0x86>
    186a:	1019      	lrw      	r0, 0xfffffc01	// 18cc <__unpack_d+0xb8>
    186c:	6080      	addu      	r2, r0
    186e:	b142      	st.w      	r2, (r1, 0x8)
    1870:	3203      	movi      	r2, 3
    1872:	43e8      	lsli      	r7, r3, 8
    1874:	b140      	st.w      	r2, (r1, 0x0)
    1876:	3380      	movi      	r3, 128
    1878:	4c58      	lsri      	r2, r4, 24
    187a:	6dc8      	or      	r7, r2
    187c:	44c8      	lsli      	r6, r4, 8
    187e:	3200      	movi      	r2, 0
    1880:	4375      	lsli      	r3, r3, 21
    1882:	6d88      	or      	r6, r2
    1884:	6dcc      	or      	r7, r3
    1886:	b1c3      	st.w      	r6, (r1, 0xc)
    1888:	b1e4      	st.w      	r7, (r1, 0x10)
    188a:	98e2      	ld.w      	r7, (r14, 0x8)
    188c:	98c1      	ld.w      	r6, (r14, 0x4)
    188e:	9880      	ld.w      	r4, (r14, 0x0)
    1890:	1403      	addi      	r14, r14, 12
    1892:	783c      	jmp      	r15
    1894:	3302      	movi      	r3, 2
    1896:	b160      	st.w      	r3, (r1, 0x0)
    1898:	07f9      	br      	0x188a	// 188a <__unpack_d+0x76>
    189a:	6c93      	mov      	r2, r4
    189c:	6c8c      	or      	r2, r3
    189e:	3a40      	cmpnei      	r2, 0
    18a0:	0c10      	bf      	0x18c0	// 18c0 <__unpack_d+0xac>
    18a2:	3280      	movi      	r2, 128
    18a4:	424c      	lsli      	r2, r2, 12
    18a6:	688c      	and      	r2, r3
    18a8:	3a40      	cmpnei      	r2, 0
    18aa:	0c0e      	bf      	0x18c6	// 18c6 <__unpack_d+0xb2>
    18ac:	3201      	movi      	r2, 1
    18ae:	b140      	st.w      	r2, (r1, 0x0)
    18b0:	4c58      	lsri      	r2, r4, 24
    18b2:	4368      	lsli      	r3, r3, 8
    18b4:	6cc8      	or      	r3, r2
    18b6:	4408      	lsli      	r0, r4, 8
    18b8:	3b9b      	bclri      	r3, 27
    18ba:	b103      	st.w      	r0, (r1, 0xc)
    18bc:	b164      	st.w      	r3, (r1, 0x10)
    18be:	07e6      	br      	0x188a	// 188a <__unpack_d+0x76>
    18c0:	3304      	movi      	r3, 4
    18c2:	b160      	st.w      	r3, (r1, 0x0)
    18c4:	07e3      	br      	0x188a	// 188a <__unpack_d+0x76>
    18c6:	b140      	st.w      	r2, (r1, 0x0)
    18c8:	07f4      	br      	0x18b0	// 18b0 <__unpack_d+0x9c>
    18ca:	0000      	bkpt
    18cc:	fffffc01 	.long	0xfffffc01
    18d0:	0fffffff 	.long	0x0fffffff
    18d4:	000007ff 	.long	0x000007ff

000018d8 <__fpcmp_parts_d>:
    18d8:	14c1      	push      	r4
    18da:	9060      	ld.w      	r3, (r0, 0x0)
    18dc:	3b01      	cmphsi      	r3, 2
    18de:	0c12      	bf      	0x1902	// 1902 <__fpcmp_parts_d+0x2a>
    18e0:	9140      	ld.w      	r2, (r1, 0x0)
    18e2:	3a01      	cmphsi      	r2, 2
    18e4:	0c0f      	bf      	0x1902	// 1902 <__fpcmp_parts_d+0x2a>
    18e6:	3b44      	cmpnei      	r3, 4
    18e8:	0c17      	bf      	0x1916	// 1916 <__fpcmp_parts_d+0x3e>
    18ea:	3a44      	cmpnei      	r2, 4
    18ec:	0c0f      	bf      	0x190a	// 190a <__fpcmp_parts_d+0x32>
    18ee:	3b42      	cmpnei      	r3, 2
    18f0:	0c0b      	bf      	0x1906	// 1906 <__fpcmp_parts_d+0x2e>
    18f2:	3a42      	cmpnei      	r2, 2
    18f4:	0c13      	bf      	0x191a	// 191a <__fpcmp_parts_d+0x42>
    18f6:	9061      	ld.w      	r3, (r0, 0x4)
    18f8:	9141      	ld.w      	r2, (r1, 0x4)
    18fa:	648e      	cmpne      	r3, r2
    18fc:	0c14      	bf      	0x1924	// 1924 <__fpcmp_parts_d+0x4c>
    18fe:	3b40      	cmpnei      	r3, 0
    1900:	0808      	bt      	0x1910	// 1910 <__fpcmp_parts_d+0x38>
    1902:	3001      	movi      	r0, 1
    1904:	1481      	pop      	r4
    1906:	3a42      	cmpnei      	r2, 2
    1908:	0c28      	bf      	0x1958	// 1958 <__fpcmp_parts_d+0x80>
    190a:	9161      	ld.w      	r3, (r1, 0x4)
    190c:	3b40      	cmpnei      	r3, 0
    190e:	0bfa      	bt      	0x1902	// 1902 <__fpcmp_parts_d+0x2a>
    1910:	3000      	movi      	r0, 0
    1912:	2800      	subi      	r0, 1
    1914:	1481      	pop      	r4
    1916:	3a44      	cmpnei      	r2, 4
    1918:	0c22      	bf      	0x195c	// 195c <__fpcmp_parts_d+0x84>
    191a:	9061      	ld.w      	r3, (r0, 0x4)
    191c:	3b40      	cmpnei      	r3, 0
    191e:	0bf9      	bt      	0x1910	// 1910 <__fpcmp_parts_d+0x38>
    1920:	3001      	movi      	r0, 1
    1922:	07f1      	br      	0x1904	// 1904 <__fpcmp_parts_d+0x2c>
    1924:	9082      	ld.w      	r4, (r0, 0x8)
    1926:	9142      	ld.w      	r2, (r1, 0x8)
    1928:	6509      	cmplt      	r2, r4
    192a:	0bea      	bt      	0x18fe	// 18fe <__fpcmp_parts_d+0x26>
    192c:	6491      	cmplt      	r4, r2
    192e:	080d      	bt      	0x1948	// 1948 <__fpcmp_parts_d+0x70>
    1930:	9044      	ld.w      	r2, (r0, 0x10)
    1932:	9083      	ld.w      	r4, (r0, 0xc)
    1934:	9103      	ld.w      	r0, (r1, 0xc)
    1936:	9124      	ld.w      	r1, (r1, 0x10)
    1938:	6484      	cmphs      	r1, r2
    193a:	0fe2      	bf      	0x18fe	// 18fe <__fpcmp_parts_d+0x26>
    193c:	644a      	cmpne      	r2, r1
    193e:	0803      	bt      	0x1944	// 1944 <__fpcmp_parts_d+0x6c>
    1940:	6500      	cmphs      	r0, r4
    1942:	0fde      	bf      	0x18fe	// 18fe <__fpcmp_parts_d+0x26>
    1944:	6448      	cmphs      	r2, r1
    1946:	0805      	bt      	0x1950	// 1950 <__fpcmp_parts_d+0x78>
    1948:	3b40      	cmpnei      	r3, 0
    194a:	0fe3      	bf      	0x1910	// 1910 <__fpcmp_parts_d+0x38>
    194c:	3001      	movi      	r0, 1
    194e:	07db      	br      	0x1904	// 1904 <__fpcmp_parts_d+0x2c>
    1950:	6486      	cmpne      	r1, r2
    1952:	0803      	bt      	0x1958	// 1958 <__fpcmp_parts_d+0x80>
    1954:	6410      	cmphs      	r4, r0
    1956:	0ff9      	bf      	0x1948	// 1948 <__fpcmp_parts_d+0x70>
    1958:	3000      	movi      	r0, 0
    195a:	1481      	pop      	r4
    195c:	9161      	ld.w      	r3, (r1, 0x4)
    195e:	9041      	ld.w      	r2, (r0, 0x4)
    1960:	5b09      	subu      	r0, r3, r2
    1962:	1481      	pop      	r4

00001964 <__GI_puts>:
    1964:	14d1      	push      	r4, r15
    1966:	1085      	lrw      	r4, 0x200000c4	// 1978 <__GI_puts+0x14>
    1968:	9420      	ld.w      	r1, (r4, 0x0)
    196a:	e0000009 	bsr      	0x197c	// 197c <__GI_fputs>
    196e:	9420      	ld.w      	r1, (r4, 0x0)
    1970:	300a      	movi      	r0, 10
    1972:	e0000c21 	bsr      	0x31b4	// 31b4 <fputc>
    1976:	1491      	pop      	r4, r15
    1978:	200000c4 	.long	0x200000c4

0000197c <__GI_fputs>:
    197c:	14d4      	push      	r4-r7, r15
    197e:	1422      	subi      	r14, r14, 8
    1980:	3940      	cmpnei      	r1, 0
    1982:	6dc3      	mov      	r7, r0
    1984:	6d87      	mov      	r6, r1
    1986:	0806      	bt      	0x1992	// 1992 <__GI_fputs+0x16>
    1988:	3400      	movi      	r4, 0
    198a:	2c00      	subi      	r4, 1
    198c:	6c13      	mov      	r0, r4
    198e:	1402      	addi      	r14, r14, 8
    1990:	1494      	pop      	r4-r7, r15
    1992:	3018      	movi      	r0, 24
    1994:	6004      	addu      	r0, r1
    1996:	b800      	st.w      	r0, (r14, 0x0)
    1998:	e000008e 	bsr      	0x1ab4	// 1ab4 <__GI_os_critical_enter>
    199c:	3200      	movi      	r2, 0
    199e:	6d5f      	mov      	r5, r7
    19a0:	2a00      	subi      	r2, 1
    19a2:	8500      	ld.b      	r0, (r5, 0x0)
    19a4:	3840      	cmpnei      	r0, 0
    19a6:	5d9d      	subu      	r4, r5, r7
    19a8:	0805      	bt      	0x19b2	// 19b2 <__GI_fputs+0x36>
    19aa:	9800      	ld.w      	r0, (r14, 0x0)
    19ac:	e0000086 	bsr      	0x1ab8	// 1ab8 <__GI_os_critical_exit>
    19b0:	07ee      	br      	0x198c	// 198c <__GI_fputs+0x10>
    19b2:	6c5b      	mov      	r1, r6
    19b4:	b841      	st.w      	r2, (r14, 0x4)
    19b6:	e0000bff 	bsr      	0x31b4	// 31b4 <fputc>
    19ba:	9841      	ld.w      	r2, (r14, 0x4)
    19bc:	6482      	cmpne      	r0, r2
    19be:	0fe5      	bf      	0x1988	// 1988 <__GI_fputs+0xc>
    19c0:	2500      	addi      	r5, 1
    19c2:	07f0      	br      	0x19a2	// 19a2 <__GI_fputs+0x26>

000019c4 <__memset_fast>:
    19c4:	14c3      	push      	r4-r6
    19c6:	7444      	zextb      	r1, r1
    19c8:	3a40      	cmpnei      	r2, 0
    19ca:	0c1f      	bf      	0x1a08	// 1a08 <__memset_fast+0x44>
    19cc:	6d43      	mov      	r5, r0
    19ce:	6d03      	mov      	r4, r0
    19d0:	3603      	movi      	r6, 3
    19d2:	6918      	and      	r4, r6
    19d4:	3c40      	cmpnei      	r4, 0
    19d6:	0c1a      	bf      	0x1a0a	// 1a0a <__memset_fast+0x46>
    19d8:	a520      	st.b      	r1, (r5, 0x0)
    19da:	2a00      	subi      	r2, 1
    19dc:	3a40      	cmpnei      	r2, 0
    19de:	0c15      	bf      	0x1a08	// 1a08 <__memset_fast+0x44>
    19e0:	2500      	addi      	r5, 1
    19e2:	6d17      	mov      	r4, r5
    19e4:	3603      	movi      	r6, 3
    19e6:	6918      	and      	r4, r6
    19e8:	3c40      	cmpnei      	r4, 0
    19ea:	0c10      	bf      	0x1a0a	// 1a0a <__memset_fast+0x46>
    19ec:	a520      	st.b      	r1, (r5, 0x0)
    19ee:	2a00      	subi      	r2, 1
    19f0:	3a40      	cmpnei      	r2, 0
    19f2:	0c0b      	bf      	0x1a08	// 1a08 <__memset_fast+0x44>
    19f4:	2500      	addi      	r5, 1
    19f6:	6d17      	mov      	r4, r5
    19f8:	3603      	movi      	r6, 3
    19fa:	6918      	and      	r4, r6
    19fc:	3c40      	cmpnei      	r4, 0
    19fe:	0c06      	bf      	0x1a0a	// 1a0a <__memset_fast+0x46>
    1a00:	a520      	st.b      	r1, (r5, 0x0)
    1a02:	2a00      	subi      	r2, 1
    1a04:	2500      	addi      	r5, 1
    1a06:	0402      	br      	0x1a0a	// 1a0a <__memset_fast+0x46>
    1a08:	1483      	pop      	r4-r6
    1a0a:	4168      	lsli      	r3, r1, 8
    1a0c:	6c4c      	or      	r1, r3
    1a0e:	4170      	lsli      	r3, r1, 16
    1a10:	6c4c      	or      	r1, r3
    1a12:	3a2f      	cmplti      	r2, 16
    1a14:	0809      	bt      	0x1a26	// 1a26 <__memset_fast+0x62>
    1a16:	b520      	st.w      	r1, (r5, 0x0)
    1a18:	b521      	st.w      	r1, (r5, 0x4)
    1a1a:	b522      	st.w      	r1, (r5, 0x8)
    1a1c:	b523      	st.w      	r1, (r5, 0xc)
    1a1e:	2a0f      	subi      	r2, 16
    1a20:	250f      	addi      	r5, 16
    1a22:	3a2f      	cmplti      	r2, 16
    1a24:	0ff9      	bf      	0x1a16	// 1a16 <__memset_fast+0x52>
    1a26:	3a23      	cmplti      	r2, 4
    1a28:	0806      	bt      	0x1a34	// 1a34 <__memset_fast+0x70>
    1a2a:	2a03      	subi      	r2, 4
    1a2c:	b520      	st.w      	r1, (r5, 0x0)
    1a2e:	2503      	addi      	r5, 4
    1a30:	3a23      	cmplti      	r2, 4
    1a32:	0ffc      	bf      	0x1a2a	// 1a2a <__memset_fast+0x66>
    1a34:	3a40      	cmpnei      	r2, 0
    1a36:	0fe9      	bf      	0x1a08	// 1a08 <__memset_fast+0x44>
    1a38:	2a00      	subi      	r2, 1
    1a3a:	a520      	st.b      	r1, (r5, 0x0)
    1a3c:	3a40      	cmpnei      	r2, 0
    1a3e:	0fe5      	bf      	0x1a08	// 1a08 <__memset_fast+0x44>
    1a40:	2a00      	subi      	r2, 1
    1a42:	a521      	st.b      	r1, (r5, 0x1)
    1a44:	3a40      	cmpnei      	r2, 0
    1a46:	0fe1      	bf      	0x1a08	// 1a08 <__memset_fast+0x44>
    1a48:	a522      	st.b      	r1, (r5, 0x2)
    1a4a:	1483      	pop      	r4-r6

00001a4c <__memcpy_fast>:
    1a4c:	14c3      	push      	r4-r6
    1a4e:	6d83      	mov      	r6, r0
    1a50:	6d07      	mov      	r4, r1
    1a52:	6d18      	or      	r4, r6
    1a54:	3303      	movi      	r3, 3
    1a56:	690c      	and      	r4, r3
    1a58:	3c40      	cmpnei      	r4, 0
    1a5a:	0c0b      	bf      	0x1a70	// 1a70 <__memcpy_fast+0x24>
    1a5c:	3a40      	cmpnei      	r2, 0
    1a5e:	0c08      	bf      	0x1a6e	// 1a6e <__memcpy_fast+0x22>
    1a60:	8160      	ld.b      	r3, (r1, 0x0)
    1a62:	2100      	addi      	r1, 1
    1a64:	2a00      	subi      	r2, 1
    1a66:	a660      	st.b      	r3, (r6, 0x0)
    1a68:	2600      	addi      	r6, 1
    1a6a:	3a40      	cmpnei      	r2, 0
    1a6c:	0bfa      	bt      	0x1a60	// 1a60 <__memcpy_fast+0x14>
    1a6e:	1483      	pop      	r4-r6
    1a70:	3a2f      	cmplti      	r2, 16
    1a72:	080e      	bt      	0x1a8e	// 1a8e <__memcpy_fast+0x42>
    1a74:	91a0      	ld.w      	r5, (r1, 0x0)
    1a76:	9161      	ld.w      	r3, (r1, 0x4)
    1a78:	9182      	ld.w      	r4, (r1, 0x8)
    1a7a:	b6a0      	st.w      	r5, (r6, 0x0)
    1a7c:	91a3      	ld.w      	r5, (r1, 0xc)
    1a7e:	b661      	st.w      	r3, (r6, 0x4)
    1a80:	b682      	st.w      	r4, (r6, 0x8)
    1a82:	b6a3      	st.w      	r5, (r6, 0xc)
    1a84:	2a0f      	subi      	r2, 16
    1a86:	210f      	addi      	r1, 16
    1a88:	260f      	addi      	r6, 16
    1a8a:	3a2f      	cmplti      	r2, 16
    1a8c:	0ff4      	bf      	0x1a74	// 1a74 <__memcpy_fast+0x28>
    1a8e:	3a23      	cmplti      	r2, 4
    1a90:	0808      	bt      	0x1aa0	// 1aa0 <__memcpy_fast+0x54>
    1a92:	9160      	ld.w      	r3, (r1, 0x0)
    1a94:	2a03      	subi      	r2, 4
    1a96:	2103      	addi      	r1, 4
    1a98:	b660      	st.w      	r3, (r6, 0x0)
    1a9a:	2603      	addi      	r6, 4
    1a9c:	3a23      	cmplti      	r2, 4
    1a9e:	0ffa      	bf      	0x1a92	// 1a92 <__memcpy_fast+0x46>
    1aa0:	3a40      	cmpnei      	r2, 0
    1aa2:	0fe6      	bf      	0x1a6e	// 1a6e <__memcpy_fast+0x22>
    1aa4:	8160      	ld.b      	r3, (r1, 0x0)
    1aa6:	2100      	addi      	r1, 1
    1aa8:	2a00      	subi      	r2, 1
    1aaa:	a660      	st.b      	r3, (r6, 0x0)
    1aac:	2600      	addi      	r6, 1
    1aae:	07f9      	br      	0x1aa0	// 1aa0 <__memcpy_fast+0x54>

00001ab0 <__GI_os_critical_open>:
    1ab0:	3000      	movi      	r0, 0
    1ab2:	783c      	jmp      	r15

00001ab4 <__GI_os_critical_enter>:
    1ab4:	3000      	movi      	r0, 0
    1ab6:	783c      	jmp      	r15

00001ab8 <__GI_os_critical_exit>:
    1ab8:	3000      	movi      	r0, 0
    1aba:	783c      	jmp      	r15

00001abc <__GI_os_critical_close>:
    1abc:	3000      	movi      	r0, 0
    1abe:	783c      	jmp      	r15

Disassembly of section .text.__main:

00001ac0 <__main>:
extern char _bss_start[];
extern char _ebss[];


void __main( void ) 
{
    1ac0:	14d0      	push      	r15

  /* if the start of data (dst)
     is not equal to end of text (src) then
     copy it, else it's already in the right place
     */
  if( _start_data != _end_rodata ) {
    1ac2:	1009      	lrw      	r0, 0x20000000	// 1ae4 <__main+0x24>
    1ac4:	1029      	lrw      	r1, 0x4d9c	// 1ae8 <__main+0x28>
    1ac6:	6442      	cmpne      	r0, r1
    1ac8:	0c05      	bf      	0x1ad2	// 1ad2 <__main+0x12>
//    __memcpy_fast( dst, src, (_end_data - _start_data));
    memcpy( dst, src, (_end_data - _start_data));
    1aca:	1049      	lrw      	r2, 0x20000104	// 1aec <__main+0x2c>
    1acc:	6082      	subu      	r2, r0
    1ace:	e3ffffbf 	bsr      	0x1a4c	// 1a4c <__memcpy_fast>
  }

  /* zero the bss 
   */
  if( _ebss - _bss_start ) {
    1ad2:	1048      	lrw      	r2, 0x200006bc	// 1af0 <__main+0x30>
    1ad4:	1008      	lrw      	r0, 0x20000104	// 1af4 <__main+0x34>
    1ad6:	640a      	cmpne      	r2, r0
    1ad8:	0c05      	bf      	0x1ae2	// 1ae2 <__main+0x22>
//    __memset_fast( _bss_start, 0x00, ( _ebss - _bss_start ));
    memset( _bss_start, 0x00, ( _ebss - _bss_start ));
    1ada:	6082      	subu      	r2, r0
    1adc:	3100      	movi      	r1, 0
    1ade:	e3ffff73 	bsr      	0x19c4	// 19c4 <__memset_fast>
  }

	
}
    1ae2:	1490      	pop      	r15
    1ae4:	20000000 	.long	0x20000000
    1ae8:	00004d9c 	.long	0x00004d9c
    1aec:	20000104 	.long	0x20000104
    1af0:	200006bc 	.long	0x200006bc
    1af4:	20000104 	.long	0x20000104

Disassembly of section .text.SYSCON_General_CMD.part.0:

00001af8 <SYSCON_General_CMD.part.0>:
/*************************************************************/  
void SYSCON_General_CMD(FunctionalStatus NewState, SYSCON_General_CMD_TypeDef ENDIS_X )
{
	if (NewState != DISABLE)
	{
		if(ENDIS_X==ENDIS_EMOSC) 
    1af8:	3848      	cmpnei      	r0, 8
    1afa:	080a      	bt      	0x1b0e	// 1b0e <SYSCON_General_CMD.part.0+0x16>
		GPIOA0->CONLR=(GPIOA0->CONLR & 0XFFF00FFF)|0x00044000;					//enable EMOSC PIN
    1afc:	107a      	lrw      	r3, 0x2000004c	// 1b64 <SYSCON_General_CMD.part.0+0x6c>
    1afe:	32ff      	movi      	r2, 255
    1b00:	9320      	ld.w      	r1, (r3, 0x0)
    1b02:	9160      	ld.w      	r3, (r1, 0x0)
    1b04:	424c      	lsli      	r2, r2, 12
    1b06:	68c9      	andn      	r3, r2
    1b08:	3bae      	bseti      	r3, 14
    1b0a:	3bb2      	bseti      	r3, 18
    1b0c:	b160      	st.w      	r3, (r1, 0x0)
		SYSCON->GCER|=ENDIS_X;													//enable SYSCON General Control
    1b0e:	1077      	lrw      	r3, 0x2000005c	// 1b68 <SYSCON_General_CMD.part.0+0x70>
    1b10:	9360      	ld.w      	r3, (r3, 0x0)
    1b12:	9341      	ld.w      	r2, (r3, 0x4)
    1b14:	6c80      	or      	r2, r0
    1b16:	b341      	st.w      	r2, (r3, 0x4)
		while(!(SYSCON->GCSR&ENDIS_X));											//check  Enable?	
    1b18:	9343      	ld.w      	r2, (r3, 0xc)
    1b1a:	6880      	and      	r2, r0
    1b1c:	3a40      	cmpnei      	r2, 0
    1b1e:	0ffd      	bf      	0x1b18	// 1b18 <SYSCON_General_CMD.part.0+0x20>
		switch(ENDIS_X)
    1b20:	3842      	cmpnei      	r0, 2
    1b22:	0807      	bt      	0x1b30	// 1b30 <SYSCON_General_CMD.part.0+0x38>
		{
			case ENDIS_IMOSC:
				while (!(SYSCON->CKST & ENDIS_IMOSC)); 	
    1b24:	3102      	movi      	r1, 2
    1b26:	9344      	ld.w      	r2, (r3, 0x10)
    1b28:	6884      	and      	r2, r1
    1b2a:	3a40      	cmpnei      	r2, 0
    1b2c:	0ffd      	bf      	0x1b26	// 1b26 <SYSCON_General_CMD.part.0+0x2e>
	{
		SYSCON->GCDR|=ENDIS_X;													//disable SYSCON General Control
		while(SYSCON->GCSR&ENDIS_X);											//check Disable?
		SYSCON->ICR|=ENDIS_X;													//Clear ENDIS_X stable bit
	}
}
    1b2e:	783c      	jmp      	r15
		switch(ENDIS_X)
    1b30:	3802      	cmphsi      	r0, 3
    1b32:	0809      	bt      	0x1b44	// 1b44 <SYSCON_General_CMD.part.0+0x4c>
    1b34:	3841      	cmpnei      	r0, 1
    1b36:	0bfc      	bt      	0x1b2e	// 1b2e <SYSCON_General_CMD.part.0+0x36>
				while (!(SYSCON->CKST & ENDIS_ISOSC)); 
    1b38:	3101      	movi      	r1, 1
    1b3a:	9344      	ld.w      	r2, (r3, 0x10)
    1b3c:	6884      	and      	r2, r1
    1b3e:	3a40      	cmpnei      	r2, 0
    1b40:	0ffd      	bf      	0x1b3a	// 1b3a <SYSCON_General_CMD.part.0+0x42>
    1b42:	07f6      	br      	0x1b2e	// 1b2e <SYSCON_General_CMD.part.0+0x36>
		switch(ENDIS_X)
    1b44:	3848      	cmpnei      	r0, 8
    1b46:	0807      	bt      	0x1b54	// 1b54 <SYSCON_General_CMD.part.0+0x5c>
				while (!(SYSCON->CKST & ENDIS_EMOSC)); 
    1b48:	3108      	movi      	r1, 8
    1b4a:	9344      	ld.w      	r2, (r3, 0x10)
    1b4c:	6884      	and      	r2, r1
    1b4e:	3a40      	cmpnei      	r2, 0
    1b50:	0ffd      	bf      	0x1b4a	// 1b4a <SYSCON_General_CMD.part.0+0x52>
    1b52:	07ee      	br      	0x1b2e	// 1b2e <SYSCON_General_CMD.part.0+0x36>
		switch(ENDIS_X)
    1b54:	3850      	cmpnei      	r0, 16
    1b56:	0bec      	bt      	0x1b2e	// 1b2e <SYSCON_General_CMD.part.0+0x36>
				while (!(SYSCON->CKST & ENDIS_HFOSC)); 
    1b58:	3110      	movi      	r1, 16
    1b5a:	9344      	ld.w      	r2, (r3, 0x10)
    1b5c:	6884      	and      	r2, r1
    1b5e:	3a40      	cmpnei      	r2, 0
    1b60:	0ffd      	bf      	0x1b5a	// 1b5a <SYSCON_General_CMD.part.0+0x62>
    1b62:	07e6      	br      	0x1b2e	// 1b2e <SYSCON_General_CMD.part.0+0x36>
    1b64:	2000004c 	.long	0x2000004c
    1b68:	2000005c 	.long	0x2000005c

Disassembly of section .text.SYSCON_RST_VALUE:

00001b6c <SYSCON_RST_VALUE>:
	SYSCON->RAMCHK=SYSCON_RAMCHK_RST;
    1b6c:	106f      	lrw      	r3, 0x2000005c	// 1ba8 <SYSCON_RST_VALUE+0x3c>
    1b6e:	1050      	lrw      	r2, 0xffff	// 1bac <SYSCON_RST_VALUE+0x40>
    1b70:	9360      	ld.w      	r3, (r3, 0x0)
    1b72:	b345      	st.w      	r2, (r3, 0x14)
	SYSCON->EFLCHK=SYSCON_EFLCHK_RST;
    1b74:	104f      	lrw      	r2, 0xffffff	// 1bb0 <SYSCON_RST_VALUE+0x44>
    1b76:	b346      	st.w      	r2, (r3, 0x18)
	SYSCON->SCLKCR=SYSCON_SCLKCR_RST;
    1b78:	104f      	lrw      	r2, 0xd22d0000	// 1bb4 <SYSCON_RST_VALUE+0x48>
    1b7a:	b347      	st.w      	r2, (r3, 0x1c)
	SYSCON->OSTR=SYSCON_OSTR_RST;
    1b7c:	104f      	lrw      	r2, 0x70ff3bff	// 1bb8 <SYSCON_RST_VALUE+0x4c>
    1b7e:	b350      	st.w      	r2, (r3, 0x40)
	SYSCON->EXIRT=SYSCON_EXIRT_RST;
    1b80:	3180      	movi      	r1, 128
	SYSCON->LVDCR=SYSCON_LVDCR_RST;
    1b82:	320a      	movi      	r2, 10
    1b84:	b353      	st.w      	r2, (r3, 0x4c)
	SYSCON->EXIRT=SYSCON_EXIRT_RST;
    1b86:	604c      	addu      	r1, r3
    1b88:	3200      	movi      	r2, 0
	SYSCON->IWDCR=SYSCON_IWDCR_RST;
    1b8a:	100d      	lrw      	r0, 0x70c	// 1bbc <SYSCON_RST_VALUE+0x50>
	SYSCON->EXIRT=SYSCON_EXIRT_RST;
    1b8c:	b145      	st.w      	r2, (r1, 0x14)
	SYSCON->UREG0=SYSCON_UREG0_RST;
    1b8e:	23ff      	addi      	r3, 256
	SYSCON->EXIFT=SYSCON_EXIFT_RST;
    1b90:	b146      	st.w      	r2, (r1, 0x18)
	SYSCON->IWDCR=SYSCON_IWDCR_RST;
    1b92:	b10d      	st.w      	r0, (r1, 0x34)
	SYSCON->IWDCNT=SYSCON_IWDCNT_RST;
    1b94:	100b      	lrw      	r0, 0x3fe	// 1bc0 <SYSCON_RST_VALUE+0x54>
    1b96:	b10e      	st.w      	r0, (r1, 0x38)
	SYSCON->EVTRG=SYSCON_EVTRG_RST;
    1b98:	b15d      	st.w      	r2, (r1, 0x74)
	SYSCON->EVPS=SYSCON_EVPS_RST;
    1b9a:	b15e      	st.w      	r2, (r1, 0x78)
	SYSCON->EVSWF=SYSCON_EVSWF_RST;
    1b9c:	b15f      	st.w      	r2, (r1, 0x7c)
	SYSCON->UREG0=SYSCON_UREG0_RST;
    1b9e:	b340      	st.w      	r2, (r3, 0x0)
	SYSCON->UREG1=SYSCON_UREG1_RST;
    1ba0:	b341      	st.w      	r2, (r3, 0x4)
	SYSCON->UREG2=SYSCON_UREG2_RST;
    1ba2:	b342      	st.w      	r2, (r3, 0x8)
	SYSCON->UREG3=SYSCON_UREG3_RST;
    1ba4:	b343      	st.w      	r2, (r3, 0xc)
}
    1ba6:	783c      	jmp      	r15
    1ba8:	2000005c 	.long	0x2000005c
    1bac:	0000ffff 	.long	0x0000ffff
    1bb0:	00ffffff 	.long	0x00ffffff
    1bb4:	d22d0000 	.long	0xd22d0000
    1bb8:	70ff3bff 	.long	0x70ff3bff
    1bbc:	0000070c 	.long	0x0000070c
    1bc0:	000003fe 	.long	0x000003fe

Disassembly of section .text.SYSCON_General_CMD:

00001bc4 <SYSCON_General_CMD>:
{
    1bc4:	14d0      	push      	r15
	if (NewState != DISABLE)
    1bc6:	3840      	cmpnei      	r0, 0
    1bc8:	0c05      	bf      	0x1bd2	// 1bd2 <SYSCON_General_CMD+0xe>
    1bca:	6c07      	mov      	r0, r1
    1bcc:	e3ffff96 	bsr      	0x1af8	// 1af8 <SYSCON_General_CMD.part.0>
}
    1bd0:	1490      	pop      	r15
		SYSCON->GCDR|=ENDIS_X;													//disable SYSCON General Control
    1bd2:	1068      	lrw      	r3, 0x2000005c	// 1bf0 <SYSCON_General_CMD+0x2c>
    1bd4:	9360      	ld.w      	r3, (r3, 0x0)
    1bd6:	9342      	ld.w      	r2, (r3, 0x8)
    1bd8:	6c84      	or      	r2, r1
    1bda:	b342      	st.w      	r2, (r3, 0x8)
		while(SYSCON->GCSR&ENDIS_X);											//check Disable?
    1bdc:	9343      	ld.w      	r2, (r3, 0xc)
    1bde:	6884      	and      	r2, r1
    1be0:	3a40      	cmpnei      	r2, 0
    1be2:	0bfd      	bt      	0x1bdc	// 1bdc <SYSCON_General_CMD+0x18>
		SYSCON->ICR|=ENDIS_X;													//Clear ENDIS_X stable bit
    1be4:	237f      	addi      	r3, 128
    1be6:	9301      	ld.w      	r0, (r3, 0x4)
    1be8:	6c40      	or      	r1, r0
    1bea:	b321      	st.w      	r1, (r3, 0x4)
}
    1bec:	07f2      	br      	0x1bd0	// 1bd0 <SYSCON_General_CMD+0xc>
    1bee:	0000      	bkpt
    1bf0:	2000005c 	.long	0x2000005c

Disassembly of section .text.SystemCLK_HCLKDIV_PCLKDIV_Config:

00001bf4 <SystemCLK_HCLKDIV_PCLKDIV_Config>:
//SystemClk_data_x:EMOSC_24M,EMOSC_16M,EMOSC_12M,EMOSC_8M,EMOSC_4M,EMOSC_36K,
//ISOSC,IMOSC,HFOSC_48M,HFOSC_24M,HFOSC_12M,HFOSC_6M
//ReturnValue:NONE
/*************************************************************/ 
void SystemCLK_HCLKDIV_PCLKDIV_Config(SystemCLK_TypeDef SYSCLK_X , SystemCLK_Div_TypeDef HCLK_DIV_X , PCLK_Div_TypeDef PCLK_DIV_X , SystemClk_data_TypeDef SystemClk_data_x )
{
    1bf4:	14c2      	push      	r4-r5
	if(SystemClk_data_x==HFOSC_48M)
    1bf6:	3b48      	cmpnei      	r3, 8
    1bf8:	0828      	bt      	0x1c48	// 1c48 <SystemCLK_HCLKDIV_PCLKDIV_Config+0x54>
	{
		IFC->CEDR=0X01;						//CLKEN
    1bfa:	109d      	lrw      	r4, 0x20000060	// 1c6c <SystemCLK_HCLKDIV_PCLKDIV_Config+0x78>
    1bfc:	3501      	movi      	r5, 1
    1bfe:	9480      	ld.w      	r4, (r4, 0x0)
    1c00:	b4a1      	st.w      	r5, (r4, 0x4)
		IFC->MR=0X04|(0X00<<16);			//High speed mode
    1c02:	3504      	movi      	r5, 4
    1c04:	b4a5      	st.w      	r5, (r4, 0x14)
	if((SystemClk_data_x==EMOSC_24M)||(SystemClk_data_x==HFOSC_24M))
	{
		IFC->CEDR=0X01;						//CLKEN
		IFC->MR=0X02|(0X00<<16);			//Medium speed mode
	}
	if((SystemClk_data_x==EMOSC_12M)||(SystemClk_data_x==HFOSC_12M)||(SystemClk_data_x==EMOSC_16M))
    1c06:	5b83      	subi      	r4, r3, 1
    1c08:	3c01      	cmphsi      	r4, 2
    1c0a:	0c2b      	bf      	0x1c60	// 1c60 <SystemCLK_HCLKDIV_PCLKDIV_Config+0x6c>
	{
		IFC->CEDR=0X01;						//CLKEN
		IFC->MR=0X01|(0X00<<16);			//Low speed mode
	}
	if((SystemClk_data_x==EMOSC_8M)||(SystemClk_data_x==EMOSC_4M)||(SystemClk_data_x==EMOSC_36K)
		||(SystemClk_data_x==IMOSC)||(SystemClk_data_x==ISOSC)||(SystemClk_data_x==HFOSC_6M))
    1c0c:	5b8b      	subi      	r4, r3, 3
	if((SystemClk_data_x==EMOSC_8M)||(SystemClk_data_x==EMOSC_4M)||(SystemClk_data_x==EMOSC_36K)
    1c0e:	3c04      	cmphsi      	r4, 5
    1c10:	0c03      	bf      	0x1c16	// 1c16 <SystemCLK_HCLKDIV_PCLKDIV_Config+0x22>
		||(SystemClk_data_x==IMOSC)||(SystemClk_data_x==ISOSC)||(SystemClk_data_x==HFOSC_6M))
    1c12:	3b4b      	cmpnei      	r3, 11
    1c14:	0807      	bt      	0x1c22	// 1c22 <SystemCLK_HCLKDIV_PCLKDIV_Config+0x2e>
	{
		IFC->CEDR=0X01;						//CLKEN
    1c16:	1076      	lrw      	r3, 0x20000060	// 1c6c <SystemCLK_HCLKDIV_PCLKDIV_Config+0x78>
    1c18:	3401      	movi      	r4, 1
    1c1a:	9360      	ld.w      	r3, (r3, 0x0)
    1c1c:	b381      	st.w      	r4, (r3, 0x4)
		IFC->MR=0X00|(0X00<<16);			//Low speed mode
    1c1e:	3400      	movi      	r4, 0
    1c20:	b385      	st.w      	r4, (r3, 0x14)
	}
	SYSCON->SCLKCR=SYSCLK_KEY | HCLK_DIV_X| SYSCLK_X;
    1c22:	1094      	lrw      	r4, 0xd22d0000	// 1c70 <SystemCLK_HCLKDIV_PCLKDIV_Config+0x7c>
    1c24:	6c10      	or      	r0, r4
    1c26:	1074      	lrw      	r3, 0x2000005c	// 1c74 <SystemCLK_HCLKDIV_PCLKDIV_Config+0x80>
    1c28:	6c40      	or      	r1, r0
    1c2a:	9360      	ld.w      	r3, (r3, 0x0)
	while (!(SYSCON->CKST & (1<<8))); 											// waiting for sysclk stable
    1c2c:	3080      	movi      	r0, 128
	SYSCON->SCLKCR=SYSCLK_KEY | HCLK_DIV_X| SYSCLK_X;
    1c2e:	b327      	st.w      	r1, (r3, 0x1c)
	while (!(SYSCON->CKST & (1<<8))); 											// waiting for sysclk stable
    1c30:	4001      	lsli      	r0, r0, 1
    1c32:	9324      	ld.w      	r1, (r3, 0x10)
    1c34:	6840      	and      	r1, r0
    1c36:	3940      	cmpnei      	r1, 0
    1c38:	0ffd      	bf      	0x1c32	// 1c32 <SystemCLK_HCLKDIV_PCLKDIV_Config+0x3e>
	SYSCON->PCLKCR=PCLK_KEY|PCLK_DIV_X;											//PCLK DIV 1 2 4 6 8 16		
    1c3a:	1030      	lrw      	r1, 0xc33c0000	// 1c78 <SystemCLK_HCLKDIV_PCLKDIV_Config+0x84>
    1c3c:	6c48      	or      	r1, r2
    1c3e:	b328      	st.w      	r1, (r3, 0x20)
	while(SYSCON->PCLKCR!=PCLK_DIV_X);											//Wait PCLK DIV
    1c40:	9328      	ld.w      	r1, (r3, 0x20)
    1c42:	644a      	cmpne      	r2, r1
    1c44:	0bfe      	bt      	0x1c40	// 1c40 <SystemCLK_HCLKDIV_PCLKDIV_Config+0x4c>
}
    1c46:	1482      	pop      	r4-r5
	if((SystemClk_data_x==EMOSC_24M)||(SystemClk_data_x==HFOSC_24M))
    1c48:	3b40      	cmpnei      	r3, 0
    1c4a:	0c03      	bf      	0x1c50	// 1c50 <SystemCLK_HCLKDIV_PCLKDIV_Config+0x5c>
    1c4c:	3b49      	cmpnei      	r3, 9
    1c4e:	0807      	bt      	0x1c5c	// 1c5c <SystemCLK_HCLKDIV_PCLKDIV_Config+0x68>
		IFC->CEDR=0X01;						//CLKEN
    1c50:	1087      	lrw      	r4, 0x20000060	// 1c6c <SystemCLK_HCLKDIV_PCLKDIV_Config+0x78>
    1c52:	3501      	movi      	r5, 1
    1c54:	9480      	ld.w      	r4, (r4, 0x0)
    1c56:	b4a1      	st.w      	r5, (r4, 0x4)
		IFC->MR=0X02|(0X00<<16);			//Medium speed mode
    1c58:	3502      	movi      	r5, 2
    1c5a:	b4a5      	st.w      	r5, (r4, 0x14)
	if((SystemClk_data_x==EMOSC_12M)||(SystemClk_data_x==HFOSC_12M)||(SystemClk_data_x==EMOSC_16M))
    1c5c:	3b4a      	cmpnei      	r3, 10
    1c5e:	0bd4      	bt      	0x1c06	// 1c06 <SystemCLK_HCLKDIV_PCLKDIV_Config+0x12>
		IFC->CEDR=0X01;						//CLKEN
    1c60:	1083      	lrw      	r4, 0x20000060	// 1c6c <SystemCLK_HCLKDIV_PCLKDIV_Config+0x78>
    1c62:	3501      	movi      	r5, 1
    1c64:	9480      	ld.w      	r4, (r4, 0x0)
    1c66:	b4a1      	st.w      	r5, (r4, 0x4)
		IFC->MR=0X01|(0X00<<16);			//Low speed mode
    1c68:	b4a5      	st.w      	r5, (r4, 0x14)
    1c6a:	07d1      	br      	0x1c0c	// 1c0c <SystemCLK_HCLKDIV_PCLKDIV_Config+0x18>
    1c6c:	20000060 	.long	0x20000060
    1c70:	d22d0000 	.long	0xd22d0000
    1c74:	2000005c 	.long	0x2000005c
    1c78:	c33c0000 	.long	0xc33c0000

Disassembly of section .text.SYSCON_HFOSC_SELECTE:

00001c7c <SYSCON_HFOSC_SELECTE>:
//EntryParameter:HFOSC_SELECTE_X
//HFOSC_SELECTE_X:HFOSC_SELECTE_48M,HFOSC_SELECTE_24M;HFOSC_SELECTE_12M;HFOSC_SELECTE_6M
//ReturnValue:NONE
/*************************************************************/  
void SYSCON_HFOSC_SELECTE(HFOSC_SELECTE_TypeDef HFOSC_SELECTE_X)
{		
    1c7c:	14d1      	push      	r4, r15
    1c7e:	6d03      	mov      	r4, r0
	SYSCON_General_CMD(DISABLE,ENDIS_HFOSC);					//disable HFOSC
    1c80:	3110      	movi      	r1, 16
    1c82:	3000      	movi      	r0, 0
    1c84:	e3ffffa0 	bsr      	0x1bc4	// 1bc4 <SYSCON_General_CMD>
	SYSCON->OPT1 = (SYSCON->OPT1 & 0XFFFFFFCF)|HFOSC_SELECTE_X;
    1c88:	1066      	lrw      	r3, 0x2000005c	// 1ca0 <SYSCON_HFOSC_SELECTE+0x24>
    1c8a:	9360      	ld.w      	r3, (r3, 0x0)
    1c8c:	9319      	ld.w      	r0, (r3, 0x64)
    1c8e:	3884      	bclri      	r0, 4
    1c90:	3885      	bclri      	r0, 5
    1c92:	6c10      	or      	r0, r4
    1c94:	b319      	st.w      	r0, (r3, 0x64)
    1c96:	3010      	movi      	r0, 16
    1c98:	e3ffff30 	bsr      	0x1af8	// 1af8 <SYSCON_General_CMD.part.0>
	SYSCON_General_CMD(ENABLE,ENDIS_HFOSC);						//enable HFOSC
}
    1c9c:	1491      	pop      	r4, r15
    1c9e:	0000      	bkpt
    1ca0:	2000005c 	.long	0x2000005c

Disassembly of section .text.SYSCON_WDT_CMD:

00001ca4 <SYSCON_WDT_CMD>:
//EntryParameter:,NewState
//NewState:ENABLE,DISABLE
//ReturnValue:NONE
/*************************************************************/
void SYSCON_WDT_CMD(FunctionalStatus NewState)
{
    1ca4:	106c      	lrw      	r3, 0x2000005c	// 1cd4 <SYSCON_WDT_CMD+0x30>
	if(NewState != DISABLE)
    1ca6:	3840      	cmpnei      	r0, 0
	{
		SYSCON->IWDEDR=IWDTEDR_KEY|Enable_IWDT;
    1ca8:	9360      	ld.w      	r3, (r3, 0x0)
    1caa:	237f      	addi      	r3, 128
	if(NewState != DISABLE)
    1cac:	0c0a      	bf      	0x1cc0	// 1cc0 <SYSCON_WDT_CMD+0x1c>
		SYSCON->IWDEDR=IWDTEDR_KEY|Enable_IWDT;
    1cae:	104b      	lrw      	r2, 0x78870000	// 1cd8 <SYSCON_WDT_CMD+0x34>
		while(!(SYSCON->IWDCR&Check_IWDT_BUSY));
    1cb0:	3180      	movi      	r1, 128
		SYSCON->IWDEDR=IWDTEDR_KEY|Enable_IWDT;
    1cb2:	b34f      	st.w      	r2, (r3, 0x3c)
		while(!(SYSCON->IWDCR&Check_IWDT_BUSY));
    1cb4:	4125      	lsli      	r1, r1, 5
    1cb6:	934d      	ld.w      	r2, (r3, 0x34)
    1cb8:	6884      	and      	r2, r1
    1cba:	3a40      	cmpnei      	r2, 0
    1cbc:	0ffd      	bf      	0x1cb6	// 1cb6 <SYSCON_WDT_CMD+0x12>
	else
	{
		SYSCON->IWDEDR=IWDTEDR_KEY|Disable_IWDT;
		while(SYSCON->IWDCR&Check_IWDT_BUSY);
	}
}
    1cbe:	783c      	jmp      	r15
		SYSCON->IWDEDR=IWDTEDR_KEY|Disable_IWDT;
    1cc0:	1047      	lrw      	r2, 0x788755aa	// 1cdc <SYSCON_WDT_CMD+0x38>
		while(SYSCON->IWDCR&Check_IWDT_BUSY);
    1cc2:	3180      	movi      	r1, 128
		SYSCON->IWDEDR=IWDTEDR_KEY|Disable_IWDT;
    1cc4:	b34f      	st.w      	r2, (r3, 0x3c)
		while(SYSCON->IWDCR&Check_IWDT_BUSY);
    1cc6:	4125      	lsli      	r1, r1, 5
    1cc8:	934d      	ld.w      	r2, (r3, 0x34)
    1cca:	6884      	and      	r2, r1
    1ccc:	3a40      	cmpnei      	r2, 0
    1cce:	0bfd      	bt      	0x1cc8	// 1cc8 <SYSCON_WDT_CMD+0x24>
    1cd0:	07f7      	br      	0x1cbe	// 1cbe <SYSCON_WDT_CMD+0x1a>
    1cd2:	0000      	bkpt
    1cd4:	2000005c 	.long	0x2000005c
    1cd8:	78870000 	.long	0x78870000
    1cdc:	788755aa 	.long	0x788755aa

Disassembly of section .text.SYSCON_IWDCNT_Reload:

00001ce0 <SYSCON_IWDCNT_Reload>:
//EntryParameter:NONE
//ReturnValue: NONE
/*************************************************************/
void SYSCON_IWDCNT_Reload(void)
{
	SYSCON->IWDCNT=CLR_IWDT;
    1ce0:	1064      	lrw      	r3, 0x2000005c	// 1cf0 <SYSCON_IWDCNT_Reload+0x10>
    1ce2:	32b4      	movi      	r2, 180
    1ce4:	9360      	ld.w      	r3, (r3, 0x0)
    1ce6:	237f      	addi      	r3, 128
    1ce8:	4257      	lsli      	r2, r2, 23
    1cea:	b34e      	st.w      	r2, (r3, 0x38)
}
    1cec:	783c      	jmp      	r15
    1cee:	0000      	bkpt
    1cf0:	2000005c 	.long	0x2000005c

Disassembly of section .text.SYSCON_IWDCNT_Config:

00001cf4 <SYSCON_IWDCNT_Config>:
//IWDT_INTW_DIV_X:IWDT_INTW_DIV_1/2/3/4/4/5/6
//ReturnValue: NONE
/*************************************************************/
void SYSCON_IWDCNT_Config(IWDT_TIME_TypeDef IWDT_TIME_X , IWDT_TIMEDIV_TypeDef IWDT_INTW_DIV_X )
{
	SYSCON->IWDCR=IWDT_KEY|IWDT_TIME_X|IWDT_INTW_DIV_X;
    1cf4:	1044      	lrw      	r2, 0x87780000	// 1d04 <SYSCON_IWDCNT_Config+0x10>
    1cf6:	1065      	lrw      	r3, 0x2000005c	// 1d08 <SYSCON_IWDCNT_Config+0x14>
    1cf8:	6c48      	or      	r1, r2
    1cfa:	9360      	ld.w      	r3, (r3, 0x0)
    1cfc:	6c04      	or      	r0, r1
    1cfe:	237f      	addi      	r3, 128
    1d00:	b30d      	st.w      	r0, (r3, 0x34)
}
    1d02:	783c      	jmp      	r15
    1d04:	87780000 	.long	0x87780000
    1d08:	2000005c 	.long	0x2000005c

Disassembly of section .text.SYSCON_LVD_Config:

00001d0c <SYSCON_LVD_Config>:
//X_LVD_INT:ENABLE_LVD_INT,DISABLE_LVD_INT
//INTDET_POL_X:INTDET_POL_fall,INTDET_POL_X_rise,INTDET_POL_X_riseORfall
//ReturnValue: NONE
/*************************************************************/
void SYSCON_LVD_Config(X_LVDEN_TypeDef X_LVDEN , INTDET_LVL_X_TypeDef INTDET_LVL_X , RSTDET_LVL_X_TypeDef RSTDET_LVL_X , X_LVD_INT_TypeDef X_LVD_INT , INTDET_POL_X_TypeDef INTDET_POL_X)
{
    1d0c:	14c3      	push      	r4-r6
    1d0e:	9883      	ld.w      	r4, (r14, 0xc)
	//SYSCON->LVDCR=LVD_KEY;
	SYSCON->LVDCR=LVD_KEY|X_LVDEN|INTDET_LVL_X|RSTDET_LVL_X|X_LVD_INT|INTDET_POL_X;
    1d10:	10c5      	lrw      	r6, 0xb44b0000	// 1d24 <SYSCON_LVD_Config+0x18>
    1d12:	6d18      	or      	r4, r6
    1d14:	6cd0      	or      	r3, r4
    1d16:	6c8c      	or      	r2, r3
    1d18:	6c48      	or      	r1, r2
    1d1a:	10a4      	lrw      	r5, 0x2000005c	// 1d28 <SYSCON_LVD_Config+0x1c>
    1d1c:	6c04      	or      	r0, r1
    1d1e:	95a0      	ld.w      	r5, (r5, 0x0)
    1d20:	b513      	st.w      	r0, (r5, 0x4c)
}
    1d22:	1483      	pop      	r4-r6
    1d24:	b44b0000 	.long	0xb44b0000
    1d28:	2000005c 	.long	0x2000005c

Disassembly of section .text.LVD_Int_Enable:

00001d2c <LVD_Int_Enable>:
//EntryParameter:NONE
//ReturnValue: NONE
/*************************************************************/
void LVD_Int_Enable(void)
{
	SYSCON->ICR = LVD_INT_ST;				//clear LVD INT status
    1d2c:	1066      	lrw      	r3, 0x2000005c	// 1d44 <LVD_Int_Enable+0x18>
    1d2e:	3180      	movi      	r1, 128
    1d30:	9360      	ld.w      	r3, (r3, 0x0)
    1d32:	3280      	movi      	r2, 128
    1d34:	604c      	addu      	r1, r3
    1d36:	4244      	lsli      	r2, r2, 4
    1d38:	b141      	st.w      	r2, (r1, 0x4)
	SYSCON->IMER  |= LVD_INT_ST;
    1d3a:	935d      	ld.w      	r2, (r3, 0x74)
    1d3c:	3aab      	bseti      	r2, 11
    1d3e:	b35d      	st.w      	r2, (r3, 0x74)
}
    1d40:	783c      	jmp      	r15
    1d42:	0000      	bkpt
    1d44:	2000005c 	.long	0x2000005c

Disassembly of section .text.IWDT_Int_Enable:

00001d48 <IWDT_Int_Enable>:
//EntryParameter:NONE
//ReturnValue: NONE
/*************************************************************/
void IWDT_Int_Enable(void)
{
	SYSCON->ICR = IWDT_INT_ST;				//clear LVD INT status
    1d48:	1066      	lrw      	r3, 0x2000005c	// 1d60 <IWDT_Int_Enable+0x18>
    1d4a:	3180      	movi      	r1, 128
    1d4c:	9360      	ld.w      	r3, (r3, 0x0)
    1d4e:	3280      	movi      	r2, 128
    1d50:	604c      	addu      	r1, r3
    1d52:	4241      	lsli      	r2, r2, 1
    1d54:	b141      	st.w      	r2, (r1, 0x4)
	SYSCON->IMER  |= IWDT_INT_ST;
    1d56:	935d      	ld.w      	r2, (r3, 0x74)
    1d58:	3aa8      	bseti      	r2, 8
    1d5a:	b35d      	st.w      	r2, (r3, 0x74)
}
    1d5c:	783c      	jmp      	r15
    1d5e:	0000      	bkpt
    1d60:	2000005c 	.long	0x2000005c

Disassembly of section .text.EXTI_trigger_CMD:

00001d64 <EXTI_trigger_CMD>:
//EXI_tringer_mode:_EXIRT,_EXIFT
//ReturnValue: LVD detection flag
/*************************************************************/
void EXTI_trigger_CMD(FunctionalStatus NewState , SYSCON_EXIPIN_TypeDef  EXIPIN , EXI_tringer_mode_TypeDef EXI_tringer_mode)
{
	switch(EXI_tringer_mode)
    1d64:	3a40      	cmpnei      	r2, 0
    1d66:	0c04      	bf      	0x1d6e	// 1d6e <EXTI_trigger_CMD+0xa>
    1d68:	3a41      	cmpnei      	r2, 1
    1d6a:	0c0e      	bf      	0x1d86	// 1d86 <EXTI_trigger_CMD+0x22>
		{
			SYSCON->EXIFT &=~EXIPIN;	
		}
		break;
	}	
}
    1d6c:	783c      	jmp      	r15
    1d6e:	106d      	lrw      	r3, 0x2000005c	// 1da0 <EXTI_trigger_CMD+0x3c>
		if(NewState != DISABLE)
    1d70:	3840      	cmpnei      	r0, 0
			SYSCON->EXIRT |=EXIPIN;
    1d72:	9360      	ld.w      	r3, (r3, 0x0)
    1d74:	237f      	addi      	r3, 128
    1d76:	9345      	ld.w      	r2, (r3, 0x14)
		if(NewState != DISABLE)
    1d78:	0c04      	bf      	0x1d80	// 1d80 <EXTI_trigger_CMD+0x1c>
			SYSCON->EXIRT |=EXIPIN;
    1d7a:	6c48      	or      	r1, r2
    1d7c:	b325      	st.w      	r1, (r3, 0x14)
    1d7e:	07f7      	br      	0x1d6c	// 1d6c <EXTI_trigger_CMD+0x8>
			SYSCON->EXIRT &=~EXIPIN;	
    1d80:	6885      	andn      	r2, r1
    1d82:	b345      	st.w      	r2, (r3, 0x14)
    1d84:	07f4      	br      	0x1d6c	// 1d6c <EXTI_trigger_CMD+0x8>
    1d86:	1067      	lrw      	r3, 0x2000005c	// 1da0 <EXTI_trigger_CMD+0x3c>
		if(NewState != DISABLE)
    1d88:	3840      	cmpnei      	r0, 0
			SYSCON->EXIFT |=EXIPIN;
    1d8a:	9360      	ld.w      	r3, (r3, 0x0)
    1d8c:	237f      	addi      	r3, 128
    1d8e:	9346      	ld.w      	r2, (r3, 0x18)
		if(NewState != DISABLE)
    1d90:	0c04      	bf      	0x1d98	// 1d98 <EXTI_trigger_CMD+0x34>
			SYSCON->EXIFT |=EXIPIN;
    1d92:	6c48      	or      	r1, r2
    1d94:	b326      	st.w      	r1, (r3, 0x18)
    1d96:	07eb      	br      	0x1d6c	// 1d6c <EXTI_trigger_CMD+0x8>
			SYSCON->EXIFT &=~EXIPIN;	
    1d98:	6885      	andn      	r2, r1
    1d9a:	b346      	st.w      	r2, (r3, 0x18)
}
    1d9c:	07e8      	br      	0x1d6c	// 1d6c <EXTI_trigger_CMD+0x8>
    1d9e:	0000      	bkpt
    1da0:	2000005c 	.long	0x2000005c

Disassembly of section .text.SYSCON_Int_Enable:

00001da4 <SYSCON_Int_Enable>:
//EntryParameter:NONE
//ReturnValue:NONE
/*************************************************************/
void SYSCON_Int_Enable(void)
{
    INTC_ISER_WRITE(SYSCON_INT);    
    1da4:	3202      	movi      	r2, 2
    1da6:	1062      	lrw      	r3, 0xe000e100	// 1dac <SYSCON_Int_Enable+0x8>
    1da8:	b340      	st.w      	r2, (r3, 0x0)
}
    1daa:	783c      	jmp      	r15
    1dac:	e000e100 	.long	0xe000e100

Disassembly of section .text.GPIO_Init:

00001db0 <GPIO_Init>:
//byte:Lowbyte(PIN_0~7),Highbyte(PIN_8~15)
//Dir:0:output 1:input
//ReturnValue:NONE
/*************************************************************/  
void GPIO_Init(CSP_GPIO_T *GPIOx,uint8_t PinNum,GPIO_Dir_TypeDef Dir)
{
    1db0:	14d1      	push      	r4, r15
    uint32_t data_temp;
    uint8_t GPIO_Pin;
    if(PinNum<8)
    1db2:	3907      	cmphsi      	r1, 8
{
    1db4:	6d03      	mov      	r4, r0
    if(PinNum<8)
    1db6:	0830      	bt      	0x1e16	// 1e16 <GPIO_Init+0x66>
    {
    switch (PinNum)
    1db8:	5903      	subi      	r0, r1, 1
    1dba:	3806      	cmphsi      	r0, 7
    1dbc:	0827      	bt      	0x1e0a	// 1e0a <GPIO_Init+0x5a>
    1dbe:	e3fff79f 	bsr      	0xcfc	// cfc <___gnu_csky_case_uqi>
    1dc2:	1004      	.short	0x1004
    1dc4:	1d1a1613 	.long	0x1d1a1613
    1dc8:	0021      	.short	0x0021
    {
        case 0:data_temp=0xfffffff0;GPIO_Pin=0;break;
        case 1:data_temp=0xffffff0f;GPIO_Pin=4;break;
    1dca:	3300      	movi      	r3, 0
    1dcc:	3104      	movi      	r1, 4
    1dce:	2bf0      	subi      	r3, 241
        case 4:data_temp=0xfff0ffff;GPIO_Pin=16;break;
        case 5:data_temp=0xff0fffff;GPIO_Pin=20;break;
        case 6:data_temp=0xf0ffffff;GPIO_Pin=24;break;
        case 7:data_temp=0x0fffffff;GPIO_Pin=28;break;
    }
        if (Dir)
    1dd0:	3a40      	cmpnei      	r2, 0
        {
          (GPIOx)->CONLR =((GPIOx)->CONLR & data_temp) | 1<<GPIO_Pin;
    1dd2:	9440      	ld.w      	r2, (r4, 0x0)
    1dd4:	68c8      	and      	r3, r2
        if (Dir)
    1dd6:	0c1e      	bf      	0x1e12	// 1e12 <GPIO_Init+0x62>
          (GPIOx)->CONLR =((GPIOx)->CONLR & data_temp) | 1<<GPIO_Pin;
    1dd8:	3201      	movi      	r2, 1
        }
        else
        {
         (GPIOx)->CONLR = ((GPIOx)->CONLR & data_temp) | 2<<GPIO_Pin; 
    1dda:	7084      	lsl      	r2, r1
    1ddc:	6cc8      	or      	r3, r2
    1dde:	b460      	st.w      	r3, (r4, 0x0)
        else
        {
         (GPIOx)->CONHR = ((GPIOx)->CONHR & data_temp) | 2<<GPIO_Pin;    
        }
    }
}
    1de0:	1491      	pop      	r4, r15
        case 2:data_temp=0xfffff0ff;GPIO_Pin=8;break;
    1de2:	3108      	movi      	r1, 8
    1de4:	1166      	lrw      	r3, 0xfffff0ff	// 1e7c <GPIO_Init+0xcc>
    1de6:	07f5      	br      	0x1dd0	// 1dd0 <GPIO_Init+0x20>
        case 3:data_temp=0xffff0fff;GPIO_Pin=12;break;
    1de8:	310c      	movi      	r1, 12
    1dea:	1166      	lrw      	r3, 0xffff0fff	// 1e80 <GPIO_Init+0xd0>
    1dec:	07f2      	br      	0x1dd0	// 1dd0 <GPIO_Init+0x20>
        case 4:data_temp=0xfff0ffff;GPIO_Pin=16;break;
    1dee:	3110      	movi      	r1, 16
    1df0:	1165      	lrw      	r3, 0xfff10000	// 1e84 <GPIO_Init+0xd4>
        case 6:data_temp=0xf0ffffff;GPIO_Pin=24;break;
    1df2:	2b00      	subi      	r3, 1
    1df4:	07ee      	br      	0x1dd0	// 1dd0 <GPIO_Init+0x20>
        case 5:data_temp=0xff0fffff;GPIO_Pin=20;break;
    1df6:	3114      	movi      	r1, 20
    1df8:	1164      	lrw      	r3, 0xff100000	// 1e88 <GPIO_Init+0xd8>
    1dfa:	07fc      	br      	0x1df2	// 1df2 <GPIO_Init+0x42>
        case 6:data_temp=0xf0ffffff;GPIO_Pin=24;break;
    1dfc:	33f1      	movi      	r3, 241
    1dfe:	3118      	movi      	r1, 24
    1e00:	4378      	lsli      	r3, r3, 24
    1e02:	07f8      	br      	0x1df2	// 1df2 <GPIO_Init+0x42>
        case 7:data_temp=0x0fffffff;GPIO_Pin=28;break;
    1e04:	311c      	movi      	r1, 28
    1e06:	1162      	lrw      	r3, 0xfffffff	// 1e8c <GPIO_Init+0xdc>
    1e08:	07e4      	br      	0x1dd0	// 1dd0 <GPIO_Init+0x20>
        case 0:data_temp=0xfffffff0;GPIO_Pin=0;break;
    1e0a:	3300      	movi      	r3, 0
    1e0c:	3100      	movi      	r1, 0
    1e0e:	2b0f      	subi      	r3, 16
    1e10:	07e0      	br      	0x1dd0	// 1dd0 <GPIO_Init+0x20>
         (GPIOx)->CONLR = ((GPIOx)->CONLR & data_temp) | 2<<GPIO_Pin; 
    1e12:	3202      	movi      	r2, 2
    1e14:	07e3      	br      	0x1dda	// 1dda <GPIO_Init+0x2a>
    else if (PinNum<16)
    1e16:	390f      	cmphsi      	r1, 16
    1e18:	0be4      	bt      	0x1de0	// 1de0 <GPIO_Init+0x30>
        switch (PinNum)
    1e1a:	2908      	subi      	r1, 9
    1e1c:	3906      	cmphsi      	r1, 7
    1e1e:	6c07      	mov      	r0, r1
    1e20:	0827      	bt      	0x1e6e	// 1e6e <GPIO_Init+0xbe>
    1e22:	e3fff76d 	bsr      	0xcfc	// cfc <___gnu_csky_case_uqi>
    1e26:	1004      	.short	0x1004
    1e28:	1d1a1613 	.long	0x1d1a1613
    1e2c:	0021      	.short	0x0021
        case 9:data_temp=0xffffff0f;GPIO_Pin=4;break;
    1e2e:	3300      	movi      	r3, 0
    1e30:	3104      	movi      	r1, 4
    1e32:	2bf0      	subi      	r3, 241
      if (Dir)
    1e34:	3a40      	cmpnei      	r2, 0
        (GPIOx)->CONHR = ((GPIOx)->CONHR & data_temp) | 1<<GPIO_Pin;  
    1e36:	9441      	ld.w      	r2, (r4, 0x4)
    1e38:	68c8      	and      	r3, r2
      if (Dir)
    1e3a:	0c1e      	bf      	0x1e76	// 1e76 <GPIO_Init+0xc6>
        (GPIOx)->CONHR = ((GPIOx)->CONHR & data_temp) | 1<<GPIO_Pin;  
    1e3c:	3201      	movi      	r2, 1
         (GPIOx)->CONHR = ((GPIOx)->CONHR & data_temp) | 2<<GPIO_Pin;    
    1e3e:	7084      	lsl      	r2, r1
    1e40:	6cc8      	or      	r3, r2
    1e42:	b461      	st.w      	r3, (r4, 0x4)
}
    1e44:	07ce      	br      	0x1de0	// 1de0 <GPIO_Init+0x30>
        case 10:data_temp=0xfffff0ff;GPIO_Pin=8;break;
    1e46:	3108      	movi      	r1, 8
    1e48:	106d      	lrw      	r3, 0xfffff0ff	// 1e7c <GPIO_Init+0xcc>
    1e4a:	07f5      	br      	0x1e34	// 1e34 <GPIO_Init+0x84>
        case 11:data_temp=0xffff0fff;GPIO_Pin=12;break;
    1e4c:	310c      	movi      	r1, 12
    1e4e:	106d      	lrw      	r3, 0xffff0fff	// 1e80 <GPIO_Init+0xd0>
    1e50:	07f2      	br      	0x1e34	// 1e34 <GPIO_Init+0x84>
        case 12:data_temp=0xfff0ffff;GPIO_Pin=16;break;
    1e52:	3110      	movi      	r1, 16
    1e54:	106c      	lrw      	r3, 0xfff10000	// 1e84 <GPIO_Init+0xd4>
        case 14:data_temp=0xf0ffffff;GPIO_Pin=24;break;
    1e56:	2b00      	subi      	r3, 1
    1e58:	07ee      	br      	0x1e34	// 1e34 <GPIO_Init+0x84>
        case 13:data_temp=0xff0fffff;GPIO_Pin=20;break;
    1e5a:	3114      	movi      	r1, 20
    1e5c:	106b      	lrw      	r3, 0xff100000	// 1e88 <GPIO_Init+0xd8>
    1e5e:	07fc      	br      	0x1e56	// 1e56 <GPIO_Init+0xa6>
        case 14:data_temp=0xf0ffffff;GPIO_Pin=24;break;
    1e60:	33f1      	movi      	r3, 241
    1e62:	3118      	movi      	r1, 24
    1e64:	4378      	lsli      	r3, r3, 24
    1e66:	07f8      	br      	0x1e56	// 1e56 <GPIO_Init+0xa6>
        case 15:data_temp=0x0fffffff;GPIO_Pin=28;break;
    1e68:	311c      	movi      	r1, 28
    1e6a:	1069      	lrw      	r3, 0xfffffff	// 1e8c <GPIO_Init+0xdc>
    1e6c:	07e4      	br      	0x1e34	// 1e34 <GPIO_Init+0x84>
        case 8:data_temp=0xfffffff0;GPIO_Pin=0;break;
    1e6e:	3300      	movi      	r3, 0
    1e70:	3100      	movi      	r1, 0
    1e72:	2b0f      	subi      	r3, 16
    1e74:	07e0      	br      	0x1e34	// 1e34 <GPIO_Init+0x84>
         (GPIOx)->CONHR = ((GPIOx)->CONHR & data_temp) | 2<<GPIO_Pin;    
    1e76:	3202      	movi      	r2, 2
    1e78:	07e3      	br      	0x1e3e	// 1e3e <GPIO_Init+0x8e>
    1e7a:	0000      	bkpt
    1e7c:	fffff0ff 	.long	0xfffff0ff
    1e80:	ffff0fff 	.long	0xffff0fff
    1e84:	fff10000 	.long	0xfff10000
    1e88:	ff100000 	.long	0xff100000
    1e8c:	0fffffff 	.long	0x0fffffff

Disassembly of section .text.GPIO_Write_High:

00001e90 <GPIO_Write_High>:
//bit:0~15
//ReturnValue:VALUE
/*************************************************************/
void GPIO_Write_High(CSP_GPIO_T *GPIOx,uint8_t bit)
{
        (GPIOx)->SODR = (1ul<<bit);
    1e90:	3301      	movi      	r3, 1
    1e92:	70c4      	lsl      	r3, r1
    1e94:	b063      	st.w      	r3, (r0, 0xc)
}
    1e96:	783c      	jmp      	r15

Disassembly of section .text.GPIO_Write_Low:

00001e98 <GPIO_Write_Low>:
void GPIO_Write_Low(CSP_GPIO_T *GPIOx,uint8_t bit)
{
        (GPIOx)->CODR = (1ul<<bit);
    1e98:	3301      	movi      	r3, 1
    1e9a:	70c4      	lsl      	r3, r1
    1e9c:	b064      	st.w      	r3, (r0, 0x10)
}
    1e9e:	783c      	jmp      	r15

Disassembly of section .text.WWDT_CONFIG:

00001ea0 <WWDT_CONFIG>:
//WWDT CONFIG
//EntryParameter:NONE
//ReturnValue:NONE
/*************************************************************/ 
void WWDT_CONFIG(WWDT_PSCDIV_TypeDef PSCDIVX,U8_T WND_DATA,WWDT_DBGEN_TypeDef DBGENX)
{
    1ea0:	14c1      	push      	r4
	WWDT->CFGR =WND_DATA;
    1ea2:	1065      	lrw      	r3, 0x20000010	// 1eb4 <WWDT_CONFIG+0x14>
    1ea4:	9380      	ld.w      	r4, (r3, 0x0)
    1ea6:	b421      	st.w      	r1, (r4, 0x4)
	WWDT->CFGR |= PSCDIVX |DBGENX;
    1ea8:	9461      	ld.w      	r3, (r4, 0x4)
    1eaa:	6c8c      	or      	r2, r3
    1eac:	6c08      	or      	r0, r2
    1eae:	b401      	st.w      	r0, (r4, 0x4)
}
    1eb0:	1481      	pop      	r4
    1eb2:	0000      	bkpt
    1eb4:	20000010 	.long	0x20000010

Disassembly of section .text.WWDT_CNT_Load:

00001eb8 <WWDT_CNT_Load>:
//EntryParameter:NONE
//ReturnValue:NONE
/*************************************************************/ 
void WWDT_CNT_Load(U8_T cnt_data)
{
	WWDT->CR  |= cnt_data;						//SET
    1eb8:	1063      	lrw      	r3, 0x20000010	// 1ec4 <WWDT_CNT_Load+0xc>
    1eba:	9360      	ld.w      	r3, (r3, 0x0)
    1ebc:	9340      	ld.w      	r2, (r3, 0x0)
    1ebe:	6c08      	or      	r0, r2
    1ec0:	b300      	st.w      	r0, (r3, 0x0)
}
    1ec2:	783c      	jmp      	r15
    1ec4:	20000010 	.long	0x20000010

Disassembly of section .text.WWDT_Int_Config:

00001ec8 <WWDT_Int_Config>:
//EntryParameter:NONE
//ReturnValue: NONE
/*************************************************************/
void WWDT_Int_Config(FunctionalStatus NewState)
{
	if (NewState != DISABLE)
    1ec8:	3840      	cmpnei      	r0, 0
    1eca:	106a      	lrw      	r3, 0x20000010	// 1ef0 <WWDT_Int_Config+0x28>
    1ecc:	0c0b      	bf      	0x1ee2	// 1ee2 <WWDT_Int_Config+0x1a>
	{
		WWDT->ICR = WWDT_EVI;				
    1ece:	9360      	ld.w      	r3, (r3, 0x0)
    1ed0:	3101      	movi      	r1, 1
    1ed2:	b325      	st.w      	r1, (r3, 0x14)
		WWDT->IMCR  |= WWDT_EVI;
    1ed4:	9344      	ld.w      	r2, (r3, 0x10)
    1ed6:	6c84      	or      	r2, r1
    1ed8:	b344      	st.w      	r2, (r3, 0x10)
		INTC_ISER_WRITE(WWDT_INT);  
    1eda:	3240      	movi      	r2, 64
    1edc:	1066      	lrw      	r3, 0xe000e100	// 1ef4 <WWDT_Int_Config+0x2c>
	}
	else
	{
		WWDT->IMCR  &= ~WWDT_EVI;					//CLR
		INTC_ICER_WRITE(WWDT_INT);  
    1ede:	b340      	st.w      	r2, (r3, 0x0)
	}
    1ee0:	783c      	jmp      	r15
		WWDT->IMCR  &= ~WWDT_EVI;					//CLR
    1ee2:	9340      	ld.w      	r2, (r3, 0x0)
    1ee4:	9264      	ld.w      	r3, (r2, 0x10)
    1ee6:	3b80      	bclri      	r3, 0
    1ee8:	b264      	st.w      	r3, (r2, 0x10)
		INTC_ICER_WRITE(WWDT_INT);  
    1eea:	3240      	movi      	r2, 64
    1eec:	1063      	lrw      	r3, 0xe000e180	// 1ef8 <WWDT_Int_Config+0x30>
    1eee:	07f8      	br      	0x1ede	// 1ede <WWDT_Int_Config+0x16>
    1ef0:	20000010 	.long	0x20000010
    1ef4:	e000e100 	.long	0xe000e100
    1ef8:	e000e180 	.long	0xe000e180

Disassembly of section .text.BT_DeInit:

00001efc <BT_DeInit>:
//EntryParameter:NONE
//ReturnValue:NONE
/*************************************************************/    
void BT_DeInit(CSP_BT_T *BTx)
{
	BTx->RSSR=BT_RESET_VALUE;
    1efc:	3300      	movi      	r3, 0
    1efe:	b060      	st.w      	r3, (r0, 0x0)
	BTx->CR=BT_RESET_VALUE;
    1f00:	b061      	st.w      	r3, (r0, 0x4)
	BTx->PSCR=BT_RESET_VALUE;
    1f02:	b062      	st.w      	r3, (r0, 0x8)
	BTx->PRDR=BT_RESET_VALUE;
    1f04:	b063      	st.w      	r3, (r0, 0xc)
	BTx->CMP=BT_RESET_VALUE;
    1f06:	b064      	st.w      	r3, (r0, 0x10)
	BTx->CNT=BT_RESET_VALUE;
    1f08:	b065      	st.w      	r3, (r0, 0x14)
	BTx->EVTRG=BT_RESET_VALUE;
    1f0a:	b066      	st.w      	r3, (r0, 0x18)
	BTx->EVSWF=BT_RESET_VALUE;
    1f0c:	b069      	st.w      	r3, (r0, 0x24)
	BTx->RISR=BT_RESET_VALUE;
    1f0e:	b06a      	st.w      	r3, (r0, 0x28)
	BTx->IMCR=BT_RESET_VALUE;
    1f10:	b06b      	st.w      	r3, (r0, 0x2c)
	BTx->MISR=BT_RESET_VALUE;
    1f12:	b06c      	st.w      	r3, (r0, 0x30)
	BTx->ICR=BT_RESET_VALUE;
    1f14:	b06d      	st.w      	r3, (r0, 0x34)
}
    1f16:	783c      	jmp      	r15

Disassembly of section .text.BT_IO_Init:

00001f18 <BT_IO_Init>:
//EntryParameter:LPT_OUT_PA09,LPT_OUT_PB01,LPT_IN_PA10,
//ReturnValue:NONE
/*************************************************************/
void BT_IO_Init(BT_Pin_TypeDef BT_IONAME)
{
	if(BT_IONAME==BT0_PA00)										
    1f18:	3840      	cmpnei      	r0, 0
    1f1a:	080a      	bt      	0x1f2e	// 1f2e <BT_IO_Init+0x16>
	{
		GPIOA0->CONLR=(GPIOA0->CONLR & 0XFFFFFFF0)|0x00000006;  //BT0 PA0.0
    1f1c:	1270      	lrw      	r3, 0x2000004c	// 205c <BT_IO_Init+0x144>
    1f1e:	310f      	movi      	r1, 15
    1f20:	9340      	ld.w      	r2, (r3, 0x0)
    1f22:	9260      	ld.w      	r3, (r2, 0x0)
    1f24:	68c5      	andn      	r3, r1
    1f26:	3ba1      	bseti      	r3, 1
    1f28:	3ba2      	bseti      	r3, 2
	{
		GPIOA0->CONHR=(GPIOA0->CONHR & 0XF0FFFFFF)|0x05000000;  //BT1 PA0.14
	}
	if(BT_IONAME==BT1_PB00)										
	{
		GPIOB0->CONLR=(GPIOB0->CONLR & 0XFFFFFFF0)|0x00000008;  //BT1 PB0.0
    1f2a:	b260      	st.w      	r3, (r2, 0x0)
    1f2c:	044e      	br      	0x1fc8	// 1fc8 <BT_IO_Init+0xb0>
	if(BT_IONAME==BT0_PA02)										
    1f2e:	3841      	cmpnei      	r0, 1
    1f30:	080b      	bt      	0x1f46	// 1f46 <BT_IO_Init+0x2e>
		GPIOA0->CONLR=(GPIOA0->CONLR & 0XFFFFF0FF)|0x00000600;  //BT0 PA0.2
    1f32:	126b      	lrw      	r3, 0x2000004c	// 205c <BT_IO_Init+0x144>
    1f34:	32f0      	movi      	r2, 240
    1f36:	9320      	ld.w      	r1, (r3, 0x0)
    1f38:	9160      	ld.w      	r3, (r1, 0x0)
    1f3a:	4244      	lsli      	r2, r2, 4
    1f3c:	68c9      	andn      	r3, r2
    1f3e:	3ba9      	bseti      	r3, 9
    1f40:	3baa      	bseti      	r3, 10
	}
	if(BT_IONAME==BT1_PB04)										
	{
		GPIOB0->CONLR=(GPIOB0->CONLR & 0XFFF0FFFF)|0x00070000;  //BT1 PB0.4
    1f42:	b160      	st.w      	r3, (r1, 0x0)
	}
}
    1f44:	0442      	br      	0x1fc8	// 1fc8 <BT_IO_Init+0xb0>
	if(BT_IONAME==BT0_PA05)										
    1f46:	3842      	cmpnei      	r0, 2
    1f48:	080a      	bt      	0x1f5c	// 1f5c <BT_IO_Init+0x44>
		GPIOA0->CONLR=(GPIOA0->CONLR & 0XFF0FFFFF)|0x00500000;  //BT0 PA0.5
    1f4a:	1265      	lrw      	r3, 0x2000004c	// 205c <BT_IO_Init+0x144>
    1f4c:	32f0      	movi      	r2, 240
    1f4e:	9320      	ld.w      	r1, (r3, 0x0)
    1f50:	9160      	ld.w      	r3, (r1, 0x0)
    1f52:	4250      	lsli      	r2, r2, 16
    1f54:	68c9      	andn      	r3, r2
    1f56:	3bb4      	bseti      	r3, 20
    1f58:	3bb6      	bseti      	r3, 22
    1f5a:	07f4      	br      	0x1f42	// 1f42 <BT_IO_Init+0x2a>
	if(BT_IONAME==BT0_PB02)										
    1f5c:	3843      	cmpnei      	r0, 3
    1f5e:	080a      	bt      	0x1f72	// 1f72 <BT_IO_Init+0x5a>
		GPIOB0->CONLR=(GPIOB0->CONLR & 0XFFFFF0FF)|0x00000500;  //BT0 PB0.2
    1f60:	1260      	lrw      	r3, 0x20000048	// 2060 <BT_IO_Init+0x148>
    1f62:	32f0      	movi      	r2, 240
    1f64:	9320      	ld.w      	r1, (r3, 0x0)
    1f66:	9160      	ld.w      	r3, (r1, 0x0)
    1f68:	4244      	lsli      	r2, r2, 4
    1f6a:	68c9      	andn      	r3, r2
    1f6c:	3ba8      	bseti      	r3, 8
    1f6e:	3baa      	bseti      	r3, 10
    1f70:	07e9      	br      	0x1f42	// 1f42 <BT_IO_Init+0x2a>
	if(BT_IONAME==BT0_PB05)										
    1f72:	3844      	cmpnei      	r0, 4
    1f74:	080b      	bt      	0x1f8a	// 1f8a <BT_IO_Init+0x72>
		GPIOB0->CONLR=(GPIOB0->CONLR & 0XFF0FFFFF)|0x00700000;  //BT0 PB0.5
    1f76:	117b      	lrw      	r3, 0x20000048	// 2060 <BT_IO_Init+0x148>
    1f78:	32f0      	movi      	r2, 240
    1f7a:	9320      	ld.w      	r1, (r3, 0x0)
    1f7c:	4250      	lsli      	r2, r2, 16
    1f7e:	9160      	ld.w      	r3, (r1, 0x0)
    1f80:	68c9      	andn      	r3, r2
    1f82:	32e0      	movi      	r2, 224
    1f84:	424f      	lsli      	r2, r2, 15
		GPIOB0->CONLR=(GPIOB0->CONLR & 0XFFF0FFFF)|0x00070000;  //BT1 PB0.4
    1f86:	6cc8      	or      	r3, r2
    1f88:	07dd      	br      	0x1f42	// 1f42 <BT_IO_Init+0x2a>
	if(BT_IONAME==BT0_PA11)										
    1f8a:	3845      	cmpnei      	r0, 5
    1f8c:	080a      	bt      	0x1fa0	// 1fa0 <BT_IO_Init+0x88>
		GPIOA0->CONHR=(GPIOA0->CONHR & 0XFFFF0FFF)|0x00008000;  //BT0 PA0.11
    1f8e:	1174      	lrw      	r3, 0x2000004c	// 205c <BT_IO_Init+0x144>
    1f90:	32f0      	movi      	r2, 240
    1f92:	9320      	ld.w      	r1, (r3, 0x0)
    1f94:	9161      	ld.w      	r3, (r1, 0x4)
    1f96:	4248      	lsli      	r2, r2, 8
    1f98:	68c9      	andn      	r3, r2
    1f9a:	3baf      	bseti      	r3, 15
		GPIOA0->CONHR=(GPIOA0->CONHR & 0XF0FFFFFF)|0x05000000;  //BT1 PA0.14
    1f9c:	b161      	st.w      	r3, (r1, 0x4)
    1f9e:	0415      	br      	0x1fc8	// 1fc8 <BT_IO_Init+0xb0>
	if(BT_IONAME==BT0_PA13)										
    1fa0:	3846      	cmpnei      	r0, 6
    1fa2:	0809      	bt      	0x1fb4	// 1fb4 <BT_IO_Init+0x9c>
		GPIOA0->CONHR=(GPIOA0->CONHR & 0XFF0FFFFF)|0x00800000;  //BT0 PA0.13
    1fa4:	116e      	lrw      	r3, 0x2000004c	// 205c <BT_IO_Init+0x144>
    1fa6:	32f0      	movi      	r2, 240
    1fa8:	9320      	ld.w      	r1, (r3, 0x0)
    1faa:	9161      	ld.w      	r3, (r1, 0x4)
    1fac:	4250      	lsli      	r2, r2, 16
    1fae:	68c9      	andn      	r3, r2
    1fb0:	3bb7      	bseti      	r3, 23
    1fb2:	07f5      	br      	0x1f9c	// 1f9c <BT_IO_Init+0x84>
	if(BT_IONAME==BT0_PA15)										
    1fb4:	3847      	cmpnei      	r0, 7
    1fb6:	080a      	bt      	0x1fca	// 1fca <BT_IO_Init+0xb2>
		GPIOA0->CONHR=(GPIOA0->CONHR & 0X0FFFFFFF)|0x50000000;  //BT0 PA0.15
    1fb8:	1169      	lrw      	r3, 0x2000004c	// 205c <BT_IO_Init+0x144>
    1fba:	9340      	ld.w      	r2, (r3, 0x0)
    1fbc:	9261      	ld.w      	r3, (r2, 0x4)
    1fbe:	4364      	lsli      	r3, r3, 4
    1fc0:	4b64      	lsri      	r3, r3, 4
    1fc2:	3bbc      	bseti      	r3, 28
    1fc4:	3bbe      	bseti      	r3, 30
		GPIOA0->CONHR=(GPIOA0->CONHR & 0XFFFFFFF0)|0x00000006;  //BT1 PA0.8
    1fc6:	b261      	st.w      	r3, (r2, 0x4)
}
    1fc8:	783c      	jmp      	r15
	if(BT_IONAME==BT1_PA01)										
    1fca:	3848      	cmpnei      	r0, 8
    1fcc:	0809      	bt      	0x1fde	// 1fde <BT_IO_Init+0xc6>
		GPIOA0->CONLR=(GPIOA0->CONLR & 0XFFFFFF0F)|0x00000060;  //BT1 PA0.1
    1fce:	1164      	lrw      	r3, 0x2000004c	// 205c <BT_IO_Init+0x144>
    1fd0:	31f0      	movi      	r1, 240
    1fd2:	9340      	ld.w      	r2, (r3, 0x0)
    1fd4:	9260      	ld.w      	r3, (r2, 0x0)
    1fd6:	68c5      	andn      	r3, r1
    1fd8:	3ba5      	bseti      	r3, 5
    1fda:	3ba6      	bseti      	r3, 6
    1fdc:	07a7      	br      	0x1f2a	// 1f2a <BT_IO_Init+0x12>
	if(BT_IONAME==BT1_PA06)										
    1fde:	3849      	cmpnei      	r0, 9
    1fe0:	0809      	bt      	0x1ff2	// 1ff2 <BT_IO_Init+0xda>
		GPIOA0->CONLR=(GPIOA0->CONLR & 0XF0FFFFFF)|0x04000000;  //BT1 PA0.6
    1fe2:	107f      	lrw      	r3, 0x2000004c	// 205c <BT_IO_Init+0x144>
    1fe4:	32f0      	movi      	r2, 240
    1fe6:	9320      	ld.w      	r1, (r3, 0x0)
    1fe8:	9160      	ld.w      	r3, (r1, 0x0)
    1fea:	4254      	lsli      	r2, r2, 20
    1fec:	68c9      	andn      	r3, r2
    1fee:	3bba      	bseti      	r3, 26
    1ff0:	07a9      	br      	0x1f42	// 1f42 <BT_IO_Init+0x2a>
	if(BT_IONAME==BT1_PA08)										
    1ff2:	384a      	cmpnei      	r0, 10
    1ff4:	0809      	bt      	0x2006	// 2006 <BT_IO_Init+0xee>
		GPIOA0->CONHR=(GPIOA0->CONHR & 0XFFFFFFF0)|0x00000006;  //BT1 PA0.8
    1ff6:	107a      	lrw      	r3, 0x2000004c	// 205c <BT_IO_Init+0x144>
    1ff8:	310f      	movi      	r1, 15
    1ffa:	9340      	ld.w      	r2, (r3, 0x0)
    1ffc:	9261      	ld.w      	r3, (r2, 0x4)
    1ffe:	68c5      	andn      	r3, r1
    2000:	3ba1      	bseti      	r3, 1
    2002:	3ba2      	bseti      	r3, 2
    2004:	07e1      	br      	0x1fc6	// 1fc6 <BT_IO_Init+0xae>
	if(BT_IONAME==BT1_PA12)										
    2006:	384b      	cmpnei      	r0, 11
    2008:	080a      	bt      	0x201c	// 201c <BT_IO_Init+0x104>
		GPIOA0->CONHR=(GPIOA0->CONHR & 0XFFF0FFFF)|0x00060000;  //BT1 PA0.12
    200a:	1075      	lrw      	r3, 0x2000004c	// 205c <BT_IO_Init+0x144>
    200c:	32f0      	movi      	r2, 240
    200e:	9320      	ld.w      	r1, (r3, 0x0)
    2010:	9161      	ld.w      	r3, (r1, 0x4)
    2012:	424c      	lsli      	r2, r2, 12
    2014:	68c9      	andn      	r3, r2
    2016:	3bb1      	bseti      	r3, 17
    2018:	3bb2      	bseti      	r3, 18
    201a:	07c1      	br      	0x1f9c	// 1f9c <BT_IO_Init+0x84>
	if(BT_IONAME==BT1_PA14)										
    201c:	384c      	cmpnei      	r0, 12
    201e:	080a      	bt      	0x2032	// 2032 <BT_IO_Init+0x11a>
		GPIOA0->CONHR=(GPIOA0->CONHR & 0XF0FFFFFF)|0x05000000;  //BT1 PA0.14
    2020:	106f      	lrw      	r3, 0x2000004c	// 205c <BT_IO_Init+0x144>
    2022:	32f0      	movi      	r2, 240
    2024:	9320      	ld.w      	r1, (r3, 0x0)
    2026:	9161      	ld.w      	r3, (r1, 0x4)
    2028:	4254      	lsli      	r2, r2, 20
    202a:	68c9      	andn      	r3, r2
    202c:	3bb8      	bseti      	r3, 24
    202e:	3bba      	bseti      	r3, 26
    2030:	07b6      	br      	0x1f9c	// 1f9c <BT_IO_Init+0x84>
	if(BT_IONAME==BT1_PB00)										
    2032:	384d      	cmpnei      	r0, 13
    2034:	0808      	bt      	0x2044	// 2044 <BT_IO_Init+0x12c>
		GPIOB0->CONLR=(GPIOB0->CONLR & 0XFFFFFFF0)|0x00000008;  //BT1 PB0.0
    2036:	106b      	lrw      	r3, 0x20000048	// 2060 <BT_IO_Init+0x148>
    2038:	310f      	movi      	r1, 15
    203a:	9340      	ld.w      	r2, (r3, 0x0)
    203c:	9260      	ld.w      	r3, (r2, 0x0)
    203e:	68c5      	andn      	r3, r1
    2040:	3ba3      	bseti      	r3, 3
    2042:	0774      	br      	0x1f2a	// 1f2a <BT_IO_Init+0x12>
	if(BT_IONAME==BT1_PB04)										
    2044:	384e      	cmpnei      	r0, 14
    2046:	0bc1      	bt      	0x1fc8	// 1fc8 <BT_IO_Init+0xb0>
		GPIOB0->CONLR=(GPIOB0->CONLR & 0XFFF0FFFF)|0x00070000;  //BT1 PB0.4
    2048:	1066      	lrw      	r3, 0x20000048	// 2060 <BT_IO_Init+0x148>
    204a:	32f0      	movi      	r2, 240
    204c:	9320      	ld.w      	r1, (r3, 0x0)
    204e:	424c      	lsli      	r2, r2, 12
    2050:	9160      	ld.w      	r3, (r1, 0x0)
    2052:	68c9      	andn      	r3, r2
    2054:	32e0      	movi      	r2, 224
    2056:	424b      	lsli      	r2, r2, 11
    2058:	0797      	br      	0x1f86	// 1f86 <BT_IO_Init+0x6e>
    205a:	0000      	bkpt
    205c:	2000004c 	.long	0x2000004c
    2060:	20000048 	.long	0x20000048

Disassembly of section .text.BT_Start:

00002064 <BT_Start>:
//EntryParameter:NONE
//ReturnValue:NONE
/*************************************************************/ 
void BT_Start(CSP_BT_T *BTx)
{
	BTx->RSSR |=0X01;
    2064:	9060      	ld.w      	r3, (r0, 0x0)
    2066:	3ba0      	bseti      	r3, 0
    2068:	b060      	st.w      	r3, (r0, 0x0)
}
    206a:	783c      	jmp      	r15

Disassembly of section .text.BT_Configure:

0000206c <BT_Configure>:
//BT Configure
//EntryParameter:
//ReturnValue:NONE
/*************************************************************/
void BT_Configure(CSP_BT_T *BTx,BT_CLK_TypeDef BTCLK,U16_T PSCR_DATA,BT_SHDWSTP_TypeDef BTSHDWSTP,BT_OPM_TypeDef BTOPM,BT_EXTCKM_TypeDef BTEXTCKM)
{
    206c:	14c3      	push      	r4-r6
    206e:	98a4      	ld.w      	r5, (r14, 0x10)
    2070:	6d97      	mov      	r6, r5
    2072:	9883      	ld.w      	r4, (r14, 0xc)
	BTx->CR |=BTCLK| BTSHDWSTP| BTOPM| BTEXTCKM;
    2074:	6d18      	or      	r4, r6
    2076:	6cd0      	or      	r3, r4
    2078:	90a1      	ld.w      	r5, (r0, 0x4)
    207a:	6c4c      	or      	r1, r3
    207c:	6c54      	or      	r1, r5
    207e:	b021      	st.w      	r1, (r0, 0x4)
	BTx->PSCR = PSCR_DATA;
    2080:	b042      	st.w      	r2, (r0, 0x8)
}
    2082:	1483      	pop      	r4-r6

Disassembly of section .text.BT_ControlSet_Configure:

00002084 <BT_ControlSet_Configure>:
//EntryParameter:
//ReturnValue:NONE
/*************************************************************/
void BT_ControlSet_Configure(CSP_BT_T *BTx,BT_STARTST_TypeDef BTSTART,BT_IDLEST_TypeDef BTIDLE,BT_SYNCEN_TypeDef BTSYNC,BT_SYNCMD_TypeDef BTSYNCMD,
							BT_OSTMDX_TypeDef BTOSTMD,BT_AREARM_TypeDef BTAREARM,BT_CNTRLD_TypeDef BTCNTRLD)
{
    2084:	14c4      	push      	r4-r7
    2086:	1421      	subi      	r14, r14, 4
    2088:	9885      	ld.w      	r4, (r14, 0x14)
    208a:	6dd3      	mov      	r7, r4
    208c:	9886      	ld.w      	r4, (r14, 0x18)
    208e:	b880      	st.w      	r4, (r14, 0x0)
    2090:	9887      	ld.w      	r4, (r14, 0x1c)
    2092:	6d93      	mov      	r6, r4
    2094:	98a8      	ld.w      	r5, (r14, 0x20)
	BTx->CR |=BTSTART| BTIDLE| BTSYNC| BTSYNCMD| BTOSTMD| BTAREARM| BTCNTRLD;
    2096:	6d58      	or      	r5, r6
    2098:	98c0      	ld.w      	r6, (r14, 0x0)
    209a:	6d58      	or      	r5, r6
    209c:	6d5c      	or      	r5, r7
    209e:	6cd4      	or      	r3, r5
    20a0:	6c8c      	or      	r2, r3
    20a2:	9081      	ld.w      	r4, (r0, 0x4)
    20a4:	6c48      	or      	r1, r2
    20a6:	6d04      	or      	r4, r1
    20a8:	6d9f      	mov      	r6, r7
    20aa:	b081      	st.w      	r4, (r0, 0x4)
}
    20ac:	1401      	addi      	r14, r14, 4
    20ae:	1484      	pop      	r4-r7

Disassembly of section .text.BT_Period_CMP_Write:

000020b0 <BT_Period_CMP_Write>:
//ReturnValue:NONE
/*************************************************************/
void BT_Period_CMP_Write(CSP_BT_T *BTx,U16_T BTPRDR_DATA,U16_T BTCMP_DATA)
{
	//BTx->CR|=0X01<<2;
	BTx->PRDR =BTPRDR_DATA;
    20b0:	b023      	st.w      	r1, (r0, 0xc)
	BTx->CMP =BTCMP_DATA;
    20b2:	b044      	st.w      	r2, (r0, 0x10)
}
    20b4:	783c      	jmp      	r15

Disassembly of section .text.BT_ConfigInterrupt_CMD:

000020b6 <BT_ConfigInterrupt_CMD>:
//NewState:ENABLE,DISABLE
//ReturnValue:NONE
/*************************************************************/ 
void BT_ConfigInterrupt_CMD(CSP_BT_T *BTx,FunctionalStatus NewState,BT_IMSCR_TypeDef BT_IMSCR_X)
{
	if (NewState != DISABLE)
    20b6:	3940      	cmpnei      	r1, 0
	{
		BTx->IMCR  |= BT_IMSCR_X;						
    20b8:	906b      	ld.w      	r3, (r0, 0x2c)
	if (NewState != DISABLE)
    20ba:	0c04      	bf      	0x20c2	// 20c2 <BT_ConfigInterrupt_CMD+0xc>
		BTx->IMCR  |= BT_IMSCR_X;						
    20bc:	6c8c      	or      	r2, r3
    20be:	b04b      	st.w      	r2, (r0, 0x2c)
	}
	else
	{
		BTx->IMCR  &= ~BT_IMSCR_X;					
	}
}
    20c0:	783c      	jmp      	r15
		BTx->IMCR  &= ~BT_IMSCR_X;					
    20c2:	68c9      	andn      	r3, r2
    20c4:	b06b      	st.w      	r3, (r0, 0x2c)
}
    20c6:	07fd      	br      	0x20c0	// 20c0 <BT_ConfigInterrupt_CMD+0xa>

Disassembly of section .text.BT0_INT_ENABLE:

000020c8 <BT0_INT_ENABLE>:
//EntryParameter:NONE
//ReturnValue:NONE
/*************************************************************/
void BT0_INT_ENABLE(void)
{
	INTC_ISER_WRITE(BT0_INT);
    20c8:	3380      	movi      	r3, 128
    20ca:	4375      	lsli      	r3, r3, 21
    20cc:	1042      	lrw      	r2, 0xe000e100	// 20d4 <BT0_INT_ENABLE+0xc>
    20ce:	b260      	st.w      	r3, (r2, 0x0)
}
    20d0:	783c      	jmp      	r15
    20d2:	0000      	bkpt
    20d4:	e000e100 	.long	0xe000e100

Disassembly of section .text.UART1_DeInit:

000020d8 <UART1_DeInit>:
    UART0->ISR  = UART_RESET_VALUE;
    UART0->BRDIV =UART_RESET_VALUE;
}
void UART1_DeInit(void)
{
    UART1->DATA = UART_RESET_VALUE;
    20d8:	1065      	lrw      	r3, 0x2000003c	// 20ec <UART1_DeInit+0x14>
    20da:	3200      	movi      	r2, 0
    20dc:	9360      	ld.w      	r3, (r3, 0x0)
    20de:	b340      	st.w      	r2, (r3, 0x0)
    UART1->SR   = UART_RESET_VALUE;
    20e0:	b341      	st.w      	r2, (r3, 0x4)
    UART1->CTRL = UART_RESET_VALUE;
    20e2:	b342      	st.w      	r2, (r3, 0x8)
    UART1->ISR  = UART_RESET_VALUE;
    20e4:	b343      	st.w      	r2, (r3, 0xc)
    UART1->BRDIV =UART_RESET_VALUE;
    20e6:	b344      	st.w      	r2, (r3, 0x10)
}
    20e8:	783c      	jmp      	r15
    20ea:	0000      	bkpt
    20ec:	2000003c 	.long	0x2000003c

Disassembly of section .text.UART1_Int_Enable:

000020f0 <UART1_Int_Enable>:
//EntryParameter:NONE
//ReturnValue:NONE
/*************************************************************/
void UART1_Int_Enable(void)
{
    UART1->ISR=0x0F;									//clear UART1 INT status
    20f0:	1065      	lrw      	r3, 0x2000003c	// 2104 <UART1_Int_Enable+0x14>
    20f2:	320f      	movi      	r2, 15
    20f4:	9360      	ld.w      	r3, (r3, 0x0)
    20f6:	b343      	st.w      	r2, (r3, 0xc)
	INTC_ISER_WRITE(UART1_INT);							//INT Vector Enable UART0/1 Interrupt in CK802
    20f8:	3380      	movi      	r3, 128
    20fa:	4367      	lsli      	r3, r3, 7
    20fc:	1043      	lrw      	r2, 0xe000e100	// 2108 <UART1_Int_Enable+0x18>
    20fe:	b260      	st.w      	r3, (r2, 0x0)
}
    2100:	783c      	jmp      	r15
    2102:	0000      	bkpt
    2104:	2000003c 	.long	0x2000003c
    2108:	e000e100 	.long	0xe000e100

Disassembly of section .text.UART_IO_Init:

0000210c <UART_IO_Init>:
//UART_IO_G:0 1
//ReturnValue:NONE
/*************************************************************/
void UART_IO_Init(UART_NUM_TypeDef IO_UART_NUM , U8_T UART_IO_G)
{
    if (IO_UART_NUM==IO_UART0)
    210c:	3840      	cmpnei      	r0, 0
    210e:	0821      	bt      	0x2150	// 2150 <UART_IO_Init+0x44>
    {
		if(UART_IO_G==0)
    2110:	3940      	cmpnei      	r1, 0
    2112:	080a      	bt      	0x2126	// 2126 <UART_IO_Init+0x1a>
		{
			GPIOA0->CONLR = (GPIOA0->CONLR&0XFFFFFF00)  | 0x00000044;       //PA0.1->RXD0, PA0.0->TXD0
    2114:	1177      	lrw      	r3, 0x2000004c	// 21f0 <UART_IO_Init+0xe4>
    2116:	31ff      	movi      	r1, 255
    2118:	9340      	ld.w      	r2, (r3, 0x0)
    211a:	9260      	ld.w      	r3, (r2, 0x0)
    211c:	68c5      	andn      	r3, r1
    211e:	3ba2      	bseti      	r3, 2
    2120:	3ba6      	bseti      	r3, 6
    }
	 if (IO_UART_NUM==IO_UART2)
    {
        if(UART_IO_G==0)
		{
			GPIOA0->CONLR = (GPIOA0->CONLR&0XFFFFFF00)  | 0x00000077;       //PA0.0->RXD2, PA0.1->TXD2
    2122:	b260      	st.w      	r3, (r2, 0x0)
    2124:	0415      	br      	0x214e	// 214e <UART_IO_Init+0x42>
		else if(UART_IO_G==1)
    2126:	3941      	cmpnei      	r1, 1
    2128:	0813      	bt      	0x214e	// 214e <UART_IO_Init+0x42>
			GPIOA0->CONLR = (GPIOA0->CONLR&0XFF0FFFFF)  | 0x00700000;      //PA0.5->RXD0, PA0.12->TXD0
    212a:	1172      	lrw      	r3, 0x2000004c	// 21f0 <UART_IO_Init+0xe4>
    212c:	31f0      	movi      	r1, 240
    212e:	9340      	ld.w      	r2, (r3, 0x0)
    2130:	9260      	ld.w      	r3, (r2, 0x0)
    2132:	4130      	lsli      	r1, r1, 16
    2134:	68c5      	andn      	r3, r1
    2136:	31e0      	movi      	r1, 224
    2138:	412f      	lsli      	r1, r1, 15
    213a:	6cc4      	or      	r3, r1
    213c:	b260      	st.w      	r3, (r2, 0x0)
			GPIOA0->CONHR = (GPIOA0->CONHR&0XFFF0FFFF)  | 0x00070000;      
    213e:	31f0      	movi      	r1, 240
    2140:	9261      	ld.w      	r3, (r2, 0x4)
    2142:	412c      	lsli      	r1, r1, 12
    2144:	68c5      	andn      	r3, r1
    2146:	31e0      	movi      	r1, 224
    2148:	412b      	lsli      	r1, r1, 11
    214a:	6cc4      	or      	r3, r1
    214c:	b261      	st.w      	r3, (r2, 0x4)
		else if(UART_IO_G==2)
		{
			GPIOB0->CONLR = (GPIOB0->CONLR&0XFF00FFFF) | 0X00660000;        //PB0.5->RXD2, PB0.4->TXD2
		}
    }
}
    214e:	783c      	jmp      	r15
     if (IO_UART_NUM==IO_UART1)
    2150:	3841      	cmpnei      	r0, 1
    2152:	082d      	bt      	0x21ac	// 21ac <UART_IO_Init+0xa0>
        if(UART_IO_G==0)
    2154:	3940      	cmpnei      	r1, 0
    2156:	0814      	bt      	0x217e	// 217e <UART_IO_Init+0x72>
			GPIOB0->CONLR = (GPIOB0->CONLR&0XFFFFFFF0)  | 0x00000007;       //PA0.13->RXD1, PB0.0->TXD1
    2158:	1167      	lrw      	r3, 0x20000048	// 21f4 <UART_IO_Init+0xe8>
    215a:	310f      	movi      	r1, 15
    215c:	9340      	ld.w      	r2, (r3, 0x0)
    215e:	9260      	ld.w      	r3, (r2, 0x0)
    2160:	68c5      	andn      	r3, r1
    2162:	3107      	movi      	r1, 7
    2164:	6cc4      	or      	r3, r1
    2166:	b260      	st.w      	r3, (r2, 0x0)
			GPIOA0->CONHR = (GPIOA0->CONHR&0XFF0FFFFF)  | 0x00700000;       
    2168:	32f0      	movi      	r2, 240
    216a:	1162      	lrw      	r3, 0x2000004c	// 21f0 <UART_IO_Init+0xe4>
    216c:	4250      	lsli      	r2, r2, 16
    216e:	9320      	ld.w      	r1, (r3, 0x0)
    2170:	9161      	ld.w      	r3, (r1, 0x4)
    2172:	68c9      	andn      	r3, r2
    2174:	32e0      	movi      	r2, 224
    2176:	424f      	lsli      	r2, r2, 15
			GPIOA0->CONHR = (GPIOA0->CONHR&0X00FFFFFF) | 0X77000000;        //PA0.15->RXD1, PA0.14->TXD1
    2178:	6cc8      	or      	r3, r2
    217a:	b161      	st.w      	r3, (r1, 0x4)
    217c:	07e9      	br      	0x214e	// 214e <UART_IO_Init+0x42>
		else if(UART_IO_G==1)
    217e:	3941      	cmpnei      	r1, 1
    2180:	080c      	bt      	0x2198	// 2198 <UART_IO_Init+0x8c>
			GPIOA0->CONLR = (GPIOA0->CONLR&0XFFF00FFF) | 0X00077000;        //PA0.4->RXD1, PA0.3->TXD1
    2182:	107c      	lrw      	r3, 0x2000004c	// 21f0 <UART_IO_Init+0xe4>
    2184:	32ff      	movi      	r2, 255
    2186:	9320      	ld.w      	r1, (r3, 0x0)
    2188:	424c      	lsli      	r2, r2, 12
    218a:	9160      	ld.w      	r3, (r1, 0x0)
    218c:	68c9      	andn      	r3, r2
    218e:	32ee      	movi      	r2, 238
    2190:	424b      	lsli      	r2, r2, 11
			GPIOB0->CONLR = (GPIOB0->CONLR&0XFF00FFFF) | 0X00660000;        //PB0.5->RXD2, PB0.4->TXD2
    2192:	6cc8      	or      	r3, r2
    2194:	b160      	st.w      	r3, (r1, 0x0)
}
    2196:	07dc      	br      	0x214e	// 214e <UART_IO_Init+0x42>
		else if(UART_IO_G==2)
    2198:	3942      	cmpnei      	r1, 2
    219a:	0bda      	bt      	0x214e	// 214e <UART_IO_Init+0x42>
			GPIOA0->CONHR = (GPIOA0->CONHR&0X00FFFFFF) | 0X77000000;        //PA0.15->RXD1, PA0.14->TXD1
    219c:	1075      	lrw      	r3, 0x2000004c	// 21f0 <UART_IO_Init+0xe4>
    219e:	32ee      	movi      	r2, 238
    21a0:	9320      	ld.w      	r1, (r3, 0x0)
    21a2:	9161      	ld.w      	r3, (r1, 0x4)
    21a4:	4368      	lsli      	r3, r3, 8
    21a6:	4b68      	lsri      	r3, r3, 8
    21a8:	4257      	lsli      	r2, r2, 23
    21aa:	07e7      	br      	0x2178	// 2178 <UART_IO_Init+0x6c>
	 if (IO_UART_NUM==IO_UART2)
    21ac:	3842      	cmpnei      	r0, 2
    21ae:	0bd0      	bt      	0x214e	// 214e <UART_IO_Init+0x42>
        if(UART_IO_G==0)
    21b0:	3940      	cmpnei      	r1, 0
    21b2:	0809      	bt      	0x21c4	// 21c4 <UART_IO_Init+0xb8>
			GPIOA0->CONLR = (GPIOA0->CONLR&0XFFFFFF00)  | 0x00000077;       //PA0.0->RXD2, PA0.1->TXD2
    21b4:	106f      	lrw      	r3, 0x2000004c	// 21f0 <UART_IO_Init+0xe4>
    21b6:	31ff      	movi      	r1, 255
    21b8:	9340      	ld.w      	r2, (r3, 0x0)
    21ba:	9260      	ld.w      	r3, (r2, 0x0)
    21bc:	68c5      	andn      	r3, r1
    21be:	3177      	movi      	r1, 119
    21c0:	6cc4      	or      	r3, r1
    21c2:	07b0      	br      	0x2122	// 2122 <UART_IO_Init+0x16>
		else if(UART_IO_G==1)
    21c4:	3941      	cmpnei      	r1, 1
    21c6:	0809      	bt      	0x21d8	// 21d8 <UART_IO_Init+0xcc>
			GPIOA0->CONLR = (GPIOA0->CONLR&0X00FFFFFF) | 0X77000000;        //PA0.7->RXD2, PA0.6->TXD2
    21c8:	106a      	lrw      	r3, 0x2000004c	// 21f0 <UART_IO_Init+0xe4>
    21ca:	32ee      	movi      	r2, 238
    21cc:	9320      	ld.w      	r1, (r3, 0x0)
    21ce:	9160      	ld.w      	r3, (r1, 0x0)
    21d0:	4368      	lsli      	r3, r3, 8
    21d2:	4b68      	lsri      	r3, r3, 8
    21d4:	4257      	lsli      	r2, r2, 23
    21d6:	07de      	br      	0x2192	// 2192 <UART_IO_Init+0x86>
		else if(UART_IO_G==2)
    21d8:	3942      	cmpnei      	r1, 2
    21da:	0bba      	bt      	0x214e	// 214e <UART_IO_Init+0x42>
			GPIOB0->CONLR = (GPIOB0->CONLR&0XFF00FFFF) | 0X00660000;        //PB0.5->RXD2, PB0.4->TXD2
    21dc:	1066      	lrw      	r3, 0x20000048	// 21f4 <UART_IO_Init+0xe8>
    21de:	32ff      	movi      	r2, 255
    21e0:	9320      	ld.w      	r1, (r3, 0x0)
    21e2:	4250      	lsli      	r2, r2, 16
    21e4:	9160      	ld.w      	r3, (r1, 0x0)
    21e6:	68c9      	andn      	r3, r2
    21e8:	32cc      	movi      	r2, 204
    21ea:	424f      	lsli      	r2, r2, 15
    21ec:	07d3      	br      	0x2192	// 2192 <UART_IO_Init+0x86>
    21ee:	0000      	bkpt
    21f0:	2000004c 	.long	0x2000004c
    21f4:	20000048 	.long	0x20000048

Disassembly of section .text.UARTInitRxIntEn:

000021f8 <UARTInitRxIntEn>:
//ReturnValue:NONE
/*************************************************************/
void UARTInitRxIntEn(CSP_UART_T *uart,U16_T baudrate_u16,UART_PAR_TypeDef PAR_DAT)
{
   // Set Transmitter Enable
   CSP_UART_SET_CTRL(uart, UART_TX | UART_RX | UART_RX_INT |PAR_DAT);
    21f8:	330b      	movi      	r3, 11
    21fa:	6c8c      	or      	r2, r3
    21fc:	b042      	st.w      	r2, (r0, 0x8)
   // Set Baudrate
   CSP_UART_SET_BRDIV(uart, baudrate_u16);
    21fe:	b024      	st.w      	r1, (r0, 0x10)
   
}
    2200:	783c      	jmp      	r15

Disassembly of section .text.ADC12_RESET_VALUE:

00002204 <ADC12_RESET_VALUE>:
//EntryParameter:NONE
//ReturnValue:NONE
/*************************************************************/  
void ADC12_RESET_VALUE(void)
{
	 ADC0->ECR	=	ADC_ECR_RST;     				/**< ECR  reset value  */
    2204:	1078      	lrw      	r3, 0x20000050	// 2264 <ADC12_RESET_VALUE+0x60>
    2206:	3200      	movi      	r2, 0
    2208:	9360      	ld.w      	r3, (r3, 0x0)
    220a:	b340      	st.w      	r2, (r3, 0x0)
	 ADC0->DCR	=	ADC_DCR_RST;                  	/**< DCR  reset value  */
    220c:	b341      	st.w      	r2, (r3, 0x4)
	 ADC0->PMSR	= 	ADC_PMSR_RST;       		  	/**< PMSR reset value  */
    220e:	b342      	st.w      	r2, (r3, 0x8)
	 //ADC0->CR	=	ADC_CR_RST;             		/**< CR   reset value  */
	 ADC0->MR	=   ADC_MR_RST;                  	/**< MR   reset value  */
    2210:	b345      	st.w      	r2, (r3, 0x14)
	 ADC0->CSR	=   ADC_CSR_RST;                  	/**< CSR  reset value  */
    2212:	b347      	st.w      	r2, (r3, 0x1c)
	 ADC0->SR 	=	ADC_SR_RST;                   	/**< SR   reset value  */
    2214:	b348      	st.w      	r2, (r3, 0x20)
	 ADC0->IER 	=	ADC_IER_RST;                	/**< IER  reset value  */
    2216:	b349      	st.w      	r2, (r3, 0x24)
	 ADC0->IDR 	=	ADC_IDR_RST;              		/**< IDR  reset value  */
    2218:	b34a      	st.w      	r2, (r3, 0x28)
	 ADC0->IMR  =	ADC_IMR_RST;               		/**< IMR  reset value  */
    221a:	b34b      	st.w      	r2, (r3, 0x2c)
	 ADC0->SEQ[0]=	ADC_SEQx_RST;             		/**< SEQ0  reset value */
    221c:	b34c      	st.w      	r2, (r3, 0x30)
	 ADC0->SEQ[1]=	ADC_SEQx_RST;             		/**< SEQ1  reset value */
    221e:	b34d      	st.w      	r2, (r3, 0x34)
	 ADC0->SEQ[2]=	ADC_SEQx_RST;             		/**< SEQ2  reset value */
    2220:	b34e      	st.w      	r2, (r3, 0x38)
	 ADC0->SEQ[3]=	ADC_SEQx_RST;             		/**< SEQ3  reset value */
    2222:	b34f      	st.w      	r2, (r3, 0x3c)
	 ADC0->SEQ[4]=	ADC_SEQx_RST;             		/**< SEQ4  reset value */
    2224:	b350      	st.w      	r2, (r3, 0x40)
	 ADC0->SEQ[5]=	ADC_SEQx_RST;             		/**< SEQ5  reset value */
    2226:	b351      	st.w      	r2, (r3, 0x44)
	 ADC0->SEQ[6]=	ADC_SEQx_RST;             		/**< SEQ6  reset value */
    2228:	b352      	st.w      	r2, (r3, 0x48)
	 ADC0->SEQ[7]=	ADC_SEQx_RST;             		/**< SEQ7  reset value */
    222a:	b353      	st.w      	r2, (r3, 0x4c)
	 ADC0->SEQ[8]=	ADC_SEQx_RST;             		/**< SEQ8  reset value */
    222c:	b354      	st.w      	r2, (r3, 0x50)
	 ADC0->SEQ[9]=	ADC_SEQx_RST;             		/**< SEQ9  reset value */
    222e:	b355      	st.w      	r2, (r3, 0x54)
	 ADC0->SEQ[10]=	ADC_SEQx_RST;             		/**< SEQ10  reset value */
    2230:	b356      	st.w      	r2, (r3, 0x58)
	 ADC0->SEQ[11]=	ADC_SEQx_RST;             		/**< SEQ11  reset value */
    2232:	b357      	st.w      	r2, (r3, 0x5c)
	 ADC0->SEQ[12]=	ADC_SEQx_RST;             		/**< SEQ12  reset value */
    2234:	b358      	st.w      	r2, (r3, 0x60)
	 ADC0->SEQ[13]=	ADC_SEQx_RST;             		/**< SEQ13  reset value */
    2236:	b359      	st.w      	r2, (r3, 0x64)
	 ADC0->SEQ[14]=	ADC_SEQx_RST;             		/**< SEQ14  reset value */
    2238:	b35a      	st.w      	r2, (r3, 0x68)
	 ADC0->SEQ[15]=	ADC_SEQx_RST;             		/**< SEQ15  reset value */
    223a:	b35b      	st.w      	r2, (r3, 0x6c)
	 ADC0->DR[0]  =	ADC_DR_RST;                		/**< DR   reset value  */
    223c:	23ff      	addi      	r3, 256
    223e:	b340      	st.w      	r2, (r3, 0x0)
	 ADC0->DR[1]  =	ADC_DR_RST;                		/**< DR   reset value  */
    2240:	b341      	st.w      	r2, (r3, 0x4)
	 ADC0->DR[2]  =	ADC_DR_RST;                		/**< DR   reset value  */
    2242:	b342      	st.w      	r2, (r3, 0x8)
	 ADC0->DR[3]  =	ADC_DR_RST;                		/**< DR   reset value  */
    2244:	b343      	st.w      	r2, (r3, 0xc)
	 ADC0->DR[4]  =	ADC_DR_RST;                		/**< DR   reset value  */
    2246:	b344      	st.w      	r2, (r3, 0x10)
	 ADC0->DR[5]  =	ADC_DR_RST;                		/**< DR   reset value  */
    2248:	b345      	st.w      	r2, (r3, 0x14)
	 ADC0->DR[6]  =	ADC_DR_RST;                		/**< DR   reset value  */
    224a:	b346      	st.w      	r2, (r3, 0x18)
	 ADC0->DR[7]  =	ADC_DR_RST;                		/**< DR   reset value  */
    224c:	b347      	st.w      	r2, (r3, 0x1c)
	 ADC0->DR[8]  =	ADC_DR_RST;                		/**< DR   reset value  */
    224e:	b348      	st.w      	r2, (r3, 0x20)
	 ADC0->DR[9]  =	ADC_DR_RST;                		/**< DR   reset value  */
    2250:	b349      	st.w      	r2, (r3, 0x24)
	 ADC0->DR[10]  =	ADC_DR_RST;                		/**< DR   reset value  */
    2252:	b34a      	st.w      	r2, (r3, 0x28)
	 ADC0->DR[11]  =	ADC_DR_RST;                		/**< DR   reset value  */
    2254:	b34b      	st.w      	r2, (r3, 0x2c)
	 ADC0->DR[12]  =	ADC_DR_RST;                		/**< DR   reset value  */
    2256:	b34c      	st.w      	r2, (r3, 0x30)
	 ADC0->DR[13]  =	ADC_DR_RST;                		/**< DR   reset value  */
    2258:	b34d      	st.w      	r2, (r3, 0x34)
	 ADC0->DR[14]  =	ADC_DR_RST;                		/**< DR   reset value  */
    225a:	b34e      	st.w      	r2, (r3, 0x38)
	 ADC0->DR[15]  =	ADC_DR_RST;                		/**< DR   reset value  */
    225c:	b34f      	st.w      	r2, (r3, 0x3c)
	 ADC0->CMP0   =	ADC_CMP0_RST;               	/**< CMP1 reset value  */
    225e:	b350      	st.w      	r2, (r3, 0x40)
	 ADC0->CMP1   =	ADC_CMP1_RST;                	/**< CMP2 reset value  */
    2260:	b351      	st.w      	r2, (r3, 0x44)
}  
    2262:	783c      	jmp      	r15
    2264:	20000050 	.long	0x20000050

Disassembly of section .text.ADC12_Control:

00002268 <ADC12_Control>:
//ReturnValue:NONE
/*************************************************************/  
  //control:ADC enable/disable ,start/stop,swrst
void ADC12_Control(ADC12_Control_TypeDef ADC12_Control_x )
{
	ADC0->CR |= ADC12_Control_x;							// 
    2268:	1063      	lrw      	r3, 0x20000050	// 2274 <ADC12_Control+0xc>
    226a:	9340      	ld.w      	r2, (r3, 0x0)
    226c:	9264      	ld.w      	r3, (r2, 0x10)
    226e:	6c0c      	or      	r0, r3
    2270:	b204      	st.w      	r0, (r2, 0x10)
}
    2272:	783c      	jmp      	r15
    2274:	20000050 	.long	0x20000050

Disassembly of section .text.ADC12_CMD.part.0:

00002278 <ADC12_CMD.part.0>:
//ADC12 ENABLE
//EntryParameter:NewState
//NewState:ENABLE , DISABLE
//ReturnValue:NONE
/*************************************************************/ 
void ADC12_CMD(FunctionalStatus NewState)
    2278:	14d0      	push      	r15
{
	if (NewState != DISABLE)
	{
		ADC12_Control(ADC12_ADCEN);						//ADC12 ENABLE
    227a:	3002      	movi      	r0, 2
    227c:	e3fffff6 	bsr      	0x2268	// 2268 <ADC12_Control>
		while(!(ADC0->SR &ADC12_ADCENS));
    2280:	1065      	lrw      	r3, 0x20000050	// 2294 <ADC12_CMD.part.0+0x1c>
    2282:	3280      	movi      	r2, 128
    2284:	9320      	ld.w      	r1, (r3, 0x0)
    2286:	4241      	lsli      	r2, r2, 1
    2288:	9168      	ld.w      	r3, (r1, 0x20)
    228a:	68c8      	and      	r3, r2
    228c:	3b40      	cmpnei      	r3, 0
    228e:	0ffd      	bf      	0x2288	// 2288 <ADC12_CMD.part.0+0x10>
	else
	{
		ADC12_Control(ADC12_ADCDIS);					//ADC12 DISABLE
		while(ADC0->SR&ADC12_ADCENS);
	}
}
    2290:	1490      	pop      	r15
    2292:	0000      	bkpt
    2294:	20000050 	.long	0x20000050

Disassembly of section .text.ADC12_CLK_CMD:

00002298 <ADC12_CLK_CMD>:
	if (NewState != DISABLE)
    2298:	3940      	cmpnei      	r1, 0
    229a:	106a      	lrw      	r3, 0x20000050	// 22c0 <ADC12_CLK_CMD+0x28>
		ADC0->ECR  |= ADC_CLK_CMD;						//ENABLE
    229c:	9340      	ld.w      	r2, (r3, 0x0)
	if (NewState != DISABLE)
    229e:	0c09      	bf      	0x22b0	// 22b0 <ADC12_CLK_CMD+0x18>
		ADC0->ECR  |= ADC_CLK_CMD;						//ENABLE
    22a0:	9260      	ld.w      	r3, (r2, 0x0)
    22a2:	6cc0      	or      	r3, r0
    22a4:	b260      	st.w      	r3, (r2, 0x0)
		while(!(ADC0->PMSR&ADC_CLK_CMD));
    22a6:	9262      	ld.w      	r3, (r2, 0x8)
    22a8:	68c0      	and      	r3, r0
    22aa:	3b40      	cmpnei      	r3, 0
    22ac:	0ffd      	bf      	0x22a6	// 22a6 <ADC12_CLK_CMD+0xe>
}
    22ae:	783c      	jmp      	r15
		ADC0->DCR  |= ADC_CLK_CMD;						//DISABLE
    22b0:	9261      	ld.w      	r3, (r2, 0x4)
    22b2:	6cc0      	or      	r3, r0
    22b4:	b261      	st.w      	r3, (r2, 0x4)
		while(ADC0->PMSR&ADC_CLK_CMD);
    22b6:	9262      	ld.w      	r3, (r2, 0x8)
    22b8:	68c0      	and      	r3, r0
    22ba:	3b40      	cmpnei      	r3, 0
    22bc:	0bfd      	bt      	0x22b6	// 22b6 <ADC12_CLK_CMD+0x1e>
    22be:	07f8      	br      	0x22ae	// 22ae <ADC12_CLK_CMD+0x16>
    22c0:	20000050 	.long	0x20000050

Disassembly of section .text.ADC12_Software_Reset:

000022c4 <ADC12_Software_Reset>:
{
    22c4:	14d0      	push      	r15
	ADC12_Control(ADC12_SWRST);
    22c6:	3001      	movi      	r0, 1
    22c8:	e3ffffd0 	bsr      	0x2268	// 2268 <ADC12_Control>
}
    22cc:	1490      	pop      	r15

Disassembly of section .text.ADC12_CMD:

000022d0 <ADC12_CMD>:
{
    22d0:	14d0      	push      	r15
	if (NewState != DISABLE)
    22d2:	3840      	cmpnei      	r0, 0
    22d4:	0c04      	bf      	0x22dc	// 22dc <ADC12_CMD+0xc>
    22d6:	e3ffffd1 	bsr      	0x2278	// 2278 <ADC12_CMD.part.0>
}
    22da:	1490      	pop      	r15
		ADC12_Control(ADC12_ADCDIS);					//ADC12 DISABLE
    22dc:	3004      	movi      	r0, 4
    22de:	e3ffffc5 	bsr      	0x2268	// 2268 <ADC12_Control>
		while(ADC0->SR&ADC12_ADCENS);
    22e2:	1065      	lrw      	r3, 0x20000050	// 22f4 <ADC12_CMD+0x24>
    22e4:	3280      	movi      	r2, 128
    22e6:	9320      	ld.w      	r1, (r3, 0x0)
    22e8:	4241      	lsli      	r2, r2, 1
    22ea:	9168      	ld.w      	r3, (r1, 0x20)
    22ec:	68c8      	and      	r3, r2
    22ee:	3b40      	cmpnei      	r3, 0
    22f0:	0bfd      	bt      	0x22ea	// 22ea <ADC12_CMD+0x1a>
    22f2:	07f4      	br      	0x22da	// 22da <ADC12_CMD+0xa>
    22f4:	20000050 	.long	0x20000050

Disassembly of section .text.ADC12_ready_wait:

000022f8 <ADC12_ready_wait>:
//EntryParameter:NONE
//ReturnValue:ADC12 READ FLAG
/*************************************************************/ 
void ADC12_ready_wait(void)  
{
	while(!(ADC0->SR&ADC12_READY));   					// Waiting for ADC0 Ready
    22f8:	1064      	lrw      	r3, 0x20000050	// 2308 <ADC12_ready_wait+0x10>
    22fa:	3202      	movi      	r2, 2
    22fc:	9320      	ld.w      	r1, (r3, 0x0)
    22fe:	9168      	ld.w      	r3, (r1, 0x20)
    2300:	68c8      	and      	r3, r2
    2302:	3b40      	cmpnei      	r3, 0
    2304:	0ffd      	bf      	0x22fe	// 22fe <ADC12_ready_wait+0x6>
}
    2306:	783c      	jmp      	r15
    2308:	20000050 	.long	0x20000050

Disassembly of section .text.ADC12_Configure_Mode:

0000230c <ADC12_Configure_Mode>:
  //10BIT or 12BIT adc ;
  //ADC12_BIT_SELECTED:ADC12_12BIT/ADC12_10BIT;
  //ADC12_ConverMode:One_shot_mode/Continuous_mode;
  //adc date output=last number of Conversions;
void  ADC12_Configure_Mode(ADC12_10bitor12bit_TypeDef ADC12_BIT_SELECTED  , ADC12_ConverMode_TypeDef  ADC12_ConverMode  , U8_T ADC12_PRI, U8_T adc12_SHR , U8_T ADC12_DIV , U8_T NumConver ) 
{
    230c:	14d4      	push      	r4-r7, r15
    230e:	1422      	subi      	r14, r14, 8
    2310:	1c08      	addi      	r4, r14, 32
    2312:	84a0      	ld.b      	r5, (r4, 0x0)
	ADC0->MR=ADC12_DIV|((NumConver-1)<<10);
    2314:	2d00      	subi      	r5, 1
{
    2316:	6dc3      	mov      	r7, r0
	ADC0->MR=ADC12_DIV|((NumConver-1)<<10);
    2318:	10db      	lrw      	r6, 0x20000050	// 2384 <ADC12_Configure_Mode+0x78>
{
    231a:	d80e001c 	ld.b      	r0, (r14, 0x1c)
	ADC0->MR=ADC12_DIV|((NumConver-1)<<10);
    231e:	45aa      	lsli      	r5, r5, 10
    2320:	9680      	ld.w      	r4, (r6, 0x0)
    2322:	6d40      	or      	r5, r0
	if(ADC12_ConverMode==One_shot_mode)
    2324:	3940      	cmpnei      	r1, 0
	ADC0->MR=ADC12_DIV|((NumConver-1)<<10);
    2326:	b4a5      	st.w      	r5, (r4, 0x14)
	if(ADC12_ConverMode==One_shot_mode)
    2328:	081c      	bt      	0x2360	// 2360 <ADC12_Configure_Mode+0x54>
	{
		ADC0->MR&=~CONTCV;								//one short mode
    232a:	9425      	ld.w      	r1, (r4, 0x14)
    232c:	4121      	lsli      	r1, r1, 1
    232e:	4921      	lsri      	r1, r1, 1
		while(ADC0->SR&ADC12_CTCVS);							
    2330:	3080      	movi      	r0, 128
		ADC0->MR&=~CONTCV;								//one short mode
    2332:	b425      	st.w      	r1, (r4, 0x14)
		while(ADC0->SR&ADC12_CTCVS);							
    2334:	4002      	lsli      	r0, r0, 2
    2336:	9428      	ld.w      	r1, (r4, 0x20)
    2338:	6840      	and      	r1, r0
    233a:	3940      	cmpnei      	r1, 0
    233c:	0bfd      	bt      	0x2336	// 2336 <ADC12_Configure_Mode+0x2a>
    233e:	b861      	st.w      	r3, (r14, 0x4)
    2340:	b840      	st.w      	r2, (r14, 0x0)
    2342:	e3ffff9b 	bsr      	0x2278	// 2278 <ADC12_CMD.part.0>
	{
		ADC0->MR|=CONTCV;								//Continuous mode
		while(!(ADC0->SR&ADC12_CTCVS));							
	}
	ADC12_CMD(ENABLE);									//ADC0 enable
	if(ADC12_BIT_SELECTED)
    2346:	3f40      	cmpnei      	r7, 0
    2348:	9840      	ld.w      	r2, (r14, 0x0)
    234a:	9861      	ld.w      	r3, (r14, 0x4)
    234c:	0c16      	bf      	0x2378	// 2378 <ADC12_Configure_Mode+0x6c>
	{
		ADC0->CR|=ADC12_10BITor12BIT;
    234e:	9600      	ld.w      	r0, (r6, 0x0)
    2350:	9024      	ld.w      	r1, (r0, 0x10)
    2352:	39bf      	bseti      	r1, 31
	}
	else
	{
		ADC0->CR&=~ADC12_10BITor12BIT;
    2354:	b024      	st.w      	r1, (r0, 0x10)
	}
	//ADC0->CR|=ADC12_VREF_VDD | ADC12_FVR_DIS;
	ADC0->PRI=ADC12_PRI;
    2356:	9620      	ld.w      	r1, (r6, 0x0)
    2358:	b15c      	st.w      	r2, (r1, 0x70)
	ADC0->SHR=adc12_SHR;								//adc Sampling & Holding cycles
    235a:	b166      	st.w      	r3, (r1, 0x18)
} 
    235c:	1402      	addi      	r14, r14, 8
    235e:	1494      	pop      	r4-r7, r15
	else if(ADC12_ConverMode==Continuous_mode)
    2360:	3941      	cmpnei      	r1, 1
    2362:	0bee      	bt      	0x233e	// 233e <ADC12_Configure_Mode+0x32>
		ADC0->MR|=CONTCV;								//Continuous mode
    2364:	9425      	ld.w      	r1, (r4, 0x14)
    2366:	39bf      	bseti      	r1, 31
		while(!(ADC0->SR&ADC12_CTCVS));							
    2368:	3080      	movi      	r0, 128
		ADC0->MR|=CONTCV;								//Continuous mode
    236a:	b425      	st.w      	r1, (r4, 0x14)
		while(!(ADC0->SR&ADC12_CTCVS));							
    236c:	4002      	lsli      	r0, r0, 2
    236e:	9428      	ld.w      	r1, (r4, 0x20)
    2370:	6840      	and      	r1, r0
    2372:	3940      	cmpnei      	r1, 0
    2374:	0ffd      	bf      	0x236e	// 236e <ADC12_Configure_Mode+0x62>
    2376:	07e4      	br      	0x233e	// 233e <ADC12_Configure_Mode+0x32>
		ADC0->CR&=~ADC12_10BITor12BIT;
    2378:	9600      	ld.w      	r0, (r6, 0x0)
    237a:	9024      	ld.w      	r1, (r0, 0x10)
    237c:	4121      	lsli      	r1, r1, 1
    237e:	4921      	lsri      	r1, r1, 1
    2380:	07ea      	br      	0x2354	// 2354 <ADC12_Configure_Mode+0x48>
    2382:	0000      	bkpt
    2384:	20000050 	.long	0x20000050

Disassembly of section .text.ADC12_Configure_VREF_Selecte:

00002388 <ADC12_Configure_VREF_Selecte>:
//EntryParameter:NONE
//ReturnValue:None
/*************************************************************/ 
void ADC12_Configure_VREF_Selecte(ADC12_VREFP_VREFN_Selected_TypeDef ADC12_VREFP_X_VREFN_X )
{
	if(ADC12_VREFP_X_VREFN_X==ADC12_VREFP_VDD_VREFN_VSS)
    2388:	3840      	cmpnei      	r0, 0
    238a:	0808      	bt      	0x239a	// 239a <ADC12_Configure_VREF_Selecte+0x12>
	{
		ADC0->CR=(ADC0->CR&0xfffefc3f)|(0x00<<6);
    238c:	127c      	lrw      	r3, 0x20000050	// 24fc <ADC12_Configure_VREF_Selecte+0x174>
    238e:	123d      	lrw      	r1, 0x103c0	// 2500 <ADC12_Configure_VREF_Selecte+0x178>
    2390:	9340      	ld.w      	r2, (r3, 0x0)
    2392:	9264      	ld.w      	r3, (r2, 0x10)
    2394:	68c5      	andn      	r3, r1
		ADC0->CR=(ADC0->CR&0xfcfefc3f)|(0x0B<<6)|(0X01<<24)|(0X01<<25);	
	}
	else if(ADC12_VREFP_X_VREFN_X==ADC12_VREFP_INTVREF1000_VREFN_EXIT)
	{
		GPIOA0->CONLR = (GPIOA0->CONLR&0XFFFF0FFF)  | 0x0000B000;					
		ADC0->CR=(ADC0->CR&0xfffefc3f)|(0x0C<<6)|(0X00<<16)|(0X02<<17);	
    2396:	b264      	st.w      	r3, (r2, 0x10)
	}
}
    2398:	783c      	jmp      	r15
	else if(ADC12_VREFP_X_VREFN_X==ADC12_VREFP_EXIT_VREFN_VSS)
    239a:	3841      	cmpnei      	r0, 1
    239c:	0810      	bt      	0x23bc	// 23bc <ADC12_Configure_VREF_Selecte+0x34>
		GPIOA0->CONLR = (GPIOA0->CONLR&0XFFFFF0FF)  | 0x00000800;							
    239e:	127a      	lrw      	r3, 0x2000004c	// 2504 <ADC12_Configure_VREF_Selecte+0x17c>
    23a0:	32f0      	movi      	r2, 240
    23a2:	9320      	ld.w      	r1, (r3, 0x0)
    23a4:	9160      	ld.w      	r3, (r1, 0x0)
    23a6:	4244      	lsli      	r2, r2, 4
    23a8:	68c9      	andn      	r3, r2
    23aa:	3bab      	bseti      	r3, 11
    23ac:	b160      	st.w      	r3, (r1, 0x0)
		ADC0->CR=(ADC0->CR&0xfffefc3f)|(0x01<<6);
    23ae:	1235      	lrw      	r1, 0x103c0	// 2500 <ADC12_Configure_VREF_Selecte+0x178>
    23b0:	1273      	lrw      	r3, 0x20000050	// 24fc <ADC12_Configure_VREF_Selecte+0x174>
    23b2:	9340      	ld.w      	r2, (r3, 0x0)
    23b4:	9264      	ld.w      	r3, (r2, 0x10)
    23b6:	68c5      	andn      	r3, r1
    23b8:	3ba6      	bseti      	r3, 6
    23ba:	07ee      	br      	0x2396	// 2396 <ADC12_Configure_VREF_Selecte+0xe>
	else if(ADC12_VREFP_X_VREFN_X==ADC12_VREFP_FVR2048_VREFN_VSS)
    23bc:	3842      	cmpnei      	r0, 2
    23be:	0811      	bt      	0x23e0	// 23e0 <ADC12_Configure_VREF_Selecte+0x58>
		GPIOA0->CONLR = (GPIOA0->CONLR&0XFFFFF0FF)  | 0x00000800;							
    23c0:	1271      	lrw      	r3, 0x2000004c	// 2504 <ADC12_Configure_VREF_Selecte+0x17c>
    23c2:	32f0      	movi      	r2, 240
    23c4:	9320      	ld.w      	r1, (r3, 0x0)
    23c6:	9160      	ld.w      	r3, (r1, 0x0)
    23c8:	4244      	lsli      	r2, r2, 4
    23ca:	68c9      	andn      	r3, r2
    23cc:	3bab      	bseti      	r3, 11
    23ce:	b160      	st.w      	r3, (r1, 0x0)
		ADC0->CR=(ADC0->CR&0xfcfefc3f)|(0x02<<6)|(0X01<<24)|(0X00<<25);
    23d0:	122e      	lrw      	r1, 0x30103c0	// 2508 <ADC12_Configure_VREF_Selecte+0x180>
    23d2:	126b      	lrw      	r3, 0x20000050	// 24fc <ADC12_Configure_VREF_Selecte+0x174>
    23d4:	9340      	ld.w      	r2, (r3, 0x0)
    23d6:	9264      	ld.w      	r3, (r2, 0x10)
    23d8:	68c5      	andn      	r3, r1
    23da:	3ba7      	bseti      	r3, 7
    23dc:	3bb8      	bseti      	r3, 24
    23de:	07dc      	br      	0x2396	// 2396 <ADC12_Configure_VREF_Selecte+0xe>
	else if(ADC12_VREFP_X_VREFN_X==ADC12_VREFP_FVR4096_VREFN_VSS)
    23e0:	3843      	cmpnei      	r0, 3
    23e2:	0811      	bt      	0x2404	// 2404 <ADC12_Configure_VREF_Selecte+0x7c>
		GPIOA0->CONLR = (GPIOA0->CONLR&0XFFFFF0FF)  | 0x00000800;							
    23e4:	1268      	lrw      	r3, 0x2000004c	// 2504 <ADC12_Configure_VREF_Selecte+0x17c>
    23e6:	32f0      	movi      	r2, 240
    23e8:	9320      	ld.w      	r1, (r3, 0x0)
    23ea:	9160      	ld.w      	r3, (r1, 0x0)
    23ec:	4244      	lsli      	r2, r2, 4
    23ee:	68c9      	andn      	r3, r2
    23f0:	3bab      	bseti      	r3, 11
    23f2:	b160      	st.w      	r3, (r1, 0x0)
		ADC0->CR=(ADC0->CR&0xfcfefc3f)|(0x03<<6)|(0X01<<24)|(0X01<<25);
    23f4:	1225      	lrw      	r1, 0x30103c0	// 2508 <ADC12_Configure_VREF_Selecte+0x180>
    23f6:	1262      	lrw      	r3, 0x20000050	// 24fc <ADC12_Configure_VREF_Selecte+0x174>
    23f8:	9340      	ld.w      	r2, (r3, 0x0)
    23fa:	9264      	ld.w      	r3, (r2, 0x10)
    23fc:	68c5      	andn      	r3, r1
    23fe:	1224      	lrw      	r1, 0x30000c0	// 250c <ADC12_Configure_VREF_Selecte+0x184>
		ADC0->CR=(ADC0->CR&0xfffefc3f)|(0x0C<<6)|(0X00<<16)|(0X02<<17);	
    2400:	6cc4      	or      	r3, r1
    2402:	07ca      	br      	0x2396	// 2396 <ADC12_Configure_VREF_Selecte+0xe>
	else if(ADC12_VREFP_X_VREFN_X==ADC12_VREFP_INTVREF1000_VREFN_VSS)
    2404:	3845      	cmpnei      	r0, 5
    2406:	0809      	bt      	0x2418	// 2418 <ADC12_Configure_VREF_Selecte+0x90>
		ADC0->CR=(ADC0->CR&0xfffefc3f)|(0x04<<6)|(0X00<<16)|(0X02<<17);
    2408:	117d      	lrw      	r3, 0x20000050	// 24fc <ADC12_Configure_VREF_Selecte+0x174>
    240a:	1222      	lrw      	r1, 0x503c0	// 2510 <ADC12_Configure_VREF_Selecte+0x188>
    240c:	9340      	ld.w      	r2, (r3, 0x0)
    240e:	9264      	ld.w      	r3, (r2, 0x10)
    2410:	68c5      	andn      	r3, r1
    2412:	3ba8      	bseti      	r3, 8
    2414:	3bb2      	bseti      	r3, 18
    2416:	07c0      	br      	0x2396	// 2396 <ADC12_Configure_VREF_Selecte+0xe>
	else if(ADC12_VREFP_X_VREFN_X==ADC12_VREFP_VDD_VREFN_EXIT)
    2418:	3846      	cmpnei      	r0, 6
    241a:	0812      	bt      	0x243e	// 243e <ADC12_Configure_VREF_Selecte+0xb6>
		GPIOA0->CONLR = (GPIOA0->CONLR&0XFFFF0FFF)  | 0x0000B000;	
    241c:	117a      	lrw      	r3, 0x2000004c	// 2504 <ADC12_Configure_VREF_Selecte+0x17c>
    241e:	32f0      	movi      	r2, 240
    2420:	9320      	ld.w      	r1, (r3, 0x0)
    2422:	9160      	ld.w      	r3, (r1, 0x0)
    2424:	4248      	lsli      	r2, r2, 8
    2426:	68c9      	andn      	r3, r2
    2428:	32b0      	movi      	r2, 176
    242a:	4248      	lsli      	r2, r2, 8
    242c:	6cc8      	or      	r3, r2
    242e:	b160      	st.w      	r3, (r1, 0x0)
		ADC0->CR=(ADC0->CR&0xfffefc3f)|(0x08<<6);
    2430:	1134      	lrw      	r1, 0x103c0	// 2500 <ADC12_Configure_VREF_Selecte+0x178>
    2432:	1173      	lrw      	r3, 0x20000050	// 24fc <ADC12_Configure_VREF_Selecte+0x174>
    2434:	9340      	ld.w      	r2, (r3, 0x0)
    2436:	9264      	ld.w      	r3, (r2, 0x10)
    2438:	68c5      	andn      	r3, r1
    243a:	3ba9      	bseti      	r3, 9
    243c:	07ad      	br      	0x2396	// 2396 <ADC12_Configure_VREF_Selecte+0xe>
	else if(ADC12_VREFP_X_VREFN_X==ADC12_VREFP_EXIT_VREFN_EXIT)
    243e:	3847      	cmpnei      	r0, 7
    2440:	0819      	bt      	0x2472	// 2472 <ADC12_Configure_VREF_Selecte+0xea>
		GPIOA0->CONLR = (GPIOA0->CONLR&0XFFFF0FFF)  | 0x0000B000;
    2442:	1171      	lrw      	r3, 0x2000004c	// 2504 <ADC12_Configure_VREF_Selecte+0x17c>
    2444:	31f0      	movi      	r1, 240
    2446:	9340      	ld.w      	r2, (r3, 0x0)
    2448:	9260      	ld.w      	r3, (r2, 0x0)
    244a:	4128      	lsli      	r1, r1, 8
    244c:	68c5      	andn      	r3, r1
    244e:	31b0      	movi      	r1, 176
    2450:	4128      	lsli      	r1, r1, 8
    2452:	6cc4      	or      	r3, r1
    2454:	b260      	st.w      	r3, (r2, 0x0)
		GPIOA0->CONLR = (GPIOA0->CONLR&0XFFFFF0FF)  | 0x00000800;			
    2456:	31f0      	movi      	r1, 240
    2458:	9260      	ld.w      	r3, (r2, 0x0)
    245a:	4124      	lsli      	r1, r1, 4
    245c:	68c5      	andn      	r3, r1
    245e:	3bab      	bseti      	r3, 11
    2460:	b260      	st.w      	r3, (r2, 0x0)
		ADC0->CR=(ADC0->CR&0xfffefc3f)|(0x09<<6);
    2462:	1128      	lrw      	r1, 0x103c0	// 2500 <ADC12_Configure_VREF_Selecte+0x178>
    2464:	1166      	lrw      	r3, 0x20000050	// 24fc <ADC12_Configure_VREF_Selecte+0x174>
    2466:	9340      	ld.w      	r2, (r3, 0x0)
    2468:	9264      	ld.w      	r3, (r2, 0x10)
    246a:	68c5      	andn      	r3, r1
    246c:	3ba6      	bseti      	r3, 6
    246e:	3ba9      	bseti      	r3, 9
    2470:	0793      	br      	0x2396	// 2396 <ADC12_Configure_VREF_Selecte+0xe>
	else if(ADC12_VREFP_X_VREFN_X==ADC12_VREFP_FVR2048_VREFN_EXIT)
    2472:	3848      	cmpnei      	r0, 8
    2474:	0818      	bt      	0x24a4	// 24a4 <ADC12_Configure_VREF_Selecte+0x11c>
		GPIOA0->CONLR = (GPIOA0->CONLR&0XFFFF0FFF)  | 0x0000B000;	
    2476:	1164      	lrw      	r3, 0x2000004c	// 2504 <ADC12_Configure_VREF_Selecte+0x17c>
    2478:	31f0      	movi      	r1, 240
    247a:	9340      	ld.w      	r2, (r3, 0x0)
    247c:	9260      	ld.w      	r3, (r2, 0x0)
    247e:	4128      	lsli      	r1, r1, 8
    2480:	68c5      	andn      	r3, r1
    2482:	31b0      	movi      	r1, 176
    2484:	4128      	lsli      	r1, r1, 8
    2486:	6cc4      	or      	r3, r1
    2488:	b260      	st.w      	r3, (r2, 0x0)
		GPIOA0->CONLR = (GPIOA0->CONLR&0XFFFFF0FF)  | 0x00000800;
    248a:	31f0      	movi      	r1, 240
    248c:	9260      	ld.w      	r3, (r2, 0x0)
    248e:	4124      	lsli      	r1, r1, 4
    2490:	68c5      	andn      	r3, r1
    2492:	3bab      	bseti      	r3, 11
    2494:	b260      	st.w      	r3, (r2, 0x0)
		ADC0->CR=(ADC0->CR&0xfcfefc3f)|(0x0A<<6)|(0X01<<24)|(0X00<<25);			
    2496:	103d      	lrw      	r1, 0x30103c0	// 2508 <ADC12_Configure_VREF_Selecte+0x180>
    2498:	1079      	lrw      	r3, 0x20000050	// 24fc <ADC12_Configure_VREF_Selecte+0x174>
    249a:	9340      	ld.w      	r2, (r3, 0x0)
    249c:	9264      	ld.w      	r3, (r2, 0x10)
    249e:	68c5      	andn      	r3, r1
    24a0:	103d      	lrw      	r1, 0x1000280	// 2514 <ADC12_Configure_VREF_Selecte+0x18c>
    24a2:	07af      	br      	0x2400	// 2400 <ADC12_Configure_VREF_Selecte+0x78>
	else if(ADC12_VREFP_X_VREFN_X==ADC12_VREFP_FVR4096_VREFN_EXIT)
    24a4:	3849      	cmpnei      	r0, 9
    24a6:	0818      	bt      	0x24d6	// 24d6 <ADC12_Configure_VREF_Selecte+0x14e>
		GPIOA0->CONLR = (GPIOA0->CONLR&0XFFFF0FFF)  | 0x0000B000;	
    24a8:	1077      	lrw      	r3, 0x2000004c	// 2504 <ADC12_Configure_VREF_Selecte+0x17c>
    24aa:	31f0      	movi      	r1, 240
    24ac:	9340      	ld.w      	r2, (r3, 0x0)
    24ae:	9260      	ld.w      	r3, (r2, 0x0)
    24b0:	4128      	lsli      	r1, r1, 8
    24b2:	68c5      	andn      	r3, r1
    24b4:	31b0      	movi      	r1, 176
    24b6:	4128      	lsli      	r1, r1, 8
    24b8:	6cc4      	or      	r3, r1
    24ba:	b260      	st.w      	r3, (r2, 0x0)
		GPIOA0->CONLR = (GPIOA0->CONLR&0XFFFFF0FF)  | 0x00000800;
    24bc:	31f0      	movi      	r1, 240
    24be:	9260      	ld.w      	r3, (r2, 0x0)
    24c0:	4124      	lsli      	r1, r1, 4
    24c2:	68c5      	andn      	r3, r1
    24c4:	3bab      	bseti      	r3, 11
    24c6:	b260      	st.w      	r3, (r2, 0x0)
		ADC0->CR=(ADC0->CR&0xfcfefc3f)|(0x0B<<6)|(0X01<<24)|(0X01<<25);	
    24c8:	1030      	lrw      	r1, 0x30103c0	// 2508 <ADC12_Configure_VREF_Selecte+0x180>
    24ca:	106d      	lrw      	r3, 0x20000050	// 24fc <ADC12_Configure_VREF_Selecte+0x174>
    24cc:	9340      	ld.w      	r2, (r3, 0x0)
    24ce:	9264      	ld.w      	r3, (r2, 0x10)
    24d0:	68c5      	andn      	r3, r1
    24d2:	1032      	lrw      	r1, 0x30002c0	// 2518 <ADC12_Configure_VREF_Selecte+0x190>
    24d4:	0796      	br      	0x2400	// 2400 <ADC12_Configure_VREF_Selecte+0x78>
	else if(ADC12_VREFP_X_VREFN_X==ADC12_VREFP_INTVREF1000_VREFN_EXIT)
    24d6:	384b      	cmpnei      	r0, 11
    24d8:	0b60      	bt      	0x2398	// 2398 <ADC12_Configure_VREF_Selecte+0x10>
		GPIOA0->CONLR = (GPIOA0->CONLR&0XFFFF0FFF)  | 0x0000B000;					
    24da:	106b      	lrw      	r3, 0x2000004c	// 2504 <ADC12_Configure_VREF_Selecte+0x17c>
    24dc:	32f0      	movi      	r2, 240
    24de:	9320      	ld.w      	r1, (r3, 0x0)
    24e0:	9160      	ld.w      	r3, (r1, 0x0)
    24e2:	4248      	lsli      	r2, r2, 8
    24e4:	68c9      	andn      	r3, r2
    24e6:	32b0      	movi      	r2, 176
    24e8:	4248      	lsli      	r2, r2, 8
    24ea:	6cc8      	or      	r3, r2
    24ec:	b160      	st.w      	r3, (r1, 0x0)
		ADC0->CR=(ADC0->CR&0xfffefc3f)|(0x0C<<6)|(0X00<<16)|(0X02<<17);	
    24ee:	1029      	lrw      	r1, 0x503c0	// 2510 <ADC12_Configure_VREF_Selecte+0x188>
    24f0:	1063      	lrw      	r3, 0x20000050	// 24fc <ADC12_Configure_VREF_Selecte+0x174>
    24f2:	9340      	ld.w      	r2, (r3, 0x0)
    24f4:	9264      	ld.w      	r3, (r2, 0x10)
    24f6:	68c5      	andn      	r3, r1
    24f8:	1029      	lrw      	r1, 0x40300	// 251c <ADC12_Configure_VREF_Selecte+0x194>
    24fa:	0783      	br      	0x2400	// 2400 <ADC12_Configure_VREF_Selecte+0x78>
    24fc:	20000050 	.long	0x20000050
    2500:	000103c0 	.long	0x000103c0
    2504:	2000004c 	.long	0x2000004c
    2508:	030103c0 	.long	0x030103c0
    250c:	030000c0 	.long	0x030000c0
    2510:	000503c0 	.long	0x000503c0
    2514:	01000280 	.long	0x01000280
    2518:	030002c0 	.long	0x030002c0
    251c:	00040300 	.long	0x00040300

Disassembly of section .text.ADC12_ConversionChannel_Config:

00002520 <ADC12_ConversionChannel_Config>:
//ADC12_ADCINX:ADC12_ADCIN0~ADC12_ADCIN17,ADC12_INTVREF,ADC12_DIV4_VDD,ADC12_VSS
//ReturnValue:NONE
/*************************************************************/ 
void ADC12_ConversionChannel_Config(ADC12_InputSet_TypeDef ADC12_ADCINX ,
						ADC12_CV_RepeatNum_TypeDef CV_RepeatTime, ADC12_Control_TypeDef AVG_Set, U8_T SEQx)
{
    2520:	14d4      	push      	r4-r7, r15
    2522:	1421      	subi      	r14, r14, 4
    2524:	b840      	st.w      	r2, (r14, 0x0)
    2526:	6d43      	mov      	r5, r0
	U8_T i;
	for(i=0;i<15;i++)
	{
		ADC0->SEQ[i] &=~(0x01<<7);
    2528:	125b      	lrw      	r2, 0x20000050	// 2694 <ADC12_ConversionChannel_Config+0x174>
    252a:	92c0      	ld.w      	r6, (r2, 0x0)
    252c:	3200      	movi      	r2, 0
    252e:	4202      	lsli      	r0, r2, 2
    2530:	6018      	addu      	r0, r6
    2532:	908c      	ld.w      	r4, (r0, 0x30)
    2534:	2200      	addi      	r2, 1
    2536:	3c87      	bclri      	r4, 7
	for(i=0;i<15;i++)
    2538:	3a4f      	cmpnei      	r2, 15
		ADC0->SEQ[i] &=~(0x01<<7);
    253a:	b08c      	st.w      	r4, (r0, 0x30)
	for(i=0;i<15;i++)
    253c:	0bf9      	bt      	0x252e	// 252e <ADC12_ConversionChannel_Config+0xe>
	}
	switch(ADC12_ADCINX)
    253e:	3d0f      	cmphsi      	r5, 16
    2540:	0825      	bt      	0x258a	// 258a <ADC12_ConversionChannel_Config+0x6a>
    2542:	6c17      	mov      	r0, r5
    2544:	1255      	lrw      	r2, 0x2000004c	// 2698 <ADC12_ConversionChannel_Config+0x178>
    2546:	1296      	lrw      	r4, 0x20000048	// 269c <ADC12_ConversionChannel_Config+0x17c>
    2548:	e3fff3da 	bsr      	0xcfc	// cfc <___gnu_csky_case_uqi>
    254c:	322c1408 	.long	0x322c1408
    2550:	4d474039 	.long	0x4d474039
    2554:	756d6559 	.long	0x756d6559
    2558:	9990877e 	.long	0x9990877e
	{
		case 0:	
			GPIOA0->CONLR = (GPIOA0->CONLR&0XFFFFFFFF)  | 0x00000000;							//ADC0 PB0.1
    255c:	9240      	ld.w      	r2, (r2, 0x0)
    255e:	9200      	ld.w      	r0, (r2, 0x0)
    2560:	b200      	st.w      	r0, (r2, 0x0)
			GPIOA0->CONHR = (GPIOA0->CONHR&0XFFFFFFFF)  | 0x00000000;	
    2562:	9201      	ld.w      	r0, (r2, 0x4)
    2564:	b201      	st.w      	r0, (r2, 0x4)
			GPIOB0->CONLR = (GPIOB0->CONLR&0XFFFFFF0F)  | 0x00000010;			
    2566:	9400      	ld.w      	r0, (r4, 0x0)
    2568:	9040      	ld.w      	r2, (r0, 0x0)
    256a:	34f0      	movi      	r4, 240
    256c:	6891      	andn      	r2, r4
    256e:	3aa4      	bseti      	r2, 4
			GPIOB0->CONLR = (GPIOB0->CONLR&0XFFFFFFFF)  | 0x00000000;		
			break;
		case 15:
			GPIOA0->CONLR = (GPIOA0->CONLR&0XFFFFFFFF)  | 0x00000000;							//ADC15 PB0.0
			GPIOA0->CONHR = (GPIOA0->CONHR&0XFFFFFFFF)  | 0x00000000;	
			GPIOB0->CONLR = (GPIOB0->CONLR&0XFFFFFFF0)  | 0x00000001;		
    2570:	b040      	st.w      	r2, (r0, 0x0)
			break;
    2572:	040c      	br      	0x258a	// 258a <ADC12_ConversionChannel_Config+0x6a>
			GPIOA0->CONLR = (GPIOA0->CONLR&0XFFFFFFF0)  | 0x00000001;							//ADC1 PA0.0
    2574:	9200      	ld.w      	r0, (r2, 0x0)
    2576:	9040      	ld.w      	r2, (r0, 0x0)
    2578:	370f      	movi      	r7, 15
    257a:	689d      	andn      	r2, r7
    257c:	3aa0      	bseti      	r2, 0
			GPIOA0->CONLR = (GPIOA0->CONLR&0X0FFFFFFF)  | 0x10000000;							//ADC6 PA0.7
    257e:	b040      	st.w      	r2, (r0, 0x0)
			GPIOA0->CONHR = (GPIOA0->CONHR&0XFFFFFFFF)  | 0x00000000;	
    2580:	9041      	ld.w      	r2, (r0, 0x4)
			GPIOA0->CONHR = (GPIOA0->CONHR&0XFF0FFFFF)  | 0x00100000;	
    2582:	b041      	st.w      	r2, (r0, 0x4)
			GPIOB0->CONLR = (GPIOB0->CONLR&0XFFFFFFFF)  | 0x00000000;		
    2584:	9440      	ld.w      	r2, (r4, 0x0)
    2586:	9200      	ld.w      	r0, (r2, 0x0)
    2588:	b200      	st.w      	r0, (r2, 0x0)
    258a:	4362      	lsli      	r3, r3, 2
    258c:	618c      	addu      	r6, r3
		//case 27: break;
		case 0x1Cul: break;
		case 0x1Dul: break;
		case 0x1Eul: break;
	}
	ADC0->SEQ[SEQx] = ADC0->SEQ[SEQx] & 0;
    258e:	966c      	ld.w      	r3, (r6, 0x30)
    2590:	3300      	movi      	r3, 0
    2592:	b66c      	st.w      	r3, (r6, 0x30)
	ADC0->SEQ[SEQx] = ADC0->SEQ[SEQx] | ADC12_ADCINX  | CV_RepeatTime | AVG_Set;
    2594:	9860      	ld.w      	r3, (r14, 0x0)
    2596:	6c4c      	or      	r1, r3
    2598:	964c      	ld.w      	r2, (r6, 0x30)
    259a:	6d44      	or      	r5, r1
    259c:	6d48      	or      	r5, r2
    259e:	b6ac      	st.w      	r5, (r6, 0x30)
}
    25a0:	1401      	addi      	r14, r14, 4
    25a2:	1494      	pop      	r4-r7, r15
			GPIOA0->CONLR = (GPIOA0->CONLR&0XFFFFFF0F)  | 0x00000010;							//ADC2 PA0.1
    25a4:	9200      	ld.w      	r0, (r2, 0x0)
    25a6:	9040      	ld.w      	r2, (r0, 0x0)
    25a8:	37f0      	movi      	r7, 240
    25aa:	689d      	andn      	r2, r7
    25ac:	3aa4      	bseti      	r2, 4
    25ae:	07e8      	br      	0x257e	// 257e <ADC12_ConversionChannel_Config+0x5e>
			GPIOA0->CONLR = (GPIOA0->CONLR&0XFFFF0FFF)  | 0x00001000;							//ADC3 PA0.3
    25b0:	9200      	ld.w      	r0, (r2, 0x0)
    25b2:	37f0      	movi      	r7, 240
    25b4:	9040      	ld.w      	r2, (r0, 0x0)
    25b6:	47e8      	lsli      	r7, r7, 8
    25b8:	689d      	andn      	r2, r7
    25ba:	3aac      	bseti      	r2, 12
    25bc:	07e1      	br      	0x257e	// 257e <ADC12_ConversionChannel_Config+0x5e>
			GPIOA0->CONLR = (GPIOA0->CONLR&0XFF0FFFFF)  | 0x00100000;							//ADC4 PA0.5
    25be:	9200      	ld.w      	r0, (r2, 0x0)
    25c0:	37f0      	movi      	r7, 240
    25c2:	9040      	ld.w      	r2, (r0, 0x0)
    25c4:	47f0      	lsli      	r7, r7, 16
    25c6:	689d      	andn      	r2, r7
    25c8:	3ab4      	bseti      	r2, 20
    25ca:	07da      	br      	0x257e	// 257e <ADC12_ConversionChannel_Config+0x5e>
			GPIOA0->CONLR = (GPIOA0->CONLR&0XF0FFFFFF)  | 0x01000000;							//ADC5 PA0.6
    25cc:	9200      	ld.w      	r0, (r2, 0x0)
    25ce:	37f0      	movi      	r7, 240
    25d0:	9040      	ld.w      	r2, (r0, 0x0)
    25d2:	47f4      	lsli      	r7, r7, 20
    25d4:	689d      	andn      	r2, r7
    25d6:	3ab8      	bseti      	r2, 24
    25d8:	07d3      	br      	0x257e	// 257e <ADC12_ConversionChannel_Config+0x5e>
			GPIOA0->CONLR = (GPIOA0->CONLR&0X0FFFFFFF)  | 0x10000000;							//ADC6 PA0.7
    25da:	9200      	ld.w      	r0, (r2, 0x0)
    25dc:	9040      	ld.w      	r2, (r0, 0x0)
    25de:	4244      	lsli      	r2, r2, 4
    25e0:	4a44      	lsri      	r2, r2, 4
    25e2:	3abc      	bseti      	r2, 28
    25e4:	07cd      	br      	0x257e	// 257e <ADC12_ConversionChannel_Config+0x5e>
			GPIOA0->CONLR = (GPIOA0->CONLR&0XFFFFFFFF)  | 0x00000000;							//ADC7 PB0.2
    25e6:	9240      	ld.w      	r2, (r2, 0x0)
    25e8:	9200      	ld.w      	r0, (r2, 0x0)
    25ea:	b200      	st.w      	r0, (r2, 0x0)
			GPIOA0->CONHR = (GPIOA0->CONHR&0XFFFFFFFF)  | 0x00000000;	
    25ec:	9201      	ld.w      	r0, (r2, 0x4)
    25ee:	b201      	st.w      	r0, (r2, 0x4)
			GPIOB0->CONLR = (GPIOB0->CONLR&0XFFFFF0FF)  | 0x00000100;
    25f0:	9400      	ld.w      	r0, (r4, 0x0)
    25f2:	34f0      	movi      	r4, 240
    25f4:	9040      	ld.w      	r2, (r0, 0x0)
    25f6:	4484      	lsli      	r4, r4, 4
    25f8:	6891      	andn      	r2, r4
    25fa:	3aa8      	bseti      	r2, 8
    25fc:	07ba      	br      	0x2570	// 2570 <ADC12_ConversionChannel_Config+0x50>
			GPIOA0->CONLR = (GPIOA0->CONLR&0XFFFFFFFF)  | 0x00000000;							//ADC8 PB0.3
    25fe:	9240      	ld.w      	r2, (r2, 0x0)
    2600:	9200      	ld.w      	r0, (r2, 0x0)
    2602:	b200      	st.w      	r0, (r2, 0x0)
			GPIOA0->CONHR = (GPIOA0->CONHR&0XFFFFFFFF)  | 0x00000000;	
    2604:	9201      	ld.w      	r0, (r2, 0x4)
    2606:	b201      	st.w      	r0, (r2, 0x4)
			GPIOB0->CONLR = (GPIOB0->CONLR&0XFFFF0FFF)  | 0x00001000;
    2608:	9400      	ld.w      	r0, (r4, 0x0)
    260a:	34f0      	movi      	r4, 240
    260c:	9040      	ld.w      	r2, (r0, 0x0)
    260e:	4488      	lsli      	r4, r4, 8
    2610:	6891      	andn      	r2, r4
    2612:	3aac      	bseti      	r2, 12
    2614:	07ae      	br      	0x2570	// 2570 <ADC12_ConversionChannel_Config+0x50>
			GPIOA0->CONLR = (GPIOA0->CONLR&0XFFFFFFFF)  | 0x00000000;							//ADC9 PA0.8
    2616:	9200      	ld.w      	r0, (r2, 0x0)
    2618:	9040      	ld.w      	r2, (r0, 0x0)
    261a:	b040      	st.w      	r2, (r0, 0x0)
			GPIOA0->CONHR = (GPIOA0->CONHR&0XFFFFFFF0)  | 0x00000001;	
    261c:	9041      	ld.w      	r2, (r0, 0x4)
    261e:	370f      	movi      	r7, 15
    2620:	689d      	andn      	r2, r7
    2622:	3aa0      	bseti      	r2, 0
    2624:	07af      	br      	0x2582	// 2582 <ADC12_ConversionChannel_Config+0x62>
			GPIOA0->CONLR = (GPIOA0->CONLR&0XFFFFFFFF)  | 0x00000000;							//ADC10 PA0.9
    2626:	9200      	ld.w      	r0, (r2, 0x0)
    2628:	9040      	ld.w      	r2, (r0, 0x0)
    262a:	b040      	st.w      	r2, (r0, 0x0)
			GPIOA0->CONHR = (GPIOA0->CONHR&0XFFFFFF0F)  | 0x00000010;	
    262c:	9041      	ld.w      	r2, (r0, 0x4)
    262e:	37f0      	movi      	r7, 240
    2630:	689d      	andn      	r2, r7
    2632:	3aa4      	bseti      	r2, 4
    2634:	07a7      	br      	0x2582	// 2582 <ADC12_ConversionChannel_Config+0x62>
			GPIOA0->CONLR = (GPIOA0->CONLR&0XFFFFFFFF)  | 0x00000000;							//ADC11 PA0.10
    2636:	9200      	ld.w      	r0, (r2, 0x0)
    2638:	9040      	ld.w      	r2, (r0, 0x0)
    263a:	b040      	st.w      	r2, (r0, 0x0)
			GPIOA0->CONHR = (GPIOA0->CONHR&0XFFFFF0FF)  | 0x00000100;	
    263c:	37f0      	movi      	r7, 240
    263e:	9041      	ld.w      	r2, (r0, 0x4)
    2640:	47e4      	lsli      	r7, r7, 4
    2642:	689d      	andn      	r2, r7
    2644:	3aa8      	bseti      	r2, 8
    2646:	079e      	br      	0x2582	// 2582 <ADC12_ConversionChannel_Config+0x62>
			GPIOA0->CONLR = (GPIOA0->CONLR&0XFFFFFFFF)  | 0x00000000;							//ADC12 PA0.11
    2648:	9200      	ld.w      	r0, (r2, 0x0)
    264a:	9040      	ld.w      	r2, (r0, 0x0)
    264c:	b040      	st.w      	r2, (r0, 0x0)
			GPIOA0->CONHR = (GPIOA0->CONHR&0XFFFF0FFF)  | 0x00001000;	
    264e:	37f0      	movi      	r7, 240
    2650:	9041      	ld.w      	r2, (r0, 0x4)
    2652:	47e8      	lsli      	r7, r7, 8
    2654:	689d      	andn      	r2, r7
    2656:	3aac      	bseti      	r2, 12
    2658:	0795      	br      	0x2582	// 2582 <ADC12_ConversionChannel_Config+0x62>
			GPIOA0->CONLR = (GPIOA0->CONLR&0XFFFFFFFF)  | 0x00000000;							//ADC13 PA0.12
    265a:	9200      	ld.w      	r0, (r2, 0x0)
    265c:	9040      	ld.w      	r2, (r0, 0x0)
    265e:	b040      	st.w      	r2, (r0, 0x0)
			GPIOA0->CONHR = (GPIOA0->CONHR&0XFFF0FFFF)  | 0x00010000;	
    2660:	37f0      	movi      	r7, 240
    2662:	9041      	ld.w      	r2, (r0, 0x4)
    2664:	47ec      	lsli      	r7, r7, 12
    2666:	689d      	andn      	r2, r7
    2668:	3ab0      	bseti      	r2, 16
    266a:	078c      	br      	0x2582	// 2582 <ADC12_ConversionChannel_Config+0x62>
			GPIOA0->CONLR = (GPIOA0->CONLR&0XFFFFFFFF)  | 0x00000000;							//ADC14 PA0.13	
    266c:	9200      	ld.w      	r0, (r2, 0x0)
    266e:	9040      	ld.w      	r2, (r0, 0x0)
    2670:	b040      	st.w      	r2, (r0, 0x0)
			GPIOA0->CONHR = (GPIOA0->CONHR&0XFF0FFFFF)  | 0x00100000;	
    2672:	37f0      	movi      	r7, 240
    2674:	9041      	ld.w      	r2, (r0, 0x4)
    2676:	47f0      	lsli      	r7, r7, 16
    2678:	689d      	andn      	r2, r7
    267a:	3ab4      	bseti      	r2, 20
    267c:	0783      	br      	0x2582	// 2582 <ADC12_ConversionChannel_Config+0x62>
			GPIOA0->CONLR = (GPIOA0->CONLR&0XFFFFFFFF)  | 0x00000000;							//ADC15 PB0.0
    267e:	9240      	ld.w      	r2, (r2, 0x0)
    2680:	9200      	ld.w      	r0, (r2, 0x0)
    2682:	b200      	st.w      	r0, (r2, 0x0)
			GPIOA0->CONHR = (GPIOA0->CONHR&0XFFFFFFFF)  | 0x00000000;	
    2684:	9201      	ld.w      	r0, (r2, 0x4)
    2686:	b201      	st.w      	r0, (r2, 0x4)
			GPIOB0->CONLR = (GPIOB0->CONLR&0XFFFFFFF0)  | 0x00000001;		
    2688:	9400      	ld.w      	r0, (r4, 0x0)
    268a:	9040      	ld.w      	r2, (r0, 0x0)
    268c:	340f      	movi      	r4, 15
    268e:	6891      	andn      	r2, r4
    2690:	3aa0      	bseti      	r2, 0
    2692:	076f      	br      	0x2570	// 2570 <ADC12_ConversionChannel_Config+0x50>
    2694:	20000050 	.long	0x20000050
    2698:	2000004c 	.long	0x2000004c
    269c:	20000048 	.long	0x20000048

Disassembly of section .text.delay_nms:

000026a0 <delay_nms>:
//software delay
//EntryParameter:NONE
//ReturnValue:NONE
/*************************************************************/	
void delay_nms(unsigned int t)
{
    26a0:	14d0      	push      	r15
    26a2:	1423      	subi      	r14, r14, 12
    volatile unsigned int i,j ,k=0;
    j = 50 * t;
    26a4:	3232      	movi      	r2, 50
    volatile unsigned int i,j ,k=0;
    26a6:	3300      	movi      	r3, 0
    j = 50 * t;
    26a8:	7c08      	mult      	r0, r2
    volatile unsigned int i,j ,k=0;
    26aa:	b862      	st.w      	r3, (r14, 0x8)
    j = 50 * t;
    26ac:	b801      	st.w      	r0, (r14, 0x4)
    for ( i = 0; i < j; i++ )
    26ae:	b860      	st.w      	r3, (r14, 0x0)
    26b0:	9840      	ld.w      	r2, (r14, 0x0)
    26b2:	9861      	ld.w      	r3, (r14, 0x4)
    26b4:	64c8      	cmphs      	r2, r3
    26b6:	0c03      	bf      	0x26bc	// 26bc <delay_nms+0x1c>
    {
        k++;
		SYSCON_IWDCNT_Reload(); 
    }
}
    26b8:	1403      	addi      	r14, r14, 12
    26ba:	1490      	pop      	r15
        k++;
    26bc:	9862      	ld.w      	r3, (r14, 0x8)
    26be:	2300      	addi      	r3, 1
    26c0:	b862      	st.w      	r3, (r14, 0x8)
		SYSCON_IWDCNT_Reload(); 
    26c2:	e3fffb0f 	bsr      	0x1ce0	// 1ce0 <SYSCON_IWDCNT_Reload>
    for ( i = 0; i < j; i++ )
    26c6:	9860      	ld.w      	r3, (r14, 0x0)
    26c8:	2300      	addi      	r3, 1
    26ca:	07f2      	br      	0x26ae	// 26ae <delay_nms+0xe>

Disassembly of section .text.SYSCON_CONFIG:

000026cc <SYSCON_CONFIG>:
//syscon Functions
//EntryParameter:NONE
//ReturnValue:NONE
/*************************************************************/
void SYSCON_CONFIG(void)
{
    26cc:	14d0      	push      	r15
    26ce:	1421      	subi      	r14, r14, 4
//------SYSTEM CLK AND PCLK FUNTION---------------------------/
	SYSCON_RST_VALUE();                                                         //SYSCON all register clr
    26d0:	e3fffa4e 	bsr      	0x1b6c	// 1b6c <SYSCON_RST_VALUE>
	SYSCON_General_CMD(ENABLE,ENDIS_ISOSC);										//SYSCON enable/disable clock source
    26d4:	3101      	movi      	r1, 1
    26d6:	3001      	movi      	r0, 1
    26d8:	e3fffa76 	bsr      	0x1bc4	// 1bc4 <SYSCON_General_CMD>
	//EMOSC_OSTR_Config(0XAD,0X1f,EM_LFSEL_EN,EM_FLEN_EN,EM_FLSEL_10ns);		//EM_CNT=0X3FF,0xAD(36K),EM_GM=0,Low F modedisable,EM filter disable,if enable,cont set 5ns
	//SYSCON_General_CMD(ENABLE,ENDIS_EMOSC);
	SYSCON_HFOSC_SELECTE(HFOSC_SELECTE_48M);									//HFOSC selected 48MHz
    26dc:	3000      	movi      	r0, 0
    26de:	e3fffacf 	bsr      	0x1c7c	// 1c7c <SYSCON_HFOSC_SELECTE>
	SystemCLK_HCLKDIV_PCLKDIV_Config(SYSCLK_HFOSC,HCLK_DIV_1,PCLK_DIV_1,HFOSC_48M);//system clock set, Hclk div ,Pclk div  set system clock=SystemCLK/Hclk div/Pclk div
    26e2:	3180      	movi      	r1, 128
    26e4:	3308      	movi      	r3, 8
    26e6:	3200      	movi      	r2, 0
    26e8:	4121      	lsli      	r1, r1, 1
    26ea:	3002      	movi      	r0, 2
    26ec:	e3fffa84 	bsr      	0x1bf4	// 1bf4 <SystemCLK_HCLKDIV_PCLKDIV_Config>
//------------  WDT FUNTION  --------------------------------/
    SYSCON_IWDCNT_Config(IWDT_TIME_4S,IWDT_INTW_DIV_7);      					//WDT TIME 1s,WDT alarm interrupt time=1s-1s*1/8=0.875S
    26f0:	30c0      	movi      	r0, 192
    26f2:	3118      	movi      	r1, 24
    26f4:	4003      	lsli      	r0, r0, 3
    26f6:	e3fffaff 	bsr      	0x1cf4	// 1cf4 <SYSCON_IWDCNT_Config>
    SYSCON_WDT_CMD(ENABLE);                                                  	//enable/disable WDT		
    26fa:	3001      	movi      	r0, 1
    26fc:	e3fffad4 	bsr      	0x1ca4	// 1ca4 <SYSCON_WDT_CMD>
    SYSCON_IWDCNT_Reload();                                                   	//reload WDT
    2700:	e3fffaf0 	bsr      	0x1ce0	// 1ce0 <SYSCON_IWDCNT_Reload>
	IWDT_Int_Enable();
    2704:	e3fffb22 	bsr      	0x1d48	// 1d48 <IWDT_Int_Enable>
//------------  WWDT FUNTION  --------------------------------/
	WWDT_CNT_Load(0xFF);
    2708:	30ff      	movi      	r0, 255
    270a:	e3fffbd7 	bsr      	0x1eb8	// 1eb8 <WWDT_CNT_Load>
	WWDT_CONFIG(PCLK_4096_DIV0,0xFF,WWDT_DBGDIS);
    270e:	3200      	movi      	r2, 0
    2710:	31ff      	movi      	r1, 255
    2712:	3000      	movi      	r0, 0
    2714:	e3fffbc6 	bsr      	0x1ea0	// 1ea0 <WWDT_CONFIG>
	WWDT_Int_Config(ENABLE);													
    2718:	3001      	movi      	r0, 1
    271a:	e3fffbd7 	bsr      	0x1ec8	// 1ec8 <WWDT_Int_Config>
	//WWDT_CMD(ENABLE);															//enable wwdt
//------------  CLO Output --------------------------------/	
	//SYSCON_CLO_CONFIG(CLO_PA08);												//CLO output setting
	//SYSCON_CLO_SRC_SET(CLO_HFCLK,CLO_DIV16);									//CLO output clock and div
//------------  LVD FUNTION  --------------------------------/ 
    SYSCON_LVD_Config(ENABLE_LVDEN,INTDET_LVL_3_9V,RSTDET_LVL_1_9V,ENABLE_LVD_INT,INTDET_POL_fall);   //LVD LVR Enable/Disable
    271e:	3340      	movi      	r3, 64
    2720:	b860      	st.w      	r3, (r14, 0x0)
    2722:	31c0      	movi      	r1, 192
    2724:	3380      	movi      	r3, 128
    2726:	4364      	lsli      	r3, r3, 4
    2728:	3200      	movi      	r2, 0
    272a:	4123      	lsli      	r1, r1, 3
    272c:	3000      	movi      	r0, 0
    272e:	e3fffaef 	bsr      	0x1d0c	// 1d0c <SYSCON_LVD_Config>
    LVD_Int_Enable();	
    2732:	e3fffafd 	bsr      	0x1d2c	// 1d2c <LVD_Int_Enable>
//------------  SYSCON Vector  --------------------------------/ 	
	SYSCON_Int_Enable();    														//SYSCON VECTOR
    2736:	e3fffb37 	bsr      	0x1da4	// 1da4 <SYSCON_Int_Enable>
	//SYSCON_WakeUp_Enable();    													//Enable WDT wakeup INT
//------------------------------------------------------------/
//OSC CLOCK Calibration
//------------------------------------------------------------/	
	std_clk_calib_source(CLK_ISOSC_27K);
    273a:	3000      	movi      	r0, 0
    273c:	e000112e 	bsr      	0x4998	// 4998 <std_clk_calib_source>
	std_clk_calib(CLK_HFOSC_48M);												//Select the same clock source as the system
    2740:	3000      	movi      	r0, 0
    2742:	e0001143 	bsr      	0x49c8	// 49c8 <std_clk_calib>
	
}
    2746:	1401      	addi      	r14, r14, 4
    2748:	1490      	pop      	r15

Disassembly of section .text.APT32F102_init:

0000274c <APT32F102_init>:
/*********************************************************************************/
/*********************************************************************************/  
/*********************************************************************************/
extern void systick_delay_ms(unsigned int nms);
void APT32F102_init(void) 
{
    274c:	14d0      	push      	r15
//------------------------------------------------------------/
//Peripheral clock enable and disable
//EntryParameter:NONE
//ReturnValue:NONE
//------------------------------------------------------------/
    SYSCON->PCER0=0xFFFFFFF;                                        //PCLK Enable
    274e:	106a      	lrw      	r3, 0x2000005c	// 2774 <APT32F102_init+0x28>
    SYSCON->PCER1=0xFFFFFFF;                                        //PCLK Enable
    while(!(SYSCON->PCSR0&0x1));                                    //Wait PCLK enabled	
    2750:	3101      	movi      	r1, 1
    SYSCON->PCER0=0xFFFFFFF;                                        //PCLK Enable
    2752:	9340      	ld.w      	r2, (r3, 0x0)
    2754:	1069      	lrw      	r3, 0xfffffff	// 2778 <APT32F102_init+0x2c>
    2756:	b26a      	st.w      	r3, (r2, 0x28)
    SYSCON->PCER1=0xFFFFFFF;                                        //PCLK Enable
    2758:	b26d      	st.w      	r3, (r2, 0x34)
    while(!(SYSCON->PCSR0&0x1));                                    //Wait PCLK enabled	
    275a:	926c      	ld.w      	r3, (r2, 0x30)
    275c:	68c4      	and      	r3, r1
    275e:	3b40      	cmpnei      	r3, 0
    2760:	0ffd      	bf      	0x275a	// 275a <APT32F102_init+0xe>
//------------------------------------------------------------/
//ISOSC/IMOSC/EMOSC/SYSCLK/IWDT/LVD/EM_CMFAIL/EM_CMRCV/CMD_ERR OSC stable interrupt
//EntryParameter:NONE
//ReturnValue:NONE
//------------------------------------------------------------/
    SYSCON_CONFIG();                                                 //syscon  initial
    2762:	e3ffffb5 	bsr      	0x26cc	// 26cc <SYSCON_CONFIG>
	CK_CPU_EnAllNormalIrq();                                         //enable all IRQ
    2766:	e00004b5 	bsr      	0x30d0	// 30d0 <CK_CPU_EnAllNormalIrq>
	//SYSCON_INT_Priority();										 //initial all Priority=0xC0
	//Set_INT_Priority(BT0_IRQ,0);									 //0:set int priority 1st

	systick_delay_ms(3000);				// 延时3s,防止烧录引脚锁住
    276a:	1005      	lrw      	r0, 0xbb8	// 277c <APT32F102_init+0x30>
    276c:	e0000564 	bsr      	0x3234	// 3234 <systick_delay_ms>
	// UART1_CONFIG();                                               //UART1 initial 
	//UART2_CONFIG();                                               //UART2 initial 
	// ADC12_CONFIG();                                               //ADC initial 
	//TK_CONFIG();													//Touch Key initial
	
}
    2770:	1490      	pop      	r15
    2772:	0000      	bkpt
    2774:	2000005c 	.long	0x2000005c
    2778:	0fffffff 	.long	0x0fffffff
    277c:	00000bb8 	.long	0x00000bb8

Disassembly of section .text.SYSCONIntHandler:

00002780 <SYSCONIntHandler>:
//SYSCON Interrupt
//EntryParameter:NONE
//ReturnValue:NONE
/*************************************************************/
void SYSCONIntHandler(void) 
{
    2780:	1460      	nie
    2782:	1462      	ipush
    // ISR content ...
	nop;
    2784:	6c03      	mov      	r0, r0
	if((SYSCON->MISR&ISOSC_ST)==ISOSC_ST)				//ISOSC stable interrupt
    2786:	117c      	lrw      	r3, 0x2000005c	// 2874 <SYSCONIntHandler+0xf4>
    2788:	3280      	movi      	r2, 128
    278a:	9360      	ld.w      	r3, (r3, 0x0)
    278c:	60c8      	addu      	r3, r2
    278e:	9323      	ld.w      	r1, (r3, 0xc)
    2790:	3001      	movi      	r0, 1
    2792:	6840      	and      	r1, r0
    2794:	3940      	cmpnei      	r1, 0
    2796:	0c04      	bf      	0x279e	// 279e <SYSCONIntHandler+0x1e>
	{
		SYSCON->ICR = EMOSC_ST;
	} 
	else if((SYSCON->MISR&HFOSC_ST)==HFOSC_ST)			//HFOSC stable interrupt
	{
		SYSCON->ICR = HFOSC_ST;
    2798:	b301      	st.w      	r0, (r3, 0x4)
	}
	else if((SYSCON->MISR&CMD_ERR_ST)==CMD_ERR_ST)		//Command error interrupt
	{
		SYSCON->ICR = CMD_ERR_ST;
	}
}
    279a:	1463      	ipop
    279c:	1461      	nir
	else if((SYSCON->MISR&IMOSC_ST)==IMOSC_ST)			//IMOSC stable interrupt
    279e:	9323      	ld.w      	r1, (r3, 0xc)
    27a0:	3002      	movi      	r0, 2
    27a2:	6840      	and      	r1, r0
    27a4:	3940      	cmpnei      	r1, 0
    27a6:	0bf9      	bt      	0x2798	// 2798 <SYSCONIntHandler+0x18>
	else if((SYSCON->MISR&EMOSC_ST)==EMOSC_ST)			//EMOSC stable interrupt
    27a8:	9323      	ld.w      	r1, (r3, 0xc)
    27aa:	3008      	movi      	r0, 8
    27ac:	6840      	and      	r1, r0
    27ae:	3940      	cmpnei      	r1, 0
    27b0:	0bf4      	bt      	0x2798	// 2798 <SYSCONIntHandler+0x18>
	else if((SYSCON->MISR&HFOSC_ST)==HFOSC_ST)			//HFOSC stable interrupt
    27b2:	9323      	ld.w      	r1, (r3, 0xc)
    27b4:	3010      	movi      	r0, 16
    27b6:	6840      	and      	r1, r0
    27b8:	3940      	cmpnei      	r1, 0
    27ba:	0bef      	bt      	0x2798	// 2798 <SYSCONIntHandler+0x18>
	else if((SYSCON->MISR&SYSCLK_ST)==SYSCLK_ST)		//SYSCLK change end & stable interrupt
    27bc:	9323      	ld.w      	r1, (r3, 0xc)
    27be:	6848      	and      	r1, r2
    27c0:	3940      	cmpnei      	r1, 0
    27c2:	0c03      	bf      	0x27c8	// 27c8 <SYSCONIntHandler+0x48>
		SYSCON->ICR = CMD_ERR_ST;
    27c4:	b341      	st.w      	r2, (r3, 0x4)
}
    27c6:	07ea      	br      	0x279a	// 279a <SYSCONIntHandler+0x1a>
	else if((SYSCON->MISR&IWDT_INT_ST)==IWDT_INT_ST)	//IWDT alarm window interrupt
    27c8:	3280      	movi      	r2, 128
    27ca:	9323      	ld.w      	r1, (r3, 0xc)
    27cc:	4241      	lsli      	r2, r2, 1
    27ce:	6848      	and      	r1, r2
    27d0:	3940      	cmpnei      	r1, 0
    27d2:	0c06      	bf      	0x27de	// 27de <SYSCONIntHandler+0x5e>
		SYSCON->ICR = IWDT_INT_ST;
    27d4:	b341      	st.w      	r2, (r3, 0x4)
		SYSCON->IWDCNT=0x5aul<<24;
    27d6:	32b4      	movi      	r2, 180
    27d8:	4257      	lsli      	r2, r2, 23
    27da:	b34e      	st.w      	r2, (r3, 0x38)
    27dc:	07df      	br      	0x279a	// 279a <SYSCONIntHandler+0x1a>
	else if((SYSCON->MISR&WKI_INT_ST)==WKI_INT_ST)
    27de:	3280      	movi      	r2, 128
    27e0:	9323      	ld.w      	r1, (r3, 0xc)
    27e2:	4242      	lsli      	r2, r2, 2
    27e4:	6848      	and      	r1, r2
    27e6:	3940      	cmpnei      	r1, 0
    27e8:	0bee      	bt      	0x27c4	// 27c4 <SYSCONIntHandler+0x44>
	else if((SYSCON->MISR&RAMERRINT_ST)==RAMERRINT_ST)	//SRAM check fail interrupt
    27ea:	3280      	movi      	r2, 128
    27ec:	9323      	ld.w      	r1, (r3, 0xc)
    27ee:	4243      	lsli      	r2, r2, 3
    27f0:	6848      	and      	r1, r2
    27f2:	3940      	cmpnei      	r1, 0
    27f4:	0be8      	bt      	0x27c4	// 27c4 <SYSCONIntHandler+0x44>
	else if((SYSCON->MISR&LVD_INT_ST)==LVD_INT_ST)		//LVD threshold interrupt
    27f6:	3280      	movi      	r2, 128
    27f8:	9323      	ld.w      	r1, (r3, 0xc)
    27fa:	4244      	lsli      	r2, r2, 4
    27fc:	6848      	and      	r1, r2
    27fe:	3940      	cmpnei      	r1, 0
    2800:	0c03      	bf      	0x2806	// 2806 <SYSCONIntHandler+0x86>
		nop;
    2802:	6c03      	mov      	r0, r0
    2804:	07e0      	br      	0x27c4	// 27c4 <SYSCONIntHandler+0x44>
	else if((SYSCON->MISR&HWD_ERR_ST)==HWD_ERR_ST)		//Hardware Divider divisor = 0 interrupt
    2806:	3280      	movi      	r2, 128
    2808:	9323      	ld.w      	r1, (r3, 0xc)
    280a:	4245      	lsli      	r2, r2, 5
    280c:	6848      	and      	r1, r2
    280e:	3940      	cmpnei      	r1, 0
    2810:	0bda      	bt      	0x27c4	// 27c4 <SYSCONIntHandler+0x44>
	else if((SYSCON->MISR&EFL_ERR_ST)==EFL_ERR_ST)		//Flash check fail interrupt
    2812:	3280      	movi      	r2, 128
    2814:	9323      	ld.w      	r1, (r3, 0xc)
    2816:	4246      	lsli      	r2, r2, 6
    2818:	6848      	and      	r1, r2
    281a:	3940      	cmpnei      	r1, 0
    281c:	0bd4      	bt      	0x27c4	// 27c4 <SYSCONIntHandler+0x44>
	else if((SYSCON->MISR&OPTERR_INT)==OPTERR_INT)		//Option load fail interrupt
    281e:	3280      	movi      	r2, 128
    2820:	9323      	ld.w      	r1, (r3, 0xc)
    2822:	4247      	lsli      	r2, r2, 7
    2824:	6848      	and      	r1, r2
    2826:	3940      	cmpnei      	r1, 0
    2828:	0bce      	bt      	0x27c4	// 27c4 <SYSCONIntHandler+0x44>
	else if((SYSCON->MISR&EM_CMLST_ST)==EM_CMLST_ST)	//EMOSC clock monitor fail interrupt
    282a:	3280      	movi      	r2, 128
    282c:	9323      	ld.w      	r1, (r3, 0xc)
    282e:	424b      	lsli      	r2, r2, 11
    2830:	6848      	and      	r1, r2
    2832:	3940      	cmpnei      	r1, 0
    2834:	0bc8      	bt      	0x27c4	// 27c4 <SYSCONIntHandler+0x44>
	else if((SYSCON->MISR&EM_EVTRG0_ST)==EM_EVTRG0_ST)	//Event Trigger Channel 0 Interrupt
    2836:	3280      	movi      	r2, 128
    2838:	9323      	ld.w      	r1, (r3, 0xc)
    283a:	424c      	lsli      	r2, r2, 12
    283c:	6848      	and      	r1, r2
    283e:	3940      	cmpnei      	r1, 0
    2840:	0bc2      	bt      	0x27c4	// 27c4 <SYSCONIntHandler+0x44>
	else if((SYSCON->MISR&EM_EVTRG1_ST)==EM_EVTRG1_ST)	//Event Trigger Channel 1 Interrupt
    2842:	3280      	movi      	r2, 128
    2844:	9323      	ld.w      	r1, (r3, 0xc)
    2846:	424d      	lsli      	r2, r2, 13
    2848:	6848      	and      	r1, r2
    284a:	3940      	cmpnei      	r1, 0
    284c:	0bbc      	bt      	0x27c4	// 27c4 <SYSCONIntHandler+0x44>
	else if((SYSCON->MISR&EM_EVTRG2_ST)==EM_EVTRG2_ST)	//Event Trigger Channel 2 Interrupt
    284e:	3280      	movi      	r2, 128
    2850:	9323      	ld.w      	r1, (r3, 0xc)
    2852:	424e      	lsli      	r2, r2, 14
    2854:	6848      	and      	r1, r2
    2856:	3940      	cmpnei      	r1, 0
    2858:	0bb6      	bt      	0x27c4	// 27c4 <SYSCONIntHandler+0x44>
	else if((SYSCON->MISR&EM_EVTRG3_ST)==EM_EVTRG3_ST)	//Event Trigger Channel 3 Interrupt
    285a:	3280      	movi      	r2, 128
    285c:	9323      	ld.w      	r1, (r3, 0xc)
    285e:	424f      	lsli      	r2, r2, 15
    2860:	6848      	and      	r1, r2
    2862:	3940      	cmpnei      	r1, 0
    2864:	0bb0      	bt      	0x27c4	// 27c4 <SYSCONIntHandler+0x44>
	else if((SYSCON->MISR&CMD_ERR_ST)==CMD_ERR_ST)		//Command error interrupt
    2866:	3280      	movi      	r2, 128
    2868:	9323      	ld.w      	r1, (r3, 0xc)
    286a:	4256      	lsli      	r2, r2, 22
    286c:	6848      	and      	r1, r2
    286e:	3940      	cmpnei      	r1, 0
    2870:	0baa      	bt      	0x27c4	// 27c4 <SYSCONIntHandler+0x44>
    2872:	0794      	br      	0x279a	// 279a <SYSCONIntHandler+0x1a>
    2874:	2000005c 	.long	0x2000005c

Disassembly of section .text.IFCIntHandler:

00002878 <IFCIntHandler>:
//IFC Interrupt
//EntryParameter:NONE
//ReturnValue:NONE
/*************************************************************/
void IFCIntHandler(void) 
{
    2878:	1460      	nie
    287a:	1462      	ipush
    // ISR content ...
	if(IFC->MISR&ERS_END_INT)			
    287c:	1078      	lrw      	r3, 0x20000060	// 28dc <IFCIntHandler+0x64>
    287e:	3101      	movi      	r1, 1
    2880:	9360      	ld.w      	r3, (r3, 0x0)
    2882:	934b      	ld.w      	r2, (r3, 0x2c)
    2884:	6884      	and      	r2, r1
    2886:	3a40      	cmpnei      	r2, 0
    2888:	0c04      	bf      	0x2890	// 2890 <IFCIntHandler+0x18>
	{
		IFC->ICR=RGM_END_INT;
	}
	else if(IFC->MISR&PEP_END_INT)		
	{
		IFC->ICR=PEP_END_INT;
    288a:	b32c      	st.w      	r1, (r3, 0x30)
	}
	else if(IFC->MISR&OVW_ERR_INT)		
	{
		IFC->ICR=OVW_ERR_INT;
	}
}
    288c:	1463      	ipop
    288e:	1461      	nir
	else if(IFC->MISR&RGM_END_INT)		
    2890:	934b      	ld.w      	r2, (r3, 0x2c)
    2892:	3102      	movi      	r1, 2
    2894:	6884      	and      	r2, r1
    2896:	3a40      	cmpnei      	r2, 0
    2898:	0bf9      	bt      	0x288a	// 288a <IFCIntHandler+0x12>
	else if(IFC->MISR&PEP_END_INT)		
    289a:	934b      	ld.w      	r2, (r3, 0x2c)
    289c:	3104      	movi      	r1, 4
    289e:	6884      	and      	r2, r1
    28a0:	3a40      	cmpnei      	r2, 0
    28a2:	0bf4      	bt      	0x288a	// 288a <IFCIntHandler+0x12>
	else if(IFC->MISR&PROT_ERR_INT)		
    28a4:	3280      	movi      	r2, 128
    28a6:	932b      	ld.w      	r1, (r3, 0x2c)
    28a8:	4245      	lsli      	r2, r2, 5
    28aa:	6848      	and      	r1, r2
    28ac:	3940      	cmpnei      	r1, 0
    28ae:	0c03      	bf      	0x28b4	// 28b4 <IFCIntHandler+0x3c>
		IFC->ICR=OVW_ERR_INT;
    28b0:	b34c      	st.w      	r2, (r3, 0x30)
}
    28b2:	07ed      	br      	0x288c	// 288c <IFCIntHandler+0x14>
	else if(IFC->MISR&UDEF_ERR_INT)		
    28b4:	3280      	movi      	r2, 128
    28b6:	932b      	ld.w      	r1, (r3, 0x2c)
    28b8:	4246      	lsli      	r2, r2, 6
    28ba:	6848      	and      	r1, r2
    28bc:	3940      	cmpnei      	r1, 0
    28be:	0bf9      	bt      	0x28b0	// 28b0 <IFCIntHandler+0x38>
	else if(IFC->MISR&ADDR_ERR_INT)		
    28c0:	3280      	movi      	r2, 128
    28c2:	932b      	ld.w      	r1, (r3, 0x2c)
    28c4:	4247      	lsli      	r2, r2, 7
    28c6:	6848      	and      	r1, r2
    28c8:	3940      	cmpnei      	r1, 0
    28ca:	0bf3      	bt      	0x28b0	// 28b0 <IFCIntHandler+0x38>
	else if(IFC->MISR&OVW_ERR_INT)		
    28cc:	3280      	movi      	r2, 128
    28ce:	932b      	ld.w      	r1, (r3, 0x2c)
    28d0:	4248      	lsli      	r2, r2, 8
    28d2:	6848      	and      	r1, r2
    28d4:	3940      	cmpnei      	r1, 0
    28d6:	0bed      	bt      	0x28b0	// 28b0 <IFCIntHandler+0x38>
    28d8:	07da      	br      	0x288c	// 288c <IFCIntHandler+0x14>
    28da:	0000      	bkpt
    28dc:	20000060 	.long	0x20000060

Disassembly of section .text.ADCIntHandler:

000028e0 <ADCIntHandler>:
//ADC Interrupt
//EntryParameter:NONE
//ReturnValue:NONE
/*************************************************************/
void ADCIntHandler(void) 
{
    28e0:	1460      	nie
    28e2:	1462      	ipush
    // ISR content ...
	if((ADC0->SR&ADC12_EOC)==ADC12_EOC)				//ADC EOC interrupt
    28e4:	1078      	lrw      	r3, 0x20000050	// 2944 <ADCIntHandler+0x64>
    28e6:	3101      	movi      	r1, 1
    28e8:	9360      	ld.w      	r3, (r3, 0x0)
    28ea:	9348      	ld.w      	r2, (r3, 0x20)
    28ec:	6884      	and      	r2, r1
    28ee:	3a40      	cmpnei      	r2, 0
    28f0:	0c04      	bf      	0x28f8	// 28f8 <ADCIntHandler+0x18>
	{
		ADC0->CSR = ADC12_CMP1H;
	}
	else if((ADC0->SR&ADC12_CMP1L)==ADC12_CMP1L)	//ADC CMP1L interrupt.
	{
		ADC0->CSR = ADC12_CMP1L;
    28f2:	b327      	st.w      	r1, (r3, 0x1c)
	}
	else if((ADC0->SR&ADC12_SEQ_END0)==ADC12_SEQ_END0) //ADC SEQ0 interrupt,SEQ1~SEQ15 replace the parameter with ADC12_SEQ_END1~ADC12_SEQ_END15
	{
		ADC0->CSR = ADC12_SEQ_END0;
	}
}
    28f4:	1463      	ipop
    28f6:	1461      	nir
	else if((ADC0->SR&ADC12_READY)==ADC12_READY)	//ADC READY interrupt
    28f8:	9348      	ld.w      	r2, (r3, 0x20)
    28fa:	3102      	movi      	r1, 2
    28fc:	6884      	and      	r2, r1
    28fe:	3a40      	cmpnei      	r2, 0
    2900:	0bf9      	bt      	0x28f2	// 28f2 <ADCIntHandler+0x12>
	else if((ADC0->SR&ADC12_OVR)==ADC12_OVR)		//ADC OVR interrupt
    2902:	9348      	ld.w      	r2, (r3, 0x20)
    2904:	3104      	movi      	r1, 4
    2906:	6884      	and      	r2, r1
    2908:	3a40      	cmpnei      	r2, 0
    290a:	0bf4      	bt      	0x28f2	// 28f2 <ADCIntHandler+0x12>
	else if((ADC0->SR&ADC12_CMP0H)==ADC12_CMP0H)	//ADC CMP0H interrupt
    290c:	9348      	ld.w      	r2, (r3, 0x20)
    290e:	3110      	movi      	r1, 16
    2910:	6884      	and      	r2, r1
    2912:	3a40      	cmpnei      	r2, 0
    2914:	0bef      	bt      	0x28f2	// 28f2 <ADCIntHandler+0x12>
	else if((ADC0->SR&ADC12_CMP0L)==ADC12_CMP0L)	//ADC CMP0L interrupt.
    2916:	9348      	ld.w      	r2, (r3, 0x20)
    2918:	3120      	movi      	r1, 32
    291a:	6884      	and      	r2, r1
    291c:	3a40      	cmpnei      	r2, 0
    291e:	0bea      	bt      	0x28f2	// 28f2 <ADCIntHandler+0x12>
	else if((ADC0->SR&ADC12_CMP1H)==ADC12_CMP1H)	//ADC CMP1H interrupt.
    2920:	9348      	ld.w      	r2, (r3, 0x20)
    2922:	3140      	movi      	r1, 64
    2924:	6884      	and      	r2, r1
    2926:	3a40      	cmpnei      	r2, 0
    2928:	0be5      	bt      	0x28f2	// 28f2 <ADCIntHandler+0x12>
	else if((ADC0->SR&ADC12_CMP1L)==ADC12_CMP1L)	//ADC CMP1L interrupt.
    292a:	9348      	ld.w      	r2, (r3, 0x20)
    292c:	3180      	movi      	r1, 128
    292e:	6884      	and      	r2, r1
    2930:	3a40      	cmpnei      	r2, 0
    2932:	0be0      	bt      	0x28f2	// 28f2 <ADCIntHandler+0x12>
	else if((ADC0->SR&ADC12_SEQ_END0)==ADC12_SEQ_END0) //ADC SEQ0 interrupt,SEQ1~SEQ15 replace the parameter with ADC12_SEQ_END1~ADC12_SEQ_END15
    2934:	3280      	movi      	r2, 128
    2936:	9328      	ld.w      	r1, (r3, 0x20)
    2938:	4249      	lsli      	r2, r2, 9
    293a:	6848      	and      	r1, r2
    293c:	3940      	cmpnei      	r1, 0
    293e:	0fdb      	bf      	0x28f4	// 28f4 <ADCIntHandler+0x14>
		ADC0->CSR = ADC12_SEQ_END0;
    2940:	b347      	st.w      	r2, (r3, 0x1c)
}
    2942:	07d9      	br      	0x28f4	// 28f4 <ADCIntHandler+0x14>
    2944:	20000050 	.long	0x20000050

Disassembly of section .text.EPT0IntHandler:

00002948 <EPT0IntHandler>:
//EPT0 Interrupt
//EntryParameter:NONE
//ReturnValue:NONE
/*************************************************************/
void EPT0IntHandler(void) 
{
    2948:	1460      	nie
    294a:	1462      	ipush
    294c:	14d1      	push      	r4, r15
    // ISR content ...
	if((EPT0->MISR&EPT_TRGEV0_INT)==EPT_TRGEV0_INT)			//TRGEV0 interrupt
    294e:	1386      	lrw      	r4, 0x20000020	// 2ae4 <EPT0IntHandler+0x19c>
    2950:	3280      	movi      	r2, 128
    2952:	9460      	ld.w      	r3, (r4, 0x0)
    2954:	60c8      	addu      	r3, r2
    2956:	9335      	ld.w      	r1, (r3, 0x54)
    2958:	3001      	movi      	r0, 1
    295a:	6840      	and      	r1, r0
    295c:	3940      	cmpnei      	r1, 0
    295e:	0c03      	bf      	0x2964	// 2964 <EPT0IntHandler+0x1c>
		EXTI_trigger_CMD(DISABLE,EXI_PIN0,_EXIFT);
		R_CMPB_BUF=EPT0->CMPB;			//Duty counter
	}
	else if((EPT0->MISR&EPT_CAP_LD2)==EPT_CAP_LD2)			//Capture Load to CMPC interrupt
	{
		EPT0->ICR=EPT_CAP_LD2;
    2960:	b317      	st.w      	r0, (r3, 0x5c)
    2962:	0424      	br      	0x29aa	// 29aa <EPT0IntHandler+0x62>
	else if((EPT0->MISR&EPT_TRGEV1_INT)==EPT_TRGEV1_INT)	//TRGEV1 interrupt
    2964:	9335      	ld.w      	r1, (r3, 0x54)
    2966:	3002      	movi      	r0, 2
    2968:	6840      	and      	r1, r0
    296a:	3940      	cmpnei      	r1, 0
    296c:	0bfa      	bt      	0x2960	// 2960 <EPT0IntHandler+0x18>
	else if((EPT0->MISR&EPT_TRGEV2_INT)==EPT_TRGEV2_INT)	//TRGEV2 interrupt
    296e:	9335      	ld.w      	r1, (r3, 0x54)
    2970:	3004      	movi      	r0, 4
    2972:	6840      	and      	r1, r0
    2974:	3940      	cmpnei      	r1, 0
    2976:	0bf5      	bt      	0x2960	// 2960 <EPT0IntHandler+0x18>
	else if((EPT0->MISR&EPT_TRGEV3_INT)==EPT_TRGEV3_INT)	//TRGEV3 interrupt
    2978:	9335      	ld.w      	r1, (r3, 0x54)
    297a:	3008      	movi      	r0, 8
    297c:	6840      	and      	r1, r0
    297e:	3940      	cmpnei      	r1, 0
    2980:	0bf0      	bt      	0x2960	// 2960 <EPT0IntHandler+0x18>
	else if((EPT0->MISR&EPT_CAP_LD0)==EPT_CAP_LD0)			//Capture Load to CMPA interrupt
    2982:	9335      	ld.w      	r1, (r3, 0x54)
    2984:	3010      	movi      	r0, 16
    2986:	6840      	and      	r1, r0
    2988:	3940      	cmpnei      	r1, 0
    298a:	0c1f      	bf      	0x29c8	// 29c8 <EPT0IntHandler+0x80>
		EPT0->ICR=EPT_CAP_LD0;
    298c:	b317      	st.w      	r0, (r3, 0x5c)
		EXTI_trigger_CMD(DISABLE,EXI_PIN0,_EXIRT);
    298e:	3200      	movi      	r2, 0
    2990:	3101      	movi      	r1, 1
    2992:	3000      	movi      	r0, 0
    2994:	e3fff9e8 	bsr      	0x1d64	// 1d64 <EXTI_trigger_CMD>
		EXTI_trigger_CMD(ENABLE,EXI_PIN0,_EXIFT);
    2998:	3201      	movi      	r2, 1
    299a:	3101      	movi      	r1, 1
    299c:	3001      	movi      	r0, 1
    299e:	e3fff9e3 	bsr      	0x1d64	// 1d64 <EXTI_trigger_CMD>
		R_CMPA_BUF=EPT0->CMPA;			//Low voltage counter
    29a2:	9460      	ld.w      	r3, (r4, 0x0)
    29a4:	934b      	ld.w      	r2, (r3, 0x2c)
    29a6:	1271      	lrw      	r3, 0x20000300	// 2ae8 <EPT0IntHandler+0x1a0>
		R_CMPB_BUF=EPT0->CMPB;			//Duty counter
    29a8:	b340      	st.w      	r2, (r3, 0x0)
	else if((EPT0->MISR&EPT_PEND)==EPT_PEND)				//End of cycle interrupt
	{
		EPT0->ICR=EPT_PEND;
	}
	//Emergency interruption
	if((EPT0->EMMISR&EPT_EP0_EMINT)==EPT_EP0_EMINT)			//interrupt flag of EP0 event
    29aa:	9460      	ld.w      	r3, (r4, 0x0)
    29ac:	3280      	movi      	r2, 128
    29ae:	60c8      	addu      	r3, r2
    29b0:	932b      	ld.w      	r1, (r3, 0x2c)
    29b2:	3001      	movi      	r0, 1
    29b4:	6840      	and      	r1, r0
    29b6:	3940      	cmpnei      	r1, 0
    29b8:	0c5e      	bf      	0x2a74	// 2a74 <EPT0IntHandler+0x12c>
	{
		EPT0->EMICR=EPT_EP5_EMINT;
	}
	else if((EPT0->EMMISR&EPT_EP6_EMINT)==EPT_EP6_EMINT)	//interrupt flag of EP6 event
	{
		EPT0->EMICR=EPT_EP6_EMINT;
    29ba:	b30d      	st.w      	r0, (r3, 0x34)
	}
	else if((EPT0->EMMISR&EPT_EOM_FAULT_EMINT)==EPT_EOM_FAULT_EMINT)	//interrupt flag of EOM_FAULT event
	{
		EPT0->EMICR=EPT_EOM_FAULT_EMINT;
	}
}
    29bc:	d9ee2001 	ld.w      	r15, (r14, 0x4)
    29c0:	9880      	ld.w      	r4, (r14, 0x0)
    29c2:	1402      	addi      	r14, r14, 8
    29c4:	1463      	ipop
    29c6:	1461      	nir
	else if((EPT0->MISR&EPT_CAP_LD1)==EPT_CAP_LD1)			//Capture Load to CMPB interrupt
    29c8:	9335      	ld.w      	r1, (r3, 0x54)
    29ca:	3020      	movi      	r0, 32
    29cc:	6840      	and      	r1, r0
    29ce:	3940      	cmpnei      	r1, 0
    29d0:	0c10      	bf      	0x29f0	// 29f0 <EPT0IntHandler+0xa8>
		EPT0->ICR=EPT_CAP_LD1;
    29d2:	b317      	st.w      	r0, (r3, 0x5c)
		EXTI_trigger_CMD(ENABLE,EXI_PIN0,_EXIRT);
    29d4:	3200      	movi      	r2, 0
    29d6:	3101      	movi      	r1, 1
    29d8:	3001      	movi      	r0, 1
    29da:	e3fff9c5 	bsr      	0x1d64	// 1d64 <EXTI_trigger_CMD>
		EXTI_trigger_CMD(DISABLE,EXI_PIN0,_EXIFT);
    29de:	3201      	movi      	r2, 1
    29e0:	3101      	movi      	r1, 1
    29e2:	3000      	movi      	r0, 0
    29e4:	e3fff9c0 	bsr      	0x1d64	// 1d64 <EXTI_trigger_CMD>
		R_CMPB_BUF=EPT0->CMPB;			//Duty counter
    29e8:	9460      	ld.w      	r3, (r4, 0x0)
    29ea:	934c      	ld.w      	r2, (r3, 0x30)
    29ec:	1260      	lrw      	r3, 0x200002f8	// 2aec <EPT0IntHandler+0x1a4>
    29ee:	07dd      	br      	0x29a8	// 29a8 <EPT0IntHandler+0x60>
	else if((EPT0->MISR&EPT_CAP_LD2)==EPT_CAP_LD2)			//Capture Load to CMPC interrupt
    29f0:	9335      	ld.w      	r1, (r3, 0x54)
    29f2:	3040      	movi      	r0, 64
    29f4:	6840      	and      	r1, r0
    29f6:	3940      	cmpnei      	r1, 0
    29f8:	0bb4      	bt      	0x2960	// 2960 <EPT0IntHandler+0x18>
	else if((EPT0->MISR&EPT_CAP_LD3)==EPT_CAP_LD3)			//Capture Load to CMPD interrupt
    29fa:	9335      	ld.w      	r1, (r3, 0x54)
    29fc:	6848      	and      	r1, r2
    29fe:	3940      	cmpnei      	r1, 0
    2a00:	0c03      	bf      	0x2a06	// 2a06 <EPT0IntHandler+0xbe>
		EPT0->ICR=EPT_PEND;
    2a02:	b357      	st.w      	r2, (r3, 0x5c)
    2a04:	07d3      	br      	0x29aa	// 29aa <EPT0IntHandler+0x62>
	else if((EPT0->MISR&EPT_CAU)==EPT_CAU)					//Up-Counting phase CNT = CMPA interrupt
    2a06:	3280      	movi      	r2, 128
    2a08:	9335      	ld.w      	r1, (r3, 0x54)
    2a0a:	4241      	lsli      	r2, r2, 1
    2a0c:	6848      	and      	r1, r2
    2a0e:	3940      	cmpnei      	r1, 0
    2a10:	0bf9      	bt      	0x2a02	// 2a02 <EPT0IntHandler+0xba>
	else if((EPT0->MISR&EPT_CAD)==EPT_CAD)					//Down-Counting phase CNT = CMPA interrupt
    2a12:	3280      	movi      	r2, 128
    2a14:	9335      	ld.w      	r1, (r3, 0x54)
    2a16:	4242      	lsli      	r2, r2, 2
    2a18:	6848      	and      	r1, r2
    2a1a:	3940      	cmpnei      	r1, 0
    2a1c:	0bf3      	bt      	0x2a02	// 2a02 <EPT0IntHandler+0xba>
	else if((EPT0->MISR&EPT_CBU)==EPT_CBU)					//Up-Counting phase CNT = CMPB interrupt 
    2a1e:	3280      	movi      	r2, 128
    2a20:	9335      	ld.w      	r1, (r3, 0x54)
    2a22:	4243      	lsli      	r2, r2, 3
    2a24:	6848      	and      	r1, r2
    2a26:	3940      	cmpnei      	r1, 0
    2a28:	0bed      	bt      	0x2a02	// 2a02 <EPT0IntHandler+0xba>
	else if((EPT0->MISR&EPT_CBD)==EPT_CBD)					//Down-Counting phase CNT = CMPB interrupt
    2a2a:	3280      	movi      	r2, 128
    2a2c:	9335      	ld.w      	r1, (r3, 0x54)
    2a2e:	4244      	lsli      	r2, r2, 4
    2a30:	6848      	and      	r1, r2
    2a32:	3940      	cmpnei      	r1, 0
    2a34:	0be7      	bt      	0x2a02	// 2a02 <EPT0IntHandler+0xba>
	else if((EPT0->MISR&EPT_CCU)==EPT_CCU)					//Up-Counting phase CNT = CMPC interrupt 
    2a36:	3280      	movi      	r2, 128
    2a38:	9335      	ld.w      	r1, (r3, 0x54)
    2a3a:	4245      	lsli      	r2, r2, 5
    2a3c:	6848      	and      	r1, r2
    2a3e:	3940      	cmpnei      	r1, 0
    2a40:	0be1      	bt      	0x2a02	// 2a02 <EPT0IntHandler+0xba>
	else if((EPT0->MISR&EPT_CCD)==EPT_CCD)					//Down-Counting phase CNT = CMPC interrupt
    2a42:	3280      	movi      	r2, 128
    2a44:	9335      	ld.w      	r1, (r3, 0x54)
    2a46:	4246      	lsli      	r2, r2, 6
    2a48:	6848      	and      	r1, r2
    2a4a:	3940      	cmpnei      	r1, 0
    2a4c:	0bdb      	bt      	0x2a02	// 2a02 <EPT0IntHandler+0xba>
	else if((EPT0->MISR&EPT_CDU)==EPT_CDU)					//Up-Counting phase CNT = CMPD interrupt
    2a4e:	3280      	movi      	r2, 128
    2a50:	9335      	ld.w      	r1, (r3, 0x54)
    2a52:	4247      	lsli      	r2, r2, 7
    2a54:	6848      	and      	r1, r2
    2a56:	3940      	cmpnei      	r1, 0
    2a58:	0bd5      	bt      	0x2a02	// 2a02 <EPT0IntHandler+0xba>
	else if((EPT0->MISR&EPT_CDD)==EPT_CDD)					//Down-Counting phase CNT = CMPD interrupt
    2a5a:	3280      	movi      	r2, 128
    2a5c:	9335      	ld.w      	r1, (r3, 0x54)
    2a5e:	4248      	lsli      	r2, r2, 8
    2a60:	6848      	and      	r1, r2
    2a62:	3940      	cmpnei      	r1, 0
    2a64:	0bcf      	bt      	0x2a02	// 2a02 <EPT0IntHandler+0xba>
	else if((EPT0->MISR&EPT_PEND)==EPT_PEND)				//End of cycle interrupt
    2a66:	3280      	movi      	r2, 128
    2a68:	9335      	ld.w      	r1, (r3, 0x54)
    2a6a:	4249      	lsli      	r2, r2, 9
    2a6c:	6848      	and      	r1, r2
    2a6e:	3940      	cmpnei      	r1, 0
    2a70:	0f9d      	bf      	0x29aa	// 29aa <EPT0IntHandler+0x62>
    2a72:	07c8      	br      	0x2a02	// 2a02 <EPT0IntHandler+0xba>
	else if((EPT0->EMMISR&EPT_EP1_EMINT)==EPT_EP1_EMINT)	//interrupt flag of EP1 event
    2a74:	932b      	ld.w      	r1, (r3, 0x2c)
    2a76:	3002      	movi      	r0, 2
    2a78:	6840      	and      	r1, r0
    2a7a:	3940      	cmpnei      	r1, 0
    2a7c:	0b9f      	bt      	0x29ba	// 29ba <EPT0IntHandler+0x72>
	else if((EPT0->EMMISR&EPT_EP2_EMINT)==EPT_EP2_EMINT)	//interrupt flag of EP2 event
    2a7e:	932b      	ld.w      	r1, (r3, 0x2c)
    2a80:	3004      	movi      	r0, 4
    2a82:	6840      	and      	r1, r0
    2a84:	3940      	cmpnei      	r1, 0
    2a86:	0b9a      	bt      	0x29ba	// 29ba <EPT0IntHandler+0x72>
	else if((EPT0->EMMISR&EPT_EP3_EMINT)==EPT_EP3_EMINT)	//interrupt flag of EP3 event
    2a88:	932b      	ld.w      	r1, (r3, 0x2c)
    2a8a:	3008      	movi      	r0, 8
    2a8c:	6840      	and      	r1, r0
    2a8e:	3940      	cmpnei      	r1, 0
    2a90:	0b95      	bt      	0x29ba	// 29ba <EPT0IntHandler+0x72>
	else if((EPT0->EMMISR&EPT_EP4_EMINT)==EPT_EP4_EMINT)	//interrupt flag of EP4 event
    2a92:	932b      	ld.w      	r1, (r3, 0x2c)
    2a94:	3010      	movi      	r0, 16
    2a96:	6840      	and      	r1, r0
    2a98:	3940      	cmpnei      	r1, 0
    2a9a:	0b90      	bt      	0x29ba	// 29ba <EPT0IntHandler+0x72>
	else if((EPT0->EMMISR&EPT_EP5_EMINT)==EPT_EP5_EMINT)	//interrupt flag of EP5 event
    2a9c:	932b      	ld.w      	r1, (r3, 0x2c)
    2a9e:	3020      	movi      	r0, 32
    2aa0:	6840      	and      	r1, r0
    2aa2:	3940      	cmpnei      	r1, 0
    2aa4:	0b8b      	bt      	0x29ba	// 29ba <EPT0IntHandler+0x72>
	else if((EPT0->EMMISR&EPT_EP6_EMINT)==EPT_EP6_EMINT)	//interrupt flag of EP6 event
    2aa6:	932b      	ld.w      	r1, (r3, 0x2c)
    2aa8:	3040      	movi      	r0, 64
    2aaa:	6840      	and      	r1, r0
    2aac:	3940      	cmpnei      	r1, 0
    2aae:	0b86      	bt      	0x29ba	// 29ba <EPT0IntHandler+0x72>
	else if((EPT0->EMMISR&EPT_EP7_EMINT)==EPT_EP7_EMINT)	//interrupt flag of EP7 event
    2ab0:	932b      	ld.w      	r1, (r3, 0x2c)
    2ab2:	6848      	and      	r1, r2
    2ab4:	3940      	cmpnei      	r1, 0
    2ab6:	0c03      	bf      	0x2abc	// 2abc <EPT0IntHandler+0x174>
		EPT0->EMICR=EPT_EOM_FAULT_EMINT;
    2ab8:	b34d      	st.w      	r2, (r3, 0x34)
}
    2aba:	0781      	br      	0x29bc	// 29bc <EPT0IntHandler+0x74>
	else if((EPT0->EMMISR&EPT_CPU_FAULT_EMINT)==EPT_CPU_FAULT_EMINT)	//interrupt flag of CPU_FAULT event
    2abc:	3280      	movi      	r2, 128
    2abe:	932b      	ld.w      	r1, (r3, 0x2c)
    2ac0:	4241      	lsli      	r2, r2, 1
    2ac2:	6848      	and      	r1, r2
    2ac4:	3940      	cmpnei      	r1, 0
    2ac6:	0bf9      	bt      	0x2ab8	// 2ab8 <EPT0IntHandler+0x170>
	else if((EPT0->EMMISR&EPT_MEM_FAULT_EMINT)==EPT_MEM_FAULT_EMINT)	//interrupt flag of MEM_FAULT event
    2ac8:	3280      	movi      	r2, 128
    2aca:	932b      	ld.w      	r1, (r3, 0x2c)
    2acc:	4242      	lsli      	r2, r2, 2
    2ace:	6848      	and      	r1, r2
    2ad0:	3940      	cmpnei      	r1, 0
    2ad2:	0bf3      	bt      	0x2ab8	// 2ab8 <EPT0IntHandler+0x170>
	else if((EPT0->EMMISR&EPT_EOM_FAULT_EMINT)==EPT_EOM_FAULT_EMINT)	//interrupt flag of EOM_FAULT event
    2ad4:	3280      	movi      	r2, 128
    2ad6:	932b      	ld.w      	r1, (r3, 0x2c)
    2ad8:	4243      	lsli      	r2, r2, 3
    2ada:	6848      	and      	r1, r2
    2adc:	3940      	cmpnei      	r1, 0
    2ade:	0bed      	bt      	0x2ab8	// 2ab8 <EPT0IntHandler+0x170>
    2ae0:	076e      	br      	0x29bc	// 29bc <EPT0IntHandler+0x74>
    2ae2:	0000      	bkpt
    2ae4:	20000020 	.long	0x20000020
    2ae8:	20000300 	.long	0x20000300
    2aec:	200002f8 	.long	0x200002f8

Disassembly of section .text.WWDTHandler:

00002af0 <WWDTHandler>:
//WWDT Interrupt
//EntryParameter:NONE
//ReturnValue:NONE
/*************************************************************/
void WWDTHandler(void)
{
    2af0:	1460      	nie
    2af2:	1462      	ipush
    2af4:	14d2      	push      	r4-r5, r15
	WWDT->ICR=0X01;
    2af6:	10ab      	lrw      	r5, 0x20000010	// 2b20 <WWDTHandler+0x30>
    2af8:	3401      	movi      	r4, 1
    2afa:	9560      	ld.w      	r3, (r5, 0x0)
    2afc:	b385      	st.w      	r4, (r3, 0x14)
	WWDT_CNT_Load(0xFF);
    2afe:	30ff      	movi      	r0, 255
    2b00:	e3fff9dc 	bsr      	0x1eb8	// 1eb8 <WWDT_CNT_Load>
	if((WWDT->MISR&WWDT_EVI)==WWDT_EVI)					//WWDT EVI interrupt
    2b04:	9540      	ld.w      	r2, (r5, 0x0)
    2b06:	9263      	ld.w      	r3, (r2, 0xc)
    2b08:	68d0      	and      	r3, r4
    2b0a:	3b40      	cmpnei      	r3, 0
    2b0c:	0c02      	bf      	0x2b10	// 2b10 <WWDTHandler+0x20>
	{
		WWDT->ICR = WWDT_EVI;
    2b0e:	b285      	st.w      	r4, (r2, 0x14)
	} 
}
    2b10:	d9ee2002 	ld.w      	r15, (r14, 0x8)
    2b14:	98a1      	ld.w      	r5, (r14, 0x4)
    2b16:	9880      	ld.w      	r4, (r14, 0x0)
    2b18:	1403      	addi      	r14, r14, 12
    2b1a:	1463      	ipop
    2b1c:	1461      	nir
    2b1e:	0000      	bkpt
    2b20:	20000010 	.long	0x20000010

Disassembly of section .text.GPT0IntHandler:

00002b24 <GPT0IntHandler>:
//GPT0 Interrupt
//EntryParameter:NONE
//ReturnValue:NONE
/*************************************************************/
void GPT0IntHandler(void) 
{
    2b24:	1460      	nie
    2b26:	1462      	ipush
    // ISR content ...
	if((GPT0->MISR&GPT_INT_TRGEV0)==GPT_INT_TRGEV0)			//TRGEV0 interrupt
    2b28:	107e      	lrw      	r3, 0x20000024	// 2ba0 <GPT0IntHandler+0x7c>
    2b2a:	3101      	movi      	r1, 1
    2b2c:	9360      	ld.w      	r3, (r3, 0x0)
    2b2e:	237f      	addi      	r3, 128
    2b30:	9355      	ld.w      	r2, (r3, 0x54)
    2b32:	6884      	and      	r2, r1
    2b34:	3a40      	cmpnei      	r2, 0
    2b36:	0c04      	bf      	0x2b3e	// 2b3e <GPT0IntHandler+0x1a>
	{
		GPT0->ICR = GPT_INT_CAPLD0;
	}
	else if((GPT0->MISR&GPT_INT_CAPLD1)==GPT_INT_CAPLD1)		//Capture Load to CMPB interrupt
	{
		GPT0->ICR = GPT_INT_CAPLD1;
    2b38:	b337      	st.w      	r1, (r3, 0x5c)
	}
	else if((GPT0->MISR&GPT_INT_PEND)==GPT_INT_PEND)		//End of cycle interrupt 
	{
		GPT0->ICR = GPT_INT_PEND;
	}
}
    2b3a:	1463      	ipop
    2b3c:	1461      	nir
	else if((GPT0->MISR&GPT_INT_TRGEV1)==GPT_INT_TRGEV1)	//TRGEV1 interrupt
    2b3e:	9355      	ld.w      	r2, (r3, 0x54)
    2b40:	3102      	movi      	r1, 2
    2b42:	6884      	and      	r2, r1
    2b44:	3a40      	cmpnei      	r2, 0
    2b46:	0bf9      	bt      	0x2b38	// 2b38 <GPT0IntHandler+0x14>
	else if((GPT0->MISR&GPT_INT_CAPLD0)==GPT_INT_CAPLD0)		//Capture Load to CMPA interrupt
    2b48:	9355      	ld.w      	r2, (r3, 0x54)
    2b4a:	3110      	movi      	r1, 16
    2b4c:	6884      	and      	r2, r1
    2b4e:	3a40      	cmpnei      	r2, 0
    2b50:	0bf4      	bt      	0x2b38	// 2b38 <GPT0IntHandler+0x14>
	else if((GPT0->MISR&GPT_INT_CAPLD1)==GPT_INT_CAPLD1)		//Capture Load to CMPB interrupt
    2b52:	9355      	ld.w      	r2, (r3, 0x54)
    2b54:	3120      	movi      	r1, 32
    2b56:	6884      	and      	r2, r1
    2b58:	3a40      	cmpnei      	r2, 0
    2b5a:	0bef      	bt      	0x2b38	// 2b38 <GPT0IntHandler+0x14>
	else if((GPT0->MISR&GPT_INT_CAU)==GPT_INT_CAU)			//Up-Counting phase CNT = CMPA Interrupt
    2b5c:	3280      	movi      	r2, 128
    2b5e:	9335      	ld.w      	r1, (r3, 0x54)
    2b60:	4241      	lsli      	r2, r2, 1
    2b62:	6848      	and      	r1, r2
    2b64:	3940      	cmpnei      	r1, 0
    2b66:	0c03      	bf      	0x2b6c	// 2b6c <GPT0IntHandler+0x48>
		GPT0->ICR = GPT_INT_PEND;
    2b68:	b357      	st.w      	r2, (r3, 0x5c)
}
    2b6a:	07e8      	br      	0x2b3a	// 2b3a <GPT0IntHandler+0x16>
	else if((GPT0->MISR&GPT_INT_CAD)==GPT_INT_CAD)			//Down-Counting phase CNT = CMPA Interrupt
    2b6c:	3280      	movi      	r2, 128
    2b6e:	9335      	ld.w      	r1, (r3, 0x54)
    2b70:	4242      	lsli      	r2, r2, 2
    2b72:	6848      	and      	r1, r2
    2b74:	3940      	cmpnei      	r1, 0
    2b76:	0bf9      	bt      	0x2b68	// 2b68 <GPT0IntHandler+0x44>
	else if((GPT0->MISR&GPT_INT_CBU)==GPT_INT_CBU)			//Up-Counting phase CNT = CMPB Interrupt
    2b78:	3280      	movi      	r2, 128
    2b7a:	9335      	ld.w      	r1, (r3, 0x54)
    2b7c:	4243      	lsli      	r2, r2, 3
    2b7e:	6848      	and      	r1, r2
    2b80:	3940      	cmpnei      	r1, 0
    2b82:	0bf3      	bt      	0x2b68	// 2b68 <GPT0IntHandler+0x44>
	else if((GPT0->MISR&GPT_INT_CBD)==GPT_INT_CBD)			//Down-Counting phase CNT = CMPB Interrupt
    2b84:	3280      	movi      	r2, 128
    2b86:	9335      	ld.w      	r1, (r3, 0x54)
    2b88:	4244      	lsli      	r2, r2, 4
    2b8a:	6848      	and      	r1, r2
    2b8c:	3940      	cmpnei      	r1, 0
    2b8e:	0bed      	bt      	0x2b68	// 2b68 <GPT0IntHandler+0x44>
	else if((GPT0->MISR&GPT_INT_PEND)==GPT_INT_PEND)		//End of cycle interrupt 
    2b90:	3280      	movi      	r2, 128
    2b92:	9335      	ld.w      	r1, (r3, 0x54)
    2b94:	4249      	lsli      	r2, r2, 9
    2b96:	6848      	and      	r1, r2
    2b98:	3940      	cmpnei      	r1, 0
    2b9a:	0be7      	bt      	0x2b68	// 2b68 <GPT0IntHandler+0x44>
    2b9c:	07cf      	br      	0x2b3a	// 2b3a <GPT0IntHandler+0x16>
    2b9e:	0000      	bkpt
    2ba0:	20000024 	.long	0x20000024

Disassembly of section .text.RTCIntHandler:

00002ba4 <RTCIntHandler>:
//RTC Interrupt
//EntryParameter:NONE
//ReturnValue:NONE
/*************************************************************/
void RTCIntHandler(void) 
{
    2ba4:	1460      	nie
    2ba6:	1462      	ipush
    // ISR content ...
	if((RTC->MISR&ALRA_INT)==ALRA_INT)			//Interrupt of alarm A
    2ba8:	1079      	lrw      	r3, 0x20000018	// 2c0c <RTCIntHandler+0x68>
    2baa:	3101      	movi      	r1, 1
    2bac:	9360      	ld.w      	r3, (r3, 0x0)
    2bae:	934a      	ld.w      	r2, (r3, 0x28)
    2bb0:	6884      	and      	r2, r1
    2bb2:	3a40      	cmpnei      	r2, 0
    2bb4:	0c14      	bf      	0x2bdc	// 2bdc <RTCIntHandler+0x38>
	{
		RTC->ICR=ALRA_INT;
		RTC->KEY=0XCA53;
    2bb6:	1057      	lrw      	r2, 0xca53	// 2c10 <RTCIntHandler+0x6c>
		RTC->ICR=ALRA_INT;
    2bb8:	b32b      	st.w      	r1, (r3, 0x2c)
		RTC->KEY=0XCA53;
    2bba:	b34c      	st.w      	r2, (r3, 0x30)
		RTC->CR=RTC->CR|0x01;
    2bbc:	9342      	ld.w      	r2, (r3, 0x8)
    2bbe:	6c84      	or      	r2, r1
    2bc0:	b342      	st.w      	r2, (r3, 0x8)
		RTC->TIMR=(0x10<<16)|(0x00<<8)|(0x00);			//Hour bit6->0:am 1:pm	
    2bc2:	3280      	movi      	r2, 128
    2bc4:	424d      	lsli      	r2, r2, 13
    2bc6:	b340      	st.w      	r2, (r3, 0x0)
		while(RTC->CR&0x02);							//busy TIMR DATR ALRAR ALRBR Update done
    2bc8:	3102      	movi      	r1, 2
    2bca:	9342      	ld.w      	r2, (r3, 0x8)
    2bcc:	6884      	and      	r2, r1
    2bce:	3a40      	cmpnei      	r2, 0
    2bd0:	0bfd      	bt      	0x2bca	// 2bca <RTCIntHandler+0x26>
		RTC->CR &= ~0x1;
    2bd2:	9342      	ld.w      	r2, (r3, 0x8)
    2bd4:	3a80      	bclri      	r2, 0
    2bd6:	b342      	st.w      	r2, (r3, 0x8)
	}
	else if((RTC->MISR&RTC_TRGEV1_INT)==RTC_TRGEV1_INT)		//Interrupt of trigger event 1
	{
		RTC->ICR=RTC_TRGEV1_INT;
	}
}
    2bd8:	1463      	ipop
    2bda:	1461      	nir
	else if((RTC->MISR&ALRB_INT)==ALRB_INT)			//Interrupt of alarm B				
    2bdc:	934a      	ld.w      	r2, (r3, 0x28)
    2bde:	3102      	movi      	r1, 2
    2be0:	6884      	and      	r2, r1
    2be2:	3a40      	cmpnei      	r2, 0
    2be4:	0c03      	bf      	0x2bea	// 2bea <RTCIntHandler+0x46>
		RTC->ICR=RTC_TRGEV1_INT;
    2be6:	b32b      	st.w      	r1, (r3, 0x2c)
}
    2be8:	07f8      	br      	0x2bd8	// 2bd8 <RTCIntHandler+0x34>
	else if((RTC->MISR&CPRD_INT)==CPRD_INT)			//Interrupt of alarm CPRD
    2bea:	934a      	ld.w      	r2, (r3, 0x28)
    2bec:	3104      	movi      	r1, 4
    2bee:	6884      	and      	r2, r1
    2bf0:	3a40      	cmpnei      	r2, 0
    2bf2:	0bfa      	bt      	0x2be6	// 2be6 <RTCIntHandler+0x42>
	else if((RTC->MISR&RTC_TRGEV0_INT)==RTC_TRGEV0_INT)		//Interrupt of trigger event 0
    2bf4:	934a      	ld.w      	r2, (r3, 0x28)
    2bf6:	3108      	movi      	r1, 8
    2bf8:	6884      	and      	r2, r1
    2bfa:	3a40      	cmpnei      	r2, 0
    2bfc:	0bf5      	bt      	0x2be6	// 2be6 <RTCIntHandler+0x42>
	else if((RTC->MISR&RTC_TRGEV1_INT)==RTC_TRGEV1_INT)		//Interrupt of trigger event 1
    2bfe:	934a      	ld.w      	r2, (r3, 0x28)
    2c00:	3110      	movi      	r1, 16
    2c02:	6884      	and      	r2, r1
    2c04:	3a40      	cmpnei      	r2, 0
    2c06:	0bf0      	bt      	0x2be6	// 2be6 <RTCIntHandler+0x42>
    2c08:	07e8      	br      	0x2bd8	// 2bd8 <RTCIntHandler+0x34>
    2c0a:	0000      	bkpt
    2c0c:	20000018 	.long	0x20000018
    2c10:	0000ca53 	.long	0x0000ca53

Disassembly of section .text.UART0IntHandler:

00002c14 <UART0IntHandler>:
//UART0 Interrupt
//EntryParameter:NONE
//ReturnValue:NONE
/*************************************************************/
void UART0IntHandler(void) 
{
    2c14:	1460      	nie
    2c16:	1462      	ipush
    // ISR content ...
	if ((UART0->ISR&UART_RX_INT_S)==UART_RX_INT_S)				//RX interrupt
    2c18:	106d      	lrw      	r3, 0x20000040	// 2c4c <UART0IntHandler+0x38>
    2c1a:	3102      	movi      	r1, 2
    2c1c:	9360      	ld.w      	r3, (r3, 0x0)
    2c1e:	9343      	ld.w      	r2, (r3, 0xc)
    2c20:	6884      	and      	r2, r1
    2c22:	3a40      	cmpnei      	r2, 0
    2c24:	0c03      	bf      	0x2c2a	// 2c2a <UART0IntHandler+0x16>
	{
		UART0->ISR=UART_RX_IOV_S;
	}
	else if ((UART0->ISR&UART_TX_IOV_S)==UART_TX_IOV_S)			//TX overrun interrupt
	{
		UART0->ISR=UART_TX_IOV_S;
    2c26:	b323      	st.w      	r1, (r3, 0xc)
	}
}
    2c28:	0410      	br      	0x2c48	// 2c48 <UART0IntHandler+0x34>
	else if( (UART0->ISR&UART_TX_INT_S)==UART_TX_INT_S ) 		//TX interrupt
    2c2a:	9343      	ld.w      	r2, (r3, 0xc)
    2c2c:	3101      	movi      	r1, 1
    2c2e:	6884      	and      	r2, r1
    2c30:	3a40      	cmpnei      	r2, 0
    2c32:	0bfa      	bt      	0x2c26	// 2c26 <UART0IntHandler+0x12>
	else if ((UART0->ISR&UART_RX_IOV_S)==UART_RX_IOV_S)			//RX overrun interrupt
    2c34:	9343      	ld.w      	r2, (r3, 0xc)
    2c36:	3108      	movi      	r1, 8
    2c38:	6884      	and      	r2, r1
    2c3a:	3a40      	cmpnei      	r2, 0
    2c3c:	0bf5      	bt      	0x2c26	// 2c26 <UART0IntHandler+0x12>
	else if ((UART0->ISR&UART_TX_IOV_S)==UART_TX_IOV_S)			//TX overrun interrupt
    2c3e:	9343      	ld.w      	r2, (r3, 0xc)
    2c40:	3104      	movi      	r1, 4
    2c42:	6884      	and      	r2, r1
    2c44:	3a40      	cmpnei      	r2, 0
    2c46:	0bf0      	bt      	0x2c26	// 2c26 <UART0IntHandler+0x12>
}
    2c48:	1463      	ipop
    2c4a:	1461      	nir
    2c4c:	20000040 	.long	0x20000040

Disassembly of section .text.UART2IntHandler:

00002c50 <UART2IntHandler>:
//UART2 Interrupt
//EntryParameter:NONE
//ReturnValue:NONE
/*************************************************************/
void UART2IntHandler(void) 
{
    2c50:	1460      	nie
    2c52:	1462      	ipush
    // ISR content ...
	if ((UART2->ISR&UART_RX_INT_S)==UART_RX_INT_S)				//RX interrupt
    2c54:	106d      	lrw      	r3, 0x20000038	// 2c88 <UART2IntHandler+0x38>
    2c56:	3102      	movi      	r1, 2
    2c58:	9360      	ld.w      	r3, (r3, 0x0)
    2c5a:	9343      	ld.w      	r2, (r3, 0xc)
    2c5c:	6884      	and      	r2, r1
    2c5e:	3a40      	cmpnei      	r2, 0
    2c60:	0c03      	bf      	0x2c66	// 2c66 <UART2IntHandler+0x16>
	{
		UART2->ISR=UART_RX_IOV_S;
	}
	else if ((UART2->ISR&UART_TX_IOV_S)==UART_TX_IOV_S)			//TX overrun interrupt
	{
		UART2->ISR=UART_TX_IOV_S;
    2c62:	b323      	st.w      	r1, (r3, 0xc)
	}
}
    2c64:	0410      	br      	0x2c84	// 2c84 <UART2IntHandler+0x34>
	else if( (UART2->ISR&UART_TX_INT_S)==UART_TX_INT_S ) 		//TX interrupt
    2c66:	9343      	ld.w      	r2, (r3, 0xc)
    2c68:	3101      	movi      	r1, 1
    2c6a:	6884      	and      	r2, r1
    2c6c:	3a40      	cmpnei      	r2, 0
    2c6e:	0bfa      	bt      	0x2c62	// 2c62 <UART2IntHandler+0x12>
	else if ((UART2->ISR&UART_RX_IOV_S)==UART_RX_IOV_S)			//RX overrun interrupt
    2c70:	9343      	ld.w      	r2, (r3, 0xc)
    2c72:	3108      	movi      	r1, 8
    2c74:	6884      	and      	r2, r1
    2c76:	3a40      	cmpnei      	r2, 0
    2c78:	0bf5      	bt      	0x2c62	// 2c62 <UART2IntHandler+0x12>
	else if ((UART2->ISR&UART_TX_IOV_S)==UART_TX_IOV_S)			//TX overrun interrupt
    2c7a:	9343      	ld.w      	r2, (r3, 0xc)
    2c7c:	3104      	movi      	r1, 4
    2c7e:	6884      	and      	r2, r1
    2c80:	3a40      	cmpnei      	r2, 0
    2c82:	0bf0      	bt      	0x2c62	// 2c62 <UART2IntHandler+0x12>
}
    2c84:	1463      	ipop
    2c86:	1461      	nir
    2c88:	20000038 	.long	0x20000038

Disassembly of section .text.SPI0IntHandler:

00002c8c <SPI0IntHandler>:
//SPI Interrupt
//EntryParameter:NONE
//ReturnValue:NONE
/*************************************************************/
void SPI0IntHandler(void) 
{
    2c8c:	1460      	nie
    2c8e:	1462      	ipush
    // ISR content ...
	if((SPI0->MISR&SPI_PORIM)==SPI_PORIM)					//Receive Overrun Interrupt
    2c90:	1178      	lrw      	r3, 0x20000034	// 2d70 <SPI0IntHandler+0xe4>
    2c92:	3101      	movi      	r1, 1
    2c94:	9360      	ld.w      	r3, (r3, 0x0)
    2c96:	9347      	ld.w      	r2, (r3, 0x1c)
    2c98:	6884      	and      	r2, r1
    2c9a:	3a40      	cmpnei      	r2, 0
    2c9c:	0c03      	bf      	0x2ca2	// 2ca2 <SPI0IntHandler+0x16>
			}
		}
	}
	else if((SPI0->MISR&SPI_TXIM)==SPI_TXIM)				//Transmit FIFO Interrupt
	{
		SPI0->ICR = SPI_TXIM;
    2c9e:	b328      	st.w      	r1, (r3, 0x20)
	}

}
    2ca0:	0407      	br      	0x2cae	// 2cae <SPI0IntHandler+0x22>
	else if((SPI0->MISR&SPI_RTIM)==SPI_RTIM)				//Receive Timeout Interrupt
    2ca2:	9347      	ld.w      	r2, (r3, 0x1c)
    2ca4:	3002      	movi      	r0, 2
    2ca6:	6880      	and      	r2, r0
    2ca8:	3a40      	cmpnei      	r2, 0
    2caa:	0c04      	bf      	0x2cb2	// 2cb2 <SPI0IntHandler+0x26>
		SPI0->ICR = SPI_RTIM;
    2cac:	b308      	st.w      	r0, (r3, 0x20)
}
    2cae:	1463      	ipop
    2cb0:	1461      	nir
	else if((SPI0->MISR&SPI_RXIM)==SPI_RXIM)				//Receive FIFO Interrupt,FIFO can be set 1/8,1/4,1/2 FIFO Interrupt
    2cb2:	9347      	ld.w      	r2, (r3, 0x1c)
    2cb4:	3004      	movi      	r0, 4
    2cb6:	6880      	and      	r2, r0
    2cb8:	3a40      	cmpnei      	r2, 0
    2cba:	0c55      	bf      	0x2d64	// 2d64 <SPI0IntHandler+0xd8>
		SPI0->ICR = SPI_RXIM;
    2cbc:	b308      	st.w      	r0, (r3, 0x20)
		if(SPI0->DR==0xaa)
    2cbe:	9302      	ld.w      	r0, (r3, 0x8)
    2cc0:	32aa      	movi      	r2, 170
    2cc2:	6482      	cmpne      	r0, r2
    2cc4:	083e      	bt      	0x2d40	// 2d40 <SPI0IntHandler+0xb4>
			while(((SPI0->SR) & SSP_TNF) != SSP_TNF);	//Transmit FIFO is not full？
    2cc6:	3102      	movi      	r1, 2
    2cc8:	9343      	ld.w      	r2, (r3, 0xc)
    2cca:	6884      	and      	r2, r1
    2ccc:	3a40      	cmpnei      	r2, 0
    2cce:	0ffd      	bf      	0x2cc8	// 2cc8 <SPI0IntHandler+0x3c>
			SPI0->DR = 0x11;
    2cd0:	3211      	movi      	r2, 17
    2cd2:	b342      	st.w      	r2, (r3, 0x8)
			while(((SPI0->SR) & SSP_BSY) == SSP_BSY);	//Send or receive over？
    2cd4:	3110      	movi      	r1, 16
    2cd6:	9343      	ld.w      	r2, (r3, 0xc)
    2cd8:	6884      	and      	r2, r1
    2cda:	3a40      	cmpnei      	r2, 0
    2cdc:	0bfd      	bt      	0x2cd6	// 2cd6 <SPI0IntHandler+0x4a>
			while(((SPI0->SR) & SSP_TNF) != SSP_TNF);	//Transmit FIFO is not full？
    2cde:	3102      	movi      	r1, 2
    2ce0:	9343      	ld.w      	r2, (r3, 0xc)
    2ce2:	6884      	and      	r2, r1
    2ce4:	3a40      	cmpnei      	r2, 0
    2ce6:	0ffd      	bf      	0x2ce0	// 2ce0 <SPI0IntHandler+0x54>
			SPI0->DR = 0x12;
    2ce8:	3212      	movi      	r2, 18
    2cea:	b342      	st.w      	r2, (r3, 0x8)
			while(((SPI0->SR) & SSP_BSY) == SSP_BSY);	//Send or receive over？
    2cec:	3110      	movi      	r1, 16
    2cee:	9343      	ld.w      	r2, (r3, 0xc)
    2cf0:	6884      	and      	r2, r1
    2cf2:	3a40      	cmpnei      	r2, 0
    2cf4:	0bfd      	bt      	0x2cee	// 2cee <SPI0IntHandler+0x62>
			while(((SPI0->SR) & SSP_TNF) != SSP_TNF);	//Transmit FIFO is not full？
    2cf6:	3102      	movi      	r1, 2
    2cf8:	9343      	ld.w      	r2, (r3, 0xc)
    2cfa:	6884      	and      	r2, r1
    2cfc:	3a40      	cmpnei      	r2, 0
    2cfe:	0ffd      	bf      	0x2cf8	// 2cf8 <SPI0IntHandler+0x6c>
			SPI0->DR = 0x13;
    2d00:	3213      	movi      	r2, 19
    2d02:	b342      	st.w      	r2, (r3, 0x8)
			while(((SPI0->SR) & SSP_BSY) == SSP_BSY);	//Send or receive over？
    2d04:	3110      	movi      	r1, 16
    2d06:	9343      	ld.w      	r2, (r3, 0xc)
    2d08:	6884      	and      	r2, r1
    2d0a:	3a40      	cmpnei      	r2, 0
    2d0c:	0bfd      	bt      	0x2d06	// 2d06 <SPI0IntHandler+0x7a>
			while(((SPI0->SR) & SSP_TNF) != SSP_TNF);	//Transmit FIFO is not full？
    2d0e:	3102      	movi      	r1, 2
    2d10:	9343      	ld.w      	r2, (r3, 0xc)
    2d12:	6884      	and      	r2, r1
    2d14:	3a40      	cmpnei      	r2, 0
    2d16:	0ffd      	bf      	0x2d10	// 2d10 <SPI0IntHandler+0x84>
			SPI0->DR = 0x14;
    2d18:	3214      	movi      	r2, 20
    2d1a:	b342      	st.w      	r2, (r3, 0x8)
			while(((SPI0->SR) & SSP_BSY) == SSP_BSY);	//Send or receive over？
    2d1c:	3110      	movi      	r1, 16
    2d1e:	9343      	ld.w      	r2, (r3, 0xc)
    2d20:	6884      	and      	r2, r1
    2d22:	3a40      	cmpnei      	r2, 0
    2d24:	0bfd      	bt      	0x2d1e	// 2d1e <SPI0IntHandler+0x92>
			while(((SPI0->SR) & SSP_TNF) != SSP_TNF);	//Transmit FIFO is not full？
    2d26:	3102      	movi      	r1, 2
    2d28:	9343      	ld.w      	r2, (r3, 0xc)
    2d2a:	6884      	and      	r2, r1
    2d2c:	3a40      	cmpnei      	r2, 0
    2d2e:	0ffd      	bf      	0x2d28	// 2d28 <SPI0IntHandler+0x9c>
			SPI0->DR = 0x15;
    2d30:	3215      	movi      	r2, 21
    2d32:	b342      	st.w      	r2, (r3, 0x8)
			while(((SPI0->SR) & SSP_BSY) == SSP_BSY);	//Send or receive over？
    2d34:	3110      	movi      	r1, 16
    2d36:	9343      	ld.w      	r2, (r3, 0xc)
    2d38:	6884      	and      	r2, r1
    2d3a:	3a40      	cmpnei      	r2, 0
    2d3c:	0bfd      	bt      	0x2d36	// 2d36 <SPI0IntHandler+0xaa>
    2d3e:	07b8      	br      	0x2cae	// 2cae <SPI0IntHandler+0x22>
			if(((SPI0->SR) & SSP_TFE)!=SSP_TFE)
    2d40:	9343      	ld.w      	r2, (r3, 0xc)
    2d42:	6884      	and      	r2, r1
    2d44:	3a40      	cmpnei      	r2, 0
    2d46:	0bb4      	bt      	0x2cae	// 2cae <SPI0IntHandler+0x22>
				SPI0->DR=0x0;								//FIFO=0
    2d48:	b342      	st.w      	r2, (r3, 0x8)
				while(((SPI0->SR) & SSP_BSY) == SSP_BSY);		//Send or receive over？
    2d4a:	3110      	movi      	r1, 16
				SPI0->DR=0x0;								//FIFO=0
    2d4c:	b342      	st.w      	r2, (r3, 0x8)
				SPI0->DR=0x0;								//FIFO=0
    2d4e:	b342      	st.w      	r2, (r3, 0x8)
				SPI0->DR=0x0;								//FIFO=0
    2d50:	b342      	st.w      	r2, (r3, 0x8)
				SPI0->DR=0x0;								//FIFO=0
    2d52:	b342      	st.w      	r2, (r3, 0x8)
				SPI0->DR=0x0;								//FIFO=0
    2d54:	b342      	st.w      	r2, (r3, 0x8)
				SPI0->DR=0x0;								//FIFO=0
    2d56:	b342      	st.w      	r2, (r3, 0x8)
				SPI0->DR=0x0;								//FIFO=0
    2d58:	b342      	st.w      	r2, (r3, 0x8)
				while(((SPI0->SR) & SSP_BSY) == SSP_BSY);		//Send or receive over？
    2d5a:	9343      	ld.w      	r2, (r3, 0xc)
    2d5c:	6884      	and      	r2, r1
    2d5e:	3a40      	cmpnei      	r2, 0
    2d60:	0bfd      	bt      	0x2d5a	// 2d5a <SPI0IntHandler+0xce>
    2d62:	07a6      	br      	0x2cae	// 2cae <SPI0IntHandler+0x22>
	else if((SPI0->MISR&SPI_TXIM)==SPI_TXIM)				//Transmit FIFO Interrupt
    2d64:	9347      	ld.w      	r2, (r3, 0x1c)
    2d66:	3108      	movi      	r1, 8
    2d68:	6884      	and      	r2, r1
    2d6a:	3a40      	cmpnei      	r2, 0
    2d6c:	0b99      	bt      	0x2c9e	// 2c9e <SPI0IntHandler+0x12>
    2d6e:	07a0      	br      	0x2cae	// 2cae <SPI0IntHandler+0x22>
    2d70:	20000034 	.long	0x20000034

Disassembly of section .text.SIO0IntHandler:

00002d74 <SIO0IntHandler>:
//SIO Interrupt
//EntryParameter:NONE
//ReturnValue:NONE
/*************************************************************/
void SIO0IntHandler(void) 
{
    2d74:	1460      	nie
    2d76:	1462      	ipush
		delay_nms(10);
		SIO0->TXBUF=(0x03<<30)|(0x02<<28)|(0x03<<26)|(0x02<<24)|(0x03<<22)|(0x02<<20)|(0x03<<18)|(0x02<<16)|
				(0x01<<14)|(0x00<<12)|(0x01<<10)|(0x00<<8)|(0x01<<6)|(0x00<<4)|(0x01<<2)|(0x0<<0);		//0:D0,1:D1,2:DL,3:DH;	
	}*/
	
	if(SIO0->MISR&0X02)					//RXDNE
    2d78:	107d      	lrw      	r3, 0x2000002c	// 2dec <SIO0IntHandler+0x78>
    2d7a:	3102      	movi      	r1, 2
    2d7c:	9360      	ld.w      	r3, (r3, 0x0)
    2d7e:	9349      	ld.w      	r2, (r3, 0x24)
    2d80:	6884      	and      	r2, r1
    2d82:	3a40      	cmpnei      	r2, 0
    2d84:	0c13      	bf      	0x2daa	// 2daa <SIO0IntHandler+0x36>
	{
		SIO0->ICR=0X02;
    2d86:	b32b      	st.w      	r1, (r3, 0x2c)
		if(R_SIORX_count>=1)
    2d88:	101a      	lrw      	r0, 0x20000304	// 2df0 <SIO0IntHandler+0x7c>
    2d8a:	9040      	ld.w      	r2, (r0, 0x0)
    2d8c:	3a20      	cmplti      	r2, 1
    2d8e:	080c      	bt      	0x2da6	// 2da6 <SIO0IntHandler+0x32>
		{
			R_SIORX_buf[R_SIORX_count]=SIO0->RXBUF&0xff000000;			//8bit
    2d90:	9040      	ld.w      	r2, (r0, 0x0)
    2d92:	9327      	ld.w      	r1, (r3, 0x1c)
    2d94:	4938      	lsri      	r1, r1, 24
    2d96:	4262      	lsli      	r3, r2, 2
    2d98:	1057      	lrw      	r2, 0x20000308	// 2df4 <SIO0IntHandler+0x80>
    2d9a:	4138      	lsli      	r1, r1, 24
    2d9c:	60c8      	addu      	r3, r2
    2d9e:	b320      	st.w      	r1, (r3, 0x0)
			nop;
    2da0:	6c03      	mov      	r0, r0
			R_SIORX_count=0;
    2da2:	3300      	movi      	r3, 0
    2da4:	b060      	st.w      	r3, (r0, 0x0)
	}
	else if(SIO0->MISR&0X020)				//TIMEOUT
	{
		SIO0->ICR=0X20;
	}
}
    2da6:	1463      	ipop
    2da8:	1461      	nir
	else if(SIO0->MISR&0X08)					//RXBUFFULL	
    2daa:	9349      	ld.w      	r2, (r3, 0x24)
    2dac:	3108      	movi      	r1, 8
    2dae:	6884      	and      	r2, r1
    2db0:	3a40      	cmpnei      	r2, 0
    2db2:	0c10      	bf      	0x2dd2	// 2dd2 <SIO0IntHandler+0x5e>
		SIO0->ICR=0X08;
    2db4:	b32b      	st.w      	r1, (r3, 0x2c)
		if(R_SIORX_count<1)
    2db6:	102f      	lrw      	r1, 0x20000304	// 2df0 <SIO0IntHandler+0x7c>
    2db8:	9140      	ld.w      	r2, (r1, 0x0)
    2dba:	3a20      	cmplti      	r2, 1
    2dbc:	0ff5      	bf      	0x2da6	// 2da6 <SIO0IntHandler+0x32>
			R_SIORX_buf[R_SIORX_count]=SIO0->RXBUF;				//32bit
    2dbe:	9140      	ld.w      	r2, (r1, 0x0)
    2dc0:	9307      	ld.w      	r0, (r3, 0x1c)
    2dc2:	4262      	lsli      	r3, r2, 2
    2dc4:	104c      	lrw      	r2, 0x20000308	// 2df4 <SIO0IntHandler+0x80>
    2dc6:	60c8      	addu      	r3, r2
    2dc8:	b300      	st.w      	r0, (r3, 0x0)
			R_SIORX_count++;
    2dca:	9160      	ld.w      	r3, (r1, 0x0)
    2dcc:	2300      	addi      	r3, 1
    2dce:	b160      	st.w      	r3, (r1, 0x0)
    2dd0:	07eb      	br      	0x2da6	// 2da6 <SIO0IntHandler+0x32>
	else if(SIO0->MISR&0X010)				//BREAK
    2dd2:	9349      	ld.w      	r2, (r3, 0x24)
    2dd4:	3110      	movi      	r1, 16
    2dd6:	6884      	and      	r2, r1
    2dd8:	3a40      	cmpnei      	r2, 0
    2dda:	0c03      	bf      	0x2de0	// 2de0 <SIO0IntHandler+0x6c>
		SIO0->ICR=0X20;
    2ddc:	b32b      	st.w      	r1, (r3, 0x2c)
}
    2dde:	07e4      	br      	0x2da6	// 2da6 <SIO0IntHandler+0x32>
	else if(SIO0->MISR&0X020)				//TIMEOUT
    2de0:	9349      	ld.w      	r2, (r3, 0x24)
    2de2:	3120      	movi      	r1, 32
    2de4:	6884      	and      	r2, r1
    2de6:	3a40      	cmpnei      	r2, 0
    2de8:	0bfa      	bt      	0x2ddc	// 2ddc <SIO0IntHandler+0x68>
    2dea:	07de      	br      	0x2da6	// 2da6 <SIO0IntHandler+0x32>
    2dec:	2000002c 	.long	0x2000002c
    2df0:	20000304 	.long	0x20000304
    2df4:	20000308 	.long	0x20000308

Disassembly of section .text.EXI0IntHandler:

00002df8 <EXI0IntHandler>:
//EXT0/16 Interrupt
//EntryParameter:NONE
//ReturnValue:NONE
/*************************************************************/
void EXI0IntHandler(void) 
{
    2df8:	1460      	nie
    2dfa:	1462      	ipush
    // ISR content ...
	if ((SYSCON->EXIRS&EXI_PIN0)==EXI_PIN0) 			//EXT0 Interrupt
    2dfc:	106a      	lrw      	r3, 0x2000005c	// 2e24 <EXI0IntHandler+0x2c>
    2dfe:	3101      	movi      	r1, 1
    2e00:	9360      	ld.w      	r3, (r3, 0x0)
    2e02:	237f      	addi      	r3, 128
    2e04:	934c      	ld.w      	r2, (r3, 0x30)
    2e06:	6884      	and      	r2, r1
    2e08:	3a40      	cmpnei      	r2, 0
    2e0a:	0c04      	bf      	0x2e12	// 2e12 <EXI0IntHandler+0x1a>
	{
		SYSCON->EXICR = EXI_PIN0;
    2e0c:	b32b      	st.w      	r1, (r3, 0x2c)
	}
	else if ((SYSCON->EXIRS&EXI_PIN16)==EXI_PIN16) 		//EXT16 Interrupt
	{
		SYSCON->EXICR = EXI_PIN16;
	}
}
    2e0e:	1463      	ipop
    2e10:	1461      	nir
	else if ((SYSCON->EXIRS&EXI_PIN16)==EXI_PIN16) 		//EXT16 Interrupt
    2e12:	3280      	movi      	r2, 128
    2e14:	932c      	ld.w      	r1, (r3, 0x30)
    2e16:	4249      	lsli      	r2, r2, 9
    2e18:	6848      	and      	r1, r2
    2e1a:	3940      	cmpnei      	r1, 0
    2e1c:	0ff9      	bf      	0x2e0e	// 2e0e <EXI0IntHandler+0x16>
		SYSCON->EXICR = EXI_PIN16;
    2e1e:	b34b      	st.w      	r2, (r3, 0x2c)
}
    2e20:	07f7      	br      	0x2e0e	// 2e0e <EXI0IntHandler+0x16>
    2e22:	0000      	bkpt
    2e24:	2000005c 	.long	0x2000005c

Disassembly of section .text.EXI1IntHandler:

00002e28 <EXI1IntHandler>:
//EXT1/17 Interrupt
//EntryParameter:NONE
//ReturnValue:NONE
/*************************************************************/
void EXI1IntHandler(void) 
{
    2e28:	1460      	nie
    2e2a:	1462      	ipush
    // ISR content ...
	if ((SYSCON->EXIRS&EXI_PIN1)==EXI_PIN1) 			//EXT1 Interrupt
    2e2c:	106a      	lrw      	r3, 0x2000005c	// 2e54 <EXI1IntHandler+0x2c>
    2e2e:	3102      	movi      	r1, 2
    2e30:	9360      	ld.w      	r3, (r3, 0x0)
    2e32:	237f      	addi      	r3, 128
    2e34:	934c      	ld.w      	r2, (r3, 0x30)
    2e36:	6884      	and      	r2, r1
    2e38:	3a40      	cmpnei      	r2, 0
    2e3a:	0c04      	bf      	0x2e42	// 2e42 <EXI1IntHandler+0x1a>
	{
		SYSCON->EXICR = EXI_PIN1;
    2e3c:	b32b      	st.w      	r1, (r3, 0x2c)
	}
	else if ((SYSCON->EXIRS&EXI_PIN17)==EXI_PIN17) 		//EXT17 Interrupt
	{
		SYSCON->EXICR = EXI_PIN17;
	}
}
    2e3e:	1463      	ipop
    2e40:	1461      	nir
	else if ((SYSCON->EXIRS&EXI_PIN17)==EXI_PIN17) 		//EXT17 Interrupt
    2e42:	3280      	movi      	r2, 128
    2e44:	932c      	ld.w      	r1, (r3, 0x30)
    2e46:	424a      	lsli      	r2, r2, 10
    2e48:	6848      	and      	r1, r2
    2e4a:	3940      	cmpnei      	r1, 0
    2e4c:	0ff9      	bf      	0x2e3e	// 2e3e <EXI1IntHandler+0x16>
		SYSCON->EXICR = EXI_PIN17;
    2e4e:	b34b      	st.w      	r2, (r3, 0x2c)
}
    2e50:	07f7      	br      	0x2e3e	// 2e3e <EXI1IntHandler+0x16>
    2e52:	0000      	bkpt
    2e54:	2000005c 	.long	0x2000005c

Disassembly of section .text.EXI2to3IntHandler:

00002e58 <EXI2to3IntHandler>:
//EXI2~3 18~19Interrupt
//EntryParameter:NONE
//ReturnValue:NONE
/*************************************************************/
void EXI2to3IntHandler(void) 
{
    2e58:	1460      	nie
    2e5a:	1462      	ipush
    // ISR content ...
	if ((SYSCON->EXIRS&EXI_PIN2)==EXI_PIN2) 			//EXT2 Interrupt
    2e5c:	1070      	lrw      	r3, 0x2000005c	// 2e9c <EXI2to3IntHandler+0x44>
    2e5e:	3104      	movi      	r1, 4
    2e60:	9360      	ld.w      	r3, (r3, 0x0)
    2e62:	237f      	addi      	r3, 128
    2e64:	934c      	ld.w      	r2, (r3, 0x30)
    2e66:	6884      	and      	r2, r1
    2e68:	3a40      	cmpnei      	r2, 0
    2e6a:	0c04      	bf      	0x2e72	// 2e72 <EXI2to3IntHandler+0x1a>
	{
		SYSCON->EXICR = EXI_PIN2;
	} 
	else if ((SYSCON->EXIRS&EXI_PIN3)==EXI_PIN3) 		//EXT3 Interrupt
	{
		SYSCON->EXICR = EXI_PIN3;
    2e6c:	b32b      	st.w      	r1, (r3, 0x2c)
	}
	else if ((SYSCON->EXIRS&EXI_PIN19)==EXI_PIN19) 		//EXT19 Interrupt
	{
		SYSCON->EXICR = EXI_PIN19;
	}
}
    2e6e:	1463      	ipop
    2e70:	1461      	nir
	else if ((SYSCON->EXIRS&EXI_PIN3)==EXI_PIN3) 		//EXT3 Interrupt
    2e72:	934c      	ld.w      	r2, (r3, 0x30)
    2e74:	3108      	movi      	r1, 8
    2e76:	6884      	and      	r2, r1
    2e78:	3a40      	cmpnei      	r2, 0
    2e7a:	0bf9      	bt      	0x2e6c	// 2e6c <EXI2to3IntHandler+0x14>
	else if ((SYSCON->EXIRS&EXI_PIN18)==EXI_PIN18) 		//EXT18 Interrupt
    2e7c:	3280      	movi      	r2, 128
    2e7e:	932c      	ld.w      	r1, (r3, 0x30)
    2e80:	424b      	lsli      	r2, r2, 11
    2e82:	6848      	and      	r1, r2
    2e84:	3940      	cmpnei      	r1, 0
    2e86:	0c03      	bf      	0x2e8c	// 2e8c <EXI2to3IntHandler+0x34>
		SYSCON->EXICR = EXI_PIN19;
    2e88:	b34b      	st.w      	r2, (r3, 0x2c)
}
    2e8a:	07f2      	br      	0x2e6e	// 2e6e <EXI2to3IntHandler+0x16>
	else if ((SYSCON->EXIRS&EXI_PIN19)==EXI_PIN19) 		//EXT19 Interrupt
    2e8c:	3280      	movi      	r2, 128
    2e8e:	932c      	ld.w      	r1, (r3, 0x30)
    2e90:	424c      	lsli      	r2, r2, 12
    2e92:	6848      	and      	r1, r2
    2e94:	3940      	cmpnei      	r1, 0
    2e96:	0bf9      	bt      	0x2e88	// 2e88 <EXI2to3IntHandler+0x30>
    2e98:	07eb      	br      	0x2e6e	// 2e6e <EXI2to3IntHandler+0x16>
    2e9a:	0000      	bkpt
    2e9c:	2000005c 	.long	0x2000005c

Disassembly of section .text.EXI4to9IntHandler:

00002ea0 <EXI4to9IntHandler>:
//EXI4~9 Interrupt
//EntryParameter:NONE
//ReturnValue:NONE
/*************************************************************/
void EXI4to9IntHandler(void) 
{
    2ea0:	1460      	nie
    2ea2:	1462      	ipush
    // ISR content ...
	if ((SYSCON->EXIRS&EXI_PIN4)==EXI_PIN4) 			//EXT4 Interrupt
    2ea4:	1075      	lrw      	r3, 0x2000005c	// 2ef8 <EXI4to9IntHandler+0x58>
    2ea6:	3280      	movi      	r2, 128
    2ea8:	9360      	ld.w      	r3, (r3, 0x0)
    2eaa:	60c8      	addu      	r3, r2
    2eac:	932c      	ld.w      	r1, (r3, 0x30)
    2eae:	3010      	movi      	r0, 16
    2eb0:	6840      	and      	r1, r0
    2eb2:	3940      	cmpnei      	r1, 0
    2eb4:	0c04      	bf      	0x2ebc	// 2ebc <EXI4to9IntHandler+0x1c>
	{
		SYSCON->EXICR = EXI_PIN5;
	} 
	else if ((SYSCON->EXIRS&EXI_PIN6)==EXI_PIN6) 		//EXT6 Interrupt
	{
		SYSCON->EXICR = EXI_PIN6;
    2eb6:	b30b      	st.w      	r0, (r3, 0x2c)
	else if ((SYSCON->EXIRS&EXI_PIN9)==EXI_PIN9) 		//EXT9 Interrupt
	{
		SYSCON->EXICR = EXI_PIN9;
	} 

}
    2eb8:	1463      	ipop
    2eba:	1461      	nir
	else if ((SYSCON->EXIRS&EXI_PIN5)==EXI_PIN5) 		//EXT5 Interrupt
    2ebc:	932c      	ld.w      	r1, (r3, 0x30)
    2ebe:	3020      	movi      	r0, 32
    2ec0:	6840      	and      	r1, r0
    2ec2:	3940      	cmpnei      	r1, 0
    2ec4:	0bf9      	bt      	0x2eb6	// 2eb6 <EXI4to9IntHandler+0x16>
	else if ((SYSCON->EXIRS&EXI_PIN6)==EXI_PIN6) 		//EXT6 Interrupt
    2ec6:	932c      	ld.w      	r1, (r3, 0x30)
    2ec8:	3040      	movi      	r0, 64
    2eca:	6840      	and      	r1, r0
    2ecc:	3940      	cmpnei      	r1, 0
    2ece:	0bf4      	bt      	0x2eb6	// 2eb6 <EXI4to9IntHandler+0x16>
	else if ((SYSCON->EXIRS&EXI_PIN7)==EXI_PIN7) 		//EXT7 Interrupt
    2ed0:	932c      	ld.w      	r1, (r3, 0x30)
    2ed2:	6848      	and      	r1, r2
    2ed4:	3940      	cmpnei      	r1, 0
    2ed6:	0c03      	bf      	0x2edc	// 2edc <EXI4to9IntHandler+0x3c>
		SYSCON->EXICR = EXI_PIN9;
    2ed8:	b34b      	st.w      	r2, (r3, 0x2c)
}
    2eda:	07ef      	br      	0x2eb8	// 2eb8 <EXI4to9IntHandler+0x18>
	else if ((SYSCON->EXIRS&EXI_PIN8)==EXI_PIN8) 		//EXT8 Interrupt
    2edc:	3280      	movi      	r2, 128
    2ede:	932c      	ld.w      	r1, (r3, 0x30)
    2ee0:	4241      	lsli      	r2, r2, 1
    2ee2:	6848      	and      	r1, r2
    2ee4:	3940      	cmpnei      	r1, 0
    2ee6:	0bf9      	bt      	0x2ed8	// 2ed8 <EXI4to9IntHandler+0x38>
	else if ((SYSCON->EXIRS&EXI_PIN9)==EXI_PIN9) 		//EXT9 Interrupt
    2ee8:	3280      	movi      	r2, 128
    2eea:	932c      	ld.w      	r1, (r3, 0x30)
    2eec:	4242      	lsli      	r2, r2, 2
    2eee:	6848      	and      	r1, r2
    2ef0:	3940      	cmpnei      	r1, 0
    2ef2:	0bf3      	bt      	0x2ed8	// 2ed8 <EXI4to9IntHandler+0x38>
    2ef4:	07e2      	br      	0x2eb8	// 2eb8 <EXI4to9IntHandler+0x18>
    2ef6:	0000      	bkpt
    2ef8:	2000005c 	.long	0x2000005c

Disassembly of section .text.EXI10to15IntHandler:

00002efc <EXI10to15IntHandler>:
//EXI4 Interrupt
//EntryParameter:NONE
//ReturnValue:NONE
/*************************************************************/
void EXI10to15IntHandler(void) 
{
    2efc:	1460      	nie
    2efe:	1462      	ipush
    // ISR content ...
	if ((SYSCON->EXIRS&EXI_PIN10)==EXI_PIN10) 			//EXT10 Interrupt
    2f00:	1076      	lrw      	r3, 0x2000005c	// 2f58 <EXI10to15IntHandler+0x5c>
    2f02:	3280      	movi      	r2, 128
    2f04:	9360      	ld.w      	r3, (r3, 0x0)
    2f06:	237f      	addi      	r3, 128
    2f08:	932c      	ld.w      	r1, (r3, 0x30)
    2f0a:	4243      	lsli      	r2, r2, 3
    2f0c:	6848      	and      	r1, r2
    2f0e:	3940      	cmpnei      	r1, 0
    2f10:	0c03      	bf      	0x2f16	// 2f16 <EXI10to15IntHandler+0x1a>
	{
		SYSCON->EXICR = EXI_PIN14;
	}
	else if ((SYSCON->EXIRS&EXI_PIN15)==EXI_PIN15) 		//EXT15 Interrupt
	{
		SYSCON->EXICR = EXI_PIN15;
    2f12:	b34b      	st.w      	r2, (r3, 0x2c)
	}
}
    2f14:	041f      	br      	0x2f52	// 2f52 <EXI10to15IntHandler+0x56>
	else if ((SYSCON->EXIRS&EXI_PIN11)==EXI_PIN11) 		//EXT11 Interrupt
    2f16:	3280      	movi      	r2, 128
    2f18:	932c      	ld.w      	r1, (r3, 0x30)
    2f1a:	4244      	lsli      	r2, r2, 4
    2f1c:	6848      	and      	r1, r2
    2f1e:	3940      	cmpnei      	r1, 0
    2f20:	0bf9      	bt      	0x2f12	// 2f12 <EXI10to15IntHandler+0x16>
	else if ((SYSCON->EXIRS&EXI_PIN12)==EXI_PIN12) 		//EXT12 Interrupt
    2f22:	3280      	movi      	r2, 128
    2f24:	932c      	ld.w      	r1, (r3, 0x30)
    2f26:	4245      	lsli      	r2, r2, 5
    2f28:	6848      	and      	r1, r2
    2f2a:	3940      	cmpnei      	r1, 0
    2f2c:	0bf3      	bt      	0x2f12	// 2f12 <EXI10to15IntHandler+0x16>
	else if ((SYSCON->EXIRS&EXI_PIN13)==EXI_PIN13) 		//EXT13 Interrupt
    2f2e:	3280      	movi      	r2, 128
    2f30:	932c      	ld.w      	r1, (r3, 0x30)
    2f32:	4246      	lsli      	r2, r2, 6
    2f34:	6848      	and      	r1, r2
    2f36:	3940      	cmpnei      	r1, 0
    2f38:	0bed      	bt      	0x2f12	// 2f12 <EXI10to15IntHandler+0x16>
	else if ((SYSCON->EXIRS&EXI_PIN14)==EXI_PIN14) 		//EXT14 Interrupt
    2f3a:	3280      	movi      	r2, 128
    2f3c:	932c      	ld.w      	r1, (r3, 0x30)
    2f3e:	4247      	lsli      	r2, r2, 7
    2f40:	6848      	and      	r1, r2
    2f42:	3940      	cmpnei      	r1, 0
    2f44:	0be7      	bt      	0x2f12	// 2f12 <EXI10to15IntHandler+0x16>
	else if ((SYSCON->EXIRS&EXI_PIN15)==EXI_PIN15) 		//EXT15 Interrupt
    2f46:	3280      	movi      	r2, 128
    2f48:	932c      	ld.w      	r1, (r3, 0x30)
    2f4a:	4248      	lsli      	r2, r2, 8
    2f4c:	6848      	and      	r1, r2
    2f4e:	3940      	cmpnei      	r1, 0
    2f50:	0be1      	bt      	0x2f12	// 2f12 <EXI10to15IntHandler+0x16>
}
    2f52:	1463      	ipop
    2f54:	1461      	nir
    2f56:	0000      	bkpt
    2f58:	2000005c 	.long	0x2000005c

Disassembly of section .text.LPTIntHandler:

00002f5c <LPTIntHandler>:
//LPT Interrupt
//EntryParameter:NONE
//ReturnValue:NONE
/*************************************************************/
void LPTIntHandler(void) 
{
    2f5c:	1460      	nie
    2f5e:	1462      	ipush
    // ISR content ...
	if((LPT->MISR&LPT_TRGEV0)==LPT_TRGEV0)			//TRGEV0 interrupt
    2f60:	106b      	lrw      	r3, 0x20000014	// 2f8c <LPTIntHandler+0x30>
    2f62:	3101      	movi      	r1, 1
    2f64:	9360      	ld.w      	r3, (r3, 0x0)
    2f66:	934e      	ld.w      	r2, (r3, 0x38)
    2f68:	6884      	and      	r2, r1
    2f6a:	3a40      	cmpnei      	r2, 0
    2f6c:	0c03      	bf      	0x2f72	// 2f72 <LPTIntHandler+0x16>
	{
		LPT->ICR = LPT_MATCH;
	}
	else if((LPT->MISR&LPT_PEND)==LPT_PEND)			//PEND interrupt
	{
		LPT->ICR = LPT_PEND;
    2f6e:	b330      	st.w      	r1, (r3, 0x40)
	}
}
    2f70:	040b      	br      	0x2f86	// 2f86 <LPTIntHandler+0x2a>
	else if((LPT->MISR&LPT_MATCH)==LPT_MATCH)		//MATCH interrupt
    2f72:	934e      	ld.w      	r2, (r3, 0x38)
    2f74:	3102      	movi      	r1, 2
    2f76:	6884      	and      	r2, r1
    2f78:	3a40      	cmpnei      	r2, 0
    2f7a:	0bfa      	bt      	0x2f6e	// 2f6e <LPTIntHandler+0x12>
	else if((LPT->MISR&LPT_PEND)==LPT_PEND)			//PEND interrupt
    2f7c:	934e      	ld.w      	r2, (r3, 0x38)
    2f7e:	3104      	movi      	r1, 4
    2f80:	6884      	and      	r2, r1
    2f82:	3a40      	cmpnei      	r2, 0
    2f84:	0bf5      	bt      	0x2f6e	// 2f6e <LPTIntHandler+0x12>
}
    2f86:	1463      	ipop
    2f88:	1461      	nir
    2f8a:	0000      	bkpt
    2f8c:	20000014 	.long	0x20000014

Disassembly of section .text.BT1IntHandler:

00002f90 <BT1IntHandler>:
//BT1 Interrupt
//EntryParameter:NONE
//ReturnValue:NONE
/*************************************************************/
void BT1IntHandler(void) 
{
    2f90:	1460      	nie
    2f92:	1462      	ipush
    // ISR content ...
	if((BT1->MISR&BT_PEND)==BT_PEND)				//BT1 PEND interrupt
    2f94:	106f      	lrw      	r3, 0x20000008	// 2fd0 <BT1IntHandler+0x40>
    2f96:	3101      	movi      	r1, 1
    2f98:	9360      	ld.w      	r3, (r3, 0x0)
    2f9a:	934c      	ld.w      	r2, (r3, 0x30)
    2f9c:	6884      	and      	r2, r1
    2f9e:	3a40      	cmpnei      	r2, 0
    2fa0:	0c03      	bf      	0x2fa6	// 2fa6 <BT1IntHandler+0x16>
	{
		BT1->ICR = BT_OVF;
	} 
	else if((BT0->MISR&BT_EVTRG)==BT_EVTRG)			//BT1 Event trigger interrupt
	{
		BT1->ICR = BT_EVTRG;
    2fa2:	b32d      	st.w      	r1, (r3, 0x34)
	} 
}
    2fa4:	0409      	br      	0x2fb6	// 2fb6 <BT1IntHandler+0x26>
	else if((BT0->MISR&BT_CMP)==BT_CMP)				//BT1 CMP Match interrupt 
    2fa6:	104c      	lrw      	r2, 0x2000000c	// 2fd4 <BT1IntHandler+0x44>
    2fa8:	3002      	movi      	r0, 2
    2faa:	9240      	ld.w      	r2, (r2, 0x0)
    2fac:	922c      	ld.w      	r1, (r2, 0x30)
    2fae:	6840      	and      	r1, r0
    2fb0:	3940      	cmpnei      	r1, 0
    2fb2:	0c04      	bf      	0x2fba	// 2fba <BT1IntHandler+0x2a>
		BT1->ICR = BT_OVF;
    2fb4:	b30d      	st.w      	r0, (r3, 0x34)
}
    2fb6:	1463      	ipop
    2fb8:	1461      	nir
	else if((BT0->MISR&BT_OVF)==BT_OVF)				//BT1 OVF interrupt
    2fba:	922c      	ld.w      	r1, (r2, 0x30)
    2fbc:	3004      	movi      	r0, 4
    2fbe:	6840      	and      	r1, r0
    2fc0:	3940      	cmpnei      	r1, 0
    2fc2:	0bf9      	bt      	0x2fb4	// 2fb4 <BT1IntHandler+0x24>
	else if((BT0->MISR&BT_EVTRG)==BT_EVTRG)			//BT1 Event trigger interrupt
    2fc4:	924c      	ld.w      	r2, (r2, 0x30)
    2fc6:	3108      	movi      	r1, 8
    2fc8:	6884      	and      	r2, r1
    2fca:	3a40      	cmpnei      	r2, 0
    2fcc:	0beb      	bt      	0x2fa2	// 2fa2 <BT1IntHandler+0x12>
    2fce:	07f4      	br      	0x2fb6	// 2fb6 <BT1IntHandler+0x26>
    2fd0:	20000008 	.long	0x20000008
    2fd4:	2000000c 	.long	0x2000000c

Disassembly of section .text.PriviledgeVioHandler:

00002fd8 <PriviledgeVioHandler>:
    2fd8:	783c      	jmp      	r15

Disassembly of section .text.PendTrapHandler:

00002fda <PendTrapHandler>:
    // ISR content ...

}

void PendTrapHandler(void) 
{
    2fda:	1460      	nie
    2fdc:	1462      	ipush
    // ISR content ...

}
    2fde:	1463      	ipop
    2fe0:	1461      	nir

Disassembly of section .text.Trap3Handler:

00002fe2 <Trap3Handler>:
    2fe2:	1460      	nie
    2fe4:	1462      	ipush
    2fe6:	1463      	ipop
    2fe8:	1461      	nir

Disassembly of section .text.Trap2Handler:

00002fea <Trap2Handler>:
    2fea:	1460      	nie
    2fec:	1462      	ipush
    2fee:	1463      	ipop
    2ff0:	1461      	nir

Disassembly of section .text.Trap1Handler:

00002ff2 <Trap1Handler>:
    2ff2:	1460      	nie
    2ff4:	1462      	ipush
    2ff6:	1463      	ipop
    2ff8:	1461      	nir

Disassembly of section .text.Trap0Handler:

00002ffa <Trap0Handler>:
    2ffa:	1460      	nie
    2ffc:	1462      	ipush
    2ffe:	1463      	ipop
    3000:	1461      	nir

Disassembly of section .text.UnrecExecpHandler:

00003002 <UnrecExecpHandler>:
    3002:	1460      	nie
    3004:	1462      	ipush
    3006:	1463      	ipop
    3008:	1461      	nir

Disassembly of section .text.BreakPointHandler:

0000300a <BreakPointHandler>:
    300a:	1460      	nie
    300c:	1462      	ipush
    300e:	1463      	ipop
    3010:	1461      	nir

Disassembly of section .text.AccessErrHandler:

00003012 <AccessErrHandler>:
    3012:	1460      	nie
    3014:	1462      	ipush
    3016:	1463      	ipop
    3018:	1461      	nir

Disassembly of section .text.IllegalInstrHandler:

0000301a <IllegalInstrHandler>:
    301a:	1460      	nie
    301c:	1462      	ipush
    301e:	1463      	ipop
    3020:	1461      	nir

Disassembly of section .text.MisalignedHandler:

00003022 <MisalignedHandler>:
    3022:	1460      	nie
    3024:	1462      	ipush
    3026:	1463      	ipop
    3028:	1461      	nir

Disassembly of section .text.CNTAIntHandler:

0000302a <CNTAIntHandler>:
    302a:	1460      	nie
    302c:	1462      	ipush
    302e:	1463      	ipop
    3030:	1461      	nir

Disassembly of section .text.I2CIntHandler:

00003032 <I2CIntHandler>:
    3032:	1460      	nie
    3034:	1462      	ipush
    3036:	1463      	ipop
    3038:	1461      	nir

Disassembly of section .text.startup.main:

0000303c <main>:

/***************************************************/
//main
/**************************************************/
int main(void) 
{
    303c:	14d2      	push      	r4-r5, r15
  float VDD = 0;
  int led_breath_cnt = 0;

  APT32F102_init();						//102 initial
    303e:	e3fffb87 	bsr      	0x274c	// 274c <APT32F102_init>
  BT0_Init();
    3042:	e000012d 	bsr      	0x329c	// 329c <BT0_Init>
  USART1_Init();
    3046:	e0000049 	bsr      	0x30d8	// 30d8 <USART1_Init>
  ADC_Init();
    304a:	e0000187 	bsr      	0x3358	// 3358 <ADC_Init>
  LED_GPIO_Init();
    304e:	e000023d 	bsr      	0x34c8	// 34c8 <LED_GPIO_Init>
  LED_Breath_Init();
    3052:	e000025d 	bsr      	0x350c	// 350c <LED_Breath_Init>
  Soft_PWM_Init();
    3056:	e0000287 	bsr      	0x3564	// 3564 <Soft_PWM_Init>
  printf("INIT DONE\n");
    305a:	100a      	lrw      	r0, 0x4d90	// 3080 <main+0x44>
    305c:	e3fff484 	bsr      	0x1964	// 1964 <__GI_puts>
  int led_breath_cnt = 0;
    3060:	3400      	movi      	r4, 0
      // }
      if(led_breath_cnt >= 1)   // 10us
      {
        led_breath_cnt = 0;
        // LED_Breath_Process(&led1);
        Soft_PWM(&pwm1);
    3062:	10a9      	lrw      	r5, 0x20000350	// 3084 <main+0x48>
      SYSCON_IWDCNT_Reload();          // 喂狗
    3064:	e3fff63e 	bsr      	0x1ce0	// 1ce0 <SYSCON_IWDCNT_Reload>
      ADC_Convert();                   // 转换ADC数据
    3068:	e00001e8 	bsr      	0x3438	// 3438 <ADC_Convert>
      if(led_breath_cnt >= 1)   // 10us
    306c:	3c41      	cmpnei      	r4, 1
    306e:	0804      	bt      	0x3076	// 3076 <main+0x3a>
        Soft_PWM(&pwm1);
    3070:	6c17      	mov      	r0, r5
    3072:	e0000291 	bsr      	0x3594	// 3594 <Soft_PWM>
      }
      systick_delay_us(10);
    3076:	300a      	movi      	r0, 10
    3078:	e00000b8 	bsr      	0x31e8	// 31e8 <systick_delay_us>
      led_breath_cnt++;
    307c:	3401      	movi      	r4, 1
      SYSCON_IWDCNT_Reload();          // 喂狗
    307e:	07f3      	br      	0x3064	// 3064 <main+0x28>
    3080:	00004d90 	.long	0x00004d90
    3084:	20000350 	.long	0x20000350

Disassembly of section .text.__divsi3:

00003088 <__divsi3>:
CSP_BT_T    	*BT1      = (CSP_BT_T   *)APB_BT1Base ;
CSP_CRC_T   	*CRC      = (CSP_CRC_T  *)AHB_CRCBase ;
CSP_HWD_T   	*HWD      = (CSP_HWD_T  *)APB_HWDBase ;

int __divsi3 (  int a,   int b)
{   
    3088:	14c1      	push      	r4
	int PSR;
	__asm volatile(
    308a:	c0006023 	mfcr      	r3, cr<0, 0>
    308e:	c0807020 	psrclr      	ie
					"mfcr %0 , psr \n\r"
					"psrclr ie \n\r"
					: "=r"(PSR)
				   );

	HWD->CR = 0;
    3092:	1046      	lrw      	r2, 0x20000000	// 30a8 <__divsi3+0x20>
    3094:	3400      	movi      	r4, 0
    3096:	9240      	ld.w      	r2, (r2, 0x0)
    3098:	b284      	st.w      	r4, (r2, 0x10)
	HWD->DIVIDENT = a;
	HWD->DIVISOR = b;

	PSR |= 0x80000000;
    309a:	3bbf      	bseti      	r3, 31
	HWD->DIVIDENT = a;
    309c:	b200      	st.w      	r0, (r2, 0x0)
	HWD->DIVISOR = b;
    309e:	b221      	st.w      	r1, (r2, 0x4)
	__asm volatile(
    30a0:	c0036420 	mtcr      	r3, cr<0, 0>
					 "mtcr %0 , psr \n\r"
					 : 
					 :"r"(PSR)
					);
					
	return HWD->QUOTIENT;
    30a4:	9202      	ld.w      	r0, (r2, 0x8)
}
    30a6:	1481      	pop      	r4
    30a8:	20000000 	.long	0x20000000

Disassembly of section .text.__udivsi3:

000030ac <__udivsi3>:
 unsigned int __udivsi3 ( unsigned int a,  unsigned int b)
{   
    30ac:	14c1      	push      	r4
	int PSR;
	__asm volatile(
    30ae:	c0006023 	mfcr      	r3, cr<0, 0>
    30b2:	c0807020 	psrclr      	ie
					"mfcr %0 , psr \n\r"
					"psrclr ie \n\r"
					: "=r"(PSR)
				   );
	
	HWD->CR = 1;
    30b6:	1046      	lrw      	r2, 0x20000000	// 30cc <__udivsi3+0x20>
    30b8:	3401      	movi      	r4, 1
    30ba:	9240      	ld.w      	r2, (r2, 0x0)
    30bc:	b284      	st.w      	r4, (r2, 0x10)
	HWD->DIVIDENT = a;
	HWD->DIVISOR = b;

	PSR |= 0x80000000;
    30be:	3bbf      	bseti      	r3, 31
	HWD->DIVIDENT = a;
    30c0:	b200      	st.w      	r0, (r2, 0x0)
	HWD->DIVISOR = b;
    30c2:	b221      	st.w      	r1, (r2, 0x4)
	__asm volatile(
    30c4:	c0036420 	mtcr      	r3, cr<0, 0>
					 "mtcr %0 , psr \n\r"
					 : 
					 :"r"(PSR)
					);

	return HWD->QUOTIENT;
    30c8:	9202      	ld.w      	r0, (r2, 0x8)
}
    30ca:	1481      	pop      	r4
    30cc:	20000000 	.long	0x20000000

Disassembly of section .text.CK_CPU_EnAllNormalIrq:

000030d0 <CK_CPU_EnAllNormalIrq>:
}


void CK_CPU_EnAllNormalIrq(void)
{
  asm  ("psrset ee,ie");
    30d0:	c1807420 	psrset      	ee, ie
}
    30d4:	783c      	jmp      	r15

Disassembly of section .text.USART1_Init:

000030d8 <USART1_Init>:
 * @retval 无
 * @note   该函数初始化UART1，使用PA0.4->RXD1, PB0.3->TXD1，开启接收中断，发送完成中断
 * @warning 无
 */
void USART1_Init(void)
{
    30d8:	14d1      	push      	r4, r15
    UART1_DeInit();                             // 先将UART1复位
    30da:	e3fff7ff 	bsr      	0x20d8	// 20d8 <UART1_DeInit>
    UART_IO_Init(IO_UART1,1);                   // 使用PA0.4->RXD1, PB0.3->TXD1
    30de:	3101      	movi      	r1, 1
    30e0:	3001      	movi      	r0, 1
    30e2:	e3fff815 	bsr      	0x210c	// 210c <UART_IO_Init>
	UARTInitRxIntEn(UART1,416,UART_PAR_NONE);   // 开启接收，发送，接受中断,波特率=48M/416=115200,无校验位
    30e6:	1088      	lrw      	r4, 0x2000003c	// 3104 <USART1_Init+0x2c>
    30e8:	31d0      	movi      	r1, 208
    30ea:	4121      	lsli      	r1, r1, 1
    30ec:	9400      	ld.w      	r0, (r4, 0x0)
    30ee:	3200      	movi      	r2, 0
    30f0:	e3fff884 	bsr      	0x21f8	// 21f8 <UARTInitRxIntEn>
	UART1->CTRL|=UART_TX_DONE_INT;              // 开启发送完成中断
    30f4:	9440      	ld.w      	r2, (r4, 0x0)
    30f6:	9262      	ld.w      	r3, (r2, 0x8)
    30f8:	3bb3      	bseti      	r3, 19
    30fa:	b262      	st.w      	r3, (r2, 0x8)
	UART1_Int_Enable();                         // 使能UART1中断
    30fc:	e3fff7fa 	bsr      	0x20f0	// 20f0 <UART1_Int_Enable>
}
    3100:	1491      	pop      	r4, r15
    3102:	0000      	bkpt
    3104:	2000003c 	.long	0x2000003c

Disassembly of section .text.UART1IntHandler:

00003108 <UART1IntHandler>:
 * @retval 无
 * @note   该函数处理UART1的接收中断、发送中断、发送完成中断和溢出中断。
 * @warning 无
 */
void UART1IntHandler(void)
{
    3108:	1460      	nie
    310a:	1462      	ipush
	u8 data = 0;
    
    // 接收中断处理
    if((UART1->ISR&UART_RX_INT_S)==UART_RX_INT_S)
    310c:	107f      	lrw      	r3, 0x2000003c	// 3188 <UART1IntHandler+0x80>
    310e:	3102      	movi      	r1, 2
    3110:	9360      	ld.w      	r3, (r3, 0x0)
    3112:	9343      	ld.w      	r2, (r3, 0xc)
    3114:	6884      	and      	r2, r1
    3116:	3a40      	cmpnei      	r2, 0
    3118:	0c1a      	bf      	0x314c	// 314c <UART1IntHandler+0x44>
    {
        UART1->ISR = UART_RX_INT_S;         // 清除接收中断标志位
    311a:	b323      	st.w      	r1, (r3, 0xc)
        
        // 只有在接收模式下才处理接收数据
        if(USART1_half_duplex_mode == 0)
    311c:	105c      	lrw      	r2, 0x20000104	// 318c <UART1IntHandler+0x84>
    311e:	8220      	ld.b      	r1, (r2, 0x0)
    3120:	3940      	cmpnei      	r1, 0
    3122:	0813      	bt      	0x3148	// 3148 <UART1IntHandler+0x40>
        {
            // 处理接收到的数据
            USART1_rec[USART1_ZiJie_cnt] = (u8)UART1->DATA&0xff;
    3124:	8a01      	ld.h      	r0, (r2, 0x2)
    3126:	7401      	zexth      	r0, r0
    3128:	9320      	ld.w      	r1, (r3, 0x0)
    312a:	5a6e      	addi      	r3, r2, 4
    312c:	7444      	zextb      	r1, r1
    312e:	60c0      	addu      	r3, r0
    3130:	a320      	st.b      	r1, (r3, 0x0)
            USART1_ZiJie_cnt++;
    3132:	8a61      	ld.h      	r3, (r2, 0x2)
    3134:	2300      	addi      	r3, 1
    3136:	74cd      	zexth      	r3, r3
    3138:	aa61      	st.h      	r3, (r2, 0x2)
            if(USART1_ZiJie_cnt >= USART1_rec_len)
    313a:	8a61      	ld.h      	r3, (r2, 0x2)
    313c:	74cd      	zexth      	r3, r3
    313e:	3195      	movi      	r1, 149
    3140:	64c4      	cmphs      	r1, r3
    3142:	0803      	bt      	0x3148	// 3148 <UART1IntHandler+0x40>
            {
                USART1_ZiJie_cnt = 0;
    3144:	3300      	movi      	r3, 0
    3146:	aa61      	st.h      	r3, (r2, 0x2)
	}
	else if ((UART1->ISR&UART_TX_IOV_S)==UART_TX_IOV_S)
	{
		UART1->ISR=UART_TX_IOV_S;
	}
}
    3148:	1463      	ipop
    314a:	1461      	nir
    else if((UART1->ISR & UART_TX_INT_S)==UART_TX_INT_S)
    314c:	9343      	ld.w      	r2, (r3, 0xc)
    314e:	3101      	movi      	r1, 1
    3150:	6884      	and      	r2, r1
    3152:	3a40      	cmpnei      	r2, 0
    3154:	0c03      	bf      	0x315a	// 315a <UART1IntHandler+0x52>
		UART1->ISR=UART_TX_IOV_S;
    3156:	b323      	st.w      	r1, (r3, 0xc)
}
    3158:	07f8      	br      	0x3148	// 3148 <UART1IntHandler+0x40>
    else if((UART1->ISR & UART_TX_DONE_S)==UART_TX_DONE_S)
    315a:	3280      	movi      	r2, 128
    315c:	9323      	ld.w      	r1, (r3, 0xc)
    315e:	424c      	lsli      	r2, r2, 12
    3160:	6848      	and      	r1, r2
    3162:	3940      	cmpnei      	r1, 0
    3164:	0c06      	bf      	0x3170	// 3170 <UART1IntHandler+0x68>
		UART1->ISR=UART_TX_DONE_S;
    3166:	b343      	st.w      	r2, (r3, 0xc)
        USART1_send_flag = 1;
    3168:	106a      	lrw      	r3, 0x20000184	// 3190 <UART1IntHandler+0x88>
    316a:	3201      	movi      	r2, 1
    316c:	a35a      	st.b      	r2, (r3, 0x1a)
    316e:	07ed      	br      	0x3148	// 3148 <UART1IntHandler+0x40>
    else if ((UART1->ISR&UART_RX_IOV_S)==UART_RX_IOV_S)
    3170:	9343      	ld.w      	r2, (r3, 0xc)
    3172:	3108      	movi      	r1, 8
    3174:	6884      	and      	r2, r1
    3176:	3a40      	cmpnei      	r2, 0
    3178:	0bef      	bt      	0x3156	// 3156 <UART1IntHandler+0x4e>
	else if ((UART1->ISR&UART_TX_IOV_S)==UART_TX_IOV_S)
    317a:	9343      	ld.w      	r2, (r3, 0xc)
    317c:	3104      	movi      	r1, 4
    317e:	6884      	and      	r2, r1
    3180:	3a40      	cmpnei      	r2, 0
    3182:	0bea      	bt      	0x3156	// 3156 <UART1IntHandler+0x4e>
    3184:	07e2      	br      	0x3148	// 3148 <UART1IntHandler+0x40>
    3186:	0000      	bkpt
    3188:	2000003c 	.long	0x2000003c
    318c:	20000104 	.long	0x20000104
    3190:	20000184 	.long	0x20000184

Disassembly of section .text.USART_SendData:

00003194 <USART_SendData>:
void USART_SendData(CSP_UART_T *uart,u8 txdata_u8)
{
    u32 Data;
    
    // 切换到发送模式
    USART1_half_duplex_mode = 1;
    3194:	1067      	lrw      	r3, 0x20000104	// 31b0 <USART_SendData+0x1c>
    3196:	3201      	movi      	r2, 1
    3198:	a340      	st.b      	r2, (r3, 0x0)
    
    // 发送数据
    uart->DATA = txdata_u8;
    while(USART1_send_flag == 0);
    319a:	3280      	movi      	r2, 128
    uart->DATA = txdata_u8;
    319c:	b020      	st.w      	r1, (r0, 0x0)
    while(USART1_send_flag == 0);
    319e:	608c      	addu      	r2, r3
    31a0:	823a      	ld.b      	r1, (r2, 0x1a)
    31a2:	3940      	cmpnei      	r1, 0
    31a4:	0ffe      	bf      	0x31a0	// 31a0 <USART_SendData+0xc>
    USART1_send_flag = 0;
    31a6:	3100      	movi      	r1, 0
    31a8:	a23a      	st.b      	r1, (r2, 0x1a)

    USART1_half_duplex_mode = 0;
    31aa:	3200      	movi      	r2, 0
    31ac:	a340      	st.b      	r2, (r3, 0x0)
}
    31ae:	783c      	jmp      	r15
    31b0:	20000104 	.long	0x20000104

Disassembly of section .text.fputc:

000031b4 <fputc>:
    }
}


int fputc(int ch,FILE *p) 
{
    31b4:	14d1      	push      	r4, r15
    USART_SendData(UART1,(u8)ch);
    31b6:	1065      	lrw      	r3, 0x2000003c	// 31c8 <fputc+0x14>
{
    31b8:	6d03      	mov      	r4, r0
    USART_SendData(UART1,(u8)ch);
    31ba:	7440      	zextb      	r1, r0
    31bc:	9300      	ld.w      	r0, (r3, 0x0)
    31be:	e3ffffeb 	bsr      	0x3194	// 3194 <USART_SendData>
    return ch;
}
    31c2:	6c13      	mov      	r0, r4
    31c4:	1491      	pop      	r4, r15
    31c6:	0000      	bkpt
    31c8:	2000003c 	.long	0x2000003c

Disassembly of section .text.CORET_Init:

000031cc <CORET_Init>:
 * @retval 无
 * @note   初始化CORET定时器后，CORET_Init_flag标志位会被设置为1，后续调用systick_delay_us和systick_delay_ms函数时，会先检查该标志位是否为0，若为0则先调用CORET_Init初始化定时器。
 * @warning 无
 */
void CORET_Init(void)
{
    31cc:	14d0      	push      	r15
    SYSCON_General_CMD(ENABLE,ENDIS_SYSTICK); //使能 STCLK 时钟
    31ce:	3180      	movi      	r1, 128
    31d0:	4124      	lsli      	r1, r1, 4
    31d2:	3001      	movi      	r0, 1
    31d4:	e3fff4f8 	bsr      	0x1bc4	// 1bc4 <SYSCON_General_CMD>
    CK801->CORET_CSR |= 0X04;           //使用时钟源为CORECLK 48MHZ 不分频
    31d8:	1063      	lrw      	r3, 0x20000064	// 31e4 <CORET_Init+0x18>
    31da:	9340      	ld.w      	r2, (r3, 0x0)
    31dc:	9264      	ld.w      	r3, (r2, 0x10)
    31de:	3ba2      	bseti      	r3, 2
    31e0:	b264      	st.w      	r3, (r2, 0x10)
}
    31e2:	1490      	pop      	r15
    31e4:	20000064 	.long	0x20000064

Disassembly of section .text.systick_delay_us:

000031e8 <systick_delay_us>:
 * @retval 无
 * @note   延时时间范围：0~349,525us
 * @warning 无
 */
void systick_delay_us(unsigned int nus)
{
    31e8:	14d2      	push      	r4-r5, r15
    u32 temp;
    if(CORET_Init_flag == 0)
    31ea:	1090      	lrw      	r4, 0x2000023b	// 3228 <systick_delay_us+0x40>
    31ec:	8460      	ld.b      	r3, (r4, 0x0)
    31ee:	3b40      	cmpnei      	r3, 0
{
    31f0:	6d43      	mov      	r5, r0
    if(CORET_Init_flag == 0)
    31f2:	0805      	bt      	0x31fc	// 31fc <systick_delay_us+0x14>
    {
        CORET_Init();
    31f4:	e3ffffec 	bsr      	0x31cc	// 31cc <CORET_Init>
        CORET_Init_flag = 1;
    31f8:	3301      	movi      	r3, 1
    31fa:	a460      	st.b      	r3, (r4, 0x0)
    }
    CK801->CORET_RVR = nus*(CORECLK/1000000);
    31fc:	4541      	lsli      	r2, r5, 1
    31fe:	5a14      	addu      	r0, r2, r5
    3200:	106b      	lrw      	r3, 0x20000064	// 322c <systick_delay_us+0x44>
    CK801->CORET_CVR = 0x00;			// Clear counter and flag
    3202:	3200      	movi      	r2, 0
    CK801->CORET_RVR = nus*(CORECLK/1000000);
    3204:	9360      	ld.w      	r3, (r3, 0x0)
    3206:	4004      	lsli      	r0, r0, 4
    3208:	b305      	st.w      	r0, (r3, 0x14)
    CK801->CORET_CVR = 0x00;			// Clear counter and flag
    320a:	b346      	st.w      	r2, (r3, 0x18)
    CK801->CORET_CSR|= 0x01;            // Coret 计时开始
    320c:	9344      	ld.w      	r2, (r3, 0x10)
    320e:	3aa0      	bseti      	r2, 0
    3210:	b344      	st.w      	r2, (r3, 0x10)
    do
    {
        temp=CK801->CORET_CSR;
    }
    while(temp&0x01 && !(temp&(1<<16)));//wait for the time reach 
    3212:	1028      	lrw      	r1, 0x10001	// 3230 <systick_delay_us+0x48>
        temp=CK801->CORET_CSR;
    3214:	9344      	ld.w      	r2, (r3, 0x10)
    while(temp&0x01 && !(temp&(1<<16)));//wait for the time reach 
    3216:	6884      	and      	r2, r1
    3218:	3a41      	cmpnei      	r2, 1
    321a:	0ffd      	bf      	0x3214	// 3214 <systick_delay_us+0x2c>
	CK801->CORET_CSR &= 0Xfffffffe;       //close the count
    321c:	9344      	ld.w      	r2, (r3, 0x10)
    321e:	3a80      	bclri      	r2, 0
    3220:	b344      	st.w      	r2, (r3, 0x10)
    CK801->CORET_CVR = 0x00;       //clear timer value    
    3222:	3200      	movi      	r2, 0
    3224:	b346      	st.w      	r2, (r3, 0x18)
}
    3226:	1492      	pop      	r4-r5, r15
    3228:	2000023b 	.long	0x2000023b
    322c:	20000064 	.long	0x20000064
    3230:	00010001 	.long	0x00010001

Disassembly of section .text.systick_delay_ms:

00003234 <systick_delay_ms>:
 * @note   阻塞延时n毫秒,由于SysTick计数器的最大值限制，如果一次性延时的时间过长(LOAD值超过0xFFFFFF).会导致无法实现精确的延时.通过将延时分为多个不超过STEP_DELAY_MS(50ms)的段，逐段完成延时，可以实现任意长度的毫秒延时。
选择50ms作为单次最大延时,是为了在保证准确性的前提下,尽可能减少循环次数.
 * @warning 无
 */
void systick_delay_ms(unsigned int nms)
{
    3234:	14d3      	push      	r4-r6, r15
    u32 temp;
    if(CORET_Init_flag == 0)
    3236:	10b5      	lrw      	r5, 0x2000023b	// 3288 <systick_delay_ms+0x54>
    3238:	8560      	ld.b      	r3, (r5, 0x0)
    323a:	3b40      	cmpnei      	r3, 0
{
    323c:	6d03      	mov      	r4, r0
    if(CORET_Init_flag == 0)
    323e:	0805      	bt      	0x3248	// 3248 <systick_delay_ms+0x14>
    {
        CORET_Init();
    3240:	e3ffffc6 	bsr      	0x31cc	// 31cc <CORET_Init>
        CORET_Init_flag = 1;
    3244:	3301      	movi      	r3, 1
    3246:	a560      	st.b      	r3, (r5, 0x0)
            CK801->CORET_RVR = DELAY_MAX_MS*(CORECLK/1000);
            nms -= DELAY_MAX_MS;
        }
        else
        {
            CK801->CORET_RVR = nms*(CORECLK/1000);
    3248:	1071      	lrw      	r3, 0x20000064	// 328c <systick_delay_ms+0x58>
    324a:	1032      	lrw      	r1, 0xbb80	// 3290 <systick_delay_ms+0x5c>
    324c:	9360      	ld.w      	r3, (r3, 0x0)
            CK801->CORET_RVR = DELAY_MAX_MS*(CORECLK/1000);
    324e:	10b2      	lrw      	r5, 0x249f00	// 3294 <systick_delay_ms+0x60>
        CK801->CORET_CSR|= 0x01;            // Coret 计时开始
        do
        {
            temp=CK801->CORET_CSR;
        }
        while(temp&0x01 && !(temp&(1<<16)));//wait for the time reach 
    3250:	10d2      	lrw      	r6, 0x10001	// 3298 <systick_delay_ms+0x64>
    while (nms)
    3252:	3c40      	cmpnei      	r4, 0
    3254:	0802      	bt      	0x3258	// 3258 <systick_delay_ms+0x24>
        CK801->CORET_CSR &= 0Xfffffffe;       //close the count
        CK801->CORET_CVR = 0x00;       //clear timer value    
    }
}
    3256:	1493      	pop      	r4-r6, r15
        if(nms > DELAY_MAX_MS)
    3258:	3232      	movi      	r2, 50
    325a:	6508      	cmphs      	r2, r4
    325c:	0812      	bt      	0x3280	// 3280 <systick_delay_ms+0x4c>
            CK801->CORET_RVR = DELAY_MAX_MS*(CORECLK/1000);
    325e:	b3a5      	st.w      	r5, (r3, 0x14)
            nms -= DELAY_MAX_MS;
    3260:	2c31      	subi      	r4, 50
        CK801->CORET_CVR = 0x00;			// Clear counter and flag
    3262:	3200      	movi      	r2, 0
    3264:	b346      	st.w      	r2, (r3, 0x18)
        CK801->CORET_CSR|= 0x01;            // Coret 计时开始
    3266:	9344      	ld.w      	r2, (r3, 0x10)
    3268:	3aa0      	bseti      	r2, 0
    326a:	b344      	st.w      	r2, (r3, 0x10)
            temp=CK801->CORET_CSR;
    326c:	9344      	ld.w      	r2, (r3, 0x10)
        while(temp&0x01 && !(temp&(1<<16)));//wait for the time reach 
    326e:	6898      	and      	r2, r6
    3270:	3a41      	cmpnei      	r2, 1
    3272:	0ffd      	bf      	0x326c	// 326c <systick_delay_ms+0x38>
        CK801->CORET_CSR &= 0Xfffffffe;       //close the count
    3274:	9344      	ld.w      	r2, (r3, 0x10)
    3276:	3a80      	bclri      	r2, 0
    3278:	b344      	st.w      	r2, (r3, 0x10)
        CK801->CORET_CVR = 0x00;       //clear timer value    
    327a:	3200      	movi      	r2, 0
    327c:	b346      	st.w      	r2, (r3, 0x18)
    327e:	07ea      	br      	0x3252	// 3252 <systick_delay_ms+0x1e>
            CK801->CORET_RVR = nms*(CORECLK/1000);
    3280:	7d04      	mult      	r4, r1
    3282:	b385      	st.w      	r4, (r3, 0x14)
            nms = 0;
    3284:	3400      	movi      	r4, 0
    3286:	07ee      	br      	0x3262	// 3262 <systick_delay_ms+0x2e>
    3288:	2000023b 	.long	0x2000023b
    328c:	20000064 	.long	0x20000064
    3290:	0000bb80 	.long	0x0000bb80
    3294:	00249f00 	.long	0x00249f00
    3298:	00010001 	.long	0x00010001

Disassembly of section .text.BT0_Init:

0000329c <BT0_Init>:
 * @retval 无
 * @note   该函数初始化BT0定时器,设置BT0为连续计数模式,48分频,计数周期为1us
 * @warning 无
 */
void BT0_Init(void)
{
    329c:	14d2      	push      	r4-r5, r15
    329e:	1424      	subi      	r14, r14, 16
    BT_DeInit(BT0);             // 先将BT0复位
    32a0:	1097      	lrw      	r4, 0x2000000c	// 32fc <BT0_Init+0x60>
	BT_IO_Init(BT0_PA15);       // 初始化PA0.15的IO引脚,设置为BT0的输出模式
    // 配置BT0，计数器时钟使能,预分频器为47,立即模式(START控制位一旦被清除BT就立即停止工作),连续计数模式,基于PCLK分频计数
	BT_Configure(BT0,BTCLK_EN,47,BT_IMMEDIATE,BT_CONTINUOUS,BT_PCLKDIV);
    32a2:	3500      	movi      	r5, 0
    BT_DeInit(BT0);             // 先将BT0复位
    32a4:	9400      	ld.w      	r0, (r4, 0x0)
    32a6:	e3fff62b 	bsr      	0x1efc	// 1efc <BT_DeInit>
	BT_IO_Init(BT0_PA15);       // 初始化PA0.15的IO引脚,设置为BT0的输出模式
    32aa:	3007      	movi      	r0, 7
    32ac:	e3fff636 	bsr      	0x1f18	// 1f18 <BT_IO_Init>
	BT_Configure(BT0,BTCLK_EN,47,BT_IMMEDIATE,BT_CONTINUOUS,BT_PCLKDIV);
    32b0:	9400      	ld.w      	r0, (r4, 0x0)
    32b2:	b8a1      	st.w      	r5, (r14, 0x4)
    32b4:	b8a0      	st.w      	r5, (r14, 0x0)
    32b6:	3308      	movi      	r3, 8
    32b8:	322f      	movi      	r2, 47
    32ba:	3101      	movi      	r1, 1
    32bc:	e3fff6d8 	bsr      	0x206c	// 206c <BT_Configure>
    // 配置BT0,设置BT开始计数时为高电平,BT停止计数时为低电平,禁止外部触发,同步命令禁用,单次触发模式,禁用硬件自动触发,硬件自动重载(当CNT计数值等于PRDR时， CNT自动清零，重新开始计数)
	BT_ControlSet_Configure(BT0,BT_START_HIGH,BT_IDLE_LOW,BT_SYNC_DIS,BT_SYNCMD_DIS,BT_OSTMDX_ONCE,BT_AREARM_DIS,BT_CNTRLD_EN);
    32c0:	3380      	movi      	r3, 128
    32c2:	4363      	lsli      	r3, r3, 3
    32c4:	b861      	st.w      	r3, (r14, 0x4)
    32c6:	9400      	ld.w      	r0, (r4, 0x0)
    32c8:	3300      	movi      	r3, 0
    32ca:	b8a3      	st.w      	r5, (r14, 0xc)
    32cc:	b8a2      	st.w      	r5, (r14, 0x8)
    32ce:	b8a0      	st.w      	r5, (r14, 0x0)
    32d0:	3200      	movi      	r2, 0
    32d2:	3180      	movi      	r1, 128
    32d4:	e3fff6d8 	bsr      	0x2084	// 2084 <BT_ControlSet_Configure>
    BT_Period_CMP_Write(BT0,1000,1000);     // 设置BT0的周期寄存器为1000,比较寄存器为1000
    32d8:	32fa      	movi      	r2, 250
    32da:	4242      	lsli      	r2, r2, 2
    32dc:	6c4b      	mov      	r1, r2
    32de:	9400      	ld.w      	r0, (r4, 0x0)
    32e0:	e3fff6e8 	bsr      	0x20b0	// 20b0 <BT_Period_CMP_Write>
	BT_Start(BT0);          // 使能BT0的计数器
    32e4:	9400      	ld.w      	r0, (r4, 0x0)
    32e6:	e3fff6bf 	bsr      	0x2064	// 2064 <BT_Start>
	BT_ConfigInterrupt_CMD(BT0,ENABLE,BT_PEND);     // 使能BT0的PEND中断
    32ea:	9400      	ld.w      	r0, (r4, 0x0)
    32ec:	3201      	movi      	r2, 1
    32ee:	3101      	movi      	r1, 1
    32f0:	e3fff6e3 	bsr      	0x20b6	// 20b6 <BT_ConfigInterrupt_CMD>
	BT0_INT_ENABLE();                   // 使能BT0的中断
    32f4:	e3fff6ea 	bsr      	0x20c8	// 20c8 <BT0_INT_ENABLE>
}
    32f8:	1404      	addi      	r14, r14, 16
    32fa:	1492      	pop      	r4-r5, r15
    32fc:	2000000c 	.long	0x2000000c

Disassembly of section .text.BT0IntHandler:

00003300 <BT0IntHandler>:
 * @retval 无
 * @note   该函数现主要处理BT0的PEND中断,每1ms进入一次
 * @warning 无
 */
void BT0IntHandler(void) 
{
    3300:	1460      	nie
    3302:	1462      	ipush
    // ISR content ...
	if((BT0->MISR&BT_PEND)==BT_PEND)				//BT0 PEND interrupt
    3304:	1072      	lrw      	r3, 0x2000000c	// 334c <BT0IntHandler+0x4c>
    3306:	3101      	movi      	r1, 1
    3308:	9360      	ld.w      	r3, (r3, 0x0)
    330a:	934c      	ld.w      	r2, (r3, 0x30)
    330c:	6884      	and      	r2, r1
    330e:	3a40      	cmpnei      	r2, 0
    3310:	0c0c      	bf      	0x3328	// 3328 <BT0IntHandler+0x28>
	{
		BT0->ICR = BT_PEND;
    3312:	b32d      	st.w      	r1, (r3, 0x34)
        if(delay.timer_ms < 1000000)
    3314:	104f      	lrw      	r2, 0xf423f	// 3350 <BT0IntHandler+0x50>
    3316:	1070      	lrw      	r3, 0x20000330	// 3354 <BT0IntHandler+0x54>
    3318:	9320      	ld.w      	r1, (r3, 0x0)
    331a:	6448      	cmphs      	r2, r1
    331c:	0c04      	bf      	0x3324	// 3324 <BT0IntHandler+0x24>
        {
            delay.timer_ms++;
    331e:	9340      	ld.w      	r2, (r3, 0x0)
    3320:	2200      	addi      	r2, 1
    3322:	b340      	st.w      	r2, (r3, 0x0)
	} 
	else if((BT0->MISR&BT_EVTRG)==BT_EVTRG)			//BT0 Event trigger interrupt
	{
		BT0->ICR = BT_EVTRG;
	} 
}
    3324:	1463      	ipop
    3326:	1461      	nir
	else if((BT0->MISR&BT_CMP)==BT_CMP)				//BT0 CMP Match interrupt 
    3328:	934c      	ld.w      	r2, (r3, 0x30)
    332a:	3102      	movi      	r1, 2
    332c:	6884      	and      	r2, r1
    332e:	3a40      	cmpnei      	r2, 0
    3330:	0c03      	bf      	0x3336	// 3336 <BT0IntHandler+0x36>
		BT0->ICR = BT_EVTRG;
    3332:	b32d      	st.w      	r1, (r3, 0x34)
}
    3334:	07f8      	br      	0x3324	// 3324 <BT0IntHandler+0x24>
	else if((BT0->MISR&BT_OVF)==BT_OVF)				//BT0 OVF interrupt
    3336:	934c      	ld.w      	r2, (r3, 0x30)
    3338:	3104      	movi      	r1, 4
    333a:	6884      	and      	r2, r1
    333c:	3a40      	cmpnei      	r2, 0
    333e:	0bfa      	bt      	0x3332	// 3332 <BT0IntHandler+0x32>
	else if((BT0->MISR&BT_EVTRG)==BT_EVTRG)			//BT0 Event trigger interrupt
    3340:	934c      	ld.w      	r2, (r3, 0x30)
    3342:	3108      	movi      	r1, 8
    3344:	6884      	and      	r2, r1
    3346:	3a40      	cmpnei      	r2, 0
    3348:	0bf5      	bt      	0x3332	// 3332 <BT0IntHandler+0x32>
    334a:	07ed      	br      	0x3324	// 3324 <BT0IntHandler+0x24>
    334c:	2000000c 	.long	0x2000000c
    3350:	000f423f 	.long	0x000f423f
    3354:	20000330 	.long	0x20000330

Disassembly of section .text.ADC_Init:

00003358 <ADC_Init>:
 * @retval 无
 * @note   初始化ADC为12位模式,单次转换,转换优先级为0(比这个寄存器数值低的序列有更高的优先权)
 * @warning 无
 */
void ADC_Init(void)
{
    3358:	14d0      	push      	r15
    335a:	1422      	subi      	r14, r14, 8
	ADC12_RESET_VALUE();            // 复位ADC
    335c:	e3fff754 	bsr      	0x2204	// 2204 <ADC12_RESET_VALUE>
	ADC12_CLK_CMD(ADC_CLK_CR , ENABLE);         // 使能ADC时钟
    3360:	3101      	movi      	r1, 1
    3362:	3002      	movi      	r0, 2
    3364:	e3fff79a 	bsr      	0x2298	// 2298 <ADC12_CLK_CMD>
	ADC12_Software_Reset();                     // 软件复位ADC
    3368:	e3fff7ae 	bsr      	0x22c4	// 22c4 <ADC12_Software_Reset>
    ADC12_Configure_VREF_Selecte(ADC12_VREFP_VDD_VREFN_VSS);    // 配置ADC参考电压为VDD
    336c:	3000      	movi      	r0, 0
    336e:	e3fff80d 	bsr      	0x2388	// 2388 <ADC12_Configure_VREF_Selecte>
    // 配置ADC为12位模式,单次转换,转换优先级为0(比这个寄存器数值低的序列有更高的优先权)
    // 采样保持周期=6个ADC时钟周期,ADC时钟分频为6*2(如果为0，那么PCLK不分频，否则FADC=PCLK/(2*PRLVAL))，转换次数为2
	ADC12_Configure_Mode(ADC12_12BIT, One_shot_mode, 0, 6, 6 ,12);       
    3372:	330c      	movi      	r3, 12
    3374:	b861      	st.w      	r3, (r14, 0x4)
    3376:	3306      	movi      	r3, 6
    3378:	b860      	st.w      	r3, (r14, 0x0)
    337a:	3200      	movi      	r2, 0
    337c:	3100      	movi      	r1, 0
    337e:	3001      	movi      	r0, 1
    3380:	e3fff7c6 	bsr      	0x230c	// 230c <ADC12_Configure_Mode>

	ADC12_ConversionChannel_Config(VSS_AD_Input,ADC12_CV_RepeatNum1,ADC12_AVGDIS,0);    // 配置ADC VSS电压为输入,转换次数为1,不使用平均采样,通道0
    3384:	3300      	movi      	r3, 0
    3386:	3200      	movi      	r2, 0
    3388:	3100      	movi      	r1, 0
    338a:	301e      	movi      	r0, 30
    338c:	e3fff8ca 	bsr      	0x2520	// 2520 <ADC12_ConversionChannel_Config>
    ADC12_ConversionChannel_Config(VDD_AD_Input,ADC12_CV_RepeatNum1,ADC12_AVGDIS,1);   // 配置ADC VDD电压/4为输入,转换次数为1,不使用平均采样,通道1
    3390:	3301      	movi      	r3, 1
    3392:	3200      	movi      	r2, 0
    3394:	3100      	movi      	r1, 0
    3396:	301d      	movi      	r0, 29
    3398:	e3fff8c4 	bsr      	0x2520	// 2520 <ADC12_ConversionChannel_Config>
    ADC12_ConversionChannel_Config(VREF_AD_Input,ADC12_CV_RepeatNum1,ADC12_AVGDIS,2);    // 配置ADC内部参考电压为输入,转换次数为1,不使用平均采样,通道2
    339c:	3302      	movi      	r3, 2
    339e:	3200      	movi      	r2, 0
    33a0:	3100      	movi      	r1, 0
    33a2:	301c      	movi      	r0, 28
    33a4:	e3fff8be 	bsr      	0x2520	// 2520 <ADC12_ConversionChannel_Config>
    ADC12_ConversionChannel_Config(B1_AD_Input,ADC12_CV_RepeatNum1,ADC12_AVGDIS,3);    // 配置ADC B1电压为输入,转换次数为1,不使用平均采样,通道3
    33a8:	3303      	movi      	r3, 3
    33aa:	3200      	movi      	r2, 0
    33ac:	3100      	movi      	r1, 0
    33ae:	3007      	movi      	r0, 7
    33b0:	e3fff8b8 	bsr      	0x2520	// 2520 <ADC12_ConversionChannel_Config>
    ADC12_ConversionChannel_Config(B2_AD_Input,ADC12_CV_RepeatNum1,ADC12_AVGDIS,4);    // 配置ADC B2电压为输入,转换次数为1,不使用平均采样,通道4
    33b4:	3304      	movi      	r3, 4
    33b6:	3200      	movi      	r2, 0
    33b8:	3100      	movi      	r1, 0
    33ba:	3008      	movi      	r0, 8
    33bc:	e3fff8b2 	bsr      	0x2520	// 2520 <ADC12_ConversionChannel_Config>
    ADC12_ConversionChannel_Config(B5_AD_Input,ADC12_CV_RepeatNum1,ADC12_AVGDIS,5);    // 配置ADC B5电压为输入,转换次数为1,不使用平均采样,通道5
    33c0:	3305      	movi      	r3, 5
    33c2:	3200      	movi      	r2, 0
    33c4:	3100      	movi      	r1, 0
    33c6:	300c      	movi      	r0, 12
    33c8:	e3fff8ac 	bsr      	0x2520	// 2520 <ADC12_ConversionChannel_Config>
    ADC12_ConversionChannel_Config(Charge_AD_Input,ADC12_CV_RepeatNum1,ADC12_AVGDIS,6);    // 配置ADC 充电电压为输入,转换次数为1,不使用平均采样,通道6
    33cc:	3306      	movi      	r3, 6
    33ce:	3200      	movi      	r2, 0
    33d0:	3100      	movi      	r1, 0
    33d2:	3009      	movi      	r0, 9
    33d4:	e3fff8a6 	bsr      	0x2520	// 2520 <ADC12_ConversionChannel_Config>
    ADC12_ConversionChannel_Config(_5V_AD_Input,ADC12_CV_RepeatNum1,ADC12_AVGDIS,7);    // 配置ADC 5V电压为输入,转换次数为1,不使用平均采样,通道7
    33d8:	3307      	movi      	r3, 7
    33da:	3200      	movi      	r2, 0
    33dc:	3100      	movi      	r1, 0
    33de:	300c      	movi      	r0, 12
    33e0:	e3fff8a0 	bsr      	0x2520	// 2520 <ADC12_ConversionChannel_Config>
    ADC12_ConversionChannel_Config(M_Current_AD_Input,ADC12_CV_RepeatNum1,ADC12_AVGDIS,8);    // 配置ADC 电机电流电压为输入,转换次数为1,不使用平均采样,通道8
    33e4:	3308      	movi      	r3, 8
    33e6:	3200      	movi      	r2, 0
    33e8:	3100      	movi      	r1, 0
    33ea:	300e      	movi      	r0, 14
    33ec:	e3fff89a 	bsr      	0x2520	// 2520 <ADC12_ConversionChannel_Config>
    ADC12_ConversionChannel_Config(NTC_AD_Input,ADC12_CV_RepeatNum1,ADC12_AVGDIS,9);    // 配置ADC NTC电压为输入,转换次数为1,不使用平均采样,通道9
    33f0:	3309      	movi      	r3, 9
    33f2:	3200      	movi      	r2, 0
    33f4:	3100      	movi      	r1, 0
    33f6:	3002      	movi      	r0, 2
    33f8:	e3fff894 	bsr      	0x2520	// 2520 <ADC12_ConversionChannel_Config>
    ADC12_ConversionChannel_Config(Charge_LED_AD_Input,ADC12_CV_RepeatNum1,ADC12_AVGDIS,10);    // 配置ADC 充电LED电压为输入,转换次数为1,不使用平均采样,通道10
    33fc:	330a      	movi      	r3, 10
    33fe:	3200      	movi      	r2, 0
    3400:	3100      	movi      	r1, 0
    3402:	3004      	movi      	r0, 4
    3404:	e3fff88e 	bsr      	0x2520	// 2520 <ADC12_ConversionChannel_Config>
    ADC12_ConversionChannel_Config(SW_AD_Input,ADC12_CV_RepeatNum1,ADC12_AVGDIS,11);    // 配置ADC 开关电压为输入,转换次数为1,不使用平均采样,通道11
    3408:	330b      	movi      	r3, 11
    340a:	3200      	movi      	r2, 0
    340c:	3100      	movi      	r1, 0
    340e:	3001      	movi      	r0, 1
    3410:	e3fff888 	bsr      	0x2520	// 2520 <ADC12_ConversionChannel_Config>

    ADC12_CMD(ENABLE);           // 使能ADC
    3414:	3001      	movi      	r0, 1
    3416:	e3fff75d 	bsr      	0x22d0	// 22d0 <ADC12_CMD>
    ADC12_ready_wait(); 	// 等待ADC准备好
    341a:	e3fff76f 	bsr      	0x22f8	// 22f8 <ADC12_ready_wait>
	ADC12_Control(ADC12_START);     // 启动ADC转换
    341e:	3008      	movi      	r0, 8
    3420:	e3fff724 	bsr      	0x2268	// 2268 <ADC12_Control>
}
    3424:	1402      	addi      	r14, r14, 8
    3426:	1490      	pop      	r15

Disassembly of section .text.ADC_Start:

00003428 <ADC_Start>:
 * @note   无
 * @warning 无
 */
void ADC_Start(void)
{
    ADC0->CR |= 1<<3;     // 启动ADC转换
    3428:	1063      	lrw      	r3, 0x20000050	// 3434 <ADC_Start+0xc>
    342a:	9340      	ld.w      	r2, (r3, 0x0)
    342c:	9264      	ld.w      	r3, (r2, 0x10)
    342e:	3ba3      	bseti      	r3, 3
    3430:	b264      	st.w      	r3, (r2, 0x10)
}
    3432:	783c      	jmp      	r15
    3434:	20000050 	.long	0x20000050

Disassembly of section .text.ADC_Convert:

00003438 <ADC_Convert>:
 * @retval 无
 * @note   该函数等待ADC转换完成,并将转换结果存储在AdcBuff数组中
 * @warning 无
 */
void ADC_Convert(void)
{
    3438:	14d1      	push      	r4, r15
    u8 i;
    if(ADC0->SR & 0x1)          // 等待ADC转换完成(1: 转换完成,ADC_DR中的数据有效,当ADC_DR被读取时该位自动清零)
    343a:	1162      	lrw      	r3, 0x20000050	// 34c0 <ADC_Convert+0x88>
    343c:	3101      	movi      	r1, 1
    343e:	9360      	ld.w      	r3, (r3, 0x0)
    3440:	9348      	ld.w      	r2, (r3, 0x20)
    3442:	6884      	and      	r2, r1
    3444:	3a40      	cmpnei      	r2, 0
    3446:	0c3a      	bf      	0x34ba	// 34ba <ADC_Convert+0x82>
    {
        AdcBuff[VSS_AD] = ADC0->DR[0];
    3448:	23ff      	addi      	r3, 256
    344a:	9320      	ld.w      	r1, (r3, 0x0)
    344c:	7445      	zexth      	r1, r1
    344e:	105e      	lrw      	r2, 0x2000023c	// 34c4 <ADC_Convert+0x8c>
        AdcBuff[Charge_AD] = ADC0->DR[6];
        AdcBuff[_5V_AD] = ADC0->DR[7];
        AdcBuff[M_Current_AD] = ADC0->DR[8];
        AdcBuff[NTC_AD] = ADC0->DR[9];
        AdcBuff[Charge_LED_AD] = ADC0->DR[10];
        AdcBuff[SW_AD] = ADC0->DR[11];
    3450:	3000      	movi      	r0, 0
        AdcBuff[VSS_AD] = ADC0->DR[0];
    3452:	aa20      	st.h      	r1, (r2, 0x0)
        AdcBuff[VDD_AD] = ADC0->DR[1];
    3454:	9321      	ld.w      	r1, (r3, 0x4)
    3456:	7445      	zexth      	r1, r1
    3458:	aa21      	st.h      	r1, (r2, 0x2)
        AdcBuff[VREF_AD] = ADC0->DR[2];
    345a:	9322      	ld.w      	r1, (r3, 0x8)
    345c:	7445      	zexth      	r1, r1
    345e:	aa22      	st.h      	r1, (r2, 0x4)
        AdcBuff[B1_AD] = ADC0->DR[3];
    3460:	9323      	ld.w      	r1, (r3, 0xc)
    3462:	7445      	zexth      	r1, r1
    3464:	aa23      	st.h      	r1, (r2, 0x6)
        AdcBuff[B2_AD] = ADC0->DR[4];
    3466:	9324      	ld.w      	r1, (r3, 0x10)
    3468:	7445      	zexth      	r1, r1
    346a:	aa24      	st.h      	r1, (r2, 0x8)
        AdcBuff[B5_AD] = ADC0->DR[5];
    346c:	9325      	ld.w      	r1, (r3, 0x14)
    346e:	7445      	zexth      	r1, r1
    3470:	aa25      	st.h      	r1, (r2, 0xa)
        AdcBuff[Charge_AD] = ADC0->DR[6];
    3472:	9326      	ld.w      	r1, (r3, 0x18)
    3474:	7445      	zexth      	r1, r1
    3476:	aa26      	st.h      	r1, (r2, 0xc)
        AdcBuff[_5V_AD] = ADC0->DR[7];
    3478:	9327      	ld.w      	r1, (r3, 0x1c)
    347a:	7445      	zexth      	r1, r1
    347c:	aa27      	st.h      	r1, (r2, 0xe)
        AdcBuff[M_Current_AD] = ADC0->DR[8];
    347e:	9328      	ld.w      	r1, (r3, 0x20)
    3480:	7445      	zexth      	r1, r1
    3482:	aa28      	st.h      	r1, (r2, 0x10)
        AdcBuff[NTC_AD] = ADC0->DR[9];
    3484:	9329      	ld.w      	r1, (r3, 0x24)
    3486:	7445      	zexth      	r1, r1
    3488:	aa29      	st.h      	r1, (r2, 0x12)
        AdcBuff[Charge_LED_AD] = ADC0->DR[10];
    348a:	932a      	ld.w      	r1, (r3, 0x28)
    348c:	7445      	zexth      	r1, r1
    348e:	aa2a      	st.h      	r1, (r2, 0x14)
        AdcBuff[SW_AD] = ADC0->DR[11];
    3490:	936b      	ld.w      	r3, (r3, 0x2c)
    3492:	74cd      	zexth      	r3, r3
    3494:	aa6b      	st.h      	r3, (r2, 0x16)

        for(i=0;i<Adc_Channel_MAX-1;i++)            // 使用VSS_AD的值作为零点校准基准
        {
            if(AdcBuff[i] > AdcBuff[VSS_AD])
    3496:	4061      	lsli      	r3, r0, 1
    3498:	60c8      	addu      	r3, r2
    349a:	8b80      	ld.h      	r4, (r3, 0x0)
    349c:	8a20      	ld.h      	r1, (r2, 0x0)
    349e:	7511      	zexth      	r4, r4
    34a0:	7445      	zexth      	r1, r1
    34a2:	6504      	cmphs      	r1, r4
    34a4:	080c      	bt      	0x34bc	// 34bc <ADC_Convert+0x84>
            {
                AdcBuff[i] -= AdcBuff[VSS_AD];
    34a6:	8a80      	ld.h      	r4, (r2, 0x0)
    34a8:	8b20      	ld.h      	r1, (r3, 0x0)
    34aa:	6052      	subu      	r1, r4
    34ac:	7445      	zexth      	r1, r1
    34ae:	2000      	addi      	r0, 1
        for(i=0;i<Adc_Channel_MAX-1;i++)            // 使用VSS_AD的值作为零点校准基准
    34b0:	384b      	cmpnei      	r0, 11
            }
            else
            {
                AdcBuff[i] = 0;
    34b2:	ab20      	st.h      	r1, (r3, 0x0)
        for(i=0;i<Adc_Channel_MAX-1;i++)            // 使用VSS_AD的值作为零点校准基准
    34b4:	0bf1      	bt      	0x3496	// 3496 <ADC_Convert+0x5e>
            }
        }
        ADC_Start();
    34b6:	e3ffffb9 	bsr      	0x3428	// 3428 <ADC_Start>
    }
}
    34ba:	1491      	pop      	r4, r15
                AdcBuff[i] = 0;
    34bc:	3100      	movi      	r1, 0
    34be:	07f8      	br      	0x34ae	// 34ae <ADC_Convert+0x76>
    34c0:	20000050 	.long	0x20000050
    34c4:	2000023c 	.long	0x2000023c

Disassembly of section .text.LED_GPIO_Init:

000034c8 <LED_GPIO_Init>:
 * @retval 无
 * @note   需要根据实际情况修改
 * @warning 无
 */
void LED_GPIO_Init(void)
{
    34c8:	14d1      	push      	r4, r15
    GPIO_Init(GPIOA0,9,Output);			
    34ca:	1086      	lrw      	r4, 0x2000004c	// 34e0 <LED_GPIO_Init+0x18>
    34cc:	3200      	movi      	r2, 0
    34ce:	9400      	ld.w      	r0, (r4, 0x0)
    34d0:	3109      	movi      	r1, 9
    34d2:	e3fff46f 	bsr      	0x1db0	// 1db0 <GPIO_Init>
	GPIO_Write_High(GPIOA0,9);	
    34d6:	9400      	ld.w      	r0, (r4, 0x0)
    34d8:	3109      	movi      	r1, 9
    34da:	e3fff4db 	bsr      	0x1e90	// 1e90 <GPIO_Write_High>
}
    34de:	1491      	pop      	r4, r15
    34e0:	2000004c 	.long	0x2000004c

Disassembly of section .text.LED1_Set_ON:

000034e4 <LED1_Set_ON>:
 * @retval 无
 * @note   需要根据实际情况修改
 * @warning 无
 */
void LED1_Set_ON(void)
{
    34e4:	14d0      	push      	r15
    // GPIO_SetBits(LED_GPIO_PORT, LED_GPIO_PIN);
    GPIO_Write_Low(GPIOA0,9);
    34e6:	1064      	lrw      	r3, 0x2000004c	// 34f4 <LED1_Set_ON+0x10>
    34e8:	3109      	movi      	r1, 9
    34ea:	9300      	ld.w      	r0, (r3, 0x0)
    34ec:	e3fff4d6 	bsr      	0x1e98	// 1e98 <GPIO_Write_Low>
}
    34f0:	1490      	pop      	r15
    34f2:	0000      	bkpt
    34f4:	2000004c 	.long	0x2000004c

Disassembly of section .text.LED1_Set_OFF:

000034f8 <LED1_Set_OFF>:
 * @retval 无
 * @note   需要根据实际情况修改
 * @warning 无
 */
void LED1_Set_OFF(void)
{
    34f8:	14d0      	push      	r15
    // GPIO_ResetBits(LED_GPIO_PORT, LED_GPIO_PIN);
    GPIO_Write_High(GPIOA0,9);
    34fa:	1064      	lrw      	r3, 0x2000004c	// 3508 <LED1_Set_OFF+0x10>
    34fc:	3109      	movi      	r1, 9
    34fe:	9300      	ld.w      	r0, (r3, 0x0)
    3500:	e3fff4c8 	bsr      	0x1e90	// 1e90 <GPIO_Write_High>
}
    3504:	1490      	pop      	r15
    3506:	0000      	bkpt
    3508:	2000004c 	.long	0x2000004c

Disassembly of section .text.LED_Breath_Init:

0000350c <LED_Breath_Init>:
 * @note   需要根据实际情况修改
 * @warning 无
 */
void LED_Breath_Init(void)
{
    led1.enabled = 1;
    350c:	1069      	lrw      	r3, 0x20000334	// 3530 <LED_Breath_Init+0x24>
    350e:	3201      	movi      	r2, 1
    3510:	a350      	st.b      	r2, (r3, 0x10)
    led1.brightness = LED_BREATH_MIN_BRIGHTNESS;
    3512:	3201      	movi      	r2, 1
    3514:	ab41      	st.h      	r2, (r3, 0x2)
    led1.breath_time_multiple = LED_BREATH_TIME_MULTIPLE;
    3516:	3204      	movi      	r2, 4
    3518:	ab42      	st.h      	r2, (r3, 0x4)
    led1.direction = 1;
    351a:	3201      	movi      	r2, 1
    351c:	a340      	st.b      	r2, (r3, 0x0)
    led1.update_timer = 0;
    351e:	3200      	movi      	r2, 0
    3520:	b342      	st.w      	r2, (r3, 0x8)
    led1.last_update_time = 0;
    3522:	b343      	st.w      	r2, (r3, 0xc)
    led1.LED_Set_ON = LED1_Set_ON;
    3524:	1044      	lrw      	r2, 0x34e4	// 3534 <LED_Breath_Init+0x28>
    3526:	b345      	st.w      	r2, (r3, 0x14)
    led1.LED_Set_OFF = LED1_Set_OFF;
    3528:	1044      	lrw      	r2, 0x34f8	// 3538 <LED_Breath_Init+0x2c>
    352a:	b346      	st.w      	r2, (r3, 0x18)
}
    352c:	783c      	jmp      	r15
    352e:	0000      	bkpt
    3530:	20000334 	.long	0x20000334
    3534:	000034e4 	.long	0x000034e4
    3538:	000034f8 	.long	0x000034f8

Disassembly of section .text.Set_ON:

0000353c <Set_ON>:
 * @retval 无
 * @note   需要根据实际情况修改
 * @warning 无
 */
void Set_ON(void)
{
    353c:	14d0      	push      	r15
    // GPIO_SetBits(LED_GPIO_PORT, LED_GPIO_PIN);
    GPIO_Write_High(GPIOA0,9);
    353e:	1064      	lrw      	r3, 0x2000004c	// 354c <Set_ON+0x10>
    3540:	3109      	movi      	r1, 9
    3542:	9300      	ld.w      	r0, (r3, 0x0)
    3544:	e3fff4a6 	bsr      	0x1e90	// 1e90 <GPIO_Write_High>
}
    3548:	1490      	pop      	r15
    354a:	0000      	bkpt
    354c:	2000004c 	.long	0x2000004c

Disassembly of section .text.Set_OFF:

00003550 <Set_OFF>:
 * @retval 无
 * @note   需要根据实际情况修改
 * @warning 无
 */
void Set_OFF(void)
{
    3550:	14d0      	push      	r15
    // GPIO_ResetBits(LED_GPIO_PORT, LED_GPIO_PIN);
    GPIO_Write_Low(GPIOA0,9);
    3552:	1064      	lrw      	r3, 0x2000004c	// 3560 <Set_OFF+0x10>
    3554:	3109      	movi      	r1, 9
    3556:	9300      	ld.w      	r0, (r3, 0x0)
    3558:	e3fff4a0 	bsr      	0x1e98	// 1e98 <GPIO_Write_Low>
}
    355c:	1490      	pop      	r15
    355e:	0000      	bkpt
    3560:	2000004c 	.long	0x2000004c

Disassembly of section .text.Soft_PWM_Init:

00003564 <Soft_PWM_Init>:



void Soft_PWM_Init(void)
{
    pwm1.state = SOFT_PWM_ENABLE;
    3564:	1069      	lrw      	r3, 0x20000350	// 3588 <Soft_PWM_Init+0x24>
    3566:	3201      	movi      	r2, 1
    3568:	b345      	st.w      	r2, (r3, 0x14)
    pwm1.period = 1000;
    356a:	32fa      	movi      	r2, 250
    356c:	4242      	lsli      	r2, r2, 2
    356e:	b340      	st.w      	r2, (r3, 0x0)
    pwm1.compare = 100;
    3570:	3264      	movi      	r2, 100
    3572:	b341      	st.w      	r2, (r3, 0x4)
    pwm1.counter = 0;
    3574:	3200      	movi      	r2, 0
    3576:	b342      	st.w      	r2, (r3, 0x8)
    pwm1.last_counter = 0;
    3578:	b343      	st.w      	r2, (r3, 0xc)
    pwm1.active_level = 0;
    357a:	a350      	st.b      	r2, (r3, 0x10)
    pwm1.dir = 0;
    357c:	a351      	st.b      	r2, (r3, 0x11)
    pwm1.Set_ON = Set_ON;
    357e:	1044      	lrw      	r2, 0x353c	// 358c <Soft_PWM_Init+0x28>
    3580:	b346      	st.w      	r2, (r3, 0x18)
    pwm1.Set_OFF = Set_OFF;
    3582:	1044      	lrw      	r2, 0x3550	// 3590 <Soft_PWM_Init+0x2c>
    3584:	b347      	st.w      	r2, (r3, 0x1c)
}
    3586:	783c      	jmp      	r15
    3588:	20000350 	.long	0x20000350
    358c:	0000353c 	.long	0x0000353c
    3590:	00003550 	.long	0x00003550

Disassembly of section .text.Soft_PWM:

00003594 <Soft_PWM>:



void Soft_PWM(soft_pwm_t* pwm)
{
    3594:	14d0      	push      	r15
    if(pwm->state == SOFT_PWM_ENABLE)
    3596:	9065      	ld.w      	r3, (r0, 0x14)
    3598:	3b41      	cmpnei      	r3, 1
    359a:	0815      	bt      	0x35c4	// 35c4 <Soft_PWM+0x30>
    {
        pwm->counter++;            // 更新时间戳
    359c:	9062      	ld.w      	r3, (r0, 0x8)
    359e:	2300      	addi      	r3, 1
    
        // PWM周期更新
        if (pwm->counter >= pwm->period)
    35a0:	9040      	ld.w      	r2, (r0, 0x0)
    35a2:	648c      	cmphs      	r3, r2
        pwm->counter++;            // 更新时间戳
    35a4:	b062      	st.w      	r3, (r0, 0x8)
        if (pwm->counter >= pwm->period)
    35a6:	0c03      	bf      	0x35ac	// 35ac <Soft_PWM+0x18>
        {
            pwm->counter = 0;
    35a8:	3300      	movi      	r3, 0
    35aa:	b062      	st.w      	r3, (r0, 0x8)
        }

        // PWM占空比输出
        if (pwm->counter <= pwm->compare)
    35ac:	9042      	ld.w      	r2, (r0, 0x8)
    35ae:	9061      	ld.w      	r3, (r0, 0x4)
    35b0:	648c      	cmphs      	r3, r2
    35b2:	8051      	ld.b      	r2, (r0, 0x11)
    35b4:	8070      	ld.b      	r3, (r0, 0x10)
    35b6:	0c08      	bf      	0x35c6	// 35c6 <Soft_PWM+0x32>
        {
            if(pwm->dir == 0)
    35b8:	3a40      	cmpnei      	r2, 0
    35ba:	0808      	bt      	0x35ca	// 35ca <Soft_PWM+0x36>
                    pwm->Set_OFF();
                }
            }
            else
            {
                if(pwm->active_level == 0)
    35bc:	3b40      	cmpnei      	r3, 0
    35be:	0808      	bt      	0x35ce	// 35ce <Soft_PWM+0x3a>
                {
                    pwm->Set_OFF();
    35c0:	9067      	ld.w      	r3, (r0, 0x1c)
                }
                else
                {
                    pwm->Set_ON();
    35c2:	7bcd      	jsr      	r3
                }   
            }
        }
    }
}
    35c4:	1490      	pop      	r15
            if(pwm->dir == 0)
    35c6:	3a40      	cmpnei      	r2, 0
    35c8:	0bfa      	bt      	0x35bc	// 35bc <Soft_PWM+0x28>
                if(pwm->active_level == 0)
    35ca:	3b40      	cmpnei      	r3, 0
    35cc:	0bfa      	bt      	0x35c0	// 35c0 <Soft_PWM+0x2c>
                    pwm->Set_ON();
    35ce:	9066      	ld.w      	r3, (r0, 0x18)
    35d0:	07f9      	br      	0x35c2	// 35c2 <Soft_PWM+0x2e>

Disassembly of section .text.TK_Sampling_prog:

000035d4 <TK_Sampling_prog>:
    35d4:	14c4      	push      	r4-r7
    35d6:	1423      	subi      	r14, r14, 12
    35d8:	1169      	lrw      	r3, 0x20000054	// 367c <TK_Sampling_prog+0xa8>
    35da:	114a      	lrw      	r2, 0x20000609	// 3680 <TK_Sampling_prog+0xac>
    35dc:	6d0b      	mov      	r4, r2
    35de:	9320      	ld.w      	r1, (r3, 0x0)
    35e0:	b840      	st.w      	r2, (r14, 0x0)
    35e2:	3300      	movi      	r3, 0
    35e4:	11a8      	lrw      	r5, 0x20000696	// 3684 <TK_Sampling_prog+0xb0>
    35e6:	9840      	ld.w      	r2, (r14, 0x0)
    35e8:	8240      	ld.b      	r2, (r2, 0x0)
    35ea:	3a41      	cmpnei      	r2, 1
    35ec:	0808      	bt      	0x35fc	// 35fc <TK_Sampling_prog+0x28>
    35ee:	4342      	lsli      	r2, r3, 2
    35f0:	6084      	addu      	r2, r1
    35f2:	9200      	ld.w      	r0, (r2, 0x0)
    35f4:	4341      	lsli      	r2, r3, 1
    35f6:	7401      	zexth      	r0, r0
    35f8:	6094      	addu      	r2, r5
    35fa:	aa00      	st.h      	r0, (r2, 0x0)
    35fc:	8440      	ld.b      	r2, (r4, 0x0)
    35fe:	3a42      	cmpnei      	r2, 2
    3600:	0809      	bt      	0x3612	// 3612 <TK_Sampling_prog+0x3e>
    3602:	4342      	lsli      	r2, r3, 2
    3604:	6084      	addu      	r2, r1
    3606:	9200      	ld.w      	r0, (r2, 0x0)
    3608:	4341      	lsli      	r2, r3, 1
    360a:	11c0      	lrw      	r6, 0x20000450	// 3688 <TK_Sampling_prog+0xb4>
    360c:	7401      	zexth      	r0, r0
    360e:	6098      	addu      	r2, r6
    3610:	aa00      	st.h      	r0, (r2, 0x0)
    3612:	8440      	ld.b      	r2, (r4, 0x0)
    3614:	3a40      	cmpnei      	r2, 0
    3616:	0809      	bt      	0x3628	// 3628 <TK_Sampling_prog+0x54>
    3618:	4342      	lsli      	r2, r3, 2
    361a:	6084      	addu      	r2, r1
    361c:	9200      	ld.w      	r0, (r2, 0x0)
    361e:	4341      	lsli      	r2, r3, 1
    3620:	10db      	lrw      	r6, 0x2000053e	// 368c <TK_Sampling_prog+0xb8>
    3622:	7401      	zexth      	r0, r0
    3624:	6098      	addu      	r2, r6
    3626:	aa00      	st.h      	r0, (r2, 0x0)
    3628:	10da      	lrw      	r6, 0x200004a9	// 3690 <TK_Sampling_prog+0xbc>
    362a:	8640      	ld.b      	r2, (r6, 0x0)
    362c:	3a41      	cmpnei      	r2, 1
    362e:	0821      	bt      	0x3670	// 3670 <TK_Sampling_prog+0x9c>
    3630:	1079      	lrw      	r3, 0x20000374	// 3694 <TK_Sampling_prog+0xc0>
    3632:	3200      	movi      	r2, 0
    3634:	b861      	st.w      	r3, (r14, 0x4)
    3636:	1075      	lrw      	r3, 0x20000450	// 3688 <TK_Sampling_prog+0xb4>
    3638:	b862      	st.w      	r3, (r14, 0x8)
    363a:	4261      	lsli      	r3, r2, 1
    363c:	5d0c      	addu      	r0, r5, r3
    363e:	8800      	ld.h      	r0, (r0, 0x0)
    3640:	98e1      	ld.w      	r7, (r14, 0x4)
    3642:	61cc      	addu      	r7, r3
    3644:	7401      	zexth      	r0, r0
    3646:	af00      	st.h      	r0, (r7, 0x0)
    3648:	9802      	ld.w      	r0, (r14, 0x8)
    364a:	600c      	addu      	r0, r3
    364c:	8800      	ld.h      	r0, (r0, 0x0)
    364e:	10f3      	lrw      	r7, 0x2000050a	// 3698 <TK_Sampling_prog+0xc4>
    3650:	61cc      	addu      	r7, r3
    3652:	7401      	zexth      	r0, r0
    3654:	af00      	st.h      	r0, (r7, 0x0)
    3656:	2200      	addi      	r2, 1
    3658:	100d      	lrw      	r0, 0x2000053e	// 368c <TK_Sampling_prog+0xb8>
    365a:	600c      	addu      	r0, r3
    365c:	8800      	ld.h      	r0, (r0, 0x0)
    365e:	10f0      	lrw      	r7, 0x2000060a	// 369c <TK_Sampling_prog+0xc8>
    3660:	7401      	zexth      	r0, r0
    3662:	60dc      	addu      	r3, r7
    3664:	3a51      	cmpnei      	r2, 17
    3666:	ab00      	st.h      	r0, (r3, 0x0)
    3668:	0be9      	bt      	0x363a	// 363a <TK_Sampling_prog+0x66>
    366a:	3300      	movi      	r3, 0
    366c:	a660      	st.b      	r3, (r6, 0x0)
    366e:	3311      	movi      	r3, 17
    3670:	2300      	addi      	r3, 1
    3672:	74cc      	zextb      	r3, r3
    3674:	3b10      	cmphsi      	r3, 17
    3676:	0fb8      	bf      	0x35e6	// 35e6 <TK_Sampling_prog+0x12>
    3678:	1403      	addi      	r14, r14, 12
    367a:	1484      	pop      	r4-r7
    367c:	20000054 	.long	0x20000054
    3680:	20000609 	.long	0x20000609
    3684:	20000696 	.long	0x20000696
    3688:	20000450 	.long	0x20000450
    368c:	2000053e 	.long	0x2000053e
    3690:	200004a9 	.long	0x200004a9
    3694:	20000374 	.long	0x20000374
    3698:	2000050a 	.long	0x2000050a
    369c:	2000060a 	.long	0x2000060a

Disassembly of section .text.get_key_number:

000036a0 <get_key_number>:
    36a0:	14c2      	push      	r4-r5
    36a2:	3200      	movi      	r2, 0
    36a4:	3000      	movi      	r0, 0
    36a6:	1088      	lrw      	r4, 0x20000504	// 36c4 <get_key_number+0x24>
    36a8:	3501      	movi      	r5, 1
    36aa:	3120      	movi      	r1, 32
    36ac:	9460      	ld.w      	r3, (r4, 0x0)
    36ae:	70c9      	lsr      	r3, r2
    36b0:	68d4      	and      	r3, r5
    36b2:	3b40      	cmpnei      	r3, 0
    36b4:	0c02      	bf      	0x36b8	// 36b8 <get_key_number+0x18>
    36b6:	2000      	addi      	r0, 1
    36b8:	2200      	addi      	r2, 1
    36ba:	644a      	cmpne      	r2, r1
    36bc:	0bf8      	bt      	0x36ac	// 36ac <get_key_number+0xc>
    36be:	7400      	zextb      	r0, r0
    36c0:	1482      	pop      	r4-r5
    36c2:	0000      	bkpt
    36c4:	20000504 	.long	0x20000504

Disassembly of section .text.TK_Scan_Start:

000036c8 <TK_Scan_Start>:
    36c8:	1073      	lrw      	r3, 0x20000068	// 3714 <TK_Scan_Start+0x4c>
    36ca:	1054      	lrw      	r2, 0x20000609	// 3718 <TK_Scan_Start+0x50>
    36cc:	8302      	ld.b      	r0, (r3, 0x2)
    36ce:	8220      	ld.b      	r1, (r2, 0x0)
    36d0:	6442      	cmpne      	r0, r1
    36d2:	0c16      	bf      	0x36fe	// 36fe <TK_Scan_Start+0x36>
    36d4:	8220      	ld.b      	r1, (r2, 0x0)
    36d6:	7444      	zextb      	r1, r1
    36d8:	3941      	cmpnei      	r1, 1
    36da:	0c18      	bf      	0x370a	// 370a <TK_Scan_Start+0x42>
    36dc:	3940      	cmpnei      	r1, 0
    36de:	0c11      	bf      	0x3700	// 3700 <TK_Scan_Start+0x38>
    36e0:	3942      	cmpnei      	r1, 2
    36e2:	0c16      	bf      	0x370e	// 370e <TK_Scan_Start+0x46>
    36e4:	8240      	ld.b      	r2, (r2, 0x0)
    36e6:	7488      	zextb      	r2, r2
    36e8:	a342      	st.b      	r2, (r3, 0x2)
    36ea:	8343      	ld.b      	r2, (r3, 0x3)
    36ec:	7488      	zextb      	r2, r2
    36ee:	3a41      	cmpnei      	r2, 1
    36f0:	0807      	bt      	0x36fe	// 36fe <TK_Scan_Start+0x36>
    36f2:	102b      	lrw      	r1, 0x20000058	// 371c <TK_Scan_Start+0x54>
    36f4:	9120      	ld.w      	r1, (r1, 0x0)
    36f6:	b142      	st.w      	r2, (r1, 0x8)
    36f8:	3200      	movi      	r2, 0
    36fa:	a340      	st.b      	r2, (r3, 0x0)
    36fc:	a343      	st.b      	r2, (r3, 0x3)
    36fe:	783c      	jmp      	r15
    3700:	1028      	lrw      	r1, 0x200006b8	// 3720 <TK_Scan_Start+0x58>
    3702:	9100      	ld.w      	r0, (r1, 0x0)
    3704:	1028      	lrw      	r1, 0x40011200	// 3724 <TK_Scan_Start+0x5c>
    3706:	b110      	st.w      	r0, (r1, 0x40)
    3708:	07ee      	br      	0x36e4	// 36e4 <TK_Scan_Start+0x1c>
    370a:	1028      	lrw      	r1, 0x2000044c	// 3728 <TK_Scan_Start+0x60>
    370c:	07fb      	br      	0x3702	// 3702 <TK_Scan_Start+0x3a>
    370e:	1028      	lrw      	r1, 0x20000478	// 372c <TK_Scan_Start+0x64>
    3710:	07f9      	br      	0x3702	// 3702 <TK_Scan_Start+0x3a>
    3712:	0000      	bkpt
    3714:	20000068 	.long	0x20000068
    3718:	20000609 	.long	0x20000609
    371c:	20000058 	.long	0x20000058
    3720:	200006b8 	.long	0x200006b8
    3724:	40011200 	.long	0x40011200
    3728:	2000044c 	.long	0x2000044c
    372c:	20000478 	.long	0x20000478

Disassembly of section .text.TK_Keymap_prog:

00003730 <TK_Keymap_prog>:
    3730:	14d4      	push      	r4-r7, r15
    3732:	142a      	subi      	r14, r14, 40
    3734:	0171      	lrw      	r3, 0x2000028c	// 3a6c <TK_Keymap_prog+0x33c>
    3736:	8360      	ld.b      	r3, (r3, 0x0)
    3738:	b860      	st.w      	r3, (r14, 0x0)
    373a:	3400      	movi      	r4, 0
    373c:	0172      	lrw      	r3, 0x20000258	// 3a70 <TK_Keymap_prog+0x340>
    373e:	8360      	ld.b      	r3, (r3, 0x0)
    3740:	b863      	st.w      	r3, (r14, 0xc)
    3742:	0172      	lrw      	r3, 0x20000269	// 3a74 <TK_Keymap_prog+0x344>
    3744:	83a0      	ld.b      	r5, (r3, 0x0)
    3746:	0172      	lrw      	r3, 0x20000268	// 3a78 <TK_Keymap_prog+0x348>
    3748:	8360      	ld.b      	r3, (r3, 0x0)
    374a:	b866      	st.w      	r3, (r14, 0x18)
    374c:	0173      	lrw      	r3, 0x20000696	// 3a7c <TK_Keymap_prog+0x34c>
    374e:	b868      	st.w      	r3, (r14, 0x20)
    3750:	0173      	lrw      	r3, 0x20000428	// 3a80 <TK_Keymap_prog+0x350>
    3752:	b864      	st.w      	r3, (r14, 0x10)
    3754:	b869      	st.w      	r3, (r14, 0x24)
    3756:	4461      	lsli      	r3, r4, 1
    3758:	9848      	ld.w      	r2, (r14, 0x20)
    375a:	608c      	addu      	r2, r3
    375c:	0135      	lrw      	r1, 0x20000374	// 3a84 <TK_Keymap_prog+0x354>
    375e:	604c      	addu      	r1, r3
    3760:	8a40      	ld.h      	r2, (r2, 0x0)
    3762:	8920      	ld.h      	r1, (r1, 0x0)
    3764:	6086      	subu      	r2, r1
    3766:	9829      	ld.w      	r1, (r14, 0x24)
    3768:	604c      	addu      	r1, r3
    376a:	748b      	sexth      	r2, r2
    376c:	a940      	st.h      	r2, (r1, 0x0)
    376e:	0118      	lrw      	r0, 0x2000050a	// 3a88 <TK_Keymap_prog+0x358>
    3770:	0158      	lrw      	r2, 0x20000450	// 3a8c <TK_Keymap_prog+0x35c>
    3772:	608c      	addu      	r2, r3
    3774:	600c      	addu      	r0, r3
    3776:	8a40      	ld.h      	r2, (r2, 0x0)
    3778:	8800      	ld.h      	r0, (r0, 0x0)
    377a:	6082      	subu      	r2, r0
    377c:	01da      	lrw      	r6, 0x20000560	// 3a90 <TK_Keymap_prog+0x360>
    377e:	5e0c      	addu      	r0, r6, r3
    3780:	748b      	sexth      	r2, r2
    3782:	a840      	st.h      	r2, (r0, 0x0)
    3784:	b8c1      	st.w      	r6, (r14, 0x4)
    3786:	015b      	lrw      	r2, 0x2000053e	// 3a94 <TK_Keymap_prog+0x364>
    3788:	011b      	lrw      	r0, 0x2000060a	// 3a98 <TK_Keymap_prog+0x368>
    378a:	608c      	addu      	r2, r3
    378c:	600c      	addu      	r0, r3
    378e:	8a40      	ld.h      	r2, (r2, 0x0)
    3790:	8800      	ld.h      	r0, (r0, 0x0)
    3792:	6082      	subu      	r2, r0
    3794:	011d      	lrw      	r0, 0x20000672	// 3a9c <TK_Keymap_prog+0x36c>
    3796:	748b      	sexth      	r2, r2
    3798:	58ec      	addu      	r7, r0, r3
    379a:	af40      	st.h      	r2, (r7, 0x0)
    379c:	8940      	ld.h      	r2, (r1, 0x0)
    379e:	748b      	sexth      	r2, r2
    37a0:	3adf      	btsti      	r2, 31
    37a2:	015f      	lrw      	r2, 0x20000650	// 3aa0 <TK_Keymap_prog+0x370>
    37a4:	60c8      	addu      	r3, r2
    37a6:	b802      	st.w      	r0, (r14, 0x8)
    37a8:	0c49      	bf      	0x383a	// 383a <TK_Keymap_prog+0x10a>
    37aa:	3200      	movi      	r2, 0
    37ac:	ab40      	st.h      	r2, (r3, 0x0)
    37ae:	9821      	ld.w      	r1, (r14, 0x4)
    37b0:	4461      	lsli      	r3, r4, 1
    37b2:	604c      	addu      	r1, r3
    37b4:	8940      	ld.h      	r2, (r1, 0x0)
    37b6:	748b      	sexth      	r2, r2
    37b8:	3adf      	btsti      	r2, 31
    37ba:	0244      	lrw      	r2, 0x200003d8	// 3aa4 <TK_Keymap_prog+0x374>
    37bc:	60c8      	addu      	r3, r2
    37be:	0c41      	bf      	0x3840	// 3840 <TK_Keymap_prog+0x110>
    37c0:	3200      	movi      	r2, 0
    37c2:	ab40      	st.h      	r2, (r3, 0x0)
    37c4:	9822      	ld.w      	r1, (r14, 0x8)
    37c6:	4461      	lsli      	r3, r4, 1
    37c8:	604c      	addu      	r1, r3
    37ca:	8940      	ld.h      	r2, (r1, 0x0)
    37cc:	748b      	sexth      	r2, r2
    37ce:	3adf      	btsti      	r2, 31
    37d0:	0249      	lrw      	r2, 0x200003ac	// 3aa8 <TK_Keymap_prog+0x378>
    37d2:	60c8      	addu      	r3, r2
    37d4:	0c39      	bf      	0x3846	// 3846 <TK_Keymap_prog+0x116>
    37d6:	3200      	movi      	r2, 0
    37d8:	ab40      	st.h      	r2, (r3, 0x0)
    37da:	9860      	ld.w      	r3, (r14, 0x0)
    37dc:	3b03      	cmphsi      	r3, 4
    37de:	4421      	lsli      	r1, r4, 1
    37e0:	0cb5      	bf      	0x394a	// 394a <TK_Keymap_prog+0x21a>
    37e2:	9864      	ld.w      	r3, (r14, 0x10)
    37e4:	60c4      	addu      	r3, r1
    37e6:	024d      	lrw      	r2, 0x200002c2	// 3aac <TK_Keymap_prog+0x37c>
    37e8:	6048      	addu      	r1, r2
    37ea:	8b00      	ld.h      	r0, (r3, 0x0)
    37ec:	8940      	ld.h      	r2, (r1, 0x0)
    37ee:	7403      	sexth      	r0, r0
    37f0:	6409      	cmplt      	r2, r0
    37f2:	9820      	ld.w      	r1, (r14, 0x0)
    37f4:	7c84      	mult      	r2, r1
    37f6:	0c9b      	bf      	0x392c	// 392c <TK_Keymap_prog+0x1fc>
    37f8:	8b20      	ld.h      	r1, (r3, 0x0)
    37fa:	7447      	sexth      	r1, r1
    37fc:	6485      	cmplt      	r1, r2
    37fe:	0c97      	bf      	0x392c	// 392c <TK_Keymap_prog+0x1fc>
    3800:	0233      	lrw      	r1, 0x20000415	// 3ab0 <TK_Keymap_prog+0x380>
    3802:	6050      	addu      	r1, r4
    3804:	8140      	ld.b      	r2, (r1, 0x0)
    3806:	2200      	addi      	r2, 1
    3808:	7488      	zextb      	r2, r2
    380a:	a140      	st.b      	r2, (r1, 0x0)
    380c:	3000      	movi      	r0, 0
    380e:	0255      	lrw      	r2, 0x200003fa	// 3ab4 <TK_Keymap_prog+0x384>
    3810:	6090      	addu      	r2, r4
    3812:	a200      	st.b      	r0, (r2, 0x0)
    3814:	0256      	lrw      	r2, 0x2000052c	// 3ab8 <TK_Keymap_prog+0x388>
    3816:	6090      	addu      	r2, r4
    3818:	a200      	st.b      	r0, (r2, 0x0)
    381a:	0256      	lrw      	r2, 0x200005b8	// 3abc <TK_Keymap_prog+0x38c>
    381c:	6090      	addu      	r2, r4
    381e:	a200      	st.b      	r0, (r2, 0x0)
    3820:	8140      	ld.b      	r2, (r1, 0x0)
    3822:	9803      	ld.w      	r0, (r14, 0xc)
    3824:	6480      	cmphs      	r0, r2
    3826:	081d      	bt      	0x3860	// 3860 <TK_Keymap_prog+0x130>
    3828:	3d40      	cmpnei      	r5, 0
    382a:	0811      	bt      	0x384c	// 384c <TK_Keymap_prog+0x11c>
    382c:	025a      	lrw      	r2, 0x2000040c	// 3ac0 <TK_Keymap_prog+0x390>
    382e:	9260      	ld.w      	r3, (r2, 0x0)
    3830:	3b40      	cmpnei      	r3, 0
    3832:	0815      	bt      	0x385c	// 385c <TK_Keymap_prog+0x12c>
    3834:	9200      	ld.w      	r0, (r2, 0x0)
    3836:	3301      	movi      	r3, 1
    3838:	040f      	br      	0x3856	// 3856 <TK_Keymap_prog+0x126>
    383a:	8940      	ld.h      	r2, (r1, 0x0)
    383c:	7489      	zexth      	r2, r2
    383e:	07b7      	br      	0x37ac	// 37ac <TK_Keymap_prog+0x7c>
    3840:	8940      	ld.h      	r2, (r1, 0x0)
    3842:	7489      	zexth      	r2, r2
    3844:	07bf      	br      	0x37c2	// 37c2 <TK_Keymap_prog+0x92>
    3846:	8940      	ld.h      	r2, (r1, 0x0)
    3848:	7489      	zexth      	r2, r2
    384a:	07c7      	br      	0x37d8	// 37d8 <TK_Keymap_prog+0xa8>
    384c:	3d41      	cmpnei      	r5, 1
    384e:	085c      	bt      	0x3906	// 3906 <TK_Keymap_prog+0x1d6>
    3850:	0343      	lrw      	r2, 0x2000040c	// 3ac0 <TK_Keymap_prog+0x390>
    3852:	6cd7      	mov      	r3, r5
    3854:	9200      	ld.w      	r0, (r2, 0x0)
    3856:	70d0      	lsl      	r3, r4
    3858:	6cc0      	or      	r3, r0
    385a:	b260      	st.w      	r3, (r2, 0x0)
    385c:	3300      	movi      	r3, 0
    385e:	a160      	st.b      	r3, (r1, 0x0)
    3860:	4461      	lsli      	r3, r4, 1
    3862:	9844      	ld.w      	r2, (r14, 0x10)
    3864:	608c      	addu      	r2, r3
    3866:	8ac0      	ld.h      	r6, (r2, 0x0)
    3868:	034e      	lrw      	r2, 0x200002c2	// 3aac <TK_Keymap_prog+0x37c>
    386a:	60c8      	addu      	r3, r2
    386c:	8be0      	ld.h      	r7, (r3, 0x0)
    386e:	4702      	lsli      	r0, r7, 2
    3870:	3105      	movi      	r1, 5
    3872:	e3fffc0b 	bsr      	0x3088	// 3088 <__divsi3>
    3876:	759b      	sexth      	r6, r6
    3878:	6419      	cmplt      	r6, r0
    387a:	b805      	st.w      	r0, (r14, 0x14)
    387c:	0c18      	bf      	0x38ac	// 38ac <TK_Keymap_prog+0x17c>
    387e:	0351      	lrw      	r2, 0x200003fa	// 3ab4 <TK_Keymap_prog+0x384>
    3880:	6090      	addu      	r2, r4
    3882:	8260      	ld.b      	r3, (r2, 0x0)
    3884:	2300      	addi      	r3, 1
    3886:	74cc      	zextb      	r3, r3
    3888:	a260      	st.b      	r3, (r2, 0x0)
    388a:	3100      	movi      	r1, 0
    388c:	0376      	lrw      	r3, 0x20000415	// 3ab0 <TK_Keymap_prog+0x380>
    388e:	60d0      	addu      	r3, r4
    3890:	a320      	st.b      	r1, (r3, 0x0)
    3892:	8260      	ld.b      	r3, (r2, 0x0)
    3894:	9826      	ld.w      	r1, (r14, 0x18)
    3896:	64c4      	cmphs      	r1, r3
    3898:	080a      	bt      	0x38ac	// 38ac <TK_Keymap_prog+0x17c>
    389a:	3300      	movi      	r3, 0
    389c:	0336      	lrw      	r1, 0x2000040c	// 3ac0 <TK_Keymap_prog+0x390>
    389e:	2b01      	subi      	r3, 2
    38a0:	9100      	ld.w      	r0, (r1, 0x0)
    38a2:	70d3      	rotl      	r3, r4
    38a4:	68c0      	and      	r3, r0
    38a6:	b160      	st.w      	r3, (r1, 0x0)
    38a8:	3300      	movi      	r3, 0
    38aa:	a260      	st.b      	r3, (r2, 0x0)
    38ac:	9860      	ld.w      	r3, (r14, 0x0)
    38ae:	9841      	ld.w      	r2, (r14, 0x4)
    38b0:	3b03      	cmphsi      	r3, 4
    38b2:	4461      	lsli      	r3, r4, 1
    38b4:	60c8      	addu      	r3, r2
    38b6:	8b40      	ld.h      	r2, (r3, 0x0)
    38b8:	748b      	sexth      	r2, r2
    38ba:	0d4d      	bf      	0x3b54	// 3b54 <TK_Keymap_prog+0x424>
    38bc:	649d      	cmplt      	r7, r2
    38be:	0d3a      	bf      	0x3b32	// 3b32 <TK_Keymap_prog+0x402>
    38c0:	8b40      	ld.h      	r2, (r3, 0x0)
    38c2:	9820      	ld.w      	r1, (r14, 0x0)
    38c4:	748b      	sexth      	r2, r2
    38c6:	7c5c      	mult      	r1, r7
    38c8:	6449      	cmplt      	r2, r1
    38ca:	0d34      	bf      	0x3b32	// 3b32 <TK_Keymap_prog+0x402>
    38cc:	133e      	lrw      	r1, 0x200005d0	// 3ac4 <TK_Keymap_prog+0x394>
    38ce:	6050      	addu      	r1, r4
    38d0:	8140      	ld.b      	r2, (r1, 0x0)
    38d2:	2200      	addi      	r2, 1
    38d4:	7488      	zextb      	r2, r2
    38d6:	a140      	st.b      	r2, (r1, 0x0)
    38d8:	3000      	movi      	r0, 0
    38da:	135c      	lrw      	r2, 0x20000480	// 3ac8 <TK_Keymap_prog+0x398>
    38dc:	6090      	addu      	r2, r4
    38de:	a200      	st.b      	r0, (r2, 0x0)
    38e0:	135b      	lrw      	r2, 0x200004aa	// 3acc <TK_Keymap_prog+0x39c>
    38e2:	6090      	addu      	r2, r4
    38e4:	a200      	st.b      	r0, (r2, 0x0)
    38e6:	135b      	lrw      	r2, 0x200005a0	// 3ad0 <TK_Keymap_prog+0x3a0>
    38e8:	6090      	addu      	r2, r4
    38ea:	a200      	st.b      	r0, (r2, 0x0)
    38ec:	8140      	ld.b      	r2, (r1, 0x0)
    38ee:	9803      	ld.w      	r0, (r14, 0xc)
    38f0:	6480      	cmphs      	r0, r2
    38f2:	087d      	bt      	0x39ec	// 39ec <TK_Keymap_prog+0x2bc>
    38f4:	3d40      	cmpnei      	r5, 0
    38f6:	0871      	bt      	0x39d8	// 39d8 <TK_Keymap_prog+0x2a8>
    38f8:	1357      	lrw      	r2, 0x200003a8	// 3ad4 <TK_Keymap_prog+0x3a4>
    38fa:	9260      	ld.w      	r3, (r2, 0x0)
    38fc:	3b40      	cmpnei      	r3, 0
    38fe:	0875      	bt      	0x39e8	// 39e8 <TK_Keymap_prog+0x2b8>
    3900:	9200      	ld.w      	r0, (r2, 0x0)
    3902:	3301      	movi      	r3, 1
    3904:	046f      	br      	0x39e2	// 39e2 <TK_Keymap_prog+0x2b2>
    3906:	3d42      	cmpnei      	r5, 2
    3908:	0c03      	bf      	0x390e	// 390e <TK_Keymap_prog+0x1de>
    390a:	e8000201 	br      	0x3d0c	// 3d0c <TK_Keymap_prog+0x5dc>
    390e:	13d3      	lrw      	r6, 0x200005b2	// 3ad8 <TK_Keymap_prog+0x3a8>
    3910:	8b00      	ld.h      	r0, (r3, 0x0)
    3912:	8e40      	ld.h      	r2, (r6, 0x0)
    3914:	7489      	zexth      	r2, r2
    3916:	7403      	sexth      	r0, r0
    3918:	2209      	addi      	r2, 10
    391a:	6409      	cmplt      	r2, r0
    391c:	0fa0      	bf      	0x385c	// 385c <TK_Keymap_prog+0x12c>
    391e:	8b60      	ld.h      	r3, (r3, 0x0)
    3920:	74cd      	zexth      	r3, r3
    3922:	ae60      	st.h      	r3, (r6, 0x0)
    3924:	3300      	movi      	r3, 0
    3926:	1347      	lrw      	r2, 0x2000040c	// 3ac0 <TK_Keymap_prog+0x390>
    3928:	b260      	st.w      	r3, (r2, 0x0)
    392a:	0785      	br      	0x3834	// 3834 <TK_Keymap_prog+0x104>
    392c:	4461      	lsli      	r3, r4, 1
    392e:	9824      	ld.w      	r1, (r14, 0x10)
    3930:	60c4      	addu      	r3, r1
    3932:	8b60      	ld.h      	r3, (r3, 0x0)
    3934:	74cf      	sexth      	r3, r3
    3936:	64c9      	cmplt      	r2, r3
    3938:	0f94      	bf      	0x3860	// 3860 <TK_Keymap_prog+0x130>
    393a:	3300      	movi      	r3, 0
    393c:	1341      	lrw      	r2, 0x2000040c	// 3ac0 <TK_Keymap_prog+0x390>
    393e:	2b01      	subi      	r3, 2
    3940:	9220      	ld.w      	r1, (r2, 0x0)
    3942:	70d3      	rotl      	r3, r4
    3944:	68c4      	and      	r3, r1
    3946:	b260      	st.w      	r3, (r2, 0x0)
    3948:	078c      	br      	0x3860	// 3860 <TK_Keymap_prog+0x130>
    394a:	9844      	ld.w      	r2, (r14, 0x10)
    394c:	6084      	addu      	r2, r1
    394e:	1218      	lrw      	r0, 0x200002c2	// 3aac <TK_Keymap_prog+0x37c>
    3950:	8a60      	ld.h      	r3, (r2, 0x0)
    3952:	6040      	addu      	r1, r0
    3954:	74cf      	sexth      	r3, r3
    3956:	8920      	ld.h      	r1, (r1, 0x0)
    3958:	64c5      	cmplt      	r1, r3
    395a:	0f83      	bf      	0x3860	// 3860 <TK_Keymap_prog+0x130>
    395c:	1360      	lrw      	r3, 0x20000426	// 3adc <TK_Keymap_prog+0x3ac>
    395e:	8360      	ld.b      	r3, (r3, 0x0)
    3960:	74cc      	zextb      	r3, r3
    3962:	3b40      	cmpnei      	r3, 0
    3964:	0b7e      	bt      	0x3860	// 3860 <TK_Keymap_prog+0x130>
    3966:	1213      	lrw      	r0, 0x20000415	// 3ab0 <TK_Keymap_prog+0x380>
    3968:	6010      	addu      	r0, r4
    396a:	8020      	ld.b      	r1, (r0, 0x0)
    396c:	2100      	addi      	r1, 1
    396e:	7444      	zextb      	r1, r1
    3970:	a020      	st.b      	r1, (r0, 0x0)
    3972:	3600      	movi      	r6, 0
    3974:	1230      	lrw      	r1, 0x200003fa	// 3ab4 <TK_Keymap_prog+0x384>
    3976:	6050      	addu      	r1, r4
    3978:	a1c0      	st.b      	r6, (r1, 0x0)
    397a:	1230      	lrw      	r1, 0x2000052c	// 3ab8 <TK_Keymap_prog+0x388>
    397c:	6050      	addu      	r1, r4
    397e:	a1c0      	st.b      	r6, (r1, 0x0)
    3980:	122f      	lrw      	r1, 0x200005b8	// 3abc <TK_Keymap_prog+0x38c>
    3982:	6050      	addu      	r1, r4
    3984:	a1c0      	st.b      	r6, (r1, 0x0)
    3986:	8020      	ld.b      	r1, (r0, 0x0)
    3988:	98c3      	ld.w      	r6, (r14, 0xc)
    398a:	6458      	cmphs      	r6, r1
    398c:	0b6a      	bt      	0x3860	// 3860 <TK_Keymap_prog+0x130>
    398e:	3d40      	cmpnei      	r5, 0
    3990:	0808      	bt      	0x39a0	// 39a0 <TK_Keymap_prog+0x270>
    3992:	124c      	lrw      	r2, 0x2000040c	// 3ac0 <TK_Keymap_prog+0x390>
    3994:	9260      	ld.w      	r3, (r2, 0x0)
    3996:	3b40      	cmpnei      	r3, 0
    3998:	080c      	bt      	0x39b0	// 39b0 <TK_Keymap_prog+0x280>
    399a:	9220      	ld.w      	r1, (r2, 0x0)
    399c:	3301      	movi      	r3, 1
    399e:	0406      	br      	0x39aa	// 39aa <TK_Keymap_prog+0x27a>
    39a0:	3d41      	cmpnei      	r5, 1
    39a2:	080a      	bt      	0x39b6	// 39b6 <TK_Keymap_prog+0x286>
    39a4:	1247      	lrw      	r2, 0x2000040c	// 3ac0 <TK_Keymap_prog+0x390>
    39a6:	6cd7      	mov      	r3, r5
    39a8:	9220      	ld.w      	r1, (r2, 0x0)
    39aa:	70d0      	lsl      	r3, r4
    39ac:	6cc4      	or      	r3, r1
    39ae:	b260      	st.w      	r3, (r2, 0x0)
    39b0:	3300      	movi      	r3, 0
    39b2:	a060      	st.b      	r3, (r0, 0x0)
    39b4:	0756      	br      	0x3860	// 3860 <TK_Keymap_prog+0x130>
    39b6:	3d42      	cmpnei      	r5, 2
    39b8:	0c02      	bf      	0x39bc	// 39bc <TK_Keymap_prog+0x28c>
    39ba:	05dc      	br      	0x3d72	// 3d72 <TK_Keymap_prog+0x642>
    39bc:	12e7      	lrw      	r7, 0x200005b2	// 3ad8 <TK_Keymap_prog+0x3a8>
    39be:	8ac0      	ld.h      	r6, (r2, 0x0)
    39c0:	8f20      	ld.h      	r1, (r7, 0x0)
    39c2:	7445      	zexth      	r1, r1
    39c4:	759b      	sexth      	r6, r6
    39c6:	2109      	addi      	r1, 10
    39c8:	6585      	cmplt      	r1, r6
    39ca:	0ff3      	bf      	0x39b0	// 39b0 <TK_Keymap_prog+0x280>
    39cc:	8a40      	ld.h      	r2, (r2, 0x0)
    39ce:	7489      	zexth      	r2, r2
    39d0:	af40      	st.h      	r2, (r7, 0x0)
    39d2:	115c      	lrw      	r2, 0x2000040c	// 3ac0 <TK_Keymap_prog+0x390>
    39d4:	b260      	st.w      	r3, (r2, 0x0)
    39d6:	07e2      	br      	0x399a	// 399a <TK_Keymap_prog+0x26a>
    39d8:	3d41      	cmpnei      	r5, 1
    39da:	089b      	bt      	0x3b10	// 3b10 <TK_Keymap_prog+0x3e0>
    39dc:	115e      	lrw      	r2, 0x200003a8	// 3ad4 <TK_Keymap_prog+0x3a4>
    39de:	6cd7      	mov      	r3, r5
    39e0:	9200      	ld.w      	r0, (r2, 0x0)
    39e2:	70d0      	lsl      	r3, r4
    39e4:	6cc0      	or      	r3, r0
    39e6:	b260      	st.w      	r3, (r2, 0x0)
    39e8:	3300      	movi      	r3, 0
    39ea:	a160      	st.b      	r3, (r1, 0x0)
    39ec:	4461      	lsli      	r3, r4, 1
    39ee:	9841      	ld.w      	r2, (r14, 0x4)
    39f0:	608c      	addu      	r2, r3
    39f2:	8a60      	ld.h      	r3, (r2, 0x0)
    39f4:	74cf      	sexth      	r3, r3
    39f6:	9845      	ld.w      	r2, (r14, 0x14)
    39f8:	648d      	cmplt      	r3, r2
    39fa:	0c18      	bf      	0x3a2a	// 3a2a <TK_Keymap_prog+0x2fa>
    39fc:	1153      	lrw      	r2, 0x20000480	// 3ac8 <TK_Keymap_prog+0x398>
    39fe:	6090      	addu      	r2, r4
    3a00:	8260      	ld.b      	r3, (r2, 0x0)
    3a02:	2300      	addi      	r3, 1
    3a04:	74cc      	zextb      	r3, r3
    3a06:	a260      	st.b      	r3, (r2, 0x0)
    3a08:	3100      	movi      	r1, 0
    3a0a:	116f      	lrw      	r3, 0x200005d0	// 3ac4 <TK_Keymap_prog+0x394>
    3a0c:	60d0      	addu      	r3, r4
    3a0e:	a320      	st.b      	r1, (r3, 0x0)
    3a10:	8260      	ld.b      	r3, (r2, 0x0)
    3a12:	9826      	ld.w      	r1, (r14, 0x18)
    3a14:	64c4      	cmphs      	r1, r3
    3a16:	080a      	bt      	0x3a2a	// 3a2a <TK_Keymap_prog+0x2fa>
    3a18:	3300      	movi      	r3, 0
    3a1a:	112f      	lrw      	r1, 0x200003a8	// 3ad4 <TK_Keymap_prog+0x3a4>
    3a1c:	2b01      	subi      	r3, 2
    3a1e:	9100      	ld.w      	r0, (r1, 0x0)
    3a20:	70d3      	rotl      	r3, r4
    3a22:	68c0      	and      	r3, r0
    3a24:	b160      	st.w      	r3, (r1, 0x0)
    3a26:	3300      	movi      	r3, 0
    3a28:	a260      	st.b      	r3, (r2, 0x0)
    3a2a:	9860      	ld.w      	r3, (r14, 0x0)
    3a2c:	9842      	ld.w      	r2, (r14, 0x8)
    3a2e:	3b03      	cmphsi      	r3, 4
    3a30:	4461      	lsli      	r3, r4, 1
    3a32:	60c8      	addu      	r3, r2
    3a34:	8b40      	ld.h      	r2, (r3, 0x0)
    3a36:	748b      	sexth      	r2, r2
    3a38:	0d26      	bf      	0x3c84	// 3c84 <TK_Keymap_prog+0x554>
    3a3a:	9820      	ld.w      	r1, (r14, 0x0)
    3a3c:	649d      	cmplt      	r7, r2
    3a3e:	7c5c      	mult      	r1, r7
    3a40:	0d13      	bf      	0x3c66	// 3c66 <TK_Keymap_prog+0x536>
    3a42:	8b40      	ld.h      	r2, (r3, 0x0)
    3a44:	748b      	sexth      	r2, r2
    3a46:	6449      	cmplt      	r2, r1
    3a48:	0d0f      	bf      	0x3c66	// 3c66 <TK_Keymap_prog+0x536>
    3a4a:	1126      	lrw      	r1, 0x20000588	// 3ae0 <TK_Keymap_prog+0x3b0>
    3a4c:	6050      	addu      	r1, r4
    3a4e:	8140      	ld.b      	r2, (r1, 0x0)
    3a50:	2200      	addi      	r2, 1
    3a52:	7488      	zextb      	r2, r2
    3a54:	a140      	st.b      	r2, (r1, 0x0)
    3a56:	3000      	movi      	r0, 0
    3a58:	1143      	lrw      	r2, 0x200005e1	// 3ae4 <TK_Keymap_prog+0x3b4>
    3a5a:	6090      	addu      	r2, r4
    3a5c:	a200      	st.b      	r0, (r2, 0x0)
    3a5e:	1143      	lrw      	r2, 0x20000396	// 3ae8 <TK_Keymap_prog+0x3b8>
    3a60:	6090      	addu      	r2, r4
    3a62:	a200      	st.b      	r0, (r2, 0x0)
    3a64:	1142      	lrw      	r2, 0x20000498	// 3aec <TK_Keymap_prog+0x3bc>
    3a66:	6090      	addu      	r2, r4
    3a68:	a200      	st.b      	r0, (r2, 0x0)
    3a6a:	0443      	br      	0x3af0	// 3af0 <TK_Keymap_prog+0x3c0>
    3a6c:	2000028c 	.long	0x2000028c
    3a70:	20000258 	.long	0x20000258
    3a74:	20000269 	.long	0x20000269
    3a78:	20000268 	.long	0x20000268
    3a7c:	20000696 	.long	0x20000696
    3a80:	20000428 	.long	0x20000428
    3a84:	20000374 	.long	0x20000374
    3a88:	2000050a 	.long	0x2000050a
    3a8c:	20000450 	.long	0x20000450
    3a90:	20000560 	.long	0x20000560
    3a94:	2000053e 	.long	0x2000053e
    3a98:	2000060a 	.long	0x2000060a
    3a9c:	20000672 	.long	0x20000672
    3aa0:	20000650 	.long	0x20000650
    3aa4:	200003d8 	.long	0x200003d8
    3aa8:	200003ac 	.long	0x200003ac
    3aac:	200002c2 	.long	0x200002c2
    3ab0:	20000415 	.long	0x20000415
    3ab4:	200003fa 	.long	0x200003fa
    3ab8:	2000052c 	.long	0x2000052c
    3abc:	200005b8 	.long	0x200005b8
    3ac0:	2000040c 	.long	0x2000040c
    3ac4:	200005d0 	.long	0x200005d0
    3ac8:	20000480 	.long	0x20000480
    3acc:	200004aa 	.long	0x200004aa
    3ad0:	200005a0 	.long	0x200005a0
    3ad4:	200003a8 	.long	0x200003a8
    3ad8:	200005b2 	.long	0x200005b2
    3adc:	20000426 	.long	0x20000426
    3ae0:	20000588 	.long	0x20000588
    3ae4:	200005e1 	.long	0x200005e1
    3ae8:	20000396 	.long	0x20000396
    3aec:	20000498 	.long	0x20000498
    3af0:	8140      	ld.b      	r2, (r1, 0x0)
    3af2:	9803      	ld.w      	r0, (r14, 0xc)
    3af4:	6480      	cmphs      	r0, r2
    3af6:	0881      	bt      	0x3bf8	// 3bf8 <TK_Keymap_prog+0x4c8>
    3af8:	3d40      	cmpnei      	r5, 0
    3afa:	0874      	bt      	0x3be2	// 3be2 <TK_Keymap_prog+0x4b2>
    3afc:	014b      	lrw      	r2, 0x2000047c	// 3e4c <TK_Keymap_prog+0x71c>
    3afe:	9260      	ld.w      	r3, (r2, 0x0)
    3b00:	3b40      	cmpnei      	r3, 0
    3b02:	0879      	bt      	0x3bf4	// 3bf4 <TK_Keymap_prog+0x4c4>
    3b04:	3301      	movi      	r3, 1
    3b06:	9200      	ld.w      	r0, (r2, 0x0)
    3b08:	70d0      	lsl      	r3, r4
    3b0a:	6cc0      	or      	r3, r0
    3b0c:	b260      	st.w      	r3, (r2, 0x0)
    3b0e:	0473      	br      	0x3bf4	// 3bf4 <TK_Keymap_prog+0x4c4>
    3b10:	3d42      	cmpnei      	r5, 2
    3b12:	0960      	bt      	0x3dd2	// 3dd2 <TK_Keymap_prog+0x6a2>
    3b14:	01d0      	lrw      	r6, 0x20000694	// 3e50 <TK_Keymap_prog+0x720>
    3b16:	8b00      	ld.h      	r0, (r3, 0x0)
    3b18:	8e40      	ld.h      	r2, (r6, 0x0)
    3b1a:	7489      	zexth      	r2, r2
    3b1c:	7403      	sexth      	r0, r0
    3b1e:	2209      	addi      	r2, 10
    3b20:	6409      	cmplt      	r2, r0
    3b22:	0f63      	bf      	0x39e8	// 39e8 <TK_Keymap_prog+0x2b8>
    3b24:	8b60      	ld.h      	r3, (r3, 0x0)
    3b26:	74cd      	zexth      	r3, r3
    3b28:	ae60      	st.h      	r3, (r6, 0x0)
    3b2a:	3300      	movi      	r3, 0
    3b2c:	0155      	lrw      	r2, 0x200003a8	// 3e54 <TK_Keymap_prog+0x724>
    3b2e:	b260      	st.w      	r3, (r2, 0x0)
    3b30:	06e8      	br      	0x3900	// 3900 <TK_Keymap_prog+0x1d0>
    3b32:	9841      	ld.w      	r2, (r14, 0x4)
    3b34:	4461      	lsli      	r3, r4, 1
    3b36:	60c8      	addu      	r3, r2
    3b38:	8b60      	ld.h      	r3, (r3, 0x0)
    3b3a:	9840      	ld.w      	r2, (r14, 0x0)
    3b3c:	74cf      	sexth      	r3, r3
    3b3e:	7c9c      	mult      	r2, r7
    3b40:	64c9      	cmplt      	r2, r3
    3b42:	0f55      	bf      	0x39ec	// 39ec <TK_Keymap_prog+0x2bc>
    3b44:	3300      	movi      	r3, 0
    3b46:	015b      	lrw      	r2, 0x200003a8	// 3e54 <TK_Keymap_prog+0x724>
    3b48:	2b01      	subi      	r3, 2
    3b4a:	9220      	ld.w      	r1, (r2, 0x0)
    3b4c:	70d3      	rotl      	r3, r4
    3b4e:	68c4      	and      	r3, r1
    3b50:	b260      	st.w      	r3, (r2, 0x0)
    3b52:	074d      	br      	0x39ec	// 39ec <TK_Keymap_prog+0x2bc>
    3b54:	649d      	cmplt      	r7, r2
    3b56:	0f4b      	bf      	0x39ec	// 39ec <TK_Keymap_prog+0x2bc>
    3b58:	015f      	lrw      	r2, 0x20000426	// 3e58 <TK_Keymap_prog+0x728>
    3b5a:	8240      	ld.b      	r2, (r2, 0x0)
    3b5c:	7488      	zextb      	r2, r2
    3b5e:	3a40      	cmpnei      	r2, 0
    3b60:	b847      	st.w      	r2, (r14, 0x1c)
    3b62:	0b45      	bt      	0x39ec	// 39ec <TK_Keymap_prog+0x2bc>
    3b64:	0201      	lrw      	r0, 0x200005d0	// 3e5c <TK_Keymap_prog+0x72c>
    3b66:	6010      	addu      	r0, r4
    3b68:	8020      	ld.b      	r1, (r0, 0x0)
    3b6a:	2100      	addi      	r1, 1
    3b6c:	7444      	zextb      	r1, r1
    3b6e:	a020      	st.b      	r1, (r0, 0x0)
    3b70:	3600      	movi      	r6, 0
    3b72:	0223      	lrw      	r1, 0x20000480	// 3e60 <TK_Keymap_prog+0x730>
    3b74:	6050      	addu      	r1, r4
    3b76:	a1c0      	st.b      	r6, (r1, 0x0)
    3b78:	0224      	lrw      	r1, 0x200004aa	// 3e64 <TK_Keymap_prog+0x734>
    3b7a:	6050      	addu      	r1, r4
    3b7c:	a1c0      	st.b      	r6, (r1, 0x0)
    3b7e:	0224      	lrw      	r1, 0x200005a0	// 3e68 <TK_Keymap_prog+0x738>
    3b80:	6050      	addu      	r1, r4
    3b82:	a1c0      	st.b      	r6, (r1, 0x0)
    3b84:	8020      	ld.b      	r1, (r0, 0x0)
    3b86:	98c3      	ld.w      	r6, (r14, 0xc)
    3b88:	6458      	cmphs      	r6, r1
    3b8a:	0b31      	bt      	0x39ec	// 39ec <TK_Keymap_prog+0x2bc>
    3b8c:	3d40      	cmpnei      	r5, 0
    3b8e:	0808      	bt      	0x3b9e	// 3b9e <TK_Keymap_prog+0x46e>
    3b90:	024e      	lrw      	r2, 0x200003a8	// 3e54 <TK_Keymap_prog+0x724>
    3b92:	9260      	ld.w      	r3, (r2, 0x0)
    3b94:	3b40      	cmpnei      	r3, 0
    3b96:	0823      	bt      	0x3bdc	// 3bdc <TK_Keymap_prog+0x4ac>
    3b98:	9220      	ld.w      	r1, (r2, 0x0)
    3b9a:	3301      	movi      	r3, 1
    3b9c:	0406      	br      	0x3ba8	// 3ba8 <TK_Keymap_prog+0x478>
    3b9e:	3d41      	cmpnei      	r5, 1
    3ba0:	0808      	bt      	0x3bb0	// 3bb0 <TK_Keymap_prog+0x480>
    3ba2:	0252      	lrw      	r2, 0x200003a8	// 3e54 <TK_Keymap_prog+0x724>
    3ba4:	6cd7      	mov      	r3, r5
    3ba6:	9220      	ld.w      	r1, (r2, 0x0)
    3ba8:	70d0      	lsl      	r3, r4
    3baa:	6cc4      	or      	r3, r1
    3bac:	b260      	st.w      	r3, (r2, 0x0)
    3bae:	0417      	br      	0x3bdc	// 3bdc <TK_Keymap_prog+0x4ac>
    3bb0:	3d42      	cmpnei      	r5, 2
    3bb2:	0942      	bt      	0x3e36	// 3e36 <TK_Keymap_prog+0x706>
    3bb4:	8bc0      	ld.h      	r6, (r3, 0x0)
    3bb6:	745b      	sexth      	r1, r6
    3bb8:	02d9      	lrw      	r6, 0x20000694	// 3e50 <TK_Keymap_prog+0x720>
    3bba:	6c87      	mov      	r2, r1
    3bbc:	8e20      	ld.h      	r1, (r6, 0x0)
    3bbe:	7445      	zexth      	r1, r1
    3bc0:	2109      	addi      	r1, 10
    3bc2:	6485      	cmplt      	r1, r2
    3bc4:	0c0c      	bf      	0x3bdc	// 3bdc <TK_Keymap_prog+0x4ac>
    3bc6:	8b60      	ld.h      	r3, (r3, 0x0)
    3bc8:	74cd      	zexth      	r3, r3
    3bca:	ae60      	st.h      	r3, (r6, 0x0)
    3bcc:	9867      	ld.w      	r3, (r14, 0x1c)
    3bce:	023d      	lrw      	r1, 0x200003a8	// 3e54 <TK_Keymap_prog+0x724>
    3bd0:	b160      	st.w      	r3, (r1, 0x0)
    3bd2:	3301      	movi      	r3, 1
    3bd4:	9140      	ld.w      	r2, (r1, 0x0)
    3bd6:	70d0      	lsl      	r3, r4
    3bd8:	6cc8      	or      	r3, r2
    3bda:	b160      	st.w      	r3, (r1, 0x0)
    3bdc:	3300      	movi      	r3, 0
    3bde:	a060      	st.b      	r3, (r0, 0x0)
    3be0:	0706      	br      	0x39ec	// 39ec <TK_Keymap_prog+0x2bc>
    3be2:	3d41      	cmpnei      	r5, 1
    3be4:	0830      	bt      	0x3c44	// 3c44 <TK_Keymap_prog+0x514>
    3be6:	0345      	lrw      	r2, 0x2000047c	// 3e4c <TK_Keymap_prog+0x71c>
    3be8:	6cd7      	mov      	r3, r5
    3bea:	9200      	ld.w      	r0, (r2, 0x0)
    3bec:	70d0      	lsl      	r3, r4
    3bee:	6cc0      	or      	r3, r0
    3bf0:	b260      	st.w      	r3, (r2, 0x0)
    3bf2:	6c03      	mov      	r0, r0
    3bf4:	3300      	movi      	r3, 0
    3bf6:	a160      	st.b      	r3, (r1, 0x0)
    3bf8:	4461      	lsli      	r3, r4, 1
    3bfa:	9842      	ld.w      	r2, (r14, 0x8)
    3bfc:	608c      	addu      	r2, r3
    3bfe:	8a60      	ld.h      	r3, (r2, 0x0)
    3c00:	74cf      	sexth      	r3, r3
    3c02:	9845      	ld.w      	r2, (r14, 0x14)
    3c04:	648d      	cmplt      	r3, r2
    3c06:	0c18      	bf      	0x3c36	// 3c36 <TK_Keymap_prog+0x506>
    3c08:	0346      	lrw      	r2, 0x200005e1	// 3e6c <TK_Keymap_prog+0x73c>
    3c0a:	6090      	addu      	r2, r4
    3c0c:	8260      	ld.b      	r3, (r2, 0x0)
    3c0e:	2300      	addi      	r3, 1
    3c10:	74cc      	zextb      	r3, r3
    3c12:	a260      	st.b      	r3, (r2, 0x0)
    3c14:	3100      	movi      	r1, 0
    3c16:	0368      	lrw      	r3, 0x20000588	// 3e70 <TK_Keymap_prog+0x740>
    3c18:	60d0      	addu      	r3, r4
    3c1a:	a320      	st.b      	r1, (r3, 0x0)
    3c1c:	8260      	ld.b      	r3, (r2, 0x0)
    3c1e:	9826      	ld.w      	r1, (r14, 0x18)
    3c20:	64c4      	cmphs      	r1, r3
    3c22:	080a      	bt      	0x3c36	// 3c36 <TK_Keymap_prog+0x506>
    3c24:	3300      	movi      	r3, 0
    3c26:	0335      	lrw      	r1, 0x2000047c	// 3e4c <TK_Keymap_prog+0x71c>
    3c28:	2b01      	subi      	r3, 2
    3c2a:	9100      	ld.w      	r0, (r1, 0x0)
    3c2c:	70d3      	rotl      	r3, r4
    3c2e:	68c0      	and      	r3, r0
    3c30:	b160      	st.w      	r3, (r1, 0x0)
    3c32:	3300      	movi      	r3, 0
    3c34:	a260      	st.b      	r3, (r2, 0x0)
    3c36:	2400      	addi      	r4, 1
    3c38:	3c51      	cmpnei      	r4, 17
    3c3a:	0c03      	bf      	0x3c40	// 3c40 <TK_Keymap_prog+0x510>
    3c3c:	e800fd8d 	br      	0x3756	// 3756 <TK_Keymap_prog+0x26>
    3c40:	140a      	addi      	r14, r14, 40
    3c42:	1494      	pop      	r4-r7, r15
    3c44:	3d42      	cmpnei      	r5, 2
    3c46:	0948      	bt      	0x3ed6	// 3ed6 <TK_Keymap_prog+0x7a6>
    3c48:	03d4      	lrw      	r6, 0x2000044a	// 3e74 <TK_Keymap_prog+0x744>
    3c4a:	8b00      	ld.h      	r0, (r3, 0x0)
    3c4c:	8e40      	ld.h      	r2, (r6, 0x0)
    3c4e:	7489      	zexth      	r2, r2
    3c50:	7403      	sexth      	r0, r0
    3c52:	2209      	addi      	r2, 10
    3c54:	6409      	cmplt      	r2, r0
    3c56:	0fcf      	bf      	0x3bf4	// 3bf4 <TK_Keymap_prog+0x4c4>
    3c58:	8b60      	ld.h      	r3, (r3, 0x0)
    3c5a:	74cd      	zexth      	r3, r3
    3c5c:	ae60      	st.h      	r3, (r6, 0x0)
    3c5e:	3300      	movi      	r3, 0
    3c60:	135b      	lrw      	r2, 0x2000047c	// 3e4c <TK_Keymap_prog+0x71c>
    3c62:	b260      	st.w      	r3, (r2, 0x0)
    3c64:	0750      	br      	0x3b04	// 3b04 <TK_Keymap_prog+0x3d4>
    3c66:	4461      	lsli      	r3, r4, 1
    3c68:	9842      	ld.w      	r2, (r14, 0x8)
    3c6a:	60c8      	addu      	r3, r2
    3c6c:	8b60      	ld.h      	r3, (r3, 0x0)
    3c6e:	74cf      	sexth      	r3, r3
    3c70:	64c5      	cmplt      	r1, r3
    3c72:	0fc3      	bf      	0x3bf8	// 3bf8 <TK_Keymap_prog+0x4c8>
    3c74:	3300      	movi      	r3, 0
    3c76:	1356      	lrw      	r2, 0x2000047c	// 3e4c <TK_Keymap_prog+0x71c>
    3c78:	2b01      	subi      	r3, 2
    3c7a:	9220      	ld.w      	r1, (r2, 0x0)
    3c7c:	70d3      	rotl      	r3, r4
    3c7e:	68c4      	and      	r3, r1
    3c80:	b260      	st.w      	r3, (r2, 0x0)
    3c82:	07bb      	br      	0x3bf8	// 3bf8 <TK_Keymap_prog+0x4c8>
    3c84:	649d      	cmplt      	r7, r2
    3c86:	0fb9      	bf      	0x3bf8	// 3bf8 <TK_Keymap_prog+0x4c8>
    3c88:	1354      	lrw      	r2, 0x20000426	// 3e58 <TK_Keymap_prog+0x728>
    3c8a:	8240      	ld.b      	r2, (r2, 0x0)
    3c8c:	7488      	zextb      	r2, r2
    3c8e:	3a40      	cmpnei      	r2, 0
    3c90:	0bb4      	bt      	0x3bf8	// 3bf8 <TK_Keymap_prog+0x4c8>
    3c92:	1318      	lrw      	r0, 0x20000588	// 3e70 <TK_Keymap_prog+0x740>
    3c94:	6010      	addu      	r0, r4
    3c96:	8020      	ld.b      	r1, (r0, 0x0)
    3c98:	2100      	addi      	r1, 1
    3c9a:	7444      	zextb      	r1, r1
    3c9c:	a020      	st.b      	r1, (r0, 0x0)
    3c9e:	3600      	movi      	r6, 0
    3ca0:	1333      	lrw      	r1, 0x200005e1	// 3e6c <TK_Keymap_prog+0x73c>
    3ca2:	6050      	addu      	r1, r4
    3ca4:	a1c0      	st.b      	r6, (r1, 0x0)
    3ca6:	1335      	lrw      	r1, 0x20000396	// 3e78 <TK_Keymap_prog+0x748>
    3ca8:	6050      	addu      	r1, r4
    3caa:	a1c0      	st.b      	r6, (r1, 0x0)
    3cac:	1334      	lrw      	r1, 0x20000498	// 3e7c <TK_Keymap_prog+0x74c>
    3cae:	6050      	addu      	r1, r4
    3cb0:	a1c0      	st.b      	r6, (r1, 0x0)
    3cb2:	8020      	ld.b      	r1, (r0, 0x0)
    3cb4:	98c3      	ld.w      	r6, (r14, 0xc)
    3cb6:	6458      	cmphs      	r6, r1
    3cb8:	0ba0      	bt      	0x3bf8	// 3bf8 <TK_Keymap_prog+0x4c8>
    3cba:	3d40      	cmpnei      	r5, 0
    3cbc:	0808      	bt      	0x3ccc	// 3ccc <TK_Keymap_prog+0x59c>
    3cbe:	1344      	lrw      	r2, 0x2000047c	// 3e4c <TK_Keymap_prog+0x71c>
    3cc0:	9260      	ld.w      	r3, (r2, 0x0)
    3cc2:	3b40      	cmpnei      	r3, 0
    3cc4:	0821      	bt      	0x3d06	// 3d06 <TK_Keymap_prog+0x5d6>
    3cc6:	9220      	ld.w      	r1, (r2, 0x0)
    3cc8:	3301      	movi      	r3, 1
    3cca:	0406      	br      	0x3cd6	// 3cd6 <TK_Keymap_prog+0x5a6>
    3ccc:	3d41      	cmpnei      	r5, 1
    3cce:	0808      	bt      	0x3cde	// 3cde <TK_Keymap_prog+0x5ae>
    3cd0:	125f      	lrw      	r2, 0x2000047c	// 3e4c <TK_Keymap_prog+0x71c>
    3cd2:	6cd7      	mov      	r3, r5
    3cd4:	9220      	ld.w      	r1, (r2, 0x0)
    3cd6:	70d0      	lsl      	r3, r4
    3cd8:	6cc4      	or      	r3, r1
    3cda:	b260      	st.w      	r3, (r2, 0x0)
    3cdc:	0415      	br      	0x3d06	// 3d06 <TK_Keymap_prog+0x5d6>
    3cde:	3d42      	cmpnei      	r5, 2
    3ce0:	092a      	bt      	0x3f34	// 3f34 <TK_Keymap_prog+0x804>
    3ce2:	13e5      	lrw      	r7, 0x2000044a	// 3e74 <TK_Keymap_prog+0x744>
    3ce4:	8bc0      	ld.h      	r6, (r3, 0x0)
    3ce6:	8f20      	ld.h      	r1, (r7, 0x0)
    3ce8:	7445      	zexth      	r1, r1
    3cea:	759b      	sexth      	r6, r6
    3cec:	2109      	addi      	r1, 10
    3cee:	6585      	cmplt      	r1, r6
    3cf0:	0c0b      	bf      	0x3d06	// 3d06 <TK_Keymap_prog+0x5d6>
    3cf2:	8b60      	ld.h      	r3, (r3, 0x0)
    3cf4:	1236      	lrw      	r1, 0x2000047c	// 3e4c <TK_Keymap_prog+0x71c>
    3cf6:	74cd      	zexth      	r3, r3
    3cf8:	af60      	st.h      	r3, (r7, 0x0)
    3cfa:	b140      	st.w      	r2, (r1, 0x0)
    3cfc:	3301      	movi      	r3, 1
    3cfe:	9140      	ld.w      	r2, (r1, 0x0)
    3d00:	70d0      	lsl      	r3, r4
    3d02:	6cc8      	or      	r3, r2
    3d04:	b160      	st.w      	r3, (r1, 0x0)
    3d06:	3300      	movi      	r3, 0
    3d08:	a060      	st.b      	r3, (r0, 0x0)
    3d0a:	0777      	br      	0x3bf8	// 3bf8 <TK_Keymap_prog+0x4c8>
    3d0c:	3d43      	cmpnei      	r5, 3
    3d0e:	0c03      	bf      	0x3d14	// 3d14 <TK_Keymap_prog+0x5e4>
    3d10:	e800fda6 	br      	0x385c	// 385c <TK_Keymap_prog+0x12c>
    3d14:	125b      	lrw      	r2, 0x200005b2	// 3e80 <TK_Keymap_prog+0x750>
    3d16:	8bc0      	ld.h      	r6, (r3, 0x0)
    3d18:	8a00      	ld.h      	r0, (r2, 0x0)
    3d1a:	7401      	zexth      	r0, r0
    3d1c:	759b      	sexth      	r6, r6
    3d1e:	2009      	addi      	r0, 10
    3d20:	6581      	cmplt      	r0, r6
    3d22:	0c0c      	bf      	0x3d3a	// 3d3a <TK_Keymap_prog+0x60a>
    3d24:	8b60      	ld.h      	r3, (r3, 0x0)
    3d26:	74cd      	zexth      	r3, r3
    3d28:	aa60      	st.h      	r3, (r2, 0x0)
    3d2a:	3300      	movi      	r3, 0
    3d2c:	1216      	lrw      	r0, 0x2000040c	// 3e84 <TK_Keymap_prog+0x754>
    3d2e:	b060      	st.w      	r3, (r0, 0x0)
    3d30:	3301      	movi      	r3, 1
    3d32:	90c0      	ld.w      	r6, (r0, 0x0)
    3d34:	70d0      	lsl      	r3, r4
    3d36:	6cd8      	or      	r3, r6
    3d38:	b060      	st.w      	r3, (r0, 0x0)
    3d3a:	9804      	ld.w      	r0, (r14, 0x10)
    3d3c:	4461      	lsli      	r3, r4, 1
    3d3e:	60c0      	addu      	r3, r0
    3d40:	8b00      	ld.h      	r0, (r3, 0x0)
    3d42:	8a40      	ld.h      	r2, (r2, 0x0)
    3d44:	7489      	zexth      	r2, r2
    3d46:	7403      	sexth      	r0, r0
    3d48:	2a04      	subi      	r2, 5
    3d4a:	6481      	cmplt      	r0, r2
    3d4c:	0803      	bt      	0x3d52	// 3d52 <TK_Keymap_prog+0x622>
    3d4e:	e800fd87 	br      	0x385c	// 385c <TK_Keymap_prog+0x12c>
    3d52:	12ce      	lrw      	r6, 0x200003d4	// 3e88 <TK_Keymap_prog+0x758>
    3d54:	8b00      	ld.h      	r0, (r3, 0x0)
    3d56:	8e40      	ld.h      	r2, (r6, 0x0)
    3d58:	7489      	zexth      	r2, r2
    3d5a:	7403      	sexth      	r0, r0
    3d5c:	2204      	addi      	r2, 5
    3d5e:	6409      	cmplt      	r2, r0
    3d60:	0803      	bt      	0x3d66	// 3d66 <TK_Keymap_prog+0x636>
    3d62:	e800fd7d 	br      	0x385c	// 385c <TK_Keymap_prog+0x12c>
    3d66:	8b60      	ld.h      	r3, (r3, 0x0)
    3d68:	74cd      	zexth      	r3, r3
    3d6a:	ae60      	st.h      	r3, (r6, 0x0)
    3d6c:	1246      	lrw      	r2, 0x2000040c	// 3e84 <TK_Keymap_prog+0x754>
    3d6e:	e800fd63 	br      	0x3834	// 3834 <TK_Keymap_prog+0x104>
    3d72:	3d43      	cmpnei      	r5, 3
    3d74:	0c02      	bf      	0x3d78	// 3d78 <TK_Keymap_prog+0x648>
    3d76:	061d      	br      	0x39b0	// 39b0 <TK_Keymap_prog+0x280>
    3d78:	12c2      	lrw      	r6, 0x200005b2	// 3e80 <TK_Keymap_prog+0x750>
    3d7a:	8ae0      	ld.h      	r7, (r2, 0x0)
    3d7c:	8e20      	ld.h      	r1, (r6, 0x0)
    3d7e:	7445      	zexth      	r1, r1
    3d80:	75df      	sexth      	r7, r7
    3d82:	2109      	addi      	r1, 10
    3d84:	65c5      	cmplt      	r1, r7
    3d86:	0c0b      	bf      	0x3d9c	// 3d9c <TK_Keymap_prog+0x66c>
    3d88:	8a40      	ld.h      	r2, (r2, 0x0)
    3d8a:	7489      	zexth      	r2, r2
    3d8c:	ae40      	st.h      	r2, (r6, 0x0)
    3d8e:	115e      	lrw      	r2, 0x2000040c	// 3e84 <TK_Keymap_prog+0x754>
    3d90:	b260      	st.w      	r3, (r2, 0x0)
    3d92:	3301      	movi      	r3, 1
    3d94:	9220      	ld.w      	r1, (r2, 0x0)
    3d96:	70d0      	lsl      	r3, r4
    3d98:	6cc4      	or      	r3, r1
    3d9a:	b260      	st.w      	r3, (r2, 0x0)
    3d9c:	9844      	ld.w      	r2, (r14, 0x10)
    3d9e:	4461      	lsli      	r3, r4, 1
    3da0:	60c8      	addu      	r3, r2
    3da2:	8b40      	ld.h      	r2, (r3, 0x0)
    3da4:	8e20      	ld.h      	r1, (r6, 0x0)
    3da6:	7445      	zexth      	r1, r1
    3da8:	748b      	sexth      	r2, r2
    3daa:	2904      	subi      	r1, 5
    3dac:	6449      	cmplt      	r2, r1
    3dae:	0802      	bt      	0x3db2	// 3db2 <TK_Keymap_prog+0x682>
    3db0:	0600      	br      	0x39b0	// 39b0 <TK_Keymap_prog+0x280>
    3db2:	11d6      	lrw      	r6, 0x200003d4	// 3e88 <TK_Keymap_prog+0x758>
    3db4:	8b20      	ld.h      	r1, (r3, 0x0)
    3db6:	8e40      	ld.h      	r2, (r6, 0x0)
    3db8:	7489      	zexth      	r2, r2
    3dba:	7447      	sexth      	r1, r1
    3dbc:	2204      	addi      	r2, 5
    3dbe:	6449      	cmplt      	r2, r1
    3dc0:	0803      	bt      	0x3dc6	// 3dc6 <TK_Keymap_prog+0x696>
    3dc2:	e800fdf7 	br      	0x39b0	// 39b0 <TK_Keymap_prog+0x280>
    3dc6:	8b60      	ld.h      	r3, (r3, 0x0)
    3dc8:	74cd      	zexth      	r3, r3
    3dca:	ae60      	st.h      	r3, (r6, 0x0)
    3dcc:	114e      	lrw      	r2, 0x2000040c	// 3e84 <TK_Keymap_prog+0x754>
    3dce:	e800fde6 	br      	0x399a	// 399a <TK_Keymap_prog+0x26a>
    3dd2:	3d43      	cmpnei      	r5, 3
    3dd4:	0c02      	bf      	0x3dd8	// 3dd8 <TK_Keymap_prog+0x6a8>
    3dd6:	0609      	br      	0x39e8	// 39e8 <TK_Keymap_prog+0x2b8>
    3dd8:	105e      	lrw      	r2, 0x20000694	// 3e50 <TK_Keymap_prog+0x720>
    3dda:	8bc0      	ld.h      	r6, (r3, 0x0)
    3ddc:	8a00      	ld.h      	r0, (r2, 0x0)
    3dde:	7401      	zexth      	r0, r0
    3de0:	759b      	sexth      	r6, r6
    3de2:	2009      	addi      	r0, 10
    3de4:	6581      	cmplt      	r0, r6
    3de6:	0c0c      	bf      	0x3dfe	// 3dfe <TK_Keymap_prog+0x6ce>
    3de8:	8b60      	ld.h      	r3, (r3, 0x0)
    3dea:	74cd      	zexth      	r3, r3
    3dec:	aa60      	st.h      	r3, (r2, 0x0)
    3dee:	3300      	movi      	r3, 0
    3df0:	1019      	lrw      	r0, 0x200003a8	// 3e54 <TK_Keymap_prog+0x724>
    3df2:	b060      	st.w      	r3, (r0, 0x0)
    3df4:	3301      	movi      	r3, 1
    3df6:	90c0      	ld.w      	r6, (r0, 0x0)
    3df8:	70d0      	lsl      	r3, r4
    3dfa:	6cd8      	or      	r3, r6
    3dfc:	b060      	st.w      	r3, (r0, 0x0)
    3dfe:	9801      	ld.w      	r0, (r14, 0x4)
    3e00:	4461      	lsli      	r3, r4, 1
    3e02:	60c0      	addu      	r3, r0
    3e04:	8b00      	ld.h      	r0, (r3, 0x0)
    3e06:	8a40      	ld.h      	r2, (r2, 0x0)
    3e08:	7489      	zexth      	r2, r2
    3e0a:	7403      	sexth      	r0, r0
    3e0c:	2a04      	subi      	r2, 5
    3e0e:	6481      	cmplt      	r0, r2
    3e10:	0803      	bt      	0x3e16	// 3e16 <TK_Keymap_prog+0x6e6>
    3e12:	e800fdeb 	br      	0x39e8	// 39e8 <TK_Keymap_prog+0x2b8>
    3e16:	10de      	lrw      	r6, 0x200005b6	// 3e8c <TK_Keymap_prog+0x75c>
    3e18:	8b00      	ld.h      	r0, (r3, 0x0)
    3e1a:	8e40      	ld.h      	r2, (r6, 0x0)
    3e1c:	7489      	zexth      	r2, r2
    3e1e:	7403      	sexth      	r0, r0
    3e20:	2204      	addi      	r2, 5
    3e22:	6409      	cmplt      	r2, r0
    3e24:	0803      	bt      	0x3e2a	// 3e2a <TK_Keymap_prog+0x6fa>
    3e26:	e800fde1 	br      	0x39e8	// 39e8 <TK_Keymap_prog+0x2b8>
    3e2a:	8b60      	ld.h      	r3, (r3, 0x0)
    3e2c:	74cd      	zexth      	r3, r3
    3e2e:	ae60      	st.h      	r3, (r6, 0x0)
    3e30:	1049      	lrw      	r2, 0x200003a8	// 3e54 <TK_Keymap_prog+0x724>
    3e32:	e800fd67 	br      	0x3900	// 3900 <TK_Keymap_prog+0x1d0>
    3e36:	3d43      	cmpnei      	r5, 3
    3e38:	0ad2      	bt      	0x3bdc	// 3bdc <TK_Keymap_prog+0x4ac>
    3e3a:	8b20      	ld.h      	r1, (r3, 0x0)
    3e3c:	10c5      	lrw      	r6, 0x20000694	// 3e50 <TK_Keymap_prog+0x720>
    3e3e:	7487      	sexth      	r2, r1
    3e40:	8e20      	ld.h      	r1, (r6, 0x0)
    3e42:	7445      	zexth      	r1, r1
    3e44:	2109      	addi      	r1, 10
    3e46:	6485      	cmplt      	r1, r2
    3e48:	0c2f      	bf      	0x3ea6	// 3ea6 <TK_Keymap_prog+0x776>
    3e4a:	0423      	br      	0x3e90	// 3e90 <TK_Keymap_prog+0x760>
    3e4c:	2000047c 	.long	0x2000047c
    3e50:	20000694 	.long	0x20000694
    3e54:	200003a8 	.long	0x200003a8
    3e58:	20000426 	.long	0x20000426
    3e5c:	200005d0 	.long	0x200005d0
    3e60:	20000480 	.long	0x20000480
    3e64:	200004aa 	.long	0x200004aa
    3e68:	200005a0 	.long	0x200005a0
    3e6c:	200005e1 	.long	0x200005e1
    3e70:	20000588 	.long	0x20000588
    3e74:	2000044a 	.long	0x2000044a
    3e78:	20000396 	.long	0x20000396
    3e7c:	20000498 	.long	0x20000498
    3e80:	200005b2 	.long	0x200005b2
    3e84:	2000040c 	.long	0x2000040c
    3e88:	200003d4 	.long	0x200003d4
    3e8c:	200005b6 	.long	0x200005b6
    3e90:	8b60      	ld.h      	r3, (r3, 0x0)
    3e92:	74cd      	zexth      	r3, r3
    3e94:	ae60      	st.h      	r3, (r6, 0x0)
    3e96:	9867      	ld.w      	r3, (r14, 0x1c)
    3e98:	113d      	lrw      	r1, 0x200003a8	// 3f8c <TK_Keymap_prog+0x85c>
    3e9a:	b160      	st.w      	r3, (r1, 0x0)
    3e9c:	3301      	movi      	r3, 1
    3e9e:	9140      	ld.w      	r2, (r1, 0x0)
    3ea0:	70d0      	lsl      	r3, r4
    3ea2:	6cc8      	or      	r3, r2
    3ea4:	b160      	st.w      	r3, (r1, 0x0)
    3ea6:	9841      	ld.w      	r2, (r14, 0x4)
    3ea8:	4461      	lsli      	r3, r4, 1
    3eaa:	60c8      	addu      	r3, r2
    3eac:	8b40      	ld.h      	r2, (r3, 0x0)
    3eae:	8e20      	ld.h      	r1, (r6, 0x0)
    3eb0:	7445      	zexth      	r1, r1
    3eb2:	748b      	sexth      	r2, r2
    3eb4:	2904      	subi      	r1, 5
    3eb6:	6449      	cmplt      	r2, r1
    3eb8:	0e92      	bf      	0x3bdc	// 3bdc <TK_Keymap_prog+0x4ac>
    3eba:	11d6      	lrw      	r6, 0x200005b6	// 3f90 <TK_Keymap_prog+0x860>
    3ebc:	8b20      	ld.h      	r1, (r3, 0x0)
    3ebe:	8e40      	ld.h      	r2, (r6, 0x0)
    3ec0:	7489      	zexth      	r2, r2
    3ec2:	7447      	sexth      	r1, r1
    3ec4:	2204      	addi      	r2, 5
    3ec6:	6449      	cmplt      	r2, r1
    3ec8:	0802      	bt      	0x3ecc	// 3ecc <TK_Keymap_prog+0x79c>
    3eca:	0689      	br      	0x3bdc	// 3bdc <TK_Keymap_prog+0x4ac>
    3ecc:	8b60      	ld.h      	r3, (r3, 0x0)
    3ece:	74cd      	zexth      	r3, r3
    3ed0:	ae60      	st.h      	r3, (r6, 0x0)
    3ed2:	114f      	lrw      	r2, 0x200003a8	// 3f8c <TK_Keymap_prog+0x85c>
    3ed4:	0662      	br      	0x3b98	// 3b98 <TK_Keymap_prog+0x468>
    3ed6:	3d43      	cmpnei      	r5, 3
    3ed8:	0a8e      	bt      	0x3bf4	// 3bf4 <TK_Keymap_prog+0x4c4>
    3eda:	114f      	lrw      	r2, 0x2000044a	// 3f94 <TK_Keymap_prog+0x864>
    3edc:	8bc0      	ld.h      	r6, (r3, 0x0)
    3ede:	8a00      	ld.h      	r0, (r2, 0x0)
    3ee0:	7401      	zexth      	r0, r0
    3ee2:	759b      	sexth      	r6, r6
    3ee4:	2009      	addi      	r0, 10
    3ee6:	6581      	cmplt      	r0, r6
    3ee8:	0c0c      	bf      	0x3f00	// 3f00 <TK_Keymap_prog+0x7d0>
    3eea:	8b60      	ld.h      	r3, (r3, 0x0)
    3eec:	74cd      	zexth      	r3, r3
    3eee:	aa60      	st.h      	r3, (r2, 0x0)
    3ef0:	3300      	movi      	r3, 0
    3ef2:	110a      	lrw      	r0, 0x2000047c	// 3f98 <TK_Keymap_prog+0x868>
    3ef4:	b060      	st.w      	r3, (r0, 0x0)
    3ef6:	3301      	movi      	r3, 1
    3ef8:	90c0      	ld.w      	r6, (r0, 0x0)
    3efa:	70d0      	lsl      	r3, r4
    3efc:	6cd8      	or      	r3, r6
    3efe:	b060      	st.w      	r3, (r0, 0x0)
    3f00:	9802      	ld.w      	r0, (r14, 0x8)
    3f02:	4461      	lsli      	r3, r4, 1
    3f04:	60c0      	addu      	r3, r0
    3f06:	8b00      	ld.h      	r0, (r3, 0x0)
    3f08:	8a40      	ld.h      	r2, (r2, 0x0)
    3f0a:	7489      	zexth      	r2, r2
    3f0c:	7403      	sexth      	r0, r0
    3f0e:	2a04      	subi      	r2, 5
    3f10:	6481      	cmplt      	r0, r2
    3f12:	0802      	bt      	0x3f16	// 3f16 <TK_Keymap_prog+0x7e6>
    3f14:	0670      	br      	0x3bf4	// 3bf4 <TK_Keymap_prog+0x4c4>
    3f16:	11c2      	lrw      	r6, 0x20000508	// 3f9c <TK_Keymap_prog+0x86c>
    3f18:	8b00      	ld.h      	r0, (r3, 0x0)
    3f1a:	8e40      	ld.h      	r2, (r6, 0x0)
    3f1c:	7489      	zexth      	r2, r2
    3f1e:	7403      	sexth      	r0, r0
    3f20:	2204      	addi      	r2, 5
    3f22:	6409      	cmplt      	r2, r0
    3f24:	0802      	bt      	0x3f28	// 3f28 <TK_Keymap_prog+0x7f8>
    3f26:	0667      	br      	0x3bf4	// 3bf4 <TK_Keymap_prog+0x4c4>
    3f28:	8b60      	ld.h      	r3, (r3, 0x0)
    3f2a:	74cd      	zexth      	r3, r3
    3f2c:	ae60      	st.h      	r3, (r6, 0x0)
    3f2e:	105b      	lrw      	r2, 0x2000047c	// 3f98 <TK_Keymap_prog+0x868>
    3f30:	e800fdea 	br      	0x3b04	// 3b04 <TK_Keymap_prog+0x3d4>
    3f34:	3d43      	cmpnei      	r5, 3
    3f36:	0ae8      	bt      	0x3d06	// 3d06 <TK_Keymap_prog+0x5d6>
    3f38:	10d7      	lrw      	r6, 0x2000044a	// 3f94 <TK_Keymap_prog+0x864>
    3f3a:	8be0      	ld.h      	r7, (r3, 0x0)
    3f3c:	8e20      	ld.h      	r1, (r6, 0x0)
    3f3e:	7445      	zexth      	r1, r1
    3f40:	75df      	sexth      	r7, r7
    3f42:	2109      	addi      	r1, 10
    3f44:	65c5      	cmplt      	r1, r7
    3f46:	0c0b      	bf      	0x3f5c	// 3f5c <TK_Keymap_prog+0x82c>
    3f48:	8b60      	ld.h      	r3, (r3, 0x0)
    3f4a:	1034      	lrw      	r1, 0x2000047c	// 3f98 <TK_Keymap_prog+0x868>
    3f4c:	74cd      	zexth      	r3, r3
    3f4e:	ae60      	st.h      	r3, (r6, 0x0)
    3f50:	b140      	st.w      	r2, (r1, 0x0)
    3f52:	3301      	movi      	r3, 1
    3f54:	9140      	ld.w      	r2, (r1, 0x0)
    3f56:	70d0      	lsl      	r3, r4
    3f58:	6cc8      	or      	r3, r2
    3f5a:	b160      	st.w      	r3, (r1, 0x0)
    3f5c:	9842      	ld.w      	r2, (r14, 0x8)
    3f5e:	4461      	lsli      	r3, r4, 1
    3f60:	60c8      	addu      	r3, r2
    3f62:	8b40      	ld.h      	r2, (r3, 0x0)
    3f64:	8e20      	ld.h      	r1, (r6, 0x0)
    3f66:	7445      	zexth      	r1, r1
    3f68:	748b      	sexth      	r2, r2
    3f6a:	2904      	subi      	r1, 5
    3f6c:	6449      	cmplt      	r2, r1
    3f6e:	0ecc      	bf      	0x3d06	// 3d06 <TK_Keymap_prog+0x5d6>
    3f70:	10cb      	lrw      	r6, 0x20000508	// 3f9c <TK_Keymap_prog+0x86c>
    3f72:	8b20      	ld.h      	r1, (r3, 0x0)
    3f74:	8e40      	ld.h      	r2, (r6, 0x0)
    3f76:	7489      	zexth      	r2, r2
    3f78:	7447      	sexth      	r1, r1
    3f7a:	2204      	addi      	r2, 5
    3f7c:	6449      	cmplt      	r2, r1
    3f7e:	0ec4      	bf      	0x3d06	// 3d06 <TK_Keymap_prog+0x5d6>
    3f80:	8b60      	ld.h      	r3, (r3, 0x0)
    3f82:	74cd      	zexth      	r3, r3
    3f84:	ae60      	st.h      	r3, (r6, 0x0)
    3f86:	1045      	lrw      	r2, 0x2000047c	// 3f98 <TK_Keymap_prog+0x868>
    3f88:	069f      	br      	0x3cc6	// 3cc6 <TK_Keymap_prog+0x596>
    3f8a:	0000      	bkpt
    3f8c:	200003a8 	.long	0x200003a8
    3f90:	200005b6 	.long	0x200005b6
    3f94:	2000044a 	.long	0x2000044a
    3f98:	2000047c 	.long	0x2000047c
    3f9c:	20000508 	.long	0x20000508

Disassembly of section .text.TK_overflow_predict:

00003fa0 <TK_overflow_predict>:
    3fa0:	14d4      	push      	r4-r7, r15
    3fa2:	1422      	subi      	r14, r14, 8
    3fa4:	113c      	lrw      	r1, 0x20000068	// 4094 <TK_overflow_predict+0xf4>
    3fa6:	8164      	ld.b      	r3, (r1, 0x4)
    3fa8:	3b41      	cmpnei      	r3, 1
    3faa:	0823      	bt      	0x3ff0	// 3ff0 <TK_overflow_predict+0x50>
    3fac:	115b      	lrw      	r2, 0x20000582	// 4098 <TK_overflow_predict+0xf8>
    3fae:	8260      	ld.b      	r3, (r2, 0x0)
    3fb0:	2300      	addi      	r3, 1
    3fb2:	74cc      	zextb      	r3, r3
    3fb4:	a260      	st.b      	r3, (r2, 0x0)
    3fb6:	8260      	ld.b      	r3, (r2, 0x0)
    3fb8:	1119      	lrw      	r0, 0x20000290	// 409c <TK_overflow_predict+0xfc>
    3fba:	8000      	ld.b      	r0, (r0, 0x0)
    3fbc:	64c0      	cmphs      	r0, r3
    3fbe:	0819      	bt      	0x3ff0	// 3ff0 <TK_overflow_predict+0x50>
    3fc0:	3300      	movi      	r3, 0
    3fc2:	a260      	st.b      	r3, (r2, 0x0)
    3fc4:	11b7      	lrw      	r5, 0x20000491	// 40a0 <TK_overflow_predict+0x100>
    3fc6:	8560      	ld.b      	r3, (r5, 0x0)
    3fc8:	3b40      	cmpnei      	r3, 0
    3fca:	0c15      	bf      	0x3ff4	// 3ff4 <TK_overflow_predict+0x54>
    3fcc:	8560      	ld.b      	r3, (r5, 0x0)
    3fce:	3b41      	cmpnei      	r3, 1
    3fd0:	0810      	bt      	0x3ff0	// 3ff0 <TK_overflow_predict+0x50>
    3fd2:	3300      	movi      	r3, 0
    3fd4:	a560      	st.b      	r3, (r5, 0x0)
    3fd6:	3200      	movi      	r2, 0
    3fd8:	1173      	lrw      	r3, 0x20000058	// 40a4 <TK_overflow_predict+0x104>
    3fda:	1114      	lrw      	r0, 0x200005b4	// 40a8 <TK_overflow_predict+0x108>
    3fdc:	11b4      	lrw      	r5, 0x200005f8	// 40ac <TK_overflow_predict+0x10c>
    3fde:	11d5      	lrw      	r6, 0x2000026a	// 40b0 <TK_overflow_predict+0x110>
    3fe0:	9360      	ld.w      	r3, (r3, 0x0)
    3fe2:	b342      	st.w      	r2, (r3, 0x8)
    3fe4:	1174      	lrw      	r3, 0x20000054	// 40b4 <TK_overflow_predict+0x114>
    3fe6:	9380      	ld.w      	r4, (r3, 0x0)
    3fe8:	3300      	movi      	r3, 0
    3fea:	8040      	ld.b      	r2, (r0, 0x0)
    3fec:	648c      	cmphs      	r3, r2
    3fee:	0c44      	bf      	0x4076	// 4076 <TK_overflow_predict+0xd6>
    3ff0:	1402      	addi      	r14, r14, 8
    3ff2:	1494      	pop      	r4-r7, r15
    3ff4:	5976      	addi      	r3, r1, 6
    3ff6:	3600      	movi      	r6, 0
    3ff8:	11f0      	lrw      	r7, 0x20000294	// 40b8 <TK_overflow_predict+0x118>
    3ffa:	b860      	st.w      	r3, (r14, 0x0)
    3ffc:	9760      	ld.w      	r3, (r7, 0x0)
    3ffe:	70d9      	lsr      	r3, r6
    4000:	3201      	movi      	r2, 1
    4002:	68c8      	and      	r3, r2
    4004:	3b40      	cmpnei      	r3, 0
    4006:	0c34      	bf      	0x406e	// 406e <TK_overflow_predict+0xce>
    4008:	4681      	lsli      	r4, r6, 1
    400a:	9860      	ld.w      	r3, (r14, 0x0)
    400c:	60d0      	addu      	r3, r4
    400e:	8b00      	ld.h      	r0, (r3, 0x0)
    4010:	e3ffeac8 	bsr      	0x15a0	// 15a0 <__floatunsidf>
    4014:	6cc7      	mov      	r3, r1
    4016:	3180      	movi      	r1, 128
    4018:	6c83      	mov      	r2, r0
    401a:	4137      	lsli      	r1, r1, 23
    401c:	3000      	movi      	r0, 0
    401e:	e3ffe0cb 	bsr      	0x1b4	// 1b4 <__GI_pow>
    4022:	1167      	lrw      	r3, 0x2000029a	// 40bc <TK_overflow_predict+0x11c>
    4024:	60d0      	addu      	r3, r4
    4026:	8b60      	ld.h      	r3, (r3, 0x0)
    4028:	4364      	lsli      	r3, r3, 4
    402a:	230e      	addi      	r3, 15
    402c:	b861      	st.w      	r3, (r14, 0x4)
    402e:	e3ffe671 	bsr      	0xd10	// d10 <__fixunsdfsi>
    4032:	9861      	ld.w      	r3, (r14, 0x4)
    4034:	7cc0      	mult      	r3, r0
    4036:	1143      	lrw      	r2, 0x2000062c	// 40c0 <TK_overflow_predict+0x120>
    4038:	740d      	zexth      	r0, r3
    403a:	6090      	addu      	r2, r4
    403c:	1162      	lrw      	r3, 0x20000696	// 40c4 <TK_overflow_predict+0x124>
    403e:	60d0      	addu      	r3, r4
    4040:	aa00      	st.h      	r0, (r2, 0x0)
    4042:	8b60      	ld.h      	r3, (r3, 0x0)
    4044:	8a00      	ld.h      	r0, (r2, 0x0)
    4046:	7401      	zexth      	r0, r0
    4048:	325f      	movi      	r2, 95
    404a:	74cd      	zexth      	r3, r3
    404c:	7c08      	mult      	r0, r2
    404e:	3164      	movi      	r1, 100
    4050:	b861      	st.w      	r3, (r14, 0x4)
    4052:	e3fff81b 	bsr      	0x3088	// 3088 <__divsi3>
    4056:	9861      	ld.w      	r3, (r14, 0x4)
    4058:	64c1      	cmplt      	r0, r3
    405a:	0c0a      	bf      	0x406e	// 406e <TK_overflow_predict+0xce>
    405c:	1075      	lrw      	r3, 0x2000026a	// 40b0 <TK_overflow_predict+0x110>
    405e:	610c      	addu      	r4, r3
    4060:	8c60      	ld.h      	r3, (r4, 0x0)
    4062:	3b06      	cmphsi      	r3, 7
    4064:	0805      	bt      	0x406e	// 406e <TK_overflow_predict+0xce>
    4066:	2300      	addi      	r3, 1
    4068:	ac60      	st.h      	r3, (r4, 0x0)
    406a:	3301      	movi      	r3, 1
    406c:	a560      	st.b      	r3, (r5, 0x0)
    406e:	2600      	addi      	r6, 1
    4070:	3e51      	cmpnei      	r6, 17
    4072:	0bc5      	bt      	0x3ffc	// 3ffc <TK_overflow_predict+0x5c>
    4074:	07ac      	br      	0x3fcc	// 3fcc <TK_overflow_predict+0x2c>
    4076:	5d4c      	addu      	r2, r5, r3
    4078:	8240      	ld.b      	r2, (r2, 0x0)
    407a:	4241      	lsli      	r2, r2, 1
    407c:	4322      	lsli      	r1, r3, 2
    407e:	6098      	addu      	r2, r6
    4080:	6050      	addu      	r1, r4
    4082:	8a40      	ld.h      	r2, (r2, 0x0)
    4084:	91f2      	ld.w      	r7, (r1, 0x48)
    4086:	4254      	lsli      	r2, r2, 20
    4088:	6c9c      	or      	r2, r7
    408a:	2300      	addi      	r3, 1
    408c:	b152      	st.w      	r2, (r1, 0x48)
    408e:	74cc      	zextb      	r3, r3
    4090:	07ad      	br      	0x3fea	// 3fea <TK_overflow_predict+0x4a>
    4092:	0000      	bkpt
    4094:	20000068 	.long	0x20000068
    4098:	20000582 	.long	0x20000582
    409c:	20000290 	.long	0x20000290
    40a0:	20000491 	.long	0x20000491
    40a4:	20000058 	.long	0x20000058
    40a8:	200005b4 	.long	0x200005b4
    40ac:	200005f8 	.long	0x200005f8
    40b0:	2000026a 	.long	0x2000026a
    40b4:	20000054 	.long	0x20000054
    40b8:	20000294 	.long	0x20000294
    40bc:	2000029a 	.long	0x2000029a
    40c0:	2000062c 	.long	0x2000062c
    40c4:	20000696 	.long	0x20000696

Disassembly of section .text.TK_Baseline_tracking:

000040c8 <TK_Baseline_tracking>:
    40c8:	14c4      	push      	r4-r7
    40ca:	1422      	subi      	r14, r14, 8
    40cc:	0149      	lrw      	r2, 0x20000502	// 4424 <TK_Baseline_tracking+0x35c>
    40ce:	8260      	ld.b      	r3, (r2, 0x0)
    40d0:	2300      	addi      	r3, 1
    40d2:	74cc      	zextb      	r3, r3
    40d4:	a260      	st.b      	r3, (r2, 0x0)
    40d6:	8260      	ld.b      	r3, (r2, 0x0)
    40d8:	012b      	lrw      	r1, 0x20000290	// 4428 <TK_Baseline_tracking+0x360>
    40da:	8120      	ld.b      	r1, (r1, 0x0)
    40dc:	644c      	cmphs      	r3, r1
    40de:	0c10      	bf      	0x40fe	// 40fe <TK_Baseline_tracking+0x36>
    40e0:	3300      	movi      	r3, 0
    40e2:	a260      	st.b      	r3, (r2, 0x0)
    40e4:	016d      	lrw      	r3, 0x2000040c	// 442c <TK_Baseline_tracking+0x364>
    40e6:	9360      	ld.w      	r3, (r3, 0x0)
    40e8:	3b40      	cmpnei      	r3, 0
    40ea:	0c0c      	bf      	0x4102	// 4102 <TK_Baseline_tracking+0x3a>
    40ec:	016e      	lrw      	r3, 0x200003a8	// 4430 <TK_Baseline_tracking+0x368>
    40ee:	9360      	ld.w      	r3, (r3, 0x0)
    40f0:	3b40      	cmpnei      	r3, 0
    40f2:	0cc6      	bf      	0x427e	// 427e <TK_Baseline_tracking+0x1b6>
    40f4:	016f      	lrw      	r3, 0x2000047c	// 4434 <TK_Baseline_tracking+0x36c>
    40f6:	9360      	ld.w      	r3, (r3, 0x0)
    40f8:	3b40      	cmpnei      	r3, 0
    40fa:	0802      	bt      	0x40fe	// 40fe <TK_Baseline_tracking+0x36>
    40fc:	057f      	br      	0x43fa	// 43fa <TK_Baseline_tracking+0x332>
    40fe:	1402      	addi      	r14, r14, 8
    4100:	1484      	pop      	r4-r7
    4102:	0131      	lrw      	r1, 0x20000428	// 4438 <TK_Baseline_tracking+0x370>
    4104:	6dc7      	mov      	r7, r1
    4106:	b820      	st.w      	r1, (r14, 0x0)
    4108:	3200      	movi      	r2, 0
    410a:	0172      	lrw      	r3, 0x200002c2	// 443c <TK_Baseline_tracking+0x374>
    410c:	0132      	lrw      	r1, 0x20000374	// 4440 <TK_Baseline_tracking+0x378>
    410e:	4201      	lsli      	r0, r2, 1
    4110:	9880      	ld.w      	r4, (r14, 0x0)
    4112:	6100      	addu      	r4, r0
    4114:	8c80      	ld.h      	r4, (r4, 0x0)
    4116:	7513      	sexth      	r4, r4
    4118:	3cdf      	btsti      	r4, 31
    411a:	0c27      	bf      	0x4168	// 4168 <TK_Baseline_tracking+0xa0>
    411c:	01b5      	lrw      	r5, 0x20000696	// 4444 <TK_Baseline_tracking+0x37c>
    411e:	5980      	addu      	r4, r1, r0
    4120:	6014      	addu      	r0, r5
    4122:	b881      	st.w      	r4, (r14, 0x4)
    4124:	8c80      	ld.h      	r4, (r4, 0x0)
    4126:	88c0      	ld.h      	r6, (r0, 0x0)
    4128:	7511      	zexth      	r4, r4
    412a:	7599      	zexth      	r6, r6
    412c:	8ba0      	ld.h      	r5, (r3, 0x0)
    412e:	611a      	subu      	r4, r6
    4130:	6551      	cmplt      	r4, r5
    4132:	081b      	bt      	0x4168	// 4168 <TK_Baseline_tracking+0xa0>
    4134:	9881      	ld.w      	r4, (r14, 0x4)
    4136:	8c80      	ld.h      	r4, (r4, 0x0)
    4138:	8800      	ld.h      	r0, (r0, 0x0)
    413a:	7511      	zexth      	r4, r4
    413c:	7401      	zexth      	r0, r0
    413e:	5c01      	subu      	r0, r4, r0
    4140:	4581      	lsli      	r4, r5, 1
    4142:	6150      	addu      	r5, r4
    4144:	6541      	cmplt      	r0, r5
    4146:	0c11      	bf      	0x4168	// 4168 <TK_Baseline_tracking+0xa0>
    4148:	019f      	lrw      	r4, 0x200005b8	// 4448 <TK_Baseline_tracking+0x380>
    414a:	6108      	addu      	r4, r2
    414c:	8400      	ld.b      	r0, (r4, 0x0)
    414e:	2000      	addi      	r0, 1
    4150:	7400      	zextb      	r0, r0
    4152:	a400      	st.b      	r0, (r4, 0x0)
    4154:	0201      	lrw      	r0, 0x20000088	// 444c <TK_Baseline_tracking+0x384>
    4156:	84a0      	ld.b      	r5, (r4, 0x0)
    4158:	8008      	ld.b      	r0, (r0, 0x8)
    415a:	6540      	cmphs      	r0, r5
    415c:	0806      	bt      	0x4168	// 4168 <TK_Baseline_tracking+0xa0>
    415e:	0202      	lrw      	r0, 0x200004a9	// 4450 <TK_Baseline_tracking+0x388>
    4160:	3501      	movi      	r5, 1
    4162:	a0a0      	st.b      	r5, (r0, 0x0)
    4164:	3000      	movi      	r0, 0
    4166:	a400      	st.b      	r0, (r4, 0x0)
    4168:	4201      	lsli      	r0, r2, 1
    416a:	5f80      	addu      	r4, r7, r0
    416c:	8c80      	ld.h      	r4, (r4, 0x0)
    416e:	7513      	sexth      	r4, r4
    4170:	3c20      	cmplti      	r4, 1
    4172:	086f      	bt      	0x4250	// 4250 <TK_Baseline_tracking+0x188>
    4174:	028b      	lrw      	r4, 0x20000696	// 4444 <TK_Baseline_tracking+0x37c>
    4176:	6100      	addu      	r4, r0
    4178:	59a0      	addu      	r5, r1, r0
    417a:	8c80      	ld.h      	r4, (r4, 0x0)
    417c:	8da0      	ld.h      	r5, (r5, 0x0)
    417e:	7555      	zexth      	r5, r5
    4180:	7511      	zexth      	r4, r4
    4182:	6116      	subu      	r4, r5
    4184:	8ba0      	ld.h      	r5, (r3, 0x0)
    4186:	45a2      	lsli      	r5, r5, 2
    4188:	6551      	cmplt      	r4, r5
    418a:	0863      	bt      	0x4250	// 4250 <TK_Baseline_tracking+0x188>
    418c:	028d      	lrw      	r4, 0x2000052c	// 4454 <TK_Baseline_tracking+0x38c>
    418e:	6108      	addu      	r4, r2
    4190:	84a0      	ld.b      	r5, (r4, 0x0)
    4192:	2500      	addi      	r5, 1
    4194:	7554      	zextb      	r5, r5
    4196:	a4a0      	st.b      	r5, (r4, 0x0)
    4198:	02b2      	lrw      	r5, 0x20000088	// 444c <TK_Baseline_tracking+0x384>
    419a:	84c0      	ld.b      	r6, (r4, 0x0)
    419c:	85a9      	ld.b      	r5, (r5, 0x9)
    419e:	6594      	cmphs      	r5, r6
    41a0:	0806      	bt      	0x41ac	// 41ac <TK_Baseline_tracking+0xe4>
    41a2:	02b3      	lrw      	r5, 0x200004a9	// 4450 <TK_Baseline_tracking+0x388>
    41a4:	3601      	movi      	r6, 1
    41a6:	a5c0      	st.b      	r6, (r5, 0x0)
    41a8:	3500      	movi      	r5, 0
    41aa:	a4a0      	st.b      	r5, (r4, 0x0)
    41ac:	5f80      	addu      	r4, r7, r0
    41ae:	8c80      	ld.h      	r4, (r4, 0x0)
    41b0:	7513      	sexth      	r4, r4
    41b2:	3cdf      	btsti      	r4, 31
    41b4:	0c10      	bf      	0x41d4	// 41d4 <TK_Baseline_tracking+0x10c>
    41b6:	02db      	lrw      	r6, 0x20000696	// 4444 <TK_Baseline_tracking+0x37c>
    41b8:	59a0      	addu      	r5, r1, r0
    41ba:	6180      	addu      	r6, r0
    41bc:	8d80      	ld.h      	r4, (r5, 0x0)
    41be:	8ec0      	ld.h      	r6, (r6, 0x0)
    41c0:	7599      	zexth      	r6, r6
    41c2:	7511      	zexth      	r4, r4
    41c4:	611a      	subu      	r4, r6
    41c6:	8bc0      	ld.h      	r6, (r3, 0x0)
    41c8:	6591      	cmplt      	r4, r6
    41ca:	0c05      	bf      	0x41d4	// 41d4 <TK_Baseline_tracking+0x10c>
    41cc:	8d80      	ld.h      	r4, (r5, 0x0)
    41ce:	2c00      	subi      	r4, 1
    41d0:	7511      	zexth      	r4, r4
    41d2:	ad80      	st.h      	r4, (r5, 0x0)
    41d4:	5f80      	addu      	r4, r7, r0
    41d6:	8c80      	ld.h      	r4, (r4, 0x0)
    41d8:	7513      	sexth      	r4, r4
    41da:	3cdf      	btsti      	r4, 31
    41dc:	0c11      	bf      	0x41fe	// 41fe <TK_Baseline_tracking+0x136>
    41de:	03c5      	lrw      	r6, 0x20000696	// 4444 <TK_Baseline_tracking+0x37c>
    41e0:	59a0      	addu      	r5, r1, r0
    41e2:	6180      	addu      	r6, r0
    41e4:	8d80      	ld.h      	r4, (r5, 0x0)
    41e6:	8ec0      	ld.h      	r6, (r6, 0x0)
    41e8:	7599      	zexth      	r6, r6
    41ea:	7511      	zexth      	r4, r4
    41ec:	611a      	subu      	r4, r6
    41ee:	8bc0      	ld.h      	r6, (r3, 0x0)
    41f0:	4ec1      	lsri      	r6, r6, 1
    41f2:	6591      	cmplt      	r4, r6
    41f4:	0805      	bt      	0x41fe	// 41fe <TK_Baseline_tracking+0x136>
    41f6:	8d80      	ld.h      	r4, (r5, 0x0)
    41f8:	2c01      	subi      	r4, 2
    41fa:	7511      	zexth      	r4, r4
    41fc:	ad80      	st.h      	r4, (r5, 0x0)
    41fe:	5fa0      	addu      	r5, r7, r0
    4200:	8d80      	ld.h      	r4, (r5, 0x0)
    4202:	7513      	sexth      	r4, r4
    4204:	3c20      	cmplti      	r4, 1
    4206:	080c      	bt      	0x421e	// 421e <TK_Baseline_tracking+0x156>
    4208:	8da0      	ld.h      	r5, (r5, 0x0)
    420a:	8b80      	ld.h      	r4, (r3, 0x0)
    420c:	7557      	sexth      	r5, r5
    420e:	4c81      	lsri      	r4, r4, 1
    4210:	6515      	cmplt      	r5, r4
    4212:	0c06      	bf      	0x421e	// 421e <TK_Baseline_tracking+0x156>
    4214:	59a0      	addu      	r5, r1, r0
    4216:	8d80      	ld.h      	r4, (r5, 0x0)
    4218:	2400      	addi      	r4, 1
    421a:	7511      	zexth      	r4, r4
    421c:	ad80      	st.h      	r4, (r5, 0x0)
    421e:	5fa0      	addu      	r5, r7, r0
    4220:	8d80      	ld.h      	r4, (r5, 0x0)
    4222:	7513      	sexth      	r4, r4
    4224:	3c20      	cmplti      	r4, 1
    4226:	0810      	bt      	0x4246	// 4246 <TK_Baseline_tracking+0x17e>
    4228:	8dc0      	ld.h      	r6, (r5, 0x0)
    422a:	759b      	sexth      	r6, r6
    422c:	8b80      	ld.h      	r4, (r3, 0x0)
    422e:	6519      	cmplt      	r6, r4
    4230:	0c0b      	bf      	0x4246	// 4246 <TK_Baseline_tracking+0x17e>
    4232:	8da0      	ld.h      	r5, (r5, 0x0)
    4234:	7557      	sexth      	r5, r5
    4236:	4c81      	lsri      	r4, r4, 1
    4238:	6515      	cmplt      	r5, r4
    423a:	0806      	bt      	0x4246	// 4246 <TK_Baseline_tracking+0x17e>
    423c:	6004      	addu      	r0, r1
    423e:	8880      	ld.h      	r4, (r0, 0x0)
    4240:	2401      	addi      	r4, 2
    4242:	7511      	zexth      	r4, r4
    4244:	a880      	st.h      	r4, (r0, 0x0)
    4246:	2200      	addi      	r2, 1
    4248:	3a51      	cmpnei      	r2, 17
    424a:	2301      	addi      	r3, 2
    424c:	0b61      	bt      	0x410e	// 410e <TK_Baseline_tracking+0x46>
    424e:	074f      	br      	0x40ec	// 40ec <TK_Baseline_tracking+0x24>
    4250:	5f80      	addu      	r4, r7, r0
    4252:	8c80      	ld.h      	r4, (r4, 0x0)
    4254:	7513      	sexth      	r4, r4
    4256:	3cdf      	btsti      	r4, 31
    4258:	0faa      	bf      	0x41ac	// 41ac <TK_Baseline_tracking+0xe4>
    425a:	13bb      	lrw      	r5, 0x20000696	// 4444 <TK_Baseline_tracking+0x37c>
    425c:	5980      	addu      	r4, r1, r0
    425e:	6140      	addu      	r5, r0
    4260:	8c80      	ld.h      	r4, (r4, 0x0)
    4262:	8da0      	ld.h      	r5, (r5, 0x0)
    4264:	7555      	zexth      	r5, r5
    4266:	8bc0      	ld.h      	r6, (r3, 0x0)
    4268:	7511      	zexth      	r4, r4
    426a:	6116      	subu      	r4, r5
    426c:	46a1      	lsli      	r5, r6, 1
    426e:	6158      	addu      	r5, r6
    4270:	6551      	cmplt      	r4, r5
    4272:	0b9d      	bt      	0x41ac	// 41ac <TK_Baseline_tracking+0xe4>
    4274:	1397      	lrw      	r4, 0x200004a9	// 4450 <TK_Baseline_tracking+0x388>
    4276:	3501      	movi      	r5, 1
    4278:	a4a0      	st.b      	r5, (r4, 0x0)
    427a:	6c03      	mov      	r0, r0
    427c:	0798      	br      	0x41ac	// 41ac <TK_Baseline_tracking+0xe4>
    427e:	1337      	lrw      	r1, 0x20000560	// 4458 <TK_Baseline_tracking+0x390>
    4280:	6dc7      	mov      	r7, r1
    4282:	b820      	st.w      	r1, (r14, 0x0)
    4284:	3200      	movi      	r2, 0
    4286:	136e      	lrw      	r3, 0x200002c2	// 443c <TK_Baseline_tracking+0x374>
    4288:	1335      	lrw      	r1, 0x2000050a	// 445c <TK_Baseline_tracking+0x394>
    428a:	4201      	lsli      	r0, r2, 1
    428c:	9880      	ld.w      	r4, (r14, 0x0)
    428e:	6100      	addu      	r4, r0
    4290:	8c80      	ld.h      	r4, (r4, 0x0)
    4292:	7513      	sexth      	r4, r4
    4294:	3cdf      	btsti      	r4, 31
    4296:	0c27      	bf      	0x42e4	// 42e4 <TK_Baseline_tracking+0x21c>
    4298:	13b2      	lrw      	r5, 0x20000450	// 4460 <TK_Baseline_tracking+0x398>
    429a:	5980      	addu      	r4, r1, r0
    429c:	6014      	addu      	r0, r5
    429e:	b881      	st.w      	r4, (r14, 0x4)
    42a0:	8c80      	ld.h      	r4, (r4, 0x0)
    42a2:	88c0      	ld.h      	r6, (r0, 0x0)
    42a4:	7511      	zexth      	r4, r4
    42a6:	7599      	zexth      	r6, r6
    42a8:	8ba0      	ld.h      	r5, (r3, 0x0)
    42aa:	611a      	subu      	r4, r6
    42ac:	6551      	cmplt      	r4, r5
    42ae:	081b      	bt      	0x42e4	// 42e4 <TK_Baseline_tracking+0x21c>
    42b0:	9881      	ld.w      	r4, (r14, 0x4)
    42b2:	8c80      	ld.h      	r4, (r4, 0x0)
    42b4:	8800      	ld.h      	r0, (r0, 0x0)
    42b6:	7511      	zexth      	r4, r4
    42b8:	7401      	zexth      	r0, r0
    42ba:	5c01      	subu      	r0, r4, r0
    42bc:	4581      	lsli      	r4, r5, 1
    42be:	6150      	addu      	r5, r4
    42c0:	6541      	cmplt      	r0, r5
    42c2:	0c11      	bf      	0x42e4	// 42e4 <TK_Baseline_tracking+0x21c>
    42c4:	1388      	lrw      	r4, 0x200005a0	// 4464 <TK_Baseline_tracking+0x39c>
    42c6:	6108      	addu      	r4, r2
    42c8:	8400      	ld.b      	r0, (r4, 0x0)
    42ca:	2000      	addi      	r0, 1
    42cc:	7400      	zextb      	r0, r0
    42ce:	a400      	st.b      	r0, (r4, 0x0)
    42d0:	121f      	lrw      	r0, 0x20000088	// 444c <TK_Baseline_tracking+0x384>
    42d2:	84a0      	ld.b      	r5, (r4, 0x0)
    42d4:	8008      	ld.b      	r0, (r0, 0x8)
    42d6:	6540      	cmphs      	r0, r5
    42d8:	0806      	bt      	0x42e4	// 42e4 <TK_Baseline_tracking+0x21c>
    42da:	121e      	lrw      	r0, 0x200004a9	// 4450 <TK_Baseline_tracking+0x388>
    42dc:	3501      	movi      	r5, 1
    42de:	a0a0      	st.b      	r5, (r0, 0x0)
    42e0:	3000      	movi      	r0, 0
    42e2:	a400      	st.b      	r0, (r4, 0x0)
    42e4:	4201      	lsli      	r0, r2, 1
    42e6:	5f80      	addu      	r4, r7, r0
    42e8:	8c80      	ld.h      	r4, (r4, 0x0)
    42ea:	7513      	sexth      	r4, r4
    42ec:	3c20      	cmplti      	r4, 1
    42ee:	086f      	bt      	0x43cc	// 43cc <TK_Baseline_tracking+0x304>
    42f0:	129c      	lrw      	r4, 0x20000450	// 4460 <TK_Baseline_tracking+0x398>
    42f2:	6100      	addu      	r4, r0
    42f4:	59a0      	addu      	r5, r1, r0
    42f6:	8c80      	ld.h      	r4, (r4, 0x0)
    42f8:	8da0      	ld.h      	r5, (r5, 0x0)
    42fa:	7555      	zexth      	r5, r5
    42fc:	7511      	zexth      	r4, r4
    42fe:	6116      	subu      	r4, r5
    4300:	8ba0      	ld.h      	r5, (r3, 0x0)
    4302:	45a2      	lsli      	r5, r5, 2
    4304:	6551      	cmplt      	r4, r5
    4306:	0863      	bt      	0x43cc	// 43cc <TK_Baseline_tracking+0x304>
    4308:	1298      	lrw      	r4, 0x200004aa	// 4468 <TK_Baseline_tracking+0x3a0>
    430a:	6108      	addu      	r4, r2
    430c:	84a0      	ld.b      	r5, (r4, 0x0)
    430e:	2500      	addi      	r5, 1
    4310:	7554      	zextb      	r5, r5
    4312:	a4a0      	st.b      	r5, (r4, 0x0)
    4314:	12ae      	lrw      	r5, 0x20000088	// 444c <TK_Baseline_tracking+0x384>
    4316:	84c0      	ld.b      	r6, (r4, 0x0)
    4318:	85a9      	ld.b      	r5, (r5, 0x9)
    431a:	6594      	cmphs      	r5, r6
    431c:	0806      	bt      	0x4328	// 4328 <TK_Baseline_tracking+0x260>
    431e:	12ad      	lrw      	r5, 0x200004a9	// 4450 <TK_Baseline_tracking+0x388>
    4320:	3601      	movi      	r6, 1
    4322:	a5c0      	st.b      	r6, (r5, 0x0)
    4324:	3500      	movi      	r5, 0
    4326:	a4a0      	st.b      	r5, (r4, 0x0)
    4328:	5f80      	addu      	r4, r7, r0
    432a:	8c80      	ld.h      	r4, (r4, 0x0)
    432c:	7513      	sexth      	r4, r4
    432e:	3cdf      	btsti      	r4, 31
    4330:	0c10      	bf      	0x4350	// 4350 <TK_Baseline_tracking+0x288>
    4332:	12cc      	lrw      	r6, 0x20000450	// 4460 <TK_Baseline_tracking+0x398>
    4334:	59a0      	addu      	r5, r1, r0
    4336:	6180      	addu      	r6, r0
    4338:	8d80      	ld.h      	r4, (r5, 0x0)
    433a:	8ec0      	ld.h      	r6, (r6, 0x0)
    433c:	7599      	zexth      	r6, r6
    433e:	7511      	zexth      	r4, r4
    4340:	611a      	subu      	r4, r6
    4342:	8bc0      	ld.h      	r6, (r3, 0x0)
    4344:	6591      	cmplt      	r4, r6
    4346:	0c05      	bf      	0x4350	// 4350 <TK_Baseline_tracking+0x288>
    4348:	8d80      	ld.h      	r4, (r5, 0x0)
    434a:	2c00      	subi      	r4, 1
    434c:	7511      	zexth      	r4, r4
    434e:	ad80      	st.h      	r4, (r5, 0x0)
    4350:	5f80      	addu      	r4, r7, r0
    4352:	8c80      	ld.h      	r4, (r4, 0x0)
    4354:	7513      	sexth      	r4, r4
    4356:	3cdf      	btsti      	r4, 31
    4358:	0c11      	bf      	0x437a	// 437a <TK_Baseline_tracking+0x2b2>
    435a:	12c2      	lrw      	r6, 0x20000450	// 4460 <TK_Baseline_tracking+0x398>
    435c:	59a0      	addu      	r5, r1, r0
    435e:	6180      	addu      	r6, r0
    4360:	8d80      	ld.h      	r4, (r5, 0x0)
    4362:	8ec0      	ld.h      	r6, (r6, 0x0)
    4364:	7599      	zexth      	r6, r6
    4366:	7511      	zexth      	r4, r4
    4368:	611a      	subu      	r4, r6
    436a:	8bc0      	ld.h      	r6, (r3, 0x0)
    436c:	4ec1      	lsri      	r6, r6, 1
    436e:	6591      	cmplt      	r4, r6
    4370:	0805      	bt      	0x437a	// 437a <TK_Baseline_tracking+0x2b2>
    4372:	8d80      	ld.h      	r4, (r5, 0x0)
    4374:	2c01      	subi      	r4, 2
    4376:	7511      	zexth      	r4, r4
    4378:	ad80      	st.h      	r4, (r5, 0x0)
    437a:	5fa0      	addu      	r5, r7, r0
    437c:	8d80      	ld.h      	r4, (r5, 0x0)
    437e:	7513      	sexth      	r4, r4
    4380:	3c20      	cmplti      	r4, 1
    4382:	080c      	bt      	0x439a	// 439a <TK_Baseline_tracking+0x2d2>
    4384:	8da0      	ld.h      	r5, (r5, 0x0)
    4386:	8b80      	ld.h      	r4, (r3, 0x0)
    4388:	7557      	sexth      	r5, r5
    438a:	4c81      	lsri      	r4, r4, 1
    438c:	6515      	cmplt      	r5, r4
    438e:	0c06      	bf      	0x439a	// 439a <TK_Baseline_tracking+0x2d2>
    4390:	59a0      	addu      	r5, r1, r0
    4392:	8d80      	ld.h      	r4, (r5, 0x0)
    4394:	2400      	addi      	r4, 1
    4396:	7511      	zexth      	r4, r4
    4398:	ad80      	st.h      	r4, (r5, 0x0)
    439a:	5fa0      	addu      	r5, r7, r0
    439c:	8d80      	ld.h      	r4, (r5, 0x0)
    439e:	7513      	sexth      	r4, r4
    43a0:	3c20      	cmplti      	r4, 1
    43a2:	0810      	bt      	0x43c2	// 43c2 <TK_Baseline_tracking+0x2fa>
    43a4:	8dc0      	ld.h      	r6, (r5, 0x0)
    43a6:	759b      	sexth      	r6, r6
    43a8:	8b80      	ld.h      	r4, (r3, 0x0)
    43aa:	6519      	cmplt      	r6, r4
    43ac:	0c0b      	bf      	0x43c2	// 43c2 <TK_Baseline_tracking+0x2fa>
    43ae:	8da0      	ld.h      	r5, (r5, 0x0)
    43b0:	7557      	sexth      	r5, r5
    43b2:	4c81      	lsri      	r4, r4, 1
    43b4:	6515      	cmplt      	r5, r4
    43b6:	0806      	bt      	0x43c2	// 43c2 <TK_Baseline_tracking+0x2fa>
    43b8:	6004      	addu      	r0, r1
    43ba:	8880      	ld.h      	r4, (r0, 0x0)
    43bc:	2401      	addi      	r4, 2
    43be:	7511      	zexth      	r4, r4
    43c0:	a880      	st.h      	r4, (r0, 0x0)
    43c2:	2200      	addi      	r2, 1
    43c4:	3a51      	cmpnei      	r2, 17
    43c6:	2301      	addi      	r3, 2
    43c8:	0b61      	bt      	0x428a	// 428a <TK_Baseline_tracking+0x1c2>
    43ca:	0695      	br      	0x40f4	// 40f4 <TK_Baseline_tracking+0x2c>
    43cc:	5f80      	addu      	r4, r7, r0
    43ce:	8c80      	ld.h      	r4, (r4, 0x0)
    43d0:	7513      	sexth      	r4, r4
    43d2:	3cdf      	btsti      	r4, 31
    43d4:	0faa      	bf      	0x4328	// 4328 <TK_Baseline_tracking+0x260>
    43d6:	11a3      	lrw      	r5, 0x20000450	// 4460 <TK_Baseline_tracking+0x398>
    43d8:	5980      	addu      	r4, r1, r0
    43da:	6140      	addu      	r5, r0
    43dc:	8c80      	ld.h      	r4, (r4, 0x0)
    43de:	8da0      	ld.h      	r5, (r5, 0x0)
    43e0:	7555      	zexth      	r5, r5
    43e2:	8bc0      	ld.h      	r6, (r3, 0x0)
    43e4:	7511      	zexth      	r4, r4
    43e6:	6116      	subu      	r4, r5
    43e8:	46a1      	lsli      	r5, r6, 1
    43ea:	6158      	addu      	r5, r6
    43ec:	6551      	cmplt      	r4, r5
    43ee:	0b9d      	bt      	0x4328	// 4328 <TK_Baseline_tracking+0x260>
    43f0:	1098      	lrw      	r4, 0x200004a9	// 4450 <TK_Baseline_tracking+0x388>
    43f2:	3501      	movi      	r5, 1
    43f4:	a4a0      	st.b      	r5, (r4, 0x0)
    43f6:	6c03      	mov      	r0, r0
    43f8:	0798      	br      	0x4328	// 4328 <TK_Baseline_tracking+0x260>
    43fa:	103d      	lrw      	r1, 0x20000672	// 446c <TK_Baseline_tracking+0x3a4>
    43fc:	6dc7      	mov      	r7, r1
    43fe:	b820      	st.w      	r1, (r14, 0x0)
    4400:	3200      	movi      	r2, 0
    4402:	106f      	lrw      	r3, 0x200002c2	// 443c <TK_Baseline_tracking+0x374>
    4404:	103b      	lrw      	r1, 0x2000060a	// 4470 <TK_Baseline_tracking+0x3a8>
    4406:	4201      	lsli      	r0, r2, 1
    4408:	9880      	ld.w      	r4, (r14, 0x0)
    440a:	6100      	addu      	r4, r0
    440c:	8c80      	ld.h      	r4, (r4, 0x0)
    440e:	7513      	sexth      	r4, r4
    4410:	3cdf      	btsti      	r4, 31
    4412:	0c53      	bf      	0x44b8	// 44b8 <TK_Baseline_tracking+0x3f0>
    4414:	10b8      	lrw      	r5, 0x2000053e	// 4474 <TK_Baseline_tracking+0x3ac>
    4416:	5980      	addu      	r4, r1, r0
    4418:	6014      	addu      	r0, r5
    441a:	b881      	st.w      	r4, (r14, 0x4)
    441c:	8c80      	ld.h      	r4, (r4, 0x0)
    441e:	88c0      	ld.h      	r6, (r0, 0x0)
    4420:	042c      	br      	0x4478	// 4478 <TK_Baseline_tracking+0x3b0>
    4422:	0000      	bkpt
    4424:	20000502 	.long	0x20000502
    4428:	20000290 	.long	0x20000290
    442c:	2000040c 	.long	0x2000040c
    4430:	200003a8 	.long	0x200003a8
    4434:	2000047c 	.long	0x2000047c
    4438:	20000428 	.long	0x20000428
    443c:	200002c2 	.long	0x200002c2
    4440:	20000374 	.long	0x20000374
    4444:	20000696 	.long	0x20000696
    4448:	200005b8 	.long	0x200005b8
    444c:	20000088 	.long	0x20000088
    4450:	200004a9 	.long	0x200004a9
    4454:	2000052c 	.long	0x2000052c
    4458:	20000560 	.long	0x20000560
    445c:	2000050a 	.long	0x2000050a
    4460:	20000450 	.long	0x20000450
    4464:	200005a0 	.long	0x200005a0
    4468:	200004aa 	.long	0x200004aa
    446c:	20000672 	.long	0x20000672
    4470:	2000060a 	.long	0x2000060a
    4474:	2000053e 	.long	0x2000053e
    4478:	7511      	zexth      	r4, r4
    447a:	7599      	zexth      	r6, r6
    447c:	8ba0      	ld.h      	r5, (r3, 0x0)
    447e:	611a      	subu      	r4, r6
    4480:	6551      	cmplt      	r4, r5
    4482:	081b      	bt      	0x44b8	// 44b8 <TK_Baseline_tracking+0x3f0>
    4484:	9881      	ld.w      	r4, (r14, 0x4)
    4486:	8c80      	ld.h      	r4, (r4, 0x0)
    4488:	8800      	ld.h      	r0, (r0, 0x0)
    448a:	7511      	zexth      	r4, r4
    448c:	7401      	zexth      	r0, r0
    448e:	5c01      	subu      	r0, r4, r0
    4490:	4581      	lsli      	r4, r5, 1
    4492:	6150      	addu      	r5, r4
    4494:	6541      	cmplt      	r0, r5
    4496:	0c11      	bf      	0x44b8	// 44b8 <TK_Baseline_tracking+0x3f0>
    4498:	128d      	lrw      	r4, 0x20000498	// 45cc <TK_Baseline_tracking+0x504>
    449a:	6108      	addu      	r4, r2
    449c:	8400      	ld.b      	r0, (r4, 0x0)
    449e:	2000      	addi      	r0, 1
    44a0:	7400      	zextb      	r0, r0
    44a2:	a400      	st.b      	r0, (r4, 0x0)
    44a4:	120b      	lrw      	r0, 0x20000088	// 45d0 <TK_Baseline_tracking+0x508>
    44a6:	84a0      	ld.b      	r5, (r4, 0x0)
    44a8:	8008      	ld.b      	r0, (r0, 0x8)
    44aa:	6540      	cmphs      	r0, r5
    44ac:	0806      	bt      	0x44b8	// 44b8 <TK_Baseline_tracking+0x3f0>
    44ae:	120a      	lrw      	r0, 0x200004a9	// 45d4 <TK_Baseline_tracking+0x50c>
    44b0:	3501      	movi      	r5, 1
    44b2:	a0a0      	st.b      	r5, (r0, 0x0)
    44b4:	3000      	movi      	r0, 0
    44b6:	a400      	st.b      	r0, (r4, 0x0)
    44b8:	4201      	lsli      	r0, r2, 1
    44ba:	5f80      	addu      	r4, r7, r0
    44bc:	8c80      	ld.h      	r4, (r4, 0x0)
    44be:	7513      	sexth      	r4, r4
    44c0:	3c20      	cmplti      	r4, 1
    44c2:	0870      	bt      	0x45a2	// 45a2 <TK_Baseline_tracking+0x4da>
    44c4:	1285      	lrw      	r4, 0x2000053e	// 45d8 <TK_Baseline_tracking+0x510>
    44c6:	6100      	addu      	r4, r0
    44c8:	59a0      	addu      	r5, r1, r0
    44ca:	8c80      	ld.h      	r4, (r4, 0x0)
    44cc:	8da0      	ld.h      	r5, (r5, 0x0)
    44ce:	7555      	zexth      	r5, r5
    44d0:	7511      	zexth      	r4, r4
    44d2:	6116      	subu      	r4, r5
    44d4:	8ba0      	ld.h      	r5, (r3, 0x0)
    44d6:	45a2      	lsli      	r5, r5, 2
    44d8:	6551      	cmplt      	r4, r5
    44da:	0864      	bt      	0x45a2	// 45a2 <TK_Baseline_tracking+0x4da>
    44dc:	1280      	lrw      	r4, 0x20000396	// 45dc <TK_Baseline_tracking+0x514>
    44de:	6108      	addu      	r4, r2
    44e0:	84a0      	ld.b      	r5, (r4, 0x0)
    44e2:	2500      	addi      	r5, 1
    44e4:	7554      	zextb      	r5, r5
    44e6:	a4a0      	st.b      	r5, (r4, 0x0)
    44e8:	11ba      	lrw      	r5, 0x20000088	// 45d0 <TK_Baseline_tracking+0x508>
    44ea:	84c0      	ld.b      	r6, (r4, 0x0)
    44ec:	85a9      	ld.b      	r5, (r5, 0x9)
    44ee:	6594      	cmphs      	r5, r6
    44f0:	0806      	bt      	0x44fc	// 44fc <TK_Baseline_tracking+0x434>
    44f2:	11b9      	lrw      	r5, 0x200004a9	// 45d4 <TK_Baseline_tracking+0x50c>
    44f4:	3601      	movi      	r6, 1
    44f6:	a5c0      	st.b      	r6, (r5, 0x0)
    44f8:	3500      	movi      	r5, 0
    44fa:	a4a0      	st.b      	r5, (r4, 0x0)
    44fc:	5f80      	addu      	r4, r7, r0
    44fe:	8c80      	ld.h      	r4, (r4, 0x0)
    4500:	7513      	sexth      	r4, r4
    4502:	3cdf      	btsti      	r4, 31
    4504:	0c10      	bf      	0x4524	// 4524 <TK_Baseline_tracking+0x45c>
    4506:	11d5      	lrw      	r6, 0x2000053e	// 45d8 <TK_Baseline_tracking+0x510>
    4508:	59a0      	addu      	r5, r1, r0
    450a:	6180      	addu      	r6, r0
    450c:	8d80      	ld.h      	r4, (r5, 0x0)
    450e:	8ec0      	ld.h      	r6, (r6, 0x0)
    4510:	7599      	zexth      	r6, r6
    4512:	7511      	zexth      	r4, r4
    4514:	611a      	subu      	r4, r6
    4516:	8bc0      	ld.h      	r6, (r3, 0x0)
    4518:	6591      	cmplt      	r4, r6
    451a:	0c05      	bf      	0x4524	// 4524 <TK_Baseline_tracking+0x45c>
    451c:	8d80      	ld.h      	r4, (r5, 0x0)
    451e:	2c00      	subi      	r4, 1
    4520:	7511      	zexth      	r4, r4
    4522:	ad80      	st.h      	r4, (r5, 0x0)
    4524:	5f80      	addu      	r4, r7, r0
    4526:	8c80      	ld.h      	r4, (r4, 0x0)
    4528:	7513      	sexth      	r4, r4
    452a:	3cdf      	btsti      	r4, 31
    452c:	0c11      	bf      	0x454e	// 454e <TK_Baseline_tracking+0x486>
    452e:	11cb      	lrw      	r6, 0x2000053e	// 45d8 <TK_Baseline_tracking+0x510>
    4530:	59a0      	addu      	r5, r1, r0
    4532:	6180      	addu      	r6, r0
    4534:	8d80      	ld.h      	r4, (r5, 0x0)
    4536:	8ec0      	ld.h      	r6, (r6, 0x0)
    4538:	7599      	zexth      	r6, r6
    453a:	7511      	zexth      	r4, r4
    453c:	611a      	subu      	r4, r6
    453e:	8bc0      	ld.h      	r6, (r3, 0x0)
    4540:	4ec1      	lsri      	r6, r6, 1
    4542:	6591      	cmplt      	r4, r6
    4544:	0805      	bt      	0x454e	// 454e <TK_Baseline_tracking+0x486>
    4546:	8d80      	ld.h      	r4, (r5, 0x0)
    4548:	2c01      	subi      	r4, 2
    454a:	7511      	zexth      	r4, r4
    454c:	ad80      	st.h      	r4, (r5, 0x0)
    454e:	5fa0      	addu      	r5, r7, r0
    4550:	8d80      	ld.h      	r4, (r5, 0x0)
    4552:	7513      	sexth      	r4, r4
    4554:	3c20      	cmplti      	r4, 1
    4556:	080c      	bt      	0x456e	// 456e <TK_Baseline_tracking+0x4a6>
    4558:	8da0      	ld.h      	r5, (r5, 0x0)
    455a:	8b80      	ld.h      	r4, (r3, 0x0)
    455c:	7557      	sexth      	r5, r5
    455e:	4c81      	lsri      	r4, r4, 1
    4560:	6515      	cmplt      	r5, r4
    4562:	0c06      	bf      	0x456e	// 456e <TK_Baseline_tracking+0x4a6>
    4564:	59a0      	addu      	r5, r1, r0
    4566:	8d80      	ld.h      	r4, (r5, 0x0)
    4568:	2400      	addi      	r4, 1
    456a:	7511      	zexth      	r4, r4
    456c:	ad80      	st.h      	r4, (r5, 0x0)
    456e:	5fa0      	addu      	r5, r7, r0
    4570:	8d80      	ld.h      	r4, (r5, 0x0)
    4572:	7513      	sexth      	r4, r4
    4574:	3c20      	cmplti      	r4, 1
    4576:	0810      	bt      	0x4596	// 4596 <TK_Baseline_tracking+0x4ce>
    4578:	8dc0      	ld.h      	r6, (r5, 0x0)
    457a:	759b      	sexth      	r6, r6
    457c:	8b80      	ld.h      	r4, (r3, 0x0)
    457e:	6519      	cmplt      	r6, r4
    4580:	0c0b      	bf      	0x4596	// 4596 <TK_Baseline_tracking+0x4ce>
    4582:	8da0      	ld.h      	r5, (r5, 0x0)
    4584:	7557      	sexth      	r5, r5
    4586:	4c81      	lsri      	r4, r4, 1
    4588:	6515      	cmplt      	r5, r4
    458a:	0806      	bt      	0x4596	// 4596 <TK_Baseline_tracking+0x4ce>
    458c:	6004      	addu      	r0, r1
    458e:	8880      	ld.h      	r4, (r0, 0x0)
    4590:	2401      	addi      	r4, 2
    4592:	7511      	zexth      	r4, r4
    4594:	a880      	st.h      	r4, (r0, 0x0)
    4596:	2200      	addi      	r2, 1
    4598:	3a51      	cmpnei      	r2, 17
    459a:	2301      	addi      	r3, 2
    459c:	0b35      	bt      	0x4406	// 4406 <TK_Baseline_tracking+0x33e>
    459e:	e800fdb0 	br      	0x40fe	// 40fe <TK_Baseline_tracking+0x36>
    45a2:	5f80      	addu      	r4, r7, r0
    45a4:	8c80      	ld.h      	r4, (r4, 0x0)
    45a6:	7513      	sexth      	r4, r4
    45a8:	3cdf      	btsti      	r4, 31
    45aa:	0fa9      	bf      	0x44fc	// 44fc <TK_Baseline_tracking+0x434>
    45ac:	10ab      	lrw      	r5, 0x2000053e	// 45d8 <TK_Baseline_tracking+0x510>
    45ae:	5980      	addu      	r4, r1, r0
    45b0:	6140      	addu      	r5, r0
    45b2:	8c80      	ld.h      	r4, (r4, 0x0)
    45b4:	8da0      	ld.h      	r5, (r5, 0x0)
    45b6:	7555      	zexth      	r5, r5
    45b8:	8bc0      	ld.h      	r6, (r3, 0x0)
    45ba:	7511      	zexth      	r4, r4
    45bc:	6116      	subu      	r4, r5
    45be:	46a1      	lsli      	r5, r6, 1
    45c0:	6158      	addu      	r5, r6
    45c2:	6551      	cmplt      	r4, r5
    45c4:	0b9c      	bt      	0x44fc	// 44fc <TK_Baseline_tracking+0x434>
    45c6:	1084      	lrw      	r4, 0x200004a9	// 45d4 <TK_Baseline_tracking+0x50c>
    45c8:	3501      	movi      	r5, 1
    45ca:	0798      	br      	0x44fa	// 44fa <TK_Baseline_tracking+0x432>
    45cc:	20000498 	.long	0x20000498
    45d0:	20000088 	.long	0x20000088
    45d4:	200004a9 	.long	0x200004a9
    45d8:	2000053e 	.long	0x2000053e
    45dc:	20000396 	.long	0x20000396

Disassembly of section .text.TK_result_prog:

000045e0 <TK_result_prog>:
    45e0:	14d4      	push      	r4-r7, r15
    45e2:	1421      	subi      	r14, r14, 4
    45e4:	121a      	lrw      	r0, 0x2000040c	// 474c <TK_result_prog+0x16c>
    45e6:	12bb      	lrw      	r5, 0x200003a8	// 4750 <TK_result_prog+0x170>
    45e8:	127b      	lrw      	r3, 0x2000047c	// 4754 <TK_result_prog+0x174>
    45ea:	123b      	lrw      	r1, 0x2000047c	// 4754 <TK_result_prog+0x174>
    45ec:	129b      	lrw      	r4, 0x20000504	// 4758 <TK_result_prog+0x178>
    45ee:	90c0      	ld.w      	r6, (r0, 0x0)
    45f0:	9540      	ld.w      	r2, (r5, 0x0)
    45f2:	6d88      	or      	r6, r2
    45f4:	b860      	st.w      	r3, (r14, 0x0)
    45f6:	9360      	ld.w      	r3, (r3, 0x0)
    45f8:	6d8c      	or      	r6, r3
    45fa:	3e40      	cmpnei      	r6, 0
    45fc:	6c83      	mov      	r2, r0
    45fe:	6cd7      	mov      	r3, r5
    4600:	0c8f      	bf      	0x471e	// 471e <TK_result_prog+0x13e>
    4602:	12d7      	lrw      	r6, 0x20000256	// 475c <TK_result_prog+0x17c>
    4604:	86e0      	ld.b      	r7, (r6, 0x0)
    4606:	3f41      	cmpnei      	r7, 1
    4608:	080e      	bt      	0x4624	// 4624 <TK_result_prog+0x44>
    460a:	9040      	ld.w      	r2, (r0, 0x0)
    460c:	9560      	ld.w      	r3, (r5, 0x0)
    460e:	64ca      	cmpne      	r2, r3
    4610:	0807      	bt      	0x461e	// 461e <TK_result_prog+0x3e>
    4612:	9540      	ld.w      	r2, (r5, 0x0)
    4614:	9160      	ld.w      	r3, (r1, 0x0)
    4616:	64ca      	cmpne      	r2, r3
    4618:	0803      	bt      	0x461e	// 461e <TK_result_prog+0x3e>
    461a:	9060      	ld.w      	r3, (r0, 0x0)
    461c:	0402      	br      	0x4620	// 4620 <TK_result_prog+0x40>
    461e:	3300      	movi      	r3, 0
    4620:	b460      	st.w      	r3, (r4, 0x0)
    4622:	0420      	br      	0x4662	// 4662 <TK_result_prog+0x82>
    4624:	86c0      	ld.b      	r6, (r6, 0x0)
    4626:	3e40      	cmpnei      	r6, 0
    4628:	081d      	bt      	0x4662	// 4662 <TK_result_prog+0x82>
    462a:	90c0      	ld.w      	r6, (r0, 0x0)
    462c:	6ddb      	mov      	r7, r6
    462e:	95c0      	ld.w      	r6, (r5, 0x0)
    4630:	659e      	cmpne      	r7, r6
    4632:	0806      	bt      	0x463e	// 463e <TK_result_prog+0x5e>
    4634:	95c0      	ld.w      	r6, (r5, 0x0)
    4636:	12a8      	lrw      	r5, 0x2000047c	// 4754 <TK_result_prog+0x174>
    4638:	95a0      	ld.w      	r5, (r5, 0x0)
    463a:	655a      	cmpne      	r6, r5
    463c:	0fef      	bf      	0x461a	// 461a <TK_result_prog+0x3a>
    463e:	9300      	ld.w      	r0, (r3, 0x0)
    4640:	3840      	cmpnei      	r0, 0
    4642:	0c2a      	bf      	0x4696	// 4696 <TK_result_prog+0xb6>
    4644:	9100      	ld.w      	r0, (r1, 0x0)
    4646:	3840      	cmpnei      	r0, 0
    4648:	0c27      	bf      	0x4696	// 4696 <TK_result_prog+0xb6>
    464a:	93a0      	ld.w      	r5, (r3, 0x0)
    464c:	9100      	ld.w      	r0, (r1, 0x0)
    464e:	6416      	cmpne      	r5, r0
    4650:	0823      	bt      	0x4696	// 4696 <TK_result_prog+0xb6>
    4652:	9360      	ld.w      	r3, (r3, 0x0)
    4654:	b460      	st.w      	r3, (r4, 0x0)
    4656:	9220      	ld.w      	r1, (r2, 0x0)
    4658:	9460      	ld.w      	r3, (r4, 0x0)
    465a:	64c6      	cmpne      	r1, r3
    465c:	0c03      	bf      	0x4662	// 4662 <TK_result_prog+0x82>
    465e:	3300      	movi      	r3, 0
    4660:	b260      	st.w      	r3, (r2, 0x0)
    4662:	9460      	ld.w      	r3, (r4, 0x0)
    4664:	3b40      	cmpnei      	r3, 0
    4666:	115f      	lrw      	r2, 0x200005f4	// 4760 <TK_result_prog+0x180>
    4668:	0c6a      	bf      	0x473c	// 473c <TK_result_prog+0x15c>
    466a:	9420      	ld.w      	r1, (r4, 0x0)
    466c:	9260      	ld.w      	r3, (r2, 0x0)
    466e:	64c6      	cmpne      	r1, r3
    4670:	0c06      	bf      	0x467c	// 467c <TK_result_prog+0x9c>
    4672:	9460      	ld.w      	r3, (r4, 0x0)
    4674:	b260      	st.w      	r3, (r2, 0x0)
    4676:	3200      	movi      	r2, 0
    4678:	117b      	lrw      	r3, 0x20000426	// 4764 <TK_result_prog+0x184>
    467a:	a340      	st.b      	r2, (r3, 0x0)
    467c:	e3fff812 	bsr      	0x36a0	// 36a0 <get_key_number>
    4680:	117a      	lrw      	r3, 0x20000298	// 4768 <TK_result_prog+0x188>
    4682:	8360      	ld.b      	r3, (r3, 0x0)
    4684:	640c      	cmphs      	r3, r0
    4686:	0806      	bt      	0x4692	// 4692 <TK_result_prog+0xb2>
    4688:	3300      	movi      	r3, 0
    468a:	b460      	st.w      	r3, (r4, 0x0)
    468c:	3201      	movi      	r2, 1
    468e:	1176      	lrw      	r3, 0x20000426	// 4764 <TK_result_prog+0x184>
    4690:	a340      	st.b      	r2, (r3, 0x0)
    4692:	1401      	addi      	r14, r14, 4
    4694:	1494      	pop      	r4-r7, r15
    4696:	9200      	ld.w      	r0, (r2, 0x0)
    4698:	3840      	cmpnei      	r0, 0
    469a:	0c11      	bf      	0x46bc	// 46bc <TK_result_prog+0xdc>
    469c:	9300      	ld.w      	r0, (r3, 0x0)
    469e:	3840      	cmpnei      	r0, 0
    46a0:	0c0e      	bf      	0x46bc	// 46bc <TK_result_prog+0xdc>
    46a2:	92a0      	ld.w      	r5, (r2, 0x0)
    46a4:	9300      	ld.w      	r0, (r3, 0x0)
    46a6:	6416      	cmpne      	r5, r0
    46a8:	080a      	bt      	0x46bc	// 46bc <TK_result_prog+0xdc>
    46aa:	9260      	ld.w      	r3, (r2, 0x0)
    46ac:	b460      	st.w      	r3, (r4, 0x0)
    46ae:	9140      	ld.w      	r2, (r1, 0x0)
    46b0:	9460      	ld.w      	r3, (r4, 0x0)
    46b2:	64ca      	cmpne      	r2, r3
    46b4:	0fd7      	bf      	0x4662	// 4662 <TK_result_prog+0x82>
    46b6:	3300      	movi      	r3, 0
    46b8:	b160      	st.w      	r3, (r1, 0x0)
    46ba:	07d4      	br      	0x4662	// 4662 <TK_result_prog+0x82>
    46bc:	9200      	ld.w      	r0, (r2, 0x0)
    46be:	3840      	cmpnei      	r0, 0
    46c0:	0c11      	bf      	0x46e2	// 46e2 <TK_result_prog+0x102>
    46c2:	9100      	ld.w      	r0, (r1, 0x0)
    46c4:	3840      	cmpnei      	r0, 0
    46c6:	0c0e      	bf      	0x46e2	// 46e2 <TK_result_prog+0x102>
    46c8:	92a0      	ld.w      	r5, (r2, 0x0)
    46ca:	9100      	ld.w      	r0, (r1, 0x0)
    46cc:	6416      	cmpne      	r5, r0
    46ce:	080a      	bt      	0x46e2	// 46e2 <TK_result_prog+0x102>
    46d0:	9140      	ld.w      	r2, (r1, 0x0)
    46d2:	b440      	st.w      	r2, (r4, 0x0)
    46d4:	9320      	ld.w      	r1, (r3, 0x0)
    46d6:	9440      	ld.w      	r2, (r4, 0x0)
    46d8:	6486      	cmpne      	r1, r2
    46da:	0fc4      	bf      	0x4662	// 4662 <TK_result_prog+0x82>
    46dc:	3200      	movi      	r2, 0
    46de:	b340      	st.w      	r2, (r3, 0x0)
    46e0:	07c1      	br      	0x4662	// 4662 <TK_result_prog+0x82>
    46e2:	9200      	ld.w      	r0, (r2, 0x0)
    46e4:	3840      	cmpnei      	r0, 0
    46e6:	0c09      	bf      	0x46f8	// 46f8 <TK_result_prog+0x118>
    46e8:	9300      	ld.w      	r0, (r3, 0x0)
    46ea:	3840      	cmpnei      	r0, 0
    46ec:	0806      	bt      	0x46f8	// 46f8 <TK_result_prog+0x118>
    46ee:	9100      	ld.w      	r0, (r1, 0x0)
    46f0:	3840      	cmpnei      	r0, 0
    46f2:	0803      	bt      	0x46f8	// 46f8 <TK_result_prog+0x118>
    46f4:	b400      	st.w      	r0, (r4, 0x0)
    46f6:	07b6      	br      	0x4662	// 4662 <TK_result_prog+0x82>
    46f8:	9300      	ld.w      	r0, (r3, 0x0)
    46fa:	3840      	cmpnei      	r0, 0
    46fc:	0c07      	bf      	0x470a	// 470a <TK_result_prog+0x12a>
    46fe:	9200      	ld.w      	r0, (r2, 0x0)
    4700:	3840      	cmpnei      	r0, 0
    4702:	0804      	bt      	0x470a	// 470a <TK_result_prog+0x12a>
    4704:	9100      	ld.w      	r0, (r1, 0x0)
    4706:	3840      	cmpnei      	r0, 0
    4708:	0ff6      	bf      	0x46f4	// 46f4 <TK_result_prog+0x114>
    470a:	9120      	ld.w      	r1, (r1, 0x0)
    470c:	3940      	cmpnei      	r1, 0
    470e:	0faa      	bf      	0x4662	// 4662 <TK_result_prog+0x82>
    4710:	9240      	ld.w      	r2, (r2, 0x0)
    4712:	3a40      	cmpnei      	r2, 0
    4714:	0ba7      	bt      	0x4662	// 4662 <TK_result_prog+0x82>
    4716:	9360      	ld.w      	r3, (r3, 0x0)
    4718:	3b40      	cmpnei      	r3, 0
    471a:	0ba4      	bt      	0x4662	// 4662 <TK_result_prog+0x82>
    471c:	0782      	br      	0x4620	// 4620 <TK_result_prog+0x40>
    471e:	3200      	movi      	r2, 0
    4720:	1073      	lrw      	r3, 0x200005b2	// 476c <TK_result_prog+0x18c>
    4722:	b4c0      	st.w      	r6, (r4, 0x0)
    4724:	ab40      	st.h      	r2, (r3, 0x0)
    4726:	1073      	lrw      	r3, 0x200003d4	// 4770 <TK_result_prog+0x190>
    4728:	ab40      	st.h      	r2, (r3, 0x0)
    472a:	1073      	lrw      	r3, 0x20000694	// 4774 <TK_result_prog+0x194>
    472c:	ab40      	st.h      	r2, (r3, 0x0)
    472e:	1073      	lrw      	r3, 0x200005b6	// 4778 <TK_result_prog+0x198>
    4730:	ab40      	st.h      	r2, (r3, 0x0)
    4732:	1073      	lrw      	r3, 0x2000044a	// 477c <TK_result_prog+0x19c>
    4734:	ab40      	st.h      	r2, (r3, 0x0)
    4736:	1073      	lrw      	r3, 0x20000508	// 4780 <TK_result_prog+0x1a0>
    4738:	ab40      	st.h      	r2, (r3, 0x0)
    473a:	0794      	br      	0x4662	// 4662 <TK_result_prog+0x82>
    473c:	b260      	st.w      	r3, (r2, 0x0)
    473e:	3100      	movi      	r1, 0
    4740:	1049      	lrw      	r2, 0x20000426	// 4764 <TK_result_prog+0x184>
    4742:	a220      	st.b      	r1, (r2, 0x0)
    4744:	1050      	lrw      	r2, 0x200004fc	// 4784 <TK_result_prog+0x1a4>
    4746:	b260      	st.w      	r3, (r2, 0x0)
    4748:	07a5      	br      	0x4692	// 4692 <TK_result_prog+0xb2>
    474a:	0000      	bkpt
    474c:	2000040c 	.long	0x2000040c
    4750:	200003a8 	.long	0x200003a8
    4754:	2000047c 	.long	0x2000047c
    4758:	20000504 	.long	0x20000504
    475c:	20000256 	.long	0x20000256
    4760:	200005f4 	.long	0x200005f4
    4764:	20000426 	.long	0x20000426
    4768:	20000298 	.long	0x20000298
    476c:	200005b2 	.long	0x200005b2
    4770:	200003d4 	.long	0x200003d4
    4774:	20000694 	.long	0x20000694
    4778:	200005b6 	.long	0x200005b6
    477c:	2000044a 	.long	0x2000044a
    4780:	20000508 	.long	0x20000508
    4784:	200004fc 	.long	0x200004fc

Disassembly of section .text.TKEYIntHandler:

00004788 <TKEYIntHandler>:
    4788:	1460      	nie
    478a:	1462      	ipush
    478c:	14d1      	push      	r4, r15
    478e:	1183      	lrw      	r4, 0x20000068	// 4818 <TKEYIntHandler+0x90>
    4790:	8460      	ld.b      	r3, (r4, 0x0)
    4792:	3b40      	cmpnei      	r3, 0
    4794:	0815      	bt      	0x47be	// 47be <TKEYIntHandler+0x36>
    4796:	3301      	movi      	r3, 1
    4798:	a460      	st.b      	r3, (r4, 0x0)
    479a:	1161      	lrw      	r3, 0x20000414	// 481c <TKEYIntHandler+0x94>
    479c:	8360      	ld.b      	r3, (r3, 0x0)
    479e:	3b41      	cmpnei      	r3, 1
    47a0:	080f      	bt      	0x47be	// 47be <TKEYIntHandler+0x36>
    47a2:	1140      	lrw      	r2, 0x20000609	// 4820 <TKEYIntHandler+0x98>
    47a4:	8260      	ld.b      	r3, (r2, 0x0)
    47a6:	2300      	addi      	r3, 1
    47a8:	74cc      	zextb      	r3, r3
    47aa:	a260      	st.b      	r3, (r2, 0x0)
    47ac:	8260      	ld.b      	r3, (r2, 0x0)
    47ae:	3b43      	cmpnei      	r3, 3
    47b0:	0803      	bt      	0x47b6	// 47b6 <TKEYIntHandler+0x2e>
    47b2:	3300      	movi      	r3, 0
    47b4:	a260      	st.b      	r3, (r2, 0x0)
    47b6:	e3fff70f 	bsr      	0x35d4	// 35d4 <TK_Sampling_prog>
    47ba:	3301      	movi      	r3, 1
    47bc:	a463      	st.b      	r3, (r4, 0x3)
    47be:	107a      	lrw      	r3, 0x20000058	// 4824 <TKEYIntHandler+0x9c>
    47c0:	3101      	movi      	r1, 1
    47c2:	9360      	ld.w      	r3, (r3, 0x0)
    47c4:	934a      	ld.w      	r2, (r3, 0x28)
    47c6:	6884      	and      	r2, r1
    47c8:	3a40      	cmpnei      	r2, 0
    47ca:	0c02      	bf      	0x47ce	// 47ce <TKEYIntHandler+0x46>
    47cc:	b32c      	st.w      	r1, (r3, 0x30)
    47ce:	934a      	ld.w      	r2, (r3, 0x28)
    47d0:	3102      	movi      	r1, 2
    47d2:	6884      	and      	r2, r1
    47d4:	3a40      	cmpnei      	r2, 0
    47d6:	0c02      	bf      	0x47da	// 47da <TKEYIntHandler+0x52>
    47d8:	b32c      	st.w      	r1, (r3, 0x30)
    47da:	934a      	ld.w      	r2, (r3, 0x28)
    47dc:	3104      	movi      	r1, 4
    47de:	6884      	and      	r2, r1
    47e0:	3a40      	cmpnei      	r2, 0
    47e2:	0c02      	bf      	0x47e6	// 47e6 <TKEYIntHandler+0x5e>
    47e4:	b32c      	st.w      	r1, (r3, 0x30)
    47e6:	934a      	ld.w      	r2, (r3, 0x28)
    47e8:	3108      	movi      	r1, 8
    47ea:	6884      	and      	r2, r1
    47ec:	3a40      	cmpnei      	r2, 0
    47ee:	0c02      	bf      	0x47f2	// 47f2 <TKEYIntHandler+0x6a>
    47f0:	b32c      	st.w      	r1, (r3, 0x30)
    47f2:	934a      	ld.w      	r2, (r3, 0x28)
    47f4:	3110      	movi      	r1, 16
    47f6:	6884      	and      	r2, r1
    47f8:	3a40      	cmpnei      	r2, 0
    47fa:	0c02      	bf      	0x47fe	// 47fe <TKEYIntHandler+0x76>
    47fc:	b32c      	st.w      	r1, (r3, 0x30)
    47fe:	934a      	ld.w      	r2, (r3, 0x28)
    4800:	3120      	movi      	r1, 32
    4802:	6884      	and      	r2, r1
    4804:	3a40      	cmpnei      	r2, 0
    4806:	0c02      	bf      	0x480a	// 480a <TKEYIntHandler+0x82>
    4808:	b32c      	st.w      	r1, (r3, 0x30)
    480a:	d9ee2001 	ld.w      	r15, (r14, 0x4)
    480e:	9880      	ld.w      	r4, (r14, 0x0)
    4810:	1402      	addi      	r14, r14, 8
    4812:	1463      	ipop
    4814:	1461      	nir
    4816:	0000      	bkpt
    4818:	20000068 	.long	0x20000068
    481c:	20000414 	.long	0x20000414
    4820:	20000609 	.long	0x20000609
    4824:	20000058 	.long	0x20000058

Disassembly of section .text.CORETHandler:

00004828 <CORETHandler>:
    4828:	1460      	nie
    482a:	1462      	ipush
    482c:	14d3      	push      	r4-r6, r15
    482e:	126e      	lrw      	r3, 0x20000064	// 4964 <CORETHandler+0x13c>
    4830:	3400      	movi      	r4, 0
    4832:	9360      	ld.w      	r3, (r3, 0x0)
    4834:	b386      	st.w      	r4, (r3, 0x18)
    4836:	126d      	lrw      	r3, 0x20000414	// 4968 <CORETHandler+0x140>
    4838:	8360      	ld.b      	r3, (r3, 0x0)
    483a:	3b41      	cmpnei      	r3, 1
    483c:	0844      	bt      	0x48c4	// 48c4 <CORETHandler+0x9c>
    483e:	e3fff745 	bsr      	0x36c8	// 36c8 <TK_Scan_Start>
    4842:	e3fff777 	bsr      	0x3730	// 3730 <TK_Keymap_prog>
    4846:	e3fffbad 	bsr      	0x3fa0	// 3fa0 <TK_overflow_predict>
    484a:	e3fffc3f 	bsr      	0x40c8	// 40c8 <TK_Baseline_tracking>
    484e:	e3fffec9 	bsr      	0x45e0	// 45e0 <TK_result_prog>
    4852:	1267      	lrw      	r3, 0x20000504	// 496c <CORETHandler+0x144>
    4854:	9360      	ld.w      	r3, (r3, 0x0)
    4856:	3b40      	cmpnei      	r3, 0
    4858:	0c12      	bf      	0x487c	// 487c <CORETHandler+0x54>
    485a:	1266      	lrw      	r3, 0x20000260	// 4970 <CORETHandler+0x148>
    485c:	9340      	ld.w      	r2, (r3, 0x0)
    485e:	3a40      	cmpnei      	r2, 0
    4860:	0c0e      	bf      	0x487c	// 487c <CORETHandler+0x54>
    4862:	1265      	lrw      	r3, 0x200004fc	// 4974 <CORETHandler+0x14c>
    4864:	3064      	movi      	r0, 100
    4866:	9320      	ld.w      	r1, (r3, 0x0)
    4868:	2100      	addi      	r1, 1
    486a:	b320      	st.w      	r1, (r3, 0x0)
    486c:	9320      	ld.w      	r1, (r3, 0x0)
    486e:	7c80      	mult      	r2, r0
    4870:	6448      	cmphs      	r2, r1
    4872:	0805      	bt      	0x487c	// 487c <CORETHandler+0x54>
    4874:	1241      	lrw      	r2, 0x200004a9	// 4978 <CORETHandler+0x150>
    4876:	3101      	movi      	r1, 1
    4878:	a220      	st.b      	r1, (r2, 0x0)
    487a:	b380      	st.w      	r4, (r3, 0x0)
    487c:	1260      	lrw      	r3, 0x20000256	// 497c <CORETHandler+0x154>
    487e:	8340      	ld.b      	r2, (r3, 0x0)
    4880:	3a41      	cmpnei      	r2, 1
    4882:	0829      	bt      	0x48d4	// 48d4 <CORETHandler+0xac>
    4884:	113f      	lrw      	r1, 0x2000040c	// 4980 <CORETHandler+0x158>
    4886:	1240      	lrw      	r2, 0x200003a8	// 4984 <CORETHandler+0x15c>
    4888:	9100      	ld.w      	r0, (r1, 0x0)
    488a:	9260      	ld.w      	r3, (r2, 0x0)
    488c:	64c2      	cmpne      	r0, r3
    488e:	117f      	lrw      	r3, 0x2000059c	// 4988 <CORETHandler+0x160>
    4890:	080a      	bt      	0x48a4	// 48a4 <CORETHandler+0x7c>
    4892:	9280      	ld.w      	r4, (r2, 0x0)
    4894:	115e      	lrw      	r2, 0x2000047c	// 498c <CORETHandler+0x164>
    4896:	9200      	ld.w      	r0, (r2, 0x0)
    4898:	6412      	cmpne      	r4, r0
    489a:	0805      	bt      	0x48a4	// 48a4 <CORETHandler+0x7c>
    489c:	9120      	ld.w      	r1, (r1, 0x0)
    489e:	9240      	ld.w      	r2, (r2, 0x0)
    48a0:	6486      	cmpne      	r1, r2
    48a2:	0c0f      	bf      	0x48c0	// 48c0 <CORETHandler+0x98>
    48a4:	9340      	ld.w      	r2, (r3, 0x0)
    48a6:	2200      	addi      	r2, 1
    48a8:	b340      	st.w      	r2, (r3, 0x0)
    48aa:	115a      	lrw      	r2, 0x20000088	// 4990 <CORETHandler+0x168>
    48ac:	8238      	ld.b      	r1, (r2, 0x18)
    48ae:	9340      	ld.w      	r2, (r3, 0x0)
    48b0:	6484      	cmphs      	r1, r2
    48b2:	0809      	bt      	0x48c4	// 48c4 <CORETHandler+0x9c>
    48b4:	3200      	movi      	r2, 0
    48b6:	b340      	st.w      	r2, (r3, 0x0)
    48b8:	1170      	lrw      	r3, 0x200004a9	// 4978 <CORETHandler+0x150>
    48ba:	3201      	movi      	r2, 1
    48bc:	a340      	st.b      	r2, (r3, 0x0)
    48be:	0403      	br      	0x48c4	// 48c4 <CORETHandler+0x9c>
    48c0:	3200      	movi      	r2, 0
    48c2:	b340      	st.w      	r2, (r3, 0x0)
    48c4:	d9ee2003 	ld.w      	r15, (r14, 0xc)
    48c8:	98c2      	ld.w      	r6, (r14, 0x8)
    48ca:	98a1      	ld.w      	r5, (r14, 0x4)
    48cc:	9880      	ld.w      	r4, (r14, 0x0)
    48ce:	1404      	addi      	r14, r14, 16
    48d0:	1463      	ipop
    48d2:	1461      	nir
    48d4:	83a0      	ld.b      	r5, (r3, 0x0)
    48d6:	7554      	zextb      	r5, r5
    48d8:	3d40      	cmpnei      	r5, 0
    48da:	0bf5      	bt      	0x48c4	// 48c4 <CORETHandler+0x9c>
    48dc:	1169      	lrw      	r3, 0x2000040c	// 4980 <CORETHandler+0x158>
    48de:	114a      	lrw      	r2, 0x200003a8	// 4984 <CORETHandler+0x15c>
    48e0:	9300      	ld.w      	r0, (r3, 0x0)
    48e2:	9220      	ld.w      	r1, (r2, 0x0)
    48e4:	6442      	cmpne      	r0, r1
    48e6:	112a      	lrw      	r1, 0x2000047c	// 498c <CORETHandler+0x164>
    48e8:	1108      	lrw      	r0, 0x2000059c	// 4988 <CORETHandler+0x160>
    48ea:	0c36      	bf      	0x4956	// 4956 <CORETHandler+0x12e>
    48ec:	92c0      	ld.w      	r6, (r2, 0x0)
    48ee:	9180      	ld.w      	r4, (r1, 0x0)
    48f0:	651a      	cmpne      	r6, r4
    48f2:	0c32      	bf      	0x4956	// 4956 <CORETHandler+0x12e>
    48f4:	93c0      	ld.w      	r6, (r3, 0x0)
    48f6:	9180      	ld.w      	r4, (r1, 0x0)
    48f8:	651a      	cmpne      	r6, r4
    48fa:	0c2e      	bf      	0x4956	// 4956 <CORETHandler+0x12e>
    48fc:	9080      	ld.w      	r4, (r0, 0x0)
    48fe:	2400      	addi      	r4, 1
    4900:	b080      	st.w      	r4, (r0, 0x0)
    4902:	1184      	lrw      	r4, 0x20000088	// 4990 <CORETHandler+0x168>
    4904:	84d8      	ld.b      	r6, (r4, 0x18)
    4906:	9080      	ld.w      	r4, (r0, 0x0)
    4908:	6518      	cmphs      	r6, r4
    490a:	0805      	bt      	0x4914	// 4914 <CORETHandler+0xec>
    490c:	b0a0      	st.w      	r5, (r0, 0x0)
    490e:	3401      	movi      	r4, 1
    4910:	101a      	lrw      	r0, 0x200004a9	// 4978 <CORETHandler+0x150>
    4912:	a080      	st.b      	r4, (r0, 0x0)
    4914:	9380      	ld.w      	r4, (r3, 0x0)
    4916:	9200      	ld.w      	r0, (r2, 0x0)
    4918:	6412      	cmpne      	r4, r0
    491a:	101f      	lrw      	r0, 0x200005cc	// 4994 <CORETHandler+0x16c>
    491c:	0c04      	bf      	0x4924	// 4924 <CORETHandler+0xfc>
    491e:	9180      	ld.w      	r4, (r1, 0x0)
    4920:	3c40      	cmpnei      	r4, 0
    4922:	0c0f      	bf      	0x4940	// 4940 <CORETHandler+0x118>
    4924:	93a0      	ld.w      	r5, (r3, 0x0)
    4926:	9180      	ld.w      	r4, (r1, 0x0)
    4928:	6516      	cmpne      	r5, r4
    492a:	0c04      	bf      	0x4932	// 4932 <CORETHandler+0x10a>
    492c:	9280      	ld.w      	r4, (r2, 0x0)
    492e:	3c40      	cmpnei      	r4, 0
    4930:	0c08      	bf      	0x4940	// 4940 <CORETHandler+0x118>
    4932:	9120      	ld.w      	r1, (r1, 0x0)
    4934:	9240      	ld.w      	r2, (r2, 0x0)
    4936:	6486      	cmpne      	r1, r2
    4938:	0c12      	bf      	0x495c	// 495c <CORETHandler+0x134>
    493a:	9360      	ld.w      	r3, (r3, 0x0)
    493c:	3b40      	cmpnei      	r3, 0
    493e:	080f      	bt      	0x495c	// 495c <CORETHandler+0x134>
    4940:	9060      	ld.w      	r3, (r0, 0x0)
    4942:	2300      	addi      	r3, 1
    4944:	b060      	st.w      	r3, (r0, 0x0)
    4946:	1073      	lrw      	r3, 0x20000088	// 4990 <CORETHandler+0x168>
    4948:	8358      	ld.b      	r2, (r3, 0x18)
    494a:	9060      	ld.w      	r3, (r0, 0x0)
    494c:	64c8      	cmphs      	r2, r3
    494e:	0bbb      	bt      	0x48c4	// 48c4 <CORETHandler+0x9c>
    4950:	3300      	movi      	r3, 0
    4952:	b060      	st.w      	r3, (r0, 0x0)
    4954:	07b2      	br      	0x48b8	// 48b8 <CORETHandler+0x90>
    4956:	3400      	movi      	r4, 0
    4958:	b080      	st.w      	r4, (r0, 0x0)
    495a:	07dd      	br      	0x4914	// 4914 <CORETHandler+0xec>
    495c:	3300      	movi      	r3, 0
    495e:	b060      	st.w      	r3, (r0, 0x0)
    4960:	07b2      	br      	0x48c4	// 48c4 <CORETHandler+0x9c>
    4962:	0000      	bkpt
    4964:	20000064 	.long	0x20000064
    4968:	20000414 	.long	0x20000414
    496c:	20000504 	.long	0x20000504
    4970:	20000260 	.long	0x20000260
    4974:	200004fc 	.long	0x200004fc
    4978:	200004a9 	.long	0x200004a9
    497c:	20000256 	.long	0x20000256
    4980:	2000040c 	.long	0x2000040c
    4984:	200003a8 	.long	0x200003a8
    4988:	2000059c 	.long	0x2000059c
    498c:	2000047c 	.long	0x2000047c
    4990:	20000088 	.long	0x20000088
    4994:	200005cc 	.long	0x200005cc

Disassembly of section .text.std_clk_calib_source:

00004998 <std_clk_calib_source>:
    4998:	3840      	cmpnei      	r0, 0
    499a:	1069      	lrw      	r3, 0x20000014	// 49bc <std_clk_calib_source+0x24>
    499c:	0807      	bt      	0x49aa	// 49aa <std_clk_calib_source+0x12>
    499e:	9360      	ld.w      	r3, (r3, 0x0)
    49a0:	1048      	lrw      	r2, 0xbe9c0005	// 49c0 <std_clk_calib_source+0x28>
    49a2:	b340      	st.w      	r2, (r3, 0x0)
    49a4:	32d8      	movi      	r2, 216
    49a6:	b345      	st.w      	r2, (r3, 0x14)
    49a8:	0409      	br      	0x49ba	// 49ba <std_clk_calib_source+0x22>
    49aa:	3841      	cmpnei      	r0, 1
    49ac:	0bf9      	bt      	0x499e	// 499e <std_clk_calib_source+0x6>
    49ae:	9340      	ld.w      	r2, (r3, 0x0)
    49b0:	1065      	lrw      	r3, 0xbe9c000d	// 49c4 <std_clk_calib_source+0x2c>
    49b2:	b260      	st.w      	r3, (r2, 0x0)
    49b4:	3383      	movi      	r3, 131
    49b6:	4361      	lsli      	r3, r3, 1
    49b8:	b265      	st.w      	r3, (r2, 0x14)
    49ba:	783c      	jmp      	r15
    49bc:	20000014 	.long	0x20000014
    49c0:	be9c0005 	.long	0xbe9c0005
    49c4:	be9c000d 	.long	0xbe9c000d

Disassembly of section .text.std_clk_calib:

000049c8 <std_clk_calib>:
    49c8:	14d4      	push      	r4-r7, r15
    49ca:	142d      	subi      	r14, r14, 52
    49cc:	3201      	movi      	r2, 1
    49ce:	03cd      	lrw      	r6, 0x2000005c	// 4c14 <std_clk_calib+0x24c>
    49d0:	6cc3      	mov      	r3, r0
    49d2:	dc4e000a 	st.b      	r2, (r14, 0xa)
    49d6:	9640      	ld.w      	r2, (r6, 0x0)
    49d8:	9247      	ld.w      	r2, (r2, 0x1c)
    49da:	7488      	zextb      	r2, r2
    49dc:	dc4e0009 	st.b      	r2, (r14, 0x9)
    49e0:	d84e0009 	ld.b      	r2, (r14, 0x9)
    49e4:	3a40      	cmpnei      	r2, 0
    49e6:	0c08      	bf      	0x49f6	// 49f6 <std_clk_calib+0x2e>
    49e8:	d84e0009 	ld.b      	r2, (r14, 0x9)
    49ec:	3a42      	cmpnei      	r2, 2
    49ee:	0c04      	bf      	0x49f6	// 49f6 <std_clk_calib+0x2e>
    49f0:	3000      	movi      	r0, 0
    49f2:	140d      	addi      	r14, r14, 52
    49f4:	1494      	pop      	r4-r7, r15
    49f6:	0396      	lrw      	r4, 0x2000000c	// 4c18 <std_clk_calib+0x250>
    49f8:	3209      	movi      	r2, 9
    49fa:	9400      	ld.w      	r0, (r4, 0x0)
    49fc:	3b40      	cmpnei      	r3, 0
    49fe:	b041      	st.w      	r2, (r0, 0x4)
    4a00:	0858      	bt      	0x4ab0	// 4ab0 <std_clk_calib+0xe8>
    4a02:	3307      	movi      	r3, 7
    4a04:	dc6e000b 	st.b      	r3, (r14, 0xb)
    4a08:	037a      	lrw      	r3, 0x2dc6c00	// 4c1c <std_clk_calib+0x254>
    4a0a:	b863      	st.w      	r3, (r14, 0xc)
    4a0c:	3380      	movi      	r3, 128
    4a0e:	4362      	lsli      	r3, r3, 2
    4a10:	b867      	st.w      	r3, (r14, 0x1c)
    4a12:	d86e000b 	ld.b      	r3, (r14, 0xb)
    4a16:	74cc      	zextb      	r3, r3
    4a18:	b062      	st.w      	r3, (r0, 0x8)
    4a1a:	037d      	lrw      	r3, 0xffff	// 4c20 <std_clk_calib+0x258>
    4a1c:	b063      	st.w      	r3, (r0, 0xc)
    4a1e:	3201      	movi      	r2, 1
    4a20:	3101      	movi      	r1, 1
    4a22:	03be      	lrw      	r5, 0x20000014	// 4c24 <std_clk_calib+0x25c>
    4a24:	e3ffeb49 	bsr      	0x20b6	// 20b6 <BT_ConfigInterrupt_CMD>
    4a28:	95e0      	ld.w      	r7, (r5, 0x0)
    4a2a:	3300      	movi      	r3, 0
    4a2c:	135f      	lrw      	r2, 0x30010	// 4c28 <std_clk_calib+0x260>
    4a2e:	b762      	st.w      	r3, (r7, 0x8)
    4a30:	b743      	st.w      	r2, (r7, 0xc)
    4a32:	974f      	ld.w      	r2, (r7, 0x3c)
    4a34:	3aa2      	bseti      	r2, 2
    4a36:	b74f      	st.w      	r2, (r7, 0x3c)
    4a38:	9803      	ld.w      	r0, (r14, 0xc)
    4a3a:	d82e000b 	ld.b      	r1, (r14, 0xb)
    4a3e:	327d      	movi      	r2, 125
    4a40:	2100      	addi      	r1, 1
    4a42:	7c48      	mult      	r1, r2
    4a44:	b861      	st.w      	r3, (r14, 0x4)
    4a46:	e3fff333 	bsr      	0x30ac	// 30ac <__udivsi3>
    4a4a:	b804      	st.w      	r0, (r14, 0x10)
    4a4c:	32fa      	movi      	r2, 250
    4a4e:	9824      	ld.w      	r1, (r14, 0x10)
    4a50:	4242      	lsli      	r2, r2, 2
    4a52:	6448      	cmphs      	r2, r1
    4a54:	0bce      	bt      	0x49f0	// 49f0 <std_clk_calib+0x28>
    4a56:	9844      	ld.w      	r2, (r14, 0x10)
    4a58:	3178      	movi      	r1, 120
    4a5a:	9804      	ld.w      	r0, (r14, 0x10)
    4a5c:	b840      	st.w      	r2, (r14, 0x0)
    4a5e:	e3fff327 	bsr      	0x30ac	// 30ac <__udivsi3>
    4a62:	9840      	ld.w      	r2, (r14, 0x0)
    4a64:	6082      	subu      	r2, r0
    4a66:	b845      	st.w      	r2, (r14, 0x14)
    4a68:	9804      	ld.w      	r0, (r14, 0x10)
    4a6a:	3178      	movi      	r1, 120
    4a6c:	9844      	ld.w      	r2, (r14, 0x10)
    4a6e:	b840      	st.w      	r2, (r14, 0x0)
    4a70:	e3fff31e 	bsr      	0x30ac	// 30ac <__udivsi3>
    4a74:	9840      	ld.w      	r2, (r14, 0x0)
    4a76:	6008      	addu      	r0, r2
    4a78:	b806      	st.w      	r0, (r14, 0x18)
    4a7a:	c0807020 	psrclr      	ie
    4a7e:	9640      	ld.w      	r2, (r6, 0x0)
    4a80:	9254      	ld.w      	r2, (r2, 0x50)
    4a82:	b848      	st.w      	r2, (r14, 0x20)
    4a84:	9861      	ld.w      	r3, (r14, 0x4)
    4a86:	9440      	ld.w      	r2, (r4, 0x0)
    4a88:	b260      	st.w      	r3, (r2, 0x0)
    4a8a:	b761      	st.w      	r3, (r7, 0x4)
    4a8c:	d86e000a 	ld.b      	r3, (r14, 0xa)
    4a90:	3b40      	cmpnei      	r3, 0
    4a92:	0843      	bt      	0x4b18	// 4b18 <std_clk_calib+0x150>
    4a94:	9540      	ld.w      	r2, (r5, 0x0)
    4a96:	9261      	ld.w      	r3, (r2, 0x4)
    4a98:	3bac      	bseti      	r3, 12
    4a9a:	3bae      	bseti      	r3, 14
    4a9c:	b261      	st.w      	r3, (r2, 0x4)
    4a9e:	9440      	ld.w      	r2, (r4, 0x0)
    4aa0:	9260      	ld.w      	r3, (r2, 0x0)
    4aa2:	3bac      	bseti      	r3, 12
    4aa4:	3bae      	bseti      	r3, 14
    4aa6:	b260      	st.w      	r3, (r2, 0x0)
    4aa8:	c1807420 	psrset      	ee, ie
    4aac:	3001      	movi      	r0, 1
    4aae:	07a2      	br      	0x49f2	// 49f2 <std_clk_calib+0x2a>
    4ab0:	3b41      	cmpnei      	r3, 1
    4ab2:	0806      	bt      	0x4abe	// 4abe <std_clk_calib+0xf6>
    4ab4:	3303      	movi      	r3, 3
    4ab6:	dc6e000b 	st.b      	r3, (r14, 0xb)
    4aba:	127d      	lrw      	r3, 0x16e3600	// 4c2c <std_clk_calib+0x264>
    4abc:	07a7      	br      	0x4a0a	// 4a0a <std_clk_calib+0x42>
    4abe:	3b42      	cmpnei      	r3, 2
    4ac0:	0806      	bt      	0x4acc	// 4acc <std_clk_calib+0x104>
    4ac2:	3301      	movi      	r3, 1
    4ac4:	dc6e000b 	st.b      	r3, (r14, 0xb)
    4ac8:	127a      	lrw      	r3, 0xb71b00	// 4c30 <std_clk_calib+0x268>
    4aca:	07a0      	br      	0x4a0a	// 4a0a <std_clk_calib+0x42>
    4acc:	3b43      	cmpnei      	r3, 3
    4ace:	0806      	bt      	0x4ada	// 4ada <std_clk_calib+0x112>
    4ad0:	3300      	movi      	r3, 0
    4ad2:	dc6e000b 	st.b      	r3, (r14, 0xb)
    4ad6:	1278      	lrw      	r3, 0x5b8d80	// 4c34 <std_clk_calib+0x26c>
    4ad8:	0799      	br      	0x4a0a	// 4a0a <std_clk_calib+0x42>
    4ada:	3b44      	cmpnei      	r3, 4
    4adc:	0809      	bt      	0x4aee	// 4aee <std_clk_calib+0x126>
    4ade:	3300      	movi      	r3, 0
    4ae0:	dc6e000b 	st.b      	r3, (r14, 0xb)
    4ae4:	1275      	lrw      	r3, 0x54c720	// 4c38 <std_clk_calib+0x270>
    4ae6:	b863      	st.w      	r3, (r14, 0xc)
    4ae8:	3380      	movi      	r3, 128
    4aea:	4369      	lsli      	r3, r3, 9
    4aec:	0792      	br      	0x4a10	// 4a10 <std_clk_calib+0x48>
    4aee:	3b45      	cmpnei      	r3, 5
    4af0:	0806      	bt      	0x4afc	// 4afc <std_clk_calib+0x134>
    4af2:	3300      	movi      	r3, 0
    4af4:	dc6e000b 	st.b      	r3, (r14, 0xb)
    4af8:	1271      	lrw      	r3, 0x3ffed0	// 4c3c <std_clk_calib+0x274>
    4afa:	07f6      	br      	0x4ae6	// 4ae6 <std_clk_calib+0x11e>
    4afc:	3b46      	cmpnei      	r3, 6
    4afe:	0806      	bt      	0x4b0a	// 4b0a <std_clk_calib+0x142>
    4b00:	3300      	movi      	r3, 0
    4b02:	dc6e000b 	st.b      	r3, (r14, 0xb)
    4b06:	126f      	lrw      	r3, 0x1fff68	// 4c40 <std_clk_calib+0x278>
    4b08:	07ef      	br      	0x4ae6	// 4ae6 <std_clk_calib+0x11e>
    4b0a:	3b47      	cmpnei      	r3, 7
    4b0c:	0b83      	bt      	0x4a12	// 4a12 <std_clk_calib+0x4a>
    4b0e:	3300      	movi      	r3, 0
    4b10:	dc6e000b 	st.b      	r3, (r14, 0xb)
    4b14:	126c      	lrw      	r3, 0x1ffb8	// 4c44 <std_clk_calib+0x27c>
    4b16:	07e8      	br      	0x4ae6	// 4ae6 <std_clk_calib+0x11e>
    4b18:	9560      	ld.w      	r3, (r5, 0x0)
    4b1a:	3101      	movi      	r1, 1
    4b1c:	9440      	ld.w      	r2, (r4, 0x0)
    4b1e:	b321      	st.w      	r1, (r3, 0x4)
    4b20:	b220      	st.w      	r1, (r2, 0x0)
    4b22:	3100      	movi      	r1, 0
    4b24:	b327      	st.w      	r1, (r3, 0x1c)
    4b26:	3004      	movi      	r0, 4
    4b28:	b225      	st.w      	r1, (r2, 0x14)
    4b2a:	932e      	ld.w      	r1, (r3, 0x38)
    4b2c:	6840      	and      	r1, r0
    4b2e:	3940      	cmpnei      	r1, 0
    4b30:	0ffd      	bf      	0x4b2a	// 4b2a <std_clk_calib+0x162>
    4b32:	9225      	ld.w      	r1, (r2, 0x14)
    4b34:	b82a      	st.w      	r1, (r14, 0x28)
    4b36:	3100      	movi      	r1, 0
    4b38:	b310      	st.w      	r0, (r3, 0x40)
    4b3a:	b327      	st.w      	r1, (r3, 0x1c)
    4b3c:	3004      	movi      	r0, 4
    4b3e:	b225      	st.w      	r1, (r2, 0x14)
    4b40:	932e      	ld.w      	r1, (r3, 0x38)
    4b42:	6840      	and      	r1, r0
    4b44:	3940      	cmpnei      	r1, 0
    4b46:	0ffd      	bf      	0x4b40	// 4b40 <std_clk_calib+0x178>
    4b48:	9225      	ld.w      	r1, (r2, 0x14)
    4b4a:	b82b      	st.w      	r1, (r14, 0x2c)
    4b4c:	3100      	movi      	r1, 0
    4b4e:	b310      	st.w      	r0, (r3, 0x40)
    4b50:	b327      	st.w      	r1, (r3, 0x1c)
    4b52:	3004      	movi      	r0, 4
    4b54:	b225      	st.w      	r1, (r2, 0x14)
    4b56:	932e      	ld.w      	r1, (r3, 0x38)
    4b58:	6840      	and      	r1, r0
    4b5a:	3940      	cmpnei      	r1, 0
    4b5c:	0ffd      	bf      	0x4b56	// 4b56 <std_clk_calib+0x18e>
    4b5e:	9225      	ld.w      	r1, (r2, 0x14)
    4b60:	b82c      	st.w      	r1, (r14, 0x30)
    4b62:	b310      	st.w      	r0, (r3, 0x40)
    4b64:	982b      	ld.w      	r1, (r14, 0x2c)
    4b66:	980c      	ld.w      	r0, (r14, 0x30)
    4b68:	6040      	addu      	r1, r0
    4b6a:	b829      	st.w      	r1, (r14, 0x24)
    4b6c:	9829      	ld.w      	r1, (r14, 0x24)
    4b6e:	4921      	lsri      	r1, r1, 1
    4b70:	b829      	st.w      	r1, (r14, 0x24)
    4b72:	3100      	movi      	r1, 0
    4b74:	b321      	st.w      	r1, (r3, 0x4)
    4b76:	b220      	st.w      	r1, (r2, 0x0)
    4b78:	b327      	st.w      	r1, (r3, 0x1c)
    4b7a:	b225      	st.w      	r1, (r2, 0x14)
    4b7c:	d86e0009 	ld.b      	r3, (r14, 0x9)
    4b80:	3b42      	cmpnei      	r3, 2
    4b82:	9849      	ld.w      	r2, (r14, 0x24)
    4b84:	082c      	bt      	0x4bdc	// 4bdc <std_clk_calib+0x214>
    4b86:	1171      	lrw      	r3, 0x7ff	// 4c48 <std_clk_calib+0x280>
    4b88:	648c      	cmphs      	r3, r2
    4b8a:	0c03      	bf      	0x4b90	// 4b90 <std_clk_calib+0x1c8>
    4b8c:	3300      	movi      	r3, 0
    4b8e:	040f      	br      	0x4bac	// 4bac <std_clk_calib+0x1e4>
    4b90:	9849      	ld.w      	r2, (r14, 0x24)
    4b92:	9866      	ld.w      	r3, (r14, 0x18)
    4b94:	648c      	cmphs      	r3, r2
    4b96:	080e      	bt      	0x4bb2	// 4bb2 <std_clk_calib+0x1ea>
    4b98:	9868      	ld.w      	r3, (r14, 0x20)
    4b9a:	9847      	ld.w      	r2, (r14, 0x1c)
    4b9c:	60ca      	subu      	r3, r2
    4b9e:	b868      	st.w      	r3, (r14, 0x20)
    4ba0:	32fe      	movi      	r2, 254
    4ba2:	9868      	ld.w      	r3, (r14, 0x20)
    4ba4:	4248      	lsli      	r2, r2, 8
    4ba6:	68c8      	and      	r3, r2
    4ba8:	3b40      	cmpnei      	r3, 0
    4baa:	0812      	bt      	0x4bce	// 4bce <std_clk_calib+0x206>
    4bac:	dc6e000a 	st.b      	r3, (r14, 0xa)
    4bb0:	0720      	br      	0x49f0	// 49f0 <std_clk_calib+0x28>
    4bb2:	9849      	ld.w      	r2, (r14, 0x24)
    4bb4:	9865      	ld.w      	r3, (r14, 0x14)
    4bb6:	64c8      	cmphs      	r2, r3
    4bb8:	0829      	bt      	0x4c0a	// 4c0a <std_clk_calib+0x242>
    4bba:	9868      	ld.w      	r3, (r14, 0x20)
    4bbc:	9847      	ld.w      	r2, (r14, 0x1c)
    4bbe:	60c8      	addu      	r3, r2
    4bc0:	b868      	st.w      	r3, (r14, 0x20)
    4bc2:	33fe      	movi      	r3, 254
    4bc4:	9848      	ld.w      	r2, (r14, 0x20)
    4bc6:	4368      	lsli      	r3, r3, 8
    4bc8:	688c      	and      	r2, r3
    4bca:	64ca      	cmpne      	r2, r3
    4bcc:	0fe0      	bf      	0x4b8c	// 4b8c <std_clk_calib+0x1c4>
    4bce:	9660      	ld.w      	r3, (r6, 0x0)
    4bd0:	9848      	ld.w      	r2, (r14, 0x20)
    4bd2:	b354      	st.w      	r2, (r3, 0x50)
    4bd4:	3001      	movi      	r0, 1
    4bd6:	e3ffed65 	bsr      	0x26a0	// 26a0 <delay_nms>
    4bda:	0759      	br      	0x4a8c	// 4a8c <std_clk_calib+0xc4>
    4bdc:	9866      	ld.w      	r3, (r14, 0x18)
    4bde:	648c      	cmphs      	r3, r2
    4be0:	0809      	bt      	0x4bf2	// 4bf2 <std_clk_calib+0x22a>
    4be2:	9868      	ld.w      	r3, (r14, 0x20)
    4be4:	9847      	ld.w      	r2, (r14, 0x1c)
    4be6:	60ca      	subu      	r3, r2
    4be8:	b868      	st.w      	r3, (r14, 0x20)
    4bea:	32ff      	movi      	r2, 255
    4bec:	9868      	ld.w      	r3, (r14, 0x20)
    4bee:	4250      	lsli      	r2, r2, 16
    4bf0:	07db      	br      	0x4ba6	// 4ba6 <std_clk_calib+0x1de>
    4bf2:	9849      	ld.w      	r2, (r14, 0x24)
    4bf4:	9865      	ld.w      	r3, (r14, 0x14)
    4bf6:	64c8      	cmphs      	r2, r3
    4bf8:	0809      	bt      	0x4c0a	// 4c0a <std_clk_calib+0x242>
    4bfa:	9868      	ld.w      	r3, (r14, 0x20)
    4bfc:	9847      	ld.w      	r2, (r14, 0x1c)
    4bfe:	60c8      	addu      	r3, r2
    4c00:	b868      	st.w      	r3, (r14, 0x20)
    4c02:	33ff      	movi      	r3, 255
    4c04:	9848      	ld.w      	r2, (r14, 0x20)
    4c06:	4370      	lsli      	r3, r3, 16
    4c08:	07e0      	br      	0x4bc8	// 4bc8 <std_clk_calib+0x200>
    4c0a:	3300      	movi      	r3, 0
    4c0c:	dc6e000a 	st.b      	r3, (r14, 0xa)
    4c10:	07e2      	br      	0x4bd4	// 4bd4 <std_clk_calib+0x20c>
    4c12:	0000      	bkpt
    4c14:	2000005c 	.long	0x2000005c
    4c18:	2000000c 	.long	0x2000000c
    4c1c:	02dc6c00 	.long	0x02dc6c00
    4c20:	0000ffff 	.long	0x0000ffff
    4c24:	20000014 	.long	0x20000014
    4c28:	00030010 	.long	0x00030010
    4c2c:	016e3600 	.long	0x016e3600
    4c30:	00b71b00 	.long	0x00b71b00
    4c34:	005b8d80 	.long	0x005b8d80
    4c38:	0054c720 	.long	0x0054c720
    4c3c:	003ffed0 	.long	0x003ffed0
    4c40:	001fff68 	.long	0x001fff68
    4c44:	0001ffb8 	.long	0x0001ffb8
    4c48:	000007ff 	.long	0x000007ff
