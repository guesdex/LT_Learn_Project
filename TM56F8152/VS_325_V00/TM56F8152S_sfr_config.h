#ifndef __TM56F8152S_SFR_CONFIG_H__
#define __TM56F8152S_SFR_CONFIG_H__



//INTIE
#define INTIE_MASK			(0xff)

#define INTIE_INT0IE_MASK		(0x01)
#define INTIE_INT0IE_POS		(0)

#define INTIE_INT1IE_MASK		(0x02)
#define INTIE_INT1IE_POS		(1)

#define INTIE_WKTIE_MASK		(0x08)
#define INTIE_WKTIE_POS		  	(3)

#define INTIE_TM0IE_MASK		(0x10)
#define INTIE_TM0IE_POS		  	(4)

#define INTIE_TM1IE_MASK		(0x20)
#define INTIE_TM1IE_POS			(5)

#define INTIE_ADCIE_MASK		(0x80)
#define INTIE_ADCIE_POS		  	(7)



//CLKCTL
#define CLKCTL_MASK			(0xff)

#define CLKCTL_CPUPSC_MASK		(0x03)
#define CLKCTL_CPUPSC_POS		(0)

#define CLKCTL_CPUCKS_MASK		(0x04)//0000 0100
#define CLKCTL_CPUCKS_POS		(2)

#define CLKCTL_FASTSTP_MASK		(0x08)
#define CLKCTL_FASTSTP_POS		(3)

#define CLKCTL_SLOWSTP_MASK		(0x10)
#define CLKCTL_SLOWSTP_POS		(4)


//INTIF
#define INTIF_MASK			(0xff)

#define INTIF_INT0IF_MASK		(0x01)
#define INTIF_INT0IF_POS		(0)

#define INTIF_INT1IF_MASK		(0x02)
#define INTIF_INT1IF_POS		(1)


#define INTIF_WKTIF_MASK		(0x08)
#define INTIF_WKTIF_POS		  	(3)

#define INTIF_TM0IF_MASK		(0x10)
#define INTIF_TM0IF_POS		  	(4)

#define INTIF_TM1IF_MASK		(0x20)
#define INTIF_TM1IF_POS			(5)

#define INTIF_ADCIF_MASK		(0x80)
#define INTIF_ADCIF_POS		  	(7)


//INTIE1
#define INTIE1_MASK			(0xff)

#define INTIE1_LVDIE_MASK		(0x01)
#define INTIE1_LVDIE_POS		(0)

#define INTIE1_PWMIE_MASK		(0x02)
#define INTIE1_PWMIE_POS		(1)

#define INTIE1_PWM1IE_MASK		(0x04)
#define INTIE1_PWM1IE_POS		(2)

#define INTIE1_CMPIE_MASK		(0x10)
#define INTIE1_CMPIE_POS		(4)

#define INTIE1_PCIE_MASK		(0x40)
#define INTIE1_PCIE_POS		        (6)

#define INTIE1_CFCIE_MASK		(0x80)
#define INTIE1_CFCIE_POS		(7)

//INTIF1
#define INTIF1_MASK			(0xff)

#define INTIF1_LVDIF_MASK		(0x01)
#define INTIF1_LVDIF_POS		(0)

#define INTIF1_PWMIF_MASK		(0x02)
#define INTIF1_PWMIF_POS		(1)

#define INTIF1_PWM1IF_MASK		(0x04)
#define INTIF1_PWM1IF_POS		(2)

#define INTIF1_CMPIF_MASK		(0x10)
#define INTIF1_CMPIF_POS		(4)

#define INTIF1_CPIF_MASK		(0x40)
#define INTIF1_CPIF_POS		        (6)

#define INTIF1_CFCIF_MASK		(0x80)
#define INTIF1_CFCIF_POS		(7)


#define		PIN_MODE_OD_IPU	          0x00    //开漏带上拉
#define		PIN_MODE_OD 	  	  0x01    //开漏或数字输入
#define		PIN_MODE_CMOS 	  	  0x02    //CMOS 推挽输出
#define		PIN_MODE_ADC		  0x03    //ADC/CMP
#define		PIN_MODE_OD_IDN		  0x04    //开漏或数字输入带下拉
#define		PIN_MODE_OD1 	  	  0x05    //开漏或数字输入
#define		PIN_MODE_PP		  0x06    //推挽输出

#define		PIN_MODE_AF		  0x07    //外设功能输出
#define		PIN_MODE_OD_IPU_WAKEUP	  0x08    //开漏带上拉+唤醒
#define		PIN_MODE_OD_WAKEUP 	  0x09    //开漏+唤醒

#define		PIN_MODE_OD_IPU_WAKEUP_HC 0x0C    //开漏带上拉+唤醒+高灌电流

#define		PIN_MODE_PWM 		  0x0B    //PWMO输出
#define		PIN_MODE_CMOS1		  0x0A	  //CKO/WG/CMPO/TXD推挽输出

#define		PIN_MODE_OD_HC	  	  0x0D    //开漏+唤醒+高灌电流
#define		PIN_MODE_AF_HC		  0x0E	  //CKO/WG/CMPO/TXD推挽输出+高灌电流
#define		PIN_MODE_LCD              0x0F    //PWMO输出+高灌电流

//PAMOD10
#define PAMOD10_MASK			(0xff)
#define PAMOD10_PAMOD0_MASK		(0x0f)
#define PAMOD10_PAMOD0_POS		(0)
#define PAMOD10_PAMOD1_MASK		(0xf0)
#define PAMOD10_PAMOD1_POS		(4)



//PAMOD32
#define PAMOD32_MASK			(0xff)
#define PAMOD32_PAMOD2_MASK		(0x0f)
#define PAMOD32_PAMOD2_POS		(0)
#define PAMOD32_PAMOD3_MASK		(0xf0)
#define PAMOD32_PAMOD3_POS		(4)

//PAMOD54
#define PAMOD54_MASK			(0xff)
#define PAMOD54_PAMOD4_MASK		(0x0f)
#define PAMOD54_PAMOD4_POS		(0)
#define PAMOD54_PAMOD5_MASK		(0xf0)
#define PAMOD54_PAMOD5_POS		(4)


//PAMOD76
#define PAMOD76_MASK			(0xff)
#define PAMOD76_PAMOD6_MASK		(0x0f)
#define PAMOD76_PAMOD6_POS		(0)
#define PAMOD76_PAMOD7_MASK		(0xf0)
#define PAMOD76_PAMOD7_POS		(4)


//PBMOD10
#define PBMOD10_MASK			(0xff)
#define PBMOD10_PBMOD0_MASK		(0x0f)
#define PBMOD10_PBMOD0_POS		(0)
#define PBMOD10_PBMOD1_MASK		(0xf0)
#define PBMOD10_PBMOD1_POS		(4)



//PBMOD32
#define PBMOD32_MASK			(0xff)
#define PBMOD32_PBMOD2_MASK		(0x0f)
#define PBMOD32_PBMOD2_POS		(0)
#define PBMOD32_PBMOD3_MASK		(0xf0)
#define PBMOD32_PBMOD3_POS		(4)

//PBMOD54
#define PBMOD54_MASK			(0xff)
#define PBMOD54_PBMOD4_MASK		(0x0f)
#define PBMOD54_PBMOD4_POS		(0)
#define PBMOD54_PBMOD5_MASK		(0xf0)
#define PBMOD54_PBMOD5_POS		(4)


//PBMOD76
#define PBMOD76_MASK			(0xff)
#define PBMOD76_PBMOD6_MASK		(0x0f)
#define PBMOD76_PBMOD6_POS		(0)
#define PBMOD76_PBMOD7_MASK		(0xf0)
#define PBMOD76_PBMOD7_POS		(4)


//PDMOD10
#define PDMOD10_MASK			(0xff)
#define PDMOD10_PDMOD0_MASK		(0x0f)
#define PDMOD10_PDMOD0_POS		(0)
#define PDMOD10_PDMOD1_MASK		(0xf0)
#define PDMOD10_PDMOD1_POS		(4)

//PDMOD32
#define PDMOD32_MASK			(0xff)
#define PDMOD32_PDMOD2_MASK		(0x0f)
#define PDMOD32_PDMOD2_POS		(0)
#define PDMOD32_PDMOD3_MASK		(0xf0)
#define PDMOD32_PDMOD3_POS		(4)

//PDMOD54
#define PDMOD54_MASK			(0xff)
#define PDMOD54_PDMOD4_MASK		(0x0f)
#define PDMOD54_PDMOD4_POS		(0)
#define PDMOD54_PDMOD5_MASK		(0xf0)
#define PDMOD54_PDMOD5_POS		(4)


//OPTION
#define OPTION_MASK			(0xff)
 
#define OPTION_WKTPSC_MASK		(0x03)
#define OPTION_WKTPSC_POS		(0)

#define OPTION_WDTPSC_MASK		(0x0C)
#define OPTION_WDTPSC_POS		(2)

#define OPTION_HSINK_MASK		(0x10)
#define OPTION_HSINK_POS		(4)

#define OPTION_INT1EDG_MASK		(0x20)
#define OPTION_INT1EDG_POS		(5)

#define OPTION_INT0EDG_MASK		(0x40)
#define OPTION_INT0EDG_POS		(6)

#define OPTION_HWAUTO_MASK		(0x80)
#define OPTION_HWAUTO_POS		(7)


//TM0CTL
#define TM0CTL_MASK			(0xff)

#define TM0CTL_TM0PSC_MASK		(0x0f)
#define TM0CTL_TM0PSC_POS		(0)

#define TM0CTL_TM0CKS_MASK		(0x10)
#define TM0CTL_TM0CKS_POS		(4)

#define TM0CTL_TM0EDG_MASK		(0x20)
#define TM0CTL_TM0EDG_POS		(5)

#define TM0CTL_TM0STP_MASK		(0x40)
#define TM0CTL_TM0STP_POS		(6)


//TM1CTL
#define TM1CTL_MASK			(0xff)

#define TM1CTL_TM1PSC_MASK		(0x0f)
#define TM1CTL_TM1PSC_POS		(0)

#define TM1CTL_TM1STP_MASK		(0x40)
#define TM1CTL_TM1STP_POS		(6)


/*//T2CTL
#define T2CTL_MASK			(0xff)
#define T2CTL_T2PSC_MASK		(0x03)
#define T2CTL_T2PSC_POS		        (0)
#define T2CTL_T2CKS_MASK		(0x0c)
#define T2CTL_T2CKS_POS		        (2)
#define T2CTL_T2CLR_MASK		(0x10)
#define T2CTL_T2CLR_POS		  	(4)
*/

//PWMCTL
#define PWMCTL_MASK			(0xff)

#define PWMCTL_PWM1OM_MASK		(0x0C)
#define PWMCTL_PWM1CLK_POS		(2)

#define PWMCTL_PWM0OM_MASK		(0x30)
#define PWMCTL_PWM0CLK_POS		(4)

#define PWMCTL_PWM1EN_MASK		(0x40)
#define PWMCTL_PWM1EN_POS		(6)

#define PWMCTL_PWM0EN_MASK		(0x80)
#define PWMCTL_PWM0EN_POS		(7)

//PWMCMP_CTL  
#define PWMCMP_CTL_MASK			(0xff)

#define PWMCMP_CTL_PWMADC_EN_MASK	(0x01)
#define PWMCMP_CTL_PWMADC_EN_POS	(0)

#define PWMCMP_CTL_PWMCMP_SEL_MASK	(0x02)
#define PWMCMP_CTL_PWMCMP_SEL_POS	(1)


//PWMCTL2
#define PWMCTL2_MASK			(0xff)

#define PWMCTL2_PWM1INV_MASK		(0x01)
#define PWMCTL2_PWM1INV_POS		(0)

#define PWMCTL2_PWM2INV_MASK		(0x02)
#define PWMCTL2_PWM2INV_POS		(1)

#define PWMCTL2_PWM3INV_MASK		(0x04)
#define PWMCTL2_PWM3INV_POS		(2)

#define PWMCTL2_PWM4INV_MASK		(0x08)
#define PWMCTL2_PWM4INV_POS		(3)

#define PWMCTL2_PWM5INV_MASK		(0x10)
#define PWMCTL2_PWM5INV_POS		(4)

#define PWMCTL2_PWM1PSC_MASK		(0xE0)
#define PWMCTL2_PWM1PSC_POS		(5)

//ADCTL 
#define ADCTL_MASK		        (0xff)

#define ADCTL_ADCKS_MASK	        (0x07)
#define ADCTL_ADCKS_POS			(0)

#define ADCTL_ADCKS_MASK	        (0x07)
#define ADCTL_ADCKS_POS			(0)

//ADCTL2
#define ADCTL2_MASK			(0xff)

#define ADCTL2_ADCHS_MASK	 	(0x1f)
#define ADCTL2_ADCHS_POS		(0)

#define ADCTL2_ADCVREFS_MASK		(0xE0)
#define ADCTL2_ADCVREFS_POS		(5)



//CMPCTL
#define CMPCTL_MASK			(0xff)

#define CMPCTL_CMPDBS_MASK		(0x03)
#define CMPCTL_CMPDBS_POS		(0)

#define CMPCTL_CMPTRIG_MASK		(0x0c)
#define CMPCTL_CMPTRIG_POS		(2)

#define CMPCTL_CMPINV_MASK		(0x10)
#define CMPCTL_CMPINV_POS		 (4)

#define CMPCTL_CMPOE_MASK		(0x20)
#define CMPCTL_CMPOE_POS		(5)

#define CMPCTL_CMPOX_MASK		(0x40)
#define CMPCTL_CMPOX_POS		(6)

#define CMPCTL_PDCMP_MASK		(0x80)
#define CMPCTL_PDCMP_POS		(7)


//CMPPNS
#define CMPPNS_MASK			(0xff)

#define CMPPNS_SCIP_MASK		(0x03)
#define CMPPNS_SCIP_POS		        (0)

#define CMPPNS_CMPHYS_MASK		(0x08)
#define CMPPNS_CMPHYS_POS		(3)

#define CMPPNS_SCMPN_MASK		(0x80)
#define CMPPNS_SCMPN_POS		(7)


//DACTL
#define DACTL_MASK			(0xff)

#define DACTL_SVL_MASK		        (0x1f)
#define DACTL_SVL_POS		        (0)

#define DACTL_SVRF_MASK		        (0x80)
#define DACTL_SVRF_POS		        (7)


//LVCTL
#define LVCTL_MASK			(0xff)

#define LVCTL_LVDS_MASK		        (0x0f)
#define LVCTL_LVDS_POS		  	(0)

#define LVCTL_LVDSAV_MASK		(0x10)
#define LVCTL_LVDSAV_POS		 (4)

#define LVCTL_LVRSAV_MASK		(0x20)
#define LVCTL_LVRSAV_POS	        (5)

#define LVCTL_LVDHYS_MASK	        (0x40)
#define LVCTL_LVDHYS_POS		(6)




#define SET_REG_BITS(reg,regbit,value) ((reg) = (reg)&~(reg##_##regbit##_##MASK) | ((value) << (reg##_##regbit##_##POS)))               //???????

#define	CLEAR_REG_BITS(reg,regbit) ((reg) = (reg)&~(reg##_##regbit##_##MASK))                                                           //?????????

#define SET_REG(reg,value)	((reg) = (value))                                                                                           //???????
#define GET_REG(reg)		(reg)

#endif