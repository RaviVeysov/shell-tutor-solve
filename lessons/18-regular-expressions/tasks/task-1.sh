#!/usr/bin/env bash
set -euo pipefail

if [[ $# -ne 1 ]]; then
  printf 'invalid\n'
  exit 1
fi

arg=$1
regex='^([0-9]{1,3})\.([0-9]{1,3})\.([0-9]{1,3})\.([0-9]{1,3})$'

if [[ ! $arg =~ $regex ]]; then
  printf 'invalid\n'
  exit 0
fi

for i in 1 2 3 4; do
  octet=${BASH_REMATCH[$i]}
  # Use base-10 arithmetic so leading zeros like 08/09 are not parsed as invalid octal
  if (( 10#$octet > 255 )); then
    printf 'invalid\n'
    exit 0
  fi
done

printf 'valid\n'