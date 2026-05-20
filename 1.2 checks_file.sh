



















#!/bin/bash

if [ $# -eq 0 ]; then
    echo "Error: No filename provided"
    exit 1
fi

if [ -e "$1" ]; then
    
    if [ -d "$1" ]; then
        echo "This is a directory"
        
    elif [ -f "$1" ]; then
        
        if [ -w "$1" ]; then
            echo "File exists and is writable"
        else
            echo "File exists but is readonly"
        fi
    else
        echo "Path exists but is neither a regular file nor a directory"
    fi
else
    echo "Path does not exist"
fi
