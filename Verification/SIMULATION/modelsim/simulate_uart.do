# FPGA CNN Simulation Script
vlib work
vlog ../../RTL/*.v
vsim work.tb_fpga_top
add wave *
run -all
