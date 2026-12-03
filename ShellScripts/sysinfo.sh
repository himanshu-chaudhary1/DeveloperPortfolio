
#!/bin/bash

# Author: Himanshu

echo "======================================"
echo "       SYSTEM INFORMATION REPORT"
echo "======================================"

echo "Name: Himanshu"
echo "Roll Number: 2601730127"
echo "Date: $(date)"

echo ""
echo "----- CPU INFORMATION -----"

lscpu | grep -E 'Model name|^CPU\(s\):' | head -2

echo ""
echo "----- MEMORY INFORMATION -----"

free -h | awk 'NR==1 {print; next} NR==2 {print "Total Memory:", $2; print "Used Memory:", $3}'

echo ""
echo "----- TOP 3 CPU PROCESSES -----"

ps -eo user,pid,pcpu,pmem,comm --sort=-pcpu | awk 'NR==1 {print; next} $5 != "ps" {print; count++; if(count==3) exit}'

echo ""
echo "Report generated successfully."
