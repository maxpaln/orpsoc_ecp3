#-- Lattice Semiconductor Corporation Ltd.
#-- Synplify OEM project file

#device options
set_option -technology ECP5UM
set_option -part LFE5UM_85F
set_option -package BG381C
set_option -speed_grade -8

#compilation/mapping options
set_option -symbolic_fsm_compiler true
set_option -resource_sharing true

#use verilog 2001 standard option
set_option -vlog_std v2001

#map options
set_option -frequency auto
set_option -maxfan 1000
set_option -auto_constrain_io 0
set_option -disable_io_insertion false
set_option -retiming false; set_option -pipe true
set_option -force_gsr false
set_option -compiler_compatible 0
set_option -dup false

set_option -default_enum_encoding default

#simulation options


#timing analysis options



#automatic place and route (vendor) options
set_option -write_apr_constraint 1

#synplifyPro options
set_option -fix_gated_and_generated_clocks 1
set_option -update_models_cp 0
set_option -resolve_multiple_driver 0


#-- add_file options
set_option -hdl_define -set SBP_SYNTHESIS
set_option -include_path {E:/work/customer/triax/1410/30_latest_build/Cores/LatticeIP/ORPSOC/verilog/include}
set_option -include_path {E:/work/customer/triax/1410/30_latest_build/Cores/LatticeIP/ORPSOC/verilog/wb_intercon}
set_option -include_path {E:/work/customer/triax/1410/30_latest_build/Cores/LatticeIP/ORPSOC/verilog/verilog_utils}
set_option -include_path {E:/work/customer/triax/1410/30_latest_build/Cores/LatticeIP/ORPSOC/bootrom}
set_option -include_path {E:/work/customer/triax/1410/30_latest_build/Cores/LatticeIP/DDR3/ddr3_controller_wb_compatible/ddr3_mem_ctrl/ddr_p_eval/ddr3_mem_ctrl/src/params}
set_option -include_path {E:/work/customer/triax/1410/30_latest_build/Cores/LatticeIP/MOR1KX/rtl/include}
set_option -include_path {E:/work/customer/triax/1410/30_latest_build/IP-LNB-Lattice/Lattice}
add_file -verilog {E:/work/customer/triax/1410/30_latest_build/IP-LNB-Lattice/Lattice/IP_LNB_Lattice_top.v}
add_file -verilog {E:/work/customer/triax/1410/30_latest_build/Cores/LatticeIP/ORPSOC/verilog/orpsoc_top/orpsoc_top.v}
add_file -verilog {E:/work/customer/triax/1410/30_latest_build/Cores/LatticeIP/ORPSOC/verilog/rom/rom.v}
add_file -verilog {E:/work/customer/triax/1410/30_latest_build/Cores/LatticeIP/ORPSOC/verilog/clkgen/clkgen.v}
add_file -verilog {E:/work/customer/triax/1410/30_latest_build/Cores/LatticeIP/ORPSOC/backend/bm_ddr3_if.v}
add_file -verilog {E:/work/customer/triax/1410/30_latest_build/Cores/LatticeIP/ORPSOC/backend/wb_to_ddr3.v}
add_file -verilog {E:/work/customer/triax/1410/30_latest_build/Cores/LatticeIP/ORPSOC/backend/lattice_ecp5_ddr3_if.v}
add_file -verilog {E:/work/customer/triax/1410/30_latest_build/Cores/LatticeIP/ORPSOC/backend/clarity_designer/bm_read_inst_fifo_8x4x4/bm_read_inst_fifo_8x4x4_inst/bm_read_inst_fifo_8x4x4_inst.v}
add_file -verilog {E:/work/customer/triax/1410/30_latest_build/Cores/LatticeIP/ORPSOC/backend/clarity_designer/bm_read_inst_fifo_8x4x4/bm_read_inst_fifo_8x4x4.v}
add_file -verilog {E:/work/customer/triax/1410/30_latest_build/Cores/LatticeIP/ORPSOC/backend/clarity_designer/bm2ddr_inst_fifo_41x4x4/bm2ddr_inst_fifo_41x4x4_inst/bm2ddr_inst_fifo_41x4x4_inst.v}
add_file -verilog {E:/work/customer/triax/1410/30_latest_build/Cores/LatticeIP/ORPSOC/backend/clarity_designer/bm2ddr_inst_fifo_41x4x4/bm2ddr_inst_fifo_41x4x4.v}
add_file -verilog {E:/work/customer/triax/1410/30_latest_build/Cores/LatticeIP/ORPSOC/backend/clarity_designer/bm2ddr_data_fifo_256x72x72/bm2ddr_data_fifo_256x72x72_inst/bm2ddr_data_fifo_256x72x72_inst.v}
add_file -verilog {E:/work/customer/triax/1410/30_latest_build/Cores/LatticeIP/ORPSOC/backend/clarity_designer/bm2ddr_data_fifo_256x72x72/bm2ddr_data_fifo_256x72x72.v}
add_file -verilog {E:/work/customer/triax/1410/30_latest_build/Cores/LatticeIP/ORPSOC/backend/clarity_designer/bm2ddr_data_fifo_512x36x72/bm2ddr_data_fifo_512x36x72_inst/bm2ddr_data_fifo_512x36x72_inst.v}
add_file -verilog {E:/work/customer/triax/1410/30_latest_build/Cores/LatticeIP/ORPSOC/backend/clarity_designer/bm2ddr_data_fifo_512x36x72/bm2ddr_data_fifo_512x36x72.v}
add_file -verilog {E:/work/customer/triax/1410/30_latest_build/Cores/LatticeIP/ORPSOC/backend/clarity_designer/ddr2bm_ack_fifo_12x4x4/ddr2bm_ack_fifo_12x4x4_inst/ddr2bm_ack_fifo_12x4x4_inst.v}
add_file -verilog {E:/work/customer/triax/1410/30_latest_build/Cores/LatticeIP/ORPSOC/backend/clarity_designer/ddr2bm_ack_fifo_12x4x4/ddr2bm_ack_fifo_12x4x4.v}
add_file -verilog {E:/work/customer/triax/1410/30_latest_build/Cores/LatticeIP/ORPSOC/backend/clarity_designer/ddr2bm_data_fifo_256x64x64/ddr2bm_data_fifo_256x64x64_inst/ddr2bm_data_fifo_256x64x64_inst.v}
add_file -verilog {E:/work/customer/triax/1410/30_latest_build/Cores/LatticeIP/ORPSOC/backend/clarity_designer/ddr2bm_data_fifo_256x64x64/ddr2bm_data_fifo_256x64x64.v}
add_file -verilog {E:/work/customer/triax/1410/30_latest_build/Cores/LatticeIP/ORPSOC/backend/clarity_designer/ddr2bm_data_fifo_256x64x32/ddr2bm_data_fifo_256x64x32_inst/ddr2bm_data_fifo_256x64x32_inst.v}
add_file -verilog {E:/work/customer/triax/1410/30_latest_build/Cores/LatticeIP/ORPSOC/backend/clarity_designer/ddr2bm_data_fifo_256x64x32/ddr2bm_data_fifo_256x64x32.v}
add_file -verilog {E:/work/customer/triax/1410/30_latest_build/Cores/LatticeIP/ORPSOC/backend/clarity_designer/buf2ddr_fifo_64x72/buf2ddr_fifo_64x72_inst/buf2ddr_fifo_64x72_inst.v}
add_file -verilog {E:/work/customer/triax/1410/30_latest_build/Cores/LatticeIP/ORPSOC/backend/clarity_designer/buf2ddr_fifo_64x72/buf2ddr_fifo_64x72.v}
add_file -verilog {E:/work/customer/triax/1410/30_latest_build/Cores/LatticeIP/ORPSOC/backend/clarity_designer/ddr3_wb_dpram_no_72x256/ddr3_wb_dpram_no_72x256_inst/ddr3_wb_dpram_no_72x256_inst.v}
add_file -verilog {E:/work/customer/triax/1410/30_latest_build/Cores/LatticeIP/ORPSOC/backend/clarity_designer/ddr3_wb_dpram_no_72x256/ddr3_wb_dpram_no_72x256.v}
add_file -verilog {E:/work/customer/triax/1410/30_latest_build/Cores/LatticeIP/ORPSOC/backend/clarity_designer/mult_32x32/mult_32x32_inst/mult_32x32_inst.v}
add_file -verilog {E:/work/customer/triax/1410/30_latest_build/Cores/LatticeIP/ORPSOC/backend/clarity_designer/mult_32x32/mult_32x32.v}
add_file -verilog {E:/work/customer/triax/1410/30_latest_build/Cores/LatticeIP/ORPSOC/backend/clarity_designer/pll_IP_LNB/pll_IP_LNB.v}
add_file -verilog {E:/work/customer/triax/1410/30_latest_build/Cores/LatticeIP/DDR3/ddr3_controller_wb_compatible/ddr3_mem_ctrl/ddr3_sdram_mem_top_wrapper_ddr3_mem_ctrl.v}
add_file -verilog {E:/work/customer/triax/1410/30_latest_build/Cores/LatticeIP/DDR3/ddr3_controller_wb_compatible/ddr3_mem_ctrl/ddr3_mem_ctrl_bb.v}
add_file -verilog {E:/work/customer/triax/1410/30_latest_build/Cores/LatticeIP/DDR3/ddr3_controller_wb_compatible/ddr3_mem_ctrl/ddr_clks_ddr3_mem_ctrl.v}
add_file -verilog {E:/work/customer/triax/1410/30_latest_build/Cores/LatticeIP/DDR3/ddr3_controller_wb_compatible/ddr3_mem_ctrl/ddr3_sdram_mem_top_wrapper_ddr3_mem_ctrl.v}
add_file -verilog {E:/work/customer/triax/1410/30_latest_build/Cores/LatticeIP/DDR3/ddr3_controller_wb_compatible/ddr3_mem_ctrl/ddr3_mem_ctrl_bb.v}
add_file -verilog {E:/work/customer/triax/1410/30_latest_build/Cores/LatticeIP/DDR3/ddr3_controller_wb_compatible/ddr3_mem_ctrl/ddr_clks_ddr3_mem_ctrl.v}
add_file -verilog {E:/work/customer/triax/1410/30_latest_build/Cores/LatticeIP/DDR3/ddr3_controller_wb_compatible/ddr3_mem_ctrl/ddr3_sdram_mem_top_wrapper_ddr3_mem_ctrl.v}
add_file -verilog {E:/work/customer/triax/1410/30_latest_build/Cores/LatticeIP/DDR3/ddr3_controller_wb_compatible/ddr3_mem_ctrl/ddr3_mem_ctrl_bb.v}
add_file -verilog {E:/work/customer/triax/1410/30_latest_build/Cores/LatticeIP/DDR3/ddr3_controller_wb_compatible/ddr3_mem_ctrl/ddr_clks_ddr3_mem_ctrl.v}
add_file -verilog {E:/work/customer/triax/1410/30_latest_build/Cores/LatticeIP/DDR3/ddr3_controller_wb_compatible/ddr3_controller_wb_compatible.v}
add_file -verilog {E:/work/customer/triax/1410/30_latest_build/Cores/LatticeIP/MOR1KX/rtl/verilog/mor1kx_execute_ctrl_cappuccino.v}
add_file -verilog {E:/work/customer/triax/1410/30_latest_build/Cores/LatticeIP/MOR1KX/rtl/verilog/mor1kx_fetch_cappuccino.v}
add_file -verilog {E:/work/customer/triax/1410/30_latest_build/Cores/LatticeIP/MOR1KX/rtl/verilog/mor1kx_icache.v}
add_file -verilog {E:/work/customer/triax/1410/30_latest_build/Cores/LatticeIP/MOR1KX/rtl/verilog/mor1kx_immu.v}
add_file -verilog {E:/work/customer/triax/1410/30_latest_build/Cores/LatticeIP/MOR1KX/rtl/verilog/mor1kx_lsu_cappuccino.v}
add_file -verilog {E:/work/customer/triax/1410/30_latest_build/Cores/LatticeIP/MOR1KX/rtl/verilog/mor1kx_pic.v}
add_file -verilog {E:/work/customer/triax/1410/30_latest_build/Cores/LatticeIP/MOR1KX/rtl/verilog/mor1kx_rf_cappuccino.v}
add_file -verilog {E:/work/customer/triax/1410/30_latest_build/Cores/LatticeIP/MOR1KX/rtl/verilog/mor1kx_rf_ram.v}
add_file -verilog {E:/work/customer/triax/1410/30_latest_build/Cores/LatticeIP/MOR1KX/rtl/verilog/mor1kx_simple_dpram_sclk.v}
add_file -verilog {E:/work/customer/triax/1410/30_latest_build/Cores/LatticeIP/MOR1KX/rtl/verilog/mor1kx_store_buffer.v}
add_file -verilog {E:/work/customer/triax/1410/30_latest_build/Cores/LatticeIP/MOR1KX/rtl/verilog/mor1kx_ticktimer.v}
add_file -verilog {E:/work/customer/triax/1410/30_latest_build/Cores/LatticeIP/MOR1KX/rtl/verilog/mor1kx_true_dpram_sclk.v}
add_file -verilog {E:/work/customer/triax/1410/30_latest_build/Cores/LatticeIP/MOR1KX/rtl/verilog/mor1kx_wb_mux_cappuccino.v}
add_file -verilog {E:/work/customer/triax/1410/30_latest_build/Cores/LatticeIP/MOR1KX/rtl/verilog/mor1kx.v}
add_file -verilog {E:/work/customer/triax/1410/30_latest_build/Cores/LatticeIP/MOR1KX/rtl/verilog/mor1kx_branch_prediction.v}
add_file -verilog {E:/work/customer/triax/1410/30_latest_build/Cores/LatticeIP/MOR1KX/rtl/verilog/mor1kx_bus_if_wb32.v}
add_file -verilog {E:/work/customer/triax/1410/30_latest_build/Cores/LatticeIP/MOR1KX/rtl/verilog/mor1kx_cache_lru.v}
add_file -verilog {E:/work/customer/triax/1410/30_latest_build/Cores/LatticeIP/MOR1KX/rtl/verilog/mor1kx_cfgrs.v}
add_file -verilog {E:/work/customer/triax/1410/30_latest_build/Cores/LatticeIP/MOR1KX/rtl/verilog/mor1kx_cpu.v}
add_file -verilog {E:/work/customer/triax/1410/30_latest_build/Cores/LatticeIP/MOR1KX/rtl/verilog/mor1kx_cpu_cappuccino.v}
add_file -verilog {E:/work/customer/triax/1410/30_latest_build/Cores/LatticeIP/MOR1KX/rtl/verilog/mor1kx_ctrl_cappuccino.v}
add_file -verilog {E:/work/customer/triax/1410/30_latest_build/Cores/LatticeIP/MOR1KX/rtl/verilog/mor1kx_dcache.v}
add_file -verilog {E:/work/customer/triax/1410/30_latest_build/Cores/LatticeIP/MOR1KX/rtl/verilog/mor1kx_decode.v}
add_file -verilog {E:/work/customer/triax/1410/30_latest_build/Cores/LatticeIP/MOR1KX/rtl/verilog/mor1kx_decode_execute_cappuccino.v}
add_file -verilog {E:/work/customer/triax/1410/30_latest_build/Cores/LatticeIP/MOR1KX/rtl/verilog/mor1kx_dmmu.v}
add_file -verilog {E:/work/customer/triax/1410/30_latest_build/Cores/LatticeIP/MOR1KX/rtl/verilog/mor1kx_execute_alu.v}
add_file -verilog {E:/work/customer/triax/1410/30_latest_build/Cores/LatticeIP/ORPSOC/verilog/uart16550/uart_rfifo.v}
add_file -verilog {E:/work/customer/triax/1410/30_latest_build/Cores/LatticeIP/ORPSOC/verilog/uart16550/uart_regs.v}
add_file -verilog {E:/work/customer/triax/1410/30_latest_build/Cores/LatticeIP/ORPSOC/verilog/uart16550/uart_receiver.v}
add_file -verilog {E:/work/customer/triax/1410/30_latest_build/Cores/LatticeIP/ORPSOC/verilog/uart16550/uart_debug_if.v}
add_file -verilog {E:/work/customer/triax/1410/30_latest_build/Cores/LatticeIP/ORPSOC/verilog/uart16550/raminfr.v}
add_file -verilog {E:/work/customer/triax/1410/30_latest_build/Cores/LatticeIP/ORPSOC/verilog/uart16550/uart_wb.v}
add_file -verilog {E:/work/customer/triax/1410/30_latest_build/Cores/LatticeIP/ORPSOC/verilog/uart16550/uart_transmitter.v}
add_file -verilog {E:/work/customer/triax/1410/30_latest_build/Cores/LatticeIP/ORPSOC/verilog/uart16550/uart_top.v}
add_file -verilog {E:/work/customer/triax/1410/30_latest_build/Cores/LatticeIP/ORPSOC/verilog/uart16550/uart_tfifo.v}
add_file -verilog {E:/work/customer/triax/1410/30_latest_build/Cores/LatticeIP/ORPSOC/verilog/uart16550/uart_sync_flops.v}
add_file -verilog {E:/work/customer/triax/1410/30_latest_build/Cores/LatticeIP/ORPSOC/verilog/simple_spi/simple_spi_top.v}
add_file -verilog {E:/work/customer/triax/1410/30_latest_build/Cores/LatticeIP/ORPSOC/verilog/simple_spi/fifo4.v}
add_file -verilog {E:/work/customer/triax/1410/30_latest_build/Cores/LatticeIP/ORPSOC/verilog/ram_wb/ram_wb_b3.v}
add_file -verilog {E:/work/customer/triax/1410/30_latest_build/Cores/LatticeIP/ORPSOC/verilog/adv_debug_sys/rtl/verilog/adbg_or1k_status_reg.v}
add_file -verilog {E:/work/customer/triax/1410/30_latest_build/Cores/LatticeIP/ORPSOC/verilog/adv_debug_sys/rtl/verilog/adbg_top.v}
add_file -verilog {E:/work/customer/triax/1410/30_latest_build/Cores/LatticeIP/ORPSOC/verilog/adv_debug_sys/rtl/verilog/adbg_wb_biu.v}
add_file -verilog {E:/work/customer/triax/1410/30_latest_build/Cores/LatticeIP/ORPSOC/verilog/adv_debug_sys/rtl/verilog/adbg_wb_defines.v}
add_file -verilog {E:/work/customer/triax/1410/30_latest_build/Cores/LatticeIP/ORPSOC/verilog/adv_debug_sys/rtl/verilog/adbg_wb_module.v}
add_file -verilog {E:/work/customer/triax/1410/30_latest_build/Cores/LatticeIP/ORPSOC/verilog/adv_debug_sys/rtl/verilog/bytefifo.v}
add_file -verilog {E:/work/customer/triax/1410/30_latest_build/Cores/LatticeIP/ORPSOC/verilog/adv_debug_sys/rtl/verilog/syncflop.v}
add_file -verilog {E:/work/customer/triax/1410/30_latest_build/Cores/LatticeIP/ORPSOC/verilog/adv_debug_sys/rtl/verilog/syncreg.v}
add_file -verilog {E:/work/customer/triax/1410/30_latest_build/Cores/LatticeIP/ORPSOC/verilog/adv_debug_sys/rtl/verilog/adbg_crc32.v}
add_file -verilog {E:/work/customer/triax/1410/30_latest_build/Cores/LatticeIP/ORPSOC/verilog/adv_debug_sys/rtl/verilog/adbg_defines.v}
add_file -verilog {E:/work/customer/triax/1410/30_latest_build/Cores/LatticeIP/ORPSOC/verilog/adv_debug_sys/rtl/verilog/adbg_jsp_biu.v}
add_file -verilog {E:/work/customer/triax/1410/30_latest_build/Cores/LatticeIP/ORPSOC/verilog/adv_debug_sys/rtl/verilog/adbg_jsp_module.v}
add_file -verilog {E:/work/customer/triax/1410/30_latest_build/Cores/LatticeIP/ORPSOC/verilog/adv_debug_sys/rtl/verilog/adbg_or1k_biu.v}
add_file -verilog {E:/work/customer/triax/1410/30_latest_build/Cores/LatticeIP/ORPSOC/verilog/adv_debug_sys/rtl/verilog/adbg_or1k_defines.v}
add_file -verilog {E:/work/customer/triax/1410/30_latest_build/Cores/LatticeIP/ORPSOC/verilog/adv_debug_sys/rtl/verilog/adbg_or1k_module.v}
add_file -verilog {E:/work/customer/triax/1410/30_latest_build/Cores/LatticeIP/ORPSOC/verilog/jtag_tap/rtl/verilog/tap_top.v}
add_file -verilog {E:/work/customer/triax/1410/30_latest_build/Cores/LatticeIP/ORPSOC/verilog/verilog-arbiter/src/arbiter.v}
add_file -verilog {E:/work/customer/triax/1410/30_latest_build/Cores/LatticeIP/ORPSOC/verilog/wb_intercon/wb_intercon.v}
add_file -verilog {E:/work/customer/triax/1410/30_latest_build/Cores/LatticeIP/ORPSOC/verilog/wb_intercon/wb_mux.v}
add_file -verilog {E:/work/customer/triax/1410/30_latest_build/Cores/LatticeIP/ORPSOC/verilog/wb_intercon/wb_arbiter.v}
add_file -verilog {E:/work/customer/triax/1410/30_latest_build/Cores/LatticeIP/ORPSOC/verilog/wb_intercon/wb_data_resize.v}
add_file -verilog {E:/work/customer/triax/1410/30_latest_build/Cores/LatticeIP/ORPSOC/backend/clarity_designer/mor1kx_rf_dist_ram/mor1kx_rf_dist_ram_inst/mor1kx_rf_dist_ram_inst.v}
add_file -verilog {E:/work/customer/triax/1410/30_latest_build/Cores/LatticeIP/ORPSOC/backend/clarity_designer/mor1kx_rf_dist_ram/mor1kx_rf_dist_ram.v}
add_file -verilog {E:/work/customer/triax/1410/30_latest_build/IP-LNB-Lattice/Lattice/hostif.v}
add_file -verilog {E:/work/customer/triax/1410/30_latest_build/IP-LNB-Lattice/Lattice/rgmii_rx.v}
add_file -verilog {E:/work/customer/triax/1410/30_latest_build/IP-LNB-Lattice/Lattice/rgmii_tx.v}
add_file -verilog {E:/work/customer/triax/1410/30_latest_build/IP-LNB-Lattice/Lattice/rgmii_fifo_rx2tx.v}
add_file -verilog {E:/work/customer/triax/1410/30_latest_build/IP-LNB-Lattice/Lattice/rgmii.v}

#-- top module name
set_option -top_module IP_LNB_Lattice_top

#-- set result format/file last
project -result_file {E:/work/customer/triax/1410/30_latest_build/IP-LNB-Lattice/Lattice/IP_LNB_Lattice_impl/SAT_IP_IP_LNB_Lattice.edi}

#-- error message log file
project -log_file {SAT_IP_IP_LNB_Lattice.srf}

#-- set any command lines input by customer


#-- run Synplify with 'arrange HDL file'
project -run
