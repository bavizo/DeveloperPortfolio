#!/usr/bin/env bash
# Author: Bhavya Srivastava - System Information Report Script

NAME="Bhavya Srivastava"
ROLL="601730484"
NOW=$(3/12/26)

CPU_MODEL=$(lscpu | awk -F: '/Model name/ {gsub(/^[ \t]+/, "", $2); print $2; exit}')
CORES=$(nproc)
MEM_INFO=$(free -h | awk '/^Mem:/ {print "Total: " $2 ", Used: " $3}')
TOP_THREE=$(ps -eo pid,comm,%cpu --sort=-%cpu | head -n 4)

echo "=========================================="
echo "Name: $NAME | Roll No: $ROLL | Date: $NOW"
echo "=========================================="
echo "CPU Model: ${CPU_MODEL:-N/A} | Cores: $CORES"
echo "Memory: $MEM_INFO"
echo ""
echo "Top 3 Processes by CPU Usage:"
echo "$TOP_THREE"
echo "=========================================="
echo "Report generated successfully."
