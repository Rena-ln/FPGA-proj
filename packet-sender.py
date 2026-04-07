# from scapy.all import Ether, IP, UDP, sendp
from scapy.all import *

iface = "enx00e04c680093"  # интерфейс (ip link show)

print(get_if_list());
print(get_if_hwaddr(iface));
print(get_if_addr(iface));

dst_mac = "ff:ff:ff:ff:ff:ff"  # broadcast
src_ip = "192.168.1.100"  
dst_ip = "192.168.1.101" 
dst_port = 12345 
data = b"Hello world!"

while True:
    packet = Ether(dst=dst_mac) / IP(src=src_ip, dst=dst_ip) / UDP(dport=dst_port) / data

sendp(packet, iface=iface, verbose=1)