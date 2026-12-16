#!/usr/bin/env bash
# Downloads the English captions and the metadata of one YouTube video into
# zenless-zone-zero/captions/<character>/, then writes a readable transcript.
# Run it from the repo root. The video is not downloaded.
set -euo pipefail

if [[ $# -ne 2 ]]; then
  echo "usage: fetch-captions.sh <agent-slug> <video-url-or-id>" >&2
  exit 2
fi

character="$1"
video="$2"
scripts="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
repo_root="$(git -C "$scripts" rev-parse --show-toplevel)"
out_dir="$repo_root/zenless-zone-zero/captions/$character"

if [[ "$video" != http* ]]; then
  video="https://www.youtube.com/watch?v=$video"
fi

# Downloads the captions of one kind and one language list. The metadata goes
# to <date>-<id>.meta.json, and the captions to <date>-<id>.<lang>.vtt.
fetch() {
  # --print-to-file adds to a file, so remove the metadata of an earlier pass.
  rm -f "$out_dir"/*-"$id".meta.json
  "$scripts/yt-dlp.sh" "$out_dir" \
    --skip-download --no-progress \
    "$1" --sub-langs "$2" --sub-format vtt \
    --print-to-file "%(.{id,title,channel,upload_date,duration_string,webpage_url,chapters})j" \
    "%(upload_date)s-%(id)s.meta.json" \
    -o "%(upload_date)s-%(id)s.%(ext)s" \
    "$video"
}

# The id is the last part of the URL. Only the files of this video count.
id="${video##*v=}"
id="${id%%&*}"
id="${id##*/}"
captions() { ls "$out_dir"/*-"$id".*.vtt 2>/dev/null | head -n 1; }

# Creator captions first. Auto-captions only when the creator wrote none:
# en-orig is the original auto-caption track, en the older name for it.
fetch --write-subs "en.*"
for lang in en-orig en; do
  [[ -n "$(captions)" ]] && break
  fetch --write-auto-subs "$lang"
done

vtt="$(captions)"
if [[ -z "$vtt" ]]; then
  echo "No English captions for $id." >&2
  exit 1
fi
name="$(basename "$vtt")"
base="$out_dir/${name%%.*}"
python3 "$scripts/captions-to-text.py" "$vtt" "$base.meta.json" "$base.md"
echo "$base.md"
