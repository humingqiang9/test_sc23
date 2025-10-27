#!/bin/bash

# Check disk usage and alert if over 80%
THRESHOLD=80

# Get disk usage percentage (removing the % sign)
USAGE=$(df -h / | awk 'NR==2 {print $5}' | sed 's/%//')

# Check if usage is greater than threshold
if [ "$USAGE" -gt "$THRESHOLD" ]; then
    echo "ALERT: Disk usage is ${USAGE}% which is above the threshold of ${THRESHOLD}%"
    # You could add additional alerting mechanisms here, such as:
    # - sending an email
    # - logging to a file
    # - sending a notification
else
    echo "Disk usage is ${USAGE}%, which is below the threshold of ${THRESHOLD}%"
fi