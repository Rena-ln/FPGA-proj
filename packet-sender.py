from scapy.all import *
from time import *

iface = "enx00e04c680093"      # interface
dst_mac = "ff:ff:ff:ff:ff:ff"  # broadcast mac
src_ip = "192.168.1.100"  
dst_ip = "192.168.1.101" 
dst_port = 12345 
data = b"Hello world!"

packet = Ether(dst=dst_mac) / IP(src=src_ip, dst=dst_ip) / UDP(dport=dst_port) / data

print("=== HEXDUMP пакета ===")
hexdump(packet)
print("\n=== Raw bytes (побайтово) ===")
print(' '.join(f'{b:02x}' for b in bytes(packet)))  
print(f"\nРазмер: {len(packet)} байт")
print("======================")

while True:
    sendp(packet, iface=iface, verbose=1)
    time.sleep(1)
