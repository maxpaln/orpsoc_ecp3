--VHDL instantiation template

component bm2ddr_inst_fifo_41x4x4 is
    port (Data: in std_logic_vector(40 downto 0);
        Q: out std_logic_vector(40 downto 0);
        RCNT: out std_logic_vector(2 downto 0);
        WCNT: out std_logic_vector(2 downto 0);
        AlmostFull: out std_logic;
        Empty: out std_logic;
        Full: out std_logic;
        RPReset: in std_logic;
        RdClock: in std_logic;
        RdEn: in std_logic;
        Reset: in std_logic;
        WrClock: in std_logic;
        WrEn: in std_logic
    );
    
end component bm2ddr_inst_fifo_41x4x4; -- sbp_module=true 
_inst: bm2ddr_inst_fifo_41x4x4 port map (Data => __,Q => __,RCNT => __,WCNT => __,
            AlmostFull => __,Empty => __,Full => __,RPReset => __,RdClock => __,
            RdEn => __,Reset => __,WrClock => __,WrEn => __);
