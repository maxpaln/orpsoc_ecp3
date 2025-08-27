/* Simulation Model for the buffer manager */
`include "orpsoc-defines.v"
`timescale 1ns/100ps

module buffer_manager_transactor # (
  parameter                                      BM_WIDTH               = 64,
  parameter                                      MEM_HIGH               = 32'hffffffff,
  parameter                                      MEM_LOW                = 0,
  parameter                                      RW_BURSTS              = 4,
  parameter                                      FORCE_BURST_LEN        = 0,
  parameter                                      FORCE_ADDR             = 0,
  parameter                                      USER_DATA              = 0,
  parameter                                      NUM_TESTS              = 1000,
  parameter                                      MID_TEST_PAUSE_CYCLES  = 50,
  parameter                                      POST_TEST_PAUSE_CYCLES = 50,
  parameter                                      DO_WRITE_TRANSACTIONS  = 1,
  parameter                                      DO_READ_TRANSACTIONS   = 1,
  parameter                                      PRINT_STATS            = 1
  ) (
  input  wire                                    clk_125,
  input  wire                                    rst_n,
  input  wire [31:0]                             transaction_addr,
  input  wire [$clog2((RW_BURSTS*4096/BM_WIDTH)+1):0]   transaction_burst_len, // BM_MAX_BURST not defined yet - inserted calculation as workaround
  input  wire                                    transaction_start,
  output reg                                     transaction_done,
  output reg                                     done,
  output wire                                    clk_125_to_ddr_if,

  // Write I/F
  input  wire                                    ack,
  output reg                                     req,
  output reg                                     wrt,
  output reg                                     doutval,
  output reg                                     douteot,
  output reg  [31:0]                             addr,
  output reg  [(BM_WIDTH/8*9)-1:0]               dout,

  // Read I/F
  input wire  [BM_WIDTH-1:0]                     di,
  input wire                                     dival,
  input wire                                     dieot
);

`include "tb_bm_burst_len_calcs.v"

localparam IDLE                    = 4'd0,
           SEND_WRITE_REQ          = 4'd1,
           WAIT_FOR_WRITE_ACK      = 4'd2,
           SEND_WRITE_DATA         = 4'd3,
           PAUSE_BEFORE_READ       = 4'd4,
           SEND_READ_REQ           = 4'd5,
           WAIT_FOR_READ_ACK       = 4'd6,
           RECEIVE_DATA            = 4'd7,
           READ_PAUSE              = 4'd8;

localparam TEST_IDLE               = 3'd0,
           TEST_NEW_PARAMS1        = 3'd1,
           TEST_NEW_PARAMS2        = 3'd2,
           TEST_NEW_PARAMS3        = 3'd3,
           TEST_NEW_PARAMS4        = 3'd4,
           TEST_START              = 3'd5,
           TEST_PAUSE              = 3'd6,
           TEST_FINISHED           = 3'd7;

reg  [31:0]                                 burst_addr_rval; // Random value used to determine the transaction address
reg  [$clog2(BURST_LENGTH_MAX_BYTES+1):0]   burst_addr_offset; // Offset from burst_addr_rval used for 2nd, 3rd and 4th Writes/Reads
reg  [$clog2(BM_MAX_BURST+1):0]             burst_len_rval[0:RW_BURSTS-1]; // Random value used to determine burst length

reg  [31:0]                                 data_rval_lower;
reg  [31:0]                                 data_rval_upper;
reg  [$clog2((BURST_LENGTH_MAX)+1):0]       tot_burst_len;
reg  [$clog2(BM_MAX_BURST+1):0]             tot_burst_len_div;
reg  [$clog2(BM_MAX_BURST+1):0]             tot_burst_len_divrd;
reg  [$clog2(BM_MAX_BURST+1):0]             tot_burst_len_divru;
reg                                         new_data;
reg                                         rx_done;
reg                                         tx_done;
reg  [$clog2(BM_MAX_BURST):0]               rx_data_cnt;
reg  [$clog2(BM_MAX_BURST):0]               tx_data_cnt[0:RW_BURSTS-1];
reg  [$clog2(BURST_LENGTH_MAX):0]           rx_data_cnt_total;
reg  [$clog2(BURST_LENGTH_MAX):0]           tx_data_cnt_total;
reg  [BM_WIDTH-1:0]                         dat_buf[0:BURST_LENGTH_MAX-1];
reg  [BM_WIDTH-1:0]                         user_buf[0:BURST_LENGTH_MAX-1];
reg  [3:0]                                  bm_state;

// Stats Variables
reg  [31:0]                                 stat_file;
reg  [$clog2((BM_MAX_BURST*4)+1):0]         stats_burst_lengths[0:NUM_TESTS-1];
reg  [64:0]                                 wr_1st_req[0:NUM_TESTS-1];
reg  [64:0]                                 wr_1st_dval[0:NUM_TESTS-1];
reg  [64:0]                                 wr_last_eot[0:NUM_TESTS-1];
reg  [64:0]                                 rd_1st_req[0:NUM_TESTS-1];
reg  [64:0]                                 rd_1st_dval[0:NUM_TESTS-1];
reg  [64:0]                                 rd_last_eot[0:NUM_TESTS-1];

reg  [2:0]                                  test_state;
reg  [12:0]                                 post_test_pause_cnt;
reg  [12:0]                                 mid_test_pause_cnt;
reg                                         dieot_asserted;
reg                                         setup_error;

integer                                     wr_cnt;
integer                                     rd_cnt_send;
integer                                     rd_cnt_rec;
integer                                     t_cnt;
integer                                     i;
integer                                     j;
integer                                     k;
integer                                     word;

// Print and Check Test Setup
initial
begin
  setup_error = 0;

  $display("##############################################################");
  $display("############# Buffer Manager Test Configuration  #############");
  $display("##############################################################");
  $display("");
  $display("%m:");
  $display("  Memory High Address    : %h", MEM_HIGH);
  $display("  Memory Low Address     : %h", MEM_LOW);
  $display("  Bit Width              : %0d", BM_WIDTH);
  $display("  Min Bytes Per Burst    : %0d", BM_BYTES_PER_BURST);
  $display("  Max Bytes Per Burst    : %0d", BM_MAX_BURST*BM_BYTES_PER_BURST);
  $display("  Number Of Tests        : %0d", NUM_TESTS);
  $display("  Bursts Per Test        : %0d", RW_BURSTS);
  $display("  Mid-Test Pause Cycles  : %0d", MID_TEST_PAUSE_CYCLES);
  $display("  Post-Test Pause Cycles : %0d", POST_TEST_PAUSE_CYCLES);
  if (FORCE_BURST_LEN > 0)
    $display("  Selected Burst Length  : %0d",FORCE_BURST_LEN);
  else
    $display("  Selected Burst Length  : Random");
  if (FORCE_ADDR > 0)
    $display("  Selected Address       : %0d",FORCE_ADDR);
  else
    $display("  Selected Address       : Random");
    $write("  Test Data              : ");
  if (USER_DATA == 0) $display("Random"); else $display("User Defined");
  $display("");

  if (POST_TEST_PAUSE_CYCLES > 8192) begin
    $display("%t BMT: ERROR: Top Level Parameter POST_TEST_PAUSE_CYCLES exceeds maximum (8192).",$time);
    setup_error = 1;
  end

  if (POST_TEST_PAUSE_CYCLES < 0) begin
    $display("%t BMT: ERROR: Top Level Parameter POST_TEST_PAUSE_CYCLES must be 0 or greater.",$time);
    setup_error = 1;
  end

  if (MID_TEST_PAUSE_CYCLES > 8192) begin
    $display("%t BMT: ERROR: Top Level Parameter MID_TEST_PAUSE_CYCLES exceeds maximum (8192)",$time);
    setup_error = 1;
  end

  if (POST_TEST_PAUSE_CYCLES < 0) begin
    $display("%t BMT: ERROR: Top Level Parameter MID_TEST_PAUSE_CYCLES must be 0 or greater.",$time);
    setup_error = 1;
  end

  if (BM_WIDTH != 32 && BM_WIDTH != 64) begin
    $display("%t BMT: ERROR: Top Level Parameter BM_WIDTH must be 32 or 64.",$time);
    setup_error = 1;
  end

  if (~setup_error) begin
    $display("############# Starting Buffer Manager Tests...   #############");
    $display("");
  end else begin
    $finish(1);
  end
end

// Generate Test Parameters
always@(posedge clk_125 or negedge rst_n)
  if (!rst_n) begin
    test_state                         <= TEST_IDLE;
    t_cnt                              <= 0;
    burst_addr_rval                    <= 0;
    new_data                           <= 0;
    tot_burst_len                      <= 0;
    tot_burst_len_div                  <= 0;
    tot_burst_len_divrd                <= 0;
    tot_burst_len_divru                <= 0;
    post_test_pause_cnt                <= 0;
    transaction_done                   <= 0;
    done                               <= 0;
    for (j=0; j <= RW_BURSTS-1 ; j = j + 1)
      burst_len_rval[j]                <= 0;
  end else begin
    case (test_state)
      TEST_IDLE : begin
        burst_addr_rval                <= 0;
        new_data                       <= 0;
        post_test_pause_cnt            <= 0;
        tot_burst_len                  <= 0;
        tot_burst_len_div              <= 0;
        tot_burst_len_divrd            <= 0;
        tot_burst_len_divru            <= 0;
        transaction_done               <= 0;
        done                           <= 0;
        for (j=0; j <= RW_BURSTS-1 ; j = j + 1)
          burst_len_rval[j]            <= 0;

        if (t_cnt == NUM_TESTS) begin
          $display("                                                              ");
          $display("##############################################################");
          $display("############# All Buffer Manager tests complete! #############");
          $display("##############################################################");
          $display("                                                              ");
          if (PRINT_STATS) 
            print_stats;
          test_state                   <= TEST_FINISHED;
        end else if ((USER_DATA == 0) || transaction_start) begin
          $display("%t BMT: ======= Buffer Manager Transaction %0d =======",$time, t_cnt);
          test_state                   <= TEST_NEW_PARAMS1;
        end else begin
          test_state                   <= TEST_IDLE;
        end
      end
      TEST_NEW_PARAMS1 : begin
        if (MEM_LOW >= MEM_HIGH) begin
          $display("%t BMT: ERROR: MEM_LOW (%h) must be lower than MEM_HIGH (%h)", $time, MEM_LOW, MEM_HIGH);
          $finish(1);
        end

        if ((MEM_LOW + BURST_LENGTH_MIN*BM_BYTES_PER_BURST) > MEM_HIGH) begin
          $display("%t BMT: ERROR: Based on minimum burst length (%0d), MEM_LOW (%h) and MEM_HIGH (%h) must have a separation of at least 0x%0h.", $time, BURST_LENGTH_MIN, MEM_LOW, MEM_HIGH, BURST_LENGTH_MIN*BM_BYTES_PER_BURST);
          $finish(1);
        end

        if ((DO_WRITE_TRANSACTIONS == 0) && (DO_READ_TRANSACTIONS == 0)) begin
          $display("%t BMT: ERROR: At least one of DO_WRITE_TRANSACTIONS or DO_READ_TRANSACTIONS must be enabled.", $time);
          $finish(1);
        end
        
        if (USER_DATA != 0) begin // Checks based on current values of transaction_* ports
          if ((FORCE_ADDR > 0) || (FORCE_BURST_LEN > 0)) begin
            $display("%t BMT: ERROR: FORCE_ADDR (%h) and FORCE_BURST_LEN (%0d) are not supported when USER_DATA (%0d) > 0", $time, FORCE_ADDR, FORCE_BURST_LEN, USER_DATA);
            $finish(1);
          end

          if ((transaction_addr < MEM_LOW) || (transaction_addr > MEM_HIGH) ) begin
            $display("%t BMT: ERROR: Selected address value via port 'transaction_addr' outside MEM_LOW(%h) to MEM_HIGH(%h) range: %h", $time, MEM_LOW, MEM_HIGH, transaction_addr);
            $finish(1);
          end

          if ((transaction_burst_len < BURST_LENGTH_MIN) || (transaction_burst_len > BURST_LENGTH_MAX) ) begin
            $display("%t BMT: ERROR: Based on number of bursts (RW_BURSTS = %0d), selected burst length value via port 'transaction_burst_len' outside BURST_LENGTH_MIN(%0d) to BURST_LENGTH_MAX(%0d) range: %0d", $time, RW_BURSTS, BURST_LENGTH_MIN, BURST_LENGTH_MAX, transaction_burst_len);
            $finish(1);
          end

          if ((transaction_addr + transaction_burst_len*BM_BYTES_PER_BURST) > MEM_HIGH) begin
            $display("%t BMT: ERROR: Maximum address value based on selected address via port 'transaction_addr' (%h) and selected burst length via port 'transaction_burst_len' (%0d) exceeeds MEM_HIGH(%h): %h", $time, transaction_addr, transaction_burst_len, MEM_HIGH, transaction_addr + transaction_burst_len*BM_BYTES_PER_BURST);
            $finish(1);
          end
          burst_addr_rval              <= transaction_addr;
          tot_burst_len                <= transaction_burst_len;
        end else begin
          if ( (FORCE_ADDR > 0) && (FORCE_ADDR < MEM_LOW) || (FORCE_ADDR > MEM_HIGH) ) begin
            $display("%t BMT: ERROR: Selected address value via FORCE_ADDR outside MEM_LOW (%h) to MEM_HIGH (%h) range: %h", $time, MEM_LOW, MEM_HIGH, FORCE_ADDR);
            $finish(1);
          end

          if ( (FORCE_BURST_LEN > 0) && (FORCE_BURST_LEN < BURST_LENGTH_MIN) || (FORCE_BURST_LEN > BURST_LENGTH_MAX) ) begin
            $display("%t BMT: ERROR: Based on number of bursts (RW_BURSTS = %0d), selected burst length value via FORCE_BURST_LEN outside BURST_LENGTH_MIN (%0d) to BURST_LENGTH_MAX (%0d) range: %0d", $time, RW_BURSTS, BURST_LENGTH_MIN, BURST_LENGTH_MAX, FORCE_BURST_LEN);
            $finish(1);
          end

          if ( (FORCE_ADDR > 0) && (FORCE_BURST_LEN > 0) && ((FORCE_ADDR + FORCE_BURST_LEN*BM_BYTES_PER_BURST) > MEM_HIGH)) begin
            $display("%t BMT: ERROR: Maximum address value based on selected address via FORCE_ADDR (%h) and selected burst length via FORCE_BURST_LEN (%0d) exceeeds MEM_HIGH(%h): %h", $time, FORCE_ADDR, FORCE_BURST_LEN, MEM_HIGH, FORCE_ADDR + FORCE_BURST_LEN*BM_BYTES_PER_BURST);
            $finish(1);
          end

          burst_addr_rval              <= (FORCE_ADDR)      ? FORCE_ADDR      : (MEM_LOW + ({$random} % (MEM_HIGH-MEM_LOW))) & 32'hfffffff0;
          tot_burst_len                <= (FORCE_BURST_LEN) ? FORCE_BURST_LEN : ({$random} % {(BURST_LENGTH_MAX)-BURST_LENGTH_MIN})+BURST_LENGTH_MIN;
        end

        test_state                     <= TEST_NEW_PARAMS2;
      end
      TEST_NEW_PARAMS2 : begin
        if ((burst_addr_rval + tot_burst_len*BM_BYTES_PER_BURST) > MEM_HIGH) begin
          $display("%t BMT: Total Burst Length exceeds maximum memory address (0x%h): 0x%h", $time, MEM_HIGH, (burst_addr_rval + tot_burst_len*BM_BYTES_PER_BURST));
          test_state                   <= TEST_NEW_PARAMS1;
        end else if (tot_burst_len % BM_MIN_ALIGNED_BURST) begin
          $display("%t BMT: Burst Length not aligned to integer multiple of minimum burst length (%0d): %0d", $time, BM_MIN_ALIGNED_BURST, tot_burst_len);
          test_state                   <= TEST_NEW_PARAMS1;
        end else begin
          tot_burst_len_div            <= tot_burst_len/RW_BURSTS;
          test_state                   <= TEST_NEW_PARAMS3;
        end
      end
      TEST_NEW_PARAMS3 : begin 
        // round off to nearest BM_MIN_ALIGNED_BURST
        if (BM_WIDTH == 32) begin
          // For 32-bit mode this is 4
          tot_burst_len_divru          <= {tot_burst_len_div[6:2]+1,2'b00};
          tot_burst_len_divrd          <= {tot_burst_len_div[6:2],2'b00};
        end else begin
          // For 64-bit mode this is 2
          tot_burst_len_divru          <= {tot_burst_len_div[6:1]+1,1'b0};
          tot_burst_len_divrd          <= {tot_burst_len_div[6:1],1'b0};
        end
        test_state                     <= TEST_NEW_PARAMS4;
      end
      TEST_NEW_PARAMS4 : begin
        if (!(tot_burst_len%(RW_BURSTS*BM_MIN_ALIGNED_BURST))) begin
          for (j=0; j <= RW_BURSTS-1 ; j = j + 1)
            burst_len_rval[j]          <= tot_burst_len_div;
        end else if ((RW_BURSTS-1)*tot_burst_len_divru < tot_burst_len) begin
          for (j=0; j <= RW_BURSTS-2 ; j = j + 1)
            burst_len_rval[j]          <= tot_burst_len_divru;
          burst_len_rval[RW_BURSTS-1]  <= tot_burst_len - (RW_BURSTS-1)*(tot_burst_len_divru);
        end else begin
          for (j=0; j <= RW_BURSTS-2 ; j = j + 1)
            burst_len_rval[j]          <= tot_burst_len_divrd;
          burst_len_rval[RW_BURSTS-1]  <= tot_burst_len - (RW_BURSTS-1)*(tot_burst_len_divrd);
        end
        new_data                       <= 1;
        test_state                     <= TEST_START;
      end
      TEST_START : begin
        new_data                       <= 0;
        if (DO_READ_TRANSACTIONS && rx_done) begin
          test_state                   <= TEST_PAUSE;
        end else if (!DO_READ_TRANSACTIONS && DO_WRITE_TRANSACTIONS && tx_done) begin
          test_state                   <= TEST_PAUSE;
        end else begin
          test_state                   <= TEST_START;
        end
      end
      TEST_PAUSE : begin
        new_data                       <= 0;
        if (post_test_pause_cnt == POST_TEST_PAUSE_CYCLES) begin
          t_cnt                        <= t_cnt + 1;
          post_test_pause_cnt          <= 0;
          transaction_done             <= 1;
          test_state                   <= TEST_IDLE;
        end else begin
          post_test_pause_cnt          <= post_test_pause_cnt + 1;
          transaction_done             <= 0;
          test_state                   <= TEST_PAUSE;
        end
      end
      TEST_FINISHED : begin
        done                           <= 1;
        test_state                     <= TEST_FINISHED;
      end
    endcase 
  end

assign clk_125_to_ddr_if = clk_125;

// Run tests...
always @(posedge clk_125 or negedge rst_n)
  if (!rst_n) begin
    req                               <= 0;
    bm_state                          <= 0;
    addr                              <= 0;
    wrt                               <= 0;
    tx_data_cnt_total                 <= 0;
    douteot                           <= 0;
    doutval                           <= 0;
    dout                              <= 0;
    wr_cnt                            <= 0;
    rd_cnt_send                       <= 0;
    burst_addr_offset                 <= 0;
    mid_test_pause_cnt                <= 0;
    tx_done                           <= 0;
    for (i=0; i < BURST_LENGTH_MAX; i = i + 1)
      dat_buf[i]                      <= 0;
    for (k=0; k <= RW_BURSTS-1 ; k = k + 1)
      tx_data_cnt[k]                  <= 0;
  end else begin
    case (bm_state)
      IDLE: begin
        req                           <= 0;
        bm_state                      <= 0;
        addr                          <= 0;
        wrt                           <= 0;
        tx_data_cnt_total             <= 0;
        douteot                       <= 0;
        doutval                       <= 0;
        dout                          <= 0;
        wr_cnt                        <= 0;
        rd_cnt_send                   <= 0;
        burst_addr_offset             <= 0;
        mid_test_pause_cnt            <= 0;
        tx_done                       <= 0;
        for (i=0; i < BURST_LENGTH_MAX; i = i + 1) begin
          if (USER_DATA == 0) begin
            if (BM_WIDTH == 32) begin
              dat_buf[i]              <= ({$random} % 32'hFFFFFFFF); 
            end else begin
              dat_buf[i]              <= {({$random} % 32'hFFFFFFFF),({$random} % 32'hFFFFFFFF)}; 
            end
          end else begin
            dat_buf[i]                <= user_buf[i]; 
          end
        end
        for (k=0; k <= RW_BURSTS-1 ; k = k + 1)
          tx_data_cnt[k]              <= 0;

        if (new_data) begin
          if (DO_WRITE_TRANSACTIONS) begin
            bm_state                  <= SEND_WRITE_REQ;
          end else begin
            bm_state                  <= SEND_READ_REQ;
          end
        end else begin
          bm_state                    <= IDLE;
        end
      end
      SEND_WRITE_REQ : begin
        req                           <= 1;
        wrt                           <= 1;
        addr                          <= burst_addr_rval + burst_addr_offset;
        doutval                       <= 0;
        douteot                       <= 0;
        dout                          <= burst_len_rval[wr_cnt];
        tx_data_cnt[wr_cnt]           <= 0;
        bm_state                      <= WAIT_FOR_WRITE_ACK;
        $display("%t BMT: Write REQ %0d.%0d Sent",$time, t_cnt, wr_cnt);
        $display("%t              Test Params:", $time);
        $display("%t              ===========:", $time);
        $display("%t                     Addr: %h", $time, burst_addr_rval + burst_addr_offset);
        $display("%t            Addr Base Val: %h", $time, burst_addr_rval);
        $display("%t                   Offset: %0d", $time, burst_addr_offset);
        $display("%t             Burst Length: %0d", $time, burst_len_rval[wr_cnt]);
        $display("%t Total Transaction Length: %0d", $time, tot_burst_len);

        if (wr_cnt == 0) begin
          stats_burst_lengths[t_cnt]  <= tot_burst_len;
          wr_1st_req[t_cnt]           <= $time;
        end
      end
      WAIT_FOR_WRITE_ACK : begin
        if (ack) begin
          req                         <= 0;
          bm_state                    <= SEND_WRITE_DATA;
          $display("%t BMT: Write ACK Received",$time);
        end else begin
          bm_state                    <= WAIT_FOR_WRITE_ACK;
        end
      end
      SEND_WRITE_DATA : begin
        if (BM_WIDTH == 32) begin
          dout                        <= {1'b1,dat_buf[tx_data_cnt_total][31:24],
                                          1'b1,dat_buf[tx_data_cnt_total][23:16],
                                          1'b1,dat_buf[tx_data_cnt_total][15:8],
                                          1'b1,dat_buf[tx_data_cnt_total][7:0]};
        end else begin
          dout                        <= {1'b1,dat_buf[tx_data_cnt_total][63:56],
                                          1'b1,dat_buf[tx_data_cnt_total][55:48],
                                          1'b1,dat_buf[tx_data_cnt_total][47:40],
                                          1'b1,dat_buf[tx_data_cnt_total][39:32],
                                          1'b1,dat_buf[tx_data_cnt_total][31:24],
                                          1'b1,dat_buf[tx_data_cnt_total][23:16],
                                          1'b1,dat_buf[tx_data_cnt_total][15:8],
                                          1'b1,dat_buf[tx_data_cnt_total][7:0]};
        end
        doutval                       <= 1;
        tx_data_cnt_total             <= tx_data_cnt_total + 1;

        if (tx_data_cnt[wr_cnt] < burst_len_rval[wr_cnt]-1) begin
          douteot                     <= 0;
          tx_data_cnt[wr_cnt]         <= tx_data_cnt[wr_cnt] + 1;
          bm_state                    <= SEND_WRITE_DATA;
        end else begin
          // The last data of this transaction
          douteot                     <= 1;
          if (wr_cnt == RW_BURSTS-1) begin
            burst_addr_offset         <= 0;
            bm_state                  <= PAUSE_BEFORE_READ;
            wr_last_eot[t_cnt]       <= $time;
          end else begin
            burst_addr_offset         <= burst_addr_offset + BM_BYTES_PER_BURST*(burst_len_rval[wr_cnt]);
            wr_cnt                    <= wr_cnt + 1;
            bm_state                  <= SEND_WRITE_REQ;
          end
        end

        if ((wr_cnt == 0) && tx_data_cnt[wr_cnt] == 0)
          wr_1st_dval[t_cnt]          <= $time;
        $display("%t BMT: Data %d (Total: %d) Written: %h",$time, tx_data_cnt[wr_cnt], tx_data_cnt_total, dat_buf[tx_data_cnt_total]);
      end
      PAUSE_BEFORE_READ : begin
        douteot                       <= 0;
        doutval                       <= 0;
        dout                          <= 0;
        req                           <= 0;
        mid_test_pause_cnt            <= mid_test_pause_cnt + 1;
        if (mid_test_pause_cnt == MID_TEST_PAUSE_CYCLES) begin
          tx_done                     <= 1;
          if (DO_READ_TRANSACTIONS) begin
            bm_state                  <= SEND_READ_REQ;
          end else begin
            bm_state                  <= IDLE;
          end
        end else begin
          tx_done                     <= 0;
          bm_state                    <= PAUSE_BEFORE_READ;
        end
      end
      SEND_READ_REQ : begin
        tx_done                       <= 0;
        req                           <= 1;
        wrt                           <= 0;
        addr                          <= burst_addr_rval + burst_addr_offset;
        dout                          <= burst_len_rval[rd_cnt_send];
        bm_state                      <= WAIT_FOR_READ_ACK;
        $display("%t BMT: Read REQ %0d.%0d Sent",$time, t_cnt, rd_cnt_send);
        $display("         Addr: %h",burst_addr_rval + burst_addr_offset);
        $display("Addr Base Val: %h",burst_addr_rval);
        $display("       Offset: %0d",burst_addr_offset);
        $display(" Burst Length: %0d",burst_len_rval[rd_cnt_send]);
        
        if (rd_cnt_send == 0)
          rd_1st_req[t_cnt]           <= $time;
      end
      WAIT_FOR_READ_ACK : begin
        if (ack) begin
          req                         <= 0;
          if (rd_cnt_send == RW_BURSTS-1) begin
            burst_addr_offset         <= 0;
            bm_state                  <= READ_PAUSE;
          end else begin
            burst_addr_offset         <= burst_addr_offset + BM_BYTES_PER_BURST*(burst_len_rval[rd_cnt_send]);
            rd_cnt_send               <= rd_cnt_send + 1;
            bm_state                  <= SEND_READ_REQ;
          end
          $display("%t BMT: Read ACK Received",$time);
        end else begin
          bm_state                    <= WAIT_FOR_READ_ACK;
        end
      end
      READ_PAUSE : begin
        if (DO_WRITE_TRANSACTIONS && DO_READ_TRANSACTIONS && (wr_cnt != rd_cnt_send)) begin
          $display("%t BMT: FAIL: Mismatch in number of Write and Read Transactions: Write: %d - Read: %d",$time, wr_cnt, rd_cnt_send);
          $finish(1);
        end

        if (rx_done) begin
          bm_state                    <= IDLE;
        end else begin
          bm_state                    <= READ_PAUSE;
        end
      end
    endcase
  end


always @(posedge clk_125 or negedge rst_n)
  if (!rst_n) begin
    rx_data_cnt                   <= 0;
    rx_data_cnt_total             <= 0;
    rd_cnt_rec                    <= 0;
    dieot_asserted                <= 0;
    rx_done                       <= 0;
  end else begin
    if (dival) begin
      if (di == dat_buf[rx_data_cnt_total]) begin
        $display("%t BMT: %d Matches Write Data: %h",$time,rx_data_cnt_total, dat_buf[rx_data_cnt_total]);
      end else begin
        $display("%t BMT: FAIL: Read/Write Data Mismatch %d: Write: %h - Read: %h",$time,rx_data_cnt_total, dat_buf[rx_data_cnt_total],di);
        $finish(1);
      end

      if (dieot) begin
        dieot_asserted            <= 1;
        if (dieot_asserted) begin
          $display("%t BMT: FAIL: End of Read Transfer signal (bm_rdata_eot) asserted for multiple clock cycles", $time);
          $finish(1);
        end

        if (rd_cnt_rec == rd_cnt_send) begin
          // This is the last data of the transaction
          rx_data_cnt             <= 0;
          rx_data_cnt_total       <= 0;
          rd_cnt_rec              <= 0;

          if (DO_WRITE_TRANSACTIONS && DO_READ_TRANSACTIONS && (rx_data_cnt_total+1 != tx_data_cnt_total)) begin
            $display("%t BMT: FAIL: Total Read/Write Data Count Mismatch: Write: %d - Read: %d",$time, tx_data_cnt_total, rx_data_cnt_total+1);
            $finish(1);
          end else begin
            rd_last_eot[t_cnt]    <= $time;
            rx_done               <= 1;
            $display("\n%t BMT: XXXXXX Success: Test %0d Passed XXXXXXX\n",$time, t_cnt);
          end
        end else begin
          // Last data of the current burst
          rx_data_cnt             <= 0;
          rx_data_cnt_total       <= rx_data_cnt_total + 1;
          rd_cnt_rec              <= rd_cnt_rec + 1;
          rx_done                 <= 0;

          if (DO_WRITE_TRANSACTIONS && DO_READ_TRANSACTIONS && (rx_data_cnt != tx_data_cnt[rd_cnt_rec])) begin
            $display("%t BMT: FAIL: Read/Write Data Count Mismatch on transaction %0d: Write: %d - Read: %d", $time, rd_cnt_rec, tx_data_cnt[rd_cnt_rec],rx_data_cnt);
            $finish(1);
          end
        end
      end else begin
        rx_data_cnt               <= rx_data_cnt + 1;
        rx_data_cnt_total         <= rx_data_cnt_total + 1;
        dieot_asserted            <= 0;
        rx_done                   <= 0;

        if ((rd_cnt_rec == 0) && (rx_data_cnt == 0))
          rd_1st_dval[t_cnt]      <= $time;

        if (dieot_asserted) begin
          $display("%t BMT: FAIL: End of Read Transfer signal (bm_rdata_eot) desserted while Read Data Valid (bm_rdata_valid) remains asserted", $time);
          $finish(1);
        end
      end
    end else begin
      rx_done                     <= 0;
      dieot_asserted              <= 0;

      if (dieot) begin
        $display("%t BMT: FAIL: End of Read Transfer signal (bm_rdata_eot) asserted while Read Data Valid (bm_rdata_valid) deasserted.", $time);
        $finish(1);
      end
    end
  end

initial
begin
  stat_file = $fopen("bm_stats.csv");
  if (!stat_file) begin
    $display("%t BMT: FAIL: Unable to open statistics file: bm_stats.csv", $time);
    $finish(1);
  end else begin
    $fdisplay(stat_file,"Burst Length is in bytes. All times in ns");
    $fdisplay(stat_file,"Burst Length,Write(1st REQ to 1st DVAL),Write(1st REQ to EOT),Read(1st REQ to 1st DVAL),Read(1st REQ to EOT),READ(DVAL to EOT)");
  end
end

task print_stats;
  //input [31:0]                     stat_file;
  integer                          stat_cnt;

  integer                          avg_wr_req_to_1st_dval  =0;
  integer                          avg_wr_req_to_last_eot  =0;
  integer                          avg_rd_req_to_1st_dval  =0;
  integer                          avg_rd_req_to_last_eot  =0;
  integer                          avg_rd_dval_to_last_eot =0;

  begin
    // Skip first test since this is skewed by the reset sequence of the DDR3 IP
    for (stat_cnt = 1; stat_cnt <= NUM_TESTS-1; stat_cnt = stat_cnt + 1)
    begin
      $fdisplay(stat_file,"%0d,%0.1d,%0.1d,%0.1d,%0.1d,%0.d", BM_BYTES_PER_BURST*stats_burst_lengths[stat_cnt], wr_1st_dval[stat_cnt]-wr_1st_req[stat_cnt], wr_last_eot[stat_cnt]-wr_1st_req[stat_cnt], rd_1st_dval[stat_cnt]-rd_1st_req[stat_cnt], rd_last_eot[stat_cnt]-rd_1st_req[stat_cnt],  rd_last_eot[stat_cnt]-rd_1st_dval[stat_cnt]);

      avg_wr_req_to_1st_dval  = avg_wr_req_to_1st_dval  + wr_1st_dval[stat_cnt]-wr_1st_req[stat_cnt];
      avg_wr_req_to_last_eot  = avg_wr_req_to_last_eot  + wr_last_eot[stat_cnt]-wr_1st_req[stat_cnt];
      avg_rd_req_to_1st_dval  = avg_rd_req_to_1st_dval  + rd_1st_dval[stat_cnt]-rd_1st_req[stat_cnt];
      avg_rd_req_to_last_eot  = avg_rd_req_to_last_eot  + rd_last_eot[stat_cnt]-rd_1st_req[stat_cnt];
      avg_rd_dval_to_last_eot = avg_rd_dval_to_last_eot + rd_last_eot[stat_cnt]-rd_1st_dval[stat_cnt];
    end
    $fclose(stat_file);

    $display("##############################################################");
    $display("############# Buffer Manager Stats                ############");
    $display("##############################################################");
    $display("  Average time(1st Write REQ to 1st DVAL) : %6.1f ns", avg_wr_req_to_1st_dval/(NUM_TESTS-1));
    $display("  Average time(1st Write REQ to last EOT) : %6.1f ns", avg_wr_req_to_last_eot/(NUM_TESTS-1));
    $display("  Average time(1st Read REQ to 1st DVAL)  : %6.1f ns", avg_rd_req_to_1st_dval/(NUM_TESTS-1));
    $display("  Average time(1st Read REQ to last EOT)  : %6.1f ns", avg_rd_req_to_last_eot/(NUM_TESTS-1));
    $display("  Average time(1st Read DVAL to last EOT) : %6.1f ns", avg_rd_dval_to_last_eot/(NUM_TESTS-1));
    $display("");
  end
endtask
endmodule
