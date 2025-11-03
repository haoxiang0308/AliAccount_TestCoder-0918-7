#!/bin/bash

# Check if a file argument is provided
if [ $# -ne 1 ]; then
    echo "Usage: $0 <file_to_backup>"
    exit 1
fi

# Get the original file
original_file="$1"

# Check if the original file exists
if [ ! -f "$original_file" ]; then
    echo "Error: File '$original_file' does not exist."
    exit 1
fi

# Generate a random filename for the backup
random_name=$(mktemp --suffix=_backup)
backup_file="${random_name##*/}"  # Get just the filename part

# Create the backup
cp "$original_file" "$backup_file"

echo "Backup created: $backup_file"