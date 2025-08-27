//Verilog instantiation template

bm2ddr_inst_fifo_41x4x4 _inst (.Data(), .Q(), .RCNT(), .WCNT(), .AlmostFull(), 
            .Empty(), .Full(), .RPReset(), .RdClock(), .RdEn(), .Reset(), 
            .WrClock(), .WrEn());