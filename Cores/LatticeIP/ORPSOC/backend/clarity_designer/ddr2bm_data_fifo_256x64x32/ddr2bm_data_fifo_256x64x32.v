/* synthesis translate_off*/
`define SBP_SIMULATION
/* synthesis translate_on*/
`ifndef SBP_SIMULATION
`define SBP_SYNTHESIS
`endif

//
// Verific Verilog Description of module ddr2bm_data_fifo_256x64x32
//
module ddr2bm_data_fifo_256x64x32 (Data, Q, RCNT, WCNT, Empty, Full, 
            RPReset, RdClock, RdEn, Reset, WrClock, WrEn) /* synthesis sbp_module=true */ ;
    input [63:0]Data;
    output [31:0]Q;
    output [9:0]RCNT;
    output [8:0]WCNT;
    output Empty;
    output Full;
    input RPReset;
    input RdClock;
    input RdEn;
    input Reset;
    input WrClock;
    input WrEn;
    
    
    ddr2bm_data_fifo_256x64x32_inst ddr2bm_data_fifo_256x64x32_inst_inst (.Data({Data}), 
            .Q({Q}), .RCNT({RCNT}), .WCNT({WCNT}), .Empty(Empty), .Full(Full), 
            .RPReset(RPReset), .RdClock(RdClock), .RdEn(RdEn), .Reset(Reset), 
            .WrClock(WrClock), .WrEn(WrEn));
    
endmodule

