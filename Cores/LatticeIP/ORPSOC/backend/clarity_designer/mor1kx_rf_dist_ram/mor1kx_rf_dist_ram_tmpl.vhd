--VHDL instantiation template

component mor1kx_rf_dist_ram is
    port (Data: in std_logic_vector(31 downto 0);
        Q: out std_logic_vector(31 downto 0);
        RdAddress: in std_logic_vector(4 downto 0);
        WrAddress: in std_logic_vector(4 downto 0);
        RdClock: in std_logic;
        RdClockEn: in std_logic;
        Reset: in std_logic;
        WE: in std_logic;
        WrClock: in std_logic;
        WrClockEn: in std_logic
    );
    
end component mor1kx_rf_dist_ram; -- sbp_module=true 
_inst: mor1kx_rf_dist_ram port map (Data => __,Q => __,RdAddress => __,WrAddress => __,
            RdClock => __,RdClockEn => __,Reset => __,WE => __,WrClock => __,
            WrClockEn => __);
