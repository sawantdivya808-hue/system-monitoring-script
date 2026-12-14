
#!/bin/bash

# ==========================================
# Project: System Monitoring and Alerting
# Purpose: Monitor Linux system resources
# Author: Divya Sawant
# ==========================================

# Define monitoring thresholds
DISK_THRESHOLD=80
MEMORY_THRESHOLD=80
CPU_THRESHOLD=80

# Log file location
LOG_FILE="$HOME/system-monitoring-script/logs/system_monitor.log"

# Function to display and log messages
log_message() {
    local message="$1"
    echo "[$(date '+%Y-%m-%d %H:%M:%S')] $message" | tee -a "$LOG_FILE"
}

# Function to monitor disk usage
check_disk() {

    echo ""
    echo "========== DISK MONITORING =========="

    DISK_USAGE=$(df -P / | awk 'NR==2 {gsub(/%/,"",$5); print $5}')

    echo "Disk Usage: ${DISK_USAGE}%"

    if [ "$DISK_USAGE" -ge "$DISK_THRESHOLD" ]; then
        log_message "WARNING: High Disk Usage - ${DISK_USAGE}%"
    else
        log_message "Disk usage is normal - ${DISK_USAGE}%"
    fi
}

# Function to monitor memory usage
check_memory() {

    echo ""
    echo "========== MEMORY MONITORING =========="

    MEMORY_USAGE=$(free | awk '/Mem:/ {printf "%.0f", ($3/$2)*100}')

    echo "Memory Usage: ${MEMORY_USAGE}%"

    if [ "$MEMORY_USAGE" -ge "$MEMORY_THRESHOLD" ]; then
        log_message "WARNING: High Memory Usage - ${MEMORY_USAGE}%"
    else
        log_message "Memory usage is normal - ${MEMORY_USAGE}%"
    fi
}

# Function to monitor CPU usage
check_cpu() {

    echo ""
    echo "========== CPU MONITORING =========="

    CPU_USAGE=$(top -bn1 | awk '/Cpu\(s\)/ {print 100-$8; exit}' | awk '{printf "%.0f", $1}')

    echo "CPU Usage: ${CPU_USAGE}%"

    if [ "$CPU_USAGE" -ge "$CPU_THRESHOLD" ]; then
        log_message "WARNING: High CPU Usage - ${CPU_USAGE}%"
    else
        log_message "CPU usage is normal - ${CPU_USAGE}%"
    fi
}
# Function to display top 5 memory-consuming processes
check_processes() {

    echo ""
    echo "========== TOP 5 MEMORY-CONSUMING PROCESSES =========="

    ps -eo pid,comm,%mem,%cpu --sort=-%mem | head -n 6
}
# Main program
echo "======================================"
echo "       SYSTEM MONITORING REPORT"
echo "======================================"

check_disk
check_memory
check_cpu
check_processes

echo ""
echo "System monitoring completed."
