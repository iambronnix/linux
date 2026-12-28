#Display all tcp conns with process info
ss -tnp

#Show listening ports with detailed socket info
ss -tlnp

#Display established connections with timer info
ss -o state established 

#show all udp sockets with extended info
ss -uanpe

#filter conns by specific criteria 
ss -tn state established dst 192.168.1.0/24

#display socket memory usage(useful for DoS detection)
ss -tm

#show connections with specific dest port
s -tn sport = :22

#Real-time monitoring of connection states 
watch -n 1 "ss -s"

