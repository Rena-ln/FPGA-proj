from scapy.all import Ether, IP, UDP, sendp

iface = "enx00e04c680093"  # интерфейс (ifconfig или ip link show)
dst_mac = "ff:ff:ff:ff:ff:ff"  # broadcast
src_ip = "192.168.1.100"  
dst_ip = "192.168.1.101" 
dst_port = 12345 
data = b"Hello world!"

packet = Ether(dst=dst_mac) / IP(src=src_ip, dst=dst_ip) / UDP(dport=dst_port) / data

sendp(packet, iface=iface, verbose=1)