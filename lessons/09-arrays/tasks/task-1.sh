#!/usr/bin/env bash

nums=(10 20 30 40 50)
indices=("${!nums[@]}")

for (( i = ${#indices[@]} - 1; i >= 0; i-- )); do
    idx="${indices[i]}"
    echo "${nums[idx]}"
done