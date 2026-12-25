#!/usr/bin/env bash
set -euo pipefail

log_file="${1:-}"

if [[ -z "$log_file" ]]; then
  echo "usage: $0 <log-file>" >&2
  exit 1
fi

grep -w -- 'ERROR' "$log_file" | sort | uniq -c | sort -nr | head -3