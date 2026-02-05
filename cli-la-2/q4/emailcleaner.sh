#!/bin/bash

file="emails.txt"
sed -i 's/\r$//' emails.txt

# Extract valid emails using regex, sort them, and remove duplicates
grep -E '^[A-Za-z0-9]+@[A-Za-z]+\.com$' "$file" | sort | uniq > valid.txt

# Store emails that do not match the valid format
grep -Ev '^[A-Za-z0-9]+@[A-Za-z]+\.com$' "$file" > invalid.txt

echo "Email classification completed."
