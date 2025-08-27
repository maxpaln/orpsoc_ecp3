//Verilog instantiation template

bm2ddr_data_fifo_512x36x72 _inst (.Data(), .Q(), .WCNT(), .Empty(), 
            .Full(), .RPReset(), .RdClock(), .RdEn(), .Reset(), .WrClock(), 
            .WrEn());