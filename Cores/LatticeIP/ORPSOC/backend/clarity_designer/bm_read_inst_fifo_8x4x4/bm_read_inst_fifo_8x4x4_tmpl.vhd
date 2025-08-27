--VHDL instantiation template

component bm_read_inst_fifo_8x4x4 is
    port (Data: in std_logic_vector(7 downto 0);
        Q: out std_logic_vector(7 downto 0);
        WCNT: out std_logic_vector(2 downto 0);
        AlmostFull: out std_logic;
        Clock: in std_logic;
        Empty: out std_logic;
        Full: out std_logic;
        RdEn: in std_logic;
        Reset: in std_logic;
        WrEn: in std_logic
    );
    
end component bm_read_inst_fifo_8x4x4; -- sbp_module=true 
_inst: bm_read_inst_fifo_8x4x4 port map (Data => __,Q => __,WCNT => __,AlmostFull => __,
            Clock => __,Empty => __,Full => __,RdEn => __,Reset => __,WrEn => __);
