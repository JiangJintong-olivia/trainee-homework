
#!/bin/bash

# Check the number of .txt files in a specified directory

TARGET_DIR="${1:-.}"

if [ ! -d "$TARGET_DIR" ]; then
    echo "Error: Directory does not exist."
    exit 1
fi

COUNT=$(find "$TARGET_DIR" -maxdepth 1 -type f -name "*.txt" | wc -l | tr -d ' ')

echo "There are $COUNT .txt files in $TARGET_DIR"
