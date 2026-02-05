#!/bin/bash

dir=$1

# Create backup directory if it doesn't exist
mkdir -p "$dir/backup"

for file in "$dir"/*
do
    if [ -f "$file" ]; then
        
        # Move files in background and print PID
        mv "$file" "$dir/backup/" &
        echo "Moved $(basename "$file") with PID $!"
    fi
done

# Wait for all background processes to finish
wait
echo "All moves completed."
