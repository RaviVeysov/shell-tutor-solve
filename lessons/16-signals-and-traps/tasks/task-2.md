# Task 2 — Graceful Ctrl-C

#!/usr/bin/env bash
set -euo pipefail

tempdir=$(mktemp -d)
trap 'rm -rf -- "$tempdir"' EXIT

printf 'hello\n' > "$tempdir/a.txt"
printf 'world\n' > "$tempdir/b.txt"

ls -1 "$tempdir"
