#!/bin/bash
# runs yt-dlp in docker with <out-dir> mounted at /out, and builds the image when it is missing
set -e

usage() {
  cat >&2 <<'EOF'
usage: yt-dlp.sh <out-dir> [yt-dlp args...]

Runs yt-dlp in Docker. The host folder <out-dir> is mounted at /out, the
working folder of yt-dlp. The other arguments go to yt-dlp. The first run
builds the image with Docker Buildx Bake from docker/docker-bake.hcl.
EOF
  exit 2
}

[[ $# -ge 1 ]] || usage

skill_dir="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
docker_dir="$skill_dir/docker"
bake_file="$docker_dir/docker-bake.hcl"
version="$(sed -n '/^variable "YTDLP_VERSION"/,/^}/s/^ *default *= *"\(.*\)"$/\1/p' "$bake_file")"
if [[ -z "$version" ]]; then
  echo "No YTDLP_VERSION default in $bake_file." >&2
  exit 1
fi
hash="$(cat "$docker_dir/Dockerfile" "$bake_file" | shasum -a 256 | cut -c1-8)"
# the tag changes with the yt-dlp version and the build files, so a change builds a new image
tag="$version-$hash"
image="llm-skills/yt-dlp:$tag"

if ! docker info >/dev/null 2>&1; then
  echo "Docker is not running. Start Docker, then run the script again." >&2
  exit 1
fi

if ! docker image inspect "$image" >/dev/null 2>&1; then
  echo "Building $image" >&2
  if ! (cd "$docker_dir" && IMAGE_TAG="$tag" docker buildx bake --progress quiet app) >&2; then
    echo "Docker Buildx Bake could not build $image. Read the build output above." >&2
    exit 1
  fi
fi

out_dir="$1"
shift
mkdir -p "$out_dir"
out_dir="$(cd "$out_dir" && pwd)"

exec docker run --rm --user "$(id -u):$(id -g)" -v "$out_dir:/out" "$image" "$@"
