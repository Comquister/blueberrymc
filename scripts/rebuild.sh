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
# PATCHES.md: one section per category, listing what each patch contains.
{
  printf '# Patches\n\nGerado por `scripts/rebuild.sh`; não edite à mão.\n'
  for cat in ganchos desempenho motor correcoes outros; do
    body=""
    for commit in $(git -C Pumpkin rev-list --reverse "$base"..HEAD); do
      subject=$(git -C Pumpkin log -1 --format=%s "$commit")
      kind=${subject%%:*}
      case $kind in ganchos | desempenho | motor | correcoes) ;; *) kind=outros ;; esac
      [ "$kind" = "$cat" ] || continue
      body+=$'\n'"### $subject"$'\n\n'"$(git -C Pumpkin log -1 --format=%b "$commit" | grep -v '^Co-Authored-By:' || true)"$'\n'
    done
    [ -z "$body" ] || printf '\n## %s\n%s' "$cat" "$body"
  done
} > PATCHES.md

echo "Wrote $(ls patches | wc -l) patches"
