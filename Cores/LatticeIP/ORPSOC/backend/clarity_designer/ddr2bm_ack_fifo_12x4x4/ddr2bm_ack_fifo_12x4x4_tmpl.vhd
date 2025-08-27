--VHDL instantiation template

component ddr2bm_ack_fifo_12x4x4 is
    port (Data: in std_logic_vector(11 downto 0);
        Q: out std_logic_vector(11 downto 0);
        Empty: out std_logic;
        Full: out std_logic;
        RPReset: in std_logic;
        RdClock: in std_logic;
        RdEn: in std_logic;
        Reset: in std_logic;
        WrClock: in std_logic;
        WrEn: in std_logic
    );
    
end component ddr2bm_ack_fifo_12x4x4; -- sbp_module=true 
_inst: ddr2bm_ack_fifo_12x4x4 port map (Data => __,Q => __,Empty => __,Full => __,
            RPReset => __,RdClock => __,RdEn => __,Reset => __,WrClock => __,
            WrEn => __);
