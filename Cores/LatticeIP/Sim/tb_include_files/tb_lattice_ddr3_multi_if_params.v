// Probabilities for each Wishbone Cycle Type
   parameter WB_CLASSIC_PROB               = 0; //10;
   parameter WB_CONST_BURST_PROB           = 0;   //1;
   parameter WB_INCR_BURST_PROB            = 100;   //89;
`ifdef WB_ONLY
   // Buffer Manager Transactor Parameters
   parameter BMT_MEM_HIGH                  = DDR_MEM_HIGH;
   parameter BMT_MEM_LOW                   = DDR_MEM_LOW;
   parameter BMT_RW_BURSTS                 = 0;
   parameter BMT_FORCE_BURST_LEN           = 0; 
   parameter BMT_FORCE_ADDR                = 0;
   parameter BMT_USER_DATA                 = 0;
   parameter BMT_NUM_TESTS                 = 0;
   parameter BMT_MID_TEST_PAUSE_CYCLES     = 0;
   parameter BMT_POST_TEST_PAUSE_CYCLES    = 0;
   parameter BMT_DO_WRITE_TRANSACTIONS     = 1;
   parameter BMT_DO_READ_TRANSACTIONS      = 1;
   parameter BMT_PRINT_STATS               = 0;

   // Wishbone BFM Parameters
   parameter WB_MEM_HIGH                   = DDR_MEM_HIGH;
   parameter WB_MEM_LOW                    = DDR_MEM_LOW;
   parameter WB_TRANSACTIONS_PARAM         = 500;
   parameter WB_SUBTRANSACTIONS_PARAM      = 100;
   parameter WB_MAX_BURST_LEN              = 8; //126;
   parameter WB_MAX_WAIT_STATES            = 1; //4;
   parameter WB_SEED_PARAM                 = 0;
   parameter WB_USER_WRITE_DATA            = 0;
   parameter WB_USER_BUFFER_DATA           = 0;
   parameter WB_USER_BURST_LEN             = 0;
   parameter WB_DO_WRITE_TRANSACTION       = 1;
   parameter WB_DO_READ_TRANSACTION        = 1;
   parameter WB_VERBOSE                    = 3;
   parameter READ_PREFETCH_THRESHOLD       = 28; //124;
   parameter READ_PREFETCH_BST_LENGTH      = 32; //128;

`elsif BM_ONLY
   // Buffer Manager Transactor Parameters
   parameter BMT_MEM_HIGH                  = DDR_MEM_HIGH;
   parameter BMT_MEM_LOW                   = DDR_MEM_LOW;
   parameter BMT_RW_BURSTS                 = 6;
   parameter BMT_FORCE_BURST_LEN           = 0;
   parameter BMT_FORCE_ADDR                = 0;
   parameter BMT_USER_DATA                 = 0;
   parameter BMT_NUM_TESTS                 = 3300;
   parameter BMT_MID_TEST_PAUSE_CYCLES     = 30;
   parameter BMT_POST_TEST_PAUSE_CYCLES    = 30;
   parameter BMT_DO_WRITE_TRANSACTIONS     = 1;
   parameter BMT_DO_READ_TRANSACTIONS      = 1;
   parameter BMT_PRINT_STATS               = 1;

   // Wishbone BFM Parameters
   parameter WB_MEM_HIGH                   = DDR_MEM_HIGH;
   parameter WB_MEM_LOW                    = DDR_MEM_LOW;
   parameter WB_TRANSACTIONS_PARAM         = 0;
   parameter WB_SUBTRANSACTIONS_PARAM      = 0;
   parameter WB_MAX_BURST_LEN              = 0;
   parameter WB_MAX_WAIT_STATES            = 0;
   parameter WB_SEED_PARAM                 = 0;
   parameter WB_USER_WRITE_DATA            = 0;
   parameter WB_USER_BUFFER_DATA           = 0;
   parameter WB_USER_BURST_LEN             = 0;
   parameter WB_DO_WRITE_TRANSACTION       = 1;
   parameter WB_DO_READ_TRANSACTION        = 1;
   parameter WB_VERBOSE                    = 0;
   parameter READ_PREFETCH_THRESHOLD       = 4;
   parameter READ_PREFETCH_BST_LENGTH      = 8;

`elsif WB_AND_BM
   // Buffer Manager Transactor Parameters
   parameter BMT_MEM_HIGH                  = DDR_MEM_HIGH;
   parameter BMT_MEM_LOW                   = DDR_MEM_LOW;
   parameter BMT_RW_BURSTS                 = 6;
   parameter BMT_FORCE_BURST_LEN           = 0; // Set to non-zero value to force a particular burst length
   parameter BMT_FORCE_ADDR                = 0; // Set to non-zero value to force a particular address
   parameter BMT_USER_DATA                 = 0;
   parameter BMT_NUM_TESTS                 = 3300;
   parameter BMT_MID_TEST_PAUSE_CYCLES     = 30;
   parameter BMT_POST_TEST_PAUSE_CYCLES    = 30;
   parameter BMT_DO_WRITE_TRANSACTIONS     = 1;
   parameter BMT_DO_READ_TRANSACTIONS      = 1;
   parameter BMT_PRINT_STATS               = 1;

   // Wishbone BFM Parameters
   parameter WB_MEM_HIGH                   = DDR_MEM_HIGH;
   parameter WB_MEM_LOW                    = DDR_MEM_LOW;
   parameter WB_TRANSACTIONS_PARAM         = 100;
   parameter WB_SUBTRANSACTIONS_PARAM      = 100;
   parameter WB_MAX_BURST_LEN              = 126;
   parameter WB_MAX_WAIT_STATES            = 4;
   parameter WB_SEED_PARAM                 = 0;
   parameter WB_USER_WRITE_DATA            = 0;
   parameter WB_USER_BUFFER_DATA           = 0;
   parameter WB_USER_BURST_LEN             = 0;
   parameter WB_DO_WRITE_TRANSACTION       = 1;
   parameter WB_DO_READ_TRANSACTION        = 1;
   parameter WB_VERBOSE                    = 3;
   parameter READ_PREFETCH_THRESHOLD       = 124;
   parameter READ_PREFETCH_BST_LENGTH      = 128;

`else
   // Buffer Manager Transactor Parameters
   parameter BMT_MEM_HIGH                  = DDR_MEM_HIGH;
   parameter BMT_MEM_LOW                   = DDR_MEM_HIGH/2;
   parameter BMT_RW_BURSTS                 = 4;
   parameter BMT_FORCE_BURST_LEN           = 0; // Set to non-zero value to force a particular burst length
   parameter BMT_FORCE_ADDR                = 0; // Set to non-zero value to force a particular address
   parameter BMT_USER_DATA                 = 0;
   parameter BMT_NUM_TESTS                 = 50;
   parameter BMT_MID_TEST_PAUSE_CYCLES     = 30;
   parameter BMT_POST_TEST_PAUSE_CYCLES    = 30;
   parameter BMT_DO_WRITE_TRANSACTIONS     = 1;
   parameter BMT_DO_READ_TRANSACTIONS      = 1;
   parameter BMT_PRINT_STATS               = 1;

   // Wishbone BFM Parameters
   parameter WB_MEM_HIGH                   = DDR_MEM_HIGH;
   parameter WB_MEM_LOW                    = DDR_MEM_LOW;
   parameter WB_TRANSACTIONS_PARAM         = 5;
   parameter WB_SUBTRANSACTIONS_PARAM      = 10;
   parameter WB_MAX_BURST_LEN              = 40;
   parameter WB_MAX_WAIT_STATES            = 10;
   parameter WB_SEED_PARAM                 = 0;
   parameter WB_USER_WRITE_DATA            = 0;
   parameter WB_USER_BUFFER_DATA           = 0;
   parameter WB_USER_BURST_LEN             = 0;
   parameter WB_DO_WRITE_TRANSACTION       = 1;
   parameter WB_DO_READ_TRANSACTION        = 1;
   parameter WB_VERBOSE                    = 3;
   parameter READ_PREFETCH_THRESHOLD       = 24;
   parameter READ_PREFETCH_BST_LENGTH      = 32;

`endif

