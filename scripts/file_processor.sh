#!/bin/bash

# Verify that exactly one argument was provided
if [[ "$#" -ne 1 ]]; then
	echo "Error: Please provide one filname." >&2
	exit 1
fi 

# Store the filename in a variable

filename="$1"

# Check whether the file exists

if [[ -f "$filename"  ]]; then
	if cat -- "$filename"; then
		exit 0
	else
		exit 1

fi

else
	echo "Error: File not found: $filename" >&2
	exit 1

fi
