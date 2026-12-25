#!/usr/bin/env bash

if [ "$#" -ne 1 ]; then
    echo "usage: task-1.sh <path>" >&2
    exit 1
fi

path="$1"

# Strip trailing slashes (except root "/")
trimmed="${path%/}"
while [[ "$trimmed" != "/" && "$trimmed" == */ ]]; do
    trimmed="${trimmed%/}"
done

if [[ "$trimmed" == */* ]]; then
    dir="${trimmed%/*}"
    [[ -z "$dir" ]] && dir="/"
else
    dir="."
fi

base="${trimmed##*/}"

if [[ "$base" == *.* && "$base" != .* ]]; then
    ext="${base##*.}"
else
    ext="(none)"
fi

echo "dir: $dir"
echo "base: $base"
echo "ext: $ext"