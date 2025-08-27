/* synthesis translate_off*/
`define SBP_SIMULATION
/* synthesis translate_on*/
`ifndef SBP_SIMULATION
`define SBP_SYNTHESIS
`endif

//
// Verific Verilog Description of module bm_read_inst_fifo_8x4x4
//
module bm_read_inst_fifo_8x4x4 (Data, Q, WCNT, AlmostFull, Clock, 
            Empty, Full, RdEn, Reset, WrEn) /* synthesis sbp_module=true */ ;
    input [7:0]Data;
    output [7:0]Q;
    output [2:0]WCNT;
    output AlmostFull;
    input Clock;
    output Empty;
    output Full;
    input RdEn;
    input Reset;
    input WrEn;
    
    
    bm_read_inst_fifo_8x4x4_inst bm_read_inst_fifo_8x4x4_inst_inst (.Data({Data}), 
            .Q({Q}), .WCNT({WCNT}), .AlmostFull(AlmostFull), .Clock(Clock), 
            .Empty(Empty), .Full(Full), .RdEn(RdEn), .Reset(Reset), 
            .WrEn(WrEn));
    
endmodule

