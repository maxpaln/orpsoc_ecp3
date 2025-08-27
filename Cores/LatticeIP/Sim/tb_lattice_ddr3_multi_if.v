`timescale 1ns/100ps
`include "tb_config_params.v"
`include "ddr3_sdram_mem_params_ddr3_mem_ctrl.v"
//`define WB_ONLY
//`define BM_ONLY
//`define WB_AND_BM

module tb_lattice_ddr3_multi_if;

   localparam WB_PORTS = 1;

   // Buffer Manager Parameters
   parameter BM_WIDTH                            = 32;
   parameter DDR_MEM_HIGH                        = 'h8000000;
   parameter DDR_MEM_LOW                         = 'h0000000;

   `include "tb_lattice_ddr3_multi_if_params.v"

   `include "tb_lattice_ddr3_if_instances.v"
   
   // Wishbone Transaction Generator
   genvar 	 i;
   generate
   for(i=0;i<WB_PORTS;i=i+1) begin : masters
     wb_bfm_transactor # (
       .MEM_HIGH              (WB_MEM_HIGH),
       .MEM_LOW               (WB_MEM_LOW),
       .TRANSACTIONS_PARAM    (WB_TRANSACTIONS_PARAM),
       .SUBTRANSACTIONS_PARAM (WB_SUBTRANSACTIONS_PARAM),
       .MAX_BURST_LEN         (WB_MAX_BURST_LEN),
       .MAX_WAIT_STATES       (WB_MAX_WAIT_STATES),
       .CLASSIC_PROB          (WB_CLASSIC_PROB),
       .CONST_BURST_PROB      (WB_CONST_BURST_PROB),
       .INCR_BURST_PROB       (WB_INCR_BURST_PROB),
       .USER_WRITE_DATA       (WB_USER_WRITE_DATA),
       .USER_BUFFER_DATA      (WB_USER_BUFFER_DATA),
       .USER_BURST_LEN        (WB_USER_BURST_LEN),
       .DO_WRITE_TRANSACTION  (WB_DO_WRITE_TRANSACTION),
       .DO_READ_TRANSACTION   (WB_DO_READ_TRANSACTION),
       .SEED_PARAM            (WB_SEED_PARAM),
       .VERBOSE               (WB_VERBOSE)
     ) wb_bfm_transactor0 (
       .wb_clk_i              (wb_clk),
       .wb_rst_i              (wbm_rst),
       .wb_adr_o              (wb_adr[i*32+:32]),
       .wb_dat_o              (wb_dat[i*32+:32]),
       .wb_sel_o              (wb_sel[i*4+:4]),
       .wb_we_o               (wb_we[i] ), 
       .wb_cyc_o              (wb_cyc[i]),
       .wb_stb_o              (wb_stb[i]),
       .wb_cti_o              (wb_cti[i*3+:3]),
       .wb_bte_o              (wb_bte[i*2+:2]),
       .wb_dat_i              (wb_rdt[i*32+:32]),
       .wb_ack_i              (wb_ack[i]),
       .wb_err_i              (wb_err[i]),
       .wb_rty_i              (1'b0),
       //Test Control
       .done                  (done_int[i])
     );
   end // block: masters
   endgenerate
   
endmodule
