#!/usr/bin/env bash

if [ "$#" -eq 0 ]; then
    echo "usage: task-2.sh <arg1> [arg2 ...]" >&2
    exit 1
fi

echo "Got $# arg(s):"
for arg in "$@"; do
    echo "  - $arg"
done