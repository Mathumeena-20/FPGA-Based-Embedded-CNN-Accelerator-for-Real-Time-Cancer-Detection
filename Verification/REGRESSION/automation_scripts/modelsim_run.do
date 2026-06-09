# ModelSim/Questa DO Script
vlib work
vlog *.sv
vsim work.tb_top
run -all
