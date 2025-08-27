//////////////////////////////////////////////////////////////////////////////
////                                                                      ////
////  Lattice DDR3 controller Wishbone Interface                          ////
////                                                                      ////
////  Description                                                         ////
////  Wishbone interface to Lattice DDR3 Controller                       ////
////  Supports full Wishbone B3 spec with burst operation to              ////
////  DDR3 memory for Incrementing and Wrap Bursts                        ////
////                                                                      ////
////  The following Parameters control and affect the read performance    ////
////  These parameters can be set as desired within the specified         ////
////  ranges - the optimal settings will depend on the expected           ////
////  average burst length through the interface:                         ////
////                                                                      ////
////  - READ_PREFETCH_BST_LENGTH:                                         ////
////      Range 8 to 128                                                  ////
////      Must be a multiple of 4                                         ////
////                                                                      ////
////      The number of Wishbone words to prefetch from DDR memory        ////
////      for a Linear Burst (WRAP-N bursts and Classic cycles all        ////
////      prefetch a fixed number of words).                              ////
////                                                                      ////
////    - READ_PREFETCH_THRESHOLD:                                        ////
////        Range 4 to READ_PREFETCH_BST_LENGTH-4                         ////
////                                                                      ////
////        When READ_PREFETCH_THRESHOLD number of words has been         ////
////        read a further prefetch instruction will be sent to the       ////
////        DDR memory and the buffer loaded with an additional           ////
////        READ_PREFETCH_BST_LENGTH number of words.                     ////
////        The count gets reset each time READ_PREFETCH_BST_LENGTH words ////
////        of data is read from the buffer.                              ////
////                                                                      ////
////    The trade off between these two parameters is that all data       ////
////    prefetched from DDR memory into the buffer needs to be cleared    ////
////    (0x0 written to the buffer address) before the next wishbone      ////
////    cycle can begin. The buffer is implemented as a True Dual Port    ////
////    RAM with READ_BEFORE_WRITE used to allow the data to be           ////
////    cleared as it is read. But any unread data remaining in the       ////
////    buffer at the end of the cycle will be cleared before the next    ////
////    cycle is allowed to start.                                        ////
////                                                                      ////
////    READ_PREFETCH_BURST_LENGTH should be selected based on the target ////
////    implementation such that a minimal amount of data is left in the  ////
////    buffer at the end of a read burst (thus reducing the 'dead time'  ////
////    while the buffer is cleared). This is an acceptably tricky        ////
////    balance due to the large potential variation in burst lengths.    ////
////    To aide this calculation the ORPSOC processor will always issue   ////
////    Wrap-n bursts, which are of fixed length so do not use            ////
////    READ_PREFETCH_BURST_LENGTH. Other Wishbone Masters on the bus     ////
////    (such as DMA controllers) can issue Linear Bursts so the          ////
////    selection of READ_PREFETCH_BURST_LENGTH will impact performance.  ////
////                                                                      ////
////    The READ_PREFETCH_THRESHOLD parameter is provided to facilitate   ////
////    a smaller READ_PREFETCH_BST_LENGTH value. For example, consider a ////
////    system with a peripheral that has a typical burst length of 64    ////
////    words. READ_PREFETCH_BST_LENGTH can be set to 16 and              ////
////    READ_PREFETCH_THRESHOLD set to 8. Each read burst will            ////
////    result in 16 words loaded into the buffer. When 8 are read a      ////
////    further 16 are loaded from DDR. This process repeats until the    ////
////    cycle ends. Increasing READ_PREFETCH_BST_LENGTH to 64 would       ////
////    avoid the need to do multiple prefetches from the DDR but         ////
////    would significantly increase the time taken to clear the          ////
////    buffer for smaller bursts.                                        ////
////                                                                      ////
////    Finally, since the Wishbone transactions are lower priority on    ////
////    DDR3 memory than the DMA transactions, it is not possible to      ////
////    guarantee an uninterupted burst (either Read or Write). The       ////
////    controller handles this by deasserting ACK per the Wishbone spec. ////
////    Otherwise, it will typically take around 20-24 clock cycles for   ////
////    the DDR3 logic to service a Wishbone request for                  ////
////    READ_PREFETCH_BST_LENGTH words of data. So ensuring               ////
////    READ_PREFETCH_THRESHOLD is at least 24 less than                  ////
////    READ_PREFETCH_BST_LENGTH gives the best chance of achieving       ////
////    bursting through the Wishbone interface (but the above impacts    ////
////    on the buffer 'clearing time' will need to be factored-in.        ////
////                                                                      ////
////  Author(s):                                                          ////
////      - Matt Holdsworth - mlholdsworth@gmail.com                      ////
////                                                                      ////
////  Version:                                                            ////
////  1.0 (25/07/14): Initial Release                                     ////
////  1.1 (08/08/14): Fixed incorrect burst length when burst command     ////
////                  spans ddr3 column boundary.                         ////
////  1.2 (15/10/14): Removed address out-of-range checking. The logic    ////
////                  was wrong and is now unnecessary anyway with the    ////
////                  fusesoc arbiter.                                    ////
////                  Removed references to wishbone pause logic that had ////
////                  previously been commented out.                      ////
////  1.3 (30/10/14): Fixed buffer manager address width bug when DDR3    ////
////                  configuration is not x8.                            ////
////  1.4 (31/10/14): Replaced Wishbone to DDR3 Instruction FIFO with     ////
////                  simpler handshake logic to improve performance      ////
////  1.5 (21/11/14): Fixed ACK asserted after end of Read cycle bug.     ////
////                  Fixed DDR to Wishbone ACK Early bug where ACK is    ////
////                  sent before the buffer is cleared.                  ////
////  1.6 (11/12/14): Major Update. Improved stability so arbitrary burst ////
////                  lengths for read or write are now supported.        ////
////                  Defined min/max values for READ_PREFETCH_BST_LENGTH ////
////                  and READ_PREFETCH_THRESHOLD.                        ////
////                  General logic clean-up to simplify operation.       ////
////                  Fixed lots of corner case bugs.                     ////
////  1.7 (12/01/15): Added support for all Wishbone Cycles (Classic &    ////
////                  Constant Address Burst included).                   ////
////  1.8 (23/03/15): Removed support for BC4 DDR3 commands. Cleaned up   ////
////                  Wishbone logic to handle Classic Cycles, Constrant  ////
////                  Address cycles and burst cycles of length 1 as      ////
////                  Wrap-4 bursts to adhere to minimum burst length     ////
////                  of DDR3 memory in BL8 mode. General clean up of     ////
////                  logic after above changes.                          ////                  
////  1.9 (24/03/15): Cleaned up wb_adr_i_calc, wb2buf_addr and wb2buf_be ////
////                  logic. Fixed bug related to clearing of buffer at   ////
////                  end of Linear Incrementing burst.                   ////
////  2.0 (21/03/16): Added ddr3_clk_good to DDR3 IP init routine.        ////
////                  Generally cleaned up DDR3 IP init routine.          ////
////                  Added Output registers to FIFOs in DDR3 clock       ////
////                  Removed final FF between above FIFOs and DDR3 IP    ////
////                  to maintain latency                                 ////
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

module wb_to_ddr3 # (
    parameter aw                                      = 32,
    parameter dw                                      = 32,
    parameter BM_WIDTH                                = 64,
    parameter READ_PREFETCH_THRESHOLD                 = 26,
    parameter READ_PREFETCH_BST_LENGTH                = 32
    ) (
    input  wire                                       wb_clk,
    input  wire                                       wb_rst,
    input  wire [aw-1:0]                              wb_adr_i,
    input  wire                                       wb_stb_i,
    input  wire                                       wb_cyc_i,
    input  wire [2:0]                                 wb_cti_i,
    input  wire [1:0]                                 wb_bte_i,
    input  wire                                       wb_we_i,
    input  wire [3:0]                                 wb_sel_i,
    input  wire [dw-1:0]                              wb_dat_i,
    output reg  [dw-1:0]                              wb_dat_o,
    output wire                                       wb_ack_o,
    output wire                                       wb_err_o,

    // Outputs to DDR3 Controller
    output reg                                        ddr3_init_start,
    output reg  [3:0]                                 ddr3_cmd,
    output reg  [`ddr3_mem_ctrl_ADDR_WIDTH-1:0]       ddr3_addr,
    output reg  [4:0]                                 ddr3_cmd_burst_cnt,
    output reg                                        ddr3_cmd_valid,
    output reg  [63:0]                                ddr3_wdata,
    output reg  [7:0]                                 ddr3_data_mask,

    // Inputs From DDR3 Controller
    input wire                                        ddr3_if_clk,
    input wire                                        ddr3_clk_good,
    input wire                                        ddr3_cmd_rdy,
    input wire                                        ddr3_datain_rdy,
    input wire                                        ddr3_init_done,
    input wire                                        ddr3_wl_err,
    input wire                                        ddr3_rt_err,
    input wire [63:0]                                 ddr3_rdata,
    input wire                                        ddr3_read_data_valid,
    input wire                                        ddr3_rst_n,

    // Control Signals from Buffer Manager
    input wire                                        bm_clk,
    output reg                                        bm2ddr_inst_fifo_re,
    input  wire                                       bm2ddr_inst_fifo_empty,
    input  wire [40:0]                                bm2ddr_inst_fifo_rdata,

    output wire                                       bm2ddr_data_fifo_re,
    input  wire                                       bm2ddr_data_fifo_empty,
    input  wire [71:0]                                bm2ddr_data_fifo_rdata,

    input  wire                                       ddr2bm_data_fifo_re,
    output wire                                       ddr2bm_data_fifo_empty,
    output wire [BM_WIDTH-1:0]                        ddr2bm_data_fifo_rdata,

    input  wire                                       ddr2bm_ack_fifo_re,
    output wire                                       ddr2bm_ack_fifo_empty,
    output wire [11:0]                                ddr2bm_ack_fifo_rdata,
    output wire                                       ddr2bm_ctrl_rdy
);
   ////////////////////////////////////////////////////////////////////////////
   // Parameter Calculations
   //
   // Maximum DDR burst size:
   //   - Max Burst Length      = Burst Length 32 & BL8 Burst Mode
   //                           = 64 DDR clock cycles
   //   - Bytes per Clock cycle = (4 * ddr3_mem_ctrl_DATA_WIDTH) / 8
   // 
   // So, Max Bytes per burst   = Max Burst Length * Bytes per Clock Cycle
   //                           = 64 * (4 * `ddr3_mem_ctrl_DATA_WIDTH)/8
   //
   // Maximum Wishbone Read Prefetch Length:
   //                           = DDR_MAX_BYTES_PER_BURST / Bytes per wishbone cycle
   //                           = 512/4
   ////////////////////////////////////////////////////////////////////////////
   localparam DDR_MAX_BYTES_PER_BURST = 64*4*`ddr3_mem_ctrl_DATA_WIDTH/8; // 512 Bytes for 16-bit Data Width
   localparam WB_MAX_BURST_LENGTH     = DDR_MAX_BYTES_PER_BURST / (dw/8);
   
   localparam BUFFER_WIDTH            = 8;

   // Wishbone Logic Signals
   reg                                                wb_ack_read_trig;
   reg                                                wb_ack_read_trig_r;
   reg                                                wb_ack_read;
   reg                                                wb_ack_write;
   wire                                               wb_req;
   wire                                               buffer_data_valid;
   reg  [BUFFER_WIDTH-1:0]                            buffer_blk_cnt;
   reg                                                wb2buf_rst;

   // Wishbone To Buffer Signals

   reg                                                wb2buf_ce;
   reg                                                wb2buf_we;
   reg  [BUFFER_WIDTH-1:0]                            wb2buf_addr;
   reg  [7:0]                                         wb2buf_be;
   wire [aw-1:0]                                      wb_adr_i_next;
   reg  [aw-1:0]                                      wb_adr_i_calc;
   reg  [71:0]                                        wb2buf_wdata;
   wire [71:0]                                        wb2buf_rdata;
   reg  [7:0]                                         wb2buf_bst_cnt;
   reg                                                wb2ddr_ack_early;
   reg                                                wb_new_cycle;
   reg                                                wb_write_cycle;
   reg                                                wb_read_cycle;
   reg                                                wb2buf_read_erase;
   reg                                                wb2buf_fast_erase;
   reg                                                wb2buf_bst_cnt_rst;
   wire [7:0]                                         wb2buf_blk_cnt;

   // Wishbone to DDR Signals
   reg                                                wb2ddr_dv;
   reg                                                wb2ddr_we;
   reg  [2:0]                                         wb2ddr_cti;
   reg  [1:0]                                         wb2ddr_bte;
   reg  [3:0]                                         wb2ddr_sel;
   reg  [31:0]                                        wb2ddr_adr;
   reg  [7:0]                                         wb2ddr_bst_len;
   reg                                                wb2ddr_ack_clr;
   reg                                                wb2ddr_ack_clr_r;
   reg                                                wb2ddr_ack_clr_rr;
   reg  [41:0]                                        wb2ddr_req_data;
   reg  [41:0]                                        wb2ddr_req_data_r;
   reg  [41:0]                                        wb2ddr_req_data_rr;
   reg                                                wb2ddr_req;
   reg                                                wb2ddr_req_r;
   reg                                                wb2ddr_req_rr;
   wire                                               wb2ddr_req_new;

   // DDR3 Logic Sigs
   reg  [31:0]                                        ddr3_init_dly;
   reg  [4:0]                                         ddr3_rty_cnt;
   reg                                                ddr3_init_err;
   reg                                                ddr3_cmd_ack;
   reg  [3:0]                                         ddr3_cmd_inst;
   reg  [5:0]                                         ddr3_cmd_bst_len;
   wire [`ddr3_mem_ctrl_ADDR_WIDTH-1:0]               ddr3_cmd_addr_pt1;
   reg  [`ddr3_mem_ctrl_ADDR_WIDTH-1:0]               ddr3_cmd_addr_pt2;
   reg  [5:0]                                         ddr3_cmd_burst_cnt_pt1;
   reg  [5:0]                                         ddr3_cmd_burst_cnt_pt2;
   reg                                                ddr3_cmd_pt1_done;
   reg                                                ddr3_cmd_pt2_done;
   reg  [`ddr3_mem_ctrl_COL_WIDTH+1:0]                ddr3_abs_max_bursts;
   reg  [5:0]                                         ddr3_cur_max_bursts;
   reg  [1:0]                                         ddr3_cmd_bst_cnt_stg;
   reg                                                ddr3_cmd_bst_cnt_vld;
   reg                                                ddr3_cmd_do_calcs;
   reg                                                ddr2buf_fifo_tx_done;
   wire [6:0]                                         ddr2buf_fifo_cmd_bst_len;
   reg                                                ddr3_new_cyc_flag;
   reg                                                ddr3_new_cyc_flag_r;
   wire                                               ddr3_new_cyc;
   wire                                               ddr3_buffer_clear;
   wire [7:0]                                         ddr_bst_len;
   wire [71:0]                                        buf2ddr_fifo_wdata;
   wire                                               buf2ddr_fifo_re;
   reg                                                buf2ddr_fifo_we;
   reg                                                buf2ddr_fifo_we_r;
   reg                                                buf2ddr_fifo_we_rr;
   reg  [6:0]                                         ddr_bst_cnt;
   wire [6:0]                                         ddr_cmd_monitor_bst_cnt;
   reg  [1:0]                                         ddr3_access_if;
   reg  [7:0]                                         ddr3_inst_bst_len;
   reg                                                ddr3_inst_we;
   reg  [31:0]                                        ddr3_inst_addr;
   reg                                                ddr3_cmd_done;
   reg                                                ddr3_bst_cnt_nz;
   wire                                               ddr3_bst_started;
   wire                                               ddr3_ack_read_early;
   reg                                                ddr3_ctrl_rdy;

   // DDR To Buffer Signals
   reg                                                ddr2buf_we;
   reg  [6:0]                                         ddr2buf_bst_cnt;
   reg  [BUFFER_WIDTH-1:0]                            ddr2buf_addr;
   reg  [71:0]                                        ddr2buf_wdata;
   reg                                                ddr2buf_rst;
   reg                                                ddr2buf_clear;
   reg                                                ddr2buf_clear_r;
   wire [71:0]                                        fifo2ddr_rdata;

   // DDR to WB Signals
   reg                                                ddr2wb_ack;
   reg                                                ddr2wb_ack_r;
   reg                                                ddr2wb_ack_rr;
   wire                                               ddr2wb_ack_new;

   // DDR Clock Domain versions of Wishbone Signals
   wire [7:0]                                         ddr3_wb_bst_len;
   wire                                               ddr3_wb_we;
   wire [31:0]                                        ddr3_wb_addr;

   // Buffer Manager Signals
   wire [7:0]                                         ddr3_bm_bst_len;
   wire                                               ddr3_bm_we;
   wire [31:0]                                        ddr3_bm_addr;
   reg  [63:0]                                        ddr2bm_data_fifo_wdata;
   reg                                                ddr2bm_data_fifo_we;
   wire                                               ddr2bm_data_fifo_full;
   wire [8:0]                                         ddr2bm_data_fifo_wcnt;
   wire [9:0]                                         ddr2bm_data_fifo_rcnt;
   reg  [11:0]                                        ddr2bm_ack_fifo_wdata;
   reg                                                ddr2bm_ack_fifo_we;
   reg                                                ddr2bm_ack_sent;
   wire                                               ddr2bm_ack_fifo_full;

   // DDR Interface State variables
   reg  [3:0]                                         ddr3_state;

   localparam [3:0]
     DDR_IDLE                                         = 4'd0,
     DDR_WB_START_CMD_WAIT                            = 4'd1,
     DDR_WB_START_CMD_SETUP                           = 4'd2,
     DDR_BM_START_CMD_WAIT                            = 4'd3,
     DDR_BM_START_CMD_SETUP                           = 4'd4,
     DDR_START_CMD                                    = 4'd5,
     DDR_CMD_MONITOR                                  = 4'd6,
     DDR_PAUSE                                        = 4'd7;

   // Wishbone Interface State variables
   reg  [3:0]                                         wb_state;

   localparam [3:0]
     WB_IDLE                                          = 4'd0,
     WB_WRITE                                         = 4'd1,
     WB_WRITE_WAIT_FOR_DDR3                           = 4'd2,
     WB_WRITE_PAUSE                                   = 4'd3,
     WB_READ_BUF_DATA                                 = 4'd4,
     WB_WAIT_FOR_BUFFER_CLEAR                         = 4'd5;

   // Wishbone Bus Parameters
   localparam [2:0]
     CLASSIC                                          = 3'b000,
     CONST_ADDR_BURST                                 = 3'b001,
     INCR_ADDR_BURST                                  = 3'b010,
     END_OF_BURST                                     = 3'b111;

   localparam [1:0]
		 LINEAR_BURST                                     = 2'b00,
		 WRAP4_BURST                                      = 2'b01,
		 WRAP8_BURST                                      = 2'b10,
		 WRAP16_BURST                                     = 2'b11;

   // DDR3 Access Interface Parameters
   localparam [1:0]
     NONE                                             = 2'b00,
     WISHBONE                                         = 2'b01,
     BUFFER_MANAGER                                   = 2'b10;

   ////////////////////////////////////////////////////////////////////////////
   // Tasks
   ////////////////////////////////////////////////////////////////////////////

   // Set Wishbone to DDR instruction burst length 
   task set_wb2ddr_bst_len;
     input eob;
   begin
     // Work out the right Burst Length...
     if (eob) begin
       if ((wb2ddr_cti == INCR_ADDR_BURST) && (wb2ddr_bte == LINEAR_BURST)) begin
         // If the cycle length is not divisible by 4, round up to nearest 4
         if ((wb2buf_bst_cnt+1) % 4) begin
           wb2ddr_bst_len <= {wb2buf_bst_cnt[7:2],2'b00} + 3'b100;
         end else begin
           wb2ddr_bst_len <= wb2buf_bst_cnt + 1;
         end
       end else begin
         wb2ddr_bst_len   <= ddr_bst_len;
       end
     end else begin
       wb2ddr_bst_len       <= WB_MAX_BURST_LENGTH;
     end
   end
   endtask

   // End of Read Burst
   task eob_read;
   begin
     if ((wb2ddr_cti == INCR_ADDR_BURST) && (wb2ddr_bte != LINEAR_BURST)) begin
       // For all cycles that are not Linear Incrementing Cycles, wait 1 cycle
       // before starting to erase to allow wb2buf_bst_cnt to reset.
       wb2buf_bst_cnt_rst    <= 1;
       wb2buf_fast_erase     <= 0;
       wb2buf_read_erase     <= 0;
     end else if ((wb2ddr_cti == INCR_ADDR_BURST) && (wb2ddr_bte == LINEAR_BURST) && (wb2buf_bst_cnt == READ_PREFETCH_BST_LENGTH-1)) begin
       // For Linear Read Bursts that have *just* read READ_PREFETCH_BST_LENGTH worth of data
       wb2buf_bst_cnt_rst    <= 1;
       wb2buf_fast_erase     <= 1;
       wb2buf_read_erase     <= 1;
     end else begin
       wb2buf_bst_cnt_rst    <= 0;
       wb2buf_fast_erase     <= 1;
       wb2buf_read_erase     <= 1;
     end
     wb_read_cycle           <= 0;
     wb2ddr_dv               <= 0;
     wb_state                <= WB_WAIT_FOR_BUFFER_CLEAR;
   end
   endtask

   ////////////////////////////////////////////////////////////////////////////
   // End of Tasks
   ////////////////////////////////////////////////////////////////////////////

   // Set maximum number of DDR3 Init Attempts on Write Level Error.
   // Maximum of 32 limited purely by width of ddr3_rty_cnt
   localparam NUM_DDR3_INIT_ATTEMPTS           = 4;
   
   // Clock domain crossings here, but ddr3_ctrl_rdy and ddr3_init_err are almost static
   // and only assert during init while wb_rst is still asserted.
   assign wb_req             = wb_stb_i & wb_cyc_i & ddr3_ctrl_rdy;
   assign wb_err_o           = wb_stb_i & wb_cyc_i & ddr3_init_err;
   assign wb_ack_o           = wb_ack_write || wb_ack_read;

   // Calculate Wishbone to DDR Burst Length for Read Cycles
   assign ddr_bst_len         = (wb2ddr_cti == CONST_ADDR_BURST) ? 4 :
                                (wb2ddr_bte == LINEAR_BURST)     ? READ_PREFETCH_BST_LENGTH: 
                                (wb2ddr_bte == WRAP4_BURST )     ? 4 :
                                (wb2ddr_bte == WRAP8_BURST )     ? 8 : 
                              /*(wb2ddr_bte == WRAP16_BURST)     ?*/16;

  // The number of words per cycle type
  assign wb2buf_blk_cnt      = (wb2ddr_bte == LINEAR_BURST) ?  wb2buf_bst_cnt[7:0] : 
                               (wb2ddr_bte == WRAP4_BURST ) ?  wb2buf_bst_cnt[1:0] :
                               (wb2ddr_bte == WRAP8_BURST ) ?  wb2buf_bst_cnt[2:0] : 
                            /*(wb2ddr_bte == WRAP16_BURST) ?*/ wb2buf_bst_cnt[3:0];

   // Calculate Wishbone Address
   always @(posedge wb_clk or posedge wb_rst)
     if (wb_rst) begin
       wb_adr_i_calc           <= 0;
     end else begin
       if (wb_write_cycle && wb_ack_write && (wb2ddr_cti == INCR_ADDR_BURST)) begin
         wb_adr_i_calc         <= wb_adr_i_next;
       end else if (!wb2ddr_we && (buffer_data_valid || wb2buf_read_erase) && ((wb2ddr_cti == CONST_ADDR_BURST) || (wb2ddr_cti == INCR_ADDR_BURST))) begin
         if (buffer_data_valid) begin
           if ((wb2ddr_cti == INCR_ADDR_BURST) && (wb2ddr_bte != LINEAR_BURST) && wb2buf_bst_cnt_rst) begin
             // Reset address back to base of Wrap address to erase buffer
             case (wb2ddr_bte)
               WRAP4_BURST   : wb_adr_i_calc <= {wb_adr_i_next[31:4],4'b0000}   + 'd8;
               WRAP8_BURST   : wb_adr_i_calc <= {wb_adr_i_next[31:5],5'b00000}  + 'd8;
               WRAP16_BURST  : wb_adr_i_calc <= {wb_adr_i_next[31:6],6'b000000} + 'd8;
             endcase
           end else if (wb2buf_fast_erase && (((wb2ddr_cti == INCR_ADDR_BURST) && ~wb_adr_i_calc[2]) || (wb2ddr_cti == CONST_ADDR_BURST))) begin
             // During Fast Erase, the full double word is erased every clock cycle.
             // So increment address to next double word
             // NOTE: For wrap bursts this also erases the next location above the
             // valid WRAP-4 addresses in the buffer. This is not a problem since these
             // will be empty anyway for WRAP-4 bursts.
             wb_adr_i_calc       <= wb_adr_i_calc + 'd8;
           end else begin
             if (wb2ddr_cti == CONST_ADDR_BURST) begin
               wb_adr_i_calc     <= wb_adr_i;
             end else if (buffer_data_valid) begin
               wb_adr_i_calc     <= wb_adr_i_next;
             end
           end
         end
       end else begin 
         wb_adr_i_calc       <= wb_adr_i;
       end
     end

   // ... and the next address
   assign wb_adr_i_next      = (wb2ddr_bte == LINEAR_BURST) ?  (wb_adr_i_calc[31:0] + 8'd4) :
                               (wb2ddr_bte == WRAP4_BURST ) ?  {wb_adr_i_calc[31:4], wb_adr_i_calc[3:0] + 4'd4} :
                               (wb2ddr_bte == WRAP8_BURST ) ?  {wb_adr_i_calc[31:5], wb_adr_i_calc[4:0] + 5'd4} :
                             /*(wb2ddr_bte == WRAP16_BURST) ?*/{wb_adr_i_calc[31:6], wb_adr_i_calc[5:0] + 6'd4};

   // Calculate Buffer Address and Byte Enables based on current or next WB
   // address
   always @(posedge wb_clk or posedge wb_rst)
     if (wb_rst) begin
       wb2buf_be               <= 0;
       wb2buf_addr             <= 0;
     end else begin
       if (wb_new_cycle) begin
         wb2buf_addr           <= wb_adr_i[3+BUFFER_WIDTH-1:3];
         if (wb_write_cycle) begin
           wb2buf_be           <= wb_adr_i[2] ? {wb_sel_i,4'h0} : {4'h0,wb_sel_i};
         end else begin
           wb2buf_be           <= wb_adr_i_calc[2] ? 8'hFF : {4'h0,4'hF};
         end
       end else begin
         if (wb_write_cycle && (wb2ddr_cti == INCR_ADDR_BURST)) begin
           wb2buf_addr         <= wb_adr_i_calc[3+BUFFER_WIDTH-1:3];
           wb2buf_be           <= wb_adr_i_calc[2] ? {wb2ddr_sel,4'b0000} : {4'b0000,wb2ddr_sel};
         end else if (!wb2ddr_we && (buffer_data_valid || wb2buf_read_erase) && ((wb2ddr_cti == INCR_ADDR_BURST) || (wb2ddr_cti == CONST_ADDR_BURST))) begin
           if ((wb2ddr_cti == INCR_ADDR_BURST) && (wb2ddr_bte != LINEAR_BURST) && wb2buf_bst_cnt_rst) begin
             wb2buf_be       <= 8'hFF;
             case (wb2ddr_bte)
               WRAP4_BURST   : wb2buf_addr <= {wb_adr_i_next[3+BUFFER_WIDTH-1:4],1'b0};
               WRAP8_BURST   : wb2buf_addr <= {wb_adr_i_next[3+BUFFER_WIDTH-1:5],2'b00};
               WRAP16_BURST  : wb2buf_addr <= {wb_adr_i_next[3+BUFFER_WIDTH-1:6],3'b000};
             endcase
           end else begin
             if (buffer_data_valid) begin
               wb2buf_addr     <= wb_adr_i_calc[3+BUFFER_WIDTH-1:3];
               if (wb2buf_fast_erase) begin
                 wb2buf_be     <= 8'hFF;
               end else begin
                 wb2buf_be     <= wb_adr_i_calc[2] ? 8'hFF : {4'h0,4'hF}; // changed from {4'b0000,wb2ddr_sel}
               end
             end
           end
         end else begin
           wb2buf_addr         <= wb_adr_i[3+BUFFER_WIDTH-1:3];
           wb2buf_be           <= wb_adr_i[2] ? {wb_sel_i,4'h0} : {4'h0,wb_sel_i};
         end
       end
     end

   // Count writes/reads against buffer 
   always @(posedge wb_clk or posedge wb_rst)
     if (wb_rst) begin
       wb2buf_bst_cnt        <= 0;
     end else begin
       if (wb2buf_bst_cnt_rst) begin
         // Always reset count if reset asserted
         wb2buf_bst_cnt      <= 0;
       end else begin
         if (wb_write_cycle && wb_ack_write) begin // Write Cycle
           if (wb_new_cycle) begin
             wb2buf_bst_cnt  <= wb_adr_i[3:2] + 1; // Take starting address into account
           end else begin
             wb2buf_bst_cnt  <= wb2buf_bst_cnt + 1;
           end
         end else if (!wb2ddr_we && buffer_data_valid) begin // Read Cycle - Data in buffer
           if (wb2buf_fast_erase && ~wb_adr_i_calc[2]) begin
             // During Fast Erase, the full double word is erased every clock cycle.
             // So increment count by two
             wb2buf_bst_cnt  <= wb2buf_bst_cnt + 2;
           end else begin
             wb2buf_bst_cnt  <= wb2buf_bst_cnt + 1;
           end
         end else begin
           // Write transaction but paused due to pending DDR3 transaction
           // Read transaction and waiting for buffer data to be valid
           if (wb_read_cycle) begin
             if (wb_new_cycle && (wb2ddr_cti == INCR_ADDR_BURST) && (wb2ddr_bte == LINEAR_BURST)) begin
               wb2buf_bst_cnt<= wb_adr_i[3:2]; // Take starting address into account
             end else begin
               wb2buf_bst_cnt<= 0; // Reset to 0 when no data in buffer
             end
           end
         end
       end
     end

   // Wishbone to Buffer Signals
   always @(posedge wb_clk or posedge wb_rst)
     if (wb_rst) begin
       wb2buf_ce             <= 0;
       wb2buf_we             <= 0;
       wb2buf_wdata          <= 0;
     end else begin
       if (wb_write_cycle) begin
         wb2buf_ce           <= 1;
         wb2buf_we           <= 1;
         wb2buf_wdata        <= {1'b1,wb_dat_i[31:24],
                                 1'b1,wb_dat_i[23:16],
                                 1'b1,wb_dat_i[15:8],
                                 1'b1,wb_dat_i[7:0],
                                 1'b1,wb_dat_i[31:24],
                                 1'b1,wb_dat_i[23:16],
                                 1'b1,wb_dat_i[15:8],
                                 1'b1,wb_dat_i[7:0]};
       end else if (!wb2ddr_we && buffer_data_valid) begin
         if (wb2buf_read_erase || ((wb2ddr_cti == INCR_ADDR_BURST) && (wb2ddr_bte != LINEAR_BURST) && wb2buf_bst_cnt_rst)) begin
           wb2buf_we         <= 1;
         end else begin
           wb2buf_we         <= 0;
         end
         wb2buf_ce           <= 1;
         wb2buf_wdata        <= 72'h0;
       end else begin
         wb2buf_ce           <= 0;
         wb2buf_we           <= 0;
         wb2buf_wdata        <= 72'h0;
       end
     end
     
  // Capture Read Data from Buffer with sufficient delay to allow
  // data to be clocked out of True Dual Port RAM
  always @(posedge wb_clk or posedge wb_rst)
    if (wb_rst) begin
      wb_ack_read            <= 0;
      wb_dat_o               <= 0;
    end else begin
      if (wb_ack_o && ((wb_cti_i == END_OF_BURST) || (wb_cti_i == CLASSIC))) begin // The cycle has ended
        wb_ack_read          <= 0;
        wb_dat_o             <= 0;
      end else begin
        if (wb_ack_read_trig_r) begin
          wb_ack_read        <= 1;
          if (buffer_data_valid) begin
            wb_dat_o         <= wb_adr_i_calc[2] ? {wb2buf_rdata[70:63],
                                                    wb2buf_rdata[61:54],
                                                    wb2buf_rdata[52:45],
                                                    wb2buf_rdata[43:36]} :
                                                   {wb2buf_rdata[34:27],
                                                    wb2buf_rdata[25:18],
                                                    wb2buf_rdata[16:9],
                                                    wb2buf_rdata[7:0]};
          end else begin
            wb_dat_o         <= ~wb_adr_i[2] ? {wb2buf_rdata[70:63],
                                                wb2buf_rdata[61:54],
                                                wb2buf_rdata[52:45],
                                                wb2buf_rdata[43:36]} :
                                               {wb2buf_rdata[34:27],
                                                wb2buf_rdata[25:18],
                                                wb2buf_rdata[16:9],
                                                wb2buf_rdata[7:0]};
          end
        end else begin
          wb_ack_read        <= 0;
          wb_dat_o           <= 0;
        end
      end
    end
                                                 
  // Generate ACK Trigger signals to compensate for latency as data clocked
  // out of EBR
  always @(posedge wb_clk or posedge wb_rst)
    if (wb_rst) begin
      wb_ack_read_trig       <= 0;
      wb_ack_read_trig_r     <= 0;
    end else begin
      if (wb_ack_o && ((wb_cti_i == END_OF_BURST) || (wb_cti_i == CLASSIC))) begin // The cycle has ended
        wb_ack_read_trig     <= 0;
        wb_ack_read_trig_r   <= 0;
      end else begin // Mid Cycle
        if (wb_read_cycle && buffer_data_valid) begin
          wb_ack_read_trig   <= 1;
        end else begin // Waiting for Buffer Data
          wb_ack_read_trig   <= 0;
        end
        wb_ack_read_trig_r   <= wb_ack_read_trig;
      end
    end

   // Buffer Manager Logic.
   //
   // During a WB Write the data is written into the buffer continuously (as per the
   // type of the wishbone cycle) until the buffer is full, once a block of
   // 128 4-byte words has been written to the buffer an instruction is sent to the DDR
   // to write the buffer data to DDR3 memory and buffer_blk_cnt is incremented. At the
   // end of a cycle the same process is repeated.
   //
   // For a WB read the process essentially runs in reverse. The WB logic sends the
   // read request to the DDR logic. The DDR logic then writes the requested amount of
   // data into the buffer from the requested address. 
   //
   // For Wishbone reads the DDR3 logic is instructed to start the next prefetch
   // once the current burst has reached READ_PREFETCH_THRESHOLD

   always @(posedge wb_clk or posedge wb_rst)
     if (wb_rst) begin
       buffer_blk_cnt        <= 0;
     end else begin
       if (wb2ddr_we) begin
         if (wb2ddr_dv) begin // A Buffer Is Ready to Send/Receive Data
           buffer_blk_cnt    <= buffer_blk_cnt + 1;
         end else if (ddr2wb_ack_new) begin // Process the Ack
           buffer_blk_cnt    <= buffer_blk_cnt - 1;
         end
       end else begin
         if (ddr2wb_ack_new) begin // DDR Data is in the buffer
           buffer_blk_cnt    <= buffer_blk_cnt + 1;
         end else if (buffer_data_valid && wb2buf_read_erase) begin
           // If we've read one block's worth of data from the buffer
           if ((wb2buf_blk_cnt == ddr_bst_len-1) || (wb2buf_fast_erase && (wb2buf_blk_cnt == ddr_bst_len-2))) begin
             buffer_blk_cnt  <= buffer_blk_cnt - 1;
           end
         end
       end
     end

   // Set Buffer data valid whenever the buffer_blk_cnt is greater than 0
   assign buffer_data_valid = |buffer_blk_cnt;

   // Wishbone State Machine
   always @(posedge wb_clk or posedge wb_rst)
     if (wb_rst) begin
       wb_ack_write                              <= 0;
       wb_new_cycle                              <= 0;
       wb_write_cycle                            <= 0;
       wb_read_cycle                             <= 0;
       wb2buf_rst                                <= 1;
       wb2buf_read_erase                         <= 0;
       wb2buf_fast_erase                         <= 0;
       wb2buf_bst_cnt_rst                        <= 0;
       wb2ddr_ack_early                          <= 0;
       wb2ddr_we                                 <= 0;
       wb2ddr_adr                                <= 0;
       wb2ddr_cti                                <= 0;
       wb2ddr_bte                                <= 0;
       wb2ddr_sel                                <= 0;
       wb2ddr_bst_len                            <= 0;
       wb2ddr_dv                                 <= 0;
       wb_state                                  <= WB_IDLE;
     end else begin
       case (wb_state)
         WB_IDLE : begin
           wb2buf_bst_cnt_rst                    <= 0;
           wb2buf_fast_erase                     <= 0;
           if (wb_req) begin
             wb_new_cycle                        <= 1;
             wb2buf_rst                          <= 0;
             wb2ddr_adr[31:3+BUFFER_WIDTH]       <= wb_adr_i[31:3+BUFFER_WIDTH];
             wb2ddr_we                           <= wb_we_i;
             wb2ddr_sel                          <= wb_sel_i;
             wb2ddr_cti                          <= (wb_cti_i == CLASSIC || wb_cti_i == END_OF_BURST) ? INCR_ADDR_BURST : wb_cti_i;
             wb2ddr_bte                          <= (wb_cti_i == CLASSIC || wb_cti_i == END_OF_BURST) ? WRAP4_BURST     : wb_bte_i;

             if (wb_we_i) begin
               wb2ddr_bst_len                    <= 1; // For all bursts, will be updated at end of the cycle
               if (wb_cti_i == CLASSIC || wb_cti_i == END_OF_BURST || wb_cti_i == CONST_ADDR_BURST) begin
                 // Treat as WRAP4_BURST
                 wb2ddr_adr[3+BUFFER_WIDTH-1:3]<= {wb_adr_i[3+BUFFER_WIDTH-1:4],1'b0};
               end else begin
                 case (wb_bte_i)
                   LINEAR_BURST  : wb2ddr_adr[3+BUFFER_WIDTH-1:3] <= {wb_adr_i[3+BUFFER_WIDTH-1:4],1'b0};
                   WRAP4_BURST   : wb2ddr_adr[3+BUFFER_WIDTH-1:3] <= {wb_adr_i[3+BUFFER_WIDTH-1:4],1'b0};
                   WRAP8_BURST   : wb2ddr_adr[3+BUFFER_WIDTH-1:3] <= {wb_adr_i[3+BUFFER_WIDTH-1:5],2'b00};
                   WRAP16_BURST  : wb2ddr_adr[3+BUFFER_WIDTH-1:3] <= {wb_adr_i[3+BUFFER_WIDTH-1:6],3'b000};
                 endcase
               end
               wb_write_cycle                    <= 1;
               wb_read_cycle                     <= 0;
               wb_ack_write                      <= 1;
               wb2buf_read_erase                 <= 0;
               wb2ddr_ack_early                  <= 0;
               wb2ddr_dv                         <= 0;
               wb_state                          <= WB_WRITE;
             end else begin
               if (wb_cti_i == CLASSIC || wb_cti_i == END_OF_BURST || wb_cti_i == CONST_ADDR_BURST) begin 
                 // Treat Classic Cycle as WRAP4_BURST
                 wb2ddr_ack_early                 <= 1;
                 wb2ddr_bst_len                   <= 4;
                 wb2ddr_adr[3+BUFFER_WIDTH-1:3]   <= {wb_adr_i[3+BUFFER_WIDTH-1:4],1'b0};
               end else begin
                 wb2ddr_ack_early                   <= (wb_bte_i == LINEAR_BURST);
                 case (wb_bte_i)
                   LINEAR_BURST  : begin
                     wb2ddr_bst_len                 <= READ_PREFETCH_BST_LENGTH;
                     wb2ddr_adr[3+BUFFER_WIDTH-1:3] <= {wb_adr_i[3+BUFFER_WIDTH-1:4],1'b0};
                   end
                   WRAP4_BURST   : begin
                     wb2ddr_bst_len                 <= 4;
                     wb2ddr_adr[3+BUFFER_WIDTH-1:3] <= {wb_adr_i[3+BUFFER_WIDTH-1:4],1'b0};
                   end
                   WRAP8_BURST   : begin
                     wb2ddr_bst_len                 <= 8;
                     wb2ddr_adr[3+BUFFER_WIDTH-1:3] <= {wb_adr_i[3+BUFFER_WIDTH-1:5],2'b00};
                   end
                   WRAP16_BURST  : begin
                     wb2ddr_bst_len                 <= 16;
                     wb2ddr_adr[3+BUFFER_WIDTH-1:3] <= {wb_adr_i[3+BUFFER_WIDTH-1:6],3'b000};
                   end
                 endcase
               end
               wb_write_cycle                    <= 0;
               wb_read_cycle                     <= 1;
               wb_ack_write                      <= 0;
               // Erase as we read for Classic Cycles or Linear Bursts
               wb2buf_read_erase                 <= (wb_cti_i == CLASSIC) ||
                                                    (wb_cti_i == END_OF_BURST) ||
                                                    ((wb_cti_i == INCR_ADDR_BURST) && (wb_bte_i == LINEAR_BURST));
               wb2ddr_dv                         <= 1;
               wb_state                          <= WB_READ_BUF_DATA;
             end
           end else begin
             wb_new_cycle                        <= 0;
             wb_write_cycle                      <= 0;
             wb_read_cycle                       <= 0;
             wb_ack_write                        <= 0;
             wb2buf_read_erase                   <= 0;
             wb2ddr_ack_early                    <= 0;
             wb2ddr_we                           <= 0;
             wb2ddr_adr                          <= 0;
             wb2ddr_bst_len                      <= 0;
             wb2buf_rst                          <= 1;
             wb2ddr_sel                          <= 0;
             wb2ddr_cti                          <= 0;
             wb2ddr_bte                          <= 0;
             wb2ddr_dv                           <= 0;
             wb_state                            <= WB_IDLE;
           end
         end
         WB_WRITE : begin
           if ((wb_cti_i == END_OF_BURST) || (wb_cti_i == CLASSIC)) begin // End of Burst (or Classic Cycle)
             wb_ack_write                        <= 0;
             wb_write_cycle                      <= 0;
             if (ddr2wb_ack_new) begin
               // DDR3 transaction just completed
               set_wb2ddr_bst_len(1'b1);
               wb2ddr_adr                        <= wb2ddr_adr + WB_MAX_BURST_LENGTH*4; // Increment by WB_MAX_BURST_LENGTH words
               wb2ddr_dv                         <= 1;
               wb2buf_bst_cnt_rst                <= 1;
               wb_state                          <= WB_WRITE_PAUSE;
             end else if (wb2ddr_req || wb2ddr_dv) begin
               // DDR3 transaction in progress
               wb2ddr_dv                         <= 0;
               wb2buf_bst_cnt_rst                <= 0;
               wb_state                          <= WB_WRITE_WAIT_FOR_DDR3;
             end else begin 
               // No DDR3 transaction in progress
               set_wb2ddr_bst_len(1'b1);
               wb2ddr_dv                         <= 1;
               wb2buf_bst_cnt_rst                <= 1;
               wb_state                          <= WB_WRITE_PAUSE;
             end
           end else begin // Still bursting...
             wb_write_cycle                      <= 1;
             // If we've written a full DDR burst (64 DDR words) assert wb2ddr_dv
             if ((wb2ddr_cti == INCR_ADDR_BURST) && (wb2ddr_bte == LINEAR_BURST) && (wb2buf_bst_cnt == WB_MAX_BURST_LENGTH-2)) begin
               if (ddr2wb_ack_new) begin
                 // DDR3 transaction just completed
                 wb2ddr_adr                      <= wb2ddr_adr + WB_MAX_BURST_LENGTH*4; // Increment by WB_MAX_BURST_LENGTH words
                 set_wb2ddr_bst_len(1'b0);
                 wb2ddr_dv                       <= 1;
                 wb2buf_bst_cnt_rst              <= 1;
                 wb_ack_write                    <= 1;
                 wb_state                        <= WB_WRITE;
               end else if (wb2ddr_req || wb2ddr_dv) begin
                 // DDR3 transaction in progress - wait for it to complete
                 wb2ddr_dv                       <= 0;
                 wb2buf_bst_cnt_rst              <= 0;
                 wb_ack_write                    <= 0;
                 wb_state                        <= WB_WRITE_WAIT_FOR_DDR3;
               end else begin
                 // No DDR3 transaction
                 set_wb2ddr_bst_len(1'b0);
                 wb2ddr_dv                       <= 1;
                 wb2buf_bst_cnt_rst              <= 1;
                 wb_ack_write                    <= 1;
                 wb_state                        <= WB_WRITE;
               end
             end else begin
               if (ddr2wb_ack_new) begin
                 wb2ddr_adr                      <= wb2ddr_adr + WB_MAX_BURST_LENGTH*4; // Increment by WB_MAX_BURST_LENGTH words
               end
               wb2ddr_dv                         <= 0;
               wb2buf_bst_cnt_rst                <= 0;
               wb_ack_write                      <= 1;
               wb_state                          <= WB_WRITE;
             end
           end
           wb_new_cycle                          <= 0;
         end
         WB_WRITE_WAIT_FOR_DDR3 : begin
           if (ddr2wb_ack_new) begin
             wb2ddr_dv                           <= 1;
             wb2buf_bst_cnt_rst                  <= 1;
             wb2ddr_adr                          <= wb2ddr_adr + WB_MAX_BURST_LENGTH*4; // Increment by WB_MAX_BURST_LENGTH words
             if (wb_write_cycle) begin
               set_wb2ddr_bst_len(1'b0);
               wb_ack_write                      <= 1;
               wb_state                          <= WB_WRITE;
             end else begin
               set_wb2ddr_bst_len(1'b1);
               wb_ack_write                      <= 0;
               wb_state                          <= WB_WRITE_PAUSE;
             end
           end else begin
             wb2ddr_dv                           <= 0;
             wb2buf_bst_cnt_rst                  <= 0;
             wb_ack_write                        <= 0;
             wb_state                            <= WB_WRITE_WAIT_FOR_DDR3;
           end
         end
         WB_WRITE_PAUSE : begin
           wb2ddr_dv                             <= 0;
           wb2buf_bst_cnt_rst                    <= 0;
           // Allow wb2ddr_req to assert before continuing
           if (wb2ddr_req) begin
             wb_state                            <= WB_WRITE_PAUSE;
           end else begin
             wb_state                            <= WB_WAIT_FOR_BUFFER_CLEAR;
           end
         end
         WB_READ_BUF_DATA : begin
           if (buffer_data_valid) begin // Wait for the data to appear in the buffer
             wb_new_cycle                        <= 0;
             if (wb_ack_o && ((wb_cti_i == END_OF_BURST) || (wb_cti_i == CLASSIC))) begin // End of Burst (or Classic Cycle)
               eob_read;
             end else begin // Still bursting...
               if ((wb2ddr_cti == INCR_ADDR_BURST) && (wb2ddr_bte == LINEAR_BURST) && (wb2buf_bst_cnt == READ_PREFETCH_THRESHOLD)) begin
                 // Send Read req for next buffer
                 wb2ddr_adr                      <= wb2ddr_adr + 4*READ_PREFETCH_BST_LENGTH;
                 wb2ddr_dv                       <= 1;
                 wb2buf_bst_cnt_rst              <= 0;
               end else if ((wb2ddr_cti == INCR_ADDR_BURST) && (wb2ddr_bte == LINEAR_BURST) && (wb2buf_bst_cnt == READ_PREFETCH_BST_LENGTH-1)) begin
                 wb2buf_bst_cnt_rst              <= 1;
                 wb2ddr_dv                       <= 0;
               end else begin
                 wb2buf_bst_cnt_rst              <= 0;
                 wb2ddr_dv                       <= 0;
               end
               wb_read_cycle                     <= 1;
               wb_state                          <= WB_READ_BUF_DATA;
             end
           end else begin
             if (wb_ack_o && (wb_cti_i == END_OF_BURST) ) begin // End of Burst
               eob_read;
             end else begin
               wb2buf_bst_cnt_rst                <= 0;
               wb2ddr_dv                         <= 0;
               wb_read_cycle                     <= 1;
               wb_state                          <= WB_READ_BUF_DATA;
             end
           end
         end
         WB_WAIT_FOR_BUFFER_CLEAR : begin
           if ((wb2ddr_cti == INCR_ADDR_BURST) && (wb2ddr_bte == LINEAR_BURST) &&
               ((wb2buf_bst_cnt == READ_PREFETCH_BST_LENGTH-2) || (wb2buf_bst_cnt == READ_PREFETCH_BST_LENGTH-1))) begin
             wb2buf_bst_cnt_rst                  <= 1;
           end else begin
             wb2buf_bst_cnt_rst                  <= 0;
           end

           wb2ddr_dv                             <= 0;
           wb_read_cycle                         <= 0;
           wb_write_cycle                        <= 0;
           wb_ack_write                          <= 0;
           
           // Wait for the following before returning to IDLE:
           //   1. The Buffer to clear 
           //   2. The REQ to the DDR to clear
           if (!wb2ddr_req && !buffer_data_valid) begin
             wb2buf_fast_erase                   <= 0;
             wb2buf_read_erase                   <= 0;
             wb_state                            <= WB_IDLE;
           end else begin
             wb2buf_fast_erase                   <= 1;
             wb2buf_read_erase                   <= 1;
             wb_state                            <= WB_WAIT_FOR_BUFFER_CLEAR;
           end
         end
         default :
           wb_state                              <= WB_IDLE;
       endcase
     end

   // Bit mapping for the DDR3 transaction request:
   // wb2ddr_req_data[41:34] = Burst Length
   // wb2ddr_req_data[33]    = 1=ACK Read Early
   // wb2ddr_req_data[32]    = 1=Write, 0=Read
   // wb2ddr_req_data[31:0]  = Start Address: bits 31 to 3 of the relevant wishbone address

   // Req/Ack Instruction logic to DDR
   always @(posedge wb_clk or posedge wb_rst)
     if (wb_rst) begin
       wb2ddr_req            <= 0;
       wb2ddr_req_data       <= 0;
     end else begin
       if (wb2ddr_dv) begin
         wb2ddr_req          <= 1;
         wb2ddr_req_data     <= {wb2ddr_bst_len,
                                 wb2ddr_ack_early,
                                 wb2ddr_we,
                                 wb2ddr_adr[31:3+BUFFER_WIDTH],  // Base Address
                                 wb2ddr_adr[3+BUFFER_WIDTH-1:3], // Buffer Address
                                 wb2ddr_adr[2:0]};               // Always 3'b000
       end else if (ddr2wb_ack_new) begin
         wb2ddr_req          <= 0;
       end
     end

   // Grab Ack from DDR Logic and Send Clear
   always @(posedge wb_clk or posedge wb_rst)
     if (wb_rst) begin
       wb2ddr_ack_clr        <= 0;
     end else begin
       if (ddr2wb_ack_rr) begin
         wb2ddr_ack_clr      <= 1;
       end else begin
         wb2ddr_ack_clr      <= 0;
       end
     end

   // Clock domain crossing on Cycle Complete ACK from DDR to Wishbone
   always @(posedge wb_clk or negedge ddr3_rst_n)
     if (!ddr3_rst_n) begin
       ddr2wb_ack_r         <= 0;
       ddr2wb_ack_rr        <= 0;
     end else begin
       ddr2wb_ack_r         <= ddr2wb_ack;
       ddr2wb_ack_rr        <= ddr2wb_ack_r;
     end
   
   // Generate single clock pulse ACK from DDR
   assign ddr2wb_ack_new    = ddr2wb_ack_r & !ddr2wb_ack_rr;

   // Buffer Storage
   // 
   // Stores 8-byte words with Data Valid per byte. Buffers are arranged as follows: 
   // 
   // Addr - Data (Bn = Byte n, Vn = 1-bit Data Valid for Byte n
   // ===========================================================
   //    0 - {{V8,B8}, {V7,B7}, {V6,B6}, {V5,B5}, {V4,B4}, {V3,B3}, {V2,B2}, {V1,B1}, {V0,B0}} 
   //    1 - {{V8,B8}, {V7,B7}, {V6,B6}, {V5,B5}, {V4,B4}, {V3,B3}, {V2,B2}, {V1,B1}, {V0,B0}} 
   //    n - {{V8,B8}, {V7,B7}, {V6,B6}, {V5,B5}, {V4,B4}, {V3,B3}, {V2,B2}, {V1,B1}, {V0,B0}} 
   // 
   // Data is written from the Wishbone side with Active-High Byte Enables selected from
   // wb_sel_i. Any Byte with Data Valid set to 0 has not been written during current Wishbone
   // cycle and will be masked during DDR3 write. Data can be written to any addr location in
   // accordance with the wishbone spec. Each location can be written more than once - this is
   // required to support Constant Address and Wrap-n burst cycles.
   //
   // A wishbone write causes the DDR3 logic to read from the requested start address. If the
   // Wishbone Write was a Classic Cycle or Linear Burst Cycle then only the required number of
   // addresses are read from the buffer and pushed to the DDR3 memory.  Otherwise, for Wrap-n
   // bursts it is not possible to know which address contains valid data - so the full Wrap-n
   // range of addresses are read and pushed to the DDR3 memory - the Data Valid bits will
   // ensure only valid data is written.
   // 
   // A Wishbone Read causes the DDR3 logic to fetch READ_PREFETCH_BST_LENGTH words (Wishbone
   // words, not DDR Words) of data and write them to the buffer starting from the instruction
   // address. The Wishbone logic will send a read instruction to the DDR3 logic at the start
   // of a Read Cycle - this will induce some latency at the start of all Read Cycles while the
   // first data is prefetched. For Wishbone Linear Burst Cycles, subsequent instructions will
   // be sent when READ_PREFETCH_THRESHOLD words have been read from the buffer (see description
   // in the file header). 
   // 
   // The Wishbone read from the buffer starts as soon as the DDR3 logic has sent the ACK signal.
   // The timing of this depends on the wishbone cycle type. For Classic Cycles and Linear Burst
   // Cycles it is safe to send this signal as soon as the first word has been written to the
   // buffer (as long as the DDR3 command does not span a Bank Boundary). For Wishbone Wrap-N
   // Burst Cycles we need to wait until the full burst has been written to the buffer. The
   // Ack Early signal is used by the DDR3 logic to decide whether the ACK is sent at the start
   // or end of the burst.
   //
   // NOTE: No output register used on Wishbone facing port (Port A) - at the
   // wishbone clock rates this is not necessary and just increases latency.
   // A pipeline stage is needed anyway to drive wb_dat_o.
   // The DDR facing port (Port B) does have the output registers enabled.

   ddr3_wb_dpram_no_72x256 ddr3_wb_dpram_no_72x256 (
     .ResetA(wb2buf_rst),
     .WrA(wb2buf_we),
     .AddressA(wb2buf_addr),
     .ByteEnA(wb2buf_be), 
     .DataInA(wb2buf_wdata),
     .ClockA(wb_clk),
     .ClockEnA(wb2buf_ce),
     .QA(wb2buf_rdata),

     .ResetB(ddr2buf_rst), 
     .WrB(ddr2buf_we),
     .AddressB(ddr2buf_addr),
     .ByteEnB(8'hFF),
     .DataInB(ddr2buf_wdata),
     .ClockB(ddr3_if_clk), 
     .ClockEnB(1'b1),
     .QB(buf2ddr_fifo_wdata)
   );

   // Buffer to DDR Fifo
   //
   // Load Write data from Buffer into the FIFO prior to sending it to the DDR
   // Interface

   buf2ddr_fifo_64x72 buf2ddr_fifo_64x72 (
     .Data(buf2ddr_fifo_wdata),
     .Clock(ddr3_if_clk),
     .WrEn(buf2ddr_fifo_we_rr),
     .RdEn(buf2ddr_fifo_re), 
     .Reset(ddr2buf_rst),
     .Q(fifo2ddr_rdata),
     .Empty( ),
     .Full( )
   );

   assign buf2ddr_fifo_re     = ddr3_datain_rdy && (ddr3_access_if == WISHBONE);

   // DDR3 Controller Interface logic
   always @(posedge ddr3_if_clk or negedge ddr3_rst_n)
     if (!ddr3_rst_n) begin
       ddr2buf_rst             <= 1;
       ddr3_new_cyc_flag       <= 0;
       ddr3_cmd_do_calcs       <= 0;
       ddr3_cmd_burst_cnt      <= 0;
       ddr3_cmd_pt1_done       <= 0;
       ddr3_cmd_pt2_done       <= 0;
       ddr3_cmd_done           <= 0;
       ddr3_cmd                <= 0;
       ddr3_cmd_inst           <= 0;
       ddr3_cmd_valid          <= 0;
       ddr3_addr               <= 0;
       ddr3_access_if          <= NONE;
       ddr3_inst_bst_len       <= 0;
       ddr3_inst_we            <= 0;
       ddr3_inst_addr          <= 0;
       bm2ddr_inst_fifo_re     <= 0;
       ddr3_state              <= DDR_IDLE;
     end else begin
       case (ddr3_state)
       DDR_IDLE : begin
         ddr3_new_cyc_flag     <= 0;
         ddr3_cmd_burst_cnt    <= 0;
         ddr3_cmd_pt1_done     <= 0;
         ddr3_cmd_pt2_done     <= 0;
         ddr3_cmd_done         <= 0;
         ddr3_cmd              <= 0;
         ddr3_cmd_inst         <= 0;
         ddr3_cmd_valid        <= 0;
         ddr3_addr             <= 0;
         ddr3_access_if        <= NONE;
         ddr3_inst_bst_len     <= 0;
         ddr3_inst_we          <= 0;
         ddr3_inst_addr        <= 0;
         if (!bm2ddr_inst_fifo_empty && !ddr2bm_ack_fifo_full) begin
           // Priority is given to Buffer Manager transactions. But only
           // process if the ACK fifo is not full. If it is full there are
           // four transactions worth of read data in the FIFO - allow the
           // Wishbone to be serviced until some are cleared.
           ddr3_cmd_do_calcs   <= 0;
           bm2ddr_inst_fifo_re <= 1;
           ddr2buf_rst         <= 1;
           ddr3_state          <= DDR_BM_START_CMD_WAIT;
         end else if (wb2ddr_req_new) begin
           ddr3_cmd_do_calcs   <= 1;
           bm2ddr_inst_fifo_re <= 0;
           ddr2buf_rst         <= 0;
           ddr3_state          <= DDR_WB_START_CMD_SETUP;
           //ddr3_state          <= DDR_WB_START_CMD_WAIT;
         end else begin
           ddr3_cmd_do_calcs   <= 0;
           bm2ddr_inst_fifo_re <= 0;
           ddr2buf_rst         <= 1;
           ddr3_state          <= DDR_IDLE;
         end
       end
       DDR_WB_START_CMD_SETUP : begin
         ddr3_access_if        <= WISHBONE;
         ddr3_cmd_inst         <= {4'b00,ddr3_wb_we,!ddr3_wb_we};
         ddr3_inst_bst_len     <= ddr3_wb_bst_len;
         ddr3_inst_we          <= ddr3_wb_we;
         ddr3_inst_addr        <= ddr3_wb_addr;
         if (ddr3_cmd_bst_cnt_vld && (!ddr3_wb_we || (ddr3_wb_we && ddr2buf_fifo_tx_done))) begin
           ddr3_new_cyc_flag   <= 0;
           ddr3_state          <= DDR_START_CMD;
         end else begin
           ddr3_new_cyc_flag   <= 1;
           ddr3_state          <= DDR_WB_START_CMD_SETUP;
         end
       end
       DDR_BM_START_CMD_WAIT : begin
         // Insert 1 clock delay to Allow FIFO data to be read out
         bm2ddr_inst_fifo_re   <= 0;
         ddr3_cmd_do_calcs     <= 1;
         ddr3_state            <= DDR_BM_START_CMD_SETUP;
       end
       DDR_BM_START_CMD_SETUP : begin
         ddr3_access_if        <= BUFFER_MANAGER;
         ddr3_cmd_inst         <= {4'b00,ddr3_bm_we,!ddr3_bm_we};
         ddr3_inst_bst_len     <= ddr3_bm_bst_len;
         ddr3_inst_we          <= ddr3_bm_we;
         ddr3_inst_addr        <= ddr3_bm_addr;
         if (ddr3_cmd_bst_cnt_vld) begin
           ddr3_new_cyc_flag   <= 0;
           ddr3_state          <= DDR_START_CMD;
         end else begin
           ddr3_new_cyc_flag   <= 1;
           ddr3_state          <= DDR_BM_START_CMD_SETUP;
         end
       end
       DDR_START_CMD : begin
         if (!ddr3_cmd_ack) begin
           if (ddr_bst_cnt == 0) begin // Pt1 Burst
             ddr3_cmd_burst_cnt <= ddr3_cmd_burst_cnt_pt1[4:0];
             ddr3_addr          <= ddr3_cmd_addr_pt1;
           end else begin
             ddr3_cmd_burst_cnt <= ddr3_cmd_burst_cnt_pt2[4:0];
             ddr3_addr          <= ddr3_cmd_addr_pt2;
           end
           ddr3_cmd_valid       <= 1;
           ddr3_state           <= DDR_START_CMD;
           ddr3_cmd             <= ddr3_cmd_inst;
         end else begin // Command ACK'ed
           `ifdef ddr3_mem_ctrl_SIM
           $display("  DDR3 Command Launched with following parameters:");
           $write("    Command Type : ");
           if (ddr3_cmd_inst == 'b1) $display("Read"); else $display("Write");
           $display("    Burst length : %0d", ddr3_cmd_burst_cnt);
           $display("    Inst Address : %8h", ddr3_inst_addr);
           $display("    Address      : %8h", ddr3_addr);
           `endif
           ddr3_cmd_valid       <= 0;
           ddr3_state           <= DDR_CMD_MONITOR;
         end
       end        
       DDR_CMD_MONITOR : begin
         if ((ddr_cmd_monitor_bst_cnt == ddr3_cmd_burst_cnt_pt1) && !ddr3_cmd_pt1_done) begin // End of Pt1 burst
           ddr3_cmd_pt1_done   <= 1;
           if (!ddr3_cmd_burst_cnt_pt2) begin // Nothing more to burst
             ddr3_cmd_done     <= 1;
             ddr3_state        <= DDR_PAUSE;
           end else begin // Start Pt2
             ddr3_cmd_done     <= 0;
             ddr3_state        <= DDR_START_CMD;
           end
         end else if (ddr_cmd_monitor_bst_cnt == ddr3_cmd_bst_len) begin // Finished Pt2 Burst - return to Idle
           ddr3_cmd_done       <= 1;
           ddr3_cmd_pt2_done   <= 1;
           ddr3_state          <= DDR_PAUSE;
         end else begin // Just waiting for data to arrive...
           ddr3_cmd_done       <= 0;
           ddr3_state          <= DDR_CMD_MONITOR;
         end
       end
       DDR_PAUSE : begin
         ddr3_cmd_done         <= 0;
         ddr3_cmd_do_calcs     <= 0;
         if (ddr3_access_if == WISHBONE && ddr3_inst_we) begin
           if (~ddr2wb_ack) begin
             ddr3_state        <= DDR_IDLE;
           end else begin
             ddr3_state        <= DDR_PAUSE;
           end
         end else if (ddr3_access_if == WISHBONE && ~ddr3_inst_we) begin
           if (ddr3_ack_read_early && (ddr3_cmd_burst_cnt_pt2 == 'h0) && ~ddr2wb_ack) begin
             ddr3_state        <= DDR_IDLE;
           end else if (wb2ddr_ack_clr_rr) begin
             ddr3_state        <= DDR_IDLE;
           end else begin
             ddr3_state        <= DDR_PAUSE;
           end
         end else if (ddr3_access_if == BUFFER_MANAGER) begin
           // For Writes return straight back to IDLE, for reads wait until
           // the ACK has been sent before returning to IDLE
           if (~ddr3_inst_we && ~ddr2bm_ack_sent) begin
             ddr3_state        <= DDR_PAUSE;
           end else begin
             ddr3_state        <= DDR_IDLE;
           end
         end
       end
       endcase
     end

   assign ddr_cmd_monitor_bst_cnt = {1'b0,ddr_bst_cnt[6:1]};

   // Clock Domain Transfer From Wishone
   always @(posedge ddr3_if_clk or negedge ddr3_rst_n)
     if (!ddr3_rst_n) begin
       wb2ddr_req_r          <= 0;
       wb2ddr_req_rr         <= 0;
       wb2ddr_req_data_r     <= 0;
       wb2ddr_req_data_rr    <= 0;
     end else begin
       wb2ddr_req_r          <= wb2ddr_req;
       wb2ddr_req_rr         <= wb2ddr_req_r;
       wb2ddr_req_data_r     <= wb2ddr_req_data;
       wb2ddr_req_data_rr    <= wb2ddr_req_data_r;
     end

   assign wb2ddr_req_new      = wb2ddr_req_rr;
   assign ddr3_wb_bst_len     = wb2ddr_req_data_rr[41:34];
   assign ddr3_ack_read_early = wb2ddr_req_data_rr[33];
   assign ddr3_wb_we          = wb2ddr_req_data_rr[32];
   assign ddr3_wb_addr        = wb2ddr_req_data_rr[31:0];

   // Clock Domain Transfer From Wishone
   always @(posedge ddr3_if_clk or negedge ddr3_rst_n)
     if (!ddr3_rst_n) begin
       wb2ddr_ack_clr_r      <= 0;
       wb2ddr_ack_clr_rr     <= 0;
     end else begin
       wb2ddr_ack_clr_r      <= wb2ddr_ack_clr;
       wb2ddr_ack_clr_rr     <= wb2ddr_ack_clr_r;
     end

   // Set ddr3_new_cy for one clock cycle at start of new cycle
   always @(posedge ddr3_if_clk or negedge ddr3_rst_n)
     if (!ddr3_rst_n) begin
       ddr3_new_cyc_flag_r   <= 0;
     end else begin
       ddr3_new_cyc_flag_r   <= ddr3_new_cyc_flag;
     end

   assign ddr3_new_cyc       = ddr3_new_cyc_flag & ~ddr3_new_cyc_flag_r;

   always @(posedge ddr3_if_clk or negedge ddr3_rst_n)
     if (!ddr3_rst_n) begin
       ddr2buf_clear_r       <= 0;
     end else begin
       ddr2buf_clear_r       <= ddr2buf_clear;
     end

   assign ddr3_buffer_clear = ddr2buf_clear & !ddr2buf_clear_r;

   // Control ACK's to various interfaces connected to DDR (WB, Buffer Manager etc.)
   always @(posedge ddr3_if_clk or negedge ddr3_rst_n)
     if (!ddr3_rst_n) begin
       ddr2wb_ack            <= 0;
       ddr2bm_ack_sent       <= 0;
       ddr2bm_ack_fifo_we    <= 0;
       ddr2bm_ack_fifo_wdata <= 0;
     end else begin
       if (ddr3_access_if == WISHBONE) begin
         if (ddr3_inst_we) begin
           // For Writes we can send ACK back to Wishbone as soon as the buffer is clear
           if (ddr3_buffer_clear) begin
             ddr2wb_ack      <= 1;
           end else if (wb2ddr_ack_clr_rr) begin
             ddr2wb_ack      <= 0;
           end
         end else begin
           if (ddr3_ack_read_early && (ddr3_cmd_burst_cnt_pt2 == 'h0) && ddr3_bst_started) begin
             // For Reads we can ACK as soon as the first data is written to the buffer if:
             //   1. The Read isn't split across a bank boundary (ddr3_cmd_burst_cnt_pt2 == 0)
             //   2. The Read is a Linear Burst (ddr3_ack_read_early == 1)
             ddr2wb_ack    <= 1;
           end else if (!(ddr3_ack_read_early && (ddr3_cmd_burst_cnt_pt2 == 'h0)) && ddr3_cmd_done) begin
             // Otherwise just ack when the Read data transfer to the buffer is done
             ddr2wb_ack      <= 1;
           end else if (wb2ddr_ack_clr_rr) begin
             ddr2wb_ack      <= 0;
           end
         end
       end else if (ddr3_access_if == BUFFER_MANAGER) begin
         // Only ACK BM Reads
         if (~ddr3_bm_we && (ddr3_cmd_burst_cnt_pt2 == 'h0) && ddr3_bst_started) begin
           // For Reads we can ACK as soon as the first data is written to the buffer if
           // the Read isn't split across a bank boundary (ddr3_cmd_burst_cnt_pt2 == 0)
           ddr2bm_ack_sent       <= 1;
           ddr2bm_ack_fifo_we    <= 1;
           ddr2bm_ack_fifo_wdata <= ddr3_bm_bst_len;
         end else if (~ddr3_bm_we && (ddr3_cmd_burst_cnt_pt2 != 'h0) && ddr3_cmd_done) begin
           // Otherwise just ACK when the burst is done.
           ddr2bm_ack_sent       <= 1;
           ddr2bm_ack_fifo_we    <= 1;
           ddr2bm_ack_fifo_wdata <= ddr3_bm_bst_len;
         end else begin
           ddr2bm_ack_fifo_we    <= 0;
           ddr2bm_ack_fifo_wdata <= 0;
         end
       end else begin
         ddr2wb_ack              <= 0;
         ddr2bm_ack_sent         <= 0;
         ddr2bm_ack_fifo_we      <= 0;
         ddr2bm_ack_fifo_wdata   <= 0;
       end
     end

   // Work out the number of bursts to reach the end of the column. This is necessary
   // because the DDR3 controller will wrap at the bank boundary if bursting. It is
   // assumed this is not the desired effect.
   //
   // The column spans the address range:                             `ddr3_mem_ctrl_COL_WIDTH-1:0
   // So work out the difference between the current column address:  ddr3_inst_addr[`ddr3_mem_ctrl_COL_WIDTH-1:0]
   // and the start of the next column boundary:                      {1'b1,`ddr3_mem_ctrl_COL_WIDTH'b0}
   // Each write fills 4 columns (because it's x16) so divide-by-4
   // for the number of writes to the end of the column:              ddr3_abs_max_bursts
   // The largest burst length the controller supports is 32 so set
   // ddr3_abs_max_bursts to 32 if the above calculation yields a
   // larger value.
   //
   // If the requested burst length (ddr3_inst_bst_len) will run off the end of the bank boundary
   // the burst needs to be split in two:
   //   - The first burst starts at the instruction address and will run up to the end of the bank
   //   - The second burst starts at the first address of the next bank and completes the burst
   
   assign ddr3_cmd_addr_pt1 = {ddr3_inst_addr[`ddr3_mem_ctrl_ADDR_WIDTH:3],2'b00};

   always@(posedge ddr3_if_clk or negedge ddr3_rst_n)
     if (!ddr3_rst_n) begin
       ddr3_cmd_bst_cnt_stg     <= 0;
       ddr3_cmd_bst_cnt_vld     <= 0;
       ddr3_abs_max_bursts      <= 0;
       ddr3_cur_max_bursts      <= 0;
       ddr3_cmd_burst_cnt_pt1   <= 0;
       ddr3_cmd_burst_cnt_pt2   <= 0;
       ddr3_cmd_addr_pt2        <= 0;
       ddr3_cmd_bst_len         <= 0;
     end else begin
       case (ddr3_cmd_bst_cnt_stg)
         0: begin
           ddr3_cur_max_bursts    <= 0;
           ddr3_cmd_burst_cnt_pt1 <= 0;
           ddr3_cmd_burst_cnt_pt2 <= 0;
           ddr3_cmd_bst_cnt_vld   <= 0;
           ddr3_abs_max_bursts    <= 0;
           ddr3_cmd_addr_pt2      <= 0;
           if (ddr3_cmd_do_calcs) begin // New Request from WB
             ddr3_cmd_bst_cnt_stg   <= 1;
           end else begin
             ddr3_cmd_bst_cnt_stg   <= 0;
           end
         end
         1: begin
           ddr3_abs_max_bursts    <= ({1'b1,`ddr3_mem_ctrl_COL_WIDTH'b0} - {ddr3_cmd_addr_pt1[`ddr3_mem_ctrl_COL_WIDTH-1:3],3'b0})/8;
           ddr3_cmd_addr_pt2      <= {ddr3_cmd_addr_pt1[`ddr3_mem_ctrl_ADDR_WIDTH-1:`ddr3_mem_ctrl_COL_WIDTH],`ddr3_mem_ctrl_COL_WIDTH'b0} + {1'b1,`ddr3_mem_ctrl_COL_WIDTH'b0};
           ddr3_cmd_bst_cnt_stg   <= 2;
           if (ddr3_inst_bst_len[1:0] == 2'b00) begin
             ddr3_cmd_bst_len     <= {2'b00,ddr3_inst_bst_len[7:2]};
           end else begin
             // This logic is probably unnecessary as all instructions should be mod(16) bytes in length
             ddr3_cmd_bst_len     <= {2'b00,ddr3_inst_bst_len[7:2]} + 1;
           end
         end
         2: begin
           ddr3_cmd_bst_cnt_vld   <= 1;
           ddr3_cur_max_bursts    <= (ddr3_abs_max_bursts > 32) ? 32 : ddr3_abs_max_bursts;
           ddr3_cmd_bst_cnt_stg   <= 3;
         end
         3: begin
           if (!ddr3_cmd_do_calcs) begin
             ddr3_cmd_bst_cnt_stg   <= 0;
             ddr3_cmd_bst_cnt_vld   <= 0;
             ddr3_cmd_burst_cnt_pt1 <= 0;
             ddr3_cmd_burst_cnt_pt2 <= 0;
           end else begin
             ddr3_cmd_bst_cnt_stg   <= 3;
             ddr3_cmd_bst_cnt_vld   <= 1;
             ddr3_cmd_burst_cnt_pt1 <= (ddr3_cur_max_bursts > ddr3_cmd_bst_len) ? ddr3_cmd_bst_len : ddr3_cur_max_bursts;
             ddr3_cmd_burst_cnt_pt2 <= ddr3_cmd_bst_len - ddr3_cmd_burst_cnt_pt1;
           end
         end
         default : begin
         end
       endcase
     end

   // Buffer Control Logic
   //
   // For Wishbone write it controls flow of data from Buffer to FIFO
   // For Wishbone Read the transfer is directly into the Buffer from DDR
   always @(posedge ddr3_if_clk or negedge ddr3_rst_n)
     if (!ddr3_rst_n) begin
       ddr2buf_we                   <= 0;
       ddr2buf_addr                 <= 0;
       ddr2buf_wdata                <= 0;
       ddr2buf_fifo_tx_done         <= 1;
       ddr2buf_bst_cnt              <= 0;
       ddr2buf_clear                <= 1;
       buf2ddr_fifo_we              <= 0;
     end else begin
       if (ddr3_access_if == WISHBONE) begin
         if (ddr3_inst_we) begin // Write Logic
           ddr2buf_wdata            <= 72'h0;
           if (ddr2buf_fifo_tx_done && !ddr2buf_clear) begin // Clear the buffer now
             buf2ddr_fifo_we        <= 0;
             if (ddr2buf_bst_cnt == ddr2buf_fifo_cmd_bst_len) begin
               ddr2buf_we           <= 0;
               ddr2buf_clear        <= 1;
               ddr2buf_bst_cnt      <= 0;
               ddr2buf_addr         <= ddr3_inst_addr[3+BUFFER_WIDTH-1:3];
             end else begin
               ddr2buf_we           <= 1;
               ddr2buf_clear        <= 0;
               ddr2buf_bst_cnt      <= ddr2buf_bst_cnt + 1;
               ddr2buf_addr         <= ddr3_inst_addr[3+BUFFER_WIDTH-1:3] + ddr2buf_bst_cnt;
             end
           end else if (!ddr2buf_clear) begin // Tx Data from Buffer to FIFO
             if (ddr2buf_bst_cnt == ddr2buf_fifo_cmd_bst_len) begin
               ddr2buf_we           <= 1;
               ddr2buf_fifo_tx_done <= 1;
               buf2ddr_fifo_we      <= 0;
               ddr2buf_bst_cnt      <= 1;
               ddr2buf_addr         <= ddr3_inst_addr[3+BUFFER_WIDTH-1:3];
             end else begin
               ddr2buf_we           <= 0;
               ddr2buf_fifo_tx_done <= 0;
               buf2ddr_fifo_we      <= 1;
               ddr2buf_bst_cnt      <= ddr2buf_bst_cnt + 1;
               ddr2buf_addr         <= ddr3_inst_addr[3+BUFFER_WIDTH-1:3] + ddr2buf_bst_cnt;
             end
           end else begin // Buffer Buffer Cleared and FIFO Filled ready to Tx - Do Nothing...
             ddr2buf_we             <= 0;
             buf2ddr_fifo_we        <= 0;
             ddr2buf_bst_cnt        <= 0;
             ddr2buf_addr           <= ddr3_inst_addr[3+BUFFER_WIDTH-1:3];
             if (ddr3_new_cyc) begin // .. unless a new cycle begins
               ddr2buf_fifo_tx_done <= 0;
               ddr2buf_clear        <= 0;
             end else begin
               ddr2buf_fifo_tx_done <= 1;
               ddr2buf_clear        <= 1;
             end
           end
         end else begin // Read Logic
           ddr2buf_addr             <= ddr3_inst_addr[3+BUFFER_WIDTH-1:3] + ddr_bst_cnt;
           if (ddr3_read_data_valid) begin // Valid data on DDR3 output
             ddr2buf_we             <= 1;
             ddr2buf_wdata          <= {1'b1,ddr3_rdata[63:56],
                                        1'b1,ddr3_rdata[55:48],
                                        1'b1,ddr3_rdata[47:40],
                                        1'b1,ddr3_rdata[39:32],
                                        1'b1,ddr3_rdata[31:24],
                                        1'b1,ddr3_rdata[23:16],
                                        1'b1,ddr3_rdata[15:8],
                                        1'b1,ddr3_rdata[7:0]};
           end else begin
             ddr2buf_we             <= 0;
             ddr2buf_wdata          <= 0;
           end
         end
       end // if (ddr3_access_if == WISHBONE) ...
     end

   // NOTE: ddr3_cmd_bst_len is valid when when ddr2buf_fifo_cmd_bst_len is used.
   // If modifying this code take care of the scheduling.
   assign ddr2buf_fifo_cmd_bst_len = {ddr3_cmd_bst_len,1'b0};

   // Delay FIFO We
   always @(posedge ddr3_if_clk or negedge ddr3_rst_n)
     if (!ddr3_rst_n) begin
       buf2ddr_fifo_we_r     <= 0;
       buf2ddr_fifo_we_rr    <= 0;
     end else begin
       buf2ddr_fifo_we_r     <= buf2ddr_fifo_we;
       buf2ddr_fifo_we_rr    <= buf2ddr_fifo_we_r;
     end

   // Wire DDR Write and Mask data to output from buffer
   always @(ddr3_access_if, fifo2ddr_rdata, bm2ddr_data_fifo_rdata)
    if (ddr3_access_if == WISHBONE) begin
      ddr3_wdata            <= {fifo2ddr_rdata[70:63],
                                fifo2ddr_rdata[61:54],
                                fifo2ddr_rdata[52:45],
                                fifo2ddr_rdata[43:36],
                                fifo2ddr_rdata[34:27],
                                fifo2ddr_rdata[25:18],
                                fifo2ddr_rdata[16:9],
                                fifo2ddr_rdata[7:0]};
      ddr3_data_mask        <= {~fifo2ddr_rdata[71],
                                ~fifo2ddr_rdata[62],
                                ~fifo2ddr_rdata[53],
                                ~fifo2ddr_rdata[44],
                                ~fifo2ddr_rdata[35],
                                ~fifo2ddr_rdata[26],
                                ~fifo2ddr_rdata[17],
                                ~fifo2ddr_rdata[8]};
    end else if (ddr3_access_if == BUFFER_MANAGER) begin
      ddr3_wdata            <= {bm2ddr_data_fifo_rdata[70:63],
                                bm2ddr_data_fifo_rdata[61:54],
                                bm2ddr_data_fifo_rdata[52:45],
                                bm2ddr_data_fifo_rdata[43:36],
                                bm2ddr_data_fifo_rdata[34:27],
                                bm2ddr_data_fifo_rdata[25:18],
                                bm2ddr_data_fifo_rdata[16:9],
                                bm2ddr_data_fifo_rdata[7:0]};
      ddr3_data_mask        <= {~bm2ddr_data_fifo_rdata[71],
                                ~bm2ddr_data_fifo_rdata[62],
                                ~bm2ddr_data_fifo_rdata[53],
                                ~bm2ddr_data_fifo_rdata[44],
                                ~bm2ddr_data_fifo_rdata[35],
                                ~bm2ddr_data_fifo_rdata[26],
                                ~bm2ddr_data_fifo_rdata[17],
                                ~bm2ddr_data_fifo_rdata[8]};
    end else if (ddr3_access_if != NONE) begin
      $display("Unknown Access location for DDR3 Interface");
    end
       
   // Count the data transfers to/from the DDR
   always @(posedge ddr3_if_clk or negedge ddr3_rst_n)
     if (!ddr3_rst_n) begin
       ddr_bst_cnt           <= 0;
     end else begin
       if (ddr3_new_cyc) begin
         ddr_bst_cnt         <= 0;
       end else begin
         if (ddr3_datain_rdy || ddr3_read_data_valid) begin
           ddr_bst_cnt       <= ddr_bst_cnt + 1;
         end
       end
     end
    
   
   always @(posedge ddr3_if_clk or negedge ddr3_rst_n)
     if (!ddr3_rst_n) begin
       ddr3_bst_cnt_nz       <= 0;
     end else begin
       ddr3_bst_cnt_nz       <= |ddr_bst_cnt;
     end

   // ddr3_bst_started goes high for one clock pulse during the first clock
   // cycle of the data burst
   assign ddr3_bst_started = |ddr_bst_cnt & ~ddr3_bst_cnt_nz;
   
   // DDR3 Cmd Ack - DDR3 controller doesn't produce one.
   // If cmd_valid and cmd_rdy are both asserted the core has accepted the cmd 
   always @(posedge ddr3_if_clk or negedge ddr3_rst_n)
     if (!ddr3_rst_n)
       ddr3_cmd_ack          <= 0;
     else if (ddr3_cmd_valid & ddr3_cmd_rdy)
       ddr3_cmd_ack          <= 1;
     else
       ddr3_cmd_ack          <= 0;

   // To delay the initialisation of the DDR3 IP increase this parameter value.
   // Value is number of ddr3_if_clk cycles - which is half the DDR3 clock rate.
   // This is purely a debug feature in case reveal debug of init is needed.
   // Default is 20 to add no delay.
   `ifdef ddr3_mem_ctrl_SIM
     localparam DDR3_RST_TO_INIT_START_CNT       = 20;
   `else
     localparam DDR3_RST_TO_INIT_START_CNT       = 20;
   //  localparam DDR3_RST_TO_INIT_START_CNT = 2250000000; // ~15s @ 150 MHz ddr3_if_clk
   `endif

   // DDR3 Initialisation Control
   // Wait for DDR3_RST_TO_INIT_START_CNT clock cycles then wait for ddr3_clk_good.
   // Assert ddr3_init_start then wait for ddr3_init_done to be asserted by the DDR3 IP
   // core. If no errors assert ddr3_ctrl_rdy to indicate DDR3 IP core is ready
   //
   // If ddr3_wl_err or ddr3_rt_err asserts with ddr3_init_done then a write level
   // or read training error occurred. The current implementation attempts to
   // retry DDR3 initialisation (repeat above process).
   //
   // The DDR3 UG offers no guidance on number of retries to attempt. Current
   // implementation is to retry 4 times - If init fails after all 4 attempts
   // assume there is a HW failure and flag error via ddr3_init_err.
   always @(posedge ddr3_if_clk or negedge ddr3_rst_n)
     if (!ddr3_rst_n) begin
       ddr3_init_start       <= 0;
       ddr3_ctrl_rdy         <= 0;
       ddr3_rty_cnt          <= 0;
       ddr3_init_err         <= 0;
       ddr3_init_dly         <= 0;
     end else if (!ddr3_init_done & !ddr3_ctrl_rdy) begin
       if (ddr3_init_dly == DDR3_RST_TO_INIT_START_CNT) begin // Allow delay of start of DDR3 Initialisation
         if (ddr3_clk_good) begin
           // Start (or retry) Init
           ddr3_init_start     <= 1;
           ddr3_ctrl_rdy       <= 0;
           ddr3_init_err       <= 0;
         end
       end else begin
         ddr3_init_dly       <= ddr3_init_dly + 1;
       end
     end else begin
       // Init finished - check status
       ddr3_init_start       <= 0;
       ddr3_init_dly         <= 0;
       if (ddr3_wl_err || ddr3_rt_err) begin
         ddr3_ctrl_rdy       <= 0;
         // A Write Level or Read Training error occurred
         if (ddr3_rty_cnt == NUM_DDR3_INIT_ATTEMPTS) begin
           // We've reached our retry limit - give up
           ddr3_init_err     <= 1;
         end else begin
           // Retry the init
           ddr3_rty_cnt      <= ddr3_rty_cnt + 1;
           ddr3_init_err     <= 0;
         end
       end else begin
         // Init success
         ddr3_ctrl_rdy       <= 1;
         ddr3_rty_cnt        <= 0;
         ddr3_init_err       <= 0;
       end
     end

   //////////////////////////////////////////////////////////////////////
   //
   // Buffer Manager Logic
   //
   /////////////////////////////////////////////////////////////////////

   assign ddr3_bm_bst_len     = bm2ddr_inst_fifo_rdata[40:33];
   assign ddr3_bm_we          = bm2ddr_inst_fifo_rdata[32];
   assign ddr3_bm_addr        = bm2ddr_inst_fifo_rdata[31:0];
     
   assign bm2ddr_data_fifo_re = ddr3_datain_rdy && (ddr3_access_if == BUFFER_MANAGER);

   assign ddr2bm_ctrl_rdy     = ddr3_ctrl_rdy;

   always @(posedge ddr3_if_clk or negedge ddr3_rst_n)
     if (!ddr3_rst_n) begin
       ddr2bm_data_fifo_we        <= 0;
       ddr2bm_data_fifo_wdata     <= 0;
     end else begin
       if (ddr3_read_data_valid && (ddr3_access_if == BUFFER_MANAGER)) begin // Valid data on DDR3 output
         ddr2bm_data_fifo_we      <= 1;
         ddr2bm_data_fifo_wdata   <= ddr3_rdata;
       end else begin
         ddr2bm_data_fifo_we      <= 0;
         ddr2bm_data_fifo_wdata   <= 0;
       end
     end

   generate
     if (BM_WIDTH == 32) begin
       ddr2bm_data_fifo_256x64x32 ddr2bm_data_fifo_256x64x32 (
         .Reset              (!ddr3_rst_n),
         .RPReset            (!ddr3_rst_n),
         .WrClock            (ddr3_if_clk),
         .WrEn               (ddr2bm_data_fifo_we), 
         .Data               (ddr2bm_data_fifo_wdata),
         .RdClock            (bm_clk),
         .RdEn               (ddr2bm_data_fifo_re),
         .Q                  (ddr2bm_data_fifo_rdata),
         .Empty              (ddr2bm_data_fifo_empty),
         .Full               (ddr2bm_data_fifo_full),
         .WCNT               (ddr2bm_data_fifo_wcnt),
         .RCNT               (ddr2bm_data_fifo_rcnt)
       );
     end else begin
       ddr2bm_data_fifo_256x64x64 ddr2bm_data_fifo_256x64x64 (
         .Reset              (!ddr3_rst_n),
         .RPReset            (!ddr3_rst_n),
         .WrClock            (ddr3_if_clk),
         .WrEn               (ddr2bm_data_fifo_we), 
         .Data               (ddr2bm_data_fifo_wdata),
         .RdClock            (bm_clk),
         .RdEn               (ddr2bm_data_fifo_re),
         .Q                  (ddr2bm_data_fifo_rdata),
         .Empty              (ddr2bm_data_fifo_empty),
         .Full               (ddr2bm_data_fifo_full),
         .WCNT               (ddr2bm_data_fifo_wcnt),
         .RCNT               (ddr2bm_data_fifo_rcnt[8:0])
       );
     end
   endgenerate

   // DDR to Buffer Manager Ack FIFO
   ddr2bm_ack_fifo_12x4x4 ddr2bm_ack_fifo_12x4x4 (
         .Reset              (!ddr3_rst_n),
         .RPReset            (!ddr3_rst_n),
         .WrClock            (ddr3_if_clk),
         .WrEn               (ddr2bm_ack_fifo_we), 
         .Data               (ddr2bm_ack_fifo_wdata),
         .RdClock            (bm_clk),
         .RdEn               (ddr2bm_ack_fifo_re),
         .Q                  (ddr2bm_ack_fifo_rdata),
         .Empty              (ddr2bm_ack_fifo_empty),
         .Full               (ddr2bm_ack_fifo_full)
   );

   `ifdef ddr3_mem_ctrl_SIM
   initial
   begin
     if (READ_PREFETCH_BST_LENGTH == 0) begin
       $display("ERROR: READ_PREFETCH_BST_LENGTH must be non-zero");
       $finish(1);
     end else if (READ_PREFETCH_BST_LENGTH % 4) begin
       $display("ERROR: READ_PREFETCH_BST_LENGTH must be divisible by 4. Current value: %0d", READ_PREFETCH_BST_LENGTH);
       $finish(1);
     end else if (READ_PREFETCH_BST_LENGTH > WB_MAX_BURST_LENGTH) begin
       $display("ERROR: Maximum READ_PREFETCH_BST_LENGTH is %0d", WB_MAX_BURST_LENGTH);
       $finish(1);
     end else if (READ_PREFETCH_THRESHOLD == 0) begin
       $display("ERROR: READ_PREFETCH_THRESHOLD must be non-zero");
       $finish(1);
     end else if (READ_PREFETCH_THRESHOLD % 4) begin
       $display("ERROR: READ_PREFETCH_THRESHOLD must be divisible by 4. Current value: %0d", READ_PREFETCH_THRESHOLD);
       $finish(1);
     end else if (READ_PREFETCH_THRESHOLD >= READ_PREFETCH_BST_LENGTH) begin
       $display("ERROR: READ_PREFETCH_THRESHOLD must be less than READ_PREFETCH_BST_LENGTH. Current values: READ_PREFETCH_THRESHOLD(%0d), READ_PREFETCH_BST_LENGTH(%0d)", READ_PREFETCH_THRESHOLD, READ_PREFETCH_BST_LENGTH);
       $finish(1);
     end
   end
   
   // Buffer Transaction Debug
   always @(posedge wb_clk or posedge wb_rst)
     if (wb_rst) begin
     end else begin
       if (~wb2buf_rst && wb2buf_ce && wb2buf_we) begin
         $display("      %t: WBDEBUG: Data %h BE: %h written to WB buffer at address %h", $time, {wb2buf_wdata[70:63], wb2buf_wdata[61:54], wb2buf_wdata[52:45], wb2buf_wdata[43:36], wb2buf_wdata[34:27], wb2buf_wdata[25:18], wb2buf_wdata[16:9], wb2buf_wdata[7:0]}, wb2buf_be, wb2buf_addr);
       end
     end

   always @(posedge ddr3_if_clk or negedge ddr3_rst_n)
     if (!ddr3_rst_n) begin
     end else begin
       if (~ddr2buf_rst && ddr2buf_we) begin
         $display("      %t: DDRDEBUG: Data %h written to WB buffer at address %h", $time, {ddr2buf_wdata[70:63], ddr2buf_wdata[61:54], ddr2buf_wdata[52:45], ddr2buf_wdata[43:36], ddr2buf_wdata[34:27], ddr2buf_wdata[25:18], ddr2buf_wdata[16:9], ddr2buf_wdata[7:0]}, ddr2buf_addr);
       end
     end

   `endif

endmodule
