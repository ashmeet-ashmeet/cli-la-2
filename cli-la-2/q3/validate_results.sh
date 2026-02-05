#!/bin/bash

file="marks.txt"

# Remove carriage returns to avoid parsing errors
sed -i 's/\r$//' marks.txt

# Initialize counters for categories
fail_one=0
pass_all=0

# Read the file line by line splitting by comma
while IFS=',' read -r roll name m1 m2 m3
do
    fails=0

    # Check each subject mark against passing criteria
    for mark in $m1 $m2 $m3
    do
        if [ "$mark" -lt 33 ]; then
            ((fails++))
        fi
    done

    # Categorize students based on failure count
    if [ $fails -eq 1 ]; then
        echo "Failed exactly one subject: $roll $name"
        ((fail_one++))
    elif [ $fails -eq 0 ]; then
        echo "Passed all subjects: $roll $name"
        ((pass_all++))
    fi

done < "$file"

# Display final counts
echo "Count (Failed in one): $fail_one"
echo "Count (Passed all): $pass_all"
