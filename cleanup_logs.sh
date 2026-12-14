#!/bin/bash
LOG_DIR="$HOME/toolkit-logs"
DAYS=7
mkdir -p "$LOG_DIR"
COUNT=$(find "$LOG_DIR" -name "*.log" -type f -mtime +$DAYS | wc -l)
find "$LOG_DIR" -name "*.log" -type f -mtime +$DAYS -delete
echo "$(date): removed $COUNT log files older than $DAYS days"
