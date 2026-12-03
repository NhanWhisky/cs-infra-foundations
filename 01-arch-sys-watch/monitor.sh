#!/usr/bin/env bash

LOG_FILE="$(dirname "$0")/system.log"

echo "Starting Arch System Watch... Press Ctrl+C to stop."

while true; do
    TIMESTAMP=$(date "+Date : %d-%m-%Y - Time :  %H:%M:%S")
    CPU_LOAD=$(awk '{print $1}' /proc/loadavg)
    MEM_USED=$(free -m | awk '/Mem:/ {print $3}')
    MEM_TOTAL=$(free -m | awk '/Mem:/ {print $2}')

    echo "[$TIMESTAMP] CPU_LOAD_1M: $CPU_LOAD | RAM: ${MEM_USED}MB / ${MEM_TOTAL}MB" | tee -a "$LOG_FILE"
    sleep 5
done
