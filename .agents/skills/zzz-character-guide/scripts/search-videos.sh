#!/usr/bin/env bash
# Searches YouTube and prints the results as tab-separated id, channel, view
# count and title. Use it when canna has no guide for an Agent. The upload date
# is not in the result: fetch-captions.sh writes it to the metadata file.
set -euo pipefail

if [[ $# -lt 1 ]]; then
  echo "usage: search-videos.sh <query> [count]" >&2
  exit 2
fi

query="$1"
count="${2:-15}"
scripts="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
tmp="$(mktemp -d)"
trap 'rm -rf "$tmp"' EXIT

"$scripts/yt-dlp.sh" "$tmp" --flat-playlist \
  --print "%(id)s	%(channel)s	%(view_count)s	%(title)s" \
  "ytsearch$count:$query"
