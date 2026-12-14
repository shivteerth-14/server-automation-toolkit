#!/bin/bash
DISK=$(df / | awk 'NR==2 {gsub("%",""); print $5}')
MEM=$(free | awk '/Mem:/ {printf "%d", $3/$2*100}')
echo "$(date '+%F %T') | Disk: ${DISK}% | Memory: ${MEM}%"
[ "$DISK" -ge 80 ] && echo "$(date '+%F %T') WARNING: disk usage high"
[ "$MEM" -ge 80 ] && echo "$(date '+%F %T') WARNING: memory usage high"
exit 0
