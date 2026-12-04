#!/bin/bash

# bash git_commands.sh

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
echo "git clone <ssh repo>"
echo "python3 -m venv .venv"
echo "source .venv/activate"
echo "python -m pip install \"black==24.8.0\" \"flake8==7.1.2\" isort pytest"
echo "pip install -r requirements/requirements.txt or make init"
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
echo "          To make good PR                 "
echo "=========================================="
echo ""
echo "Explain why the change is needed"
echo "What the point of the change is"
echo "For QA: explain thought process"
echo "For QA: why is this change safe"
echo "For QA: what is the risk"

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

echo "=========================================="
echo "          To remove venv             "
echo "=========================================="
echo ""
echo "deactivate"
echo "rm -rf .venv"
} | tee "$SCRIPT_DIR/git_commands_output.txt"

echo ""
echo "file saved to $SCRIPT_DIR/git_commands_output.txt"
echo ""
