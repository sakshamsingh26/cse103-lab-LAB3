#!/bin/bash
echo "============================================"
echo " SYSTEM HEALTH REPORT - $(date +%Y-%m-%d)"
echo "============================================"
echo ""
echo "[CPU INFO]"
grep -m1 "model name" /proc/cpuinfo | cut -d: -f2 | xargs
echo ""
echo "[MEMORY USAGE]"
free -h | awk '/Mem:/ {printf " Used: %s / Total: %s (Free: %s)\n", $3, $2, $4}'
echo ""
echo "[DISK USAGE]"
df -h --output=target,used,size,pcent | tail -n +2 | awk '{printf " %-20s Used: %-6s / %-5s (%s)\n", $1, $2, $3, $4}'
echo ""
echo "[TOP 5 PROCESSES BY CPU]"
ps aux --sort=-%cpu | head -6 | tail -5 | awk '{printf " %-30s PID:%-6s CPU:%-5s MEM:%s\n", $11, $2, $3, $4}'
echo ""
echo "[UPTIME]"
uptime
echo "============================================"
