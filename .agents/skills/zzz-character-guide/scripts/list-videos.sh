#!/usr/bin/env bash
# Prints the videos of a YouTube channel as tab-separated id and title, newest
# first. Pipe the output to grep to find the video for one character.
set -euo pipefail

channel="${1:-https://www.youtube.com/@cannaaaa/videos}"
scripts="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
tmp="$(mktemp -d)"
trap 'rm -rf "$tmp"' EXIT

"$scripts/yt-dlp.sh" "$tmp" --flat-playlist --print "%(id)s	%(title)s" "$channel"
