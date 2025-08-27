//Verilog instantiation template

ddr2bm_data_fifo_256x64x32 _inst (.Data(), .Q(), .RCNT(), .WCNT(), .Empty(), 
            .Full(), .RPReset(), .RdClock(), .RdEn(), .Reset(), .WrClock(), 
            .WrEn());