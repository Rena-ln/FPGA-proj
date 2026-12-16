This is the repository with my experiments in interaction with Ethernet traffic on FPGA `Xilinx AX7201`. 

# The most significant repository components:
 - **/Old_version/** - folder with arthefacts of my initial work: code with sending "Hello world" packet and brieth article about it.
 - **/scapy_packet_generators/** - folder with files with generating simple packets written on python using `scapy` library. 
 - **/tests/** - my actial work:
     - **/ax7201-ethernet-loopback/** - the project which my work is based on. All data sent to FPGA returns back from it. All received packets are transmitted
     - **/loopback_ila_dumps/** - the arthefacts of project `/ax7201-ethernet-loopback/` run
     - **/new/** - Files interracting with Ethernet PHYs in a different way:
         - **/ax7201-ethernet-loop-forward/** - forwarding all the data from one PHY to another (there are 4 of them on `AX7201`)
         - **/ax7201-ethernet-loopback-extra-crc/** - loopback code with extra crc checking
