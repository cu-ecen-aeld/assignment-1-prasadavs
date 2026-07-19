#!/bin/sh

if [ $# -ne 2 ] || [ -z "$1" ] || [ -z "$2" ]; then
    echo "Error: expected two arguments: <writefile> <writestr>" >&2
    exit 1
fi

writefile=$1
writestr=$2

mkdir -p "$(dirname "$writefile")"

if ! printf '%s' "$writestr" > "$writefile"; then
    echo "Error: could not create file '$writefile'" >&2
    exit 1
fi
