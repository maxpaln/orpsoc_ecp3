--VHDL instantiation template

component mult_32x32 is
    port (A: in std_logic_vector(31 downto 0);
        B: in std_logic_vector(31 downto 0);
        P: out std_logic_vector(63 downto 0);
        CE0: in std_logic;
        CE1: in std_logic;
        CLK0: in std_logic;
        RST0: in std_logic
    );
    
end component mult_32x32; -- sbp_module=true 
_inst: mult_32x32 port map (A => __,B => __,P => __,CE0 => __,CE1 => __,
            CLK0 => __,RST0 => __);
