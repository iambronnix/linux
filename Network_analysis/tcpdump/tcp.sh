#Capture traffic on specific interface with detailed packet info
tcpdump -i wlp2s0 --nn -vvv -X

#Capture and save suspicious traffic for analysis
tcpdumb -i any -w suspicious_traffic.pcap 'port 4444 or port 1337'

#Monitor DNS queries (often used in data exfiltration)
tcpdump -i any -nn port 53

#Detect potential ARP spoofing 
tcpdump -i wlp2s0 -nn arp

#Capture HTTP traffic with ASCII output
tcpdump -i any -A -s 0 'tcp port 80 and (((ip[2:2] - ((ip[0]&0xf)<<2)) - ((tcp[12]&0xf0)>>2)) != 0)'

#Advanced BPF filter for detecting SYN flood attacks 
tcpdump -i any -nn 'tcp[tcpflags] & (tcp-syn) != 0 and tcp[tcpflags] & (tcp-ack) = 0'

#Capture traffic from specific IP excluding SSH
tcdump -i any -nn src 192.168.1.100 and not port 22

#Real-time traffic analysis with rotation 
tcpdump -i wlp2s0 -w /var/log/tcpdump/capture-%Y%m%d%H%M%S.pcap -G 3600 -z gzip

#For more sophisticated analysis, tcpdump can be combined with other tools:
# Extract unique IPs from packet capture 
tcpdump -nn -r capture.pcap | awk '{print $3}' | grep -oE '[0-9]{1,3}\.[0-9]{1,3}\.[0-9]{1,3}\.[0-9]{1,3}' | sort -u

#analyse packet sizes for anomaly detection
tcpdump -nn -r capture.pcap -l | awk '{print $NF}' | grep -oE '[0-9]+' | sort | uniq -c | -rn

#extract HTTP headers from traffic 
tcpdump -A -s 0 'tcp port 80' | grep -E '^(GET|POST|Host:|User-Agent:|Cookie:)'