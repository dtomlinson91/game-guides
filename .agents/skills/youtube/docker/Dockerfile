# yt-dlp with Deno, built only from official images and PyPI.
# YouTube needs a JavaScript runtime for full support since yt-dlp 2025.11.12.
# docker-bake.hcl sets the versions, so build with docker buildx bake
ARG DENO_VERSION

FROM denoland/deno:bin-${DENO_VERSION} AS deno

FROM python:3.13-slim
ARG YTDLP_VERSION

COPY --from=deno /deno /usr/local/bin/deno
# curl-cffi lets yt-dlp impersonate a browser when YouTube asks for it.
RUN pip install --no-cache-dir "yt-dlp[default,curl-cffi]==${YTDLP_VERSION}"

# The container runs as the host user, who has no home directory in it.
ENV XDG_CACHE_HOME=/tmp/cache DENO_DIR=/tmp/deno HOME=/tmp
WORKDIR /out
ENTRYPOINT ["yt-dlp"]
