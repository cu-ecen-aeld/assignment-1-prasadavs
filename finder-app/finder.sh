#!/bin/sh

if [ $# -ne 2 ] || [ -z "$1" ] || [ -z "$2" ]; then
    echo "Error: expected two arguments: <filesdir> <searchstr>" >&2
    exit 1
fi

filesdir=$1
searchstr=$2

if [ ! -d "$filesdir" ]; then
    echo "Error: '$filesdir' is not a directory" >&2
    exit 1
fi

file_count=$(find "$filesdir" -type f | wc -l)
match_count=$(grep -R -n -F "$searchstr" "$filesdir" 2>/dev/null | wc -l)

echo "The number of files are ${file_count} and the number of matching lines are ${match_count}"
