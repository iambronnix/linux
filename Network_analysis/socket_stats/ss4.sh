#advanced connection analysis with process context
ss -tnp | while read proto recv send local remote state pid; do
if [[$pid =~ pid=([0-9]+) ]]; then
	process_id=${BASH_REMATCH[1]}
	cmdline=$(cat /proc/$process_id/cmdline 2>/dev/null | tr '\0' ' ')
	echo "$local -> $remote [$state] PID:$process_id CMD:$cmdline"
fi
done

