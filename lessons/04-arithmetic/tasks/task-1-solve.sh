#!/usr/bin/env bash

if [ "$#" -lt 2 ]; then
    echo "usage: task-1.sh <width> <height>" >&2
    exit 1
fi

w="$1"
h="$2"
area=$((w * h))

echo "$w x $h = $area"