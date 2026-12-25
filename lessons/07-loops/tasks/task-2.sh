#!/usr/bin/env bash

if [ "$#" -ne 1 ] || [ ! -f "$1" ]; then
    echo "usage: task-2.sh <filename>" >&2
    exit 1
fi

count=0

while IFS= read -r line || [ -n "$line" ]; do
    if [[ "$line" =~ [^[:space:]] ]]; then
        (( count++ ))
    fi
done < "$1"

echo "$count"