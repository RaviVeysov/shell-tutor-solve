#!/usr/bin/env bash

max() {
    local best="$1"
    local num

    shift
    for num in "$@"; do
        if (( num > best )); then
            best="$num"
        fi
    done

    echo "$best"
}

echo "max = $(max 3 7 2 9 5)"