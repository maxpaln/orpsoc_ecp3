#define hasTOE ((unsigned int) 0)
#define hasDDRB ((unsigned int) 0)
#define TOERX_LIST_entries ((unsigned int) 32)
#define MACRX_LIST_entries ((unsigned int) 64)
#define TSRX_LIST_entries ((unsigned int) 64)
#define TSTX_LIST_entries ((unsigned int) 32)
#define MACTX_LIST_entries ((unsigned int) 32)
#define TOETX_LIST_entries ((unsigned int) 32)
#ifndef __HOSTIFMAPPING_LNB_H_
#define __HOSTIFMAPPING_LNB_H_

#define FPGA_PHYS_BASE_CS0 0x93000000
#define FPGA_PHYS_SIZE_CS0 0x00100000
#define FPGA_KRNL_SIZE_CS0 0x00040000
#define DDR3A_PHYS_BASE 0x00000000
#define DDR3A_PHYS_SIZE 0x08000000
#define DDR3B_PHYS_BASE 0x08000000
#define DDR3B_PHYS_SIZE 0x08000000

#define TYPE_SRVR 1
#define TYPE_BE 2
#define FPGA_TYPE TYPE_SRVR
#define FPGA_BUILD 569

#define ORPSOC_BUILD 13

// --------------------------------------------------------------------------------
// -- FPGA header file generated on: Tue Dec 01 13:31:32 2015
// -- hostIfPackage...
// -------------------------------------------------------------------------------- 
// -- Project: TDX 
// -- Target: SC & BE 
// -- 
// -- Description: Host interface definitions 
// -- Inputs: 
// -- Output: 
// -- 
// -- Dependencies: 
// -------------------------------------------------------------------------------- 
// -- Created by: Michael S Friis 
// -- Copyright: (C) Triax A/S 2010 All Rights Reserved 
// -------------------------------------------------------------------------------- 
#define RegsDataWidth ((unsigned int) 16)		// -- Register width 
#define wbs_d_hostif_addr_width ((unsigned int) 20)		// -- 256 Kbyte 
#define regCsAwidth ((unsigned int) 7)		// -- host interface registers 
#define hostEBRaWidth ((unsigned int) 17)		// -- EBR only 
#define hostEBRdataWidth ((unsigned int) 32)		// -- EBR (and FIFO) only 
#define hostNCS0csWidth ((unsigned int) 29)		// -- number of EBR chip selects 
#define SA_CSR_BLOCK ((unsigned int) 0x1F800)		// -- Register block begin 
#define EA_CSR_BLOCK ((unsigned int) 0x1FFFF)		// -- Register block end 
// --------------------------------------------------------------------------------
// -- hostIfMapping...
// --------------------------------------------------------------------------------
#define FPGA_MAJOR 0
#define FPGA_MINOR 4
#define FPGA_BRANCH 0
#define FPGAREL0 ((unsigned int)(SA_CSR_BLOCK + 0x000))
#define _FPGAREL0 0x1F800
		// -- FPGA release number 
#define   RV_FPGAREL0 FPGA_TYPE*256+FPGA_MAJOR
#define   FPGAREL0_TYPE_MASK 0xFF00
#define   FPGAREL0_TYPE_SHIFT 8
#define   FPGAREL0_TYPE_SIZE 8

#define   FPGAREL0_MAJOR_MASK 0x00FF
#define   FPGAREL0_MAJOR_SHIFT 0
#define   FPGAREL0_MAJOR_SIZE 8

#define FPGAREL1 ((unsigned int)(SA_CSR_BLOCK + 0x004))
#define _FPGAREL1 0x1F804
		// -- FPGA release number 
#define   RV_FPGAREL1 FPGA_MINOR*256+FPGA_BRANCH
#define   FPGAREL1_MINOR_MASK 0xFF00
#define   FPGAREL1_MINOR_SHIFT 8
#define   FPGAREL1_MINOR_SIZE 8

#define   FPGAREL1_BRANCH_MASK 0x00FF
#define   FPGAREL1_BRANCH_SHIFT 0
#define   FPGAREL1_BRANCH_SIZE 8

#define FPGABUILD ((unsigned int)(SA_CSR_BLOCK + 0x008))
#define _FPGABUILD 0x1F808
		// -- Running FPGA build number 
#define   RV_FPGABUILD FPGA_BUILD
#define   FPGABUILD_MASK 0xFFFF
#define   FPGABUILD_SHIFT 0
#define   FPGABUILD_SIZE 16

#define   FPGABUILD_TEST  0x8000
#define   FPGABUILD_TEST_SHIFT 15		// -- If "1" this is a test build 
#define ORPSOCBUILD ((unsigned int)(SA_CSR_BLOCK + 0x00C))
#define _ORPSOCBUILD 0x1F80C
		// -- Running ORPSOC build number 
#define   RV_ORPSOCBUILD ORPSOC_BUILD
#define   ORPSOCBUILD_MASK 0xFFFF
#define   ORPSOCBUILD_SHIFT 0
#define   ORPSOCBUILD_SIZE 16

#define   ORPSOCBUILD_SOCTEST  0x8000
#define   ORPSOCBUILD_SOCTEST_SHIFT 15		// -- If "1" this is a test build 
#define WRITABLE_BEGIN ((unsigned int)(SA_CSR_BLOCK + 0x010))
#define _WRITABLE_BEGIN 0x1F810

#define CONFIG0 ((unsigned int)(SA_CSR_BLOCK + 0x010))
#define _CONFIG0 0x1F810
		// -- General command and status register 0 
#define   RV_CONFIG0 0x0047		// -- reset/default is 4 wb_clk for writes and 7 wb_clk for reads 
#define   CONFIG0_MASK 0xFFFFFFFF		// -- * 
#define   CONFIG0_SHIFT 0
#define   CONFIG0_SIZE 32

#define   CONFIG0_RDACKDELAY_MASK 0x000F		// -- host interface ACK delay (n/a) 
#define   CONFIG0_RDACKDELAY_SHIFT 0
#define   CONFIG0_RDACKDELAY_SIZE 4

#define   CONFIG0_WRACKDELAY_MASK 0x00F0		// -- host interface ACK delay (n/a) 
#define   CONFIG0_WRACKDELAY_SHIFT 4
#define   CONFIG0_WRACKDELAY_SIZE 4

#define   CONFIG0_RESETTRIG 0xABBAACDC		// -- write this value to cause reset w/out FPGA reload but with code reload 
#define   CONFIG0_OR1KRSTTRIG 0x50F750F7		// -- write this value to cause reset of CPU only 
#define   CONFIG0_RESETALL 0x0A110A11		// -- write this value to cause reset of both 
#define CONFIG1 ((unsigned int)(SA_CSR_BLOCK + 0x014))
#define _CONFIG1 0x1F814
		// -- TDB 
#define   RV_CONFIG1 0x8		// -- Lower 8 bits NOT VALID 
#define   CONFIG1_RFPWREN  0x8000
#define   CONFIG1_RFPWREN_SHIFT 15		// -- '1' = RF power enable 
#define   CONFIG1_FPGA_RELOAD  0x4000
#define   CONFIG1_FPGA_RELOAD_SHIFT 14		// -- '1' = Reload FPGA 
#define   CONFIG1_PWROF2NUMBUF_MASK 0x0F00		// -- Number of available stream buffers 
#define   CONFIG1_PWROF2NUMBUF_SHIFT 8
#define   CONFIG1_PWROF2NUMBUF_SIZE 4

#define   CONFIG1_DDRB  0x0080
#define   CONFIG1_DDRB_SHIFT 7		// -- '1' = R-only If '1' has DDRB 
#define   CONFIG1_TOE  0x0040
#define   CONFIG1_TOE_SHIFT 6		// -- '1' = R-only If '1' has TOE 
#define   CONFIG1_NUMMAC_MASK 0x0007		// -- Number of MAC interface (range 0 to 7) 
#define   CONFIG1_NUMMAC_SHIFT 0
#define   CONFIG1_NUMMAC_SIZE 3

#define WATCHDOG ((unsigned int)(SA_CSR_BLOCK + 0x018))
#define _WATCHDOG 0x1F818
		// -- Watchdog control 
#define   RV_WATCHDOG 0x0000		// -- disable out of reset for now 
#define   WATCHDOG_ACTION_MASK 0xC000		// -- Action to take on timeout (00 10 & 11) all cause reload 
#define   WATCHDOG_ACTION_SHIFT 14
#define   WATCHDOG_ACTION_SIZE 2

#define   WATCHDOG_ACT_RELOAD  0x8000
#define   WATCHDOG_ACT_RELOAD_SHIFT 15		// -- '1' = Reload FPGA & Linux images on timeout 
#define   WATCHDOG_ACT_CPURESET  0x4000
#define   WATCHDOG_ACT_CPURESET_SHIFT 14		// -- '1' with ACT_RELOAD = '0' = Reset CPU (causes reload of Linux image) on timeout 
#define   WATCHDOG_BITES_MASK 0x0700		// -- Number of times the watchdog has timed out (range 0 to 7) 
#define   WATCHDOG_BITES_SHIFT 8
#define   WATCHDOG_BITES_SIZE 3

#define   WATCHDOG_WDTIMEOUT_MASK 0x003F		// -- New (or current) timeout until watchdog bites (range 0 to 63) 
#define   WATCHDOG_WDTIMEOUT_SHIFT 0
#define   WATCHDOG_WDTIMEOUT_SIZE 6

#define   WATCHDOG_UNLOCK 0xEA7D0661		// -- write to WATCHDOG to unlock followed by new timeout in seconds 
#define BOOTCFG ((unsigned int)(SA_CSR_BLOCK + 0x01C))
#define _BOOTCFG 0x1F81C
		// -- Boot image address locations 
#define   RV_BOOTCFG 0x20A8
#define   BOOTCFG_PRIMARY_MASK 0xFF00		// -- Upper 8 bits (64K banks) of SPI primary image address (currently 0x20_0000) 
#define   BOOTCFG_PRIMARY_SHIFT 8
#define   BOOTCFG_PRIMARY_SIZE 8

#define   BOOTCFG_FACTORY_MASK 0x00FF		// -- Upper 8 bits (64K banks) of SPI Factory image address (currently 0xA8_0000) 
#define   BOOTCFG_FACTORY_SHIFT 0
#define   BOOTCFG_FACTORY_SIZE 8

#define GBCR0 ((unsigned int)(SA_CSR_BLOCK + 0x020))
#define _GBCR0 0x1F820
		// -- Gbit interface control register 0 
#define   RV_GBCR0 0x0000		// -- Disable MAC A out of reset 
#define   GBCR0_PHY_RSTN  0x8000
#define   GBCR0_PHY_RSTN_SHIFT 15
#define   GBCR0_BCASTEN_MASK 0x0300
#define   GBCR0_BCASTEN_SHIFT 8
#define   GBCR0_BCASTEN_SIZE 2

#define   GBCR0_PCSEN_MASK 0x0003
#define   GBCR0_PCSEN_SHIFT 0
#define   GBCR0_PCSEN_SIZE 2

#define GBSR0 ((unsigned int)(SA_CSR_BLOCK + 0x024))
#define _GBSR0 0x1F824
		// -- Gbit interface status register 0 
#define   RV_GBSR0 0x0000
#define   GBSR0_SIGDET_MASK 0x00FF
#define   GBSR0_SIGDET_SHIFT 0
#define   GBSR0_SIGDET_SIZE 8

#define   GBSR0_ANCMPLT_MASK 0xFF00
#define   GBSR0_ANCMPLT_SHIFT 8
#define   GBSR0_ANCMPLT_SIZE 8

#define GBSR1 ((unsigned int)(SA_CSR_BLOCK + 0x028))
#define _GBSR1 0x1F828
		// -- Gbit interface status register 1 
#define   RV_GBSR1 0x0000
#define   GBSR1_CONGESTION_MASK 0xFF00
#define   GBSR1_CONGESTION_SHIFT 8
#define   GBSR1_CONGESTION_SIZE 8

#define   GBSR1_CONGESTIONB_MASK 0xF000
#define   GBSR1_CONGESTIONB_SHIFT 12
#define   GBSR1_CONGESTIONB_SIZE 4

#define   GBSR1_CONGESTIONA_MASK 0x0F00
#define   GBSR1_CONGESTIONA_SHIFT 8
#define   GBSR1_CONGESTIONA_SIZE 4

#define   GBSR1_RXERR_MASK 0x00FF
#define   GBSR1_RXERR_SHIFT 0
#define   GBSR1_RXERR_SIZE 8

#define   GBSR1_RXERRB_MASK 0x00F0
#define   GBSR1_RXERRB_SHIFT 4
#define   GBSR1_RXERRB_SIZE 4

#define   GBSR1_RXERRA_MASK 0x000F
#define   GBSR1_RXERRA_SHIFT 0
#define   GBSR1_RXERRA_SIZE 4

#define GBINIT0 ((unsigned int)(SA_CSR_BLOCK + 0x02C))
#define _GBINIT0 0x1F82C
		// -- Gbit interface MAC header ROM address and Data 
#define   RV_GBINIT0 0x0000
#define   GBINIT0_RXROMADDR_MASK 0x3F00
#define   GBINIT0_RXROMADDR_SHIFT 8
#define   GBINIT0_RXROMADDR_SIZE 6

#define   GBINIT0_TXROMADDR_MASK 0x3F00
#define   GBINIT0_TXROMADDR_SHIFT 8
#define   GBINIT0_TXROMADDR_SIZE 6

#define   GBINIT0_ROMDATA_MASK 0x00FF
#define   GBINIT0_ROMDATA_SHIFT 0
#define   GBINIT0_ROMDATA_SIZE 8

#define GBINIT1 ((unsigned int)(SA_CSR_BLOCK + 0x030))
#define _GBINIT1 0x1F830
		// -- Gbit interface MAC header ROM select lines 
#define   RV_GBINIT1 0x0000
#define   GBINIT1_RXROM_MASK 0xFF00		// -- RX verification write lines 
#define   GBINIT1_RXROM_SHIFT 8
#define   GBINIT1_RXROM_SIZE 8

#define   GBINIT1_TXROM_MASK 0x00FF		// -- TX header data write lines 
#define   GBINIT1_TXROM_SHIFT 0
#define   GBINIT1_TXROM_SIZE 8

#define RXCSR ((unsigned int)(SA_CSR_BLOCK + 0x034))
#define _RXCSR 0x1F834
		// -- RX TCP alias for all xxxRXCSR bit definitions 
#define   RXCSR_RXSRBF  0x8000
#define   RXCSR_RXSRBF_SHIFT 15
#define   RXCSR_PKTRXCLR  0x1000
#define   RXCSR_PKTRXCLR_SHIFT 12
#define   RXCSR_PKTRXRDY  0x0400
#define   RXCSR_PKTRXRDY_SHIFT 10
#define   RXCSR_RXSRBE  0x0200
#define   RXCSR_RXSRBE_SHIFT 9
#define   RXCSR_PKTRXERR  0x0100
#define   RXCSR_PKTRXERR_SHIFT 8		// -- FIFOwrtError or FIFOrdError or PKTTYPEerror or SRCerror 
#define   RXCSR_PKTRXRDYIE  0x0040
#define   RXCSR_PKTRXRDYIE_SHIFT 6
#define   RXCSR_RXSRBEIE  0x0020
#define   RXCSR_RXSRBEIE_SHIFT 5
#define   RXCSR_PKTRXERRIE  0x0010
#define   RXCSR_PKTRXERRIE_SHIFT 4
#define   RXCSR_PKTRXRDYIF  0x0004
#define   RXCSR_PKTRXRDYIF_SHIFT 2
#define   RXCSR_RXSRBEIF  0x0002
#define   RXCSR_RXSRBEIF_SHIFT 1
#define   RXCSR_PKTRXERRIF  0x0001
#define   RXCSR_PKTRXERRIF_SHIFT 0
#define   RXCSR_PKTIE_MASK 0x00F0
#define   RXCSR_PKTIE_SHIFT 4
#define   RXCSR_PKTIE_SIZE 4

#define   RXCSR_PKTIF_MASK 0x000F
#define   RXCSR_PKTIF_SHIFT 0
#define   RXCSR_PKTIF_SIZE 4

#define TOERXCSR ((unsigned int)(SA_CSR_BLOCK + 0x034))
#define _TOERXCSR 0x1F834
		// -- RX TCP control & status register = RXCSR 
#define   RV_TCPRXCSR 0x0000
#define MACRXCSR ((unsigned int)(SA_CSR_BLOCK + 0x038))
#define _MACRXCSR 0x1F838
		// -- RX MAC control & status register = RXCSR + 1 
#define   RV_MACRXCSR 0x0000
#define TSRXCSR ((unsigned int)(SA_CSR_BLOCK + 0x03C))
#define _TSRXCSR 0x1F83C
		// -- RX TS control & status register = RXCSR + 2 
#define   RV_TSRXCSR 0x0000
#define MACTXCSR ((unsigned int)(SA_CSR_BLOCK + 0x040))
#define _MACTXCSR 0x1F840
		// -- TX MAC control & status register = RXCSR + 3 
#define   RV_MACTXCSR 0x0000
#define TSTXCSR ((unsigned int)(SA_CSR_BLOCK + 0x044))
#define _TSTXCSR 0x1F844
		// -- TX TS control & status register = RXCSR + 4 
#define   RV_TSTXCSR 0x0000
#define TOETXCSR ((unsigned int)(SA_CSR_BLOCK + 0x048))
#define _TOETXCSR 0x1F848
		// -- TX TOE control & status register = RXCSR + 5 
#define   RV_TOETXCSR 0x0000
#define SRFIFOERR0 ((unsigned int)(SA_CSR_BLOCK + 0x04C))
#define _SRFIFOERR0 0x1F84C
		// -- SR FIFO error flag register 0 
#define   SRFIFOERR0_WRT_ERR_MASK 0xFF00		// -- WRT to full FIFO 
#define   SRFIFOERR0_WRT_ERR_SHIFT 8
#define   SRFIFOERR0_WRT_ERR_SIZE 8

#define   SRFIFOERR0_RD_ERR_MASK 0x00FF		// -- RD from empty FIFO 
#define   SRFIFOERR0_RD_ERR_SHIFT 0
#define   SRFIFOERR0_RD_ERR_SIZE 8

#define SRFIFOERR1 ((unsigned int)(SA_CSR_BLOCK + 0x050))
#define _SRFIFOERR1 0x1F850
		// -- SR FIFO error flag register 0 
#define   SRFIFOERR1_PKTTYPE_ERR_MASK 0xFF00		// -- Wrong packettype (currently only MAC SR) 
#define   SRFIFOERR1_PKTTYPE_ERR_SHIFT 8
#define   SRFIFOERR1_PKTTYPE_ERR_SIZE 8

#define   SRFIFOERR1_SRC_ERR_MASK 0x00FF		// -- Wrong source (currently only MAC SR) 
#define   SRFIFOERR1_SRC_ERR_SHIFT 0
#define   SRFIFOERR1_SRC_ERR_SIZE 8

#define IRQ6IE ((unsigned int)(SA_CSR_BLOCK + 0x054))
#define _IRQ6IE 0x1F854
		// -- * IRQ6 (interrupt 6) interrupt enable register 
#define   RV_IRQ6IE 0x0000
#define   IRQ6IE_FEACTIE  0x8000
#define   IRQ6IE_FEACTIE_SHIFT 15
#define   IRQ6IE_FESYNCIE  0x4000
#define   IRQ6IE_FESYNCIE_SHIFT 14
#define   IRQ6IE_FELOCKIE  0x2000
#define   IRQ6IE_FELOCKIE_SHIFT 13
#define   IRQ6IE_LINKIE  0x1000
#define   IRQ6IE_LINKIE_SHIFT 12
#define   IRQ6IE_ANCMPLTIE  0x0800
#define   IRQ6IE_ANCMPLTIE_SHIFT 11
#define   IRQ6IE_FEFRMIE  0x0100
#define   IRQ6IE_FEFRMIE_SHIFT 8
#define   IRQ6IE_FEIRQIE  0x0080
#define   IRQ6IE_FEIRQIE_SHIFT 7
#define   IRQ6IE_MDIOIE  0x0020
#define   IRQ6IE_MDIOIE_SHIFT 5
#define   IRQ6IE_NOSTREAMIE  0x0010
#define   IRQ6IE_NOSTREAMIE_SHIFT 4		// -- no packets for 100 ms 
#define   IRQ6IE_CONGESTIE  0x0008
#define   IRQ6IE_CONGESTIE_SHIFT 3
#define   IRQ6IE_SIIERRIE  0x0004
#define   IRQ6IE_SIIERRIE_SHIFT 2
#define   IRQ6IE_I2CMSTRIE  0x0002
#define   IRQ6IE_I2CMSTRIE_SHIFT 1
#define MDIOCSR ((unsigned int)(SA_CSR_BLOCK + 0x058))
#define _MDIOCSR 0x1F858

#define   RV_MDIOCSR 0x8000		// -- enable out of reset 
#define   MDIOCSR_MDIO_en  0x8000
#define   MDIOCSR_MDIO_en_SHIFT 15		// -- MDIO enable 
#define   MDIOCSR_MDIO_OP  0x4000
#define   MDIOCSR_MDIO_OP_SHIFT 14		// -- MDIO OP code 
#define   MDIOCSR_MDIO_Req  0x2000
#define   MDIOCSR_MDIO_Req_SHIFT 13		// -- MDIO transmission request 
#define   MDIOCSR_MDIO_PHY_AD_MASK 0x1F00		// -- 5 bit physical layer address 
#define   MDIOCSR_MDIO_PHY_AD_SHIFT 8
#define   MDIOCSR_MDIO_PHY_AD_SIZE 5

#define   MDIOCSR_MDIO_done  0x0020
#define   MDIOCSR_MDIO_done_SHIFT 5		// -- MDIO tranfer done indicator 
#define   MDIOCSR_MDIO_REG_AD_MASK 0x001F		// -- 5 bit individual register address 
#define   MDIOCSR_MDIO_REG_AD_SHIFT 0
#define   MDIOCSR_MDIO_REG_AD_SIZE 5

#define MDIOTXD ((unsigned int)(SA_CSR_BLOCK + 0x05C))
#define _MDIOTXD 0x1F85C
		// -- The data to be written on MDIO 
#define MDIORXD ((unsigned int)(SA_CSR_BLOCK + 0x060))
#define _MDIORXD 0x1F860
		// -- The data read from MDIO 
#define IRQ6SR ((unsigned int)(SA_CSR_BLOCK + 0x064))
#define _IRQ6SR 0x1F864
		// -- * IRQ6 interrupt status register 
#define   RV_IRQ6SR 0x0000
#define   IRQ6SR_FEACTIF  0x8000
#define   IRQ6SR_FEACTIF_SHIFT 15		// -- change detected 
#define   IRQ6SR_FESYNCIF  0x4000
#define   IRQ6SR_FESYNCIF_SHIFT 14		// -- change detected 
#define   IRQ6SR_FELOCKIF  0x2000
#define   IRQ6SR_FELOCKIF_SHIFT 13		// -- change detected 
#define   IRQ6SR_LINKIF  0x1000
#define   IRQ6SR_LINKIF_SHIFT 12		// -- change detected 
#define   IRQ6SR_ANCMPLTIF  0x0800
#define   IRQ6SR_ANCMPLTIF_SHIFT 11		// -- change detected 
#define   IRQ6SR_FEFRMIF  0x0100
#define   IRQ6SR_FEFRMIF_SHIFT 8
#define   IRQ6SR_FEIRQIF  0x0080
#define   IRQ6SR_FEIRQIF_SHIFT 7		// -- 
#define   IRQ6SR_MDIOIF  0x0020
#define   IRQ6SR_MDIOIF_SHIFT 5		// -- 
#define   IRQ6SR_NOSTREAMIF  0x0010
#define   IRQ6SR_NOSTREAMIF_SHIFT 4		// -- 
#define   IRQ6SR_CONGESTIF  0x0008
#define   IRQ6SR_CONGESTIF_SHIFT 3
#define   IRQ6SR_SIIERRIF  0x0004
#define   IRQ6SR_SIIERRIF_SHIFT 2		// -- 
#define   IRQ6SR_I2CMSTRIF  0x0002
#define   IRQ6SR_I2CMSTRIF_SHIFT 1		// -- 
#define TXCSR0 ((unsigned int)(SA_CSR_BLOCK + 0x068))
#define _TXCSR0 0x1F868
		// -- IP trigger and write (destination) mask (PAIR with IPCSR0) 
#define   RV_TXCSR0 0x0000
#define   TXCSR0_TXSTART  0x8000
#define   TXCSR0_TXSTART_SHIFT 15		// -- Send packet in buffer as MAC TS/UDP/IP/MAC or TCP payload packet 
#define   TXCSR0_TXPKTTYPE_MASK 0x7000		// -- Packet type (MAC TCP TS ) 
#define   TXCSR0_TXPKTTYPE_SHIFT 12
#define   TXCSR0_TXPKTTYPE_SIZE 3

#define   TXCSR0_EMPTYRTP  0x0800
#define   TXCSR0_EMPTYRTP_SHIFT 11		// -- send empty TS payload 
#define   TXCSR0_WRTMASKBE  0x0400
#define   TXCSR0_WRTMASKBE_SHIFT 10		// -- write mask FIFO empty 
#define   TXCSR0_PKTWRTMASK_MASK 0x00FF
#define   TXCSR0_PKTWRTMASK_SHIFT 0
#define   TXCSR0_PKTWRTMASK_SIZE 8

#define TXCSR1 ((unsigned int)(SA_CSR_BLOCK + 0x06C))
#define _TXCSR1 0x1F86C
		// -- IP trigger and write (destination) mask (PAIR with IPCSR0) 
#define   TXCSR1_PKTTXCLR  0x2000
#define   TXCSR1_PKTTXCLR_SHIFT 13
#define   TXCSR1_PKTTXBE  0x0800
#define   TXCSR1_PKTTXBE_SHIFT 11
#define   TXCSR1_PKTTXERR  0x0200
#define   TXCSR1_PKTTXERR_SHIFT 9
#define   TXCSR1_PKTTXBEIE  0x0080
#define   TXCSR1_PKTTXBEIE_SHIFT 7
#define   TXCSR1_PKTTXERRIE  0x0020
#define   TXCSR1_PKTTXERRIE_SHIFT 5
#define   TXCSR1_PKTTXBEIF  0x0008
#define   TXCSR1_PKTTXBEIF_SHIFT 3
#define   TXCSR1_PKTTXERRIF  0x0002
#define   TXCSR1_PKTTXERRIF_SHIFT 1
#define BUFMGRCR ((unsigned int)(SA_CSR_BLOCK + 0x070))
#define _BUFMGRCR 0x1F870
		// -- IPIO BE IPO configuration 
#define   RV_BUFMGRCR 0x0000
#define   BUFMGRCR_MGRTXEN  0x8000
#define   BUFMGRCR_MGRTXEN_SHIFT 15		// -- Enable buffer manager TX (to GbE or TOE) 
#define   BUFMGRCR_MGRRXEN  0x4000
#define   BUFMGRCR_MGRRXEN_SHIFT 14		// -- Enable buffer manager RX (from TS) 
#define   BUFMGRCR_TSOMTU_MASK 0x0007		// -- Not implemented : number of TS packets in one IP packet (Legal values are: 1 - 7) 
#define   BUFMGRCR_TSOMTU_SHIFT 0
#define   BUFMGRCR_TSOMTU_SIZE 3

#define TSICR0 ((unsigned int)(SA_CSR_BLOCK + 0x074))
#define _TSICR0 0x1F874
		// -- TSI0 to TSI15 enable 
#define   RV_TSICR0 0xFFFF
#define   TSICR0_MASK 0xFFFF
#define   TSICR0_SHIFT 0
#define   TSICR0_SIZE 16

#define TSICR1 ((unsigned int)(SA_CSR_BLOCK + 0x078))
#define _TSICR1 0x1F878
		// -- TSI0 to TSI15 EIT disable (default = disable for SAT>IP) 
#define   RV_TSICR1 0x0000
#define   TSICR1_MASK 0xFFFF
#define   TSICR1_SHIFT 0
#define   TSICR1_SIZE 16

#define TSICR2 ((unsigned int)(SA_CSR_BLOCK + 0x07C))
#define _TSICR2 0x1F87C
		// -- TSI0 to TSI15: set to '1' to disable TS timing recovery 
#define   RV_TSICR2 0x0000
#define   TSICR2_MASK 0xFFFF
#define   TSICR2_SHIFT 0
#define   TSICR2_SIZE 16

#define TSICR3 ((unsigned int)(SA_CSR_BLOCK + 0x080))
#define _TSICR3 0x1F880
		// -- TSI0 to TSI15: set to '1' to extend LOCK tolerance 
#define   RV_TSICR3 0x0000		// -- default is TIGHT (+/- 24 ns) 
#define   TSICR3_MASK 0xFFFF
#define   TSICR3_SHIFT 0
#define   TSICR3_SIZE 16

#define TSISR0 ((unsigned int)(SA_CSR_BLOCK + 0x084))
#define _TSISR0 0x1F884
		// -- TSI 0-15 ACTIVITY status (latched) 
#define   RV_TSISR0 0x0000
#define   TSISR0_MASK 0xFFFF
#define   TSISR0_SHIFT 0
#define   TSISR0_SIZE 16

#define TSISR1 ((unsigned int)(SA_CSR_BLOCK + 0x088))
#define _TSISR1 0x1F888
		// -- FE framing error 
#define   RV_TSISR1 0x0000
#define   TSISR1_MASK 0xFFFF
#define   TSISR1_SHIFT 0
#define   TSISR1_SIZE 16

#define TSISR2 ((unsigned int)(SA_CSR_BLOCK + 0x08C))
#define _TSISR2 0x1F88C
		// -- TSI 0-15 SYNCERR status (latched) 
#define   RV_TSISR2 0x0000
#define   TSISR2_MASK 0xFFFF
#define   TSISR2_SHIFT 0
#define   TSISR2_SIZE 16

#define TSISR3 ((unsigned int)(SA_CSR_BLOCK + 0x090))
#define _TSISR3 0x1F890
		// -- TSI 0-15 PCR rate lock status 
#define   RV_TSISR3 0x0000
#define   TSISR3_MASK 0xFFFF
#define   TSISR3_SHIFT 0
#define   TSISR3_SIZE 16

#define FESR ((unsigned int)(SA_CSR_BLOCK + 0x094))
#define _FESR 0x1F894
		// -- Front end Status Register (hardware connects directly to bit(s)) 
#define   RV_FESR 0x0000
#define   FESR_MASK 0xFFFF
#define   FESR_SHIFT 0
#define   FESR_SIZE 16

#define FEIE ((unsigned int)(SA_CSR_BLOCK + 0x098))
#define _FEIE 0x1F898
		// -- Front end Interrupt Enable 
#define   RV_FEIE 0x0000
#define   FEIE_MASK 0xFFFF
#define   FEIE_SHIFT 0
#define   FEIE_SIZE 16

#define FEISRIF ((unsigned int)(SA_CSR_BLOCK + 0x09C))
#define _FEISRIF 0x1F89C
		// -- Front end Interrupt Flags (negative edge) 
#define   RV_FEISRIF 0x0000
#define   FEISRIF_MASK 0xFFFF
#define   FEISRIF_SHIFT 0
#define   FEISRIF_SIZE 16

#define SCHDLEN ((unsigned int)(SA_CSR_BLOCK + 0x0A0))
#define _SCHDLEN 0x1F8A0
		// -- EIT actual TS schedule enable for FE0-FE15 
#define   RV_SCHDLEN 0xFFFF		// -- defaults to all enable 
#define   SCHDLEN_MASK 0xFFFF
#define   SCHDLEN_SHIFT 0
#define   SCHDLEN_SIZE 16

#define EITPFEN ((unsigned int)(SA_CSR_BLOCK + 0x0A4))
#define _EITPFEN 0x1F8A4
		// -- EIT actual TS present/following enable for FE0-FE15 
#define   RV_EITPFEN 0xFFFF		// -- defaults to all enable 
#define   EITPFEN_MASK 0xFFFF
#define   EITPFEN_SHIFT 0
#define   EITPFEN_SIZE 16

#define EITFSMSR ((unsigned int)(SA_CSR_BLOCK + 0x0A8))
#define _EITFSMSR 0x1F8A8
		// -- EIT FSM not IDLE for 10ms 
#define   EITFSMSR_MASK 0xFFFF
#define   EITFSMSR_SHIFT 0
#define   EITFSMSR_SIZE 16

#define EITBUFSR ((unsigned int)(SA_CSR_BLOCK + 0x0AC))
#define _EITBUFSR 0x1F8AC
		// -- FIFO error detected (FE0-15 only) 
#define   EITBUFSR_MASK 0xFFFF
#define   EITBUFSR_SHIFT 0
#define   EITBUFSR_SIZE 16

#define PIDCTRL ((unsigned int)(SA_CSR_BLOCK + 0x0B0))
#define _PIDCTRL 0x1F8B0
		// -- PID mapping control register 
#define   RV_PIDCTRL 0x0000
#define   PIDCTRL_WCARDEN3  0x8000
#define   PIDCTRL_WCARDEN3_SHIFT 15		// -- enable "All PID from TS/IP" wildcard 
#define   PIDCTRL_WCARDEN2  0x4000
#define   PIDCTRL_WCARDEN2_SHIFT 14
#define   PIDCTRL_WCARDEN1  0x2000
#define   PIDCTRL_WCARDEN1_SHIFT 13
#define   PIDCTRL_WCARDEN0  0x1000
#define   PIDCTRL_WCARDEN0_SHIFT 12
#define   PIDCTRL_REMAPEN3  0x0800
#define   PIDCTRL_REMAPEN3_SHIFT 11
#define   PIDCTRL_REMAPEN2  0x0400
#define   PIDCTRL_REMAPEN2_SHIFT 10
#define   PIDCTRL_REMAPEN1  0x0200
#define   PIDCTRL_REMAPEN1_SHIFT 9
#define   PIDCTRL_REMAPEN0  0x0100
#define   PIDCTRL_REMAPEN0_SHIFT 8
#define   PIDCTRL_HPIDMAPSEL3  0x0080
#define   PIDCTRL_HPIDMAPSEL3_SHIFT 7
#define   PIDCTRL_HPIDMAPSEL2  0x0040
#define   PIDCTRL_HPIDMAPSEL2_SHIFT 6
#define   PIDCTRL_HPIDMAPSEL1  0x0020
#define   PIDCTRL_HPIDMAPSEL1_SHIFT 5
#define   PIDCTRL_HPIDMAPSEL0  0x0010
#define   PIDCTRL_HPIDMAPSEL0_SHIFT 4
#define   PIDCTRL_PIDMAPSEL3  0x0008
#define   PIDCTRL_PIDMAPSEL3_SHIFT 3		// -- previously PIDMAP3 
#define   PIDCTRL_PIDMAPSEL2  0x0004
#define   PIDCTRL_PIDMAPSEL2_SHIFT 2		// -- previously PIDMAP2 
#define   PIDCTRL_PIDMAPSEL1  0x0002
#define   PIDCTRL_PIDMAPSEL1_SHIFT 1		// -- previously PIDMAP1 
#define   PIDCTRL_PIDMAPSEL0  0x0001
#define   PIDCTRL_PIDMAPSEL0_SHIFT 0		// -- previously PIDMAP0 
#define SIDCTRL ((unsigned int)(SA_CSR_BLOCK + 0x0B4))
#define _SIDCTRL 0x1F8B4
		// -- SID mapping control register 
#define   RV_SIDCTRL 0x0000		// -- default is disabled for SAT>IP 
#define   SIDCTRL_EITRATE_MASK 0xFF00		// -- Current bandwidth used by EIT output in 0 1 Mbit/s increments 
#define   SIDCTRL_EITRATE_SHIFT 8
#define   SIDCTRL_EITRATE_SIZE 8

#define   SIDCTRL_EITCFG_MASK 0x00F0
#define   SIDCTRL_EITCFG_SHIFT 4
#define   SIDCTRL_EITCFG_SIZE 4

#define   SIDCTRL_NO_EXTEVENT  0x0080
#define   SIDCTRL_NO_EXTEVENT_SHIFT 7		// -- if set to “1” all extended_event_descriptors are discarded 
#define   SIDCTRL_NO_SHORTEVENT  0x0040
#define   SIDCTRL_NO_SHORTEVENT_SHIFT 6		// -- if set to “1” all short_event_descriptor text fields are discarded leaving only event name 
#define   SIDCTRL_PF_FULLTXT  0x0020
#define   SIDCTRL_PF_FULLTXT_SHIFT 5		// -- if set to “1” present/following events always have full EIT This setting overrides NO_EXTEVENT and NO_SHORTEVENT 
#define   SIDCTRL_SCHDLPUNCH  0x0010
#define   SIDCTRL_SCHDLPUNCH_SHIFT 4		// -- if set to “1” punch out schedule events 16 sec then events then 16s then 
#define   SIDCTRL_SCHDLACT0  0x0002
#define   SIDCTRL_SCHDLACT0_SHIFT 1
#define   SIDCTRL_EITACT0  0x0001
#define   SIDCTRL_EITACT0_SHIFT 0
#define SIICSR0 ((unsigned int)(SA_CSR_BLOCK + 0x0B8))
#define _SIICSR0 0x1F8B8
		// -- SII control and status register 0 
#define   RV_SIICSR0 0x0000
#define   SIICSR0_SIIRDY  0x8000
#define   SIICSR0_SIIRDY_SHIFT 15
#define   SIICSR0_SIIERR  0x4000
#define   SIICSR0_SIIERR_SHIFT 14
#define   SIICSR0_TXSIO  0x2000
#define   SIICSR0_TXSIO_SHIFT 13
#define   SIICSR0_DSRERR  0x1000
#define   SIICSR0_DSRERR_SHIFT 12
#define   SIICSR0_SIIRDYIE  0x0800
#define   SIICSR0_SIIRDYIE_SHIFT 11
#define   SIICSR0_SIOIE  0x0200
#define   SIICSR0_SIOIE_SHIFT 9
#define   SIICSR0_SIIRDYIF  0x0080
#define   SIICSR0_SIIRDYIF_SHIFT 7
#define   SIICSR0_SIOIF  0x0020
#define   SIICSR0_SIOIF_SHIFT 5
#define   SIICSR0_FIQDSR  0x0008
#define   SIICSR0_FIQDSR_SHIFT 3
#define   SIICSR0_SIVCCLR  0x0004
#define   SIICSR0_SIVCCLR_SHIFT 2
#define   SIICSR0_SIICLR  0x0002
#define   SIICSR0_SIICLR_SHIFT 1
#define   SIICSR0_VCHKEN  0x0001
#define   SIICSR0_VCHKEN_SHIFT 0
#define SIORATE ((unsigned int)(SA_CSR_BLOCK + 0x0BC))
#define _SIORATE 0x1F8BC
		// -- SII control and status register 0 
#define   RV_SIORATE 0x0000
#define   SIORATE_MASK 0xFFFF
#define   SIORATE_SHIFT 0
#define   SIORATE_SIZE 16

#define SIICR0 ((unsigned int)(SA_CSR_BLOCK + 0x0C0))
#define _SIICR0 0x1F8C0
		// -- SII control register 0 (BE) 
#define   RV_SIICR0 0x0000
#define   SIICR0_NITEN1  0x4000
#define   SIICR0_NITEN1_SHIFT 14
#define   SIICR0_PATEN1  0x2000
#define   SIICR0_PATEN1_SHIFT 13
#define   SIICR0_CATEN1  0x1000
#define   SIICR0_CATEN1_SHIFT 12
#define   SIICR0_PMTEN1  0x0800
#define   SIICR0_PMTEN1_SHIFT 11
#define   SIICR0_TDTEN1  0x0400
#define   SIICR0_TDTEN1_SHIFT 10
#define   SIICR0_RSTEN1  0x0200
#define   SIICR0_RSTEN1_SHIFT 9
#define   SIICR0_SDTEN1  0x0100
#define   SIICR0_SDTEN1_SHIFT 8
#define   SIICR0_NITEN0  0x0040
#define   SIICR0_NITEN0_SHIFT 6
#define   SIICR0_PATEN0  0x0020
#define   SIICR0_PATEN0_SHIFT 5
#define   SIICR0_CATEN0  0x0010
#define   SIICR0_CATEN0_SHIFT 4
#define   SIICR0_PMTEN0  0x0008
#define   SIICR0_PMTEN0_SHIFT 3
#define   SIICR0_TDTEN0  0x0004
#define   SIICR0_TDTEN0_SHIFT 2
#define   SIICR0_RSTEN0  0x0002
#define   SIICR0_RSTEN0_SHIFT 1
#define   SIICR0_SDTEN0  0x0001
#define   SIICR0_SDTEN0_SHIFT 0
#define SIICR1 ((unsigned int)(SA_CSR_BLOCK + 0x0C4))
#define _SIICR1 0x1F8C4
		// -- SII control register 1 (LINK/FE) 
#define   RV_SIICR1 0x0000
#define   SIICR1_NITEN3  0x4000
#define   SIICR1_NITEN3_SHIFT 14
#define   SIICR1_PATEN3  0x2000
#define   SIICR1_PATEN3_SHIFT 13
#define   SIICR1_CATEN3  0x1000
#define   SIICR1_CATEN3_SHIFT 12
#define   SIICR1_PMTEN3  0x0800
#define   SIICR1_PMTEN3_SHIFT 11
#define   SIICR1_TDTEN3  0x0400
#define   SIICR1_TDTEN3_SHIFT 10
#define   SIICR1_RSTEN3  0x0200
#define   SIICR1_RSTEN3_SHIFT 9
#define   SIICR1_SDTEN3  0x0100
#define   SIICR1_SDTEN3_SHIFT 8
#define   SIICR1_NITEN2  0x0040
#define   SIICR1_NITEN2_SHIFT 6
#define   SIICR1_PATEN2  0x0020
#define   SIICR1_PATEN2_SHIFT 5
#define   SIICR1_CATEN2  0x0010
#define   SIICR1_CATEN2_SHIFT 4
#define   SIICR1_PMTEN2  0x0008
#define   SIICR1_PMTEN2_SHIFT 3
#define   SIICR1_TDTEN2  0x0004
#define   SIICR1_TDTEN2_SHIFT 2
#define   SIICR1_RSTEN2  0x0002
#define   SIICR1_RSTEN2_SHIFT 1
#define   SIICR1_SDTEN2  0x0001
#define   SIICR1_SDTEN2_SHIFT 0
#define SIICR2 ((unsigned int)(SA_CSR_BLOCK + 0x0C4))
#define _SIICR2 0x1F8C4
		// -- SII control register 2 
#define   SIICR2_TSID_NWRK_ID_MASK 0x000F
#define   SIICR2_TSID_NWRK_ID_SHIFT 0
#define   SIICR2_TSID_NWRK_ID_SIZE 4

#define SIICR3 ((unsigned int)(SA_CSR_BLOCK + 0x0C4))
#define _SIICR3 0x1F8C4
		// -- SII control register 3 
#define   SIICR3_MASK 0xFFFF
#define   SIICR3_SHIFT 0
#define   SIICR3_SIZE 16

#define MACSR0 ((unsigned int)(SA_CSR_BLOCK + 0x0C8))
#define _MACSR0 0x1F8C8
		// -- Address and interface select for MAC status registers (same as GBINIT0) 
#define   MACSR0_MACSRCLR  0x4000
#define   MACSR0_MACSRCLR_SHIFT 14		// -- set to one to clear MACSEL all counters of selected interface(s) 
#define   MACSR0_MACTST  0x2000
#define   MACSR0_MACTST_SHIFT 13		// -- set to one to force read values 
#define   MACSR0_HOSTCLR  0x1000
#define   MACSR0_HOSTCLR_SHIFT 12		// -- set to one to clear host packet count (RX & TX) 
#define   MACSR0_MACSRA_MASK 0x0700		// -- error counter select 
#define   MACSR0_MACSRA_SHIFT 8
#define   MACSR0_MACSRA_SIZE 3

#define   MACSR0_MACSEL_MASK 0x00FF		// -- interface select 
#define   MACSR0_MACSEL_SHIFT 0
#define   MACSR0_MACSEL_SIZE 8

#define MACSR1 ((unsigned int)(SA_CSR_BLOCK + 0x0CC))
#define _MACSR1 0x1F8CC
		// -- MAC status register read data (same as GBINIT1) 
#define   MACSR1_MASK 0xFFFF		// -- Read data from MAC SR[MACSR0] 
#define   MACSR1_SHIFT 0
#define   MACSR1_SIZE 16

#define SRCONFIG ((unsigned int)(SA_CSR_BLOCK + 0x0D0))
#define _SRCONFIG 0x1F8D0
		// -- Status register configuration 
#define   RV_SRCONFIG 0x4000		// -- default is peak hold 
#define   SRCONFIG_CLRRATE  0x8000
#define   SRCONFIG_CLRRATE_SHIFT 15		// -- clear all TSRATEMAX and WCNTMAX peak hold registers 
#define   SRCONFIG_HOLD  0x4000
#define   SRCONFIG_HOLD_SHIFT 14		// -- hold indefinitedly until manually cleared 
#define   SRCONFIG_RATESEL_MASK 0x0007
#define   SRCONFIG_RATESEL_SHIFT 0
#define   SRCONFIG_RATESEL_SIZE 3

#define MACSRIE ((unsigned int)(SA_CSR_BLOCK + 0x0D4))
#define _MACSRIE 0x1F8D4
		// -- MAC status RX & TX error interrupt enable (not yet implemented) 
#define MACSRIF ((unsigned int)(SA_CSR_BLOCK + 0x0D8))
#define _MACSRIF 0x1F8D8
		// -- MAC status RX & TX error flags (will become interrupt flags) 
#define   MACSRIF_RXERRIF_MASK 0xFF00		// -- status flags for RX counters 
#define   MACSRIF_RXERRIF_SHIFT 8
#define   MACSRIF_RXERRIF_SIZE 8

#define   MACSRIF_TXERRIF_MASK 0x00FF		// -- status flags for TX counters 
#define   MACSRIF_TXERRIF_SHIFT 0
#define   MACSRIF_TXERRIF_SIZE 8

#define TCPEN ((unsigned int)(SA_CSR_BLOCK + 0x0DC))
#define _TCPEN 0x1F8DC
		// -- TCP (TOE) enable set to '1' to enable each TOE 
#define   TCPEN_TCPEN_MASK 0x01FF
#define   TCPEN_TCPEN_SHIFT 0
#define   TCPEN_TCPEN_SIZE 9

#define TCPRESET ((unsigned int)(SA_CSR_BLOCK + 0x0E0))
#define _TCPRESET 0x1F8E0
		// -- Connection reset set to '1' to reset connection 
#define   TCPRESET_CONRST_MASK 0x01FF
#define   TCPRESET_CONRST_SHIFT 0
#define   TCPRESET_CONRST_SIZE 9

#define TCPCONNECTED ((unsigned int)(SA_CSR_BLOCK + 0x0E4))
#define _TCPCONNECTED 0x1F8E4
		// -- Connection status 
#define   TCPCONNECTED_CONNECTED_MASK 0x01FF		// -- '1' = 3-way handshake completed 
#define   TCPCONNECTED_CONNECTED_SHIFT 0
#define   TCPCONNECTED_CONNECTED_SIZE 9

#define TCPCONNIF ((unsigned int)(SA_CSR_BLOCK + 0x0E8))
#define _TCPCONNIF 0x1F8E8
		// -- Connection status interrupt flag 
#define   TCPCONNIF_CONNIF_MASK 0x01FF		// -- '1' = interrupt detected 
#define   TCPCONNIF_CONNIF_SHIFT 0
#define   TCPCONNIF_CONNIF_SIZE 9

#define TCPCONNIE ((unsigned int)(SA_CSR_BLOCK + 0x0EC))
#define _TCPCONNIE 0x1F8EC
		// -- Connection status interrupt enable 
#define   RV_TCPCONNIE 0x0000		// -- '1' = interrupt enable 
#define   TCPCONNIE_CONNIE_MASK 0x01FF
#define   TCPCONNIE_CONNIE_SHIFT 0
#define   TCPCONNIE_CONNIE_SIZE 9

#define TCPTXBUFSR ((unsigned int)(SA_CSR_BLOCK + 0x0F0))
#define _TCPTXBUFSR 0x1F8F0
		// -- Reflects the status of individual TOE TX buffers ('1' = Empty) 
#define RXCOFFSET ((unsigned int)(SA_CSR_BLOCK + 0x0F4))
#define _RXCOFFSET 0x1F8F4
		// -- MAC RX clock offset 
#define   RXCOFFSET_MASK 0xFFFF
#define   RXCOFFSET_SHIFT 0
#define   RXCOFFSET_SIZE 16

#define HTTPTS ((unsigned int)(SA_CSR_BLOCK + 0x0F8))
#define _HTTPTS 0x1F8F8
		// -- Set bit(s) to stream HTTP - not UDP/RTP from DDR FIFO 
#define   RV_HTTPTS 0x0000
#define   HTTPTS_HTTPTS_MASK 0x01FF
#define   HTTPTS_HTTPTS_SHIFT 0
#define   HTTPTS_HTTPTS_SIZE 9

#define NOSTREAM ((unsigned int)(SA_CSR_BLOCK + 0x0FC))
#define _NOSTREAM 0x1F8FC
		// -- No packets seen for 100 ms 
#define   NOSTREAM_NOSTREAM_EMPTY  0x8000
#define   NOSTREAM_NOSTREAM_EMPTY_SHIFT 15		// -- the FIFO is empty 
#define   NOSTREAM_NOSTREAM_MASK 0x00FF		// -- stream ID 
#define   NOSTREAM_NOSTREAM_SHIFT 0
#define   NOSTREAM_NOSTREAM_SIZE 8

#define NOSTREAMEN ((unsigned int)(SA_CSR_BLOCK + 0x100))
#define _NOSTREAMEN 0x1F900
		// -- Enable generate interrupt when no packets seen for 100 ms 
#define   NOSTREAMEN_NOSTREAMEN_MASK 0x00FF		// -- stream enable bits 0 - 7 
#define   NOSTREAMEN_NOSTREAMEN_SHIFT 0
#define   NOSTREAMEN_NOSTREAMEN_SIZE 8

#define IMAGEADDRH ((unsigned int)(SA_CSR_BLOCK + 0x104))
#define _IMAGEADDRH 0x1F904
		// -- High order 16 bits of boot loader read address 
#define BOOTCSR ((unsigned int)(SA_CSR_BLOCK + 0x108))
#define _BOOTCSR 0x1F908
		// -- Bootloader command & status register 
#define   RV_BOOTCSR 0x0005		// -- defalt MAXBITES = 5 
#define   BOOTCSR_COPY_GO  0x8000
#define   BOOTCSR_COPY_GO_SHIFT 15		// -- write '1' to initiate copy from SPI FLASH to DDR 
#define   BOOTCSR_MACIMAGE_GO  0x4000
#define   BOOTCSR_MACIMAGE_GO_SHIFT 14		// -- write '1' to initiate copy from SPI FLASH to DDR 
#define   BOOTCSR_COPY_DONE  0x2000
#define   BOOTCSR_COPY_DONE_SHIFT 13		// -- set to '1' when COPY complete 
#define   BOOTCSR_MAC_DONE  0x1000
#define   BOOTCSR_MAC_DONE_SHIFT 12		// -- set to '1' when MAC has received complete package 
#define   BOOTCSR_CRCVALID  0x0800
#define   BOOTCSR_CRCVALID_SHIFT 11		// -- set to '1' if CRC32 of SPI or MAC image is valid 
#define   BOOTCSR_NOIMAGE  0x0400
#define   BOOTCSR_NOIMAGE_SHIFT 10		// -- set to '1' if length(31 downto 24) = 0xff 
#define   BOOTCSR_MAXBITES_MASK 0x0007		// -- Max number of watchdog bites before factory image load default = 5 
#define   BOOTCSR_MAXBITES_SHIFT 0
#define   BOOTCSR_MAXBITES_SIZE 3

#define TSRATE0 ((unsigned int)(SA_CSR_BLOCK + 0x10C))
#define _TSRATE0 0x1F90C
		// -- * TS rate for GbE link 0 
#define   RV_TSRATE0 0x0000
#define   TSRATE0_TSRATE0_MASK 0x3FFF
#define   TSRATE0_TSRATE0_SHIFT 0
#define   TSRATE0_TSRATE0_SIZE 14

#define TSRATE1 ((unsigned int)(SA_CSR_BLOCK + 0x110))
#define _TSRATE1 0x1F910
		// -- * TS rate for GbE link 1 
#define   TSRATE1_TSRATE1_MASK 0x3FFF
#define   TSRATE1_TSRATE1_SHIFT 0
#define   TSRATE1_TSRATE1_SIZE 14

#define MACRXWCNT ((unsigned int)(SA_CSR_BLOCK + 0x114))
#define _MACRXWCNT 0x1F914
		// -- MAC RX peak write count since last clear 
#define   MACRXWCNT_MACWCNTCLR  0x8000
#define   MACRXWCNT_MACWCNTCLR_SHIFT 15		// -- set to '1' to clear MACWCNT 
#define   MACRXWCNT_MACWCNT_MASK 0x00FF
#define   MACRXWCNT_MACWCNT_SHIFT 0
#define   MACRXWCNT_MACWCNT_SIZE 8

#define TDCFG0 ((unsigned int)(SA_CSR_BLOCK + 0x118))
#define _TDCFG0 0x1F918
		// -- * Test & Debug Configuration Register 0 
#define   RV_TDCFG0 0x0080		// -- default = no TS avg 
#define   TDCFG0_MASK 0xFFFF
#define   TDCFG0_SHIFT 0
#define   TDCFG0_SIZE 16

#define   TDCFG0_FORCETCFCS  0x8000
#define   TDCFG0_FORCETCFCS_SHIFT 15		// -- set this bit to force FCS error on TX data (in IP header) 
#define   TDCFG0_NOCHKCRC16  0x4000
#define   TDCFG0_NOCHKCRC16_SHIFT 14		// -- set this bit disable CRC check on RX (works in simulation ONLY) 
#define   TDCFG0_NOTSAVG  0x0080
#define   TDCFG0_NOTSAVG_SHIFT 7		// -- 
#define   TDCFG0_AVGSEL  0x0001
#define   TDCFG0_AVGSEL_SHIFT 0		// -- 0=FE 1=output 
#define TDCFG1 ((unsigned int)(SA_CSR_BLOCK + 0x11C))
#define _TDCFG1 0x1F91C
		// -- * Test & Debug Configuration Register 3 
#define   RV_TDCFG1 0x0000
#define   TDCFG1_FE2LINK  0x8000
#define   TDCFG1_FE2LINK_SHIFT 15		// -- copy FE[TDCFG3[15:12]] to LINK1 
#define   TDCFG1_FEID_MASK 0x001F		// -- ID of FE to copy to LINK 
#define   TDCFG1_FEID_SHIFT 0
#define   TDCFG1_FEID_SIZE 5

#define TDCFG4 ((unsigned int)(SA_CSR_BLOCK + 0x120))
#define _TDCFG4 0x1F920

#define   TDCFG4_HTTPSERVER  0x8000
#define   TDCFG4_HTTPSERVER_SHIFT 15		// -- Answer HTTP requests 
#define   TDCFG4_APPLYMASK  0x4000
#define   TDCFG4_APPLYMASK_SHIFT 14		// -- Apply MASK_CTS in TOE_txbuffer 
#define   TDCFG4_TOETSEN_MASK 0x00FF
#define   TDCFG4_TOETSEN_SHIFT 0
#define   TDCFG4_TOETSEN_SIZE 8

#define CRC32H ((unsigned int)(SA_CSR_BLOCK + 0x124))
#define _CRC32H 0x1F924

#define CRC32L ((unsigned int)(SA_CSR_BLOCK + 0x128))
#define _CRC32L 0x1F928

#define SIMFLAGS ((unsigned int)(SA_CSR_BLOCK + 0x12C))
#define _SIMFLAGS 0x1F92C
		// -- FREE CURRENTLY USED FOR SIMULATIONS 
#define   RV_SIMFLAGS 0x0010		// -- default clock is 125 MHz 0 ppm 
#define   SIMFLAGS_SHORT_MASK 0xFF00		// -- create short MAC frame 
#define   SIMFLAGS_SHORT_SHIFT 8
#define   SIMFLAGS_SHORT_SIZE 8

#define   SIMFLAGS_NSTIMER  0x0080
#define   SIMFLAGS_NSTIMER_SHIFT 7		// -- use fast timer for sim 
#define   SIMFLAGS_SIMCLK_MASK 0x001F		// -- deviation from nominal clock in steps of 100 ppm 
#define   SIMFLAGS_SIMCLK_SHIFT 0
#define   SIMFLAGS_SIMCLK_SIZE 5

#define DIGITAL_OUT_BUFFER_SIZE 49152		// -- QAM/COFDM output buffer 
#define MACSR_ILLPACKET 0		// -- Counter for illegal/unknown packet type 
#define MACSR_CRCERR 1		// -- Counter for 16 bit IPv4 header checksum errors 
#define MACSR_FCSERR 2		// -- Counter for 32 bit frame checksum errors 
#define TSID_FE0 0
#define TSID_FE1 1
#define TSID_FE2 2
#define TSID_FE3 3
#define TSID_FE4 4
#define TSID_FE5 5
#define TSID_FE6 6
#define TSID_FE7 7
#define TSID_FE8 8
#define TSID_FE9 9
#define TSID_FE10 10
#define TSID_FE11 11
#define TSID_FE12 12
#define TSID_FE13 13
#define TSID_FE14 14
#define TSID_FE15 15
#define TSID_FE16 16
#define TSID_FE17 17
#define TSID_FE18 18
#define TSID_FE19 19
#define TSID_FE20 20
#define TSID_FE21 21
#define TSID_FE22 22
#define TSID_FE23 23
#define TSID_LINK0 24
#define TSID_LINK1 25
#define TSID_BE0 26
#define TSID_BE3 29
#define EITCH_LINK0_0 24		// -- same as TSID_LINK0 for backwards SW compatibility 
#define EITCH_LINK1_0 25		// -- same as TSID_LINK1 for backwards SW compatibility 
#define EITCH_LINK0_1 26
#define EITCH_LINK1_1 27
#define MASK_FE0 1
#define MASK_FE1 2
#define MASK_FE2 4
#define MASK_FE3 8
#define MASK_FE4 16
#define MASK_FE5 32
#define MASK_FE6 64
#define MASK_FE7 128
#define MASK_FE8 256
#define MASK_FE9 512
#define MASK_FE10 1024
#define MASK_FE11 2048
#define MASK_FE12 4096
#define MASK_FE13 8192
#define MASK_FE14 16384
#define MASK_FE15 32768
#define MASK_LINK0 1		// -- CPU: copy RAW MAC frames (starting with dest MAC addr )to LINK 0 (primary) 
#define MASK_LINK1 2		// -- CPU: copy RAW MAC frames (starting with dest MAC addr )to LINK 1 (optional / combo box) 
#define MASK_TOERX 4		// -- FPGA: TCP buffer ready in DDR3 
#define MASK_MACRX 8		// -- FPGA: MAC RX frames ready in DDR3 
#define MASK_TSRX 16		// -- FPGA: TS packet ready in DDR3 
#define MASK_MACTSTX 32		// -- FPGA: MAC or TS packet has been sent 
#define MASK_TOETX 64		// -- FPGA: TCP payload has been sent 
#define MASK_DDR3 128
#define MASK_DDRWRT 256
#define MASK_SIPSI 512
#define MASK_BIT_LINK0 0
#define MASK_BIT_LINK1 1
#define MASK_BIT_TOERX 2
#define MASK_BIT_MACRX 3
#define MASK_BIT_TSRX 4
#define MASK_BIT_TSTX 5
#define MASK_BIT_TOETX 6
#define MASK_BIT_DDR3 7
#define MASK_BIT_DDRWRT 8
#define MASK_BIT_SIPSI 9
#define MASK_DBG 512
#define MASK_OTRTS 1024
#define PIDMAP0 0		// -- 1st 32 bit word of PID map 
#define   RV_PIDMAP0 0x0e3fffff
#define   PIDMAP0_PID_ALL  0x08000000
#define   PIDMAP0_PID_ALL_SHIFT 27
#define   PIDMAP0_PID_IP_MASK 0x003FE000		// -- for GbE only 
#define   PIDMAP0_PID_IP_SHIFT 13
#define   PIDMAP0_PID_IP_SIZE 9

#define   PIDMAP0_IPPID_MASK 0x1FFF		// -- for GbE inputs (addressed by IP not TSID) 
#define   PIDMAP0_IPPID_SHIFT 0
#define   PIDMAP0_IPPID_SIZE 13

#define   PIDMAP0_PID_TSID_MASK 0x003E0000		// -- for FE and CAM only 
#define   PIDMAP0_PID_TSID_SHIFT 17
#define   PIDMAP0_PID_TSID_SIZE 5

#define   PIDMAP0_TSPID_MASK 0x0001FFF0		// -- for FE & CAM inputs (addressed by TSID) 
#define   PIDMAP0_TSPID_SHIFT 4
#define   PIDMAP0_TSPID_SIZE 13

#define   PIDMAP0_PID_CPY  0x0001
#define   PIDMAP0_PID_CPY_SHIFT 0		// -- for FE & CAM only 
#define PIDMAP1 4		// -- 2nd 32 bit word of PID map 
#define   RV_PIDMAP1 0x00000000
#define   PIDMAP1_PID_SIPSI  0x40000000
#define   PIDMAP1_PID_SIPSI_SHIFT 30
#define   PIDMAP1_PID_WRTMASK_MASK 0xFFC00000
#define   PIDMAP1_PID_WRTMASK_SHIFT 22
#define   PIDMAP1_PID_WRTMASK_SIZE 10

#define   PIDMAP1_PID_SIDIX_MASK 0x003FE000
#define   PIDMAP1_PID_SIDIX_SHIFT 13
#define   PIDMAP1_PID_SIDIX_SIZE 9

#define   PIDMAP1_PID_NPID_MASK 0x1FFF
#define   PIDMAP1_PID_NPID_SHIFT 0
#define   PIDMAP1_PID_NPID_SIZE 13

#define SIDMAP0 0		// -- 1st 32 bit word of SID map 
#define   RV_SIDMAP0 0xffffffff
#define   SIDMAP0_SID_ALL  0x80000000
#define   SIDMAP0_SID_ALL_SHIFT 31
#define   SIDMAP0_SID_IPF  0x40000000
#define   SIDMAP0_SID_IPF_SHIFT 30
#define   SIDMAP0_SID_LINK  0x20000000
#define   SIDMAP0_SID_LINK_SHIFT 29
#define   SIDMAP0_SID_IP_MASK 0x1FF00000
#define   SIDMAP0_SID_IP_SHIFT 20
#define   SIDMAP0_SID_IP_SIZE 9

#define   SIDMAP0_SID_TSID_MASK 0x01F00000
#define   SIDMAP0_SID_TSID_SHIFT 20
#define   SIDMAP0_SID_TSID_SIZE 5

#define   SIDMAP0_SID_MASK 0x000FFFF0
#define   SIDMAP0_SID_SHIFT 4
#define   SIDMAP0_SID_SIZE 16

#define   SIDMAP0_COPY_MASK 0x000F
#define   SIDMAP0_COPY_SHIFT 0
#define   SIDMAP0_COPY_SIZE 4

#define   SIDMAP0_BRKR_ONID_MASK 0xFFFF0000
#define   SIDMAP0_BRKR_ONID_SHIFT 16
#define   SIDMAP0_BRKR_ONID_SIZE 16

#define   SIDMAP0_BRKR_TSID_MASK 0xFFFF
#define   SIDMAP0_BRKR_TSID_SHIFT 0
#define   SIDMAP0_BRKR_TSID_SIZE 16

#define SIDMAP1 4		// -- 2nd 32 bit word of SID map 
#define   RV_SIDMAP1 0xfffffe00
#define   SIDMAP1_BRKR_SID_MASK 0xFFFF0000
#define   SIDMAP1_BRKR_SID_SHIFT 16
#define   SIDMAP1_BRKR_SID_SIZE 16

#define   SIDMAP1_BRKR_COPY  0x8000
#define   SIDMAP1_BRKR_COPY_SHIFT 15
#define   SIDMAP1_BRKR_STREAMID_MASK 0x7C00
#define   SIDMAP1_BRKR_STREAMID_SHIFT 10
#define   SIDMAP1_BRKR_STREAMID_SIZE 5

#define   SIDMAP1_BRKR_BRKR  0x0200
#define   SIDMAP1_BRKR_BRKR_SHIFT 9
#define   SIDMAP1_SID_SIDIX_MASK 0x01FF
#define   SIDMAP1_SID_SIDIX_SHIFT 0
#define   SIDMAP1_SID_SIDIX_SIZE 9

#define SIDMAP2 8		// -- 3rd 32 bit word of SID map 
#define   RV_SIDMAP2 0x00000000
#define   SIDMAP2_SID_NNWRKID_MASK 0xFFFF0000
#define   SIDMAP2_SID_NNWRKID_SHIFT 16
#define   SIDMAP2_SID_NNWRKID_SIZE 16

#define   SIDMAP2_SID_NTSID_MASK 0xFFFF
#define   SIDMAP2_SID_NTSID_SHIFT 0
#define   SIDMAP2_SID_NTSID_SIZE 16

#define SIDMAP3 12		// -- 4th 32 bit word of SID map 
#define   RV_SIDMAP3 0x00000000
#define   SIDMAP3_SID_NSID_MASK 0xFFFF0000
#define   SIDMAP3_SID_NSID_SHIFT 16
#define   SIDMAP3_SID_NSID_SIZE 16

#define   SIDMAP3_SID_EITCFG_MASK 0xF000
#define   SIDMAP3_SID_EITCFG_SHIFT 12
#define   SIDMAP3_SID_EITCFG_SIZE 4

#define   SIDMAP3_BRKR_TBLO  0x0800
#define   SIDMAP3_BRKR_TBLO_SHIFT 11
#define   SIDMAP3_SID_OTRTS  0x0400
#define   SIDMAP3_SID_OTRTS_SHIFT 10
#define   SIDMAP3_SID_WRTMASK_MASK 0x03FF
#define   SIDMAP3_SID_WRTMASK_SHIFT 0
#define   SIDMAP3_SID_WRTMASK_SIZE 10

#define TXIPLUT0 0		// -- 1st 32 bit word of IPLUT 
#define   TXIPLUT0_DST_MCASTH_MASK 0xFFFFFF80
#define   TXIPLUT0_DST_MCASTH_SHIFT 7
#define   TXIPLUT0_DST_MCASTH_SIZE 25

#define   TXIPLUT0_DST_MCAST_IPH_MASK 0x007F
#define   TXIPLUT0_DST_MCAST_IPH_SHIFT 0
#define   TXIPLUT0_DST_MCAST_IPH_SIZE 7

#define   TXIPLUT0_MASK 0xFFFFFFFF
#define   TXIPLUT0_SHIFT 0
#define   TXIPLUT0_SIZE 32

#define TXIPLUT1 4		// -- 2nd 32 bit word of IPLUT 
#define   TXIPLUT1_DST_MCAST_IPL_MASK 0xFFFF0000
#define   TXIPLUT1_DST_MCAST_IPL_SHIFT 16
#define   TXIPLUT1_DST_MCAST_IPL_SIZE 16

#define   TXIPLUT1_DST_UCASTL_MASK 0xFFFF0000
#define   TXIPLUT1_DST_UCASTL_SHIFT 16
#define   TXIPLUT1_DST_UCASTL_SIZE 16

#define   TXIPLUT1_DSTIP_HIGH_MASK 0xFFFF
#define   TXIPLUT1_DSTIP_HIGH_SHIFT 0
#define   TXIPLUT1_DSTIP_HIGH_SIZE 16

#define TXIPLUT2 8		// -- 3rd 32 bit word of IPLUT 
#define   TXIPLUT2_DESTIP_LOW_MASK 0xFFFF0000
#define   TXIPLUT2_DESTIP_LOW_SHIFT 16
#define   TXIPLUT2_DESTIP_LOW_SIZE 16

#define   TXIPLUT2_DEST_PORT_MASK 0xFFFF
#define   TXIPLUT2_DEST_PORT_SHIFT 0
#define   TXIPLUT2_DEST_PORT_SIZE 16

#define TXIPLUT3 12		// -- 4th 32 bit word of IPLUT 
#define   TXIPLUT3_USE_TXRTP  0x80000000
#define   TXIPLUT3_USE_TXRTP_SHIFT 31
#define RXIPLUT0 0		// -- 1st 32 bit word of RX IPLUT 
#define   RV_RXIPLUT0 0xEFC00000		// -- defaults to multicast address range 239 192 0 0 - 239 192 1 255 
#define   RXIPLUT0_MASK 0xFFFFFFFF
#define   RXIPLUT0_SHIFT 0
#define   RXIPLUT0_SIZE 32

#define RXIPLUT1 4		// -- 2nd 32 bit word of RX IPLUT 
#define   RV_RXIPLUT1 0xC4000000		// -- defaults to port 50176 with SIDIX incrementing from 0 to 511 
#define   RXIPLUT1_RXIP_PORT_MASK 0xFFFF0000
#define   RXIPLUT1_RXIP_PORT_SHIFT 16
#define   RXIPLUT1_RXIP_PORT_SIZE 16

#define   RXIPLUT1_RXIP_EITCH_MASK 0xF000
#define   RXIPLUT1_RXIP_EITCH_SHIFT 12
#define   RXIPLUT1_RXIP_EITCH_SIZE 4

#define   RXIPLUT1_RXIP_PASSALL  0x0800
#define   RXIPLUT1_RXIP_PASSALL_SHIFT 11
#define   RXIPLUT1_RXIP_IPIX_MASK 0x01FF
#define   RXIPLUT1_RXIP_IPIX_SHIFT 0
#define   RXIPLUT1_RXIP_IPIX_SIZE 9

#define RXIPLUT1_EITCH_NONE 15		// -- set RXIP_EITCH to 15 to disable EIT for this stream 
#define SIPSI 0		// -- 1st 32 bit word of VCHECK memory 
#define   RV_SIPSI 0x00009f3f
#define   SIPSI_SIPSIEN  0x8000
#define   SIPSI_SIPSIEN_SHIFT 15		// -- reset value is SIPSIEN = 1 
#define   SIPSI_SIPSIRAW  0x4000
#define   SIPSI_SIPSIRAW_SHIFT 14		// -- reset value is SIPSIRAW = 0 
#define   SIPSI_SIPSIRAWPUSI  0x2000
#define   SIPSI_SIPSIRAWPUSI_SHIFT 13		// -- reset value is SIPSIRAWPUSI = 0 
#define   SIPSI_CCOUNT_MASK 0x0F00
#define   SIPSI_CCOUNT_SHIFT 8
#define   SIPSI_CCOUNT_SIZE 4

#define   SIPSI_VERSION_MASK 0x001F
#define   SIPSI_VERSION_SHIFT 0
#define   SIPSI_VERSION_SIZE 5

#define PATarrayIndex 0
#define CATarrayIndex 1
#define NITarrayIndex 2
#define SDTarrayIndex 3
#define RSTarrayIndex 4
#define TDTarrayIndex 5
#define TOTarrayIndex 6
#define PMTarrayIndex 7
#define PKT_RTP 0x0		// -- RTP packet - may be empty (TS payload sync byte = 00) 
#define PKT_TS 0x1		// -- TS packet 
#define PKT_EIT 0x2		// -- EIT 
#define PKT_IP 0x3		// -- MAC 
#define PKT_ARP 0x4		// -- ARP 
#define PKT_TOE 0x5		// -- TOE 
#define PKT_PASS 0x6		// -- pass-thru 
#define PKT_MTS 0x7		// -- Multiple TS packets in IP type 
#define IP_HDR 0		// -- 1st 32 bit word of packet header 
#define   IP_HDR_IP_TYPE_MASK 0x00E0
#define   IP_HDR_IP_TYPE_SHIFT 5
#define   IP_HDR_IP_TYPE_SIZE 3

#define   IP_HDR_IP_SRC_MASK 0xFF00
#define   IP_HDR_IP_SRC_SHIFT 8
#define   IP_HDR_IP_SRC_SIZE 8

#define   IP_HDR_IP_SIZE_MASK 0x07FF0000
#define   IP_HDR_IP_SIZE_SHIFT 16
#define   IP_HDR_IP_SIZE_SIZE 11

#define TS_HDR 0		// -- 1st 32 bit word of packet header 
#define   TS_HDR_TS_TYPE_MASK 0x00E0
#define   TS_HDR_TS_TYPE_SHIFT 5
#define   TS_HDR_TS_TYPE_SIZE 3

#define   TS_HDR_TS_SIDIX_MASK 0x0001FF00
#define   TS_HDR_TS_SIDIX_SHIFT 8
#define   TS_HDR_TS_SIDIX_SIZE 9

#define   TS_HDR_TS_SRC_MASK 0xFF000000
#define   TS_HDR_TS_SRC_SHIFT 24
#define   TS_HDR_TS_SRC_SIZE 8

#define TX_HDR 0		// -- 1st 32 bit word of packet header 
#define   TX_HDR_TX_SIZE_MASK 0x07FF0000
#define   TX_HDR_TX_SIZE_SHIFT 16
#define   TX_HDR_TX_SIZE_SIZE 11

#define   TX_HDR_TX_WRTMASK_MASK 0xFF00
#define   TX_HDR_TX_WRTMASK_SHIFT 8
#define   TX_HDR_TX_WRTMASK_SIZE 8

#define   TX_HDR_TX_SIDIX_MASK 0xFF00
#define   TX_HDR_TX_SIDIX_SHIFT 8
#define   TX_HDR_TX_SIDIX_SIZE 8

#define   TX_HDR_TX_TYPE_MASK 0x00E0
#define   TX_HDR_TX_TYPE_SHIFT 5
#define   TX_HDR_TX_TYPE_SIZE 3

#define   TX_HDR_TX_OFFSET_MASK 0x001F
#define   TX_HDR_TX_OFFSET_SHIFT 0
#define   TX_HDR_TX_OFFSET_SIZE 5

#define MXWRT 0
#define   MXWRT_MX_SIZE_MASK 0x07FF
#define   MXWRT_MX_SIZE_SHIFT 0
#define   MXWRT_MX_SIZE_SIZE 11

#define   MXWRT_MX_TOEID_MASK 0x001F0000
#define   MXWRT_MX_TOEID_SHIFT 16
#define   MXWRT_MX_TOEID_SIZE 5

#define DDR3_FIFO_TOERX 0		// -- First TOE RX 
#define DDR3_FIFO_MAXTOERX 7		// -- 0 - 7 
#define DDR3_FIFO_MACRX0 12		// -- SCANRX SET_MAXBURST WRT_UPDT_DDR_FIFO 
#define DDR3_FIFO_MACRX1 13		// -- SET_MAXBURST WRT_UPDT_DDR_FIFO 
#define DDR3_FIFO_TSRX 14		// -- SCANRX RXSETUP WRT_UPDT_DDR_FIFO 
#define DDR3_FIFO_SIPSI 15		// -- WRT_UPDT_DDR_FIFO 
#define DDR3_FIFO_TOETX 16		// -- First TOE TX 
#define DDR3_FIFO_TCPTX 24		// -- high renge 
#define DDR3_FIFO_MAXTOETX 8		// -- scan TOE 
#define TOERX 0

#define MACRX 1

#define TSRX 2

#define TOERX_SRFIFO 0

#define MACRX_SRFIFO 1

#define TSRX_SRFIFO 2

#define MACTSTX_SRFIFO 3

#define TSTX_SRFIFO 4

#define TOETX_SRFIFO 5

#define TOERX_LIST 6
		// -- 0 
#define MACRX_LIST 7
		// -- 1 
#define TSRX_LIST 8
		// -- 2 
#define MACTX_LIST 9
		// -- 3 
#define TSTX_LIST 10
		// -- 4 
#define TOETX_LIST 11
		// -- 0 
#define CPUTX 12

#define   CPUTX_CSFIFO_MASK 0x0001
#define   CPUTX_CSFIFO_SHIFT 0
#define   CPUTX_CSFIFO_SIZE 1

#define FIRST_EBR 13

#define VCHECK 13
		// -- n/a so far (NO SIPSI) 
#define SIDLUT0 14
		// -- keep these two together 
#define SIDLUT1 15
		// -- 
#define PIDLUT0 16
		// -- FE keep these four together 
#define PIDLUT1 17
		// -- FE 
#define PIDLUT2 18
		// -- 
#define PIDLUT3 19
		// -- 
#define IPTXLUT0 20
		// -- keep these two together 
#define IPTXLUT1 21
		// -- 
#define SIDRATE 22

#define FIFOCTRL 23
		// -- memory block controlling FIFOs in DDR 
#define   FIFOCTRL_TOEBUFFER  0x0008
#define   FIFOCTRL_TOEBUFFER_SHIFT 3
#define   FIFOCTRL_MACID  0x0004
#define   FIFOCTRL_MACID_SHIFT 2
#define   FIFOCTRL_MASK 0xFFFFFFFF
#define   FIFOCTRL_SHIFT 0
#define   FIFOCTRL_SIZE 32

#define   FIFOCTRL_FIFOCTRL_TOEMAP_MASK 0x000F
#define   FIFOCTRL_FIFOCTRL_TOEMAP_SHIFT 0
#define   FIFOCTRL_FIFOCTRL_TOEMAP_SIZE 4

#define   FIFOCTRL_FIFOCTRL_WCNT_MASK 0x00FFFFFF		// -- 16 Meg byte 
#define   FIFOCTRL_FIFOCTRL_WCNT_SHIFT 0
#define   FIFOCTRL_FIFOCTRL_WCNT_SIZE 24

#define   FIFOCTRL_FIFOCTRL_PKTCNT_MASK 0x00FFFFFF
#define   FIFOCTRL_FIFOCTRL_PKTCNT_SHIFT 0
#define   FIFOCTRL_FIFOCTRL_PKTCNT_SIZE 24

#define I2CDEVS 24

#define RTPSEQ 25

#define SIIEVENT 26

#define   SIIEVENT_CCERR  0x80000000
#define   SIIEVENT_CCERR_SHIFT 31
#define   SIIEVENT_PUSIERR  0x40000000
#define   SIIEVENT_PUSIERR_SHIFT 30
#define   SIIEVENT_PFERR  0x20000000
#define   SIIEVENT_PFERR_SHIFT 29
#define   SIIEVENT_FIFOERR  0x10000000
#define   SIIEVENT_FIFOERR_SHIFT 28
#define   SIIEVENT_SIISIDIX_MASK 0x01FF0000
#define   SIIEVENT_SIISIDIX_SHIFT 16
#define   SIIEVENT_SIISIDIX_SIZE 9

#define   SIIEVENT_SIITYPE_MASK 0xE000
#define   SIIEVENT_SIITYPE_SHIFT 13
#define   SIIEVENT_SIITYPE_SIZE 3

#define   SIIEVENT_SIIPID_MASK 0x1FFF
#define   SIIEVENT_SIIPID_SHIFT 0
#define   SIIEVENT_SIIPID_SIZE 13

#define IPRXLUT0 27
		// -- keep these two together 
#define IPRXLUT1 28
		// -- locate at end for backwards memory map compatibility 
#define SRFIFO_0 ((unsigned int)(0x20000+0))
#define   SRFIFO_0_MASK 0xFFFFFFFF
#define   SRFIFO_0_SHIFT 0
#define   SRFIFO_0_SIZE 32

#define SRFIFO_1 ((unsigned int)(0x20000+1))
#define   SRFIFO_1_SIZE_MASK 0x07FF0000
#define   SRFIFO_1_SIZE_SHIFT 16
#define   SRFIFO_1_SIZE_SIZE 11

#define   SRFIFO_1_SRCID_MASK 0xFF00
#define   SRFIFO_1_SRCID_SHIFT 8
#define   SRFIFO_1_SRCID_SIZE 8

#define   SRFIFO_1_PKT_TYPE_MASK 0x00E0
#define   SRFIFO_1_PKT_TYPE_SHIFT 5
#define   SRFIFO_1_PKT_TYPE_SIZE 3

#define SATOERX_SRFIFO ((unsigned int)(0x20000+0x10000))		// -- index 0 - TOE RX (really @ 0x30000) 
#define SAMACRX_SRFIFO ((unsigned int)(0x20000+0x10200))		// -- index 1 - MAC/IP RX 
#define SATSRX_SRFIFO ((unsigned int)(0x20000+0x10400))		// -- index 2 - TS from FE 
#define SAMACTSTX_SRFIFO ((unsigned int)(0x20000+0x10600))		// -- index 3 - MAC packet in DDR3 has been sent 
#define SATSTX_SRFIFO ((unsigned int)(0x20000+0x10800))		// -- index 4 - TS packet in DDR3 has been sent 
#define SATOETX_SRFIFO ((unsigned int)(0x20000+0x10A00))		// -- index 5 - TOE packet in DDR3 has been sent 
#define SATOERX_LIST ((unsigned int)(0x20000+0x10C00))		// -- index 6 - MACRX_LIST of available buffers (each 1536 bytes) 
#define SAMACRX_LIST ((unsigned int)(0x20000+0x10E00))		// -- index 7 - MACRX_LIST of available buffers (each 1536 bytes) 
#define SATSRX_LIST ((unsigned int)(0x20000+0x11000))		// -- index 8 - TSRX_LIST of available TS buffers (fx each 208 bytes) 
#define SAMACTX_LIST ((unsigned int)(0x20000+0x11200))		// -- index 9 - MACTX_LIST of MAC packet buffers ready for TX (each up to 1536 bytes) 
#define SATSTX_LIST ((unsigned int)(0x20000+0x11400))		// -- index 10 - TSTX_LIST of TS packet buffers ready for TX (each 208 bytes) 
#define SATOETX_LIST ((unsigned int)(0x20000+0x11600))		// -- index 11 - TSTX_LIST of TOE payloadpacket buffers ready for TX 
#define SACPUTX ((unsigned int)(0x20000+0x11800))		// -- index 12 - TOE TX 
#define SAVCHECK ((unsigned int)(0x00000))		// -- index 13 - SII version control variables 
#define SAVCHECK_FE ((unsigned int)(0x03E00))		// -- SIPSI for FE0-15 & CAM0/1 
#define EAVCHECK ((unsigned int)(0x03FFF))
#define SIDLUT0_SIZE 1024		// -- Size in entries 
#define SASIDLUT0 ((unsigned int)(0x04000))		// -- index 14 - SID lookup table 0 (1024 svcs for 2 x LINK) 
#define EASIDLUT0 ((unsigned int)(0x05FFF))
#define SIDLUT1_SIZE 512		// -- Size in entries 
#define SASIDLUT1 ((unsigned int)(0x06000))		// -- index 15 - SID lookup table 1 (512 svcs for 16 x FE) 
#define EASIDLUT1 ((unsigned int)(0x06FFF))
#define SAIPRXLUT0 ((unsigned int)(0x0A000))		// -- index 27 - IP lookup table L0 
#define EAIPRXLUT0 ((unsigned int)(0x0AFFF))
#define SAIPRXLUT1 ((unsigned int)(0x0B000))		// -- index 28 - IP lookup table L1 
#define EAIPRXLUT1 ((unsigned int)(0x0BFFF))
#define SAIPTXLUT0 ((unsigned int)(0x0C000))		// -- index 20 - IP lookup table L0 
#define EAIPTXLUT0 ((unsigned int)(0x0DFFF))
#define SAIPTXLUT1 ((unsigned int)(0x0E000))		// -- index 21 - IP lookup table L1 
#define EAIPTXLUT1 ((unsigned int)(0x0FFFF))
#define PIDLUT2_SIZE 1536		// -- Size in entries (SRVR PID LUT) 
#define SAPIDLUT2 ((unsigned int)(0x10000))		// -- index 18 - PID lookup table 2 (SC) 
#define EAPIDLUT2 ((unsigned int)(0x12FFF))
#define PIDLUT3_SIZE 1536		// -- Size in entries (SC) 
#define SAPIDLUT3 ((unsigned int)(0x14000))		// -- index 19 - PID lookup table 3 (SC) 
#define EAPIDLUT3 ((unsigned int)(0x16FFF))
#define SAFIFOCTRL ((unsigned int)(0x18000))		// -- index 23 - FIFO control for FIFOs in DDR 
#define SAFIFOCTRL_SA ((unsigned int)(0x18000))		// -- 1K = 256 x 32 bits 
#define SAFIFOCTRL_EA ((unsigned int)(0x18400))		// -- 
#define SAFIFOCTRL_IN ((unsigned int)(0x18800))		// -- 
#define SAFIFOCTRL_OUT ((unsigned int)(0x18C00))		// -- 
#define SAFIFOCTRL_WCNT ((unsigned int)(0x19000))		// -- 
#define SAFIFOCTRL_PKTCNT ((unsigned int)(0x19400))		// -- 
#define _SAFIFOCTRL_SA 0x18000		// -- 1K = 256 x 32 bits 
#define _SAFIFOCTRL_EA 0x18400		// -- 
#define _SAFIFOCTRL_IN 0x18800		// -- 
#define _SAFIFOCTRL_OUT 0x18C00		// -- 
#define _SAFIFOCTRL_WCNT 0x19000		// -- 
#define _SAFIFOCTRL_PKTCNT 0x19400		// -- 
#define SAFIFOCTRL_RTP_SA ((unsigned int)(0x18020))		// -- 1K = 256 x 32 bits 
#define SAFIFOCTRL_RTP_EA ((unsigned int)(0x18420))		// -- 
#define SAFIFOCTRL_RTP_IN ((unsigned int)(0x18820))		// -- 
#define SAFIFOCTRL_RTP_OUT ((unsigned int)(0x18C20))		// -- 
#define SAFIFOCTRL_RTP_WCNT ((unsigned int)(0x19020))		// -- 
#define SAFIFOCTRL_RTP_PKTCNT ((unsigned int)(0x19420))		// -- 
#define CTRL_SA 0
#define CTRL_EA 1
#define CTRL_IN 2
#define CTRL_OUT 3
#define CTRL_WCNT 4
#define CTRL_PKTCNT 5
#define EAFIFOCTRL ((unsigned int)(0x19FFF))		// -- 16 x 27 bit addr 16 x 24 bit size 16 x 24 bit FREE count 16 x null 
#define PIDLUT0_SIZE 128		// -- Size in entries 
#define SAPIDLUT0 ((unsigned int)(0x1E800))		// -- index 16 - PID lookup table 0 
#define EAPIDLUT0 ((unsigned int)(0x1EBFF))
#define PIDLUT1_SIZE 128		// -- Size in entries 
#define SAPIDLUT1 ((unsigned int)(0x1EC00))		// -- index 17 - PID lookup table 1 
#define EAPIDLUT1 ((unsigned int)(0x1EFFF))
#define SASIDRATE ((unsigned int)(0x1E000))		// -- index 18 - * 
#define EASIDRATE ((unsigned int)(0x1E7FF))
#define SAI2CDEVS ((unsigned int)(0x1F000))		// -- index 24 - * 
#define I2C0_PREL ((unsigned int)(0x1F000))		// -- Set to 0xED for 100Kbit/s 
#define I2C0_PREH ((unsigned int)(0x1F004))		// -- Set to 0x00 for 100Kbit/s 
#define I2C0_CTRL ((unsigned int)(0x1F008))		// -- I2C control register 
#define   I2C0_CTRL_EN  0x0080
#define   I2C0_CTRL_EN_SHIFT 7		// -- Core enable (Set to enable core) 
#define   I2C0_CTRL_IE  0x0040
#define   I2C0_CTRL_IE_SHIFT 6		// -- Interrupt enable bit (Set to enable interrupts on IRQ7 shared I2C0 & I2C1) 
#define I2C0_DATA ((unsigned int)(0x1F00C))		// -- Data R/W 
#define I2C0_CMD ((unsigned int)(0x1F010))		// -- Command Register (I2C_CTRL EN must be = "1") Write Only 
#define   I2C0_CMD_STA  0x0080
#define   I2C0_CMD_STA_SHIFT 7		// -- Generate (repeated) start condition 
#define   I2C0_CMD_STO  0x0040
#define   I2C0_CMD_STO_SHIFT 6		// -- Generate stop condition 
#define   I2C0_CMD_RD  0x0020
#define   I2C0_CMD_RD_SHIFT 5		// -- Read from slave 
#define   I2C0_CMD_WR  0x0010
#define   I2C0_CMD_WR_SHIFT 4		// -- Write to slave 
#define   I2C0_CMD_ACK  0x0008
#define   I2C0_CMD_ACK_SHIFT 3		// -- Acknowledge (0 = ACK 1 = NACK) 
#define   I2C0_CMD_IACK  0x0001
#define   I2C0_CMD_IACK_SHIFT 0		// -- Interrupt acknowledge 
#define I2C0_SR ((unsigned int)(0x1F010))		// -- Status Register Read Only 
#define   I2C0_SR_RXACK  0x0080
#define   I2C0_SR_RXACK_SHIFT 7		// -- ACK received from slave (0 = ACK 1 = NACK) 
#define   I2C0_SR_BUSY  0x0040
#define   I2C0_SR_BUSY_SHIFT 6		// -- Busy bit 
#define   I2C0_SR_AL  0x0020
#define   I2C0_SR_AL_SHIFT 5		// -- Arbitration Lost bit 
#define   I2C0_SR_TIP  0x0002
#define   I2C0_SR_TIP_SHIFT 1		// -- Transfer in progress 
#define   I2C0_SR_IF  0x0001
#define   I2C0_SR_IF_SHIFT 0		// -- Interrupt flag 
#define I2C1_PREL ((unsigned int)(0x1F020))		// -- Set to 0xED for 100Kbit/s 
#define I2C1_PREH ((unsigned int)(0x1F024))		// -- Set to 0x00 for 100Kbit/s 
#define I2C1_CTRL ((unsigned int)(0x1F028))		// -- I2C control register 
#define I2C1_DATA ((unsigned int)(0x1F02C))		// -- Data R/W 
#define I2C1_CMD ((unsigned int)(0x1F030))		// -- Command Register (I2C_CTRL EN must be = "1") Write Only 
#define I2C1_SR ((unsigned int)(0x1F030))		// -- Status Register Read Only 
#define EAI2CDEVS ((unsigned int)(0x1F1FF))
#define SARTPSEQ ((unsigned int)(0x1F200))		// -- index 25 - RTPSEQ memory (16 entries) 
#define EARTPSEQ ((unsigned int)(0x1F3FF))		// -- index 25 
#define SASIIEVENT ((unsigned int)(0x1F400))		// -- index 26 - SII EVENT FIFO 
#define EASIIEVENT ((unsigned int)(0x1F5FF))		// -- index 26 
		// -- CAM A Data Register 
		// -- CAM A Command/Status register 
		// -- CAM A Size LS 
		// -- CAM A Size MS 
		// -- CAM A Attribute Memory 
		// -- CAM A Attribute Memory 
		// -- CAM B Data Register 
		// -- CAM B Command/Status register 
		// -- CAM B Size LS 
		// -- CAM B Size MS 
		// -- CAM B Attribute Memory 
		// -- CAM B Attribute Memory 

#define NUMREGS 80
#define SETREGNAMES const char REGNAME[80][67] = {"FPGAREL0","FPGAREL1","FPGABUILD","ORPSOCBUILD","WRITABLE_BEGIN","CONFIG0","CONFIG1","WATCHDOG","BOOTCFG","GBCR0","GBSR0","GBSR1","GBINIT0","GBINIT1","RXCSR","TOERXCSR","MACRXCSR","TSRXCSR","MACTXCSR","TSTXCSR","TOETXCSR","SRFIFOERR0","SRFIFOERR1","IRQ6IE","MDIOCSR","MDIOTXD","MDIORXD","IRQ6SR","TXCSR0","TXCSR1","BUFMGRCR","TSICR0","TSICR1","TSICR2","TSICR3","TSISR0","TSISR1","TSISR2","TSISR3","FESR","FEIE","FEISRIF","SCHDLEN","EITPFEN","EITFSMSR","EITBUFSR","PIDCTRL","SIDCTRL","SIICSR0","SIORATE","SIICR0","SIICR1","SIICR2","SIICR3","MACSR0","MACSR1","SRCONFIG","MACSRIE","MACSRIF","TCPEN","TCPRESET","TCPCONNECTED","TCPCONNIF","TCPCONNIE","TCPTXBUFSR","RXCOFFSET","HTTPTS","NOSTREAM","NOSTREAMEN","IMAGEADDRH","BOOTCSR","TSRATE0","TSRATE1","MACRXWCNT","TDCFG0","TDCFG1","TDCFG4","CRC32H","CRC32L","SIMFLAGS"};
#define SETREGOFFSETS const int REGOFFSET[80] = {0, 4, 8, 12, 16, 16, 20, 24, 28, 32, 36, 40, 44, 48, 52, 52, 56, 60, 64, 68, 72, 76, 80, 84, 88, 92, 96, 100, 104, 108, 112, 116, 120, 124, 128, 132, 136, 140, 144, 148, 152, 156, 160, 164, 168, 172, 176, 180, 184, 188, 192, 196, 196, 196, 200, 204, 208, 212, 216, 220, 224, 228, 232, 236, 240, 244, 248, 252, 256, 260, 264, 268, 272, 276, 280, 284, 288, 292, 296, 300};
#define NUMREGIONS 33
#define SETEBRNAMES const char EBRNAME[33][67] = {"TOERX","MACRX","TSRX","TOERX_SRFIFO","MACRX_SRFIFO","TSRX_SRFIFO","MACTSTX_SRFIFO","TSTX_SRFIFO","TOETX_SRFIFO","TOERX_LIST","MACRX_LIST","TSRX_LIST","MACTX_LIST","TSTX_LIST","TOETX_LIST","CPUTX","FIRST_EBR","VCHECK","SIDLUT0","SIDLUT1","PIDLUT0","PIDLUT1","PIDLUT2","PIDLUT3","IPTXLUT0","IPTXLUT1","SIDRATE","FIFOCTRL","I2CDEVS","RTPSEQ","SIIEVENT","IPRXLUT0","IPRXLUT1"};
#define SETEBRSA const int EBRSA[33] = {0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0x00000, 0x04000, 0x06000, 0x1E800, 0x1EC00, 0x10000, 0x14000, 0x0C000, 0x0E000, 0x1E000, 0x18000, 0x1F000, 0x1F200, 0x1F400, 0x0A000, 0x0B000};
#define SETEBREA const int EBREA[33] = {0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0x03FFF, 0x05FFF, 0x06FFF, 0x1EBFF, 0x1EFFF, 0x12FFF, 0x16FFF, 0x0DFFF, 0x0FFFF, 0x1E7FF, 0x19FFF, 0x1F1FF, 0x1F3FF, 0x1F5FF, 0x0AFFF, 0x0BFFF};

#endif
