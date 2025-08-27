/* synthesis translate_off*/
`define SBP_SIMULATION
/* synthesis translate_on*/
`ifndef SBP_SIMULATION
`define SBP_SYNTHESIS
`endif

//
// Verific Verilog Description of module ddr3_wb_dpram_no_72x256
//
module ddr3_wb_dpram_no_72x256 (AddressA, AddressB, ByteEnA, ByteEnB, 
            DataInA, DataInB, QA, QB, ClockA, ClockB, ClockEnA, 
            ClockEnB, ResetA, ResetB, WrA, WrB) /* synthesis sbp_module=true */ ;
    input [7:0]AddressA;
    input [7:0]AddressB;
    input [7:0]ByteEnA;
    input [7:0]ByteEnB;
    input [71:0]DataInA;
    input [71:0]DataInB;
    output [71:0]QA;
    output [71:0]QB;
    input ClockA;
    input ClockB;
    input ClockEnA;
    input ClockEnB;
    input ResetA;
    input ResetB;
    input WrA;
    input WrB;
    
    
    ddr3_wb_dpram_no_72x256_inst ddr3_wb_dpram_no_72x256_inst_inst (.AddressA({AddressA}), 
            .AddressB({AddressB}), .ByteEnA({ByteEnA}), .ByteEnB({ByteEnB}), 
            .DataInA({DataInA}), .DataInB({DataInB}), .QA({QA}), .QB({QB}), 
            .ClockA(ClockA), .ClockB(ClockB), .ClockEnA(ClockEnA), .ClockEnB(ClockEnB), 
            .ResetA(ResetA), .ResetB(ResetB), .WrA(WrA), .WrB(WrB));
    
endmodule

