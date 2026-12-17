#!/bin/bash
# downloads the captions and metadata of one video into <out-dir> and writes a markdown transcript
set -e

usage() {
  cat >&2 <<'EOF'
usage: fetch-captions.sh <out-dir> <video-url-or-id> [--lang <code>]

Downloads the captions of one video (default language: en) and its metadata,
and writes a Markdown transcript. The video itself is not downloaded. Files in
<out-dir>:

  <date>-<id>.meta.json    title, channel, upload date, length, URL, chapters
  <date>-<id>.<lang>.vtt   the captions from YouTube, unchanged
  <date>-<id>.md           the transcript

Order: creator captions in the language (any region, for example en-US), then
the original auto-captions (<lang>-orig), then the auto-captions <lang>.

Prints one JSON line: transcript, captions, meta and kind (creator or auto).
EOF
  exit 2
}

[[ $# -ge 2 ]] || usage
out_dir="$1"
video="$2"
shift 2
lang="en"
while [[ $# -gt 0 ]]; do
  case "$1" in
    --lang) lang="${2:?--lang needs a value}"; shift 2 ;;
    *) echo "Unknown argument: $1" >&2; usage ;;
  esac
done

scripts="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
mkdir -p "$out_dir"
out_dir="$(cd "$out_dir" && pwd)"

case "$video" in
  http*) id="$(python3 -c '
import sys, urllib.parse
u = urllib.parse.urlparse(sys.argv[1])
q = urllib.parse.parse_qs(u.query).get("v")
print(q[0] if q else u.path.rstrip("/").split("/")[-1])
' "$video")" ;;
  *) id="$video"; video="https://www.youtube.com/watch?v=$id" ;;
esac

# downloads one kind of captions and the metadata, with the yt-dlp progress on stderr to keep stdout for the JSON result
fetch() {
  # --print-to-file appends, so remove the metadata of an earlier pass
  rm -f "$out_dir"/*-"$id".meta.json
  # youtube does not always offer format b, and yt-dlp then stops before it writes the captions
  "$scripts/yt-dlp.sh" "$out_dir" \
    --skip-download --no-progress -f b --ignore-no-formats-error \
    "$1" --sub-langs "$2" --sub-format vtt \
    --print-to-file "%(.{id,title,channel,upload_date,duration_string,webpage_url,chapters})j" \
    "%(upload_date)s-%(id)s.meta.json" \
    -o "%(upload_date)s-%(id)s.%(ext)s" \
    "$video" >&2
}

captions() { ls "$out_dir"/*-"$id".*.vtt 2>/dev/null | head -n 1; }

kind="creator"
if ! fetch --write-subs "$lang(-.*)?"; then
  echo "yt-dlp could not read $video. Check the video ID. If the ID is correct, update yt-dlp (see SKILL.md)." >&2
  exit 1
fi
for auto in "$lang-orig" "$lang"; do
  [[ -z "$(captions)" ]] || break
  kind="auto"
  fetch --write-auto-subs "$auto"
done

vtt="$(captions)"
if [[ -z "$vtt" ]]; then
  echo "The video $id has no captions in the language $lang. Check the language with video-info.sh." >&2
  exit 1
fi
name="$(basename "$vtt")"
base="$out_dir/${name%%.*}"
python3 "$scripts/captions-to-text.py" "$vtt" "$base.meta.json" "$base.md"
python3 -c 'import json, sys; print(json.dumps(dict(zip(["transcript", "captions", "meta", "kind"], sys.argv[1:]))))' \
  "$base.md" "$vtt" "$base.meta.json" "$kind"
