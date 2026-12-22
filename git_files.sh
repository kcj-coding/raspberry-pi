#!/bin/bash

# bash git_files.sh

SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
OUTPUT_DIR="$HOME/Desktop"

dt=$(date '+%d/%m/%Y %H:%M:%S')
dt_save=$(date '+%d%m%Y_%H%M%S')

# ask user for input
read -p "Enter the files: " files

echo ""
echo "---------------------------------------"
echo "--------------- output ----------------"
echo "---------------------------------------"
echo ""

{
echo "$dt"
echo ""
echo "---------------------------------------"
echo "-------------- git add ----------------"
echo "---------------------------------------"
echo ""
echo "git add $files"

echo ""
echo "---------------------------------------"
echo "-------------- git rmv ----------------"
echo "---------------------------------------"
echo ""
echo "git rmv $files"

} | tee "$OUTPUT_DIR/git_files_$dt_save.txt" # "$SCRIPT_DIR/git_files.txt"


