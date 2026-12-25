#!/usr/bin/env bash

is_positive() {
    local n="$1"
    if [[ "$n" -gt 0 ]]; then
        return 0
    else
        return 1
    fi
}

for n in 5 0 -3; do
    if is_positive "$n"; then
        echo "$n is positive"
    else
        echo "$n is not positive"
    fi
done