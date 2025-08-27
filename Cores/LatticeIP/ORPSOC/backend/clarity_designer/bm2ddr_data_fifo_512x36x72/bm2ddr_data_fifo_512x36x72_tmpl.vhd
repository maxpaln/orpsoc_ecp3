--VHDL instantiation template

component bm2ddr_data_fifo_512x36x72 is
    port (Data: in std_logic_vector(35 downto 0);
        Q: out std_logic_vector(71 downto 0);
        WCNT: out std_logic_vector(9 downto 0);
        Empty: out std_logic;
        Full: out std_logic;
        RPReset: in std_logic;
        RdClock: in std_logic;
        RdEn: in std_logic;
        Reset: in std_logic;
        WrClock: in std_logic;
        WrEn: in std_logic
    );
    
end component bm2ddr_data_fifo_512x36x72; -- sbp_module=true 
_inst: bm2ddr_data_fifo_512x36x72 port map (Data => __,Q => __,WCNT => __,
            Empty => __,Full => __,RPReset => __,RdClock => __,RdEn => __,
            Reset => __,WrClock => __,WrEn => __);
