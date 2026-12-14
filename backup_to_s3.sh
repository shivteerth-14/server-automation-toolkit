#!/bin/bash
export PATH=$PATH:/snap/bin
BUCKET="shivteerth-toolkit-backup-2026"
SOURCE="$HOME/server-automation-toolkit"
FILE="/tmp/backup-$(date +%F-%H%M).tar.gz"
if tar -czf "$FILE" "$SOURCE" && aws s3 cp "$FILE" "s3://$BUCKET/backups/"; then
  echo "Backup uploaded: $FILE"
else
  echo "Backup FAILED"
fi
rm -f "$FILE"
