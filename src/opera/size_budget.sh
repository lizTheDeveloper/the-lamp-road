#!/bin/sh
# Builds the film, strips it, and reports raw and xz-packed size against the release budget:
# hard limit 50 MB, aim under 5 MB packed. The film loads no assets, so the binary is the release.
#
#   ./size_budget.sh            build, then measure
#   ./size_budget.sh --no-build measure the existing target/opera
set -eu
here=$(cd "$(dirname "$0")" && pwd)
root=$(cd "$here/../../../.." && pwd)
film=opera
hard=$((50 * 1024 * 1024))
aim=$((5 * 1024 * 1024))
cd "$root"
if [ "${1:-}" != "--no-build" ]; then ./scripts/bloodshot build "$film" >&2; fi
bin=$root/target/$film
[ -x "$bin" ] || { echo "size_budget: $bin is missing" >&2; exit 1; }
work=$root/target/opera_scratch/player/size
mkdir -p "$work"
cp "$bin" "$work/$film"
strip -x "$work/$film" 2>/dev/null || strip "$work/$film"
xz -9e -k -f "$work/$film"
raw=$(stat -f %z "$bin")
stripped=$(stat -f %z "$work/$film")
packed=$(stat -f %z "$work/$film.xz")
mb() { awk -v b="$1" 'BEGIN { printf "%.2f MB", b / 1048576 }'; }
pct() { awk -v b="$1" -v t="$2" 'BEGIN { printf "%.0f%%", 100 * b / t }'; }
echo "size_budget: $film"
echo "  built      $(mb "$raw")"
echo "  stripped   $(mb "$stripped")   $(pct "$stripped" "$hard") of the 50 MB hard limit"
echo "  xz -9e     $(mb "$packed")   $(pct "$packed" "$aim") of the 5 MB aim"
if [ -x "$root/target/everything" ]; then
  cp "$root/target/everything" "$work/base"; strip -x "$work/base" 2>/dev/null || true; xz -9e -k -f "$work/base"
  base=$(stat -f %z "$work/base.xz")
  echo "  engine baseline (everything, packed) $(mb "$base"); the opera adds $(mb $((packed - base)))"
fi
status=0
[ "$stripped" -le "$hard" ] || { echo "  FAIL: over the 50 MB hard limit"; status=1; }
[ "$packed" -le "$aim" ] || echo "  WARN: over the 5 MB packed aim"
exit $status
