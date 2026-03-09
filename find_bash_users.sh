#!/bin/bash

# File to search
FILE="password"

# Check if file exists
if [ ! -f "$FILE" ]; then
    echo "File $FILE not found!"
    exit 1
fi

# Find users with /bin/bash shell
echo "Users with /bin/bash shell:"
grep "/bin/bash$" "$FILE" | cut -d: -f1
