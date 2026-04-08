from scapy.all import *
import difflib

conf.layers.filter([Ether, IP, UDP])

iface = "enx00e04c680093"  # paste the actual interface here
dst_port = 12345

dst_mac = "ff:ff:ff:ff:ff:ff"  # broadcast mac
src_mac = "00:45:e2:1b:8a:75"
src_ip = "192.168.1.100"  
dst_ip = "192.168.1.101" 
data = b"Hello world!"

reference_packet = Ether(dst=dst_mac, src=src_mac) / IP(src=src_ip, dst=dst_ip) / UDP(dport=dst_port) / data
if len(reference_packet) < 60:
#    reference_packet = reference_packet / Padding(load="\x00"*(60-len(reference_packet)))
    reference_packet = reference_packet / Padding(load="\x00"*6)
print(reference_packet.summary())
print(bytes(reference_packet[UDP].payload))

def process_packet(pkt):
    
    # save all packets in full_dump.txt
    print(pkt.summary())
    print(bytes(pkt[UDP].payload))
    print(bytes(pkt).hex)
    with open("full_dump.txt", 'a') as f:
        f.write("\n")
        dump = [hex(b)[2:0] if len(hex(b)) == 4 else '0'+hex(b)[2:0] for b in raw(pkt)]
        for i in range (1, len(dump)+1):
            f.write(dump[i-1]+" ")
            if i%8==0:
                f.write("\n")

    # save packets which similar the original one in matched_dump.txt  
    with open("matched_dump.txt", 'a') as f:

        binary_pkt = bin(int(bytes(pkt).hex(), 16))[2:] 
        binary_reference_packet = bin(int(bytes(reference_packet).hex(), 16))[2:] 
        if len(binary_pkt) < len(binary_reference_packet):
            binary_pkt = binary_pkt + "0"*(len(binary_reference_packet) - len(binary_pkt))
        else:
            binary_reference_packet = binary_reference_packet +"0"*(len(binary_pkt) - len(binary_reference_packet))
        result_of_compar_str = "".join(str(int(a) ^ int(b)) for a, b in zip(binary_pkt, binary_reference_packet))
#        f.write(result_of_compar_str + "\n")
        if result_of_compar_str.count("1") < 5:
            f.write("\n")
            f.write(f"{pkt[IP].src}:{pkt[UDP].sport} -> {pkt[IP].dst}:{pkt[UDP].dport}\n")
            f.write(f"Size: {pkt[IP].len+len(pkt[UDP].payload)}\n")
            f.write(f"Playload:{pkt[UDP].payload.original}\n")
            f.write(f"Mistakes number: {result_of_compar_str.count('1')}\n")
#            f.write(f"\nHexdump:{bytes(pkt)}\n")

print(f"port: {12345}; interface: eno2")
sniff(iface="eno2", 
       prn=lambda pkt: process_packet(pkt) if IP in pkt and UDP in pkt and pkt[UDP].dport == dst_port else None,
      store=0)

trafic = bytes(packet)

p = Ether(trafic)  

print(p)
