transcript on
if {[file exists rtl_work]} {
	vdel -lib rtl_work -all
}
vlib rtl_work
vmap work rtl_work

vlog  -work work +incdir+D:/VLSI/FPGA_CNN_Cancer_Detection/RTL/top {D:/VLSI/FPGA_CNN_Cancer_Detection/RTL/top/cnn_soc_top.v}
vlog  -work work +incdir+D:/VLSI/FPGA_CNN_Cancer_Detection/RTL/dense {D:/VLSI/FPGA_CNN_Cancer_Detection/RTL/dense/dense_top.v}
vlog  -work work +incdir+D:/VLSI/FPGA_CNN_Cancer_Detection/RTL/pooling {D:/VLSI/FPGA_CNN_Cancer_Detection/RTL/pooling/pool_top.v}
vlog  -work work +incdir+D:/VLSI/FPGA_CNN_Cancer_Detection/RTL/relu {D:/VLSI/FPGA_CNN_Cancer_Detection/RTL/relu/relu_top.v}
vlog  -work work +incdir+D:/VLSI/FPGA_CNN_Cancer_Detection/RTL/convolution {D:/VLSI/FPGA_CNN_Cancer_Detection/RTL/convolution/conv_top.v}

