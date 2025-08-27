//Verilog instantiation template

bm_read_inst_fifo_8x4x4 _inst (.Data(), .Q(), .WCNT(), .AlmostFull(), 
            .Clock(), .Empty(), .Full(), .RdEn(), .Reset(), .WrEn());