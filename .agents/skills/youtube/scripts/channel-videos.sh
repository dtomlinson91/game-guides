#!/bin/bash
# lists or searches the videos of one youtube channel as JSON lines
set -e

# a channel search can return hundreds of videos, and youtube puts the best matches first
QUERY_LIMIT=30

usage() {
  cat >&2 <<EOF
usage: channel-videos.sh <channel> [--query <text>] [--tab videos|shorts|streams] [--limit <n>]

<channel> is a handle (@name), a channel ID (UC...) or a channel URL.

Without --query, lists the videos of the tab, newest first (default tab:
videos, default limit: all). With --query, searches the channel and lists the
results in the order of YouTube (default limit: $QUERY_LIMIT).

Prints one JSON line for each video: id, title, view_count, duration and url.
A channel list rounds the view counts, for example 19000. It gives no upload
date. Run video-info.sh for the exact stats.
EOF
  exit 2
}

[[ $# -ge 1 ]] || usage
channel="$1"
shift
query=""
tab="videos"
limit=""
while [[ $# -gt 0 ]]; do
  case "$1" in
    --query) query="${2:?--query needs a value}"; shift 2 ;;
    --tab) tab="${2:?--tab needs a value}"; shift 2 ;;
    --limit) limit="${2:?--limit needs a value}"; shift 2 ;;
    *) echo "Unknown argument: $1" >&2; usage ;;
  esac
done

case "$tab" in
  videos|shorts|streams) ;;
  *) echo "--tab must be videos, shorts or streams, not $tab." >&2; exit 2 ;;
esac
if [[ -n "$limit" && ! "$limit" =~ ^[1-9][0-9]*$ ]]; then
  echo "--limit must be a positive number, not $limit." >&2
  exit 2
fi

case "$channel" in
  http*) base="$channel" ;;
  @*) base="https://www.youtube.com/$channel" ;;
  UC*) base="https://www.youtube.com/channel/$channel" ;;
  *) base="https://www.youtube.com/@$channel" ;;
esac
# remove a tab or a search from the end of the URL, so that the script can add its own
base="${base%%\?*}"
base="${base%/}"
base="$(sed -E 's#/(videos|shorts|streams|featured|playlists|search|about)$##' <<<"$base")"

if [[ -n "$query" ]]; then
  encoded="$(python3 -c 'import sys, urllib.parse; print(urllib.parse.quote_plus(sys.argv[1]))' "$query")"
  url="$base/search?query=$encoded"
  limit="${limit:-$QUERY_LIMIT}"
else
  url="$base/$tab"
fi

scripts="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
tmp="$(mktemp -d)"
trap 'rm -rf "$tmp"' EXIT

args=(--flat-playlist --ignore-errors --print "%(.{id,title,view_count,duration,url})j")
[[ -z "$limit" ]] || args+=(--playlist-end "$limit")

if ! "$scripts/yt-dlp.sh" "$tmp" "${args[@]}" "$url"; then
  echo "yt-dlp could not read $url. Check the channel handle or ID." >&2
  exit 1
fi
