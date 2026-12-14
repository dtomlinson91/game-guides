# World of Warcraft

Guides live in `world-of-warcraft/`, with class rotations under
`world-of-warcraft/rotations/`. Name the expansion, patch and season in
every guide, because a rotation can change completely between seasons. As of
2026-09, this is Midnight, patch 12.1, Season 2.

> [!IMPORTANT]
> **To build or update a class rotation guide, use the `wow-rotation-guide`
> skill** in `.claude/skills/wow-rotation-guide/`. It holds the interactive
> intake, the full Warcraft Logs query cookbook, and the six analysis traps that
> produce confident wrong numbers. Do not rebuild that method from scratch.

> [!IMPORTANT]
> **To find the trash and boss abilities that need a tank defensive, use the
> `wow-mplus-tank-busters` skill** in `.claude/skills/wow-mplus-tank-busters/`.
> It holds the per-dungeon procedure, the analysis scripts and thirteen traps.
> Run it again for each new season. Its "Stacking debuffs" rule applies to
> every tank-death analysis too: read the `Debuffs` events on the tank and
> count the stacks before blaming defensives.

## Guide records

After work on a guide, update its record. Add a new guide to the same file.

| Guide | Folder | Record |
| --- | --- | --- |
| Class rotation | `rotations/` | [`rotations/SOURCES.md`](rotations/SOURCES.md) |
| Log review of one player's run | `character-performance/` | [`character-performance/SOURCES.md`](character-performance/SOURCES.md), which also gives the file name |
| A whole Mythic+ season | `mythic-plus/` | [`mythic-plus/SOURCES.md`](mythic-plus/SOURCES.md) |
| General tank macros | `tanking-macros.md` | [`SOURCES.md`](SOURCES.md) |

## Research sources

A starting point, not an exclusive one.

| Source | Good for |
| --- | --- |
| `wowhead.com/spell=<id>` | **The authority on any number.** Live tooltip text, effect values, and a changelog showing every past tuning pass. Check here before quoting a percentage |
| `icy-veins.com/wow/` | Written rotation and cooldown guides. Explicit maintenance lists, ramp sequences, and log-uptime targets. Usually the most current written source |
| `wowhead.com/guide/classes/` | Rotation guides with the reasoning spelled out. Good "explain why" sections |
| `method.gg/guides/` | Independent cross-check. Structured by playstyle. Known to carry stale tuning values |
| **Warcraft Logs MCP server** | **The best source for anything about real play.** Reaches the WCL v2 API directly. Real cast counts, healing by ability, buff uptimes, targeting, and raw event streams from actual pulls. See below |
| `archon.gg/wow/builds/` | Log-derived talent, gear and stat-priority data. Aggregated, so it shows what most players run, not what one player did |
| `maxroll.gg/wow/class-guides/` | Alternative written guides. Check the patch number, they lag |
| Official patch notes | Balance changes and new mechanics |

## Warcraft Logs

A Warcraft Logs MCP server is configured for this repository. It is the highest
value source available for any question about how a spec is actually played,
because it reports what real players pressed rather than what a guide says to
press.

> [!CAUTION]
> **This repository is public. Never put credentials in a tracked file.**
> `.mcp.json`, `.codex/config.toml` and `.agents/mcp_config.json` read the
> Warcraft Logs client from the environment variables `WCL_CLIENT_ID` and
> `WCL_CLIENT_SECRET`. If the MCP server fails to authenticate, check that the
> agent was started from a shell that has them.

| Tool | Returns |
| --- | --- |
| `wcl_get_fights` | Every pull in a report. Fight IDs, boss names, kill or wipe, difficulty, time bounds |
| `wcl_get_player_info` | The roster. Actor IDs, names, class, spec, role. Call this first to map a name to the `sourceID` every other tool needs |
| `wcl_get_table` | The workhorse. Aggregated views: `healing`, `casts`, `damage-taken`, `buffs`, `deaths`, `resources`, and more |
| `wcl_get_events` | Raw event streams. Use for cast sequences, combos, and anything needing exact timestamps |
| `wcl_graphql` | Escape hatch. The only route that accepts a **time window**, which `wcl_get_table` does not |
| `wcl_get_rate_limit` | Points spent this hour. Budget was 18,000 per hour on 2026-09-30. Other tools that use the same client spend the same budget |

**Timestamps are report-relative milliseconds, not fight-relative.** Read the
fight `startTime` from `wcl_get_fights` and add your offset to it. A window
starting at 0 silently returns data from before the pull.

`wcl_get_table` does not accept a time window. Only `wcl_graphql` does, using
`table(fightIDs: [..], dataType: .., sourceID: .., startTime: .., endTime: ..)`.
The `wow-rotation-guide` skill's cookbook has the full query.

> [!TIP]
> Results are large. A healing table for one fight runs to 370 KB and is
> written to a file rather than returned. Parse it with `python3` through Bash
> and print only the rows you need. A GraphQL result file is sometimes a JSON
> list whose first element holds the real JSON in a `.text` field, so parse
> defensively.

> [!IMPORTANT]
> **Compare inside a fair window.** If one player died, bound every query at
> the death timestamp. Otherwise the survivor's extra minutes read as skill.
> Check `activeTime` against fight duration too. A player at 77% active time
> has a different problem from one who is casting the wrong spells.

> [!WARNING]
> The **website** still cannot be scraped. `/zone/rankings/`,
> `/zone/statistics/` and their filtered variants return an empty body with no
> error, because the pages render client-side. That is a separate route from
> the MCP server, which works. Use the MCP server for report data, and
> `archon.gg` for aggregated ranking data.

> [!CAUTION]
> Written guides carry stale tuning numbers. Confirm every percentage against
> the Wowhead spell page. The spell page changelog also shows the direction of
> travel, which tells you whether a value is mid-nerf.

## Reddit sources

Reddit carries the player-level detail that guide sites omit.

- **`r/wow`** — broad and noisy. Best for how a spec *feels* and for common
  complaints, not for rotation detail.
- **`r/CompetitiveWoW`** — high-end raid and Mythic+ discussion. The best
  subreddit for mechanical questions.
- **`r/wownoob`** — surprisingly good. Long, patient answers explaining a spec
  from first principles.
- **`r/worldofpvp`** — PvP only. Its rotation advice does not transfer to PvE.
- **`r/wowguilds`** — recruitment. No mechanical content, filter it out.

> [!NOTE]
> Reddit is thin on current-season raid content for any single spec. Threads
> confirm the shape of a playstyle, but the rotation detail comes from the
> guide sites. Say which is which in the guide rather than implying players
> supplied advice that came from a guide site.

## Terminology

Terms that appear across every guide and are worth using consistently.

- **Spec** — the specialisation, such as Restoration. Name it with the class.
- **Hero talent** — the second talent tree, chosen per spec. Restoration Druid
  picks Keeper of the Grove or Wildstalker.
- **Apex talent** — a Midnight addition. A spec talent node taking up to 4
  points, each point adding a separate effect.
- **HoT / DoT** — heal or damage over time.
- **Pandemic** — refreshing a HoT or DoT during its last 30% carries the
  remaining duration over. No duration is lost.
- **GCD** — global cooldown. An ability that is off the GCD costs no time.
- **Ramp** — casting setup spells before damage lands, rather than reacting.
- **Endgame modes** — raid, Mythic+ (`M+`), and Delves. A spec can be strong in
  one and weak in another, so always name the mode.
- **Tier set** — the seasonal armour bonus, quoted as 2-piece and 4-piece.
