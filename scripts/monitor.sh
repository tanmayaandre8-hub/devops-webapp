#!/bin/bash

LOG_FILE="$HOME/devops-webapp/logs/monitor.log"
APP_URL="http://127.0.0.1/health"

mkdir -p "$HOME/devops-webapp/logs"

TIMESTAMP=$(date '+%Y-%m-%d %H:%M:%S')

{
    echo "=================================="
    echo "Monitoring Time: $TIMESTAMP"

    DISK=$(df -h / | awk 'NR==2 {print $5}')
    MEMORY=$(free | awk '/Mem:/ {printf "%.2f", $3/$2 * 100}')
    CPU=$(top -bn1 | awk '/Cpu\(s\)/ {print 100-$8; exit}')

    echo "Disk Usage: $DISK"
    echo "Memory Usage: ${MEMORY}%"
    echo "CPU Usage: ${CPU}%"

    if curl -fsS "$APP_URL" > /dev/null; then
        echo "Application Status: HEALTHY"
    else
        echo "WARNING: Application is DOWN"
    fi

    DISK_NUM=${DISK%\%}

    if [ "$DISK_NUM" -ge 80 ]; then
        echo "WARNING: High disk usage!"
    fi

    if awk "BEGIN {exit !($MEMORY >= 80)}"; then
        echo "WARNING: High memory usage!"
    fi

    echo "Monitoring completed."
} >> "$LOG_FILE"
LOG_FILE="/opt/devops-webapp/logs/monitor.log"
APP_URL="http://127.0.0.1/health"

mkdir -p "$(dirname "$LOG_FILE")"

TIMESTAMP=$(date '+%Y-%m-%d %H:%M:%S')

replacementecho "Monitoring Time: $TIMESTAMP" >> "$LOG_FILE"

# Disk Usage
DISK=$(df -h / | awk 'NR==2 {print $5}')
echo "Disk Usage: $DISK" >> "$LOG_FILE"

# Memory Usage
MEMORY=$(free | awk '/Mem:/ {printf "%.2f", $3/$2 * 100}')
echo "Memory Usage: ${MEMORY}%" >> "$LOG_FILE"

# CPU Usage
CPU=$(top -bn1 | awk '/Cpu\(s\)/ {print 100-$8; exit}')
echo "CPU Usage: ${CPU}%" >> "$LOG_FILE"

# Application Health
if curl -fsS "$APP_URL" > /dev/null; then
    echo "Application Status: HEALTHY" >> "$LOG_FILE"
else
    echo "WARNING: Application is DOWN" >> "$LOG_FILE"
fi

# Warnings
DISK_NUM=${DISK%\%}

if [ "$DISK_NUM" -ge 80 ]; then
    echo "WARNING: High disk usage!" >> "$LOG_FILE"
fi

if awk "BEGIN {exit !($MEMORY >= 80)}"; then
    echo "WARNING: High memory usage!" >> "$LOG_FILE"
fi

echo "Monitoring completed."
