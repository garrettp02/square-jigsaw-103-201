#!/usr/bin/env bash
# Reassemble the exact archival ZIP, checking it before writing to the target.
set -euo pipefail
cd "$(dirname "$0")"
if [[ -f supplement.zip ]]; then
    sha256sum -c SHA256SUMS
    exit 0
fi
tmp=$(mktemp ./supplement.tmp.XXXXXX)
trap 'rm -f "$tmp"' EXIT
cat parts/supplement.zip.[0-9][0-9] > "$tmp"
expected=$(awk '$2=="supplement.zip" {print $1}' SHA256SUMS)
test -n "$expected"
echo "$expected  $tmp" | sha256sum -c -
mv -n "$tmp" supplement.zip
sha256sum -c SHA256SUMS
