#ifndef __TM52F5864_SFR_CONFIG_H__
#define __TM52F5864_SFR_CONFIG_H__

/*--------INTFLG2---------------*/
#define INTPWM_MASK                (0XFF)
#define INTPWM_PWM0IF_MASK         (0X20)
#define INTPWM_PWM0IF_POS          (5)
#define INTPWM_PWM1IF_MASK         (0X40)
#define INTPWM_PWM1IF_POS          (6)


/*-------PCON*******/
#define PCON_MASK                  (0XFF)

#define PCON_IDL_MASK              (0X01)
#define PCON_IDL_POS	           (0)
#define PCON_PD_MASK               (0X02)
#define PCON_PD_POS                (1)
#define PCON_GF0_MASK		       (0x04)
#define PCON_GF0_POS		       (2)
#define PCON_GF1_MASK		       (0x08)
#define PCON_GF1_POS		       (3)


/*--------TCON---------------*/
#define TCON_MASK			       (0xff)
#define TCON_IT0_MASK		       (0x01)
#define TCON_IT0_POS			   (0)
#define TCON_IE0_MASK			   (0x02)
#define TCON_IE0_POS			   (1)
#define TCON_IT1_MASK			   (0x04)
#define TCON_IT1_POS			   (2)
#define TCON_IE1_MASK			   (0x08)
#define TCON_IE1_POS			   (3)
#define TCON_TR0_MASK			   (0x10)
#define TCON_TR0_POS			   (4)
#define TCON_TF0_MASK			   (0x20)
#define TCON_TF0_POS			   (5)
#define TCON_TR1_MASK			   (0x40)
#define TCON_TR1_POS			   (6)
#define TCON_TF1_MASK			   (0x80)
#define TCON_TF1_POS		       (7)


/*--------TMOD---------------*/
#define TMOD_MASK				   (0xff)
#define TMOD_TMOD0_MASK		       (0x03)
#define TMOD_TMOD0_POS			   (0)
#define TMOD_CT0N_MASK		       (0x04)
#define TMOD_CT0N_POS			   (2)
#define TMOD_GATE0_MASK			   (0x08)
#define TMOD_GATE0_POS			   (3)
#define TMOD_TMOD1_MASK			   (0x30)
#define TMOD_TMOD1_POS			   (4)
#define TMOD_CT1N_MASK			   (0x40)
#define TMOD_CT1N_POS			   (6)
#define TMOD_GATE1_MASK			   (0x80)
#define TMOD_GATE1_POS			   (7)


/*--------TL0----------------*/
#define TL0_MASK			       (0xff)
#define TL0_TL0_MASK		       (0xff)
#define TL0_TL0_POS				   (0)

#define TL1_MASK				   (0xff)
#define TL1_TL1_MASK			   (0xff)
#define TL1_TL1_POS				   (0)

#define TH0_MASK				   (0xff)
#define TH0_TH0_MASK			   (0xff)
#define TH0_TH0_POS				   (0)

#define TH1_MASK				   (0xff)
#define TH1_TH1_MASK			   (0xff)
#define TH1_TH1_POS				   (0)





/*--------INTFLG--------------*/
#define INTFLG_MASK				   (0xff)
#define INTFLG_TF3_MASK			   (0x01)
#define INTFLG_TF3_POS			   (0)
#define INTFLG_PCIF_MASK		   (0x02)
#define INTFLG_PCIF_POS			   (1)
#define INTFLG_WGIF_MASK		   (0x08)
#define INTFLG_WGIF_POS			   (3)
#define INTFLG_ADIF_MASK		   (0x10)
#define INTFLG_ADIF_POS			   (4)
#define INTFLG_CMPIF_MASK		   (0x40)
#define INTFLG_CMPIF_POS		   (6)
#define INTFLG_LVDIF_MASK		   (0x80)
#define INTFLG_LVDIF_POS		   (7)


/*--------SWCMD---------------*/
#define SWCMD_MASK				   (0xff)
#define SWCMD_IAPEN_MASK		   (0x01)
#define SWCMD_IAPEN_POS			   (0)
#define SWCMD_WDTO_MASK		       (0x02)
#define SWCMD_WDTO_POS			   (1)
#define SWCMD_IAPEN_MASK		   (0x01)
#define SWCMD_IAPEN_POS			   (0)
#define SWCMD_SWRST_MASK		   (0x01)
#define SWCMD_SWRST_POS			   (0)


/*--------SCON---------------*/
#define SCON_MASK				   (0xff)
#define SCON_RI_MASK			   (0x01)
#define SCON_RI_POS			       (0)
#define SCON_TI_MASK			   (0x02)
#define SCON_TI_POS			       (1)
#define SCON_RB8_MASK			   (0x04)
#define SCON_RB8_POS		       (2)
#define SCON_TB8_MASK			   (0x08)
#define SCON_TB8_POS		       (3)
#define SCON_REN_MASK			   (0x10)
#define SCON_REN_POS		       (4)
#define SCON_SM2_MASK			   (0x20)
#define SCON_SM2_POS		       (5)
#define SCON_SM1_MASK              (0X40)
#define SCON_SM1_POS               (6)
#define SCON_SM0_MASK              (0X80)
#define SCON_SM0_POS               (7)


/*--------SBUF---------------*/
#define SBUF_MASK				   (0xff)
#define SBUF_SBUF_MASK			   (0xff)
#define SBUF_SBUF_POS			   (0)



/*--------PINMOD---------------*/
#define PINMOD_MASK 			   (0XFF)
#define PINMOD_MSCLPS_MASK  	   (0X03)
#define PINMOD_MSCLPS_POS   	   (0)
#define PINMOD_MSDAPS_MASK  	   (0X0C)
#define PINMOD_MSDAPS_POS			(2)
#define PINMOD_UARTRXS_MASK        (0X30)
#define PINMOD_UARTRXS_POS         (4)
#define PINMOD_SPIPS_MASK        	(0X40)
#define PINMOD_SPIPS_POS         	(6)



/*--------PWM---------------*/
#define PWMCON_PWM0CKS_MASK			(0x0C)
#define PWMCON_PWM0CKS_POS			(2)
#define PWMCON_PWM1CKS_MASK			(0xC0)
#define PWMCON_PWM1CKS_POS			(6)
#define PWMCON_PWM0EN_MASK			(0x10)
#define PWMCON_PWM0EN_POS			(4)
#define PWMCON_PWM1EN_MASK			(0x20)
#define PWMCON_PWM1EN_POS			(5)

#define PWMCON2_PWM0MOD_MASK		(0x80)
#define PWMCON2_PWM0MOD_POS			(7)
#define PWMCON2_PWM0MSKE_MASK		(0x40)
#define PWMCON2_PWM0MSKE_POS		(6)
#define PWMCON2_PWM0OM_MASK			(0x30)
#define PWMCON2_PWM0OM_POS			(4)
#define PWMCON2_PWM0DZ_MASK			(0x0F)
#define PWMCON2_PWM0DZ_POS			(0)

#define PWM0DH_MASK				   (0xff)
#define PWM0DH_PWM0DH_MASK		   (0xff)
#define PWM0DH_PWM0DH_POS		   (0)
#define PWM0DL_MASK				   (0xff)
#define PWM0DL_PWM0DL_MASK		   (0xff)
#define PWM0DL_PWM0DL_POS		   (0)

#define PWM1D_MASK				   (0xff)
#define PWM1D_PWM1D_MASK		   (0xff)
#define PWM1D_PWM1D_POS		       (0)

#define PWM2D_MASK				   (0xff)
#define PWM2D_PWM2D_MASK		   (0xff)
#define PWM2D_PWM2D_POS		       (0)

#define PWM3D_MASK				   (0xff)
#define PWM3D_PWM3D_MASK		   (0xff)
#define PWM3D_PWM3D_POS		       (0)

#define PWM4D_MASK				   (0xff)
#define PWM4D_PWM4D_MASK		   (0xff)
#define PWM4D_PWM4D_POS		       (0)

#define PWM5D_MASK				   (0xff)
#define PWM5D_PWM5D_MASK		   (0xff)
#define PWM5D_PWM5D_POS		       (0)

#define PWM6D_MASK				   (0xff)
#define PWM6D_PWM6D_MASK		   (0xff)
#define PWM6D_PWM6D_POS		       (0)

#define PWM0PRDH_MASK			   (0xff)
#define PWM0PRDH_PWM0PRDH_MASK	   (0xff)
#define PWM0PRDH_PWM0PRDH_POS	   (0)
#define PWM0PRDL_MASK              (0XFF)
#define PWM0PRDL_PWM0PRDL_MASK     (0XFF)
#define PEM0PRDL_PWMOPRDL_POS      (0)


#define PWM1PRD_MASK			   (0xff)
#define PWM1PRD_PWM1PRD_MASK	   (0xff)
#define PWM1PRD_PWM1PRD_POS	       (0)




/*--------IE---------------*/
#define IE_MASK					   (0xff)
#define IE_EX0_MASK  		       (0x01)    
#define IE_EX0_POS			       (0)
#define IE_ET0_MASK  		       (0x02)    
#define IE_ET0_POS			       (1)
#define IE_EX1_MASK  		       (0x04)    
#define IE_EX1_POS			       (2)
#define IE_ET1_MASK  		       (0x08)    
#define IE_ET1_POS			       (3)
#define IE_ES_MASK  		       (0x10)    
#define IE_ES_POS			       (4)
#define IE_ET2_MASK  		       (0x20)    
#define IE_ET2_POS			       (5)
#define IE_EA_MASK  		       (0x80)    
#define IE_EA_POS			       (7)


/*--------INTE1---------------*/
#define INTE1_MASK                 (0XFF)
#define INTE1_TM3IE_MASK           (0X01)
#define INTE1_TM3IE_POS            (0)
#define INTE1_PCIE_MASK            (0X02)
#define INTE1_PCIE_POS             (1)
#define INTE1_WGIE_MASK            (0X04)
#define INTE1_WGIE_POS             (2)
#define INTE1_ADIE_MASK            (0X08)
#define INTE1_ADIE_POS             (3)
#define INTE1_SPI2CE_MASK          (0X10)
#define INTE1_SPI2CE_POS           (4)
#define INTE1_LVDIE_MASK           (0X20)
#define INTE1_LVDIE_POS            (5)
#define INTE1_CMPIE_MASK           (0X40)
#define INTE1_CMPIE_POS            (6)
#define INTE1_PWMIE_MASK           (0X80)
#define INTE1_PWMIE_POS            (7)


/*--------ADCDL   ADCDH---------------*/
#define ADCDL_MASK                 (0XFF)
#define ADCDL_ADCDL_MASK           (0XF0)
#define ADCDL_ADCDL_POS            (0)

#define ADCDH_MASK                 (0XFF)
#define ADCDH_ADCDH_MASK           (0XFF)
#define ADCDH_ADCDH_POS            (0)


/*--------LEDCON---------------*/
#define LEDCON_MASK                (0XFF)
#define LEDCON_LEDBRIT_MASK        (0X07)
#define LEDCON_LEDBRIT_POS         (0)
#define LEDCON_LEDHOLD_MASK        (0X08)
#define LEDCON_LEDHOLD_POS         (3)
#define LEDCON_LEDPSC_MASK         (0X30)
#define LEDCON_LEDPSC_POS          (4)
#define LEDCON_LEDEN_MASK          (0XC0)
#define LEDCON_LEDEN_POS           (6)

/*--------ADCHS---------------*/
#define ADCHS_MASK                 (0XFF)
#define ADCHS_VBGSEL_MASK          (0X03)
#define ADCHS_VBGSEL_POS           (0)
#define ADCHS_ADCVREFS_MASK        (0X04)
#define ADCHS_ADCVREFS_POS         (2)
#define ADCHS_ADCHS_MASK           (0XF8)
#define ADCHS_ADCHS_POS            (3)

/*--------ADCHSEL---------------*/
#define ADCHSEL_MASK                 (0XFF)
#define ADCHSEL_ADCHS_MASK           (0XF8)
#define ADCHSEL_ADCHS_POS            (3)
#define ADCHSEL_ADCVREFS_MASK        (0X04)
#define ADCHSEL_ADCVREFS_POS         (2)
#define ADCHSEL_ADCVBGS_MASK         (0X03)
#define ADCHSEL_ADCVBGS_POS          (0)


/*--------IP---------------*/
#define IP_MASK                    (0XFF)
#define IP_PX0_MASK                (0X01)
#define IP_PX0_POS                 (0)
#define IP_PT0_MASK                (0X02)
#define IP_PT0_POS                 (1)
#define IP_PX1_MASK                (0X04)
#define IP_PX1_POS                 (2)
#define IP_PT1_MASK                (0X08)
#define IP_PT1_POS                 (3)
#define IP_PS_MASK                 (0X10)
#define IP_PS_POS                  (4)
#define IP_PT2_MASK                (0X20)
#define IP_PT2_POS                 (5)


/*--------IPH---------------*/
#define IPH_MASK                   (0XFF)
#define IPH_PX0H_MASK              (0X01)
#define IPH_PX0H_POS               (0)
#define IPH_PT0H_MASK              (0X02)
#define IPH_PT0H_POS               (1)
#define IPH_PX1H_MASK              (0X04)
#define IPH_PX1H_POS               (2)
#define IPH_PT1H_MASK              (0X08)
#define IPH_PT1H_POS               (3)
#define IPH_PSH_MASK               (0X10)
#define IPH_PSH_POS                (4)
#define IPH_PT2H_MASK              (0X20)
#define IPH_PT2H_POS               (5)


/*--------IP1---------------*/
#define IP1_MASK                   (0XFF)
#define IP1_PT3_MASK               (0X01)
#define IP1_PT3_POS                (0)
#define IP1_PPC_MASK               (0X02)
#define IP1_PPC_POS                (1)
#define IP1_PWG_MASK               (0X04)
#define IP1_PWG_POS                (2)
#define IP1_PADI_MASK              (0X08)
#define IP1_PADI_POS               (3)
#define IP1_PSPI2C_MASK           (0X10)
#define IP1_PSPI2C_POS            (4)
#define IP1_PLVD_MASK              (0X20)
#define IP1_PLVD_POS               (5)
#define IP1_PCMP_MASK              (0X40)
#define IP1_PCMP_POS               (6)
#define IP1_PPWM_MASK              (0X80)
#define IP1_PPWM_POS               (7)


/*--------IP1H---------------*/
#define IP1H_MASK                  (0XFF)
#define IP1H_PT3H_MASK             (0X01)
#define IP1H_PT3H_POS              (0)
#define IP1H_PPCH_MASK             (0X02)
#define IP1H_PPCH_POS              (1)
#define IP1H_PWGH_MASK             (0X04)
#define IP1H_PWGH_POS              (2)
#define IP1H_PADIH_MASK            (0X08)
#define IP1H_PADIH_POS             (3)
#define IP1H_PSPI2CH_MASK          (0X10)
#define IP1H_PSPI2CH_POS           (4)
#define IP1H_PLVDH_MASK            (0X20)
#define IP1H_PLVDH_POS             (5)
#define IP1H_PCMPH_MASK            (0X40)
#define IP1H_PCMPH_POS             (6)
#define IP1H_PPWMH_MASK            (0X80)
#define IP1H_PPWMH_POS             (7)


/*--------LVDCON---------------*/
#define LVDCON_MASK                  (0XFF)
#define LVDCON_LVDSEL_MASK           (0X0F)
#define LVDCON_LVDSEL_POS            (0)
#define LVDCON_LVDPD_MASK            (0X10)
#define LVDCON_LVDPD_POS             (4)
#define LVDCON_LVDHYS_MASK           (0X20)
#define LVDCON_LVDHYS_POS            (5)
#define LVDCON_LVDO_MASK             (0X40)
#define LVDCON_LVDO_POS              (6)
#define LVDCON_LVDM_MASK             (0X80)
#define LVDCON_LVDM_POS              (7)


/*--------T2CON---------------*/
#define T2CON_MASK                 (0XFF)
#define T2CON_CPRL2N_MASK          (0X01)
#define T2CON_CPRL2N_POS           (0)
#define T2CON_CT2N_MASK            (0X02)
#define T2CON_CT2N_POS             (1)
#define T2CON_TR2_MASK             (0X04)
#define T2CON_TR2_POS              (2)
#define T2CON_EXEN2_MASK           (0X08)
#define T2CON_EXEN2_POS            (3)
#define T2CON_TCLK_MASK            (0X10)
#define T2CON_TCLK_POS             (4)
#define T2CON_RCLK_MASK            (0X20)
#define T2CON_RCLK_POS             (5)
#define T2CON_EXF2_MASK            (0X40)
#define T2CON_EXF2_POS             (6)
#define T2CON_TF2_MASK             (0X80)
#define T2CON_TF2_POS              (7)

/*--------IAPCON---------------*/
#define IAPCON_MASK                 (0XFF)
#define IAPCON_IAPCON_MASK          (0XFF)
#define IAPCON_IAPCON_POS           (0)
#define IAPCON_INFOWE_MASK          (0X10)
#define IAPCON_INFOWE_POS           (4)
#define IAPCON_EEPWE_MASK           (0X20)
#define IAPCON_EEPWE_POS            (5)
#define IAPCON_IAPTO_MASK           (0X40)
#define IAPCON_IAPTO_POS            (6)
#define IAPCON_IAPWE_MASK           (0X80)
#define IAPCON_IAPWE_POS            (7)

#define RCP2L_MASK				   (0xff)
#define RCP2L_RCP2L_MASK	       (0xff)
#define RCP2L_RCP2L_POS		       (0)

#define RCP2H_MASK				   (0xff)
#define RCP2H_RCP2H_MASK	       (0xff)
#define RCP2H_RCP2H_POS		       (0)

#define TL2_MASK				   (0xff)
#define TL2_TL2_MASK			   (0xff)
#define TL2_TL2_POS				   (0)

#define TH2_MASK				   (0xff)
#define TH2_TH2_MASK			   (0xff)
#define TH2_TH2_POS				   (0)


/*--------PSW---------------*/
#define PSW_MASK                   (0XFF)
#define PSW_P_MASK                 (0X01)
#define PSW_P_POS                  (0)
#define PSW_F1_MASK                (0X02)
#define PSW_F1_POS                 (1)
#define PSW_OV_MASK                (0X04)
#define PSW_OV_POS                 (2)
#define PSW_RS0_MASK               (0X08)
#define PSW_RS0_POS                (3)
#define PSW_RS1_MASK               (0X10)
#define PSW_RS1_POS                (4)
#define PSW_F0_MASK                (0X20)
#define PSW_F0_POS                 (5)
#define PSW_AC_MASK                (0X40)
#define PSW_AC_POS                 (6)
#define PSW_CY_MASK                (0X80)
#define PSW_CY_POS                 (7)


/*--------CLKCON---------------*/
#define CLKCON_MASK                (0XFF)
#define CLKCON_CLKPSC_MASK         (0X03)
#define CLKCON_CLKPSC_POS          (0)
#define CLKCON_SELFCK_MASK         (0X04)
#define CLKCON_SELFCK_POS          (2)
#define CLKCON_STPFCK_MASK         (0X08)
#define CLKCON_STPFCK_POS          (3)
#define CLKCON_STPPCK_MASK         (0X10)
#define CLKCON_STPPCK_POS          (4)
#define CLKCON_STPSCK_MASK         (0X20)
#define CLKCON_STPSCK_POS          (5)
#define CLKCON_SCKTYPE_MASK        (0X80)
#define CLKCON_SCKTYPE_POS         (7)


/*--------MICON---------------*/
#define MICON_MASK                 (0XFF)
#define MICON_MICR_MASK            (0X03)
#define MICON_MICR_POS             (0)
#define MICON_MISTOP_MASK          (0X04)
#define MICON_MISTOP_POS           (2)
#define MICON_MISTART_MASK         (0X08)
#define MICON_MISTART_POS          (3)
#define MICON_MIACKI_MASK          (0X10)
#define MICON_MIACKI_POS           (4)
#define MICON_MIIF_MASK            (0X20)
#define MICON_MIIF_POS             (5)
#define MICON_MIACKO_MASK          (0X40)
#define MICON_MIACKO_POS           (6)
#define MICON_MIEN_MASK            (0X80)
#define MICON_MIEN_POS             (7)


/*--------MIDAT---------------*/
#define MIDAT_MASK                 (0XFF)
#define MIDAT_MIDAT_MASK		   (0xff)
#define MIDAT_MIDAT_POS			   (0)


/*--------AUX3---------------*/
#define AUX3_MASK				   (0xff)
#define AUX3_DACVREFS_MASK	       (0x04)
#define AUX3_ADCVREFS_POS		   (2)
#define AUX3_WARMTIME_MASK		   (0x08)
#define AUX3_WARMTIME_POS		   (3)
#define AUX3_PRGD_MASK		   	   (0x10)
#define AUX3_PRGD_POS			   (4)
#define AUX3_PWM1PSC_MASK		   (0xE0)
#define AUX3_PWM1PSC_POS		   (5)


/*--------AUX2---------------*/
#define AUX2_MASK                  (0XFF)
#define AUX2_IAPTE_MASK            (0X06)
#define AUX2_IAPTE_POS             (1)
#define AUX2_VBGOUT_MASK           (0X10)
#define AUX2_VBGOUT_POS            (4)
#define AUX2_PWRSAV_MASK           (0X20)
#define AUX2_PWRSAV_POS            (5)
#define AUX2_WDTE_MASK             (0XC0)
#define AUX2_WDTE_POS              (6)


/*--------AUX1---------------*/
#define AUX1_MASK            	   (0XFF)
#define AUX1_DPSEL_MASK            (0X01)
#define AUX1_DPSEL_POS             (0)
#define AUX1_WGEN_MASK            (0X02)
#define AUX1_WGEN_POS             (1)
#define AUX1_CLRPWM1_MASK            (0X04)
#define AUX1_CLRPWM1_POS             (2)
#define AUX1_CLRPWM0_MASK            (0X08)
#define AUX1_CLRPWM0_POS             (3)
#define AUX1_ADSOC_MASK            (0X10)
#define AUX1_ADSOC_POS             (4)
#define AUX1_CLRTM3_MASK           (0X40)
#define AUX1_CLRTM3_POS            (6)
#define AUX1_CLRWDT_MASK           (0X80)
#define AUX1_CLRWDT_POS            (7)


/*--------WGCON---------------*/
#define WGCON_MASK                 (0XFF)
#define WGCON_WGT0H_MASK           (0X03)
#define WGCON_WGT0H_POS            (0)
#define WGCON_WGT1H_MASK           (0X1C)
#define WGCON_WGT1H_POS            (2)
#define WGCON_WGPRD_MASK           (0XE0)
#define WGCON_WGPRD_POS            (5)


/*--------WGBUF---------------*/
#define WGBUF_MASK                 (0XFF)
#define WGBUF_WGBUF_MASK           (0XFF)
#define WGBUF_WGBUF_POS            (0)


/*--------OPTION---------------*/
#define OPTION_MASK                (0XFF)
#define OPTION_SXTGAIN_MASK        (0X03)
#define OPTION_SXTGAIN_POS         (0)
#define OPTION_ADCKS_MASK          (0X0C)
#define OPTION_ADCKS_POS           (2)
#define OPTION_WDTPSC_MASK         (0X30)
#define OPTION_WDTPSC_POS          (4)
#define OPTION_TM3CKS_MASK         (0X40)
#define OPTION_TM3CKS_POS          (6)


/*--------LVRCON---------------*/
#define LVRCON_MASK                (0XFF)
#define LVRCON_LVRSEL_MASK         (0X0F)
#define LVRCON_LVRSEL_POS          (0)
#define LVRCON_LVRPD_MASK          (0X10)
#define LVRCON_LVRPD_POS           (4)


/*--------SPCON---------------*/
#define SPCON_MASK                 (0XFF)
#define SPCON_SPCR_MASK            (0X03)
#define SPCON_SPCR_POS             (0)
#define SPCON_LSBF_MASK            (0X04)
#define SPCON_LSBF_POS             (2)
#define SPCON_CPHA_MASK            (0X10)
#define SPCON_CPHA_POS             (4)
#define SPCON_CPOL_MASK            (0X20)
#define SPCON_CPOL_POS             (5)
#define SPCON_MSTR_MASK            (0X40)
#define SPCON_MSTR_POS             (6)
#define SPCON_SPEN_MASK            (0X80)
#define SPCON_SPEN_POS             (7)


/*--------SPSTA---------------*/
#define SPSTA_MASK                 (0XFF)
#define SPSTA_SPBSY_MASK           (0X04)
#define SPSTA_SPBSY_POS            (2)
#define SPSTA_RCVBF_MASK           (0X08)
#define SPSTA_RCVBF_POS            (3)
#define SPSTA_RCVOVF_MASK          (0X10)
#define SPSTA_RCVOVF_POS           (4)
#define SPSTA_WCOL_MASK            (0X40)
#define SPSTA_WCOL_POS             (6)
#define SPSTA_SPIF_MASK            (0X80)
#define SPSTA_SPIF_POS             (7)


/*--------SPDAT---------------*/
#define SPDAT_MASK                 (0XFF)
#define SPDAT_SPDAT_MASK           (0XFF)
#define SPDAT_SPDAT_POS            (0)


/*--------LVDDT---------------*/
#define LVDDT_MASK                 (0XFF)
#define LVDDT_LVDDT_MASK           (0X3F)
#define LVDDT_LVDDT_POS            (0)


/*--------DACDT---------------*/
#define DACDT_MASK                 (0XFF)
#define DACDT_DACDT_MASK           (0X7F)
#define DACDT_DACDT_POS            (0)


/*--------CMPCON---------------*/
#define CMPCON_MASK                (0XFF)
#define CMPCON_CMPDBS_MASK         (0X03)
#define CMPCON_CMPDBS_POS          (0)
#define CMPCON_CMPTRIG_MASK        (0X0C)
#define CMPCON_CMPTRIG_POS         (2)
#define CMPCON_CMPINV_MASK         (0X10)
#define CMPCON_CMPINV_POS          (4)
#define CMPCON_CMPHYS_MASK         (0X20)
#define CMPCON_CMPHYS_POS          (5)
#define CMPCON_CMPOX_MASK          (0X40)
#define CMPCON_CMPOX_POS           (6)
#define CMPCON_DACMPPD_MASK        (0X80)
#define CMPCON_DACMPPD_POS         (7)


/*--------CMPPNS---------------*/
#define CMPPNS_MASK                (0XFF)
#define CMPPNS_SCIP_MASK           (0X07)
#define CMPPNS_SCIP_POS            (0)
#define CMPPNS_SCIN_MASK           (0X70)
#define CMPPNS_SCIN_POS            (4)
#define CMPPNS_SCMPN_MASK          (0X80)
#define CMPPNS_SCMPN_POS           (7)

/*--------TM3RLD---------------*/
#define TM3RLD_MASK                (0XFF)
#define TM3RLD_TM3RLD_MASK         (0XFF)
#define TM3RLD_TM3RLD_POS          (0)


/*--------UARTBRP---------------*/
#define UARTBRP_MASK               (0XFF)
#define UARTBRP_UARTBRP_MASK       (0XFF)
#define UARTBRP_UARTBRP_POS        (0)


/*--------CFGBG---------------*/
#define CFGBG_MASK                 (0XFF)
#define CFGBG_BGTRIM_MASK          (0X0F)
#define CFGBG_BGTRIM_POS           (0)


/*--------CFGWL---------------*/
#define CFGWL_MASK                 (0XFF)
#define CFGWL_FRCF_MASK            (0X7F)
#define CFGWL_FRCF_POS             (0)


/*--------INTE2---------------*/
#define INTE2_MASK                 (0XFF)
#define INTE2_PWM0IE_MASK          (0X20)
#define INTE2_PWM0IE_POS           (5)
#define INTE2_PWM1IE_MASK          (0X40)
#define INTE2_PWM1IE_POS           (6)




/*---------P0、P1、P2、P3--------*/
#define P0MOD10_MASK 				(0xFF)
#define	P0MOD10_P00MOD_MASK			(0x0F)
#define P0MOD10_P00MOD_POS      	(0)
#define	P0MOD10_P01MOD_MASK			(0xF0)
#define P0MOD10_P01MOD_POS   	  	(0)

#define P0MOD32_MASK 				(0xFF)
#define	P0MOD32_P02MOD_MASK			(0x0F)
#define P0MOD32_P02MOD_POS      	(0)
#define	P0MOD32_P03MOD_MASK			(0xF0)
#define P0MOD32_P03MOD_POS   	  	(0)

#define P0MOD54_MASK 				(0xFF)
#define	P0MOD54_P04MOD_MASK			(0x0F)
#define P0MOD54_P04MOD_POS      	(0)
#define	P0MOD54_P05MOD_MASK			(0xF0)
#define P0MOD54_P05MOD_POS   	  	(0)

#define P0MOD76_MASK 				(0xFF)
#define	P0MOD76_P06MOD_MASK			(0x0F)
#define P0MOD76_P06MOD_POS      	(0)
#define	P0MOD76_P07MOD_MASK			(0xF0)
#define P0MOD76_P07MOD_POS   	  	(0)

#define P1MOD10_MASK 				(0xFF)
#define	P1MOD10_P10MOD_MASK			(0x0F)
#define P1MOD10_P10MOD_POS      	(0)
#define	P1MOD10_P11MOD_MASK			(0xF0)
#define P1MOD10_P11MOD_POS   	  	(0)

#define P1MOD32_MASK 				(0xFF)
#define	P1MOD32_P12MOD_MASK			(0x0F)
#define P1MOD32_P12MOD_POS      	(0)
#define	P1MOD32_P13MOD_MASK			(0xF0)
#define P1MOD32_P13MOD_POS   	  	(0)

#define P1MOD54_MASK 				(0xFF)
#define	P1MOD54_P14MOD_MASK			(0x0F)
#define P1MOD54_P14MOD_POS      	(0)
#define	P1MOD54_P15MOD_MASK			(0xF0)
#define P1MOD54_P15MOD_POS   	  	(0)

#define P1MOD76_MASK 				(0xFF)
#define	P1MOD76_P16MOD_MASK			(0x0F)
#define P1MOD76_P16MOD_POS      	(0)
#define	P1MOD76_P17MOD_MASK			(0xF0)
#define P1MOD76_P17MOD_POS   	  	(0)


#define P2MOD10_MASK 				(0xFF)
#define	P2MOD10_P20MOD_MASK			(0x0F)
#define P2MOD10_P20MOD_POS      	(0)
#define	P2MOD10_P21MOD_MASK			(0xF0)
#define P2MOD10_P21MOD_POS   	  	(0)

#define P2MOD32_MASK 				(0xFF)
#define	P2MOD32_P22MOD_MASK			(0x0F)
#define P2MOD32_P22MOD_POS      	(0)
#define	P2MOD32_P23MOD_MASK			(0xF0)
#define P2MOD32_P23MOD_POS   	  	(0)

#define P2MOD54_MASK 				(0xFF)
#define	P2MOD54_P24MOD_MASK			(0x0F)
#define P2MOD54_P24MOD_POS      	(0)
#define	P2MOD54_P25MOD_MASK			(0xF0)
#define P2MOD54_P25MOD_POS   	  	(0)

#define P3MOD10_MASK 				(0xFF)
#define	P3MOD10_P30MOD_MASK			(0x0F)
#define P3MOD10_P30MOD_POS      	(0)
#define	P3MOD10_P31MOD_MASK			(0xF0)
#define P3MOD10_P31MOD_POS   	  	(0)

#define P3MOD32_MASK 				(0xFF)
#define	P3MOD32_P32MOD_MASK			(0x0F)
#define P3MOD32_P32MOD_POS      	(0)
#define	P3MOD32_P33MOD_MASK			(0xF0)
#define P3MOD32_P33MOD_POS   	  	(0)

#define P3MOD54_MASK 				(0xFF)
#define	P3MOD54_P34MOD_MASK			(0x0F)
#define P3MOD54_P34MOD_POS      	(0)
#define	P3MOD54_P35MOD_MASK			(0xF0)
#define P3MOD54_P35MOD_POS   	  	(0)

#define P3MOD76_MASK 				(0xFF)
#define	P3MOD76_P36MOD_MASK			(0x0F)
#define P3MOD76_P36MOD_POS      	(0)
#define	P3MOD76_P37MOD_MASK			(0xF0)
#define P3MOD76_P37MOD_POS   	  	(0)


//连续4个bit配置一个IO口
#define		PIN_L_MODE_OD 	  	          0x01    //开漏
#define		PIN_L_MODE_OD_IPU	          0x00    //开漏带上拉

#define		PIN_L_MODE_PP		          0x06    //推挽输出
#define		PIN_L_MODE_ADC		          0x03    //ADC/CMP
#define		PIN_L_MODE_LCD		          0x07    //LCD
#define		PIN_L_MODE_PWMO 		      0x0B    //PWMO输出
#define		PIN_L_MODE_AF				  0x0A	  //CKO/WG/CMPO/TXD推挽输出

#define		PIN_L_MODE_OD_WAKEUP 	  	  0x09    //开漏+唤醒
#define		PIN_L_MODE_OD_IPU_WAKEUP	  0x08    //开漏带上拉+唤醒

#define		PIN_L_MODE_OD_IPU_WAKEUP_HC	  0x0C    //开漏带上拉+唤醒+高灌电流
#define		PIN_L_MODE_OD_HC	  	      0x0D    //开漏+唤醒+高灌电流
#define		PIN_L_MODE_AF_HC			  0x0E	  //CKO/WG/CMPO/TXD推挽输出+高灌电流
#define		PIN_L_MODE_PWMO_HC 		      0x0F    //PWMO输出+高灌电流


#define		PIN_H_MODE_OD 	  	          0x10    //开漏
#define		PIN_H_MODE_OD_IPU	          0x00    //开漏带上拉

#define		PIN_H_MODE_PP		          0x60    //推挽输出
#define		PIN_H_MODE_ADC		          0x30    //ADC/CMP
#define		PIN_H_MODE_LCD		          0x70    //LCD
#define		PIN_H_MODE_PWMO 		      0xB0    //PWMO输出
#define		PIN_H_MODE_AF				  0xA0	  //CKO/WG/CMPO/TXD推挽输出

#define		PIN_H_MODE_OD_WAKEUP 	  	  0x90    //开漏+唤醒
#define		PIN_H_MODE_OD_IPU_WAKEUP	  0x80    //开漏带上拉+唤醒

#define		PIN_H_MODE_OD_IPU_WAKEUP_HC	  0xC0    //开漏带上拉+唤醒+高灌电流
#define		PIN_H_MODE_OD_HC	  	      0xD0    //开漏+唤醒+高灌电流
#define		PIN_H_MODE_AF_HC			  0xE0	  //CKO/WG/CMPO/TXD推挽输出+高灌电流
#define		PIN_H_MODE_PWMO_HC 		      0xF0    //PWMO输出+高灌电流


	// VBG voltage select, When ADCVREF is selected as VBG
    // 00: 1.18V; 01: 2.0V; 10: 3.0V; 11: 4.0V
	#define	VBGSEL_MASK	    ~0x03
	
	#define SET_VBGSEL_00		ADCHSEL=(ADCHSEL&VBGSEL_MASK)        //1.18V
	#define SET_VBGSEL_01		ADCHSEL=(ADCHSEL&VBGSEL_MASK)|0x01   //2.0V
	#define SET_VBGSEL_02		ADCHSEL=(ADCHSEL&VBGSEL_MASK)|0x02   //2.5V
	#define SET_VBGSEL_03		ADCHSEL=(ADCHSEL&VBGSEL_MASK)|0x03   //4.0V
	
	
	#define	ADVREFS_MASK    ~0x04

	#define	SET_ADVREFS_VCC			ADCHSEL=(ADCHSEL&ADVREFS_MASK)
	#define	SET_ADVREFS_VBG0		{SET_VBGSEL_00;ADCHSEL=(ADCHSEL|0X04);}
	#define	SET_ADVREFS_VBG1		{SET_VBGSEL_01;ADCHSEL=(ADCHSEL|0X04);}
	#define	SET_ADVREFS_VBG2		{SET_VBGSEL_02;ADCHSEL=(ADCHSEL|0X04);}
	#define	SET_ADVREFS_VBG3		{SET_VBGSEL_03;ADCHSEL=(ADCHSEL|0X04);}
	
  #define		LVDDT_0_MASK		(0xFF)
	#define		LVDDT_0_POS		  (0)

#define SET_REG_BITS(reg,regbit,value) ((reg) = (reg)&~(reg##_##regbit##_##MASK) | ((value) << (reg##_##regbit##_##POS)))               //设置多位寄存器


#define	CLEAR_REG_BITS(reg,regbit) ((reg) = (reg)&~(reg##_##regbit##_##MASK))                                                           //清除寄存器当前状态

#define SET_REG(reg,value)	((reg) = (value))                                                                                           //设置一位寄存器
#define GET_REG(reg)		(reg)

#endif
