/* synthesis translate_off*/
`define SBP_SIMULATION
/* synthesis translate_on*/
`ifndef SBP_SIMULATION
`define SBP_SYNTHESIS
`endif

//
// Verific Verilog Description of module bm2ddr_inst_fifo_41x4x4
//
module bm2ddr_inst_fifo_41x4x4 (Data, Q, RCNT, WCNT, AlmostFull, Empty, 
            Full, RPReset, RdClock, RdEn, Reset, WrClock, WrEn) /* synthesis sbp_module=true */ ;
    input [40:0]Data;
    output [40:0]Q;
    output [2:0]RCNT;
    output [2:0]WCNT;
    output AlmostFull;
    output Empty;
    output Full;
    input RPReset;
    input RdClock;
    input RdEn;
    input Reset;
    input WrClock;
    input WrEn;
    
    
    bm2ddr_inst_fifo_41x4x4_inst bm2ddr_inst_fifo_41x4x4_inst_inst (.Data({Data}), 
            .Q({Q}), .RCNT({RCNT}), .WCNT({WCNT}), .AlmostFull(AlmostFull), 
            .Empty(Empty), .Full(Full), .RPReset(RPReset), .RdClock(RdClock), 
            .RdEn(RdEn), .Reset(Reset), .WrClock(WrClock), .WrEn(WrEn));
    
endmodule

