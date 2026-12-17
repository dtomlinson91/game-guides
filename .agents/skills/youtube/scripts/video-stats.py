#!/usr/bin/env python3
"""Turn the yt-dlp metadata of videos into one compact JSON line for each video.

Reads JSON lines from stdin, one for each video, as video-info.sh prints them.
Writes JSON lines to stdout with the fields an agent needs to compare videos:
the counts, the upload date, the age, the rates and the caption languages.

Usage: video-stats.py [--today YYYY-MM-DD] < metadata.jsonl
"""

import argparse
import datetime
import json
import sys


def caption_languages(subtitles: dict | None) -> list[str]:
    """Return the languages of the creator captions.

    Args:
        subtitles (dict | None): The `subtitles` field of the yt-dlp metadata.

    Returns:
        list[str]: The language codes, sorted, without the live chat replay.
    """
    return sorted(lang for lang in (subtitles or {}) if lang != "live_chat")


def auto_caption_languages(automatic_captions: dict | None) -> list[str]:
    """Return the languages of the original auto-caption tracks.

    YouTube translates each auto-caption track into many languages. Only an
    original track has a code that ends in `-orig`. A video with dubbed audio
    has one original track for each audio language.

    Args:
        automatic_captions (dict | None): The `automatic_captions` field of the yt-dlp metadata.

    Returns:
        list[str]: The language codes, sorted. Empty when the video has no auto-captions.
    """
    return sorted(lang.removesuffix("-orig") for lang in automatic_captions or {} if lang.endswith("-orig"))


def stamp(seconds: float) -> str:
    """Return a time in the form m:ss, or h:mm:ss from one hour.

    Args:
        seconds (float): The time in seconds from the start of the video.

    Returns:
        str: The formatted time.
    """
    s = int(seconds)
    if s >= 3600:
        return f"{s // 3600}:{s % 3600 // 60:02d}:{s % 60:02d}"
    return f"{s // 60}:{s % 60:02d}"


def ratio(count: int | None, base: int | float | None, scale: int = 1) -> float | None:
    """Return count / base * scale, rounded to two decimals.

    Args:
        count (int | None): The numerator, for example a view count.
        base (int | float | None): The denominator, for example the age in days.
        scale (int): The factor to apply, for example 1000 for a rate per 1,000.

    Returns:
        float | None: The rate, or None when a value is missing or the base is 0.
    """
    if count is None or not base:
        return None
    return round(count / base * scale, 2)


def summarize(meta: dict, today: datetime.date) -> dict:
    """Return the compact record of one video.

    Args:
        meta (dict): The yt-dlp metadata of the video.
        today (datetime.date): The date from which to count the age of the video.

    Returns:
        dict: The record. A field is None when YouTube does not give the value.
    """
    upload = meta.get("upload_date")
    date = age = None
    if upload and len(upload) == 8:
        day = datetime.date(int(upload[:4]), int(upload[4:6]), int(upload[6:]))
        date = day.isoformat()
        # a video from today counts as one day old, so that the rate stays finite
        age = max((today - day).days, 1)
    views = meta.get("view_count")
    return {
        "id": meta.get("id"),
        "title": meta.get("title"),
        "channel": meta.get("channel"),
        "channel_id": meta.get("channel_id"),
        "channel_follower_count": meta.get("channel_follower_count"),
        "upload_date": date,
        "age_days": age,
        "duration": meta.get("duration"),
        "duration_string": meta.get("duration_string"),
        "view_count": views,
        "views_per_day": ratio(views, age),
        "views_per_follower": ratio(views, meta.get("channel_follower_count")),
        "like_count": meta.get("like_count"),
        "likes_per_1k_views": ratio(meta.get("like_count"), views, 1000),
        "comment_count": meta.get("comment_count"),
        "live_status": meta.get("live_status"),
        "availability": meta.get("availability"),
        "caption_languages": caption_languages(meta.get("subtitles")),
        "auto_caption_languages": auto_caption_languages(meta.get("automatic_captions")),
        "chapters": [f"{stamp(c['start_time'])} {c['title']}" for c in meta.get("chapters") or []],
        "tags": meta.get("tags") or [],
        "url": meta.get("webpage_url"),
        "description": meta.get("description"),
    }


def main() -> None:
    parser = argparse.ArgumentParser(description=__doc__.splitlines()[0])
    parser.add_argument("--today", type=datetime.date.fromisoformat, default=datetime.date.today())
    args = parser.parse_args()
    for line in sys.stdin:
        line = line.strip()
        if not line:
            continue
        try:
            meta = json.loads(line)
        except json.JSONDecodeError:
            print(f"Skipped a line that is not JSON: {line[:80]}", file=sys.stderr)
            continue
        print(json.dumps(summarize(meta, args.today), ensure_ascii=False))


if __name__ == "__main__":
    main()
