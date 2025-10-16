#!/bin/bash

# Script to check system memory usage and save to a randomly named file

# Generate a random filename
RANDOM_FILENAME="memory_report_$(openssl rand -hex 8).txt"

# Check memory usage and save to the random file
{
    echo "Memory Usage Report"
    echo "==================="
    echo "Date: $(date)"
    echo ""
    echo "Memory information:"
    free -h
    echo ""
    echo "Memory usage by process:"
    ps aux --sort=-%mem | head -10
    echo ""
    echo "Top memory-consuming processes:"
    top -b -n1 | grep -E "MiB|KiB" | head -5
    echo ""
    echo "Disk usage:"
    df -h
} > "$RANDOM_FILENAME"

echo "Memory usage report saved to: $RANDOM_FILENAME"