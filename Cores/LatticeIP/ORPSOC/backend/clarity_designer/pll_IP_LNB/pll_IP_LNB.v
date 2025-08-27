/* synthesis translate_off*/
`define SBP_SIMULATION
/* synthesis translate_on*/
`ifndef SBP_SIMULATION
`define SBP_SYNTHESIS
`endif

//
// Verific Verilog Description of module pll_IP_LNB
//
module pll_IP_LNB (CLKI, CLKOP, CLKOS, CLKOS2, CLKOS3, LOCK, RST) /* synthesis sbp_module=true */ ;
    input CLKI;
    output CLKOP;
    output CLKOS;
    output CLKOS2;
    output CLKOS3;
    output LOCK;
    input RST;
    
    
    pll_IP_LNB_inst pll_IP_LNB_inst_inst (.CLKI(CLKI), .CLKOP(CLKOP), .CLKOS(CLKOS), 
            .CLKOS2(CLKOS2), .CLKOS3(CLKOS3), .LOCK(LOCK), .RST(RST));
    
endmodule


//
// Verific Verilog Description of module pll_IP_LNB_inst
//
// Black Box Module Declaration for Synthesis flow only. 
//

`ifdef SBP_SYNTHESIS
module pll_IP_LNB_inst (CLKI, CLKOP, CLKOS, CLKOS2, CLKOS3, LOCK, 
            RST) /* synthesis syn_black_box=true */ ;
    input CLKI;
    output CLKOP;
    output CLKOS;
    output CLKOS2;
    output CLKOS3;
    output LOCK;
    input RST;
    
    
    
endmodule

`endif

