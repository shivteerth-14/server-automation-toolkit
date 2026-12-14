#!/bin/bash
echo "=== System Report: $(date) ==="
echo "--- Disk usage ---"
df -h /
echo "--- Memory usage ---"
free -h
echo "--- Top 5 CPU processes ---"
ps aux --sort=-%cpu | head -6
