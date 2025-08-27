/* synthesis translate_off*/
`define SBP_SIMULATION
/* synthesis translate_on*/
`ifndef SBP_SIMULATION
`define SBP_SYNTHESIS
`endif

//
// Verific Verilog Description of module clkgen_pll
//
module clkgen_pll (clkgen_pll_inst_CLKI, clkgen_pll_inst_CLKOP, clkgen_pll_inst_CLKOS, 
            clkgen_pll_inst_CLKOS2, clkgen_pll_inst_CLKOS3, clkgen_pll_inst_LOCK, 
            clkgen_pll_inst_RST) /* synthesis sbp_module=true */ ;
    input clkgen_pll_inst_CLKI;
    output clkgen_pll_inst_CLKOP;
    output clkgen_pll_inst_CLKOS;
    output clkgen_pll_inst_CLKOS2;
    output clkgen_pll_inst_CLKOS3;
    output clkgen_pll_inst_LOCK;
    input clkgen_pll_inst_RST;
    
    
    clkgen_pll_inst clkgen_pll_inst_inst (.CLKI(clkgen_pll_inst_CLKI), .CLKOP(clkgen_pll_inst_CLKOP), 
            .CLKOS(clkgen_pll_inst_CLKOS), .CLKOS2(clkgen_pll_inst_CLKOS2), 
            .CLKOS3(clkgen_pll_inst_CLKOS3), .LOCK(clkgen_pll_inst_LOCK), 
            .RST(clkgen_pll_inst_RST));
    
endmodule

