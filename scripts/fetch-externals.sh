#!/usr/bin/env bash
# Mengisi folder Externals/ (submodule kosong di ZIP) dengan commit yang
# dipakai Dolphin upstream pada tanggal rilis U24.07.02 (bisa diubah lewat UPSTREAM_DATE).
set -euo pipefail
ROOT="$(cd "$(dirname "$0")/.." && pwd)"
DATE="${UPSTREAM_DATE:-2024-07-03}"
SKIP_RE='^Externals/(Qt|FFmpeg-bin|gtest)$'   # khusus Windows / unit test

UP=$(mktemp -d)
git clone --quiet --filter=blob:none --no-checkout https://github.com/dolphin-emu/dolphin.git "$UP"
REV=$(git -C "$UP" rev-list -1 --before="$DATE" origin/master)
echo "Upstream Dolphin commit acuan: $REV ($DATE)"

cd "$ROOT"
git config -f .gitmodules --get-regexp '\.path$' | awk '{print $2}' | while read -r path; do
  [[ "$path" =~ $SKIP_RE ]] && { echo "skip $path"; continue; }
  url=$(git config -f .gitmodules --get "$(git config -f .gitmodules --name-only --get-regexp '\.path$' \
        | while read -r k; do [ "$(git config -f .gitmodules --get "$k")" = "$path" ] && echo "${k%.path}.url"; done | head -1)")
  sha=$(git -C "$UP" ls-tree "$REV" "$path" | awk '{print $3}')
  [ -z "$sha" ] && { echo "ERROR: commit untuk $path tidak ditemukan"; exit 1; }
  if [ -n "$(ls -A "$path" 2>/dev/null)" ]; then echo "ok (sudah terisi) $path"; continue; fi
  echo "fetch $path @ ${sha:0:10}"
  mkdir -p "$path"
  git -C "$path" init -q
  git -C "$path" remote add origin "$url"
  git -C "$path" fetch -q --depth 1 origin "$sha"
  git -C "$path" checkout -q FETCH_HEAD
done
# Submodule bersarang (mis. cubeb/cmake/sanitizers-cmake)
find Externals -maxdepth 2 -name .gitmodules | while read -r gm; do
  dir=$(dirname "$gm")
  git config -f "$gm" --get-regexp '\.path$' | while read -r key npath; do
    name=${key%.path}
    nurl=$(git config -f "$gm" --get "$name.url")
    nsha=$(git -C "$dir" ls-tree HEAD "$npath" | awk '{print $3}')
    [ -z "$nsha" ] && continue
    if [ -n "$(ls -A "$dir/$npath" 2>/dev/null)" ]; then continue; fi
    echo "fetch nested $dir/$npath @ ${nsha:0:10}"
    mkdir -p "$dir/$npath"
    git -C "$dir/$npath" init -q
    git -C "$dir/$npath" remote add origin "$nurl"
    git -C "$dir/$npath" fetch -q --depth 1 origin "$nsha"
    git -C "$dir/$npath" checkout -q FETCH_HEAD
  done
done
echo "Selesai."
