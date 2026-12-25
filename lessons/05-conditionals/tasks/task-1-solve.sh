#!/usr/bin/env bash

if [ "$#" -ne 1 ]; then
    echo "usage: task-1.sh <score (0-100)>" >&2
    exit 1
fi

score="$1"

if ! [[ "$score" =~ ^[0-9]+$ ]] || [ "$score" -lt 0 ] || [ "$score" -gt 100 ]; then
    echo "usage: task-1.sh <score (0-100)>" >&2
    exit 1
fi

if [ "$score" -ge 90 ]; then
    echo "A"
elif [ "$score" -ge 80 ]; then
    echo "B"
elif [ "$score" -ge 70 ]; then
    echo "C"
elif [ "$score" -ge 60 ]; then
    echo "D"
else
    echo "F"
fi