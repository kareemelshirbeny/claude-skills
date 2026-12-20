#!/bin/bash
# new-short.sh <new-slug> [--from <template-short>]
# Copies the pipeline scripts of a finished short into $SHORTS_WS/video/<new-slug>/,
# replacing the template's slug in them. Copies code only: no takes, renders, review media or ids.
# VIDEO_ROOT overrides the video folder (used by the self-test).
set -euo pipefail
WS="${SHORTS_WS:?set SHORTS_WS to your shorts workspace}"
VR="${VIDEO_ROOT:-$WS/video}"
SLUG="${1:-}"; FROM="${SHORTS_TEMPLATE:-}"
[ "${2:-}" = "--from" ] && FROM="${3:?--from needs a short name}"
[[ "$SLUG" =~ ^[a-z0-9][a-z0-9-]*$ ]] || { echo "usage: new-short.sh <slug, lowercase-dashes> [--from <short>]"; exit 2; }
SRC="$WS/video/$FROM"; DST="$VR/$SLUG"
[ -n "$FROM" ] || { echo "set SHORTS_TEMPLATE or pass --from <finished short>"; exit 2; }
[ -d "$SRC" ] || { echo "no template: $SRC"; exit 1; }
[ -e "$DST" ] && { echo "REFUSED: $DST already exists"; exit 1; }
mkdir -p "$DST"
n=0
while IFS= read -r f; do
  rel="${f#"$SRC"/}"
  mkdir -p "$DST/$(dirname "$rel")"
  sed "s/$FROM/$SLUG/g" "$f" > "$DST/$rel"; n=$((n+1))
done < <(find "$SRC" -type f \( -name '*.py' -o -name '*.js' -o -name '*.mjs' -o -name '*.sh' -o -name 'template.html' \) \
           -not -path '*/node_modules/*' -not -path '*/raw/*' -not -path '*/vk/*' -not -path '*/proc/*' -not -path '*/review-d*/*' \
           -not -name 'frame.html')
chmod +x "$DST"/voice/*.sh 2>/dev/null || true
mkdir -p "$DST/voice/raw" "$DST/build/stills"
: > "$DST/voice/lines.tsv"; echo '{}' > "$DST/voice/pick.json"
printf '# Short: %s — 3 ideas (%s)\n\nFacts checked (with sources):\n\n## 1. «»\nHook (0–3s): «»\nCore (~5s): «»\n' "$SLUG" "$(date +%F)" > "$DST/pitch.md"
printf '# Captions · %s\n\n## TikTok\n\n## Instagram / Facebook\n\n## First comment\n' "$SLUG" > "$DST/captions.md"
left=$(grep -rl "$FROM" "$DST" || true)
echo "created $DST from $FROM: $n script files"
[ -n "$left" ] && { echo "WARN template slug still in: $left"; }
echo "TODO: rewrite story-specific parts — build/scenes.js sets.js caps.js, audio.py (ids, marks), review/make.py (VIS, ORDER), publish/publish.mjs header (approval quote)."
grep -l "the owner approved\|approved in chat" "$DST/publish/publish.mjs" >/dev/null 2>&1 && echo "NOTE: publish.mjs still carries the template's approval comment — replace it only after the owner's OK for THIS video."
exit 0
