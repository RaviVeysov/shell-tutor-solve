#!/usr/bin/env bash
set -o pipefail

ls /no/such/path | wc -l
statuses=("${PIPESTATUS[@]}")

printf 'PIPESTATUS: %s\n' "${statuses[*]}"

for code in "${statuses[@]}"; do
  if (( code != 0 )); then
    exit 1
  fi
done