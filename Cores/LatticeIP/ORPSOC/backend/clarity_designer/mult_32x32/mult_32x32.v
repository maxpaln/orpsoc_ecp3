/* synthesis translate_off*/
`define SBP_SIMULATION
/* synthesis translate_on*/
`ifndef SBP_SIMULATION
`define SBP_SYNTHESIS
`endif

//
// Verific Verilog Description of module mult_32x32
//
module mult_32x32 (A, B, P, CE0, CE1, CLK0, RST0) /* synthesis sbp_module=true */ ;
    input [31:0]A;
    input [31:0]B;
    output [63:0]P;
    input CE0;
    input CE1;
    input CLK0;
    input RST0;
    
    
    mult_32x32_inst mult_32x32_inst_inst (.A({A}), .B({B}), .P({P}), .CE0(CE0), 
            .CE1(CE1), .CLK0(CLK0), .RST0(RST0));
    
endmodule

