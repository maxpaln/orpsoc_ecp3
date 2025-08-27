   localparam RW_BURSTS                          = BMT_RW_BURSTS;

   `include "tb_bm_burst_len_calcs.v"

   localparam BMT_BURST_LENGTH_MAX               = BURST_LENGTH_MAX;
   localparam BMT_BURST_LENGTH_MIN               = BURST_LENGTH_MIN;

   // Wishbone BFM Signals and Declarations
   vlog_tb_utils vlog_tb_utils0();

   wire [WB_PORTS*32-1:0]                        wb_adr;
   wire [WB_PORTS-1:0] 	                         wb_stb;
   wire [WB_PORTS-1:0] 	                         wb_cyc;
   wire [WB_PORTS*3-1:0]                         wb_cti;
   wire [WB_PORTS*2-1:0]                         wb_bte;
   wire [WB_PORTS-1:0] 	                         wb_we;
   wire [WB_PORTS*4-1:0]                         wb_sel;
   wire [WB_PORTS*32-1:0]                        wb_dat;
   wire [WB_PORTS*32-1:0]                        wb_rdt;
   wire [WB_PORTS-1:0] 	                         wb_ack;
   wire [WB_PORTS-1:0] 	                         wb_err;
   
   wire [WB_PORTS-1:0]                           done_int;

   // DDR3 Memory Signals
   wire   [`ddr3_mem_ctrl_DATA_WIDTH-1:0]        ddr_dq;
   wire   [`ddr3_mem_ctrl_DQS_WIDTH-1:0]         ddr_dqs;
   wire   [`ddr3_mem_ctrl_DQS_WIDTH-1:0]         inv_ddr_dqs;
   wire   [`ddr3_mem_ctrl_DATA_WIDTH/8-1:0]      ddr_dqm;
   wire                                          ddr_rstn;
   wire   [`ddr3_mem_ctrl_CKE_WIDTH-1:0]         ddr_cke;
   wire                                          ddr_ras_n;
   wire                                          ddr_cas_n;
   wire                                          ddr_we_n;
   `ifdef ddr3_mem_ctrl_CS_WIDTH_1
      wire                                       ddr_odt;
   `else
      wire  [`ddr3_mem_ctrl_CS_WIDTH -1 :0]      ddr_odt;
   `endif
   wire   [`ddr3_mem_ctrl_CS_WIDTH-1:0]          ddr_cs_n;
   wire   [`ddr3_mem_ctrl_ROW_WIDTH-1:0]         ddr_ad;
   wire   [`ddr3_mem_ctrl_BANK_WIDTH-1:0]        ddr_ba;
   wire   [`ddr3_mem_ctrl_CLKO_WIDTH-1:0]        ddr_clk;
   wire   [`ddr3_mem_ctrl_CLKO_WIDTH-1:0]        ddr_clkn;
   wire                                          ddr3_clk_good;  
   
   // Buffer Manager Signals
   wire                                          clk_bm;
   wire                                          ack_bm;
   wire                                          req_bm;
   wire                                          wrt_bm;
   wire                                          doutval_bm;
   wire                                          douteot_bm;
   wire [31:0]                                   addr_bm;
   wire [(BM_WIDTH/8*9)-1:0]                     dout_bm;
   wire [BM_WIDTH-1:0]                           di_bm;
   wire                                          dival_bm;
   wire                                          dieot_bm;
   wire                                          bmt_done;
   reg  [31:0]                                   bmt_transaction_addr;
   reg  [$clog2(BMT_BURST_LENGTH_MAX+1):0]       bmt_transaction_burst_len;
   reg                                           bmt_transaction_start;
   wire                                          bmt_transaction_done;

   // Lattice GSR and PUR Simulation signals and instantiations
   wire                                          tmp_rst;
   wire                                          tmp_pur;
   GSR GSR_INST (.GSR(tmp_rst));
   PUR PUR_INST (.PUR(tmp_pur));

   // DDR3 Controller and Buffer Manager Interface Instantiation
   lattice_ecp5_ddr3_if # (
       .BM_WIDTH                 (BM_WIDTH),
       .BM_DEBUG                 (1),
       .READ_PREFETCH_THRESHOLD  (READ_PREFETCH_THRESHOLD),
       .READ_PREFETCH_BST_LENGTH (READ_PREFETCH_BST_LENGTH)
   ) lattice_ecp5_ddr3_if (
     // Wishbone Signals
     // Outputs
     .wb_dat_o                   (wb_rdt),
     .wb_ack_o                   (wb_ack),
     .wb_err_o                   (wb_err),
//     .wb_rty_o                   (),
     
     // Inputs
     .wb_adr_i                   (wb_adr),
     .wb_stb_i                   (wb_stb),
     .wb_cyc_i                   (wb_cyc),
     .wb_cti_i                   (wb_cti),
     .wb_bte_i                   (wb_bte),
     .wb_we_i                    (wb_we),
     .wb_sel_i                   (wb_sel),
     .wb_dat_i                   (wb_dat),
     .wb_clk                     (wb_clk),
     .wb_rst                     (wbm_rst),

     // Buffer Manager Signals
     .bm_clk                     (clk_bm),
     .bm_req                     (req_bm),
     .bm_wrt                     (wrt_bm),
     .bm_wdata_valid             (doutval_bm),
     .bm_wdata_eot               (douteot_bm),
     .bm_addr                    (addr_bm),
     .bm_wdata                   (dout_bm),
     .bm_ack                     (ack_bm),
     .bm_rdata_valid             (dival_bm),
     .bm_rdata_eot               (dieot_bm),
     .bm_rdata                   (di_bm),

     // DDR3 Signals
     .em_ddr_reset_n             (ddr_rstn),
     .em_ddr_data                (ddr_dq),
     .em_ddr_dqs                 (ddr_dqs),
     .em_ddr_clk                 (ddr_clk),
     .em_ddr_cke                 (ddr_cke),
     .em_ddr_ras_n               (ddr_ras_n),
     .em_ddr_cas_n               (ddr_cas_n),
     .em_ddr_we_n                (ddr_we_n),
     .em_ddr_cs_n                (ddr_cs_n),
     .em_ddr_odt                 (ddr_odt),
     .em_ddr_dm                  (ddr_dqm),
     .em_ddr_ba                  (ddr_ba),
     .em_ddr_addr                (ddr_ad),
     .ddr3_clk_in                (ddr3_clk_25),
     .ddr3_rst_n                 (ddr3_rst_n),
     .ddr3_clk_good              (ddr3_clk_good)
   );

   // Buffer Manager Transaction Generator
   buffer_manager_transactor # (
     .BM_WIDTH                   (BM_WIDTH),
     .MEM_HIGH                   (BMT_MEM_HIGH),
     .MEM_LOW                    (BMT_MEM_LOW),
     .RW_BURSTS                  (BMT_RW_BURSTS),
     .FORCE_BURST_LEN            (BMT_FORCE_BURST_LEN),
     .FORCE_ADDR                 (BMT_FORCE_ADDR),
     .USER_DATA                  (BMT_USER_DATA),
     .NUM_TESTS                  (BMT_NUM_TESTS),
     .MID_TEST_PAUSE_CYCLES      (BMT_MID_TEST_PAUSE_CYCLES),
     .POST_TEST_PAUSE_CYCLES     (BMT_POST_TEST_PAUSE_CYCLES),
     .DO_WRITE_TRANSACTIONS      (BMT_DO_WRITE_TRANSACTIONS),
     .DO_READ_TRANSACTIONS       (BMT_DO_READ_TRANSACTIONS),
     .PRINT_STATS                (BMT_PRINT_STATS)
   ) bmt (
     .clk_125                    (bm_clk_125),
     .rst_n                      (ddr3_rst_n),
     .clk_125_to_ddr_if          (clk_bm),
     .transaction_addr           (bmt_transaction_addr),
     .transaction_burst_len      (bmt_transaction_burst_len),
     .transaction_start          (bmt_transaction_start),
     .transaction_done           (bmt_transaction_done),
     .done                       (bmt_done),
     .ack                        (ack_bm),
     .req                        (req_bm),
     .wrt                        (wrt_bm),
     .doutval                    (doutval_bm),
     .douteot                    (douteot_bm),
     .addr                       (addr_bm),
     .dout                       (dout_bm),
     .di                         (di_bm),
     .dival                      (dival_bm),
     .dieot                      (dieot_bm)
   );

   // DDR3 Memory Instantiation
   assign inv_ddr_dqs = ~ddr_dqs;
   assign ddr_clkn    = ~ddr_clk;

   ddr3_dimm_16 U0_ddr3_dimm (
       .rst_n                    (ddr_rstn),
       .ddr_dq                   (ddr_dq),
       .ddr_dqs                  (ddr_dqs),
       .ddr_dqs_n                (inv_ddr_dqs),
       .ddr_dm_tdqs              (ddr_dqm),
       .ddr_ad                   (ddr_ad),
       .ddr_ba                   (ddr_ba),
       .ddr_ras_n                (ddr_ras_n),
       .ddr_cas_n                (ddr_cas_n),
       .ddr_we_n                 (ddr_we_n),
       .ddr_cs_n                 (ddr_cs_n),
       .ddr_clk                  (ddr_clk),
       .ddr_clk_n                (ddr_clkn),
       .ddr_cke                  (ddr_cke),
       .ddr_odt                  (ddr_odt)
   );
   
   // Clocks and Resets
   reg wbm_rst               = 1'b1;
   reg ddr3_rst_n            = 1'b0;
   reg wb_clk                = 0;
   reg ddr3_clk_25           = 0;
   reg bm_clk_125            = 0;

   initial #15000 wbm_rst    <= 1'b0;
   initial #10000 ddr3_rst_n <= 1'b1;

   always
     #6 wb_clk <= ~wb_clk;             // 2*6ns  = 83.33 MHz
   
   always
     #20 ddr3_clk_25 <= ~ddr3_clk_25;  // 2*20ns = 25 MHz Period

   always
     #4 bm_clk_125 <= ~bm_clk_125;     // 2*4ns  = 125 MHz Period

   // Wishbone Reporting Logic
   integer idx;
   time                      start_time[WB_PORTS-1:0];
   time                      ack_delay[WB_PORTS-1:0];
   integer                   num_transactions[WB_PORTS-1:0];
   wire                      bfm_done;
   
   assign bfm_done = &done_int;
   
   always @(bfm_done) begin
     if(bfm_done === 1) begin
       $display("                                                              ");
       $display("##############################################################");
       $display("############# All Wishbone Master tests complete! ############");
       $display("##############################################################");
       $display("                                                              ");
     end
   end

   task print_wb_bfm_stats;
   begin
     $display("##############################################################");
     $display("############# Wishbone Stats: Average Wait Times  ############");
     $display("##############################################################");
     if (WB_SUBTRANSACTIONS_PARAM > 0)
       $display("  Transaction count: %0d", WB_TRANSACTIONS_PARAM * WB_SUBTRANSACTIONS_PARAM);
     else
       $display("  Transaction count: %0d", WB_TRANSACTIONS_PARAM);
     for(idx=0;idx<WB_PORTS;idx=idx+1)
       $display("  Master %0d : %t",idx, ack_delay[idx]/num_transactions[idx]);
     $display("");
   end
   endtask

   always @(bfm_done or bmt_done) begin
     if (bfm_done && bmt_done) begin
       print_wb_bfm_stats;
       bmt.print_stats;
       #1 $finish;
     end
   end

   genvar j;
   generate
   for(j=0;j<WB_PORTS;j=j+1) begin : wait_time
     initial begin
        ack_delay[j] = 0;
        num_transactions[j] = 0;
        while(1) begin
           @(posedge wb_cyc[j]);
           start_time[j] = $time;
           @(posedge wb_ack[j]);
           ack_delay[j] = ack_delay[j] + $time-start_time[j];
           num_transactions[j] = num_transactions[j]+1;
        end
     end
   end
   endgenerate
