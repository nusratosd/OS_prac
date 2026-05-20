#!/bin/bash

echo "Enter a number to calculate its factorial:"
read number

if ! [[ "$number" =~ ^-?[0-9]+$ ]]; then
    echo "Error: Please enter a valid integer"
    exit 1
fi

if [ "$number" -lt 0 ]; then
    echo "Error: Factorial is not defined for negative numbers"
    exit 1
fi

factorial=1

if [ "$number" -eq 0 ] || [ "$number" -eq 1 ]; then
    echo "Factorial of $number is: $factorial"
else
    original_num=$number
    
    while [ "$number" -gt 1 ]; do
        factorial=$((factorial * number))
        number=$((number - 1))
    done
    
    echo "Factorial of $original_num is: $factorial"
fi
