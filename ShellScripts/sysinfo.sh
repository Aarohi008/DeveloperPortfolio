
#!/bin/bash

# Author: Your Name
# Project: Developer Ecosystem Portfolio

echo "=================================="
echo "       SYSTEM INFORMATION"
echo "=================================="

echo "Name: Aarohi"
echo "Roll Number: 2601722006"
echo "Date: $(date)"

echo ""
echo "CPU INFORMATION"
echo "CPU Model:"
lscpu | grep "Model name" | head -1

echo "CPU Cores:"
lscpu | grep "^CPU(s):" | head -1

echo ""
echo "MEMORY INFORMATION"
free -h | awk 'NR==2 {print "Total RAM: "$2 "\nUsed RAM: "$3}'

echo ""
echo "TOP 3 CPU PROCESSES"
ps aux --sort=-%cpu | head -4

echo ""
echo "Report generated successfully."
