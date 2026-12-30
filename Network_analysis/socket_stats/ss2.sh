#identify processes making external connections 
ss -tnp | grep -v "127.0.0.1" | awk '{print $6}' | sort | uniq -c | sort -rn

