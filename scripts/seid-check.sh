#!/usr/bin/env bash
# Diskin dolma faizini yoxlayır. İstifadə: ./disk-check.sh [hədd]
THRESHOLD="${1:-80}"
USAGE=$(df -P / | awk 'NR==2 {gsub("%","",$5); print $5}')
if [ "$USAGE" -ge "$THRESHOLD" ]; then
  echo "XƏBƏRDARLIQ: disk ${USAGE}% dolub (hədd ${THRESHOLD}%)"
  exit 1
fi
echo "OK: disk ${USAGE}% dolub"
#dəyişiklik et
