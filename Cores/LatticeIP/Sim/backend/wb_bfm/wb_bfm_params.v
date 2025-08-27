localparam CLASSIC_CYCLE     = 3'b000;
localparam CONST_BURST_CYCLE = 3'b001;
localparam INCR_BURST_CYCLE  = 3'b010;
localparam END_OF_BURST      = 3'b111;

localparam READ  = 1'b0;
localparam WRITE = 1'b1;
   
localparam LINEAR_BURST   = 3'd0;
localparam WRAP_4_BURST  = 3'd1;
localparam WRAP_8_BURST   = 3'd2;
localparam WRAP_16_BURST  = 3'd3;
// Not used by BFM
localparam CONSTANT_BURST = 3'd4;
localparam BURST_CYCLE   = 1'b1;
