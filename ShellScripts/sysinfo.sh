
#!/bin/bash

# Author: Pranshu Kaushish
# Roll Number: 2601010328
# Purpose: Generate a system information report

echo "=========================================="
echo "       SYSTEM INFORMATION REPORT"
echo "=========================================="

echo "Name: Pranshu Kaushish"
echo "Roll Number: 2601010328"
echo "Date: $(date)"
echo

echo "---------- CPU INFORMATION ----------"

CPU_MODEL=$(lscpu | awk -F: '/Model name:/ {
    sub(/^[ \t]+/, "", $2)
    print $2
    exit
}')

CPU_CORES=$(lscpu | awk -F: '
/Core(s) per socket:/ {cores=$2; gsub(/ /,"",cores)}
/Socket(s):/ {sockets=$2; gsub(/ /,"",sockets)}
END {print cores*sockets}
')

echo "CPU Model: $CPU_MODEL"
echo "Number of Cores: $CPU_CORES"
echo

echo "---------- MEMORY INFORMATION ----------"

free -h | awk '/^Mem:/ {
    print "Total Memory: " $2
    print "Used Memory: " $3
}'

echo

echo "---------- TOP 3 CPU PROCESSES ----------"

ps -eo pid,comm,%cpu --sort=-%cpu | head -n 4

echo
echo "=========================================="
echo "Report generated successfully."
echo "=========================================="
