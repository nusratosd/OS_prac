#!/bin/bash


if [ $# -eq 0 ]; then
    echo "Usage: ./monitor.sh filename"
    exit 1
fi

file="$1"
log="error.log"

echo "Monitoring $file every 5 seconds..."

while true; do
    time=$(date '+%H:%M:%S')
    
    if [ -f "$file" ]; then
        echo "$time - File is safe"
    else
        msg="$time - ERROR: $file not found"
        
        # Send to stderr
        echo "$msg" >&2
        
        # Save to error log
        echo "$msg" >> "$log"
    fi
    
    sleep 5
done
