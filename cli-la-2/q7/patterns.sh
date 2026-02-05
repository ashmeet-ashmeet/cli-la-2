#!/bin/bash

file=input.txt

# Clear output files before writing
> vowels.txt
> consonants.txt
> mixed.txt

# Extract only alphabetic words
words=$(tr -c '[:alpha:]' '\n' < "$file" | grep -v '^$')

for word in $words
do
    lower=$(echo "$word" | tr 'A-Z' 'a-z')

    # Match words containing only vowels
    if [[ $lower =~ ^[aeiou]+$ ]]; then
        echo "$word" >> vowels.txt

    # Match words containing only consonants
    elif [[ $lower =~ ^[bcdfghjklmnpqrstvwxyz]+$ ]]; then
        echo "$word" >> consonants.txt

    # Words starting with consonant but containing vowels
    elif [[ $lower =~ ^[bcdfghjklmnpqrstvwxyz].*[aeiou] ]]; then
        echo "$word" >> mixed.txt
    fi
done
