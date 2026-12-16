#!/usr/bin/env bash
# Runs yt-dlp in Docker. Builds the image first if this Dockerfile has no
# image yet. The first argument is the host folder to mount at /out. The other
# arguments go to yt-dlp.
set -euo pipefail

if [[ $# -lt 1 ]]; then
  echo "usage: yt-dlp.sh <out-dir> [yt-dlp args...]" >&2
  exit 2
fi

skill_dir="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
dockerfile="$skill_dir/docker/Dockerfile"
version="$(sed -n 's/^ARG YTDLP_VERSION=//p' "$dockerfile")"
hash="$(shasum -a 256 "$dockerfile" | cut -c1-8)"
image="game-guides/yt-dlp:$version-$hash"

if ! docker image inspect "$image" >/dev/null 2>&1; then
  echo "Building $image" >&2
  docker build -q -t "$image" "$skill_dir/docker" >&2
fi

out_dir="$1"
shift
mkdir -p "$out_dir"
out_dir="$(cd "$out_dir" && pwd)"

exec docker run --rm --user "$(id -u):$(id -g)" -v "$out_dir:/out" "$image" "$@"
