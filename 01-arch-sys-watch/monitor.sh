#!/usr/bin/env bash

LOG_FILE="$(dirname "$0")/system.log"
RAM_THRESHOLD=80

echo "Starting Arch System Watch v0.2 (RAM alert at ${RAM_THRESHOLD}%)..."

while true; do
    TIMESTAMP=$(date "+Date: %d/%m/%Y - Time: %H:%M:%S")
    CPU_LOAD=$(awk '{print $1}' /proc/loadavg)
    MEM_USED=$(free -m | awk '/Mem:/ {print $3}')
    MEM_TOTAL=$(free -m | awk '/Mem:/ {print $2}')
    MEM_PCT=$(( MEM_USED * 100 / MEM_TOTAL ))
    TOP_PROC=$(ps -eo comm,%mem --sort=-%mem | awk 'NR==2 {print $1 " (" $2 "%)"}')

    if [ "$MEM_PCT" -ge "$RAM_THRESHOLD" ]; then
        STATUS="WARNING"
    else
        STATUS="OK"
    fi

    echo "[$TIMESTAMP] [$STATUS] CPU: $CPU_LOAD | RAM: ${MEM_USED}MB/${MEM_TOTAL}MB (${MEM_PCT}%) | Top: $TOP_PROC" | tee -a "$LOG_FILE"
    sleep 5
done
