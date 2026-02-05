#!/bin/bash

# Ensure a logfile is passed as an argument
if [ $# -ne 1 ]; then
    echo "Usage: $0 <logfile>"
    exit 1
fi

file=$1

# Validate file existence and read permission
if [ ! -f "$file" ] || [ ! -r "$file" ]; then
    echo "Error: File does not exist or is not readable."
    exit 1
fi

# Count total entries and different log levels
total=$(wc -l < "$file")
info=$(grep -c "INFO" "$file")
warn=$(grep -c "WARNING" "$file")
error=$(grep -c "ERROR" "$file")

# Extract the most recent ERROR message
recent_error=$(grep "ERROR" "$file" | tail -n 1)

# Generate a report file with the current date
report="logsummary_$(date +%F).txt"

{
echo "Log Summary - $(date)"
echo "Total entries: $total"
echo "INFO: $info"
echo "WARNING: $warn"
echo "ERROR: $error"
echo "Most recent ERROR: $recent_error"
} > "$report"

echo "Report generated: $report"
