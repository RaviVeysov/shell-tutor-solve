#!/usr/bin/env bash

total=0

for arg in "$@"; do
    (( total += $arg ))
done

echo "$total"