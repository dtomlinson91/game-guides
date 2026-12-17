#!/bin/bash
# searches all of youtube and prints the results as JSON lines
set -e

# youtube puts the best matches first, and each result costs time when the agent compares it
DEFAULT_LIMIT=15

usage() {
  cat >&2 <<EOF
usage: search.sh <query> [--limit <n>] [--sort relevance|views] [--since hour|today|week|month|year]

Searches all of YouTube (default limit: $DEFAULT_LIMIT, default sort:
relevance). --sort views puts the most viewed videos first. --since keeps only
the videos uploaded in that period. YouTube has no sort by upload date: use
--since to find recent videos.

Prints one JSON line for each result: id, title, channel, channel_id,
view_count, duration, url and the start of the description. A search gives no
upload date. Run video-info.sh on the candidates for the dates and the stats.
EOF
  exit 2
}

[[ $# -ge 1 ]] || usage
query="$1"
shift
limit="$DEFAULT_LIMIT"
sort="relevance"
since=""
while [[ $# -gt 0 ]]; do
  case "$1" in
    --limit) limit="${2:?--limit needs a value}"; shift 2 ;;
    --sort) sort="${2:?--sort needs a value}"; shift 2 ;;
    --since) since="${2:?--since needs a value}"; shift 2 ;;
    *) echo "Unknown argument: $1" >&2; usage ;;
  esac
done

if [[ ! "$limit" =~ ^[1-9][0-9]*$ ]]; then
  echo "--limit must be a positive number, not $limit." >&2
  exit 2
fi
# the numbers are the values of the youtube search filter (the sp parameter of the results page)
case "$sort" in
  relevance) sort_code=0 ;;
  views) sort_code=3 ;;
  *) echo "--sort must be relevance or views, not $sort." >&2; exit 2 ;;
esac
case "$since" in
  "") since_code=0 ;;
  hour) since_code=1 ;;
  today) since_code=2 ;;
  week) since_code=3 ;;
  month) since_code=4 ;;
  year) since_code=5 ;;
  *) echo "--since must be hour, today, week, month or year, not $since." >&2; exit 2 ;;
esac

if [[ $sort_code -eq 0 && $since_code -eq 0 ]]; then
  url="ytsearch$limit:$query"
else
  url="$(python3 - "$query" "$sort_code" "$since_code" <<'EOF'
import base64, sys, urllib.parse
query, sort_code, since_code = sys.argv[1], int(sys.argv[2]), int(sys.argv[3])
# the filter is a protobuf message: field 1 is the sort, field 2 holds the upload date filter
data = b""
if sort_code:
    data += bytes([0x08, sort_code])
if since_code:
    data += bytes([0x12, 0x02, 0x08, since_code])
sp = urllib.parse.quote(base64.b64encode(data).decode(), safe="")
print(f"https://www.youtube.com/results?search_query={urllib.parse.quote_plus(query)}&sp={sp}")
EOF
)"
fi

scripts="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
tmp="$(mktemp -d)"
trap 'rm -rf "$tmp"' EXIT

if ! "$scripts/yt-dlp.sh" "$tmp" --flat-playlist --ignore-errors --playlist-end "$limit" \
  --print "%(.{id,title,channel,channel_id,view_count,duration,url,description})j" "$url"; then
  echo "The YouTube search failed. If the error is about the request, update yt-dlp (see SKILL.md)." >&2
  exit 1
fi
