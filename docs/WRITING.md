# Writing a guide

The format and the voice of every guide in this repository.

Follow the conventions in the `doc-summary` skill when writing a guide: short
headers of two to four words, an introductory paragraph under every header, and
GitHub alerts (`> [!NOTE]`, `> [!TIP]`, `> [!IMPORTANT]`, `> [!WARNING]`,
`> [!CAUTION]`) where the reader needs to stop and read.

## Table of contents

Every guide carries a table of contents. Put it directly after the
introductory paragraph and its alerts, before the first `##` section.

- List every `##` section as an anchor link, in document order.
- Nest the `###` sections of long sections one level under their parent. Leave
  out `###` sections of short ones, so the list stays scannable.
- Do not list the table of contents itself or the page title.
- Regenerate it after any reorder or rename. Then check every `(#anchor)` in
  the file against the headers, as the reorder tip below describes.

> [!TIP]
> GitHub builds an anchor from a header by lowercasing it, dropping punctuation
> other than hyphens, and replacing spaces with hyphens. `## The Chapter 10
> warning` becomes `#the-chapter-10-warning`. A short script that compares
> every `](#...)` link against the headers catches a broken link at once.

## Guide voice

Write every guide for any reader of the knowledge base, not as a reply to the
request that produced it. A reader who never saw that request must find
nothing odd in the text.

- Do not mirror the request. No "this answers question 1", "the question you
  asked", "your six questions", or "yes, you can" as a reply.
- Cover the requester's questions as topics. A quick-reference table may list
  common questions, phrased generically: "When is grinding needed?", not
  "When should I grind?".
- Address the player neutrally. Use the imperative ("Promote at level 10") or
  describe the game ("A unit promotes at level 10"). Do not refer to the
  requester's own run, save or history.
- Recommendations are fine, but state them as advice for a type of player
  ("Normal suits a story-first run"), not as advice to one person.

## Citations

Every guide ends with a `## Sources` section, and the body cites it with
numbered markers such as `[1]` or `[3][7]`. **Every marker is a link to its
entry in the Sources list,** so a reader can click through to the URL.

- **Write a marker as `[[N]](#ref-N)`.** It renders as "[N]". Two markers
  together are `[[3]](#ref-3)[[7]](#ref-7)`.
- **Start each list entry with an anchor:**
  `3. <a id="ref-3"></a>[Page title](https://...) — what it supplied`.
- **Link to the entry, not straight to the website.** An entry can hold
  several URLs, and its note says what the source supplied.

- **Do not name a source in the body.** No "Game8 says", "the wiki's tables",
  or "Serenes Forest lists". Put a number where the name would go.
- **Keep the kind of evidence visible.** "Players report [12]" and "one
  ranking rates her C tier [9]" are fine, because the guide must still say
  when advice came from players rather than from data. See rule 4 under
  [Research](../AGENTS.md#research).
- **Disagreements still name both sides by number,** and say which one the
  guide follows: "One source says Chapter 13 [35]. The shop tables say Chapter
  9 [9]. This guide follows the shop tables."
- **Number the list in groups:** the game's own data or datamined sources
  first, then other wikis and guide sites, then community threads. Continue
  the numbering across groups. Each entry is a link with a short note on what
  it supplied. Dates on community threads only when known.
- Each group may sit in a `<details open>` block so the list can be folded.
- Before committing, check that every cited number exists in the list and
  every listed entry is cited. Also check that no bare `[N]` marker is left
  unlinked.

> [!TIP]
> This script runs all three checks. It prints empty lists when the guide is
> clean.
>
> ```python
> import re, sys
> t = open(sys.argv[1]).read()
> anchors = set(re.findall(r'<a id="(ref-\d+)"></a>', t))
> links = set(re.findall(r'\]\(#(ref-\d+)\)', t))
> print('unresolved', sorted(links - anchors))
> print('uncited', sorted(anchors - links))
> print('bare', re.findall(r'(?<!\[)\[(\d+)\](?!\()', t))
> ```
>
> To convert a guide that uses bare markers, apply
> `re.sub(r'(?<!\[)\[(\d+)\](?!\()', r'[[\1]](#ref-\1)', text)` to the body.
> In the Sources section, apply it only to prose and tables, not to the list
> numbers. Add the anchors to the list entries with
> `re.sub(r'^(\d+)\. (?!<a id)', r'\1. <a id="ref-\1"></a>', src, flags=re.M)`.

> [!NOTE]
> The guides written before 2026-09-24 name their sources inline. Convert a
> guide to numbered citations when it is next edited.

## Section order

Order sections by **how often the reader returns to them**, most frequent
first. Group related sections together, then order the groups by frequency.
The reader should not scroll past content they read once to reach content they
check every pull.

A guide the reader uses while playing falls into four bands:

1. **Act on it now** — priority lists, rotations, timings, per-pull decisions
2. **Check when something feels wrong** — the non-obvious rules, common
   failure modes, troubleshooting
3. **Check after the session** — measured rates and benchmarks to compare a log
   against
4. **Set up once** — talent or build choice, keybinds, macros, UI and tracker
   configuration, then provenance and sample notes

> [!IMPORTANT]
> Put one-time setup at the END, however important it is. Macros, keybinds and
> UI setup are read once or twice and then never again. Leading with them
> buries the lists the reader needs mid-combat.

> [!TIP]
> Moving a section can strand a cross-reference. "Described below" becomes wrong
> when the target moves above. Use an anchor link such as
> `[burst window](#the-burst-window)` rather than a direction word, then check
> every `(#anchor)` against the headers after any reorder.

> [!WARNING]
> A prerequisite explained in a section you moved to the end leaves its first
> use unexplained. Either move that explanation to where it is first needed, or
> state it in the opening paragraph. Do not leave a term defined only after the
> list that uses it.
