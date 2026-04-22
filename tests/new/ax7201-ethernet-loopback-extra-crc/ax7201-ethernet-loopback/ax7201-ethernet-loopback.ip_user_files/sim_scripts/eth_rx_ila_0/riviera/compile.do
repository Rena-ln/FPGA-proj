transcript off
onbreak {quit -force}
onerror {quit -force}
transcript on

vlib work
vlib riviera/xpm
vlib riviera/xil_defaultlib

vmap xpm riviera/xpm
vmap xil_defaultlib riviera/xil_defaultlib

vlog -work xpm  -incr "+incdir+../../../../ax7201-ethernet-loopback.gen/sources_1/ip/eth_rx_ila_0/hdl/verilog" -l xpm -l xil_defaultlib \
"/opt/Xilinx/Vivado/2024.2/data/ip/xpm/xpm_cdc/hdl/xpm_cdc.sv" \
"/opt/Xilinx/Vivado/2024.2/data/ip/xpm/xpm_memory/hdl/xpm_memory.sv" \

vcom -work xpm -93  -incr \
"/opt/Xilinx/Vivado/2024.2/data/ip/xpm/xpm_VCOMP.vhd" \

vlog -work xil_defaultlib  -incr -v2k5 "+incdir+../../../../ax7201-ethernet-loopback.gen/sources_1/ip/eth_rx_ila_0/hdl/verilog" -l xpm -l xil_defaultlib \
"../../../../ax7201-ethernet-loopback.gen/sources_1/ip/eth_rx_ila_0/sim/eth_rx_ila_0.v" \

vlog -work xil_defaultlib \
"glbl.v"

