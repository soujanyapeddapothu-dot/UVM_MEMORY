vlib work
vlog top.sv
vsim top -novopot top +UVM_TESTNAME=mem_wr_rd_test +UVM_VERBOSITY=UVM_LOW 
add wave sim:/top/*
run -all
