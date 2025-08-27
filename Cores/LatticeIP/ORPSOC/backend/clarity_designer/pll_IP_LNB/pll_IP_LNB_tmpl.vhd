--VHDL instantiation template

component pll_IP_LNB is
    port (CLKI: in std_logic;
        CLKOP: out std_logic;
        CLKOS: out std_logic;
        CLKOS2: out std_logic;
        CLKOS3: out std_logic;
        LOCK: out std_logic;
        RST: in std_logic
    );
    
end component pll_IP_LNB; -- sbp_module=true 
_inst: pll_IP_LNB port map (CLKI => __,CLKOP => __,CLKOS => __,CLKOS2 => __,
            CLKOS3 => __,LOCK => __,RST => __);
