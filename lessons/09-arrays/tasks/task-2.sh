#!/usr/bin/env bash

declare -A counts

for word in "$@"; do
    (( counts["$word"]++ ))
done

while IFS= read -r key; do
    echo "$key ${counts[$key]}"
done < <(printf '%s\n' "${!counts[@]}" | sort)