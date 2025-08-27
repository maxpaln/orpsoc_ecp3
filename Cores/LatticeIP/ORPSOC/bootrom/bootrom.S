//////////////////////////////////////////////////////////////////////
///                                                               //// 
/// bootrom                                                       ////
///                                                               ////
/// Assembly programs to be embedded inside system to aid boot    ////
///                                                               ////
/// Julius Baxter, julius@opencores.org                           ////
///                                                               ////
//////////////////////////////////////////////////////////////////////
////                                                              ////
//// Copyright (C) 2009, 2010 Authors and OPENCORES.ORG           ////
////                                                              ////
//// This source file may be used and distributed without         ////
//// restriction provided that this copyright statement is not    ////
//// removed from the file and that any derivative work contains  ////
//// the original copyright notice and the associated disclaimer. ////
////                                                              ////
//// This source file is free software; you can redistribute it   ////
//// and/or modify it under the terms of the GNU Lesser General   ////
//// Public License as published by the Free Software Foundation; ////
//// either version 2.1 of the License, or (at your option) any   ////
//// later version.                                               ////
////                                                              ////
//// This source is distributed in the hope that it will be       ////
//// useful, but WITHOUT ANY WARRANTY; without even the implied   ////
//// warranty of MERCHANTABILITY or FITNESS FOR A PARTICULAR      ////
//// PURPOSE.  See the GNU Lesser General Public License for more ////
//// details.                                                     ////
////                                                              ////
//// You should have received a copy of the GNU Lesser General    ////
//// Public License along with this source; if not, download it   ////
//// from http://www.opencores.org/lgpl.shtml                     ////
////                                                              ////
//////////////////////////////////////////////////////////////////////

// Defines for which bootrom app to use are in board.h - TODO: use the
// processed orspoc-defines.v file for this define. It makes more sense
// as this software ends up as gates.
	
#include "board.h"

#define HOSTIF_BOOT

#ifdef HOSTIF_BOOT
#include "hostIfMapping.h"

// Register Uses:
// r13: Temporary GPR
// r8 : HostIF Bus Address
// r7 : Primary Linux Image SPI Address
// r6 : Fallback Linux Image SPI Address
// r5 : Current register address from hostIfMapping.h
// r4 : Current Word loaded from hostIfMapping.h
// r3 : Current Data Masked and Shifted from r4
// r2 : Active Linux Image SPI Address
// r1 : RAM Bus Address
// r0 : Zero

#define HOSTIF_BASE_ADDR                     0x93000000 

boot_init:
	l.movhi  r0, 0
	l.movhi  r1, RAM_LOAD_BASE

hostif_boot_init:
	l.movhi  r8, hi(HOSTIF_BASE_ADDR)          /* Load upper bytes of HOSTIF address into r8 */
  l.movhi  r5, hi(_BOOTCFG)                  /* Load the upper bytes of the BOOTCFG address */
	l.or     r5, r5, r8                        /* OR with the HOSTIF Base Address */
	l.ori    r5, r5, lo(_BOOTCFG)              /* Load lower bytes of BOOTCFG address */
	l.lwz    r4, 0x0(r5)                       /* Read back contents from BOOTCFG...  */
	l.movhi  r3, 0x0
  l.ori    r3, r3, BOOTCFG_PRIMARY_MASK      /* Mask the Primary Image bits */
  l.and    r3, r4, r3
  l.srli   r3, r3, BOOTCFG_PRIMARY_SHIFT     /* Shift bits to LSB                    */
  l.slli   r7, r3, 0x8                       /* Load r7 with shifted address */
	l.movhi  r3, 0x0
  l.ori    r3, r3, BOOTCFG_FACTORY_MASK      /* Mask the Primary Image bits */
  l.and    r3, r4, r3
  l.srli   r3, r3, BOOTCFG_FACTORY_SHIFT     /* Shift bits to LSB */
  l.slli   r6, r3, 0x8                       /* Load r6 with shifted address */

hostif_boot_process:
  l.movhi  r5, hi(_SAFIFOCTRL_SA)
	l.or     r5, r5, r8
	l.ori    r5, r5, lo(_SAFIFOCTRL_SA)
  l.sw     0x0(r5), r0                       /* Write Image Start Address in DDR */
  l.movhi  r13, 0x007F
  l.ori    r13, r13, 0xFFFF
  l.movhi  r5, hi(_SAFIFOCTRL_EA)
	l.or     r5, r5, r8
	l.ori    r5, r5, lo(_SAFIFOCTRL_EA)
  l.sw     0x0(r5), r13                      /* Write Image End Address in DDR */
  l.movhi  r5, hi(_BOOTCSR)                  /* Load the upper bytes of the BOOTCSR address */
	l.or     r5, r5, r8                        /* OR with the HOSTIF Base Address */
	l.ori    r5, r5, lo(_BOOTCSR)              /* Load lower bytes of BOOTCSR address */
	l.lwz    r4, 0x0(r5)                       /* Read back contents from BOOTCSR...  */
	l.movhi  r3, 0x0
  l.ori    r3, r3, BOOTCSR_MAXBITES_MASK     /* Mask the MAX_BITES bits */
  l.and    r3, r4, r3
  l.srli   r13, r3, BOOTCSR_MAXBITES_SHIFT   /* Shift bits to LSB */
  l.movhi  r5, hi(_WATCHDOG)                 /* Load the upper bytes of the WATCHDOG address */
	l.or     r5, r5, r8                        /* OR with the HOSTIF Base Address */
	l.ori    r5, r5, lo(_WATCHDOG)             /* Load lower bytes of WATCHDOG address */
	l.lwz    r4, 0x0(r5)                       /* Read back contents from WATCHDOG... */
	l.movhi  r3, 0x0
  l.ori    r3, r3, WATCHDOG_BITES_MASK       /* Mask the WD Bites bits */
  l.and    r3, r4, r3
  l.srli   r3, r3, WATCHDOG_BITES_SHIFT      /* Shift bits to LSB */
	l.movhi  r2, 0                             /* Initialise register for Image Location */
  l.sfgeu  r3, r13                           /* Check to see if WD has expired too many times */
  l.bf     load_image_init_copy              /* Switch to load of fallback image if WD expired */
  l.or     r2, r2, r6                        /* Load the Fallback Image location */
	l.movhi  r2, 0                             /* Initialise register for Image Location */
  l.or     r2, r2, r7                        /* Load the Primary Image location */

load_image_init_copy:
  l.movhi  r5, hi(_IMAGEADDRH)               /* Load the upper bytes of IMAGEADDRH */
	l.or     r5, r5, r8                        /* OR with the HOSTIF Base Address */
	l.ori    r5, r5, lo(_IMAGEADDRH)           /* Load lower bytes of IMAGEADDRH */
  l.sw     0x0(r5), r2                       /* Write the Linux Location Address to the HOSTIF */
  l.jal    init_buffer_manager
  l.nop
  l.movhi  r5, hi(_BOOTCSR)                  /* Load the upper bytes of the BOOTCSR address */
	l.or     r5, r5, r8                        /* OR with the HOSTIF Base Address */
	l.ori    r5, r5, lo(_BOOTCSR)              /* Load lower bytes of BOOTCSR address */
  l.movhi  r4, 0x0
  l.ori    r4, r4, 0x1
  l.slli   r4, r4, BOOTCSR_COPY_GO_SHIFT     /* Shift the 'Copy Go' bit to the right position */
  l.sw     0x0(r5), r4

check_image_copy_status:
	l.lwz    r4, 0x0(r5)                       /* Read back contents from BOOTCSR... */
	l.movhi  r3, 0x0
  l.ori    r3, r3, BOOTCSR_NOIMAGE           /* Mask the NOIMAGE bits */
  l.and    r3, r4, r3
  l.srli   r3, r3, BOOTCSR_NOIMAGE_SHIFT     /* Shift bits to LSB */
  l.sfeqi  r3, 0x1                           /* Check to see there was NOIMAGE */
  l.bf     check_dead_board                  /* If NOIMAGE, Check if Dead Board or Try Fallback Image*/
  l.nop
	l.movhi  r3, 0x0
  l.ori    r3, r3, BOOTCSR_COPY_DONE         /* Mask the Copy Done bits */
  l.and    r3, r4, r3
  l.srli   r3, r3, BOOTCSR_COPY_DONE_SHIFT   /* Shift bits to LSB */
  l.sfeqi  r3, 0x1                           /* Check to see COPY_DONE */
  l.bnf    check_image_copy_status
  l.nop

check_crc:
	l.movhi  r3, 0x0
  l.ori    r3, r3, BOOTCSR_CRCVALID          /* Mask the CRC bits */
  l.and    r3, r4, r3
  l.srli   r3, r3, BOOTCSR_CRCVALID_SHIFT    /* Shift bits to LSB */
  l.sfeqi  r3, 0x1                           /* Check to see CRC OK */
  l.bnf    check_dead_board                  /* If CRC Fail, Check if Dead Board or Try Fallback Image*/
  l.nop

jump_to_reset_vector:
  l.movhi  r3, 0x0                           /* reset r3 to 0x0 - for Linux it needs to contain a word aligned address value */
	l.ori 	 r1, r1, RESET_ADDR
	l.jr 	   r1
	l.nop
	
check_dead_board:
  l.sfeq   r2, r7
	l.movhi  r2, 0                             /* Initialise register for Image Location */
  l.bf     load_image_init_copy              /* Switch to load of fallback image if WD expired */
  l.or     r2, r2, r6                        /* Load the Fallback Image location */

init_mac_image_go:
  l.jal    init_buffer_manager
  l.nop
  l.movhi  r5, hi(_BOOTCSR)                  /* Load the upper bytes of the BOOTCSR address */
	l.or     r5, r5, r8                        /* OR with the HOSTIF Base Address */
	l.ori    r5, r5, lo(_BOOTCSR)              /* Load lower bytes of BOOTCSR address */
  l.movhi  r4, 0x0
  l.ori    r4, r4, 0x1
  l.slli   r4, r4, BOOTCSR_MACIMAGE_GO_SHIFT /* Shift the 'Mac Image Go' bit to the right position */
  l.sw     0x0(r5), r4                       /* Tell the HostIF to load image from MAC */

wait_for_mac_image_done:
	l.lwz    r4, 0x0(r5)                       /* Read back contents from BOOTCSR... */
	l.movhi  r3, 0x0
  l.ori    r3, r3, BOOTCSR_MAC_DONE          /* Mask the MAC_DONE bits */
  l.and    r3, r4, r3
  l.srli   r3, r3, BOOTCSR_MAC_DONE_SHIFT    /* Shift bits to LSB */
  l.sfeqi  r3, 0x1                           /* Check to see if the MAC Image has been loaded */
  l.bnf    wait_for_mac_image_done           /* If not DONE, retry ad-infinitum*/
  l.nop
	l.movhi  r3, 0x0
  l.ori    r3, r3, BOOTCSR_CRCVALID          /* Mask the Copy Done bits */
  l.and    r3, r4, r3
  l.srli   r3, r3, BOOTCSR_CRCVALID_SHIFT    /* Shift bits to LSB */
  l.sfeqi  r3, 0x1                           /* Check to see COPY_DONE */
  l.bnf    init_mac_image_go
  l.nop
  l.j      jump_to_reset_vector
  l.nop

init_buffer_manager:
  l.movhi  r5, hi(_BUFMGRCR)                 /* Load the upper bytes of BUFMGRCR */
	l.or     r5, r5, r8                        /* OR with the HOSTIF Base Address */
	l.ori    r5, r5, lo(_BUFMGRCR)             /* Load lower bytes of BUFMGRCR */
  l.sw     0x0(r5), r0                       /* Disable buffer manager to access pointers */
  l.movhi  r5, hi(_SAFIFOCTRL_IN)            /* Initialise remainder of Buffer Manager registers */
	l.or     r5, r5, r8
	l.ori    r5, r5, lo(_SAFIFOCTRL_IN)
  l.sw     0x0(r5), r0
  l.movhi  r5, hi(_SAFIFOCTRL_OUT)
	l.or     r5, r5, r8
	l.ori    r5, r5, lo(_SAFIFOCTRL_OUT)
  l.sw     0x0(r5), r0
  l.movhi  r5, hi(_SAFIFOCTRL_WCNT)
	l.or     r5, r5, r8
	l.ori    r5, r5, lo(_SAFIFOCTRL_WCNT)
  l.sw     0x0(r5), r0
  l.movhi  r5, hi(_SAFIFOCTRL_PKTCNT)
	l.or     r5, r5, r8
	l.ori    r5, r5, lo(_SAFIFOCTRL_PKTCNT)
  l.sw     0x0(r5), r0
  l.movhi  r13, 0x0
  l.ori    r13, r13, 0x4000
  l.movhi  r5, hi(_BUFMGRCR)
	l.or     r5, r5, r8
	l.ori    r5, r5, lo(_BUFMGRCR)
  l.sw     0x0(r5), r13                      /* (re)enable buffer manager Rx Only */
  l.jr     r9
  l.nop

#endif

#ifdef BOOTROM_SPI_FLASH
	
	/* Assembly program to go into the boot ROM */
	/* For use with simple_spi SPI master core and standard SPI flash
	   interface-compatible parts (ST M25P16 for example.)*/
	/* Currently just loads a program from SPI flash into RAM */
	/* Assuming address at RAM_LOAD_BASE gets clobbered, we need
	   a byte writable address somewhere!*/

#define SPI_BASE SPI0_BASE
/* simple_spi driver */	
#define SPI_SPCR 0x0
#define SPI_SPSR 0x1
#define SPI_SPDR 0x2
#define SPI_SPER 0x3
#define SPI_SPSS 0x4

#define SPI_SPCR_XFER_GO 0x51
#define SPI_SPSS_INIT 0x1
#define SPI_SPSR_RX_CHECK 0x01 /* Check bit 0 is cleared, fifo !empty*/
	
#define RAM_LOAD_BASE SDRAM_BASE
#define RESET_ADDR 0x100

/*#define BOOTROM_ADDR_BYTE2 0x20*/
/*#define BOOTROM_ADDR_BYTE1 0x00*/
/*#define BOOTROM_ADDR_BYTE0 0x00*/

boot_init:	
	l.movhi r0, 0                        /* 0001 1000 000x xxx0 0000 0000 0000 0000 :  0: 0x18000000 */
	l.movhi r1, RAM_LOAD_BASE            /* 0001 1000 001x xxx0 0000 0000 0000 0000 :  1: 0x18200000 */
	l.movhi r4, hi(SPI_BASE)             /* 0001 1000 100x xxx0 1011 0000 0000 0000 :  2: 0x1880b000 */
	l.movhi r7, 0                        /* 0001 1000 111x xxx0 0000 0000 0000 0000 :  3: 0x18e00000 */

spi_init:
	l.ori 	r2, r0, SPI_SPCR_XFER_GO /* Setup SPCR with enable bit set */          /*  4: 0xa8400051 */
	l.sb 	SPI_SPCR(r4), r2                                                         /*  5: 0xd8041000 */
	l.sb  	SPI_SPSS(r4), r0         /* Clear SPI slave selects */                 /*  6: 0xd8040004 */
	l.ori 	r6, r0, SPI_SPSS_INIT                                                  /*  7: 0xa8c00001 */
	l.sb  	SPI_SPSS(r4), r6         /* Set appropriate slave select */            /*  8: 0xd8043004 */
	l.jal	spi_xfer                                                                 /*  9: 0x04000019 */
	l.ori 	r3, r0, 0x3              /* READ command opcode for SPI device*/       /* 10: 0xa8600003 */
	l.jal 	spi_xfer                                                               /* 11: 0x04000017 */ 
#ifdef BOOTROM_ADDR_BYTE2
	l.ori 	r3, r0, BOOTROM_ADDR_BYTE2 /* Use addr if defined. MSB first */        /* 12: 0xa8600020 */
#else	
	l.or 	r3, r0, r0                                                               /* 12: 0xa8600000 */
#endif	
	l.jal 	spi_xfer                                                               /* 13: 0x04000015 */
#ifdef BOOTROM_ADDR_BYTE1
	l.ori 	r3, r0, BOOTROM_ADDR_BYTE1                                             /* 14: 0xa8600000 */
#else	
	l.or 	r3, r0, r0                                                               /* 14: 0xa8600000 */
#endif	
	l.jal 	spi_xfer                                                               /* 15: 0x04000013 */
#ifdef BOOTROM_ADDR_BYTE0
	l.ori 	r3, r0, BOOTROM_ADDR_BYTE0                                             /* 16: 0xa8600000 */
#else	
	l.or 	r3, r0, r0                                                               /* 16: 0xa8600000 */
#endif	
	l.movhi r6, 0                                                                  /* 17: 0x18c00000 */
	l.movhi r7, 0xffff	                                                           /* 18: 0x18e0ffff */

copy:	
	l.jal 	spi_xfer         /* Read a byte into r3 */                             /* 19: 0x0400000f */
	l.add 	r8, r1, r6       /* Calculate store address */                         /* 20: 0xe1013000 */
	l.sb 	0(r8), r3        /* Write byte to memory */                              /* 21: 0xd8081800 */
	l.addi 	r6, r6, 1        /* Increment counter */                               /* 22: 0x9cc60001 */
	l.sfeqi r6, 0x4          /* Is this the first word ?*/                         /* 23: 0xbc060004 */
	l.bf 	store_sizeword   /* put sizeword in the register */                      /* 24: 0x10000008 */
	l.sfeq 	r6, r7           /* Check if we've finished loading the words */       /* 25: 0xe4063800 */
	l.bnf 	copy             /* Continue copying if not last word */               /* 26: 0x0ffffff9 */
	l.nop                                                                          /* 27: 0x15000000 */

goto_reset:
  l.ori   r3, r0, r0       /* reset r3 to 0x0 - for Linux it needs to contain a word aligned address value */ /* 28: 0xa8600000 */
	l.ori 	r1, r1, RESET_ADDR                                                     /* 29: 0xa8210100 */
	l.jr 	r1                                                                       /* 30: 0x44000800 */
	l.sb  	SPI_SPSS(r4), r0 /* Clear SPI slave selects */                         /* 31: 0xd8040004 */
	
store_sizeword:                                                                  
#ifdef SPI_RETRY_IF_INSANE_SIZEWORD
	l.lwz 	r7, 0(r1)        /* Size word is in first word of SDRAM */
	l.srli	r10, r7, 16	 /* Chop the sizeword we read in half */
	l.sfgtui r10, 0x0200	 /* It's unlikely we'll ever load > 32MB */
	l.bf	boot_init
	l.nop
	l.j 	copy
	l.nop

#else	
	l.j 	copy                                                                     /* 32: 0x03fffff3 */
	l.lwz 	r7, 0(r1)         /* Size word is in first word of SDRAM */            /* 33: 0x84e10000 */
#endif
	
spi_xfer:
	l.sb 	SPI_SPDR(r4), r3  /* Dummy write what's in r3 */                         /* 34: 0xd8041802 */
	l.ori 	r3, r0, SPI_SPSR_RX_CHECK /* r3 = , ensure loop just once */           /* 35: 0xa8600001 */
spi_xfer_poll:
	l.andi 	r3, r3, SPI_SPSR_RX_CHECK /* AND read fifo bit empty */                /* 36: 0xa4630001 */
	l.sfeqi r3, SPI_SPSR_RX_CHECK    /* is bit set? ... */                         /* 37: 0xbc030001 */
	l.bf 	spi_xfer_poll     /* ... if so, rxfifo empty, keep polling */            /* 38: 0x13fffffe */
	l.lbz 	r3, SPI_SPSR(r4) /* Read SPSR */                                       /* 39: 0x8c640001 */
	l.jr 	r9                                                                       /* 40: 0x44004800 */
	l.lbz 	r3, SPI_SPDR(r4) /* Get data byte */                                   /* 41: 0x8c640002 */
#endif

#ifdef BOOTROM_GOTO_RESET
	/* Jump to reset vector in the SDRAM */
	l.movhi r0, 0
	l.movhi r4, SDRAM_BASE
	l.ori 	r4, r4, 0x100
	l.jr 	r4
	l.nop
#endif	

#ifdef BOOTROM_LOOP_AT_ZERO

	/* Don't load app via SPI, instead just put an infinite loop into bottom
	of memory and jump there.
	*/
	l.movhi r0, 0
	l.movhi r4, SDRAM_BASE
	l.sw 	0x0(r4), r0
	l.movhi r5, hi(0x15000001) /* A l.nop 1 so sim exits if this enabled */
	l.ori 	r5, r5, lo(0x15000001)
	l.sw 	0x4(r4), r5
	l.sw 	0x8(r4), r5
	l.sw 	0xc(r4), r5
	l.jr 	r4
	l.nop
#endif

#ifdef BOOTROM_LOOP_IN_ROM

	/* Don't load app via SPI, instead just put an infinite loop into bottom
	of memory and jump there.
	*/
	l.movhi r0, 0
	l.nop 	0x1
	l.j 	0
	l.nop
	l.nop 
#endif
