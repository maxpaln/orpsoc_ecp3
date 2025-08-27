`timescale 1ns/100ps
`include "tb_config_params.v"
`include "ddr3_sdram_mem_params_ddr3_mem_ctrl.v"

module tb_lattice_ddr3_manual_if # (
   // Define Write and Read Interfaces - valid options are:
   //  - 0 : Wishbone
   //  - 1 : BM
   parameter WRITE_IF                            = 0,
   parameter READ_IF                             = 0,
   parameter BM_WIDTH                            = 32,
   parameter DDR_MEM_HIGH                        = 'h8000000,
   parameter DDR_MEM_LOW                         = 'h0000000,
   parameter MANUAL_ADDR                         = 'hfffffff,
   parameter MANUAL_BURST_LEN                    = 4,
   parameter VERBOSE                             = 3
   );

   localparam WB_PORTS                           = 1;

   // Buffer Manager Transactor Parameters
   localparam BMT_MEM_HIGH                       = DDR_MEM_HIGH;
   localparam BMT_MEM_LOW                        = DDR_MEM_LOW;
   localparam BMT_RW_BURSTS                      = 1;
   localparam BMT_FORCE_BURST_LEN                = 0; // Set to non-zero value to force a particular burst length
   localparam BMT_FORCE_ADDR                     = 0; // Set to non-zero value to force a particular address
   localparam BMT_USER_DATA                      = 1;
   localparam BMT_NUM_TESTS                      = 1;
   localparam BMT_MID_TEST_PAUSE_CYCLES          = 30;
   localparam BMT_POST_TEST_PAUSE_CYCLES         = 30;
   localparam BMT_DO_WRITE_TRANSACTIONS          = WRITE_IF;
   localparam BMT_DO_READ_TRANSACTIONS           = READ_IF;
   localparam BMT_PRINT_STATS                    = 1;

   // Wishbone BFM Parameters
   localparam WB_TRANSACTIONS_PARAM              = 1;
   localparam WB_SUBTRANSACTIONS_PARAM           = 0;
   localparam WB_MAX_BURST_LEN                   = MANUAL_BURST_LEN;
   localparam WB_MAX_WAIT_STATES                 = 4;
   localparam WB_VERBOSE                         = VERBOSE;
   localparam READ_PREFETCH_THRESHOLD            = 124;
   localparam READ_PREFETCH_BST_LENGTH           = 128;

   `include "tb_lattice_ddr3_if_instances.v"
   
   `include "wb_bfm_params.v"

   // test signals
   reg  [31:0]                                   transaction_addr;
   reg  [$clog2(BMT_BURST_LENGTH_MAX+1):0]       transaction_burst_len;

   reg  [$clog2(2*(BMT_BURST_LENGTH_MAX+1)):0]   wb_transaction_burst_len;

   reg  [31:0]                                   data_buf[0:WB_MAX_BURST_LEN-1];
   reg                                           wb_transaction_err;
   reg                                           wb_done;

   integer                                       data_cnt;

   assign done_int[0]                            = wb_done;

   initial
   begin
     $display("##############################################################");
     $display("#############          Test Configuration        #############");
     $display("##############################################################");
     $display("");
     $display("  Transactions          : %0d", 1);
     $display("  Address               : 0x%h", MANUAL_ADDR);
     $display("  Burst Length          : %0d", MANUAL_BURST_LEN);
     if (WRITE_IF == 0) begin
       $display("  Write Interface       : Wishbone");
     end else if (WRITE_IF == 1) begin
       $display("  Write Interface       : BM");
     end else begin
       $display("  ERROR: Invalid setting for WRITE_IF parameter: %0d", WRITE_IF);
       $finish(1);
     end
     if (READ_IF == 0) begin
       $display("  Read Interface        : Wishbone");
     end else if (READ_IF == 1) begin
       $display("  Read Interface        : BM");
     end else begin
       $display("  ERROR: Invalid setting for READ_IF parameter: %0d", READ_IF);
       $finish(1);
     end
     $display("");
     $display("##############################################################");
     $display("");
     // Print Test Configuration
     $display("##############################################################");
     $display("#############        Wishbone Configuration      #############");
     $display("##############################################################");
     $display("");
     $display("%m:");
     $display("  Memory High Address   : 0x%h", DDR_MEM_HIGH);
     $display("  Memory Low Address    : 0x%h", DDR_MEM_LOW);
     $display("  Transactions          : %0d", 1);
     $display("  Max Burst Length      : %0d", WB_MAX_BURST_LEN);
     $display("  Max Wait States       : %0d", WB_MAX_WAIT_STATES);
     $display("  Verbosity             : %0d", WB_VERBOSE);
     $display("");
     $display("############# Starting Wishbone Tests...         #############");
     $display("");
   end

   // Transaction Flow Control
   initial
   begin
     // Reset Wishbone Logic
     bfm.reset;

     // Wait for Main reset to deassert
     @ (negedge wbm_rst);

     wb_transaction_err                          = 0;
     bmt_transaction_start                       = 0;
   
     bfm.wait_states                             = {$random} % (WB_MAX_WAIT_STATES+1);

     if (VERBOSE>0) begin
       $display("  %t: TB: Wait States for current Transaction is   : %0d", $time, bfm.wait_states);
     end

     transaction_addr                            = MANUAL_ADDR;
     transaction_burst_len                       = MANUAL_BURST_LEN;

     if (VERBOSE>1) begin
       $display("    %t: TB: Transaction Address                    : %h", $time, transaction_addr);
       if (BM_WIDTH == 32) begin
         $display("    %t: TB: Transaction Burst Length (32-bit words): 0%d", $time, transaction_burst_len);
       end else begin
         $display("    %t: TB: Transaction Burst Length (64-bit words): 0%d", $time, transaction_burst_len);
       end
     end

     // Setup Address and Burst Lengths for BM and WB Transactions
     bmt_transaction_addr                        = transaction_addr;
     bmt_transaction_burst_len                   = transaction_burst_len;
     wb_transaction_burst_len                    = (BM_WIDTH == 32) ? transaction_burst_len : 2*transaction_burst_len;
     $display("wb_transaction_burst_len is %d", wb_transaction_burst_len);

     // Populate data array
     for (data_cnt = 0; data_cnt < wb_transaction_burst_len; data_cnt = data_cnt + 1) begin
       data_buf[data_cnt]                        = $random;
       if (VERBOSE>2) begin
         $display("      %t: TB: Data %h added to buffer at address: %0d", $time, data_buf[data_cnt], data_cnt);
       end
     end

     // Populate User Data buffer in BM Transactor
     load_bmt_user_buf;

     if (WRITE_IF == 0) begin
       // Wishbone Write
       bfm.write_data                            = data_buf;
       bfm.write_burst(transaction_addr, transaction_addr, 4'hf, INCR_BURST_CYCLE, LINEAR_BURST, wb_transaction_burst_len, wb_transaction_err);

       // Wait for Wishbone State machine to return to WB_IDLE before continuing
       while (lattice_ecp5_ddr3_if.wb_to_ddr3.wb_state != 0) begin
         @ (posedge wb_clk);
       end

       if (VERBOSE>1) begin
         $display("    %t: TB: Wishbone Write Complete", $time);
       end
     end else begin // if (WRITE_IF == 0) begin

       // Start BM Transaction
       @ (posedge bm_clk_125);
       bmt_transaction_start                     = 1;

       // Wait for Transaction Complete
       while (~bmt_transaction_done) begin
         @(posedge bm_clk_125);
         bmt_transaction_start                   = 0;
       end

       if (VERBOSE>1) begin
         $display("    %t: TB: BM Write Complete", $time);
       end
     end // if (WRITE_IF == 0) begin

     if (READ_IF == 0) begin
       // Wishbone Read

       bfm.buffer_data                           = data_buf;
       bfm.read_burst_comp(transaction_addr, transaction_addr, 4'hf, INCR_BURST_CYCLE, LINEAR_BURST, wb_transaction_burst_len, wb_transaction_err);

       // Wait for Wishbone State machine to return to WB_IDLE before continuing
       while (lattice_ecp5_ddr3_if.wb_to_ddr3.wb_state != 0) begin
         @ (posedge wb_clk);
       end

       if (VERBOSE>1) begin
         $display("    %t: TB: Wishbone Read Complete", $time);
       end
     end else begin // if (READ_IF == 0) begin
       // BM Read

       @ (posedge bm_clk_125);
       bmt_transaction_start                     = 1;

       // Wait for Transaction Complete
       while (~bmt_transaction_done) begin
         @(posedge bm_clk_125);
         bmt_transaction_start                   = 0;
       end

       if (VERBOSE>1) begin
         $display("    %t: TB: BM Read Complete", $time);
       end
     end // if (READ_IF == 0) begin

     wb_done = 1;
     #10 $finish(0);
   end

   task load_bmt_user_buf;
   begin
     for (data_cnt = 0; data_cnt < wb_transaction_burst_len; data_cnt = data_cnt + 1) begin
       if (BM_WIDTH == 32) begin
         bmt.user_buf[data_cnt]                  = data_buf[data_cnt];
         if (VERBOSE>2) begin
           $display("      %t: TB: Data %h added to bmt.user_buf[%0d]", $time, data_buf[data_cnt], data_cnt);
         end
       end else begin
         if (!(data_cnt % 2)) begin
           bmt.user_buf[data_cnt/2][31:0]        = data_buf[data_cnt];
           bmt.user_buf[data_cnt/2][63:32]       = data_buf[data_cnt+1];
           if (VERBOSE>2) begin
             $display("      %t: TB: Data %h added to bmt.user_buf[%0d][31:0]", $time, data_buf[data_cnt], data_cnt/2);
             $display("      %t: TB: Data %h added to bmt.user_buf[%0d][63:32]", $time, data_buf[data_cnt+1], data_cnt/2);
           end
         end
       end
     end
   end
   endtask

   wb_bfm_master #(
     .MAX_BURST_LEN              (WB_MAX_BURST_LEN),
     .MAX_WAIT_STATES            (WB_MAX_WAIT_STATES),
     .VERBOSE                    (WB_VERBOSE)
   ) bfm (
     .wb_clk_i                   (wb_clk),
     .wb_rst_i                   (wbm_rst),
     .wb_adr_o                   (wb_adr),
     .wb_dat_o                   (wb_dat),
     .wb_sel_o                   (wb_sel),
     .wb_we_o                    (wb_we), 
     .wb_cyc_o                   (wb_cyc),
     .wb_stb_o                   (wb_stb),
     .wb_cti_o                   (wb_cti),
     .wb_bte_o                   (wb_bte),
     .wb_dat_i                   (wb_rdt),
     .wb_ack_i                   (wb_ack),
     .wb_err_i                   (wb_err),
     .wb_rty_i                   (1'b0)
   );

endmodule
