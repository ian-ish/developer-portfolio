
#!/bin/bash

# Author: Nishu Kumari
# Description: System Information Report

echo "=========================================="
echo "       SYSTEM INFORMATION REPORT"
echo "=========================================="
echo "Name: Nishu Kumari"
echo "Roll Number: 2601010209"
echo "Date: $(date)"
echo

echo "---------- CPU INFORMATION ----------"
CPU_MODEL=$(lscpu | awk -F: '/Model name/ {gsub(/^[ \t]+/, "", $2); print $2; exit}')
CPU_CORES=$(lscpu | awk -F: '/Core\(s\) per socket/ {cores=$2} /Socket\(s\)/ {sockets=$2} END {gsub(/ /,"",cores); gsub(/ /,"",sockets); print cores*sockets}')

echo "CPU Model: $CPU_MODEL"
echo "Number of Cores: $CPU_CORES"
echo

echo "---------- MEMORY INFORMATION ----------"
free -h | awk '/^Mem:/ {
    print "Total Memory: " $2
    print "Used Memory: " $3
}'
echo

echo "---------- TOP 3 PROCESSES BY CPU ----------"
ps -eo pid,comm,%cpu --sort=-%cpu | head -n 4
echo

echo "=========================================="
echo "Report generated successfully."
echo "=========================================="
