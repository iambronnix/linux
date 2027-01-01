#Log all incoming conections for analysis
iptables -I INPUT -j LOG --log-prefix "INPUT: " --log-level 4

#Track connections states for security monitoring 
iptables -A INPUT -m conntrack --ctstate NEW -j LOG --log-prefix "NEW_CONN:"

#Monitor specific port access attempts 
iptables -A INPUT -p tcp --dport 22 -j LOG --log-prefix "SSH_ATTEMPT: "

#Create honeypot rules to detect scanning 
iptables -A INPUT -p tcp --dport 23 -j LOG --log-prefix "TELNET_HONEYPOT: "
iptables -A INPUT -P tcp --dport 23 -j DROP 

#RAte limiting for Dos protection analysis 
iptables -A INPUT -p tcp --dport 80 -m limit --limit 25/minute --limit-burst 100 -j ACCEPT 

#Track outbound connections to detect data exfiltration
iptables -A OUTPUT -m state --state NEW -j LOG --log-prefix "OUTBOUND_NEW: "

#Advanced packet marking for traffic analysis
iptables -t mangle -A PREROUTING -s 192.168.1.0/24 -j MARK --set-mark 1
iptables -t mangle -A PREROUTING -m mark --mark 1 -j LOG --log-prefix "MARKED_TRAFFIC: "