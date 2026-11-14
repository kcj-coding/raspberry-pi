#!/bin/bash

# bash to find all virtual environment files like ".venv" and remove them from a given folder and its recursive folders

#find /path/to/search -name ".venv" -exec rm -rf {} *

# Get search location from user
read -r -p "Enter directory path to search: " SEARCH_PATH

# Get file/folder name from user
read -r -p "Enter file or folder name to search for: " SEARCH_NAME

# Validate directory
if [[ ! -d "$SEARCH_PATH" ]]; then
    echo "Error: Directory does not exist."
    exit 1
fi

# Find matching files and directories
mapfile -d '' RESULTS < <(
    find "$SEARCH_PATH" -name "$SEARCH_NAME" -print0
)

# Check search results
if [[ ${#RESULTS[@]} -eq 0 ]]; then
    echo "Nothing found."
    exit 0
fi

# Display results
echo
echo "Found the following matches:"
echo "--------------------------------"

for ITEM in "${RESULTS[@]}"; do
    echo "$ITEM"
done

echo "--------------------------------"
echo "Total found: ${#RESULTS[@]}"

# Ask for deletion confirmation
read -t 5 -r -p "Do you want to delete all these files/folders? (y/N): " CONFIRM

if [[ "$CONFIRM" =~ ^[Yy]$ ]]; then
    for ITEM in "${RESULTS[@]}"; do
        rm -rf -- "$ITEM"
        echo "Deleted: $ITEM"
    done

    echo "Cleanup completed."
else
    echo "Deletion cancelled."
fi

