# Game guides

A personal knowledge base of game guides, written as GitHub-style markdown.
One directory per game, one file per subject.

```
<game-slug>/<subject-slug>.md
<game-slug>/<category>/<subject-slug>.md   # when a game has many of one kind
```

## Read before you work

Codex and Antigravity load only the rule files from the root down to the folder
where the session starts. Read the files of this table yourself.

| Work | Read first |
| --- | --- |
| Any work in a game folder | The `AGENTS.md` of that folder: its sources, its terms and its traps |
| Write or edit a guide | [`docs/WRITING.md`](docs/WRITING.md): table of contents, voice, citations and section order |
| Research for a guide | [Research](#research), and the `SOURCES.md` next to the guide |
| `fire-emblem-three-houses/route-planner/` | The `AGENTS.md` and the `SPEC.md` in that folder |

**After work on a guide, update its section in `SOURCES.md`.** The file is in the
folder of the guide. For `world-of-warcraft/`, the `AGENTS.md` there says which
`SOURCES.md` to use.

## Research

Applies to every game in this repository. Read this before starting any guide.

**Start from the game folder.** Its `AGENTS.md` holds a source table for
the game, and `SOURCES.md` a record of every guide already written with the exact
URLs that produced it. If a related guide exists, its source list is a working
set of URLs that returned useful content. Reuse it rather than searching again.

Every list in these files is a **starting point, not an exhaustive or exclusive
list**. Search for better sources whenever the recorded ones do not answer the
question.

**Record what you used.** After writing a guide, add it to its `SOURCES.md`
with a one-line outline and the URLs that produced it. Note any source
that failed, and why. This is the part that saves the next agent time, so do it
even when the sources were the obvious ones.

Five rules hold across every game:

1. **Research the subject. Do not answer from memory.** These games change with
   every patch. Damage values, tier placements, and recommended builds go stale
   within a version or two.
2. **Prefer two independent sources for any number.** Prefer a source that
   shows its working over one that only states a conclusion.
3. **Prefer the game's own data over a written guide for any value.** Written
   guides lag behind balance changes. Where the game exposes a live tooltip or
   database page, check the number there and treat the guide as commentary.
4. **Prefer observed play over prescribed play.** A guide states what a player
   should do. A log states what strong players did. Where a log or telemetry
   source exists, check every rotation and priority claim against it before you
   repeat the claim in a guide.
5. **Explain how each system works, not only what to do with it.** A guide
   must leave the reader able to reason about a system they have not seen
   advice for. For every system the guide touches, research and state:
   - what it is, and what it feeds into;
   - what is **permanent** and what is **temporary**, and what belongs to the
     character against what belongs to the item or slot;
   - how often it can be used, what limits or resets it, and what it costs;
   - what can be moved, swapped or undone, and what cannot;
   - how it interacts with the other systems.

   Keep it at the level of the concept. A reader needs "inherited skills stay
   with the unit when the ring moves", not the full cost table for every
   skill. Give a short systems overview near the top of the guide, then one
   "how it works" part inside each system's section.

> [!TIP]
> Write these as explicit research questions before searching: "does X stay
> when Y is removed", "how many times per map", "what resets it". A reader's
> confusion usually sits in exactly these questions, and guide sites rarely
> answer them directly. The Fire Emblem Engage ring questions needed a
> dedicated research pass and three extra sources to answer.

> [!CAUTION]
> Rule 4 is not theoretical. Icy Veins and Wowhead both state that a raiding
> Restoration Druid should end a fight with more Regrowth casts than
> Rejuvenation casts. A Heroic log showed the raid's top healer casting 164
> Rejuvenation to 43 Regrowth, while the player who followed the written rule
> healed 2.78 times less. A guide rule can be stale, or conditional and written
> as though it were absolute. Mark conditional advice as conditional.

> [!IMPORTANT]
> When a source disagrees with another, say so in the guide and name which one
> you followed. Do not silently pick one.

> [!TIP]
> Guide-site pages are often 200 KB or more of markup and will not fit in a
> tool result. Save the scrape to a file, then grep it for the section you
> need. The useful content usually sits well after the navigation markup.
