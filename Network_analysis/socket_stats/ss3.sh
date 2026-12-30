while true;do
	echo "== $(date) =="
	ss -tn state established '(dport =:443 or dport = :80 )'
	sleep 5
done

