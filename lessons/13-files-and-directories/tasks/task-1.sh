#!/usr/bin/env bash
set -euo pipefail

src="${1:-}"
dst="${2:-}"

if [[ -z "$src" || -z "$dst" ]]; then
  echo "usage: $0 <src> <dst>" >&2
  exit 1
fi

if [[ ! -e "$src" ]]; then
  echo "source does not exist" >&2
  exit 2
fi

if [[ -e "$dst" ]]; then
  echo "destination exists, refusing to overwrite" >&2
  exit 3
fi

mv -- "$src" "$dst"
echo "moved $src -> $dst"