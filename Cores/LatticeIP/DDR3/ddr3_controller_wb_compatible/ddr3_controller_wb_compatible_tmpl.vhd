--VHDL instantiation template

component ddr3_controller_wb_compatible is
    port (ddr3_mem_ctrl_addr: in std_logic_vector(25 downto 0);
        ddr3_mem_ctrl_cmd: in std_logic_vector(3 downto 0);
        ddr3_mem_ctrl_cmd_burst_cnt: in std_logic_vector(4 downto 0);
        ddr3_mem_ctrl_data_mask: in std_logic_vector(7 downto 0);
        ddr3_mem_ctrl_em_ddr_addr: out std_logic_vector(12 downto 0);
        ddr3_mem_ctrl_em_ddr_ba: out std_logic_vector(2 downto 0);
        ddr3_mem_ctrl_em_ddr_cke: out std_logic_vector(0 downto 0);
        ddr3_mem_ctrl_em_ddr_clk: out std_logic_vector(0 downto 0);
        ddr3_mem_ctrl_em_ddr_cs_n: out std_logic_vector(0 downto 0);
        ddr3_mem_ctrl_em_ddr_data: inout std_logic_vector(15 downto 0);
        ddr3_mem_ctrl_em_ddr_dm: out std_logic_vector(1 downto 0);
        ddr3_mem_ctrl_em_ddr_dqs: inout std_logic_vector(1 downto 0);
        ddr3_mem_ctrl_em_ddr_odt: out std_logic_vector(0 downto 0);
        ddr3_mem_ctrl_read_data: out std_logic_vector(63 downto 0);
        ddr3_mem_ctrl_write_data: in std_logic_vector(63 downto 0);
        ddr3_mem_ctrl_clk_in: in std_logic;
        ddr3_mem_ctrl_clocking_good: out std_logic;
        ddr3_mem_ctrl_cmd_rdy: out std_logic;
        ddr3_mem_ctrl_cmd_valid: in std_logic;
        ddr3_mem_ctrl_datain_rdy: out std_logic;
        ddr3_mem_ctrl_em_ddr_cas_n: out std_logic;
        ddr3_mem_ctrl_em_ddr_ras_n: out std_logic;
        ddr3_mem_ctrl_em_ddr_reset_n: out std_logic;
        ddr3_mem_ctrl_em_ddr_we_n: out std_logic;
        ddr3_mem_ctrl_init_done: out std_logic;
        ddr3_mem_ctrl_init_start: in std_logic;
        ddr3_mem_ctrl_mem_rst_n: in std_logic;
        ddr3_mem_ctrl_ofly_burst_len: in std_logic;
        ddr3_mem_ctrl_read_data_valid: out std_logic;
        ddr3_mem_ctrl_rst_n: in std_logic;
        ddr3_mem_ctrl_rt_err: out std_logic;
        ddr3_mem_ctrl_sclk_out: out std_logic;
        ddr3_mem_ctrl_wl_err: out std_logic
    );
    
end component ddr3_controller_wb_compatible; -- sbp_module=true 
_inst: ddr3_controller_wb_compatible port map (ddr3_mem_ctrl_addr => __,ddr3_mem_ctrl_cmd => __,
            ddr3_mem_ctrl_cmd_burst_cnt => __,ddr3_mem_ctrl_data_mask => __,
            ddr3_mem_ctrl_em_ddr_addr => __,ddr3_mem_ctrl_em_ddr_ba => __,
            ddr3_mem_ctrl_em_ddr_cke => __,ddr3_mem_ctrl_em_ddr_clk => __,
            ddr3_mem_ctrl_em_ddr_cs_n => __,ddr3_mem_ctrl_em_ddr_data => __,
            ddr3_mem_ctrl_em_ddr_dm => __,ddr3_mem_ctrl_em_ddr_dqs => __,ddr3_mem_ctrl_em_ddr_odt => __,
            ddr3_mem_ctrl_read_data => __,ddr3_mem_ctrl_write_data => __,ddr3_mem_ctrl_clk_in => __,
            ddr3_mem_ctrl_clocking_good => __,ddr3_mem_ctrl_cmd_rdy => __,
            ddr3_mem_ctrl_cmd_valid => __,ddr3_mem_ctrl_datain_rdy => __,ddr3_mem_ctrl_em_ddr_cas_n => __,
            ddr3_mem_ctrl_em_ddr_ras_n => __,ddr3_mem_ctrl_em_ddr_reset_n => __,
            ddr3_mem_ctrl_em_ddr_we_n => __,ddr3_mem_ctrl_init_done => __,
            ddr3_mem_ctrl_init_start => __,ddr3_mem_ctrl_mem_rst_n => __,ddr3_mem_ctrl_ofly_burst_len => __,
            ddr3_mem_ctrl_read_data_valid => __,ddr3_mem_ctrl_rst_n => __,
            ddr3_mem_ctrl_rt_err => __,ddr3_mem_ctrl_sclk_out => __,ddr3_mem_ctrl_wl_err => __);
