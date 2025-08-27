vlib work
vmap work work
vlog -sv2k5 +define+ddr3_mem_ctrl_NO_DEBUG+ddr3_mem_ctrl_SIM+SIM+den1024Mb -incr -f files_16bit_x16.f tb_lattice_ddr3_manual_if.v
vsim -c -O5 -advdataflow -asdb -L ovi_ecp5u -L pmi_work -O5 +model_data+c:/temp +access +r -l logs/asim_output_manual_if_16bit_x16_BM_WIDTH=32.log -t 1ps -GTEST_TYPE=0 tb_lattice_ddr3_manual_if
set StdArithNoWarnings 1
log -mem -rec /*
run -all
