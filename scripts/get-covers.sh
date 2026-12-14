#!/usr/bin/env bash
# Downloads the release covers from the old website (aarogdag.net) into
# assets/images/covers/, so the new site no longer depends on the old one.
# Run once from the site folder:   bash scripts/get-covers.sh
# then commit and push the new files in assets/images/covers/.
set -euo pipefail
cd "$(dirname "$0")/.."
mkdir -p assets/images/covers
while read -r slug url; do
  [ -z "${slug:-}" ] && continue
  out="assets/images/covers/$slug.jpg"
  if [ -s "$out" ]; then echo "have   $out"; continue; fi
  # Try the full-size image first, then the 500px version shown on the old site
  full=$(printf '%s' "$url" | sed -E 's/&(ignoreAspectRatio|resize=[^&]*|extract=[^&]*|quality=[^&]*)//g')
  if curl -fsSL "$full" -o "$out" || curl -fsSL "$url" -o "$out"; then
    echo "saved  $out"
  else
    rm -f "$out"; echo "FAILED $slug  ($url)"
  fi
done < scripts/covers.txt
