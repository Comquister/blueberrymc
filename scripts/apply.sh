#!/usr/bin/env bash
# Clones Pumpkin into ./Pumpkin at the base commit and applies every patch.
set -euo pipefail
cd "$(dirname "$0")/.."
base=$(tr -d '[:space:]' < upstream-commit.txt)
if [ -d Pumpkin ]; then
  if [ -n "$(git -C Pumpkin status --porcelain)" ]; then
    echo "Pumpkin/ has uncommitted changes; commit or discard them first." >&2
    exit 1
  fi
else
  git clone -c core.autocrlf=false https://github.com/Pumpkin-MC/Pumpkin Pumpkin
fi
cd Pumpkin
git fetch -q origin
# Committer identity for machines that have none (CI).
git config user.name >/dev/null || git config user.name blueberrymc
git config user.email >/dev/null || git config user.email blueberrymc@users.noreply.github.com
# The branch is recreated from scratch: run rebuild.sh before applying again.
git checkout -q -B blueberry "$base"
# Patches live in category folders; the number in the file name sets the order.
mapfile -t files < <(cd .. && find patches -name '*.patch' | awk -F/ '{print $NF" "$0}' | sort | cut -d" " -f2)
git am --3way "${files[@]/#/../}"
echo "Applied $(git rev-list --count "$base"..HEAD) patches on $base"
