#!/usr/bin/env bash
# Regenerates patches/ from the commits in ./Pumpkin on top of the base commit.
set -euo pipefail
cd "$(dirname "$0")/.."
root=$PWD
base=$(tr -d '[:space:]' < upstream-commit.txt)
git -C Pumpkin merge-base --is-ancestor "$base" HEAD || {
  echo "Pumpkin/ is not based on $base." >&2
  exit 1
}
rm -f patches/*.patch
git -C Pumpkin -c core.autocrlf=false format-patch -q --zero-commit --no-signature "$base"..HEAD -o "$root/patches"
echo "Wrote $(ls patches | wc -l) patches"
