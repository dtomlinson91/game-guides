#!/bin/bash
# prints the full stats of one or more videos as JSON lines, one line for each video
set -e

# each video is one request of about 3 s, and many requests in a row can trigger the youtube rate limit
MAX_VIDEOS=10

usage() {
  cat >&2 <<EOF
usage: video-info.sh <video-url-or-id>...

Prints one JSON line for each video: upload date, age, views, views per day,
views per follower, likes, comments, caption languages, chapters, tags and the
full description. Give at most $MAX_VIDEOS videos in one run.
EOF
  exit 2
}

[[ $# -ge 1 ]] || usage
if [[ $# -gt $MAX_VIDEOS ]]; then
  echo "Got $# videos. Give at most $MAX_VIDEOS in one run, and run the script again for the rest." >&2
  exit 2
fi

scripts="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
tmp="$(mktemp -d)"
trap 'rm -rf "$tmp"' EXIT

fields="id,title,channel,channel_id,channel_follower_count,upload_date,duration,duration_string"
fields+=",view_count,like_count,comment_count,live_status,availability,webpage_url"
fields+=",subtitles,automatic_captions,chapters,tags,description"

status=0
# -f b selects a single-file format, so yt-dlp does not warn that ffmpeg is missing
"$scripts/yt-dlp.sh" "$tmp" --skip-download --ignore-errors --no-progress -f b \
  --print "%(.{$fields})j" "$@" >"$tmp/meta.jsonl" || status=$?

python3 "$scripts/video-stats.py" <"$tmp/meta.jsonl"

found="$(grep -c . "$tmp/meta.jsonl" || true)"
if [[ $status -ne 0 ]]; then
  echo "Got the stats of $found of $# videos. The yt-dlp errors above name each video that failed." >&2
  [[ $found -gt 0 ]] || exit 1
fi
