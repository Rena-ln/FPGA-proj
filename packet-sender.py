from scapy.all import *
import time

conf.raw_layer = Raw

iface = "enx00e04c680093"      # interface
dst_mac = "ff:ff:ff:ff:ff:ff"  # broadcast mac
src_ip = "192.168.1.100"  
dst_ip = "192.168.1.101" 
dst_port = 12345 
data = b"Hello world!"

packet = Ether(dst=dst_mac) / IP(src=src_ip, dst=dst_ip) / UDP(dport=dst_port) / Raw(load=data)

if len(packet) < 60:
    packet = packet / Padding(load="\x00"*6)

print(bytes(packet))
print("=== HEXDUMP ===")
hexdump(packet)
print("\n=== Raw bytes ===")
print(' '.join(f'{b:02x}' for b in bytes(packet)))  
print(f"\nLength: {len(packet)}")
print("======================")

# for i in range (20):
while True:
    sendp(packet, iface=iface, verbose=1)
    time.sleep(1)

