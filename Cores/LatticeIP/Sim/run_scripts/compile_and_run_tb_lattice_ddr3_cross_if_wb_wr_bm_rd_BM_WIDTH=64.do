vlib work
vmap work work
vlog -sv2k5 +define+ddr3_mem_ctrl_NO_DEBUG+ddr3_mem_ctrl_SIM+SIM+den1024Mb -incr -f files_16bit_x16.f tb_lattice_ddr3_cross_if_wb_and_bm.v
vsim -c -O5 -advdataflow -asdb -L ovi_ecp5u -L pmi_work -O5 +model_data+c:/temp +access +r -l logs/asim_output_cross_if_wb_wr_bm_rd_BM_WIDTH=64.log -t 1ps -GTEST_TYPE=0 -GTRANSACTIONS=1000 -GBM_WIDTH=64 tb_lattice_ddr3_cross_if_wb_and_bm
set StdArithNoWarnings 1
log -mem -rec /*
run -all
