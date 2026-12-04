#!/bin/bash


disk_usage=$(df -h / | awk 'NR==2 {print $5}' | tr -d '%')

if [[ "$disk_usage" -gt 90 ]]; then
    echo "WARNING: High disk usage: ${disk_usage}%"
else
    echo "OK: Disk usage is normal: ${disk_usage}%"
fi

