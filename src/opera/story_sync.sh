#!/bin/sh
# Regenerates story.blood from the story document: the title, act headings, scene headings and
# every fenced `text` block, in the line format core_script.blood parses. Nothing else is kept.
#
#   ./story_sync.sh [path/to/STORY.md]   (default: STORY.md beside this script)
#
# A scene heading may carry extra words after its length, which pass through:
#   #### a1s2_linden — 54 s kind=linden cut
set -eu
here=$(cd "$(dirname "$0")" && pwd)
src=${1:-$here/STORY.md}
[ -f "$src" ] || { echo "story_sync: no story at $src" >&2; exit 1; }
out=$here/story.blood
tmp=$out.tmp.$$
{
  printf '%s\n' '/// The story script the film speaks. Generated from STORY.md by `story_sync.sh`; edit the story'
  printf '%s\n' '/// there. Format: `core_script.blood`.'
  printf '%s\n\n' 'namespace bloodshot.opera'
  printf '%s\n' 'pub const STORY: str = """'
  awk '
    /^# / && !title { sub(/^# +/, ""); print "TITLE " $0; title = 1; next }
    /^### ACT / { sub(/^### +/, ""); print; next }
    /^#### / { sub(/^#### +/, ""); print "SCENE " $0; next }
    /^```text/ { on = 1; next }
    /^```/ { on = 0; next }
    on && NF { print }
  ' "$src"
  printf '%s\n' '"""'
} > "$tmp"
if grep -n '[$\\]' "$tmp" | grep -v '^1:' >&2; then
  echo "story_sync: the story has a \$ or a backslash, which a Blood string would read as code" >&2
  rm -f "$tmp"; exit 1
fi
if [ "$(grep -c '"""' "$tmp")" != 2 ]; then
  echo "story_sync: the story contains a triple quote" >&2; rm -f "$tmp"; exit 1
fi
mv "$tmp" "$out"
echo "story_sync: wrote $out ($(grep -c '^SCENE ' "$out") scenes, $(grep -c '^[A-Z]*\( \[[^]]*\]\)\{0,1\}: ' "$out") lines)"
