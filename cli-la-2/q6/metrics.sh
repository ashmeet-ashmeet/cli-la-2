#!/bin/bash

file="input.txt"

# Convert text into individual words and remove empty lines
words=$(tr -c '[:alnum:]' '\n' < "$file" | grep -v '^$')

# Determine longest and shortest words using awk
longest=$(echo "$words" | awk '{ if(length>max){max=length;word=$0}} END{print word}')
shortest=$(echo "$words" | awk 'NR==1{min=length;word=$0} {if(length<min){min=length;word=$0}} END{print word}')

# Calculate average word length and count unique words
avg=$(echo "$words" | awk '{sum+=length;count++} END{print sum/count}')
unique=$(echo "$words" | sort | uniq | wc -l)

echo "Longest: $longest"
echo "Shortest: $shortest"
echo "Average length: $avg"
echo "Unique words: $unique"
