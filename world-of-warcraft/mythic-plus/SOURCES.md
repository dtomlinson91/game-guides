# Mythic+ reference

Guides that cover a whole Mythic+ season rather than one spec. They live in
`world-of-warcraft/mythic-plus/`.

## Tank busters

[`world-of-warcraft/mythic-plus/season-2-tank-busters.md`](season-2-tank-busters.md)
— the trash and boss abilities in all 8 Season 2 dungeons that hit the tank
hard enough at key 20+ to need a major defensive. Each entry gives the mob,
the cast ID to alert on, the cast time, the cadence, raw damage as a
percentage of maximum health, and the damage taken with and without a major
defensive. Also covers damage amplifiers, heavy group damage on bosses, full
measurements and the method. **Written 2026-10-03 from 64 timed Guardian Druid
keys at levels 20 to 22**, built with the `wow-mplus-tank-busters` skill. A
key 19 Murder Row death to Shield Bash (`FfqQTLNA9m74hdyc`, fight 11) was the
trigger and the worked example.

Primary source: Warcraft Logs, through the MCP server. 8 runs per dungeon from
`characterRankings` with `bracket` 19, 20 and 21, taken from the middle of
each list. The run codes are in the guide's Sources list. The raw files,
per-dungeon reports and JSON were in the session scratchpad, not in the repo.

Live spell values: nether tooltips for every cast ID, linked per dungeon in
the guide's Sources list.

> [!TIP]
> **`target.name` filters `DamageTaken` to one player.** `targetID` and
> `target.id = X` do not. With `filterExpression: "ability.id != 1 and
> target.name = '<tank>'"`, a whole key fits in one page of about 2,000
> events, and a full 8-dungeon season cost under 4,000 points.

> [!TIP]
> A small `events` result comes back inline. Adding `masterData { abilities {
> gameID name } }` to the query makes it large enough to save to a file, so
> parallel agents can copy it by exact path instead of retyping it.

Sources that failed:

- Nether tooltips for Thundering Storm (1299273) returned empty nested links.
  Poison Spear Volley's tooltip shows a placeholder damage of 35.
- `Resurrects` is not a valid `EventDataType`, so the query fails.
- The first version of the script split channels and missed second damage IDs.
  Both are fixed in the skill's script, and both are in its traps list.

> [!CAUTION]
> Only 2 tanks died on trash in 64 keys and none on a boss. "Lethal" in the
> guide is mostly inferred from raw size. The sample holds timed keys from
> mid-ranked tanks, so it under-represents failure.

**Updated 2026-10-04** with a "Stacking debuffs" section. The trigger: the key
19 Shield Bash death came at 5 stacks, because the Bribed Guard and Captain in
the first pack re-apply one shared 20 s debuff every 6 to 17 s. A tank's key
22 recording (Pjdruid) shows the answer: an external at 4 stacks, then kill the
Captain. The section gives the overlap rule (casters needed = floor(cadence ÷
duration) + 1), a pull-dependent table, melee stacks and boss stacks. It
added Tectonic Strike and Shred Defense to the trash tables, and corrected
Stormslam: it never stacked in 63 casts, because it is Magic and is removed.

- Data: one `Debuffs` query per key on the same 64 keys,
  `filterExpression: "target.name = '<tank>'"`, batched 8 keys per query.
  About 1 point per key. Analysed with the skill's new `scripts/debuffs.py`.
- New tooltips: Tectonic Strike (1305225), Shred Defense (1233535), Cold Claws
  (1305234), Stormslam debuff (381515), Shredding Claws (1238247), Shred Armor
  (1311695). Glaive Toss (1295035) and Fel Missiles (1216571) returned empty
  bodies.
- The key 22 recording has no public link in the guide's Sources. Add one if
  it is found.

> [!TIP]
> The log credits every stack of a shared debuff to its first caster. To find
> who cast each stack, match the debuff event to the enemy hit at the same
> millisecond. `debuffs.py` does this.
