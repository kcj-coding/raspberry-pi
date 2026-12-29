#!/bin/bash

SOURCE_DIR="$HOME/Desktop/Folder_from"
DEST_DIR="$HOME/Desktop/Folder_to"
LOG_FILE="$DEST_DIR/copy_log.txt"
FILE_TYPE=".exe"

# Create the output folder if it doesn't exist
mkdir -p "$DEST_DIR"

# Write a timestamp header to the log file
echo "=== Copy started at $(date) ===" >> "$LOG_FILE"

# Find all .exe files, copy them, and append the verbose output to the log file
find "$SOURCE_DIR" -type f -iname "*$FILE_TYPE" -exec cp -vn {} "$DEST_DIR/" \; >> "$LOG_FILE" 2>&1

echo "=== Copy finished at $(date) ===" >> "$LOG_FILE"
echo "Done! Check $LOG_FILE for details."

