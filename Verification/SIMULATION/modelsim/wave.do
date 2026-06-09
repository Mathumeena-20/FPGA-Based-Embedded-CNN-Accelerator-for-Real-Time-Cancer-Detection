# FPGA CNN Simulation Script
vlib work
vlog ../../../RTL/convolution/conv_top.v

vlog ../../../RTL/relu/relu_top.v

vlog ../../../RTL/pooling/pool_top.v

vlog ../../../RTL/dense/dense_top.v

vlog ../../../RTL/top/cnn_soc_top.v

vlog ../../../Verification/TESTBENCH/tb_fpga_top.sv

vsim work.tb_fpga_top

vsim work.tb_fpga_top
add wave *
run -all
