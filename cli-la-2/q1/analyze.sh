#!/bin/bash

# Check if exactly one argument is provided
if [ $# -ne 1 ]; then
    echo "Error: Please provide exactly one argument."
    exit 1
fi

path=$1

# Verify that the path exists
if [ ! -e "$path" ]; then
    echo "Error: Path does not exist."
    exit 1
fi

# If the argument is a file; display line, word, and character count
if [ -f "$path" ]; then
    echo "File Statistics:"
    wc "$path"

# If the argument is a directory, count total files and .txt files
elif [ -d "$path" ]; then
    total_files=$(find "$path" -type f | wc -l)
    txt_files=$(find "$path" -type f -name "*.txt" | wc -l)

    echo "Directory Statistics:"
    echo "Total files: $total_files"
    echo ".txt files: $txt_files"
else
    echo "Error: Not a valid file or directory."
fi
