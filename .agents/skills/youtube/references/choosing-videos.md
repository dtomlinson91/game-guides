# Choose a video

Use these rules after `video-info.sh` gives the stats of the candidates. A
task or a calling skill can add its own rules, for example a preferred
channel. Its rules come first.

## Drop

- A video whose title does not name the subject.
- A Short (duration under 60 s), unless the task asks for one.
- A live stream or a past live stream (`live_status` `is_live` or `was_live`),
  unless the task asks for one. A stream is long and has no chapters.
- A video with no captions in the language (`caption_languages` and
  `auto_caption_languages` do not hold it), when the task needs a transcript.

## Compare

- **Recency first, for a subject that changes.** A game patch, a software
  version or a price makes an old video wrong. Compare `upload_date` with the
  date of the last change to the subject. Words in the title such as
  "UPDATED" or a year do not give the date. Read `upload_date`.
- **Reach: use the rates, not the total.** An old video always has more
  views. Compare `views_per_day` between videos of a similar age. Compare
  `views_per_follower` to find a video that did well for its channel. A value
  over 1 means the video reached people outside the followers.
- **Quality signals.** Each one counts for the video:
  - creator captions (`caption_languages` not empty), which spell names
    correctly
  - `chapters`, which make the transcript easy to search
  - a description with timestamps, links or a version number
  - a higher `likes_per_1k_views` than the other candidates
- **Length matches the task.** A full guide is often 10 to 30 minutes. A
  "guide in 2 minutes" video gives conclusions with no reasons.
- **Independence.** A creator that a written source credits, or that copies
  a written source, is not a second source. Prefer two creators who work
  separately when the task needs two sources.

## Report

Tell the user:

- the video chosen: title, channel, upload date and URL
- why: the rules above that decided it
- each close candidate that you rejected, and why

When no video passes the rules, say so. Do not use a stale or unrelated video
without telling the user.
