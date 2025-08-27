//////////////////////////////////////////////////////////////////////
////                                                              ////
////  Triax Buffer Manager DDR3 Interface                         ////
////                                                              ////
////  Description                                                 ////
////  Provides DMA access to DDR3 memory bypassing the wishbone   ////
////  interface.                                                  ////
////                                                              ////
////  All transactions to the DDR3 memory via the wishbone        ////
////  interface remain wishbone compliant.                        ////
////                                                              ////
////  Interface:                                                  ////
////  ==========                                                  ////
////                                                              ////
////  bm_req         : Request to start transaction, active High  ////
////  bm_ack         : Acknowledge in response to bm_req          ////
////  bm_wrt         : High=Write Transaction, Low=Read           ////
////  bm_addr        : Start address for transaction, must be     ////
////                   aligned to 0x???????0                      ////
////  bm_wdata_valid : Active High, indicates valid data on       ////
////                   bm_wdata                                   ////
////  bm_wdata       : Write Data - contains:                     ////
////                     burst length when bm_req asserted        ////
////                     valid data when bm_wdata_valid asserted  ////
////                   NOTE: Data format is:                      ////
////                   'valid bit','byte','valid bit','byte'....  ////
////  bm_wdata_eot   : Active High, only asserted during final    ////
////                   clock cycle of Write Transaction           ////
////  bm_rdata_valid : Active High, indicates valid data on       ////
////                   bm_rdata                                   ////
////  bm_rdata       : Read Data. All bytes contain valid data.   ////
////  bm_rdata_eot   : Active High, only asserted during final    ////
////                   clock cycle of read Transaction            ////
////  bm_clk         : Clock Input from Buffer Manager Domain     ////
////  ddr3_rst_n     : Reset Input, Active Low                    ////
////  ddr3_if_clk    : Clock Input from DDR3 Logic Domain         ////
////                                                              ////
////  BM_WIDTH       : 32 or 64, select width of interface to     ////
////                   Buffer Manager logic.                      ////
////  BM_EOT_HOLDOFF : Specify number of clock cycles to wait     ////
////                   after completion of the transaction before ////
////                   returning to idle. Used to prevent         ////
////                   wishbone logic exiting pause between       ////
////                   transactions. Min=1.                       ////
////  BM_DEBUG       : Set to 1 to turn on debug simulation       ////
////                   messages                                   ////
////                                                              ////
////  Write Transactions:                                         ////
////  ===================                                         ////
////                                                              ////
////  Transaction Start:                                          ////
////    - bm_req, bm_wrt are asserted high                        ////
////    - bm_addr is asserted with the start address              ////
////    - bm_wdata is asserted with the length of the burst. This ////
////      is the number of times bm_wdata_valid will be asserted. ////
////    - bm_wdata_eot, bm_wdata_valid are deasserted             ////
////    - bm_rdata, bm_rdata_valid and bm_rdata_eot remain        ////
////      deasserted until transaction is complete.               ////
////    - Buffer Manager logic waits for bm_ack signal            ////
////  Response:                                                   ////
////    - bm_ack asserted when logic is ready to accept new data. ////
////    - bm_req can remain asserted but must be deasserted       ////
////      before bm_wdata_eot                                     ////
////  Write Cycles:                                               ////
////    - bm_wdata_valid asserted on each clock cycle where valid ////
////      data is present on bm_wdata. Write cycles do not have   ////
////      to be contiguous.                                       ////
////  End of Transaction:                                         ////
////    - On the final clock cycle of the transaction,            ////
////      bm_wdata_eot is asserted with bm_wdata_valid and        ////
////      bm_wdata                                                ////
////                                                              ////
////  Read Transactions:                                          ////
////  ===================                                         ////
////                                                              ////
////  Transaction Start:                                          ////
////    - bm_req, asserted high, bm_wrt asserted low              ////
////    - bm_addr is asserted with the start address              ////
////    - bm_wdata is asserted with the length of the burst. This ////
////      is the number of times bm_wdata_valid will be asserted. ////
////    - bm_rdata_eot, bm_rdata_valid are deasserted             ////
////    - bm_wdata_valid and bm_wdata_eot remain                  ////
////      deasserted until transaction is complete.               ////
////    - Buffer Manager logic waits for bm_ack signal            ////
////  Response:                                                   ////
////    - bm_ack asserted when data is ready to be sent to        ////
////      Buffer Manager.                                         ////
////    - bm_req can remain asserted but must be deasserted       ////
////      before bm_wdata_eot                                     ////
////  Read Cycles:                                                ////
////    - bm_rdata_valid asserted on each clock cycle where valid ////
////      data is present on bm_rdata. Read cycles do not have    ////
////      to be contiguous (but are).                             ////
////  End of Transaction:                                         ////
////    - On the final clock cycle of the transaction,            ////
////      bm_rdata_eot is asserted with bm_rdata_valid and        ////
////      bm_rdata                                                ////
////                                                              ////
////  Protocol Rules:                                             ////
////                                                              ////
////  1. All transactions must be aligned to address 0x???????0   ////
////  2. Burst Lengths must be mod(16) Bytes.                     ////
////  3. Maximum burst length is 512 Bytes.                       ////
////  4. Minimum burst length is 16 Bytes.                        ////
////                                                              ////
////  Author(s):                                                  ////
////      - Matt Holdsworth - mlholdsworth@gmail.com              ////
////                                                              ////
////  Version:                                                    ////
////  1.0 (25/07/14)                                              ////
////    Initial Release                                           ////
////  1.1 (08/08/14)                                              ////
////    - Added Debug BM_DEBUG top level parameter and $display   ////
////      debug logic                                             ////
////    - Fixed bm_rdata_eot asserted for multiple clock cycles   ////
////      bug.                                                    ////
////    - Fixed bm_rdata_valid asserted during clearing of        ////
////      passing bytes bug.                                      ////
////  1.2 (08/08/14):                                             ////
////    - Fixed Padding bug when burst length is 1                ////
////    - Cleaned up padding for other burst lengths              ////
////  1.3 (18/08/14):                                             ////
////    - Improved Ack process from DDR to Buffer Manager         ////
////      interface. DDR now no longer waits for Buffer Manager   ////
////      logic to clear the ack - this frees up the DDR          ////
////      interface to serve the wishbone logic etc.              ////
////    - Fixed bug that caused hang due to Instruction FIFO      ////
////      overrun                                                 ////
////    - Improved wishbone pause logic to catch various problems ////
////      when bm_req=0 for short numbers of clock cycles.        ////
////    - Increased Read and Write FIFO depths to 2K Bytes        ////
////    - Fixed read bust length bug when Read Instructions are   ////
////      queued.                                                 ////
////    - Added BM_EOT_HOLDOFF parameter. State machine will wait ////
////      for BM_EOT_HOLDOFF clk cycles before returning to IDLE  ////
////    - Disabled Wishbone pause mechanism to improve throughput.////
////  1.4 (29/10/14)                                              ////
////    - Fixed address width bug when DDR3 configuration is      ////
////      not x8. Required adjustment to address width based on   ////
////      configuration value.                                    ////
////  1.5 (16/03/15)                                              ////
////    - Added support for LPDDR3.                               ////
////    - Removed support for auto-padding of burst lengths that  ////
////      are not mod(16) bytes. All burst lengths must now be    ////
////      mod(16) bytes in length.                                ////
////  1.6 (21/03/16)                                              ////
////    - Added output registers to data FIFO to DDR3 IP          ////
////                                                              ////
//////////////////////////////////////////////////////////////////////

`include "orpsoc-defines.v"

module bm_ddr3_if # (
    parameter BM_WIDTH               = 64,
    parameter BM_EOT_HOLDOFF         = 4,
    parameter BM_DEBUG               = 1
    ) (
      // Buffer Manager Interface
    input  wire                      ddr3_if_clk,
    input  wire                      ddr3_rst_n,

    input  wire                      bm_clk,
    input  wire                      bm_req,
    input  wire                      bm_wrt,
    input  wire [31:0]               bm_addr,
    input  wire                      bm_wdata_valid,
    input  wire                      bm_wdata_eot,
    input  wire [(BM_WIDTH/8*9)-1:0] bm_wdata,
    output reg                       bm_ack,
    output reg                       bm_rdata_valid,
    output reg                       bm_rdata_eot,
    output reg  [BM_WIDTH-1:0]       bm_rdata,

    // DDR3 Interface

    input  wire                      bm2ddr_inst_fifo_re,
    output wire                      bm2ddr_inst_fifo_empty,
    output wire [40:0]               bm2ddr_inst_fifo_rdata,

    input  wire                      bm2ddr_data_fifo_re,
    output wire                      bm2ddr_data_fifo_empty,
    output wire [71:0]               bm2ddr_data_fifo_rdata,

    output reg                       ddr2bm_data_fifo_re,
    input  wire                      ddr2bm_data_fifo_empty,
    input  wire [BM_WIDTH-1:0]       ddr2bm_data_fifo_rdata,

    output reg                       ddr2bm_ack_fifo_re,
    input  wire                      ddr2bm_ack_fifo_empty,
    input  wire [11:0]               ddr2bm_ack_fifo_rdata,
    input  wire                      ddr2bm_ctrl_rdy
);

   localparam BM_MAX_BURST           = 256*8/BM_WIDTH; //64 for 32-bit width, 32 for 64-bit width

   // Buffer Manager I/F to DDR Instruction Signals
   reg  [40:0]                       bm2ddr_inst_fifo_wdata;
   reg                               bm2ddr_inst_fifo_we;
   wire                              bm2ddr_inst_fifo_full;
   wire                              bm2ddr_inst_fifo_afull;
   wire [2:0]                        bm2ddr_inst_fifo_wcnt;
   wire [2:0]                        bm2ddr_inst_fifo_rcnt;

   // Buffer Manager I/F to DDR Data Signals
   wire [9:0]                        bm2ddr_data_fifo_wcnt;
   wire [9:0]                        bm2ddr_data_fifo_wcnt_32;
   wire [8:0]                        bm2ddr_data_fifo_wcnt_64;
   reg  [(BM_WIDTH/8*9)-1:0]         bm2ddr_data_fifo_wdata;
   reg                               bm2ddr_data_fifo_we;

   // DDR to Buffer Manager I/F Signals
   reg  [7:0]                        ddr2bm_ack_bst_len;

   // Buffer Manager Read Instruction FIFO Signals
   reg                               bm_read_inst_fifo_we; 
   reg  [7:0]                        bm_read_inst_fifo_wdata;
   reg                               bm_read_inst_fifo_re;
   wire [7:0]                        bm_read_inst_fifo_rdata;
   wire                              bm_read_inst_fifo_empty;
   wire                              bm_read_inst_fifo_full;
   wire                              bm_read_inst_fifo_afull;
   wire [2:0]                        bm_read_inst_fifo_wcnt;

   // Buffer Manager I/F Logic Signals
   reg  [7:0]                        bm2ddr_bst_len;
   reg  [7:0]                        bm_read_bst_len;
   reg  [31:0]                       bm2ddr_addr;
   reg                               bm2ddr_we;
   reg                               bm_re;
   reg                               bm_re_r;
   reg                               bm_re_rr;
   reg                               bm_read_last;
   reg [$clog2(BM_MAX_BURST)+1:0]    bm_main_data_cnt;
   reg [$clog2(BM_MAX_BURST)+1:0]    bm_read_data_cnt;
   reg [3:0]                         bm_main_state;
   reg [2:0]                         bm_read_state;

   reg [$clog2(BM_EOT_HOLDOFF)+1:0]  bm_holdoff_timer;
   reg                               bm_holdoff_timer_start;
   reg                               bm_holdoff_timer_done;

   // Main State Machine States
   localparam
     BM_MAIN_IDLE                    = 4'd0,
     BM_MAIN_WAIT_FOR_TX_DONE        = 4'd1,
     BM_MAIN_SEND_DDR_WRITE          = 4'd2,
     BM_MAIN_READ_WAIT_FOR_FIFOS     = 4'd3,
     BM_MAIN_HOLDOFF                 = 4'd4;

   // Read State Machine States
   localparam
     BM_READ_IDLE                    = 3'd0,
     BM_READ_INST_FIFO_WAIT          = 3'd1,
     BM_READ_WAIT_FOR_DDR_ACK        = 3'd2,
     BM_READ_GET_DDR_ACK_WAIT        = 3'd3,
     BM_READ_GET_DDR_ACK             = 3'd4,
     BM_READ_PUSH_FIFO_DATA          = 3'd5;

   // To allow the buffer manager to setup the next transaction, the main
   // state machine below should pause for at least BM_EOT_HOLDOFF cycles
   always @(posedge bm_clk or negedge ddr3_rst_n)
     if (!ddr3_rst_n) begin
       bm_holdoff_timer                <= 0;
       bm_holdoff_timer_done           <= 0;
     end else begin
       if (bm_holdoff_timer_start) begin
         if (bm_holdoff_timer == (BM_EOT_HOLDOFF-1)) begin
           bm_holdoff_timer_done       <= 1;
         end else begin
           bm_holdoff_timer_done       <= 0;
           bm_holdoff_timer            <= bm_holdoff_timer + 1;
         end
       end else begin
         bm_holdoff_timer_done         <= 0;
         bm_holdoff_timer              <= 0;
       end
     end

   ///////////////////////////////////////////////////////////////// 
   //
   // Buffer Manager Logic
   //
   /////////////////////////////////////////////////////////////////

   always @(posedge bm_clk or negedge ddr3_rst_n)
     if (!ddr3_rst_n) begin
       bm_main_state                           <= BM_MAIN_IDLE;
       bm2ddr_bst_len                          <= 0;
       bm2ddr_addr                             <= 0;
       bm2ddr_we                               <= 0;
       bm_ack                                  <= 0;
       bm_main_data_cnt                        <= 0;
       bm2ddr_data_fifo_we                     <= 0;
       bm2ddr_data_fifo_wdata                  <= 0;
       bm2ddr_inst_fifo_we                     <= 0;
       bm2ddr_inst_fifo_wdata                  <= 0;
       bm_read_inst_fifo_we                    <= 0;
       bm_read_inst_fifo_wdata                 <= 0;
       bm_holdoff_timer_start                  <= 0;
     end else begin
       case (bm_main_state)
         BM_MAIN_IDLE : begin
           bm_main_data_cnt                    <= 0;
           bm2ddr_data_fifo_we                 <= 0;
           bm2ddr_data_fifo_wdata              <= 0;
           bm2ddr_inst_fifo_we                 <= 0;
           bm2ddr_inst_fifo_wdata              <= 0;
           bm_read_inst_fifo_we                <= 0;
           bm_read_inst_fifo_wdata             <= 0;
           bm_holdoff_timer_start              <= 0;

           if (bm_req && ddr2bm_ctrl_rdy) begin
             bm2ddr_addr                       <= bm_addr;
             bm2ddr_we                         <= bm_wrt;

             if (BM_WIDTH == 32) begin
               bm2ddr_bst_len                  <= bm_wdata[7:0]; 
             end else begin
               bm2ddr_bst_len                  <= {bm_wdata[6:0],1'b0}; // X2 to represent No of 32-bit words
             end

             if (BM_WIDTH == 32 && bm_wrt) begin
               if ((512-bm2ddr_data_fifo_wcnt) > bm_wdata[7:0])  begin // There is room for the requested data
                 bm_ack                        <= 1;
                 bm_main_state                 <= BM_MAIN_WAIT_FOR_TX_DONE;

                 if (BM_DEBUG == 1)
                   $display("%t BMI: Write ACK Sent.",$time);
               end else begin // Wait for space to clear in the FIFO
                 bm_ack                        <= 0;
                 bm_main_state                 <= BM_MAIN_IDLE;

                 if (BM_DEBUG == 1)
                   $display("%t BMI: Tx FIFO Full, waiting...",$time);
               end
             end else if (BM_WIDTH == 64 && bm_wrt) begin
               if ((256-bm2ddr_data_fifo_wcnt) > bm_wdata[6:0])  begin // There is room for the requested data
                 bm_ack                        <= 1;
                 bm_main_state                 <= BM_MAIN_WAIT_FOR_TX_DONE;

                 if (BM_DEBUG == 1)
                   $display("%t BMI: Write ACK Sent.",$time);
               end else begin // Wait for space to clear in the FIFO
                 bm_ack                        <= 0;
                 bm_main_state                 <= BM_MAIN_IDLE;

                 if (BM_DEBUG == 1)
                   $display("%t BMI: Tx FIFO Full, waiting...",$time);
               end
             end else begin
               bm_ack                          <= 0;
               bm_main_state                   <= BM_MAIN_READ_WAIT_FOR_FIFOS;
             end

             if (BM_DEBUG == 1) begin
               if (bm_addr[3:0] != 4'h0) begin
                 $display("%t BMI: ERROR: Start address must be aligned to 0x???????0. Requested Address: 0x%0h", $time, bm_addr);
                 $finish(1);
               end

               if ((BM_WIDTH == 32) && bm_wdata > 'd128) begin
                 $display("%t BMI: ERROR: Maximum burst length in 32-bit mode is 128 (512 bytes): Requested Burst Length: %0d", $time, bm_wdata);
                 $finish(1);
               end

               if ((BM_WIDTH == 64) && bm_wdata > 'd64) begin
                 $display("%t BMI: ERROR: Maximum burst length in 64-bit mode is 64 (512 bytes): Requested Burst Length: %0d", $time, bm_wdata);
                 $finish(1);
               end

               if ((BM_WIDTH == 32) && bm_wdata < 'd4) begin
                 $display("%t BMI: ERROR: Minumum burst length in 32-bit mode is 4 (16 bytes): Requested Burst Length: %0d", $time, bm_wdata);
                 $finish(1);
               end

               if ((BM_WIDTH == 64) && bm_wdata < 'd2) begin
                 $display("%t BMI: ERROR: Minimum burst length in 64-bit mode is 2 (16 bytes): Requested Burst Length: %0d", $time, bm_wdata);
                 $finish(1);
               end

               if (BM_EOT_HOLDOFF < 1) begin
                 $display("%t BMI: ERROR: Minimum value for BM_EOT_HOLDOFF 1. Specified value is : %0d", $time, BM_EOT_HOLDOFF);
                 $finish(1);
               end

               if (bm_wrt)
                 $display("%t BMI: Write REQ Received", $time);
               else
                 $display("%t BMI: Read REQ Received", $time);

               $display("%t      Addr: %h", $time, bm_addr);

               if (BM_WIDTH == 32)
                 $display("%t      Burst Length: %0d", $time, bm_wdata[7:0]);
               else if (BM_WIDTH == 64)
                 $display("%t      Burst Length: %0d", $time, {bm_wdata[6:0],1'b0});
             end
           end else begin
             bm2ddr_addr                       <= 0;
             bm2ddr_we                         <= 0;
             bm2ddr_bst_len                    <= 0;
             bm_ack                            <= 0;
             bm_main_state                     <= BM_MAIN_IDLE;
           end
         end
         BM_MAIN_WAIT_FOR_TX_DONE : begin
           bm_ack                              <= 0;
           if (bm_wdata_valid) begin
             if (BM_WIDTH == 32) begin
               bm_main_data_cnt                <= bm_main_data_cnt + 1;
             end else begin
               bm_main_data_cnt                <= bm_main_data_cnt + 2;
             end
             bm2ddr_data_fifo_we               <= 1;
             bm2ddr_data_fifo_wdata            <= bm_wdata;

             if (bm_wdata_eot) begin
               // Start Holdoff Timer
               bm_holdoff_timer_start          <= 1;
               bm_main_state                   <= BM_MAIN_SEND_DDR_WRITE;

               if (BM_DEBUG == 1) begin
                 $display("%t BMI: Write Complete!",$time);
                 if (BM_WIDTH == 32) begin
                   if (bm_main_data_cnt != bm2ddr_bst_len-1) begin
                     $display("%t BMI: FAIL: Burst Length and Instruction mismatch: Inst: %d - Burst: %d",$time, bm2ddr_bst_len-1, bm_main_data_cnt);
                     $finish(1);
                   end
                 end else begin
                   if (bm_main_data_cnt != bm2ddr_bst_len-2) begin
                     $display("%t BMI: FAIL: Burst Length and Instruction mismatch: Inst: %d - Burst: %d",$time, bm2ddr_bst_len-2, bm_main_data_cnt);
                     $finish(1);
                   end
                 end
               end
             end else begin
               bm_main_state                   <= BM_MAIN_WAIT_FOR_TX_DONE;
             end
           end else begin
             bm2ddr_data_fifo_we               <= 0;
             bm2ddr_data_fifo_wdata            <= 0;
             bm_main_state                     <= BM_MAIN_WAIT_FOR_TX_DONE;
           end

           // Check that requested burst length is mod(16) bytes aligned
           if (bm2ddr_bst_len % 4) begin
             $display("%t BMI: ERROR: Requested burst Length (%0d) not mod(16) bytes.",$time, bm2ddr_bst_len);
             $finish(1);
           end
         end
         BM_MAIN_SEND_DDR_WRITE : begin
           bm_main_data_cnt                    <= 0;
           bm2ddr_data_fifo_we                 <= 0;
           bm2ddr_data_fifo_wdata              <= 0;

           if (~bm2ddr_inst_fifo_full) begin
             bm2ddr_inst_fifo_we               <= 1;
             bm2ddr_inst_fifo_wdata            <= {bm2ddr_bst_len,bm2ddr_we,bm2ddr_addr};
             bm_main_state                     <= BM_MAIN_HOLDOFF;
             
             if (BM_DEBUG == 1)
               $display("%t BMI: Write Transaction Complete. Write instruction sent to DDR.",$time);
           end else begin
             bm2ddr_inst_fifo_we               <= 0;
             bm2ddr_inst_fifo_wdata            <= 0;
             bm_main_state                     <= BM_MAIN_SEND_DDR_WRITE;
             
             if (BM_DEBUG == 1 && ~bm2ddr_inst_fifo_full)
               $display("%t BMI: DDR instruction FIFO full. Waiting for queued instructions to be processed...",$time);
           end

           if (BM_DEBUG == 1) begin
             if (bm_wdata_eot) begin
               $display("%t BMI: FAIL: End of Write Transfer signal (bm_wdata_eot) asserted for multiple clock cycles", $time);
               $finish(1);
             end
           end
         end
         BM_MAIN_READ_WAIT_FOR_FIFOS : begin
           // Wait until DDR and Read Instruction FIFOs 'Almost Full' flags deassert.
           // Threshold is set to 3 (one less than the maximum, 4) to ensure there
           // is definitely enough space in the data FIFO for a full 512 byte burst.
           if (~bm2ddr_inst_fifo_afull && ~bm_read_inst_fifo_afull) begin
             bm_ack                            <= 1;

             // Send DDR Instruction
             bm2ddr_inst_fifo_we               <= 1;
             bm2ddr_inst_fifo_wdata            <= {bm2ddr_bst_len,bm2ddr_we,bm2ddr_addr};

             // Send Read FIFO Instruction
             bm_read_inst_fifo_we              <= 1;
             bm_read_inst_fifo_wdata           <= bm2ddr_bst_len;

             // Start Holdoff Timer
             bm_holdoff_timer_start            <= 1;
             bm_main_state                     <= BM_MAIN_HOLDOFF;
             
             if (BM_DEBUG == 1)
               $display("%t BMI: Read ACK Sent. Read instruction sent to DDR.",$time);
           end else begin
             bm_ack                            <= 0;
             bm2ddr_inst_fifo_we               <= 0;
             bm2ddr_inst_fifo_wdata            <= 0;
             bm_read_inst_fifo_we              <= 0;
             bm_read_inst_fifo_wdata           <= 0;
             bm_holdoff_timer_start            <= 0;
             bm_main_state                     <= BM_MAIN_READ_WAIT_FOR_FIFOS;
             
             if (BM_DEBUG == 1 && bm2ddr_inst_fifo_full) // TODO - this should be (BM_DEBUG == 1 && (bm2ddr_inst_fifo_full || bm_read_inst_fifo_afull))
               $display("%t BMI: Read FIFO or DDR instruction FIFO full. Waiting for queued instructions to be processed...",$time);
           end

           // Check that requested burst length is mod(16) bytes aligned
           if (bm2ddr_bst_len % 4) begin
             $display("%t BMI: ERROR: Requested burst Length (%0d) not mod(16) bytes.",$time, bm2ddr_bst_len);
             $finish(1);
           end
         end
         BM_MAIN_HOLDOFF : begin
           bm_ack                              <= 0;
           bm2ddr_inst_fifo_we                 <= 0;
           bm2ddr_inst_fifo_wdata              <= 0;
           bm_read_inst_fifo_we                <= 0;
           bm_read_inst_fifo_wdata             <= 0;
           // Wait for up to BM_EOT_HOLDOFF clock cycles to allow REQ to be reasserted
           // If REQ is asserted or if timer expires return to BM_MAIN_IDLE
           if (bm_holdoff_timer_done || bm_req) begin
             bm_main_state                     <= BM_MAIN_IDLE;
           end else begin
             bm_main_state                     <= BM_MAIN_HOLDOFF;
           end
         end
       endcase
     end

   // Read State Machine.
   //
   // Responds to Read Instruction from Main state machine. Waits for DDR
   // logic to respond to read request then pushes data to buffer manager.
   always @(posedge bm_clk or negedge ddr3_rst_n)
     if (!ddr3_rst_n) begin
       ddr2bm_data_fifo_re                     <= 0;
       bm_read_inst_fifo_re                    <= 0;
       bm_re                                   <= 0;
       bm_read_last                            <= 0;
       bm_read_data_cnt                        <= 0;
       bm_read_bst_len                         <= 0;
       ddr2bm_ack_fifo_re                      <= 0;
       ddr2bm_ack_bst_len                      <= 0;
       bm_read_state                           <= BM_READ_IDLE;
     end else begin
       case (bm_read_state)
         BM_READ_IDLE : begin
           bm_re                               <= 0;
           bm_read_last                        <= 0;
           bm_read_data_cnt                    <= 0;
           bm_read_bst_len                     <= 0;
           ddr2bm_ack_fifo_re                  <= 0;
           ddr2bm_ack_bst_len                  <= 0;
           ddr2bm_data_fifo_re                 <= 0;
           if (~bm_read_inst_fifo_empty) begin
             bm_read_inst_fifo_re              <= 1;
             bm_read_state                     <= BM_READ_INST_FIFO_WAIT;

             if (BM_DEBUG == 1)
               $display("%t BMI: Waiting for DDR to fill Read FIFO...",$time);
           end else begin
             bm_read_inst_fifo_re              <= 0;
             bm_read_state                     <= BM_READ_IDLE;
           end
         end
         BM_READ_INST_FIFO_WAIT : begin
           // Allow data to arrive out of FIFO
           bm_read_inst_fifo_re                <= 0;
           bm_read_state                       <= BM_READ_WAIT_FOR_DDR_ACK;
         end
         BM_READ_WAIT_FOR_DDR_ACK : begin
           bm_read_bst_len                     <= bm_read_inst_fifo_rdata;
           if (~ddr2bm_ack_fifo_empty) begin
             ddr2bm_ack_fifo_re                <= 1;
             bm_read_state                     <= BM_READ_GET_DDR_ACK_WAIT;

             if (BM_DEBUG == 1)
               $display("%t BMI: All Read data written to FIFO.",$time);
           end else begin
             bm_read_state                     <= BM_READ_WAIT_FOR_DDR_ACK;
           end
         end
         BM_READ_GET_DDR_ACK_WAIT : begin
           // Allow data to arrive out of FIFO
           ddr2bm_ack_fifo_re                  <= 0;
           bm_read_state                       <= BM_READ_GET_DDR_ACK;
         end
         BM_READ_GET_DDR_ACK : begin
           ddr2bm_ack_bst_len                  <= ddr2bm_ack_fifo_rdata[7:0];
           bm_re                               <= 1;
           bm_read_state                       <= BM_READ_PUSH_FIFO_DATA;
           if (BM_DEBUG == 1) begin
             if (ddr2bm_ack_fifo_rdata[7:0] != bm_read_bst_len) begin
               $display("%t BMI: ERROR: Instruction Burst Length and DDR Ack Burst Length Mismatch: Inst: %0d DDR Ack: %0d", $time, bm_read_bst_len, ddr2bm_ack_fifo_rdata[7:0]);
               $finish(1);
             end else begin
               $display("%t BMI: DDR Ack Cleared. Starting to push data to Buffer Manager...",$time);
             end
           end
         end
         BM_READ_PUSH_FIFO_DATA : begin
           if (((BM_WIDTH == 32) && (bm_read_data_cnt == bm_read_bst_len)) ||
               ((BM_WIDTH == 64) && (bm_read_data_cnt == {1'b0,bm_read_bst_len[7:1]}))) begin

             ddr2bm_data_fifo_re               <= 0;
             bm_read_data_cnt                  <= 0;
             bm_read_last                      <= 1;
             bm_read_state                     <= BM_READ_IDLE;

             if (BM_DEBUG == 1)
               $display("%t BMI: Final data read from FIFO. Read transaction complete!",$time);

             if ( ( (BM_WIDTH == 32) && (bm_read_data_cnt[1:0] != 2'b00) ) ||
                  ( (BM_WIDTH == 64) && bm_read_data_cnt[0] ) )  begin
               // Burst length not mod(16) aligned - flag simulation error.
               $display("%t BMI: ERROR: Read Length (%0d) not mod(16) bytes.",$time, bm_read_data_cnt, bm_main_data_cnt);
               $finish(1);
             end 
           end else begin
             ddr2bm_data_fifo_re               <= 1;
             bm_read_data_cnt                  <= bm_read_data_cnt + 1;
             bm_read_last                      <= 0;
             bm_read_state                     <= BM_READ_PUSH_FIFO_DATA;
           end
         end
         default: begin
           bm_read_state                       <= BM_READ_IDLE;
         end
       endcase
     end

   // Push data to Buffer Manager
   always @(posedge bm_clk or negedge ddr3_rst_n)
     if (!ddr3_rst_n) begin
       bm_re_r                  <= 0;
       bm_re_rr                 <= 0;
       bm_rdata_valid           <= 0;
       bm_rdata                 <= 0;
       bm_rdata_eot             <= 0;
     end else begin
       bm_rdata_eot             <= bm_read_last;
       bm_rdata                 <= ddr2bm_data_fifo_rdata;
       if (bm_re) begin
         bm_re_r                <= bm_re;
         bm_re_rr               <= bm_re_r;
         bm_rdata_valid         <= bm_re_rr;
       end else begin
         bm_rdata_valid         <= 0;
         bm_re_r                <= 0;
         bm_re_rr               <= 0;
       end
     end

   // Read Instruction FIFO
   bm_read_inst_fifo_8x4x4 bm_read_inst_fifo_8x4x4 (
         .Reset                  (!ddr3_rst_n),
         .Clock                  (bm_clk),
         .WrEn                   (bm_read_inst_fifo_we), 
         .Data                   (bm_read_inst_fifo_wdata),
         .RdEn                   (bm_read_inst_fifo_re),
         .Q                      (bm_read_inst_fifo_rdata),
         .Empty                  (bm_read_inst_fifo_empty),
         .Full                   (bm_read_inst_fifo_full),
         .AlmostFull             (bm_read_inst_fifo_afull), 
         .WCNT                   (bm_read_inst_fifo_wcnt)
   );

   // Data FIFO for transferring data to the DDR Interface
   // Stores 2048 Bytes, i.e. big enough for four complete 512 Byte transfers
   generate
     if (BM_WIDTH == 32) begin
       bm2ddr_data_fifo_512x36x72 bm2ddr_data_fifo_512x36x72 (
         .Reset                  (!ddr3_rst_n),
         .RPReset                (!ddr3_rst_n),
         .WrClock                (bm_clk),
         .WrEn                   (bm2ddr_data_fifo_we), 
         .Data                   (bm2ddr_data_fifo_wdata),
         .RdClock                (ddr3_if_clk),
         .RdEn                   (bm2ddr_data_fifo_re),
         .Q                      (bm2ddr_data_fifo_rdata),
         .Empty                  (bm2ddr_data_fifo_empty),
         .WCNT                   (bm2ddr_data_fifo_wcnt_32),
         .Full                   ( ) 
       );
     end else begin
       bm2ddr_data_fifo_256x72x72 bm2ddr_data_fifo_256x72x72 (
         .Reset                  (!ddr3_rst_n),
         .RPReset                (!ddr3_rst_n),
         .WrClock                (bm_clk),
         .WrEn                   (bm2ddr_data_fifo_we), 
         .Data                   (bm2ddr_data_fifo_wdata),
         .RdClock                (ddr3_if_clk),
         .RdEn                   (bm2ddr_data_fifo_re),
         .Q                      (bm2ddr_data_fifo_rdata),
         .Empty                  (bm2ddr_data_fifo_empty),
         .WCNT                   (bm2ddr_data_fifo_wcnt_64),
         .Full                   ( ) 
       );
     end
   endgenerate

   assign bm2ddr_data_fifo_wcnt = (BM_WIDTH == 32) ? bm2ddr_data_fifo_wcnt_32 : {1'b0,bm2ddr_data_fifo_wcnt_64};

   // FIFO to pass instructions to DDR domain from Buffer Manager
   //
   // Address, WE and other flags. The bit mapping is as follows:
   //
   // bm2ddr_inst_fifo_wdata[40:33] = Burst Length
   // bm2ddr_inst_fifo_wdata[32]    = 1=Write, 0=Read
   // bm2ddr_inst_fifo_wdata[31:0]  = Start Address bits 31 to 3 of the relevant wishbone address

   bm2ddr_inst_fifo_41x4x4 bm2ddr_inst_fifo_41x4x4 (
     .Reset                    (!ddr3_rst_n),
     .RPReset                  (!ddr3_rst_n),
     .WrClock                  (bm_clk),
     .WrEn                     (bm2ddr_inst_fifo_we), 
     .Data                     (bm2ddr_inst_fifo_wdata),
     .RdClock                  (ddr3_if_clk),
     .RdEn                     (bm2ddr_inst_fifo_re),
     .Q                        (bm2ddr_inst_fifo_rdata),
     .Empty                    (bm2ddr_inst_fifo_empty),
     .Full                     (bm2ddr_inst_fifo_full),
     .AlmostFull               (bm2ddr_inst_fifo_afull),
     .WCNT                     (bm2ddr_inst_fifo_wcnt),
     .RCNT                     (bm2ddr_inst_fifo_rcnt)
   );

endmodule
