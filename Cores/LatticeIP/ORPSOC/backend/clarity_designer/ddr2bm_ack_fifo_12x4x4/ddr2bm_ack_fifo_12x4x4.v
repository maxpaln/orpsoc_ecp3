/* synthesis translate_off*/
`define SBP_SIMULATION
/* synthesis translate_on*/
`ifndef SBP_SIMULATION
`define SBP_SYNTHESIS
`endif

//
// Verific Verilog Description of module ddr2bm_ack_fifo_12x4x4
//
module ddr2bm_ack_fifo_12x4x4 (Data, Q, Empty, Full, RPReset, RdClock, 
            RdEn, Reset, WrClock, WrEn) /* synthesis sbp_module=true */ ;
    input [11:0]Data;
    output [11:0]Q;
    output Empty;
    output Full;
    input RPReset;
    input RdClock;
    input RdEn;
    input Reset;
    input WrClock;
    input WrEn;
    
    
    ddr2bm_ack_fifo_12x4x4_inst ddr2bm_ack_fifo_12x4x4_inst_inst (.Data({Data}), 
            .Q({Q}), .Empty(Empty), .Full(Full), .RPReset(RPReset), 
            .RdClock(RdClock), .RdEn(RdEn), .Reset(Reset), .WrClock(WrClock), 
            .WrEn(WrEn));
    
endmodule

