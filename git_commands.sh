#!/bin/bash

# bash git_commands.sh

# specify a folder to search then for every subfolder update to the latest main

SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"

OUTPUT_DIR="$HOME/Desktop"

dt=$(date '+%d/%m/%Y %H:%M:%S')
dt_save=$(date '+%d%m%Y_%H%M%S')

read -p "Enter the branch name: " branch # any spaces (whitespace) become - dashes
echo ""
read -p "Enter the commit message: " message
echo ""

branch=$(echo "$branch" | tr -s '-')

branch=$(echo "$branch" | tr -d "[.,/\\\=\+\{\[\]\}\!\@\#\$\%\^\*\'\\\(\)]") #"${branch//[[:punct:]]/}" #"$branch" | tr -d '[:punct:]'

{
echo "$dt"
echo ""
echo "=========================================="
echo "          Get latest main                 "
echo "=========================================="
echo ""
echo "Run the below commands:"
echo "git clone <ssh repo>"
echo "python3 -m venv .venv"
echo "source .venv/bin/activate"
echo "python -m pip install \"black==24.8.0\" \"flake8==7.1.2\" isort pytest"
echo "pip install -r requirements/requirements.txt # or make init"
echo "git switch main && git pull"
echo "git switch -c \"$(echo "${branch// /-}" | tr '[:upper:]' '[:lower:]')\" && git fetch && git rebase main"


echo ""
echo "=========================================="
echo "          On First Commit                 "
echo "=========================================="
echo ""
echo "Run the below commands:"
echo "git add <files> # or git add"
echo "git commit -m \"$message\" && git push"

echo ""
echo "=========================================="
echo "          On subsequent commits           "
echo "=========================================="
echo ""
echo "Run the below commands:"
echo "git add <files> # or git add"
echo 'git commit --amend'
echo "wq: and press enter key"
echo "git push --force-with-lease"

echo ""
echo "=========================================="
echo "          To make good PR                 "
echo "=========================================="
echo ""
echo "Explain why the change is needed e.g. This change solves problem xyz, and this PR covers abc"
echo "For QA: explain thought process e.g. all testing has passed and updating unit tests cover xyz which means def"
echo "For QA: why is this change safe e.g. local tests, acceptance tests, development testing with updated tests"
echo "For QA: what is the risk e.g. it is a small change with small risk"

echo ""
echo "=========================================="
echo "          To revert the merge             "
echo "=========================================="
echo ""
echo "Run the below commands:"
echo "git switch main && git pull"
echo "git log # - to get the commit hash key"
echo "git switch -c \"$(echo "${branch// /-}" | tr '[:upper:]' '[:lower:]')-revert\" && git fetch && git rebase main"
echo "git revert -m 1 <hash key>"
echo "git commit -m \"revert: ${branch// /-}\""
echo ""

echo "=========================================="
echo "          To remove venv                  "
echo "=========================================="
echo ""
echo "deactivate"
echo "rm -rf .venv"
echo ""

echo "-+-+-+-+-+-+-+-+-+-+-+-+-+-+-+-+-+-+-+-+-+"
echo "     Example PR                           "
echo "-+-+-+-+-+-+-+-+-+-+-+-+-+-+-+-+-+-+-+-+-+"
echo ""
echo "------------------------------------------"
echo "     Description:                         "
echo "     Why the change is needed             "
echo "     How process currently works          "
echo "     What the change impacts              "
echo "------------------------------------------"
echo ""
echo "------------------------------------------"
echo "     QA:                                  "
echo "     What tests have passed               "
echo "     How the change has been tested       "
echo "     What any new tests check             "
echo "     The risk the change represents       "
echo "------------------------------------------"

} | tee "$OUTPUT_DIR/git_commands_$dt_save.txt" #"$SCRIPT_DIR/git_commands_output.txt"

echo ""
echo "file saved to $OUTPUT_DIR/git_commands_$dt_save.txt" #"$SCRIPT_DIR/git_commands_output.txt"
echo ""
