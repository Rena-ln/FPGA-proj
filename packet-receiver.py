from scapy.all import *
import difflib

iface = "enx00e04c680093"  # paste the actual interface here
dst_port = 12345           

dst_mac = "ff:ff:ff:ff:ff:ff"  # broadcast mac
src_ip = "192.168.1.100"  
dst_ip = "192.168.1.101" 
data = b"Hello world!"

reference_packet = Ether(dst=dst_mac) / IP(src=src_ip, dst=dst_ip) / UDP(dport=dst_port) / data


def process_packet(pkt):
    
    # save all packets in full_dump.txt
    with open("full_dump.txt", 'a') as f:
        f.write("\n")
        dump = list(map(hexdump(pkt).dump.split(" ")))
        for i in range (1, len(dump)+1):
            f.write(dump[i]+" ")
            if i%8==0:
                f.write("\n")

    # save packets which similar the original one in matched_dump.txt  
    with open(matched_dump.txt) as f:

        binary_pkt = bin(int(bytes(pkt).hex(), 16))[2:] 
        binary_reference_packet = bin(int(bytes(reference_packet).hex(), 16))[2:] 

        if (binary_pkt^binary_reference_packet).count("1") < 5:
            f.write("\n")
            f.write(f"{pkt[IP].src}:{pkt[UDP].sport} -> {pkt[IP].dst}:{pkt[UDP].dport}")
            f.write(f"Size: {pkt[IP].len+len(pkt[UDP].payload)}")
            f.write("Playload:", pkt[UDP].payload.original)
            f.write("\n=== HEXDUMP ===")
            f.write(hexdump(pkt).dump)
            f.write("\n")

print(f"port: {dst_port}; interface: {iface}")
sniff(iface=iface, 
      prn=lambda pkt: process_packet(pkt) if IP in pkt and UDP in pkt and pkt[UDP].dport == dst_port else None,
      store=0)

trafic = bytes(packet)

p = Ether(trafic)  

print(p)
