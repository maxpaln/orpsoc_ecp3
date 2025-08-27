/* synthesis translate_off*/
`define SBP_SIMULATION
/* synthesis translate_on*/
`ifndef SBP_SIMULATION
`define SBP_SYNTHESIS
`endif

//
// Verific Verilog Description of module buf2ddr_fifo_64x72
//
module buf2ddr_fifo_64x72 (Data, Q, Clock, Empty, Full, RdEn, Reset, 
            WrEn) /* synthesis sbp_module=true */ ;
    input [71:0]Data;
    output [71:0]Q;
    input Clock;
    output Empty;
    output Full;
    input RdEn;
    input Reset;
    input WrEn;
    
    
    buf2ddr_fifo_64x72_inst buf2ddr_fifo_64x72_inst_inst (.Data({Data}), .Q({Q}), 
            .Clock(Clock), .Empty(Empty), .Full(Full), .RdEn(RdEn), 
            .Reset(Reset), .WrEn(WrEn));
    
endmodule

