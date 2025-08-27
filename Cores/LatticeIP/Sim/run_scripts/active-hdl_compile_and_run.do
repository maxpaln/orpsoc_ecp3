cd {E:\work\customer\triax\1408\18_orpsoc_new_dir_structure\Simulation}
workspace create ddr3_space
design create ddr3_design .
design open ddr3_design
cd {E:\work\customer\triax\1408\18_orpsoc_new_dir_structure\Simulation}
waveformmode asdb
vlog -sv2k5 +define+ddr3_mem_ctrl_NO_DEBUG+ddr3_mem_ctrl_SIM+SIM+den1024Mb+WB_AND_BM -incr -f files_16bit_x16.f tb_lattice_ddr3_if.v

vsim -L ovi_ecp5um -L pmi_work -O5 +model_data+c:/temp +access +r -t 1ps tb_lattice_ddr3_if

add wave -noreg -logic {/wb_sdram_ctrl_tb_ecp5/lattice_ecp5_ddr3_if/wb_to_ddr3/wb_clk}
add wave -noreg -logic {/wb_sdram_ctrl_tb_ecp5/lattice_ecp5_ddr3_if/wb_to_ddr3/wb_rst}
add wave -noreg -logic {/wb_sdram_ctrl_tb_ecp5/lattice_ecp5_ddr3_if/wb_to_ddr3/wb_stb_i}
add wave -noreg -logic {/wb_sdram_ctrl_tb_ecp5/lattice_ecp5_ddr3_if/wb_to_ddr3/wb_cyc_i}
add wave -noreg -hexadecimal -literal {/wb_sdram_ctrl_tb_ecp5/lattice_ecp5_ddr3_if/wb_to_ddr3/wb_bte_i}
add wave -noreg -hexadecimal -literal {/wb_sdram_ctrl_tb_ecp5/lattice_ecp5_ddr3_if/wb_to_ddr3/wb_cti_i}
add wave -noreg -hexadecimal -literal {/wb_sdram_ctrl_tb_ecp5/lattice_ecp5_ddr3_if/wb_to_ddr3/wb_sel_i}
add wave -noreg -logic {/wb_sdram_ctrl_tb_ecp5/lattice_ecp5_ddr3_if/wb_to_ddr3/wb_we_i}
add wave -noreg -hexadecimal -literal {/wb_sdram_ctrl_tb_ecp5/lattice_ecp5_ddr3_if/wb_to_ddr3/wb_adr_i}
add wave -noreg -hexadecimal -literal {/wb_sdram_ctrl_tb_ecp5/lattice_ecp5_ddr3_if/wb_to_ddr3/wb_dat_i}
add wave -noreg -hexadecimal -literal {/wb_sdram_ctrl_tb_ecp5/lattice_ecp5_ddr3_if/wb_to_ddr3/wb_dat_o}
add wave -noreg -logic {/wb_sdram_ctrl_tb_ecp5/lattice_ecp5_ddr3_if/wb_to_ddr3/wb_ack_o}
add wave -named_row "xxxxxxxxxxxxxxxxxxxxxxxx"
add wave -noreg -logic {/wb_sdram_ctrl_tb_ecp5/lattice_ecp5_ddr3_if/ddr3_if_clk}
add wave -noreg -logic {/wb_sdram_ctrl_tb_ecp5/lattice_ecp5_ddr3_if/ddr3_rst_n}
add wave -noreg -logic {/wb_sdram_ctrl_tb_ecp5/lattice_ecp5_ddr3_if/ddr3_cmd_valid}
add wave -noreg -logic {/wb_sdram_ctrl_tb_ecp5/lattice_ecp5_ddr3_if/ddr3_cmd_rdy}
add wave -noreg -hexadecimal -literal {/wb_sdram_ctrl_tb_ecp5/lattice_ecp5_ddr3_if/ddr3_cmd}
add wave -noreg -hexadecimal -literal {/wb_sdram_ctrl_tb_ecp5/lattice_ecp5_ddr3_if/ddr3_addr}
add wave -noreg -hexadecimal -literal {/wb_sdram_ctrl_tb_ecp5/lattice_ecp5_ddr3_if/ddr3_cmd_burst_cnt}
add wave -noreg -logic {/wb_sdram_ctrl_tb_ecp5/lattice_ecp5_ddr3_if/ddr3_ofly_burst_len}
add wave -noreg -logic {/wb_sdram_ctrl_tb_ecp5/lattice_ecp5_ddr3_if/ddr3_datain_rdy}
add wave -noreg -hexadecimal -literal {/wb_sdram_ctrl_tb_ecp5/lattice_ecp5_ddr3_if/ddr3_wdata}
add wave -noreg -hexadecimal -literal {/wb_sdram_ctrl_tb_ecp5/lattice_ecp5_ddr3_if/ddr3_data_mask}
add wave -noreg -hexadecimal -literal {/wb_sdram_ctrl_tb_ecp5/lattice_ecp5_ddr3_if/ddr3_rdata}
add wave -noreg -logic {/wb_sdram_ctrl_tb_ecp5/lattice_ecp5_ddr3_if/ddr3_read_data_valid}
add wave -named_row "xxxxxxxxxxxxxxxxxxxxxxxx"
add wave -noreg -logic {/wb_sdram_ctrl_tb_ecp5/lattice_ecp5_ddr3_if/em_ddr_reset_n}
add wave -noreg -hexadecimal -literal {/wb_sdram_ctrl_tb_ecp5/lattice_ecp5_ddr3_if/em_ddr_data}
add wave -noreg -hexadecimal -literal {/wb_sdram_ctrl_tb_ecp5/lattice_ecp5_ddr3_if/em_ddr_dm}
add wave -noreg -hexadecimal -literal {/wb_sdram_ctrl_tb_ecp5/lattice_ecp5_ddr3_if/em_ddr_dqs}
add wave -noreg -hexadecimal -literal {/wb_sdram_ctrl_tb_ecp5/lattice_ecp5_ddr3_if/em_ddr_clk}
add wave -noreg -hexadecimal -literal {/wb_sdram_ctrl_tb_ecp5/lattice_ecp5_ddr3_if/em_ddr_cke}
add wave -noreg -logic {/wb_sdram_ctrl_tb_ecp5/lattice_ecp5_ddr3_if/em_ddr_ras_n}
add wave -noreg -logic {/wb_sdram_ctrl_tb_ecp5/lattice_ecp5_ddr3_if/em_ddr_cas_n}
add wave -noreg -logic {/wb_sdram_ctrl_tb_ecp5/lattice_ecp5_ddr3_if/em_ddr_we_n}
add wave -noreg -hexadecimal -literal {/wb_sdram_ctrl_tb_ecp5/lattice_ecp5_ddr3_if/em_ddr_cs_n}
add wave -noreg -logic {/wb_sdram_ctrl_tb_ecp5/lattice_ecp5_ddr3_if/em_ddr_odt}
add wave -noreg -hexadecimal -literal {/wb_sdram_ctrl_tb_ecp5/lattice_ecp5_ddr3_if/em_ddr_ba}
add wave -noreg -hexadecimal -literal {/wb_sdram_ctrl_tb_ecp5/lattice_ecp5_ddr3_if/em_ddr_addr}
run 160 us
