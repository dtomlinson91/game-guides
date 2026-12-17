---
name: zzz-character-guide
description: Research and write a Zenless Zone Zero (ZZZ) character guide for one Agent. The focus is a clear, accurate how-to-play section (loop, skills to use and skip, combos, advanced tips) distilled from a large kit. Also covers synergies with other Agents (generic needs, and each hard synergy in its own block), Drive Discs, stat targets and teams, from Reddit player feedback and Prydwen. Gets the captions of the canna (@cannaaaa) YouTube guide, or another popular video, with the youtube skill into zenless-zone-zero/captions/<agent>/. Use whenever the user asks for a ZZZ or Zenless character or Agent guide, how to play or build an Agent, the rotation, combos, synergies, discs, stats or teams of an Agent, or the captions of a ZZZ YouTube guide.
---

# Zenless Zone Zero character guide

A character guide has one main job: to show how to play the Agent, simply and
accurately. Zenless Zone Zero has a high skill ceiling, and a kit page is hard
to read. Remielle's kit lists 15 skills, but her loop is four steps. The guide
must find that loop and the details that make it work, and present them so
that a player can use them mid-session.

The guide also covers synergies with other Agents, Drive Discs, stat
targets and teams. For these, Reddit is a main source, next to Prydwen,
because it shows what players find in practice.

The guide is generic: a reader must be able to use it with the Agents they
own. A synergy that any Agent of a given type can give stays generic. A hard
synergy with one named Agent goes in its own block, marked so that the reader
sees at once that it needs that Agent.

| Part | Main sources | Reference |
| --- | --- | --- |
| How to play | canna video, Prydwen review, Reddit, kit text as a check | [how-to-play.md](references/how-to-play.md) |
| Drive Discs, stat targets | Reddit, Prydwen, kit text | [research.md](references/research.md) |
| Synergies | Kit text of the Agent and each partner, Prydwen ranked teams, Reddit | [synergies.md](references/synergies.md) |
| Teams | Prydwen ranked teams, Reddit, canna team test | [research.md](references/research.md) |
| Layout | | [guide-template.md](references/guide-template.md) |

No source is the only one for a part. Use all of them, and say in the guide
where they disagree.

## Read first

1. The root `AGENTS.md`: the research rules for every guide.
2. `docs/WRITING.md`: the format, the voice and the citations of a guide.
3. `zenless-zone-zero/AGENTS.md`: the sources, the traps and the terms of the
   game.
4. `zenless-zone-zero/SOURCES.md`: the guides that exist and their sources.
5. The four files in `references/`.
6. One recent guide in `zenless-zone-zero/agents/`, such as `dialyn.md` or
   `ye-shunguang.md`, to see the depth, the table layout and the `## Sources`
   blocks.
7. Before step 4, the `youtube` skill: `.agents/skills/youtube/SKILL.md` and
   its two files in `references/`.

Read each file in full. Do not combine them into one shell command or cut
lines from them: a truncated tool result drops the rules in the middle.

## Requirements

- The `youtube` skill, installed in this repo at `.agents/skills/youtube/`
  (`skills-lock.json` records the version). Its scripts run yt-dlp in Docker,
  so Docker must run.
- Run every script from the repo root.

## The method

### 1. Choose the slug and the files

Use the slug of the Agent's Prydwen page, for example `remielle` for
`prydwen.gg/zenless/characters/remielle`.

- The guide: `zenless-zone-zero/agents/<slug>.md`, unless the user names
  another file.
- The captions: `zenless-zone-zero/captions/<slug>/`.

If a guide for the Agent exists, update it. Do not write a second one.

### 2. Write the research questions

Copy the questions in [research.md](references/research.md) into your notes,
and add the questions that the kit raises. The guide must answer each one, or
say that no source answered it.

### 3. Read Prydwen

Scrape the Agent's Prydwen page. It holds the kit text, the review, the build,
the stat targets and the ranked teams.

- Read the update tracker first. The review, the build and the teams each
  have their own patch.
- Get the team names with the CSS extractor in
  [research.md](references/research.md#prydwen). A plaintext scrape loses
  them.

### 4. Get the videos

**Look in the repo first.** `zenless-zone-zero/captions/<slug>/` holds three
files for each video:

| File | Contents |
| --- | --- |
| `<date>-<id>.meta.json` | Title, channel, upload date, length, URL and chapters |
| `<date>-<id>.<lang>.vtt` | The captions from YouTube, unchanged |
| `<date>-<id>.md` | The transcript: one paragraph for each minute, each with a timestamp link, under the chapter headings |

If a newer video exists, get it too. Do not delete the old captions.

The `youtube` skill does the search, the comparison and the download. Its
scripts are in `.agents/skills/youtube/scripts/`. This step gives the ZZZ
inputs and rules.

**Find canna's videos:**

```bash
.agents/skills/youtube/scripts/channel-videos.sh @cannaaaa > <scratch>/canna.jsonl
grep -i "zenless" <scratch>/canna.jsonl | grep -iE "guide to <name regex>|every <name regex> team"
```

Write `<name regex>` loosely, because canna does not always spell a name the
way Prydwen does. For Yixuan, canna writes "Yi Xuan", so use `yi ?xuan`.

The script prints one JSON line for each video, newest first, with its ID and
title. Put the list in your scratch folder, not in the repo. Then run
`.agents/skills/youtube/scripts/video-info.sh` on the matches for their upload
dates.

- Only about a third of the channel is about Zenless Zone Zero. Keep only
  titles that contain "Zenless Zone Zero".
- Match `Guide to <name>` or `EVERY <name> Team`, not the name alone. Many
  titles name another Agent in the hook, for example "IS SHE BETTER THAN
  MIYABI?! The BEST Guide to Promeia".
- The channel uses three kinds of title for one Agent:

  | Title | Video |
  | --- | --- |
  | `The BEST Guide to <name>` or `The ULTIMATE Guide to <name>` | The release guide |
  | `The BEST UPDATED Guide to <name>` | A later guide, after new teammates or a buff |
  | `I Tested EVERY <name> Team`, `I REALLY Tested EVERY ...`, `I Tried EVERY ...` | A test of each team, with results |

- Get the newest guide of either kind, and the newest team test if there is
  one. Get an older guide only when the user asks, to show what changed, or
  when the newest guide refers back to it. Yixuan's 2026 guide has a short
  kit part that refers back to her 2.0 release guide, so both were needed.
- **A partner's video can hold the newest team tests.** canna's 3.4 Ju Fufu
  guide had the newest Yixuan team tests. Save such a video in the captions
  folder of the guide that uses it, and say in `SOURCES.md` that it is a
  partner's video.
- **"UPDATED" does not mean recent.** On 2026-12-16 the newest Miyabi guide
  was "The BEST UPDATED Guide to Miyabi", uploaded on 2025-07-14 for version
  2.1, while the game was at 3.4. Tell the user the upload date and the
  version of each video you use.
- A pull guide, such as "Sunbringer vs Robin vs Kafka", compares Agents for
  the pull decision. Use it only for that question.

**If canna has no guide** for the Agent, search all of YouTube:

```bash
.agents/skills/youtube/scripts/search.sh "<name> guide zenless zone zero"
.agents/skills/youtube/scripts/search.sh "<name> guide zenless zone zero" --since year
```

Choose with the rules of the `youtube` skill and
[research.md](references/research.md#videos). Tell the user which video you
chose, and why.

**Download the captions:**

```bash
.agents/skills/youtube/scripts/fetch-captions.sh zenless-zone-zero/captions/<slug> <video-id>
```

The script saves the captions and the metadata in
`zenless-zone-zero/captions/<slug>/`, writes the transcript, and prints its
path as JSON.

- It gets the creator captions first (`en`, `en-US` or another region). Only
  if the creator wrote none does it get the auto-captions, `en-orig` and then
  `en`. The Miyabi guide had creator captions. The Remielle guide had only
  auto-captions.
- If it prints "has no captions in the language", check the ID. The script
  has no speech-to-text fallback.
- If YouTube refuses the download, update yt-dlp first. YouTube changes often,
  and an old yt-dlp is the usual cause. The `youtube` skill gives the steps.
  Make the change in `~/projects/llm-skills`, not in the installed copy in
  this repo.

**Read the transcript.** The header says if the captions are auto-generated.

- **Read the whole `.md` transcript.** Each minute is one long line of 1,000
  characters or more. Do not pipe the file through `cut`, and do not read only
  a few timestamps: that drops the second half of every minute.
- **Auto-captions get names wrong.** "Ramiel" is Remielle, "Verena" is
  Velina. Map each name with Prydwen's agent list. See the table in
  [research.md](references/research.md#auto-caption-names).
- **The video states advice, not results.** Check team and rotation claims
  against Prydwen's usage data and average scores, per rule 4 of the root
  `AGENTS.md`.
- **The upload date matters.** Advice from before a buff or a new teammate can
  be stale.
- **A number needs a second source.**

### 5. Research Reddit

Follow [research.md](references/research.md#reddit). Find the Agent's
subreddit, search it with `sort=top` or `sort=comments` and `t=all` for Drive
Discs, stat targets, teams and how to play, and read the full text of the
threads with the most comments. Do not filter a thread down to regex-matched
lines or a short slice: that drops teammate Drive Discs, Bangboo notes and
replies that use different words. Write down the counts of what the replies
agree on.

### 6. Work out how to play

Follow [how-to-play.md](references/how-to-play.md): the skill table, the
Use, Situational and Skip groups, the resource that drives the loop, the loop,
the combos, manual Chain Attack mode, the details and the common mistakes.
Assume that the reader uses manual Chain Attack mode. Keep the loop generic.
Check every step against the kit text.

### 7. Sort the synergies

Follow [synergies.md](references/synergies.md). Sort each synergy as generic
or hard, read the kit of each hard partner, and count how often each partner
appears in Prydwen's ranked teams.

### 8. Write the guide

Use [guide-template.md](references/guide-template.md) and `docs/WRITING.md`.

- Keep the exact sections and headings of `guide-template.md`, including
  `### Combos`, `### Manual Chain Attacks`, the `> [!NOTE]` block in each
  `### Hard synergy: <Agent>`, and `<details open>` groups in `## Sources`.
- Write for any reader, in the neutral guide voice.
- Cite every claim with a numbered citation. For a video, use one `## Sources`
  entry per video and list the timestamp links inside that entry, for example
  `[combos](https://youtu.be/xt6GyGycaQ4?t=447)`. Do not make a separate
  numbered source for each timestamp.
- Keep the kind of evidence visible in the prose: "players report
  `[[12]](#ref-12)`", "Prydwen's calculations `[[3]](#ref-3)`", "canna advises
  `[[7]](#ref-7)`". Do not strip the source type down to a bare number.
- Put every source conflict in the guide, with the side it follows.

### 9. Check the guide

1. Run the citation check script from `docs/WRITING.md`. It must print empty
   lists.
2. Check every `(#anchor)` link against the headers.
3. Check each loop step, combo, stat target and hard synergy against the
   kit text once more.
4. Check that the how-to-play section names no Agent as required. A named
   partner belongs in a hard synergy block.
5. Check that each held skill and each Stun combo says what to do in manual
   Chain Attack mode, where it matters.
6. Read the how-to-play section as a new player. If a step uses a term that
   the guide has not explained above it, fix that.

### 10. Record the sources

Add the guide to `zenless-zone-zero/SOURCES.md`, with the URLs that produced
it: the Prydwen page, each video with its title and captions folder, and each
Reddit thread. Note each source that failed, and why.
