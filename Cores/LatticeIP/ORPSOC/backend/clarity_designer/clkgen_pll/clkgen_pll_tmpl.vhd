--VHDL instantiation template

component clkgen_pll is
    port (clkgen_pll_inst_CLKI: in std_logic;
        clkgen_pll_inst_CLKOP: out std_logic;
        clkgen_pll_inst_CLKOS: out std_logic;
        clkgen_pll_inst_CLKOS2: out std_logic;
        clkgen_pll_inst_CLKOS3: out std_logic;
        clkgen_pll_inst_LOCK: out std_logic;
        clkgen_pll_inst_RST: in std_logic
    );
    
end component clkgen_pll; -- sbp_module=true 
_inst: clkgen_pll port map (clkgen_pll_inst_CLKI => __,clkgen_pll_inst_CLKOP => __,
            clkgen_pll_inst_CLKOS => __,clkgen_pll_inst_CLKOS2 => __,clkgen_pll_inst_CLKOS3 => __,
            clkgen_pll_inst_LOCK => __,clkgen_pll_inst_RST => __);
