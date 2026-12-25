#!/bin/bash

tanggal=$(date +%F" "%T)
echo "$tanggal"
echo "Jumlah core    = $(nproc)"
disk=$(df / -h | awk 'NR==2 {print $4}')
echo "Disk Available = $disk"
memo=$(free -h | awk ' NR==2 {print $7}')
echo "Memory Free    = $memo"
load=$(uptime | awk '{print $8,$9,$10}')
echo "Load Average   = $load"
echo " "

process=$(ps aux --sort -%mem | head -6)
echo "Top 5 Process  = "
echo "$process"
