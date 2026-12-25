#!/usr/bin/env bash

if [ "$#" -ne 1 ]; then
    echo "usage: task-2.sh <string>" >&2
    exit 1
fi

slug="${1,,}"
slug="${slug// /-}"
slug="${slug//[!a-z0-9-]/}"

echo "$slug"