/* synthesis translate_off*/
`define SBP_SIMULATION
/* synthesis translate_on*/
`ifndef SBP_SIMULATION
`define SBP_SYNTHESIS
`endif

//
// Verific Verilog Description of module mor1kx_rf_dist_ram
//
module mor1kx_rf_dist_ram (Data, Q, RdAddress, WrAddress, RdClock, 
            RdClockEn, Reset, WE, WrClock, WrClockEn) /* synthesis sbp_module=true */ ;
    input [31:0]Data;
    output [31:0]Q;
    input [4:0]RdAddress;
    input [4:0]WrAddress;
    input RdClock;
    input RdClockEn;
    input Reset;
    input WE;
    input WrClock;
    input WrClockEn;
    
    
    mor1kx_rf_dist_ram_inst mor1kx_rf_dist_ram_inst_inst (.Data({Data}), .Q({Q}), 
            .RdAddress({RdAddress}), .WrAddress({WrAddress}), .RdClock(RdClock), 
            .RdClockEn(RdClockEn), .Reset(Reset), .WE(WE), .WrClock(WrClock), 
            .WrClockEn(WrClockEn));
    
endmodule

