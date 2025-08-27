/* synthesis translate_off*/
`define SBP_SIMULATION
/* synthesis translate_on*/
`ifndef SBP_SIMULATION
`define SBP_SYNTHESIS
`endif

//
// Verific Verilog Description of module bm2ddr_data_fifo_512x36x72
//
module bm2ddr_data_fifo_512x36x72 (Data, Q, WCNT, Empty, Full, RPReset, 
            RdClock, RdEn, Reset, WrClock, WrEn) /* synthesis sbp_module=true */ ;
    input [35:0]Data;
    output [71:0]Q;
    output [9:0]WCNT;
    output Empty;
    output Full;
    input RPReset;
    input RdClock;
    input RdEn;
    input Reset;
    input WrClock;
    input WrEn;
    
    
    bm2ddr_data_fifo_512x36x72_inst bm2ddr_data_fifo_512x36x72_inst_inst (.Data({Data}), 
            .Q({Q}), .WCNT({WCNT}), .Empty(Empty), .Full(Full), .RPReset(RPReset), 
            .RdClock(RdClock), .RdEn(RdEn), .Reset(Reset), .WrClock(WrClock), 
            .WrEn(WrEn));
    
endmodule

