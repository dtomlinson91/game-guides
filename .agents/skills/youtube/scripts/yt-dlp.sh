#!/bin/bash
# runs yt-dlp in docker with <out-dir> mounted at /out, and builds the image when it is missing
set -e

usage() {
  cat >&2 <<'EOF'
usage: yt-dlp.sh <out-dir> [yt-dlp args...]

Runs yt-dlp in Docker. The host folder <out-dir> is mounted at /out, the
working folder of yt-dlp. The other arguments go to yt-dlp. The first run
builds the image from docker/Dockerfile.
EOF
  exit 2
}

[[ $# -ge 1 ]] || usage

skill_dir="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
dockerfile="$skill_dir/docker/Dockerfile"
version="$(sed -n 's/^ARG YTDLP_VERSION=//p' "$dockerfile")"
hash="$(shasum -a 256 "$dockerfile" | cut -c1-8)"
# the tag changes with the yt-dlp version and the Dockerfile, so a change builds a new image
image="llm-skills/yt-dlp:$version-$hash"

if ! docker info >/dev/null 2>&1; then
  echo "Docker is not running. Start Docker, then run the script again." >&2
  exit 1
fi

if ! docker image inspect "$image" >/dev/null 2>&1; then
  echo "Building $image" >&2
  docker build -q -t "$image" "$skill_dir/docker" >&2
fi

out_dir="$1"
shift
mkdir -p "$out_dir"
out_dir="$(cd "$out_dir" && pwd)"

exec docker run --rm --user "$(id -u):$(id -g)" -v "$out_dir:/out" "$image" "$@"
