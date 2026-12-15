#!/usr/bin/env bash
set -euo pipefail
SRC="$(cd "$(dirname "$0")" && pwd)/skills"
DST="${HOME}/.dsh/skills"
mkdir -p "$DST"
for d in "$SRC"/*/; do
  name="$(basename "$d")"
  rm -rf "$DST/$name"
  cp -R "$d" "$DST/$name"
  echo "installed: $name"
done
echo "Done. Reopen DSH sessions to take effect."
