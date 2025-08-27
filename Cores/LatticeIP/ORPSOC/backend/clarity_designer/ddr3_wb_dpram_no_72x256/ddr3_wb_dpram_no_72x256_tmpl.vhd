--VHDL instantiation template

component ddr3_wb_dpram_no_72x256 is
    port (AddressA: in std_logic_vector(7 downto 0);
        AddressB: in std_logic_vector(7 downto 0);
        ByteEnA: in std_logic_vector(7 downto 0);
        ByteEnB: in std_logic_vector(7 downto 0);
        DataInA: in std_logic_vector(71 downto 0);
        DataInB: in std_logic_vector(71 downto 0);
        QA: out std_logic_vector(71 downto 0);
        QB: out std_logic_vector(71 downto 0);
        ClockA: in std_logic;
        ClockB: in std_logic;
        ClockEnA: in std_logic;
        ClockEnB: in std_logic;
        ResetA: in std_logic;
        ResetB: in std_logic;
        WrA: in std_logic;
        WrB: in std_logic
    );
    
end component ddr3_wb_dpram_no_72x256; -- sbp_module=true 
_inst: ddr3_wb_dpram_no_72x256 port map (AddressA => __,AddressB => __,ByteEnA => __,
            ByteEnB => __,DataInA => __,DataInB => __,QA => __,QB => __,
            ClockA => __,ClockB => __,ClockEnA => __,ClockEnB => __,ResetA => __,
            ResetB => __,WrA => __,WrB => __);
