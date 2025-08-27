   generate
   if (TEST_TYPE == 0) begin
     // Buffer Manager Transactor Parameters
     parameter BMT_MEM_HIGH                  = DDR_MEM_HIGH;
     parameter BMT_MEM_LOW                   = DDR_MEM_LOW;
     parameter BMT_RW_BURSTS                 = 4;
     parameter BMT_FORCE_BURST_LEN           = 0; // Set to non-zero value to force a particular burst length
     parameter BMT_FORCE_ADDR                = 0; // Set to non-zero value to force a particular address
     parameter BMT_USER_DATA                 = 1;
     parameter BMT_NUM_TESTS                 = TRANSACTIONS;
     parameter BMT_MID_TEST_PAUSE_CYCLES     = 30;
     parameter BMT_POST_TEST_PAUSE_CYCLES    = 30;
     parameter BMT_DO_WRITE_TRANSACTIONS     = 0;
     parameter BMT_DO_READ_TRANSACTIONS      = 1;
     parameter BMT_PRINT_STATS               = 1;

     // Wishbone BFM Parameters
     parameter WB_TRANSACTIONS_PARAM         = 100;
     parameter WB_SUBTRANSACTIONS_PARAM      = 0;
     parameter WB_MAX_BURST_LEN              = 512;
     parameter WB_MAX_WAIT_STATES            = 4;
     parameter WB_VERBOSE                    = VERBOSE;
     parameter READ_PREFETCH_THRESHOLD       = 124;
     parameter READ_PREFETCH_BST_LENGTH      = 128;

   end else if (TEST_TYPE == 1) begin
     // Buffer Manager Transactor Parameters
     parameter BMT_MEM_HIGH                  = DDR_MEM_HIGH;
     parameter BMT_MEM_LOW                   = DDR_MEM_LOW;
     parameter BMT_RW_BURSTS                 = 4;
     parameter BMT_FORCE_BURST_LEN           = 0; // Set to non-zero value to force a particular burst length
     parameter BMT_FORCE_ADDR                = 0; // Set to non-zero value to force a particular address
     parameter BMT_USER_DATA                 = 1;
     parameter BMT_NUM_TESTS                 = TRANSACTIONS;
     parameter BMT_MID_TEST_PAUSE_CYCLES     = 30;
     parameter BMT_POST_TEST_PAUSE_CYCLES    = 30;
     parameter BMT_DO_WRITE_TRANSACTIONS     = 1;
     parameter BMT_DO_READ_TRANSACTIONS      = 0;
     parameter BMT_PRINT_STATS               = 1;

     // Wishbone BFM Parameters
     parameter WB_TRANSACTIONS_PARAM         = 100;
     parameter WB_SUBTRANSACTIONS_PARAM      = 0;
     parameter WB_MAX_BURST_LEN              = 512;
     parameter WB_MAX_WAIT_STATES            = 4;
     parameter WB_VERBOSE                    = VERBOSE;
     parameter READ_PREFETCH_THRESHOLD       = 124;
     parameter READ_PREFETCH_BST_LENGTH      = 128;

   end else begin
     // Buffer Manager Transactor Parameters
     parameter BMT_MEM_HIGH                  = DDR_MEM_HIGH;
     parameter BMT_MEM_LOW                   = DDR_MEM_LOW;
     parameter BMT_RW_BURSTS                 = 4;
     parameter BMT_FORCE_BURST_LEN           = 0; // Set to non-zero value to force a particular burst length
     parameter BMT_FORCE_ADDR                = 0; // Set to non-zero value to force a particular address
     parameter BMT_USER_DATA                 = 1;
     parameter BMT_NUM_TESTS                 = TRANSACTIONS;
     parameter BMT_MID_TEST_PAUSE_CYCLES     = 30;
     parameter BMT_POST_TEST_PAUSE_CYCLES    = 30;
     parameter BMT_DO_WRITE_TRANSACTIONS     = 0;
     parameter BMT_DO_READ_TRANSACTIONS      = 1;
     parameter BMT_PRINT_STATS               = 1;

     // Wishbone BFM Parameters
     parameter WB_TRANSACTIONS_PARAM         = 100;
     parameter WB_SUBTRANSACTIONS_PARAM      = 0;
     parameter WB_MAX_BURST_LEN              = 512;
     parameter WB_MAX_WAIT_STATES            = 4;
     parameter WB_VERBOSE                    = VERBOSE;
     parameter READ_PREFETCH_THRESHOLD       = 124;
     parameter READ_PREFETCH_BST_LENGTH      = 128;
   end
   endgenerate
