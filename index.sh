#!/usr/bin/env bash
# Usage: ./extract_frames.sh <folder> [interval_seconds]
set -euo pipefail

TARGET="target"

dir="${1:?Usage: $0 <folder> [interval_seconds]}"
interval="${2:-5}"
parent="$(dirname "$dir")"

find "$dir" -type f \( -iname '*.mp4' -o -iname '*.mov' -o -iname '*.mkv' \
    -o -iname '*.avi' -o -iname '*.webm' -o -iname '*.m4v' \) -print0 |
while IFS= read -r -d '' f; do
  name="$(basename "$f")"
  out="$parent/$TARGET/${name}_files"
  mkdir -p "$out"
  echo "Processing: $f"
  ffmpeg -nostdin -loglevel error -y -i "$f" \
    -vf "fps=1/${interval}" -q:v 2 "$out/frame_%05d.jpg" \
    || echo "  Failed: $f" >&2
done