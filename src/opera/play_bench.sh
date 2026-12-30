#!/bin/sh
# Measures the real-time budget: plays a few seconds with each quality tier pinned and prints
# the median frame time per tier. Run it on a quiet machine; other GPU work skews every number.
#
#   ./play_bench.sh [from] [to]      default 6s 12s (inside the first scene)
set -eu
here=$(cd "$(dirname "$0")" && pwd)
root=$(cd "$here/../../../.." && pwd)
from=${1:-6s}
to=${2:-12s}
cd "$root"
[ -x target/opera ] || ./scripts/bloodshot build opera >&2
echo "play_bench: $from..$to, load $(uptime | sed 's/.*load averages*: //')"
for tier in 0 1 2 3 4 5 6 7; do
  OPERA_SCENES=${OPERA_SCENES:-2} ./target/opera --play --from "$from" --to "$to" --play-tier "$tier" 2>&1 | grep '^  tier' || true
done
