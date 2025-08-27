//////////////////////////////////////////////////////////////////////////////
////                                                                      ////
////  Lattice DDR3 IP Instantiation                                       ////
////                                                                      ////
////  Description                                                         ////
////  Instantiation of DDR3 IP and wb_to_ddr3 module                      ////
////                                                                      ////
////  Author(s):                                                          ////
////      - Matt Holdsworth - mlholdsworth@gmail.com                      ////
////                                                                      ////
////  Version:                                                            ////
////  1.0 (02/04/15): Initial Release                                     ////
////  1.1 (21/03/16): Added ddr3_clk_good to wb_to_ddr3 module            ////
////                                                                      ////
//////////////////////////////////////////////////////////////////////////////
////                                                                      ////
//// Copyright (C) 2015 Authors and OPENCORES.ORG                         ////
////                                                                      ////
//// This source file may be used and distributed without                 ////
//// restriction provided that this copyright statement is not            ////
//// removed from the file and that any derivative work contains          ////
//// the original copyright notice and the associated disclaimer.         ////
////                                                                      ////
//// This source file is free software; you can redistribute it           ////
//// and/or modify it under the terms of the GNU Lesser General           ////
//// Public License as published by the Free Software Foundation;         ////
//// either version 2.1 of the License, or (at your option) any           ////
//// later version.                                                       ////
////                                                                      ////
//// This source is distributed in the hope that it will be               ////
//// useful, but WITHOUT ANY WARRANTY; without even the implied           ////
//// warranty of MERCHANTABILITY or FITNESS FOR A PARTICULAR              ////
//// PURPOSE.  See the GNU Lesser General Public License for more         ////
//// details.                                                             ////
////                                                                      ////
//// You should have received a copy of the GNU Lesser General            ////
//// Public License along with this source; if not, download it           ////
//// from http://www.opencores.org/lgpl.shtml                             ////
////                                                                      ////
//////////////////////////////////////////////////////////////////////////////

`include "orpsoc-defines.v"

module lattice_ecp5_ddr3_if # (
    parameter                                 aw                       = 32,
    parameter                                 dw                       = 32,
    parameter                                 BM_WIDTH                 = 64,
    parameter                                 BM_DEBUG                 = 0,
    parameter                                 READ_PREFETCH_THRESHOLD  = 28,
    parameter                                 READ_PREFETCH_BST_LENGTH = 32
  ) ( 
    input [aw-1:0]                            wb_adr_i,
    input               	                    wb_stb_i,
    input                                     wb_cyc_i,
    input  [2:0]                              wb_cti_i,
    input  [1:0]                              wb_bte_i,
    input 	                                  wb_we_i,
    input  [3:0]                              wb_sel_i,
    input  [dw-1:0]                           wb_dat_i,
    output                                    wb_err_o,
    output [dw-1:0]                           wb_dat_o,
    output                                    wb_ack_o,

    output                                    em_ddr_reset_n,
    inout  [`ddr3_mem_ctrl_DATA_WIDTH-1:0]    em_ddr_data,
    inout  [`ddr3_mem_ctrl_DQS_WIDTH-1:0 ]    em_ddr_dqs,
    output [`ddr3_mem_ctrl_CLKO_WIDTH-1:0]    em_ddr_clk,
    output [`ddr3_mem_ctrl_CKE_WIDTH-1:0]     em_ddr_cke,
    output                                    em_ddr_ras_n,
    output                                    em_ddr_cas_n,
    output                                    em_ddr_we_n,
    output [`ddr3_mem_ctrl_CS_WIDTH-1:0]      em_ddr_cs_n,
    output  [`ddr3_mem_ctrl_CS_WIDTH-1:0]     em_ddr_odt,
    output [`ddr3_mem_ctrl_DATA_WIDTH/8-1:0]  em_ddr_dm,
    output [`ddr3_mem_ctrl_BANK_WIDTH-1:0]    em_ddr_ba,
    output [`ddr3_mem_ctrl_ROW_WIDTH-1:0]     em_ddr_addr,

    // DMA Interface
    input                                     bm_clk,
    input                                     bm_req,
    input                                     bm_wrt,
    input  [31:0]                             bm_addr,
    input                                     bm_wdata_valid,
    input                                     bm_wdata_eot,
    input  [(BM_WIDTH/8*9)-1:0]               bm_wdata,
    output wire                               bm_ack,
    output wire                               bm_rdata_valid,
    output wire                               bm_rdata_eot,
    output wire [BM_WIDTH-1:0]                bm_rdata,

    input                                     ddr3_clk_in,
    input                                     ddr3_rst_n,
    output                                    ddr3_clk_good,
    input 	                                  wb_clk,
    input 	                                  wb_rst
  );
   
    `include "orpsoc-defines.v"
	 
    // DDR3 Signals
    wire                                      ddr3_if_clk /* synthesis syn_keep = 1 */;
    wire                                      ddr3_init_start;
    wire                                      ddr3_init_done;

    wire [3:0]                                ddr3_cmd;
    wire                                      ddr3_cmd_valid;
    wire                                      ddr3_cmd_rdy;
    wire [4:0]                                ddr3_cmd_burst_cnt;
    wire                                      ddr3_datain_rdy;
    wire                                      ddr3_read_data_valid;
    wire [7:0]                                ddr3_data_mask;
    wire [63:0]                               ddr3_rdata;
    wire [63:0]                               ddr3_wdata;
    wire                                      ddr3_wl_err;
    wire                                      ddr3_rt_err;
    wire [`ddr3_mem_ctrl_ADDR_WIDTH-1:0]      ddr3_addr;

    // DMA Signals

    wire                                      bm2ddr_inst_fifo_re;
    wire                                      bm2ddr_inst_fifo_empty;
    wire [40:0]                               bm2ddr_inst_fifo_rdata;
    wire                                      bm2ddr_data_fifo_re;
    wire                                      bm2ddr_data_fifo_empty;
    wire [71:0]                               bm2ddr_data_fifo_rdata;
    wire                                      ddr2bm_data_fifo_re;
    wire                                      ddr2bm_data_fifo_empty;
    wire [BM_WIDTH-1:0]                       ddr2bm_data_fifo_rdata;
    wire                                      ddr2bm_ack_fifo_re;
    wire                                      ddr2bm_ack_fifo_empty;
    wire [11:0]                               ddr2bm_ack_fifo_rdata;
    wire                                      ddr2bm_ctrl_rdy;

   bm_ddr3_if # (
     .BM_WIDTH                                (BM_WIDTH),
     .BM_DEBUG                                (BM_DEBUG)
   ) bm_ddr3_if (
     .ddr3_if_clk                             (ddr3_if_clk),
     .ddr3_rst_n                              (ddr3_rst_n),

     .bm_clk                                  (bm_clk),
     .bm_req                                  (bm_req),
     .bm_wrt                                  (bm_wrt),
     .bm_addr                                 (bm_addr),
     .bm_wdata_valid                          (bm_wdata_valid),
     .bm_wdata_eot                            (bm_wdata_eot),
     .bm_wdata                                (bm_wdata),
     .bm_ack                                  (bm_ack),
     .bm_rdata_valid                          (bm_rdata_valid),
     .bm_rdata_eot                            (bm_rdata_eot),
     .bm_rdata                                (bm_rdata),

     .bm2ddr_inst_fifo_re                     (bm2ddr_inst_fifo_re),
     .bm2ddr_inst_fifo_empty                  (bm2ddr_inst_fifo_empty),
     .bm2ddr_inst_fifo_rdata                  (bm2ddr_inst_fifo_rdata),
     .bm2ddr_data_fifo_re                     (bm2ddr_data_fifo_re),
     .bm2ddr_data_fifo_empty                  (bm2ddr_data_fifo_empty),
     .bm2ddr_data_fifo_rdata                  (bm2ddr_data_fifo_rdata),

     .ddr2bm_data_fifo_re                     (ddr2bm_data_fifo_re),
     .ddr2bm_data_fifo_empty                  (ddr2bm_data_fifo_empty),
     .ddr2bm_data_fifo_rdata                  (ddr2bm_data_fifo_rdata),

     .ddr2bm_ack_fifo_re                      (ddr2bm_ack_fifo_re),
     .ddr2bm_ack_fifo_empty                   (ddr2bm_ack_fifo_empty),
     .ddr2bm_ack_fifo_rdata                   (ddr2bm_ack_fifo_rdata),
     .ddr2bm_ctrl_rdy                         (ddr2bm_ctrl_rdy)
   );

   wb_to_ddr3 # ( 
     .aw                                      (aw),
     .dw                                      (dw),
     .BM_WIDTH                                (BM_WIDTH),
     .READ_PREFETCH_THRESHOLD                 (READ_PREFETCH_THRESHOLD),
     .READ_PREFETCH_BST_LENGTH                (READ_PREFETCH_BST_LENGTH)
   ) wb_to_ddr3 (
     .wb_clk                                  (wb_clk),
     .wb_rst                                  (wb_rst),
     .wb_adr_i                                (wb_adr_i),
     .wb_stb_i                                (wb_stb_i),
     .wb_cyc_i                                (wb_cyc_i),
     .wb_cti_i                                (wb_cti_i),
     .wb_bte_i                                (wb_bte_i),
     .wb_we_i                                 (wb_we_i),
     .wb_sel_i                                (wb_sel_i),
     .wb_dat_i                                (wb_dat_i),
     .wb_dat_o                                (wb_dat_o),
     .wb_ack_o                                (wb_ack_o),
     .wb_err_o                                (wb_err_o),
     
     .ddr3_if_clk                             (ddr3_if_clk),
     .ddr3_rst_n                              (ddr3_rst_n),
     .ddr3_clk_good                           (ddr3_clk_good),
     .ddr3_init_start                         (ddr3_init_start),
     .ddr3_cmd                                (ddr3_cmd),
     .ddr3_addr                               (ddr3_addr),
     .ddr3_cmd_burst_cnt                      (ddr3_cmd_burst_cnt),
     .ddr3_cmd_valid                          (ddr3_cmd_valid),
     .ddr3_wdata                              (ddr3_wdata),
     .ddr3_data_mask                          (ddr3_data_mask),
     .ddr3_cmd_rdy                            (ddr3_cmd_rdy),
     .ddr3_datain_rdy                         (ddr3_datain_rdy),
     .ddr3_init_done                          (ddr3_init_done),
     .ddr3_rdata                              (ddr3_rdata),
     .ddr3_read_data_valid                    (ddr3_read_data_valid),
     .ddr3_wl_err                             (ddr3_wl_err),
     .ddr3_rt_err                             (ddr3_rt_err),

     .bm_clk                                  (bm_clk),
     .bm2ddr_inst_fifo_re                     (bm2ddr_inst_fifo_re),
     .bm2ddr_inst_fifo_empty                  (bm2ddr_inst_fifo_empty),
     .bm2ddr_inst_fifo_rdata                  (bm2ddr_inst_fifo_rdata),
     .bm2ddr_data_fifo_re                     (bm2ddr_data_fifo_re),
     .bm2ddr_data_fifo_empty                  (bm2ddr_data_fifo_empty),
     .bm2ddr_data_fifo_rdata                  (bm2ddr_data_fifo_rdata),
     .ddr2bm_data_fifo_re                     (ddr2bm_data_fifo_re),
     .ddr2bm_data_fifo_empty                  (ddr2bm_data_fifo_empty),
     .ddr2bm_data_fifo_rdata                  (ddr2bm_data_fifo_rdata),
     .ddr2bm_ack_fifo_re                      (ddr2bm_ack_fifo_re),
     .ddr2bm_ack_fifo_empty                   (ddr2bm_ack_fifo_empty),
     .ddr2bm_ack_fifo_rdata                   (ddr2bm_ack_fifo_rdata),
     .ddr2bm_ctrl_rdy                         (ddr2bm_ctrl_rdy)
   );

   // Lattice ECP3 DDR3 Memory Controller Instantiation
   ddr3_controller_wb_compatible ddr3_mem_ctrl_cd (
     // Clock and reset
     .ddr3_mem_ctrl_clk_in                    (ddr3_clk_in),
     .ddr3_mem_ctrl_rst_n                     (ddr3_rst_n),
     .ddr3_mem_ctrl_mem_rst_n                 (ddr3_rst_n),

      // Input signals from the User I/F 
     .ddr3_mem_ctrl_init_start                (ddr3_init_start), 
     .ddr3_mem_ctrl_cmd                       (ddr3_cmd),
     .ddr3_mem_ctrl_addr                      (ddr3_addr),
     .ddr3_mem_ctrl_cmd_burst_cnt             (ddr3_cmd_burst_cnt),
     .ddr3_mem_ctrl_cmd_valid                 (ddr3_cmd_valid),  
     .ddr3_mem_ctrl_ofly_burst_len            (1'b1),
     .ddr3_mem_ctrl_write_data                (ddr3_wdata),
     .ddr3_mem_ctrl_data_mask                 (ddr3_data_mask),

      // Output signals to the UserI/F
     .ddr3_mem_ctrl_cmd_rdy                   (ddr3_cmd_rdy),
     .ddr3_mem_ctrl_datain_rdy                (ddr3_datain_rdy),
     .ddr3_mem_ctrl_init_done                 (ddr3_init_done),
     .ddr3_mem_ctrl_wl_err                    (ddr3_wl_err),
     .ddr3_mem_ctrl_rt_err                    (ddr3_rt_err),
     .ddr3_mem_ctrl_read_data                 (ddr3_rdata),
     .ddr3_mem_ctrl_read_data_valid           (ddr3_read_data_valid),

      // Output to external use
     .ddr3_mem_ctrl_sclk_out                  (ddr3_if_clk),
     .ddr3_mem_ctrl_clocking_good             (ddr3_clk_good),

      // Memory side signals
     .ddr3_mem_ctrl_em_ddr_reset_n            (em_ddr_reset_n),         
     .ddr3_mem_ctrl_em_ddr_data               (em_ddr_data),
     .ddr3_mem_ctrl_em_ddr_dqs                (em_ddr_dqs),
     .ddr3_mem_ctrl_em_ddr_clk                (em_ddr_clk),
     .ddr3_mem_ctrl_em_ddr_cke                (em_ddr_cke),
     .ddr3_mem_ctrl_em_ddr_ras_n              (em_ddr_ras_n),
     .ddr3_mem_ctrl_em_ddr_cas_n              (em_ddr_cas_n),
     .ddr3_mem_ctrl_em_ddr_we_n               (em_ddr_we_n),
     .ddr3_mem_ctrl_em_ddr_cs_n               (em_ddr_cs_n),
     .ddr3_mem_ctrl_em_ddr_odt                (em_ddr_odt),
     .ddr3_mem_ctrl_em_ddr_dm                 (em_ddr_dm),          
     .ddr3_mem_ctrl_em_ddr_ba                 (em_ddr_ba),
     .ddr3_mem_ctrl_em_ddr_addr               (em_ddr_addr)
   );
   
endmodule
