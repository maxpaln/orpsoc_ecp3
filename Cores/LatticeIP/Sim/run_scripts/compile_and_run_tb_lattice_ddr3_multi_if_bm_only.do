vlib work
vmap work work
vlog -sv2k5 +define+ddr3_mem_ctrl_NO_DEBUG+ddr3_mem_ctrl_SIM+SIM+den1024Mb+BM_ONLY -incr -f files_16bit_x16.f tb_lattice_ddr3_multi_if.v
vsim -c -O5 -advdataflow -asdb -L ovi_ecp5u -L pmi_work -O5 +model_data+c:/temp +access +r -l logs/asim_output_multi_if_bm_only.log -t 1ps tb_lattice_ddr3_multi_if
set StdArithNoWarnings 1
log -mem -rec /*
run -all
