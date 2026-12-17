---
name: youtube
description: "Finds YouTube videos, compares them, and turns a video into a text transcript, with yt-dlp in Docker. Gets the stats of a known video, lists or searches the videos of one channel, or searches all of YouTube with filters for upload date and views. Returns view counts, upload dates, views per day, views per follower, likes, chapters, caption languages and descriptions, so that the agent can choose the best video. Downloads the captions of a video (creator captions first, then auto-captions) and writes a Markdown transcript with a timestamp link for each minute. Use whenever a task needs YouTube: find a video, guide or review on a subject, find the newest videos of a channel, compare videos, or get the transcript, captions or subtitles of a video to summarise or quote it. Also use for any youtube.com or youtu.be link."
---

# YouTube

Every script runs yt-dlp in Docker and prints JSON lines to stdout. Status
and errors go to stderr.

## Requirements

- Docker must run, with Buildx. The first run builds the image
  `llm-skills/yt-dlp:<version>-<hash>` with Docker Buildx Bake, from
  `docker/docker-bake.hcl`. This takes about one minute.
- `python3` must be on the host.
- `scripts/` below is the `scripts` folder of this skill, for example
  `.agents/skills/youtube/scripts/` in a project or
  `~/.agents/skills/youtube/scripts/` for a global install. Call each script by
  its full path. A script works from any folder.
- Save listings and search results in a scratch folder, not in a repo.

## Choose the route

| The task gives | Route |
| --- | --- |
| A video URL or ID | [1. Known video](#1-known-video) |
| A channel: a handle, a channel URL or a channel name | [2. Channel](#2-channel) |
| Only a subject | [3. Search all of YouTube](#3-search-all-of-youtube) |

Each route ends in the same two steps:
[Compare the candidates](#compare-the-candidates) and
[Get the transcript](#get-the-transcript).

### 1. Known video

```bash
scripts/video-info.sh <url-or-id>
```

Check the upload date and the caption languages. Then get the transcript.

### 2. Channel

Search the channel for a word in the title:

```bash
scripts/channel-videos.sh @handle --query "<words>"
```

Or list all the videos of the channel, newest first, and filter the titles:

```bash
scripts/channel-videos.sh @handle > <scratch>/channel.jsonl
grep -iE "<name regex>" <scratch>/channel.jsonl
```

- `<channel>` is a handle (`@name`), a channel ID (`UC...`) or a channel URL.
- `--tab shorts` and `--tab streams` list the Shorts and the past live streams.
  The default tab is `videos`.
- A channel search also returns videos that name the subject only in passing,
  and Shorts. Check each title.
- Use the full list when a creator can spell a name in more than one way.
  Write the regex loosely, for example `yi ?xuan`.
- A channel list rounds the view counts (19000) and gives no upload date.
  Get the exact stats with `video-info.sh`.

### 3. Search all of YouTube

```bash
scripts/search.sh "<subject> <kind of video>"
scripts/search.sh "<subject> <kind of video>" --since year
scripts/search.sh "<subject> <kind of video>" --sort views --since month
```

- Run at least two searches: one by relevance and one with `--since`. A
  search by relevance favours old videos with many views.
- `--since` takes `hour`, `today`, `week`, `month` or `year`. YouTube has no
  sort by upload date.
- `--sort views` puts the most viewed videos first. Official trailers and
  music videos often fill the top of this sort.
- Drop each result whose title does not name the subject. A search also
  returns related videos.
- Drop Shorts (a URL with `/shorts/`, or a duration under 60 s), unless the
  task asks for them.
- A search gives no upload date. Get it with `video-info.sh`.

## Compare the candidates

```bash
scripts/video-info.sh <id> <id> <id>
```

The script takes at most 10 videos in one run, about 3 s for each video. It
prints one JSON line for each video:

| Field | Contents |
| --- | --- |
| `upload_date`, `age_days` | The upload date (YYYY-MM-DD) and the days since then |
| `view_count`, `views_per_day` | The exact views, and the views divided by the age |
| `channel_follower_count`, `views_per_follower` | The followers of the channel, and the views divided by them |
| `like_count`, `likes_per_1k_views`, `comment_count` | Likes and comments. A field is null when the creator hides it |
| `duration`, `duration_string` | The length in seconds, and as text |
| `caption_languages` | The languages of the creator captions |
| `auto_caption_languages` | The languages of the original auto-captions. A video with dubbed audio has more than one |
| `chapters` | The chapter list, each with its start time |
| `live_status`, `availability` | For example `was_live`, `is_upcoming`, `public`, `unlisted` |
| `tags`, `description`, `url` | The full description is last |

Read [choosing-videos.md](references/choosing-videos.md) and choose. Tell the
user which video you chose, its channel, its upload date, and why.

## Get the transcript

```bash
scripts/fetch-captions.sh <out-dir> <url-or-id> [--lang <code>]
```

The video itself is not downloaded. The script writes three files to
`<out-dir>`:

| File | Contents |
| --- | --- |
| `<date>-<id>.meta.json` | Title, channel, upload date, length, URL and chapters |
| `<date>-<id>.<lang>.vtt` | The captions from YouTube, unchanged |
| `<date>-<id>.md` | The transcript: one paragraph for each minute, each with a timestamp link, under the chapter headings |

It prints one JSON line with the paths and the `kind` of captions, `creator`
or `auto`. The order is:

1. Creator captions in the language, in any region (`en`, `en-US`, `en-GB`).
2. The original auto-captions (`en-orig`).
3. The auto-captions `en`.

The default language is `en`. Before you read the transcript, read
[captions.md](references/captions.md).

**Read the whole transcript with your file read tool.** A 25-minute video
gives about 33,000 characters. Do not read it with `head`, `cut` or `grep`,
and do not stop at the part that seems to answer the task. Later chapters
often correct or qualify the early ones.

## Errors

| Error | Action |
| --- | --- |
| "Docker is not running" | Start Docker, or ask the user to start it. |
| "has no captions in the language" | Check `caption_languages` and `auto_caption_languages` with `video-info.sh`. The skill has no speech-to-text fallback. |
| "This video is unavailable" or "Private video" | Check the ID. `video-info.sh` still prints the other videos. |
| "Sign in to confirm", HTTP 403, or another request error | Update yt-dlp. YouTube changes often, and an old yt-dlp is the usual cause. |

## Update yt-dlp

1. Find the newest version:
   `docker run --rm --entrypoint pip python:3.13-slim index versions yt-dlp`.
2. Change the `default` of the variable `YTDLP_VERSION` in
   `docker/docker-bake.hcl` in the llm-skills repo, not in an installed copy.
3. Install the skill again and run any script. The image tag holds the version
   and a hash of the Dockerfile and the Bake file, so the script builds the new
   image.
4. Remove the old image. `docker images llm-skills/yt-dlp` lists the tags.

Deno is pinned in the same way, with the variable `DENO_VERSION`. yt-dlp needs
Deno 2.3 or later to solve the YouTube JavaScript challenges.

To build the image by hand, run `docker buildx bake` in `docker/`. It tags the
image `llm-skills/yt-dlp:dev`, which the scripts do not use.

## Scripts

| Script | Does |
| --- | --- |
| `scripts/video-info.sh <video>...` | Prints the full stats of up to 10 videos |
| `scripts/channel-videos.sh <channel> [--query] [--tab] [--limit]` | Lists or searches the videos of one channel |
| `scripts/search.sh <query> [--limit] [--sort] [--since]` | Searches all of YouTube |
| `scripts/fetch-captions.sh <out-dir> <video> [--lang]` | Downloads the captions and metadata of one video, and writes the transcript |
| `scripts/yt-dlp.sh <out-dir> [args]` | Runs yt-dlp in Docker with `<out-dir>` at `/out`, for a task that the other scripts do not cover |
| `scripts/video-stats.py` | Used by `video-info.sh`. Turns the yt-dlp metadata into the compact JSON |
| `scripts/captions-to-text.py <vtt> <meta> <out>` | Used by `fetch-captions.sh`. Writes the transcript |
