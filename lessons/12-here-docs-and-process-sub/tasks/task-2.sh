#!/usr/bin/env bash
set -euo pipefail

usage() {
  echo "Usage: $0 <dir1> <dir2>" >&2
  exit 1
}

if [[ $# -ne 2 ]]; then
  usage
fi

dir1=$1
dir2=$2

if [[ ! -d "$dir1" || ! -d "$dir2" ]]; then
  usage
fi

comm -23 \
  <(LC_ALL=C ls -1A -- "$dir1" | LC_ALL=C sort) \
  <(LC_ALL=C ls -1A -- "$dir2" | LC_ALL=C sort)