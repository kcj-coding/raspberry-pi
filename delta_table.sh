#!/bin/bash

SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"

OUTPUT_DIR="$HOME/Desktop"

dt=$(date '+%d/%m/%Y %H:%M:%S')
dt_save=$(date '+%d%m%Y_%H%M%S')

# Ask for items
read -r -p "Enter table name: " table
read -r -p "Enter words separated by commas: " input

{
  printf "$dt\n"
  printf 'register(\n         DatasetSchema(\n              name="%s",\n              fields=[\n' "$table"

  # put each item on its own line, then print it
  printf '%s\n' "$input" | tr -d '"' | tr ',' '\n' | awk '
  NF {
    $1 = $1
    sub(/ TEXT$/, "")
    original = $0
    gsub(/_/, " ")
    for (i = 1; i <= NF; i++)
      $i = toupper(substr($i, 1, 1)) substr($i, 2)
    printf "                  FieldSchema(field=\"%s\", name=\"%s\", datatype=\"string\"),\n", original, $0
  }'

  printf '              ],\n         )\n)\n'
} | tee "$OUTPUT_DIR/delta_table_$dt_save.txt" #"$SCRIPT_DIR/git_commands_output.txt"

echo ""
echo "file saved to $OUTPUT_DIR/delta_table_$dt_save.txt" #"$SCRIPT_DIR/git_commands_output.txt"
echo ""

