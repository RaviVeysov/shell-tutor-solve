#!/usr/bin/env bash
set -euo pipefail

dir="${1:-}"

if [[ -z "$dir" || ! -d "$dir" ]]; then
  echo "usage: $0 <directory>" >&2
  exit 1
fi

find "$dir" -type f -printf '%s\t%p\n' | sort -nr | head -5