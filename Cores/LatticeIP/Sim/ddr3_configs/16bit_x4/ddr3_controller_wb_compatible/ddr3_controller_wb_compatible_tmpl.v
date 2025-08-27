//Verilog instantiation template

ddr3_controller_wb_compatible _inst (.ddr3_mem_ctrl_addr(), .ddr3_mem_ctrl_cmd(), 
            .ddr3_mem_ctrl_cmd_burst_cnt(), .ddr3_mem_ctrl_data_mask(), 
            .ddr3_mem_ctrl_em_ddr_addr(), .ddr3_mem_ctrl_em_ddr_ba(), .ddr3_mem_ctrl_em_ddr_cke(), 
            .ddr3_mem_ctrl_em_ddr_clk(), .ddr3_mem_ctrl_em_ddr_cs_n(), .ddr3_mem_ctrl_em_ddr_data(), 
            .ddr3_mem_ctrl_em_ddr_dm(), .ddr3_mem_ctrl_em_ddr_dqs(), .ddr3_mem_ctrl_em_ddr_odt(), 
            .ddr3_mem_ctrl_read_data(), .ddr3_mem_ctrl_write_data(), .ddr3_mem_ctrl_clk_in(), 
            .ddr3_mem_ctrl_clocking_good(), .ddr3_mem_ctrl_cmd_rdy(), .ddr3_mem_ctrl_cmd_valid(), 
            .ddr3_mem_ctrl_datain_rdy(), .ddr3_mem_ctrl_em_ddr_cas_n(), 
            .ddr3_mem_ctrl_em_ddr_ras_n(), .ddr3_mem_ctrl_em_ddr_reset_n(), 
            .ddr3_mem_ctrl_em_ddr_we_n(), .ddr3_mem_ctrl_init_done(), .ddr3_mem_ctrl_init_start(), 
            .ddr3_mem_ctrl_mem_rst_n(), .ddr3_mem_ctrl_ofly_burst_len(), 
            .ddr3_mem_ctrl_read_data_valid(), .ddr3_mem_ctrl_rst_n(), .ddr3_mem_ctrl_rt_err(), 
            .ddr3_mem_ctrl_sclk_out(), .ddr3_mem_ctrl_wl_err());