vlib modelsim_lib/work
vlib modelsim_lib/msim

vlib modelsim_lib/msim/xpm
vlib modelsim_lib/msim/xil_defaultlib

vmap xpm modelsim_lib/msim/xpm
vmap xil_defaultlib modelsim_lib/msim/xil_defaultlib

vlog -work xpm -64 -incr -mfcu  -sv "+incdir+../../../../ax7201-ethernet-loopback.gen/sources_1/ip/eth_rx_ila_0/hdl/verilog" \
"/opt/Xilinx/Vivado/2024.2/data/ip/xpm/xpm_cdc/hdl/xpm_cdc.sv" \
"/opt/Xilinx/Vivado/2024.2/data/ip/xpm/xpm_memory/hdl/xpm_memory.sv" \

vcom -work xpm -64 -93  \
"/opt/Xilinx/Vivado/2024.2/data/ip/xpm/xpm_VCOMP.vhd" \

vlog -work xil_defaultlib -64 -incr -mfcu  "+incdir+../../../../ax7201-ethernet-loopback.gen/sources_1/ip/eth_rx_ila_0/hdl/verilog" \
"../../../../ax7201-ethernet-loopback.gen/sources_1/ip/eth_rx_ila_0/sim/eth_rx_ila_0.v" \

vlog -work xil_defaultlib \
"glbl.v"

