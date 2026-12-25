#!/usr/bin/env bash
set -euo pipefail

if [[ -n "${DEBUG:-}" ]]; then
  export PS4='+ ${BASH_SOURCE##*/}:${LINENO}: '
  set -x
fi

factorial() {
  local n="$1"
  if (( n <= 1 )); then
    printf '1\n'
    return
  fi

  local prev
  prev="$(factorial "$((n - 1))")"
  printf '%d\n' "$((n * prev))"
}

result="$(factorial 5)"
printf 'factorial 5 = %s\n' "$result"