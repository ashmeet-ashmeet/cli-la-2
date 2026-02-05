#!/bin/bash

dirA=$1
dirB=$2

# List files present only in dirA
echo "Only in dirA:"
comm -23 <(ls "$dirA" | sort) <(ls "$dirB" | sort)

# List files present only in dirB
echo "Only in dirB:"
comm -13 <(ls "$dirA" | sort) <(ls "$dirB" | sort)

# Compare files with the same name in both directories
echo "Comparing common files:"
for file in $(ls "$dirA")
do
    if [ -f "$dirA/$file" ] && [ -f "$dirB/$file" ]; then
        
        # cmp checks if file contents are identical
        if cmp -s "$dirA/$file" "$dirB/$file"; then
            echo "$file matches"
        else
            echo "$file differs"
        fi
    fi
done
