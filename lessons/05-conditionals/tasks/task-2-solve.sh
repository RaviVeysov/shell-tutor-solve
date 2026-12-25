#!/usr/bin/env bash

if [ "$#" -ne 1 ]; then
    echo "usage: task-2.sh <path>" >&2
    exit 1
fi

path="$1"

if [[ ! -e "$path" ]]; then
    echo "does not exist: $path"
elif [[ -d "$path" ]]; then
    echo "directory: $path"
elif [[ -f "$path" && -x "$path" ]]; then
    echo "executable file: $path"
elif [[ -f "$path" ]]; then
    echo "regular file: $path"
else
    echo "other: $path"
fi