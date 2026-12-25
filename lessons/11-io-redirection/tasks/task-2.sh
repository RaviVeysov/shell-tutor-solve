#!/usr/bin/env bash

if [ "$#" -eq 0 ]; then
    echo "usage: task-2.sh <message...>" >&2
    exit 1
fi

timestamp="$(date -Is)"
printf '%s %s\n' "$timestamp" "$*" >> events.log