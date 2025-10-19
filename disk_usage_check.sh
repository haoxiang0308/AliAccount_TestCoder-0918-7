#!/bin/bash

# Get disk usage percentage (removing the % sign)
usage=$(df / | grep -v Filesystem | awk '{print $5}' | sed 's/%//')

# Check if usage is greater than 80
if [ "$usage" -gt 80 ]; then
    echo "ALERT: Disk usage is at ${usage}%"
    # Here you could add more alerting logic, such as sending an email
else
    echo "Disk usage is at ${usage}% - within normal limits"
fi