#!/bin/bash

# bash git_update1.sh

# for subfolders in a folder, loop through these and update the git repo to the latest version (if on a branch return to that same branch)

read -p "Enter the full folder location: " usr_fldr

# Check if the directory exists
if [ ! -d "$usr_fldr" ]; then
    echo ""
    echo "Error: Directory '$usr_fldr' does not exist."
    exit 1
fi

# for subfolder in folder
for dir in "$usr_fldr"/*/; do
    if [ -d "$dir/.git" ]; then
        echo ""
        echo "=========================================="
        echo "Looking at: $dir"
        
        # 1. Capture the current branch name
        orig_branch=$(git -C "$dir" branch --show-current)
        echo "Current branch: $orig_branch"
        echo "=========================================="
        echo ""
        
        # 2. Switch to main and update it
        if git -C "$dir" switch main && git -C "$dir" pull; then
            # 3. Switch back to the original branch (if we weren't already on main)
            if [ -n "$orig_branch" ] && [ "$orig_branch" != "main" ]; then
                echo ""
                echo "Switching back to '$orig_branch' and rebasing..."
                git -C "$dir" switch "$orig_branch" && git -C "$dir" rebase main --autostash
            fi
        else
            echo ""
            echo "Warning: Failed to update 'main' in $dir. Attempting to restore original branch..."
            [ -n "$orig_branch" ] && git -C "$dir" switch "$orig_branch"
        fi
        
        echo ""
    else
        echo "Skipping '$dir' (not a git repository)"
    fi
done

