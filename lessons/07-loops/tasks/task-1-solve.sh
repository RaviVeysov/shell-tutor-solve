#!/usr/bin/env bash

if [ "$#" -ne 1 ]; then
    echo "usage: task-1.sh <N>" >&2
    exit 1
fi

n="$1"

for (( i = 1; i <= 10; i++ )); do
    echo "$n x $i = $((n * i))"
done