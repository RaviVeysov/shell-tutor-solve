#!/usr/bin/env bash
set -Eeuo pipefail
IFS=$'\n\t'

die() {
  printf 'error: %s\n' "$*" >&2
  exit 1
}

trap 'printf "failed at line %s: %s\n" "$LINENO" "$BASH_COMMAND" >&2' ERR

# To test that die exits with code 1 without triggering ERR,
# temporarily uncomment the next line and comment out `ls /no/such` below.
# die "intentional failure"

ls /no/such