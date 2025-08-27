--VHDL instantiation template

component buf2ddr_fifo_64x72 is
    port (Data: in std_logic_vector(71 downto 0);
        Q: out std_logic_vector(71 downto 0);
        Clock: in std_logic;
        Empty: out std_logic;
        Full: out std_logic;
        RdEn: in std_logic;
        Reset: in std_logic;
        WrEn: in std_logic
    );
    
end component buf2ddr_fifo_64x72; -- sbp_module=true 
_inst: buf2ddr_fifo_64x72 port map (Data => __,Q => __,Clock => __,Empty => __,
            Full => __,RdEn => __,Reset => __,WrEn => __);
