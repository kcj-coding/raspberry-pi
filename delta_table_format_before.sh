#!/bin/bash

SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
INPUT_DIR="$HOME/Desktop"
Filename="abc.txt"
OUTPUT_DIR="$HOME/Desktop"
Output_filename="def.txt"

dt=$(date '+%d/%m/%Y %H:%M:%S')
dt_save=$(date '+%d%m%Y_%H%M%S')

# Check input file exists
if [ ! -f "$INPUT_DIR/$Filename" ]; then
	echo "Error: $INPUT_DIR/$Filename not found."
	exit 1
fi

awk '
NF { # if there is as present, take the word after as
gsub(/^[ \t]+|[ \t,]+$/, "", $0)
if(match(tolower($0), /[ \t]+as[ \t]+/)) {
	val = substr($0, RSTART + RLENGTH)
} # otherwise if there is a . take the word after this
else if (index($0, ".") > 0) {
	sub(/^.*\./, "", $0)
	val = $0
} # otherwise just take the word
else {
	val = $0
}
# remove any formatting
gsub(/^["`\[]|["`\]]$/, "", val)
print val
}' "$INPUT_DIR/$Filename" | paste -sd ',' - > "$OUTPUT_DIR/$Output_filename"

