// The maximum burst is defined by the largest amount of data that can be
// Read/Written into the DDR3 memory in a single command. In BL8 mode, a DDR3
// command burst length can be up to 64. Each transfer is a function of the bit-width
// of the DDR3 memory module. In this case, the DDR3 memory module is 16-bit, which
// results in a 64-bit interface to the DDR3 IP.
//
// So the maximum amount of data that can be transferred in single command is:
//  = <burst_length> * <bit_width>
//  = 64 * 64
//  = 4096 bits
//
// Divide this value by the bit width of the BM interface to get the maximum
// buffer manager burst length for a single transaction:
//  = 4096 / BM_WIDTH
//  = 128 for 32-bit width, 64 for 64-bit width
localparam BM_MAX_BURST            = 4096 / BM_WIDTH; 

// The DDR3 BL8 byte ordering requires bursts to be aligned to address
// 0x???????0. For n consecutive bursts, the first n-1 bursts must contain
// mod(16) bytes to ensure contiguous addresses are read/written.
localparam BM_BYTES_PER_BURST      = BM_WIDTH/8;
localparam BM_MIN_ALIGNED_BURST    = 16/BM_BYTES_PER_BURST;

// Calculate Min and Max bursts lengths
localparam BURST_LENGTH_MIN        = BM_MIN_ALIGNED_BURST*(RW_BURSTS-1) + 1;
localparam BURST_LENGTH_MIN_BYTES  = BURST_LENGTH_MIN*BM_BYTES_PER_BURST;
localparam BURST_LENGTH_MAX        = RW_BURSTS*BM_MAX_BURST;
localparam BURST_LENGTH_MAX_BYTES  = RW_BURSTS*BM_MAX_BURST*BM_BYTES_PER_BURST;
