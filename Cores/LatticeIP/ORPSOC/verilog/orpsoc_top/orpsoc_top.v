//////////////////////////////////////////////////////////////////////
///                                                               //// 
/// ORPSoC top level                                              ////
///                                                               ////
/// Define I/O ports, instantiate modules                         ////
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

`include "orpsoc-defines.v"

module orpsoc_top # (
  parameter                                 JTAG_DEBUG = "TRUE",
  parameter                                 ECP5_DDR3  = "TRUE",
  parameter                                 NAND_SPI   = "TRUE",
  parameter                                 hostif0_aw = 19,
  parameter                                 rom0_aw    = 6,
  parameter                                 uart0_aw   = 3,
  parameter                                 spi0_aw    = 3,
  parameter                                 spi1_aw    = 3,
  parameter                                 wb_dw      = 32,
  parameter                                 wb_aw      = 32,
  parameter                                 BM_WIDTH   = 64
  ) ( 
  // UART Ports
  input                                     uart0_srx_pad_i,
  output                                    uart0_stx_pad_o, 

  // FPGA Boot SPI Ports
  input                                     spi0_miso_i,
  output                                    spi0_sck_o,
  output                                    spi0_mosi_o,
  output                                    spi0_hold_n_o,
  output                                    spi0_w_n_o,
  output                                    spi0_ss_o,
    
  // Nand Flash SPI Ports
  input                                     spi1_miso_i,
  output                                    spi1_sck_o,
  output                                    spi1_mosi_o,
  output                                    spi1_hold_n_o,
  output                                    spi1_w_n_o,
  output                                    spi1_ss_o,
    
  // ORPSOC Processor DDR3 Memory
  inout  [`ddr3_mem_ctrl_DATA_WIDTH-1:0]    ddr3_memem_ddr_data,
  inout  [`ddr3_mem_ctrl_DQS_WIDTH-1:0]     ddr3_memem_ddr_dqs,
  output [`ddr3_mem_ctrl_CLKO_WIDTH-1:0]    ddr3_memem_ddr_clk,
  output [`ddr3_mem_ctrl_CKE_WIDTH-1:0]     ddr3_memem_ddr_cke,
  output                                    ddr3_memem_ddr_ras_n,
  output                                    ddr3_memem_ddr_cas_n,
  output                                    ddr3_memem_ddr_we_n,
  output [`ddr3_mem_ctrl_CS_WIDTH-1:0]      ddr3_memem_ddr_cs_n,
  `ifdef ddr3_mem_ctrl_CS_WIDTH_1
  output                                    ddr3_memem_ddr_odt,
  `else
  output [`ddr3_mem_ctrl_CS_WIDTH -1 :0]    ddr3_memem_ddr_odt,
  `endif
  output [`ddr3_mem_ctrl_DATA_WIDTH/8-1:0]  ddr3_memem_ddr_dm,
  output [`ddr3_mem_ctrl_BANK_WIDTH-1:0]    ddr3_memem_ddr_ba,
  output [`ddr3_mem_ctrl_ROW_WIDTH-1:0]     ddr3_memem_ddr_addr,
  output                                    ddr3_memem_ddr_reset_n,

  // Buffer Manager Interface
  input                                     bm_clk,
  input                                     bm_req,
  input                                     bm_wrt,
  input  [31:0]                             bm_addr,
  input                                     bm_wdata_valid,
  input                                     bm_wdata_eot,
  input  [(BM_WIDTH/8*9)-1:0]               bm_wdata,
  output                                    bm_ack,
  output                                    bm_rdata_valid,
  output                                    bm_rdata_eot,
  output  [BM_WIDTH-1:0]                    bm_rdata,

  // DDR3B Wishbone Ports
  output                                    wbs_d_ddr3B_cyc_o,
  output                                    wbs_d_ddr3B_stb_o,
  output [2:0]                              wbs_d_ddr3B_cti_o,
  output [1:0]                              wbs_d_ddr3B_bte_o,
  output [3:0]                              wbs_d_ddr3B_sel_o,
  output                                    wbs_d_ddr3B_we_o,
  output [31:0]                             wbs_d_ddr3B_adr_o,
  output [31:0]                             wbs_d_ddr3B_dat_o,
  input                                     wbs_d_ddr3B_ack_i,
  input  [31:0]                             wbs_d_ddr3B_dat_i,
  input                                     wbs_d_ddr3B_err_i,
  input                                     wbs_d_ddr3B_rty_i,

  // Host IF Ports
  input   [31:0]                            wbs_d_hostif_dat_i,
  input                                     wbs_d_hostif_ack_i,
  input                                     wbs_d_hostif_err_i,
  input   [7:0]                             hostif_irq_i,
  output  [31:0]                            wbs_d_hostif_adr_o,
  output  [31:0]                            wbs_d_hostif_dat_o,
  output  [3:0]                             wbs_d_hostif_sel_o,
  output                                    wbs_d_hostif_we_o,
  output                                    wbs_d_hostif_cyc_o,
  output                                    wbs_d_hostif_stb_o,
  output  [2:0]                             wbs_d_hostif_cti_o,
  output  [1:0]                             wbs_d_hostif_bte_o,
  output                                    DDR3PLL_wb_clk_o,
  output                                    wb_rst_o,
  output                                    ddr3_clk_good_o,
  output                                    clk_osc,

  // JTAG Debug Ports
  output                                    tdo_pad_o,
  input                                     tms_pad_i,
  input                                     tck_pad_i,
  input                                     tdi_pad_i,

  // 125 MHz Clock generated by ORPSOC
  output                                    clk_125_o,
  
  `ifdef ext_or1k_rst
  input                                     ext_or1k_rst_i,
  `endif
  input                                     clk_pad_i,
  input                                     rst_n_pad_i
);
  
   ////////////////////////////////////////////////////////////////////////
   //
   // Clock and reset generation module
   // 
   ////////////////////////////////////////////////////////////////////////

   wire           wb_clk;
   wire           wb_rst;
   wire           dbg_tck;
   wire           async_rst;
   wire           ddr3_rst_n;
   wire           ddr3_clk_good;
   wire           clk_125 /* synthesis syn_keep=1 */;

   assign         clk_125_o       = clk_125;
   assign         ddr3_clk_good_o = ddr3_clk_good;

//   `ifdef ext_wb_rst
//      assign wb_rst = wb_rst_i;              // from Triax design
//   `else
//      wire wb_rst_clk_gen;
//      assign wb_rst = wb_rst_clk_gen;        // from clk_gen
//   `endif

  clkgen # (
    .JTAG_DEBUG            (JTAG_DEBUG),
    .ECP5_DDR3             (ECP5_DDR3)
  ) clkgen0 (
    .clk_osc               (clk_osc),
    .clk_125               (clk_125),
    .clk_wb                (wb_clk),
    .wb_rst                (wb_rst),
    .ddr3_clk_good         (ddr3_clk_good),
    .ddr3_rst_n            (ddr3_rst_n),
    .tck_pad_i             (tck_pad_i),
    .clk_tck               (dbg_tck),
    .rst_tck               (async_rst),

    // Clock and Reset Inputs from Board
    .clk_pad_i             (clk_pad_i),
    .rst_n_pad_i           (rst_n_pad_i)
  );
  
  ////////////////////////////////////////////////////////////////////////
  //
  // WIshbone Arbiter and Modules interconnections
  //
  ////////////////////////////////////////////////////////////////////////

  `include "wb_intercon.vh"

  ////////////////////////////////////////////////////////////////////////
  //
  // OpenRISC processor
  // 
  ////////////////////////////////////////////////////////////////////////

  // 
  // Wires
  // 
   
  wire [31:0]           or1k_irq;

  wire [31:0]           or1k_dbg_dat_i;
  wire [31:0]           or1k_dbg_adr_i;
  wire                  or1k_dbg_we_i;
  wire                  or1k_dbg_stb_i;
  wire                  or1k_dbg_ack_o;
  wire [31:0]           or1k_dbg_dat_o;
  
  wire                  or1k_dbg_stall_i;
  wire                  or1k_dbg_ewt_i;
  wire [3:0]            or1k_dbg_lss_o;
  wire [1:0]            or1k_dbg_is_o;
  wire [10:0]           or1k_dbg_wp_o;
  wire                  or1k_dbg_bp_o;
  wire                  or1k_dbg_rst;   
  
  wire                  or1k_rst;

  mor1kx #(
   .FEATURE_MULTIPLIER("LATTICE_ECP5_MULT"),
   .FEATURE_DEBUGUNIT("ENABLED"),
   .FEATURE_CMOV("ENABLED"),
   .FEATURE_INSTRUCTIONCACHE("ENABLED"),
   .OPTION_ICACHE_BLOCK_WIDTH(5),
   .OPTION_ICACHE_SET_WIDTH(8),
   .OPTION_ICACHE_WAYS(2),
   .OPTION_ICACHE_LIMIT_WIDTH(32),
   .FEATURE_IMMU("ENABLED"),
   .FEATURE_DATACACHE("ENABLED"),
   .OPTION_DCACHE_BLOCK_WIDTH(5),
   .OPTION_DCACHE_SET_WIDTH(8),
   .OPTION_DCACHE_WAYS(2),
   .OPTION_DCACHE_LIMIT_WIDTH(31),
   .FEATURE_DMMU("ENABLED"),
   .OPTION_PIC_TRIGGER("LATCHED_LEVEL"),
  
   .IBUS_WB_TYPE("B3_REGISTERED_FEEDBACK"),
   .DBUS_WB_TYPE("B3_REGISTERED_FEEDBACK"),
   .OPTION_CPU0("CAPPUCCINO"),
   .OPTION_RESET_PC(32'hf0000000)
  ) mor1kx0 (
   .iwbm_adr_o(wb_m2s_or1k_i_adr),
   .iwbm_stb_o(wb_m2s_or1k_i_stb),
   .iwbm_cyc_o(wb_m2s_or1k_i_cyc),
   .iwbm_sel_o(wb_m2s_or1k_i_sel),
   .iwbm_we_o (wb_m2s_or1k_i_we),
   .iwbm_cti_o(wb_m2s_or1k_i_cti),
   .iwbm_bte_o(wb_m2s_or1k_i_bte),
   .iwbm_dat_o(wb_m2s_or1k_i_dat),
 
   .dwbm_adr_o(wb_m2s_or1k_d_adr),
   .dwbm_stb_o(wb_m2s_or1k_d_stb),
   .dwbm_cyc_o(wb_m2s_or1k_d_cyc),
   .dwbm_sel_o(wb_m2s_or1k_d_sel),
   .dwbm_we_o (wb_m2s_or1k_d_we),
   .dwbm_cti_o(wb_m2s_or1k_d_cti),
   .dwbm_bte_o(wb_m2s_or1k_d_bte),
   .dwbm_dat_o(wb_m2s_or1k_d_dat),
  
   .clk(wb_clk),
   .rst(or1k_rst),
  
   .iwbm_err_i(wb_s2m_or1k_i_err),
   .iwbm_ack_i(wb_s2m_or1k_i_ack),
   .iwbm_dat_i(wb_s2m_or1k_i_dat),
   .iwbm_rty_i(wb_s2m_or1k_i_rty),
  
   .dwbm_err_i(wb_s2m_or1k_d_err),
   .dwbm_ack_i(wb_s2m_or1k_d_ack),
   .dwbm_dat_i(wb_s2m_or1k_d_dat),
   .dwbm_rty_i(wb_s2m_or1k_d_rty),
  
   .irq_i(or1k_irq),
  
   .du_addr_i(or1k_dbg_adr_i[15:0]),
   .du_stb_i(or1k_dbg_stb_i),
   .du_dat_i(or1k_dbg_dat_i),
   .du_we_i(or1k_dbg_we_i),
   .du_dat_o(or1k_dbg_dat_o),
   .du_ack_o(or1k_dbg_ack_o),
   .du_stall_i(or1k_dbg_stall_i),
   .du_stall_o(or1k_dbg_bp_o),

   // Unused Ports
   .avm_d_address_o(),
   .avm_d_byteenable_o(),
   .avm_d_read_o(),
   .avm_d_burstcount_o(),
   .avm_d_write_o(),
   .avm_d_writedata_o(),
   .avm_i_address_o(),
   .avm_i_byteenable_o(),
   .avm_i_read_o(),
   .avm_i_burstcount_o(),
   .avm_d_readdata_i(),
   .avm_d_waitrequest_i(),
   .avm_d_readdatavalid_i(),
   .avm_i_readdata_i(),
   .avm_i_waitrequest_i(),
   .avm_i_readdatavalid_i()
  );
  
  ////////////////////////////////////////////////////////////////////////
  //
  // DDR3B IF
  //
  ////////////////////////////////////////////////////////////////////////

  assign wbs_d_ddr3B_cyc_o    = wb_m2s_ddr3B_cyc;
  assign wbs_d_ddr3B_stb_o    = wb_m2s_ddr3B_stb;
  assign wbs_d_ddr3B_cti_o    = wb_m2s_ddr3B_cti;
  assign wbs_d_ddr3B_bte_o    = wb_m2s_ddr3B_bte;
  assign wbs_d_ddr3B_sel_o    = wb_m2s_ddr3B_sel;
  assign wbs_d_ddr3B_we_o     = wb_m2s_ddr3B_we;
  assign wbs_d_ddr3B_adr_o    = wb_m2s_ddr3B_adr;
  assign wbs_d_ddr3B_dat_o    = wb_m2s_ddr3B_dat;
  assign wb_s2m_ddr3B_ack     = wbs_d_ddr3B_ack_i;
  assign wb_s2m_ddr3B_dat     = wbs_d_ddr3B_dat_i;
  assign wb_s2m_ddr3B_err     = wbs_d_ddr3B_err_i;
  assign wb_s2m_ddr3B_rty     = wbs_d_ddr3B_rty_i;

  ////////////////////////////////////////////////////////////////////////
  //
  // Triax Host IF
  //
  ////////////////////////////////////////////////////////////////////////

  assign wbs_d_hostif_adr_o   = wb_m2s_hostif0_adr[hostif0_aw-1:0];
  assign wbs_d_hostif_dat_o   = wb_m2s_hostif0_dat;
  assign wbs_d_hostif_sel_o   = wb_m2s_hostif0_sel;
  assign wbs_d_hostif_we_o    = wb_m2s_hostif0_we;
  assign wbs_d_hostif_cyc_o   = wb_m2s_hostif0_cyc;
  assign wbs_d_hostif_stb_o   = wb_m2s_hostif0_stb;
  assign wbs_d_hostif_cti_o   = wb_m2s_hostif0_cti;
  assign wbs_d_hostif_bte_o   = wb_m2s_hostif0_bte;

  assign wb_s2m_hostif0_dat   = wbs_d_hostif_dat_i;
  assign wb_s2m_hostif0_ack   = wbs_d_hostif_ack_i;
  assign wb_s2m_hostif0_err   = wbs_d_hostif_err_i;
  assign wb_s2m_hostif0_rty   = 1'b0;

  assign DDR3PLL_wb_clk_o     = wb_clk;
  assign wb_rst_o             = wb_rst;

  ////////////////////////////////////////////////////////////////////////
  //
  // Memory Instantiation
  // 
  ////////////////////////////////////////////////////////////////////////
      
  generate
    if (ECP5_DDR3 == "TRUE") begin : ecp5_ddr3
      ////////////////////////////////////////////////////////////////////////
      // Lattice DDR3 Interface
      ////////////////////////////////////////////////////////////////////////

      lattice_ecp5_ddr3_if # (
        .aw                       (wb_aw),
        .dw                       (wb_dw),
        .BM_WIDTH                 (BM_WIDTH),
        .READ_PREFETCH_THRESHOLD  (28),
        .READ_PREFETCH_BST_LENGTH (32)
      ) lattice_ddr3_if (
        // Wishbone Signals
        // Inputs
        .wb_clk                   (wb_clk),
        .wb_rst                   (wb_rst),
        .wb_stb_i                 (wb_m2s_ddr3A_stb),
        .wb_cyc_i                 (wb_m2s_ddr3A_cyc),
        .wb_cti_i                 (wb_m2s_ddr3A_cti),
        .wb_bte_i                 (wb_m2s_ddr3A_bte),
        .wb_we_i                  (wb_m2s_ddr3A_we),
        .wb_sel_i                 (wb_m2s_ddr3A_sel),
        .wb_adr_i                 (wb_m2s_ddr3A_adr),
        .wb_dat_i                 (wb_m2s_ddr3A_dat),
        // Outputs
        .wb_dat_o                 (wb_s2m_ddr3A_dat),
        .wb_ack_o                 (wb_s2m_ddr3A_ack),
        .wb_err_o                 (wb_s2m_ddr3A_err),

        // Buffer Manager Signals
        .bm_clk                   (bm_clk),
        .bm_req                   (bm_req),
        .bm_wrt                   (bm_wrt),
        .bm_addr                  (bm_addr),
        .bm_wdata_valid           (bm_wdata_valid),
        .bm_wdata_eot             (bm_wdata_eot),
        .bm_wdata                 (bm_wdata),
        .bm_ack                   (bm_ack),
        .bm_rdata_valid           (bm_rdata_valid),
        .bm_rdata_eot             (bm_rdata_eot),
        .bm_rdata                 (bm_rdata),

        // DDR3 Signals
        .em_ddr_reset_n           (ddr3_memem_ddr_reset_n),
        .em_ddr_data              (ddr3_memem_ddr_data),
        .em_ddr_dqs               (ddr3_memem_ddr_dqs),
        .em_ddr_clk               (ddr3_memem_ddr_clk),
        .em_ddr_cke               (ddr3_memem_ddr_cke),
        .em_ddr_ras_n             (ddr3_memem_ddr_ras_n),
        .em_ddr_cas_n             (ddr3_memem_ddr_cas_n),
        .em_ddr_we_n              (ddr3_memem_ddr_we_n),
        .em_ddr_cs_n              (ddr3_memem_ddr_cs_n),
        .em_ddr_odt               (ddr3_memem_ddr_odt),
        .em_ddr_dm                (ddr3_memem_ddr_dm),
        .em_ddr_ba                (ddr3_memem_ddr_ba),
        .em_ddr_addr              (ddr3_memem_ddr_addr),
        .ddr3_clk_in              (clk_pad_i),
        .ddr3_rst_n               (ddr3_rst_n),
        .ddr3_clk_good            (ddr3_clk_good)
      );
    end else begin : no_ecp5_ddr3
      ////////////////////////////////////////////////////////////////////////
      // Generic main RAM
      ////////////////////////////////////////////////////////////////////////

      ram_wb_b3 ram_wb_b3_0 (
        // Inputs
        .wb_clk_i				(wb_clk),
        .wb_rst_i				(wb_rst),
        .wb_stb_i				(wb_m2s_ddr3A_stb),
        .wb_cyc_i				(wb_m2s_ddr3A_cyc),
        .wb_cti_i				(wb_m2s_ddr3A_cti),
        .wb_bte_i				(wb_m2s_ddr3A_bte),
        .wb_sel_i				(wb_m2s_ddr3A_sel),
        .wb_we_i				(wb_m2s_ddr3A_we),
        .wb_adr_i				(wb_m2s_ddr3A_adr),
        .wb_dat_i				(wb_m2s_ddr3A_dat),
        // Outputs
        .wb_dat_o				(wb_s2m_ddr3A_dat),
        .wb_ack_o				(wb_s2m_ddr3A_ack),
        .wb_err_o				(wb_s2m_ddr3A_err),
        .wb_rty_o				(wb_s2m_ddr3A_rty)
      );

      defparam ram_wb_b3_0.aw             = wb_aw;
      defparam ram_wb_b3_0.dw             = wb_dw;
      `ifdef SIM
      defparam ram_wb_b3_0.mem_size_bytes = (131072*1024); // 128MB
      defparam ram_wb_b3_0.mem_adr_width  = 27;            // log2(131072*1024)
      `else
      defparam ram_wb_b3_0.mem_size_bytes = (64*1024); // 64KB (Should fit in FPGA)
      defparam ram_wb_b3_0.mem_adr_width  = 16;        // log2(96*1024)
      `endif

    end
  endgenerate

  ////////////////////////////////////////////////////////////////////////
  //
  // ROM
  // 
  ////////////////////////////////////////////////////////////////////////

  rom # (
    .addr_width      (rom0_aw)
  ) rom0 (
    .wb_dat_o        (wb_s2m_rom0_dat),
    .wb_ack_o        (wb_s2m_rom0_ack),
    .wb_adr_i        (wb_m2s_rom0_adr[(rom0_aw+2)-1:2]),
    .wb_stb_i        (wb_m2s_rom0_stb),
    .wb_cyc_i        (wb_m2s_rom0_cyc),
    .wb_cti_i        (wb_m2s_rom0_cti),
    .wb_bte_i        (wb_m2s_rom0_bte),
    .wb_clk          (wb_clk),
    .wb_rst          (wb_rst)
  );

  assign wb_s2m_rom0_err = 0;
  assign wb_s2m_rom0_rty = 0;
  
  ////////////////////////////////////////////////////////////////////////
  //
  // UART0
  // 
  ////////////////////////////////////////////////////////////////////////

  wire        uart0_irq;

  assign      wb_s2m_uart0_err = 0;
  assign      wb_s2m_uart0_rty = 0;
  
  uart_top uart16550_0 (
    // Wishbone slave interface
    .wb_clk_i        (wb_clk),
    .wb_rst_i        (wb_rst),
    .wb_adr_i        (wb_m2s_uart0_adr[uart0_aw-1:0]),
    .wb_dat_i        (wb_m2s_uart0_dat),
    .wb_we_i         (wb_m2s_uart0_we),
    .wb_stb_i        (wb_m2s_uart0_stb),
    .wb_cyc_i        (wb_m2s_uart0_cyc),
    .wb_sel_i        (4'b0), // Not used in 8-bit mode
    .wb_dat_o        (wb_s2m_uart0_dat),
    .wb_ack_o        (wb_s2m_uart0_ack),

    .int_o           (uart0_irq),
    .stx_pad_o       (uart0_stx_pad_o),
    .rts_pad_o       (),
    .dtr_pad_o       (),
    //.baud_o        (),
    // Inputs
    .srx_pad_i       (uart0_srx_pad_i),
    .cts_pad_i       (1'b0),
    .dsr_pad_i       (1'b0),
    .ri_pad_i        (1'b0),
    .dcd_pad_i       (1'b0)
  );

  ////////////////////////////////////////////////////////////////////////
  //
  // SPI0 controller
  // 
  ////////////////////////////////////////////////////////////////////////

  wire         spi0_irq;
  
  assign       wb_s2m_spi0_err  = 0;
  assign       wb_s2m_spi0_rty  = 0;
  assign       spi0_hold_n_o    = 1;
  assign       spi0_w_n_o       = 1;

  simple_spi # (
    .SS_WIDTH      (1)
  ) spi0 (
    // Wishbone slave interface
    .clk_i        (wb_clk),
    .rst_i        (wb_rst),
    .cyc_i        (wb_m2s_spi0_cyc),
    .stb_i        (wb_m2s_spi0_stb),
    .adr_i        (wb_m2s_spi0_adr[spi0_aw-1:0]),
    .we_i         (wb_m2s_spi0_we),
    .dat_i        (wb_m2s_spi0_dat),
    .dat_o        (wb_s2m_spi0_dat),
    .ack_o        (wb_s2m_spi0_ack),
    // SPI IRQ
    .inta_o       (spi0_irq),
    // External SPI interface
    .sck_o        (spi0_sck_o),
    .ss_o         (spi0_ss_o),
    .mosi_o       (spi0_mosi_o),      
    .miso_i       (spi0_miso_i)
  );

  ////////////////////////////////////////////////////////////////////////
  //
  // SPI1 controller
  // 
  ////////////////////////////////////////////////////////////////////////

  wire         spi1_irq;

  generate
    if (NAND_SPI == "TRUE") begin : nand_spi
      
      assign       wb_s2m_spi1_err  = 0;
      assign       wb_s2m_spi1_rty  = 0;
      assign       spi1_hold_n_o    = 1;
      assign       spi1_w_n_o       = 1;

      simple_spi # (
        .SS_WIDTH      (1)
      ) spi1 (
        // Wishbone slave interface
        .clk_i        (wb_clk),
        .rst_i        (wb_rst),
        .cyc_i        (wb_m2s_spi1_cyc),
        .stb_i        (wb_m2s_spi1_stb),
        .adr_i        (wb_m2s_spi1_adr[spi1_aw-1:0]),
        .we_i         (wb_m2s_spi1_we),
        .dat_i        (wb_m2s_spi1_dat),
        .dat_o        (wb_s2m_spi1_dat),
        .ack_o        (wb_s2m_spi1_ack),
        // SPI IRQ
        .inta_o       (spi1_irq),
        // External SPI interface
        .sck_o        (spi1_sck_o),
        .ss_o         (spi1_ss_o),
        .mosi_o       (spi1_mosi_o),      
        .miso_i       (spi1_miso_i)
      );
    end else begin : no_nand_spi
      assign spi1_irq           = 0;
      assign wb_s2m_spi1_dat    = 0;
      assign wb_s2m_spi1_ack    = 0;
      assign wb_s2m_spi1_err    = 0;
      assign wb_s2m_spi1_rty    = 0;
      assign spi1_sck_o         = 0;
      assign spi1_sck_o         = 0;
      assign spi1_ss_o          = 1;
      assign spi1_mosi_o        = 0;
      assign spi1_hold_n_o      = 1;
      assign spi1_w_n_o         = 1;
    end
  endgenerate

  ////////////////////////////////////////////////////////////////////////
  //
  // Advanced Debug Interface
  //
  ////////////////////////////////////////////////////////////////////////
      
  generate
    if (JTAG_DEBUG == "TRUE") begin : jtag_dbg_if
      ////////////////////////////////////////////////////////////////////////
      // JTAG TAP
      ////////////////////////////////////////////////////////////////////////

      wire dbg_if_select;   
      wire dbg_if_tdo;
      wire jtag_tap_tdo;   
      wire jtag_tap_shift_dr;
      wire jtag_tap_pause_dr;
      wire jtag_tap_update_dr;
      wire jtag_tap_capture_dr;

      tap_top jtag_tap0 (
        // Ports to pads
        .tdo_pad_o               (tdo_pad_o),
        .tms_pad_i               (tms_pad_i),
        .tck_pad_i               (dbg_tck),
        .trst_pad_i              (async_rst),
        .tdi_pad_i               (tdi_pad_i),
         
        .tdo_padoe_o             (),
        .tdo_o                   (jtag_tap_tdo),

        .shift_dr_o              (jtag_tap_shift_dr),
        .pause_dr_o              (jtag_tap_pause_dr),
        .update_dr_o             (jtag_tap_update_dr),
        .capture_dr_o            (jtag_tap_capture_dr),
        
        .extest_select_o         (),
        .sample_preload_select_o (),
        .mbist_select_o          (),
        .debug_select_o          (dbg_if_select),

        .bs_chain_tdi_i          (1'b0),
        .mbist_tdi_i             (1'b0),
        .debug_tdi_i             (dbg_if_tdo)
      );
  
      ////////////////////////////////////////////////////////////////////////
      // Debug Interface
      ////////////////////////////////////////////////////////////////////////
      
      adbg_top dbg_if0 (
        // OR1K interface
        .cpu0_clk_i              (wb_clk),
        .cpu0_rst_o              (or1k_dbg_rst),
        .cpu0_addr_o             (or1k_dbg_adr_i),
        .cpu0_data_o             (or1k_dbg_dat_i),
        .cpu0_stb_o              (or1k_dbg_stb_i),
        .cpu0_we_o               (or1k_dbg_we_i),
        .cpu0_data_i             (or1k_dbg_dat_o),
        .cpu0_ack_i              (or1k_dbg_ack_o),
        .cpu0_stall_o            (or1k_dbg_stall_i),
        .cpu0_bp_i               (or1k_dbg_bp_o),
      
        // TAP interface
        .tck_i                   (dbg_tck),
        .tdi_i                   (jtag_tap_tdo),
        .tdo_o                   (dbg_if_tdo),
        .rst_i                   (wb_rst),
        .capture_dr_i            (jtag_tap_capture_dr),
        .shift_dr_i              (jtag_tap_shift_dr),
        .pause_dr_i              (jtag_tap_pause_dr),
        .update_dr_i             (jtag_tap_update_dr),
        .debug_select_i          (dbg_if_select),
      
        // Wishbone debug master
        .wb_rst_i                (wb_rst),
        .wb_clk_i                (wb_clk),
        .wb_dat_i                (wb_s2m_dbg_dat),
        .wb_ack_i                (wb_s2m_dbg_ack),
        .wb_err_i                (wb_s2m_dbg_err),

        .wb_cab_o                (), // unknown WB signal - possible custom extension now unused
        .wb_adr_o                (wb_m2s_dbg_adr),
        .wb_dat_o                (wb_m2s_dbg_dat),
        .wb_cyc_o                (wb_m2s_dbg_cyc),
        .wb_stb_o                (wb_m2s_dbg_stb),
        .wb_sel_o                (wb_m2s_dbg_sel),
        .wb_we_o                 (wb_m2s_dbg_we),
        .wb_cti_o                (wb_m2s_dbg_cti),
        .wb_bte_o                (wb_m2s_dbg_bte)
      );

      assign or1k_rst            = wb_rst | or1k_dbg_rst | ext_or1k_rst_i;

    end else begin : no_jtag_debug_if

      assign tdo_pad_o           = 0;
      assign wb_s2m_dbg_dat      = 0;
      assign wb_s2m_dbg_ack      = 0;
      assign wb_s2m_dbg_err      = 0;
      assign or1k_dbg_stall_i    = 0;
      assign or1k_dbg_we_i       = 0;
      assign or1k_dbg_stb_i      = 0;
      assign or1k_dbg_dat_i      = 0;
      assign or1k_dbg_adr_i      = 0;
      assign or1k_dbg_rst        = 0;
      assign or1k_dbg_stall_i    = 0;
      assign or1k_rst            = wb_rst | ext_or1k_rst_i;

    end
  endgenerate
  
  ////////////////////////////////////////////////////////////////////////
  //
  // Interrupt assignment
  // NMI0:
  //    System monitor/watchdog. Shall jump to bootrom address "sw_download" / "reboot if possible"
  //    On system POR timer is to xx secs (the time it takes to get to user code running
  //    On time-out will attempt to (re) locate good SW image in NAND (verify checksum)
  //    If none found will remain in "sw_download" mode and await new firmware
  ////////////////////////////////////////////////////////////////////////
  
  assign or1k_irq[0]         = hostif_irq_i[0]; // (NMI 0)
  assign or1k_irq[1]         = hostif_irq_i[1]; // SI/PSI and SIO tick interrupt (NMI 1)
  assign or1k_irq[2]         = uart0_irq;
  assign or1k_irq[3]         = hostif_irq_i[2]; // MACRXCSR packet interrupt
  assign or1k_irq[4]         = hostif_irq_i[3]; // TSRXCSR  : TS packet interrupt
  assign or1k_irq[5]         = hostif_irq_i[4]; // TOERXCSR  : TOE RX packet interrupt
  assign or1k_irq[6]         = spi0_irq;
  assign or1k_irq[7]         = hostif_irq_i[5]; // TXCSR1  : Realtime MAC/TOE/TS TX packet interrupt
  assign or1k_irq[8]         = hostif_irq_i[6]; // IRQ0SR  : Misc. low rate: MxL, Gigabit IO status, MDIO, I2C
  assign or1k_irq[9]         = hostif_irq_i[7]; // TCPCONNECTED : connection status for TOE
  assign or1k_irq[10]        = spi1_irq;
  assign or1k_irq[11]   = 0;
  assign or1k_irq[12]   = 0;
  assign or1k_irq[13]   = 0;
  assign or1k_irq[14]   = 0;
  assign or1k_irq[15]   = 0;
  assign or1k_irq[16]   = 0;
  assign or1k_irq[17]   = 0;
  assign or1k_irq[18]   = 0;
  assign or1k_irq[19]   = 0;
  assign or1k_irq[20]   = 0;
  assign or1k_irq[21]   = 0;
  assign or1k_irq[22]   = 0;
  assign or1k_irq[23]   = 0;
  assign or1k_irq[24]   = 0;
  assign or1k_irq[25]   = 0;
  assign or1k_irq[26]   = 0;
  assign or1k_irq[27]   = 0;
  assign or1k_irq[28]   = 0;
  assign or1k_irq[29]   = 0;
  assign or1k_irq[30]   = 0;
  assign or1k_irq[31]   = 0;
   
//   USRMCLK Not used - SPI CLK Moved to Pin T2
//
//   // For ECP5 hardware deployment the SPI Clock needs to route into the USRMCLK primitive
//   // For simulation it needs to route to the pins as normal
//   `ifdef ECP5
//     `ifndef SIM
//     USRMCLK i_usrmclk (.USRMCLKI(spi0_sck_o), .USRMCLKTS(1'b0)) /* synthesis syn_noprune=1 */;
//     `endif
//   `endif
   
endmodule // top

