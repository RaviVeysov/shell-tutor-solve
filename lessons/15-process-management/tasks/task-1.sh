#!/usr/bin/env bash
set -euo pipefail

run_child() {
  local id="$1"
  local delay="$2"
  sleep "$delay"
  printf 'child %s done\n' "$id"
}

run_child 1 1 &
run_child 2 2 &
run_child 3 3 &

wait
printf 'all children done\n'