# yt-dlp needs Deno 2.3 or later to solve the YouTube JavaScript challenges
variable "DENO_VERSION" {
  default = "2.9.9"
}

variable "YTDLP_VERSION" {
  default = "2026.12.12"
}

# scripts/yt-dlp.sh sets the tag from the yt-dlp version and a hash of the build files
variable "IMAGE_TAG" {
  default = "dev"
}

group "default" {
  targets = ["app"]
}

target "_base" {
  context    = "."
  dockerfile = "Dockerfile"
}

target "app" {
  inherits = ["_base"]
  tags     = ["llm-skills/yt-dlp:${IMAGE_TAG}"]
  output   = ["type=docker"]
  args = {
    DENO_VERSION  = DENO_VERSION
    YTDLP_VERSION = YTDLP_VERSION
  }
}
