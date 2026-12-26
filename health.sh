#!/usr/bin/env bash 

clear 

echo "===== SYSTEM HEALTH CHECK =====" 
echo "User: $(whoami)" 
echo "Date: $(date)" 
echo "Uptime: $(uptime | awk '{print $2, $3, $4}' | tr -d ,)" 
diskleft=$(df -h . | tail -n 1 | awk '{print $5}') 
diskleft=${diskleft%\%} 
echo "Disk Available: ${diskleft}%" 
echo "Processes: $(ps | wc -l)" 
if [ "$diskleft" -ge 80 ]; then 
  echo "Disk Status: WARNING" 
else echo "Disk Status: GOOD" 
fi 
echo "==============================="
