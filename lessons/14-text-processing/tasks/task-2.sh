#!/usr/bin/env bash
set -euo pipefail

if [[ $# -ne 1 ]]; then
  echo "usage: $0 <filename>" >&2
  exit 1
fi

awk '{ sum += $2; count++ } END { printf "average: %.2f\n", (count ? sum / count : 0) }' -- "$1"