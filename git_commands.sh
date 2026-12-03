#!/bin/bash

# specify a folder to search then for every subfolder update to the latest main

SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"

read -p "Enter the branch name: " branch # any spaces (whitespace) become - dashes
read -p "Enter the commit message: " message
{
echo ""
echo "=========================================="
echo "          Get latest main                 "
echo "=========================================="
echo ""
echo "Run the below commands:"
echo "git switch main && git pull"
echo "git switch -c \"${branch// /-}\" && git fetch && git rebase main"


echo ""
echo "=========================================="
echo "          On First Commit                 "
echo "=========================================="
echo ""
echo "Run the below commands:"
echo "git add <files> or git add"
echo "git commit -m \"$message\""
echo "git push"

echo ""
echo "=========================================="
echo "          On subsequent commits           "
echo "=========================================="
echo ""
echo "Run the below commands:"
echo "git add <files> or git add"
echo 'git commit --amend'
echo "wq: and press enter key"
echo "git push --force-with-lease"

echo ""
echo "=========================================="
echo "          To revert the merge             "
echo "=========================================="
echo ""
echo "Run the below commands:"
echo "git switch main && git pull"
echo "git log - to get the commit hash key"
echo "git switch -c \"${branch// /-}-revert\" && git fetch && git rebase main"
echo "git revert -m 1 <hash key>"
echo "git commit -m \"revert: ${branch// /-}\""
echo ""
} | tee "$SCRIPT_DIR/output.txt"
