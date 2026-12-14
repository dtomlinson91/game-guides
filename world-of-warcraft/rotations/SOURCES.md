# Class Rotations

Guides written for this game, with the sources that produced each one. Add to
this list rather than replacing it.

## Resto Druid

[`world-of-warcraft/rotations/resto-druid-raid-rotation.md`](resto-druid-raid-rotation.md)
— raid healing rotation for The Venomous Abyss. Covers the rate-based rotation,
the baseline-versus-spike model, per-boss damage profiles for all nine
encounters, a log-check list, and a gear check. **Rewritten 2026-09-06 from log
data after the guide-site version was proved wrong.**

Primary source — Warcraft Logs, through the MCP server:

- 109 ranked Restoration Druid parses across all nine encounters of zone 53,
  Heroic and Mythic, via `worldData.encounter(id).characterRankings`.
- Per-boss damage profiles from `DamageTaken` tables and per-second timelines.
- One paired comparison from the user's own log, report `t3Jg1qnxFKm9TdRD`.

Live spell values — checked against tooltips, not guides:

- <https://www.wowhead.com/spell=8936/regrowth>
- <https://www.wowhead.com/spell=207383/abundance>
- <https://www.wowhead.com/spell=1263879/natures-bounty>
- <https://www.wowhead.com/spell=1264649/intensity>

Written guides — mechanics only, priorities NOT trusted:

- <https://www.icy-veins.com/wow/restoration-druid-pve-healing-rotation-cooldowns-abilities>
- <https://www.wowhead.com/guide/classes/druid/restoration/rotation-cooldowns-pve-healer>
- <https://www.method.gg/guides/restoration-druid/playstyle-and-rotation>

Reddit — playstyle shape only, no rotation detail:

- <https://www.reddit.com/r/wownoob/comments/1s2edgz/any_tips_for_a_newbie_resto_druid_for_the/>
- <https://www.reddit.com/r/wow/comments/1vwvduq/i_have_not_been_liking_resto_druid_anymore/>

> [!CAUTION]
> Icy Veins, Wowhead and Method all state that a raiding Restoration Druid
> should cast more Regrowth than Rejuvenation. Across 109 ranked logs the
> median ratio is 1.40 and the range is 0.44 to 11.25, and within every boss
> the correlation between that ratio and healing done is zero. The guide sites
> are wrong on this. Do not reintroduce it.

> [!TIP]
> The useful metric is **Wild Growth casts per minute**. The field range across
> 109 ranked logs is 2.95 to 5.08 with per-boss medians between 4.08 and 4.53 —
> the tightest distribution in the dataset. A druid below 2.95 has a real
> problem. A druid inside the band does not, whatever their spell mix.

> [!NOTE]
> All nine encounters in this tier are constant-damage fights. There is no
> burst-shaped control in the sample, so any claim that a rotation is
> conditional on the damage profile is untested here.

## Ret Paladin

[`world-of-warcraft/rotations/ret-paladin-mplus-rotation.md`](ret-paladin-mplus-rotation.md)
— Mythic+ rotation quick reference for Season 2. Covers the single-target and
AoE priority lists, the Avenging Wrath burst window with measured offsets, a
macro set derived from the logged cast timings, a Cooldown Manager buff list,
the target-count spender swap, observed cast rates, and the buttons that are not
buttons. **Written 2026-09-11 from 24 mid-tier logs. Macros and Cooldown Manager
setup added 2026-09-12.**

Primary source — Warcraft Logs, through the MCP server:

- 24 Mythic+ keys, 3 from each of the 8 dungeons in zone 55, key level 16 to 18.
  Sampled from `worldData.encounter(id).characterRankings` pages 3, 5, 8 and 11
  to get good-but-not-top players. Sampled DPS band 217k to 389k against roughly
  458k on page 1. All five regions.
- 84 boss pulls (285 min), 151 trash pulls (324 min), 561 Avenging Wrath burst
  windows, 47,021 cast events.

Live spell values — checked against tooltips, not guides:

- <https://www.wowhead.com/spell=1306923/divine-arbiter>
- <https://www.wowhead.com/spell=1296661/paladin-retribution-12-1-class-set-4pc>
- <https://www.wowhead.com/spell=427453/hammer-of-light>
- <https://www.wowhead.com/spell=425518/lights-deliverance>
- <https://www.wowhead.com/spell=1306161> and <https://www.wowhead.com/spell=1306162>
  — the two Divine Arbiter buffs. Same name, same icon, opposite meaning.
- <https://www.wowhead.com/guide/ui/cooldown-manager-setup> — Cooldown Manager
  setup path, updated 2026-08-10 for 12.1.

Written guides — mechanics only, priorities NOT trusted:

- <https://www.icy-veins.com/wow/retribution-paladin-pve-dps-rotation-cooldowns-abilities>
- <https://www.icy-veins.com/wow/retribution-paladin-pve-dps-spec-builds-talents>
- <https://www.method.gg/guides/retribution-paladin/playstyle-and-rotation>
- <https://maxroll.gg/wow/class-guides/retribution-paladin-mythic-plus-guide>
- <https://www.wowhead.com/guide/classes/paladin/retribution/rotation>

Sources that failed:

- `archon.gg` — returned an empty body. The page renders client-side, same
  failure mode as the Warcraft Logs website.
- `wowhead.com/guide/classes/paladin/retribution/hero-talents` — loads, but is
  stale. Updated 2026-01-18 and still titled "The War Within 11.2.7".
- WCL `characterRankings` does not expose talents, so the hero talent split had
  to be derived from cast and buff signatures instead.
- A single GraphQL query with 30 aliased `table` calls times out. Batch smaller.

> [!IMPORTANT]
> Retribution's Avenging Wrath is a 60-second cooldown, not the 120 seconds its
> spell page shows. A hidden spec passive (spell 1258011) cuts it. The same
> passive changes Consecration and Divine Protection.

> [!NOTE]
> The field is 100% Herald of the Sun — 24 of 24 sampled logs, and 60 of 60 top
> ranked parses had zero Hammer of Light casts. Maxroll and Wowhead's hero
> talent page both still recommend Templar. They are stale. No Templar data
> exists in this sample, so nothing in the guide is validated for it.

> [!CAUTION]
> The patch 12.1 tier 4-piece (Divine Arbiter) reshapes the rotation, not just
> the damage. It empowers the spender you did *not* just press, which is why
> both spenders appear in both the single-target and AoE lists. A guide written
> for 4-piece is wrong for a player without it.

## Holy Paladin

[`world-of-warcraft/rotations/holy-paladin-cdm-buffs.md`](holy-paladin-cdm-buffs.md)
— which buffs to show on the in-game Cooldown Manager buff bar, and which to
hide. Covers the seven auras that change a press, the eleven that do not, the
Group Buffs raid-frame list, the Spells tab cooldown list, observed cast rates,
and four tooltip values the logs contradict. **Written 2026-09-12 from 44
Warcraft Logs parses.**

Primary source — Warcraft Logs, through the MCP server:

- 34 Mythic raid parses, zone 53, across 7 encounters. Sampled at ranks 1, 9,
  21, 41, 66 and 91 of each `characterRankings` page to span the field.
- 10 Mythic+ parses, zone 55, key level 19 to 21.
- 132 minutes of cast and buff event streams across 12 of those logs, for
  proc-consumption and cooldown-gap analysis.

Live spell values — checked against tooltips, not guides:

- <https://www.wowhead.com/spell=54149/infusion-of-light>
- <https://www.wowhead.com/spell=223819/divine-purpose>
- <https://www.wowhead.com/spell=431522/dawnlight> — the 2-charge spender tracker
- <https://www.wowhead.com/spell=447988/light-of-the-martyr> and
  <https://www.wowhead.com/spell=448087/bestow-light> — one system, not two buffs
- <https://www.wowhead.com/spell=400745/afterimage>
- <https://www.wowhead.com/spell=1296656> and <https://www.wowhead.com/spell=1296657>
  — the Holy 12.1 class set 2-piece and 4-piece
- <https://www.wowhead.com/guide/ui/cooldown-manager-setup> — 12.1 adds a Buffs
  tab with Tracked Buffs and Tracked Bars, plus a healer-only Group Buffs tab

> [!TIP]
> `nether.wowhead.com/tooltip/spell/<id>?dataEnv=1&locale=0` returns a small
> JSON blob with the spell description **and the buff tooltip** as separate
> fields. Scrape that through Bright Data instead of the 200 KB spell page. The
> `buff` field is the only place that says what an aura actually does, and two
> spells sharing a name are separated only there.

> [!IMPORTANT]
> WCL `dataType: Buffs` with **both** `sourceID` and `targetID` set to the
> player returns only self-applied auras. Without `targetID` you get every raid
> buff, flask and trinket as well, which buries the class auras. This one filter
> is what makes a buff-bar question answerable.

> [!CAUTION]
> Four Holy Paladin tooltips disagree with the logs. Infusion of Light claims a
> 10% chance and lands on 37% of Holy Shocks. Avenging Wrath claims 20 seconds
> and runs 30.0 s in all 34 logs. Divine Toll claims a 1 minute cooldown and has
> a 30.0 s floor across 179 gaps. Dawnlight names Holy Prism or Barrier of Faith
> as its trigger, and no sampled log cast either — Divine Toll preceded 190 of
> 191 applications. Measure, do not quote.

> [!NOTE]
> The raid field is 100% Herald of the Sun — 34 of 34 Mythic logs. Mythic+
> splits 6 Lightsmith to 4 Herald across 10 keys. Nothing in the guide is
> validated for Lightsmith in raid, because no such log exists in the sample.

> [!TIP]
> A buff at very high uptime with a high application rate is usually a trap, not
> a priority. Afterimage sits at 98.5% uptime and 11.4 applications per minute,
> which reads like a resource bar. The event stream shows the 20-stack removal
> at the *same millisecond* as the apply that crossed it, so no reaction is
> possible. Check the event stream before recommending any stacking buff.

## Holy Paladin — Lightsmith

[`world-of-warcraft/rotations/holy-paladin-lightsmith-mplus-rotation.md`](holy-paladin-lightsmith-mplus-rotation.md)
— Mythic+ rotation on the Lightsmith hero tree, written for a reader who knows
Herald. Covers what changes from Herald, the damage loop and the healing loop,
proc spending, the Avenging Wrath window, burst healing, cooldown gaps, a check
of the Reddit claim that Lightsmith plays for damage through Shield of the
Righteous, buttons you will not press, troubleshooting, observed rates, buffs
to track, stats and gear, talents that change buttons, and two macros.
**Written 2026-09-24 from 16 keys at level 21 to 22.** Burst healing and the
spender rule were added the same day, measured against 156 group damage
spikes.

Primary source — Warcraft Logs, through the MCP server:

- 16 Mythic+ keys, 2 from each of the 8 dungeons in zone 55, from page 1 of
  `characterRankings` with `metric: hps`. Page 1 holds keys 20 to 22 only.
- 13 distinct players, CN 9, EU 5, US 2. 494 minutes, 283 Avenging Wrath
  windows, 23,835 casts.
- Hero tree from a `table(dataType: Casts, abilityID: 432459)` query per parse.
  Holy Bulwark casts mark Lightsmith. 33 of 44 top-10 parses were Lightsmith.

Live spell values — nether tooltips, checked against the logs:

- `https://nether.wowhead.com/tooltip/spell/<id>?dataEnv=1&locale=0` for 432459,
  432472, 415091, 460822, 387178, 414193, 1271436, 275773, 1241413, 85673,
  82326, 414273, 1296656, 1296657, 31884 and 375576.
- <https://murlok.io/paladin/holy/lightsmith/m+> — top-50 talent picks and
  stats. The only source whose stat order matched the logs.

Written guides — mechanics only, priorities NOT trusted:

- <https://www.icy-veins.com/wow/holy-paladin-pve-healing-mythic-plus-tips>
- <https://www.icy-veins.com/wow/holy-paladin-pve-healing-rotation-cooldowns-abilities>
- <https://www.icy-veins.com/wow/holy-paladin-pve-healing-spec-builds-talents>
- <https://www.icy-veins.com/wow/holy-paladin-pve-healing-stat-priority>
- <https://www.wowhead.com/guide/classes/paladin/holy/talent-builds-pve-healer>
- <https://www.wowhead.com/guide/classes/paladin/holy/rotation-cooldowns-pve-healer>
- <https://www.method.gg/guides/holy-paladin/playstyle-and-rotation>
- <https://maxroll.gg/wow/class-guides/holy-paladin-mythic-plus-guide>

Sources that failed:

- Reddit — `r/HolyPaladin` does not exist (search redirects with 302). The
  other two searches hit the rate limit (empty body, then 429). No thread was
  found for the claim the user read.
- WCL `CombatantInfo` gear entries carry item IDs but no names or slot fields.
  The array index is the slot: 12 and 13 are trinkets. Take item names from the
  `gear` list in any `table` result, which does carry them.
- `CombatantInfo` came back empty for one log (L15). It was not an error.
- Wowhead guide text sits in `WH.markup` JavaScript, not in the HTML.
- Icy Veins talent trees render client-side. Maxroll's stat priority is an
  image.

> [!CAUTION]
> Avenging Wrath's tooltip says 2 minutes and 20 seconds, or 30 with Sanctified
> Wrath. On Lightsmith Holy, all 16 logs show an **18.0-second** window and a
> **90-second** floor. Measure it rather than quoting it.

> [!IMPORTANT]
> Lightsmith Holy has **zero** Divine Toll, Beacon of Virtue, Eternal Flame,
> Holy Prism and Consecration casts. Consecration still deals 21% of damage,
> because Righteous Judgment drops it on every Judgment. Maxroll recommends
> Lightsmith but still lists Divine Toll and Eternal Flame in its priority.

> [!TIP]
> **Burst healing needs the group's damage taken, not the healer's casts.**
> The query that worked, one call per key with no paging needed:
> `events(fightIDs: [..], dataType: DamageTaken, startTime, endTime,
> includeResources: true, limit: 10000, filterExpression: "ability.id != 1 and
> type = 'damage'")`. It drops melee swings, leaving 3,600 to 7,600 events per
> key. The target's health is on the event only when `resourceActor` is 2, or
> when it is 1 and `sourceID` equals `targetID`. Reading it on 1 alone
> silently loses most players. The `graph` query returns a smoothed rolling
> average and cannot show a spike.

> [!TIP]
> **Beacon holders.** Query `events(dataType: Buffs, sourceID: <healer>,
> abilityID: 53563)` and `156910` with `playerDetails(fightIDs: [..])` for roles.
> A beacon placed before the key logs no apply, so a player whose first event
> is `removebuff` or `refreshbuff` held it from the start. A beacon that never
> moved logs **nothing**. For that case, read the `targets` of the
> `Beacon of Light` (53652) entry in the healing table, which shows who
> received the transfer. A small `graphql` result comes back inline, not as a
> file. Add `masterData { actors(type: "Player") { id name } }` to force a
> file you can parse.

> [!TIP]
> A cast pair 60 ms apart is not always a macro. Holy Light followed by Flash of
> Light hit 693 such pairs. The global cooldown ends during the 2-second cast,
> so a queued instant fires at once. Check that the first spell is instant
> before you call a pair a macro.

## Frost DK

[`world-of-warcraft/rotations/frost-dk-mplus-rotation.md`](frost-dk-mplus-rotation.md)
— Mythic+ rotation for Deathbringer, dual-wield Breath of Sindragosa. Covers a
systems overview, the single-target and AoE priority lists with a proc-state
table, the target-count swap, the two burst presses (Breath press and
Pillar-only press), Frostwyrm's Fury and its Apex recall, openers, four
surprising rules, rates split by Breath and Pillar state, troubleshooting,
observed rates, cooldown gaps, buttons not pressed, a no-tier-set section,
macros, Cooldown Manager buffs, and gear and stats. It uses the numbered
citation format. **Written 2026-09-30 from 16 keys at level 16 to 18.**

Primary source — Warcraft Logs, through the MCP server:

- 16 Mythic+ keys, 2 per dungeon in zone 55, from `characterRankings` pages 6
  and 14. Page 6 is key level 18 (17 on two dungeons), page 14 is 17 (16 on
  The Blinding Vale and Voidscar Arena). US 5, EU 5, CN 4, TW 2.
- Hero tree from one batched query per 12 candidates:
  `table(dataType: Casts, abilityID: 439843)` plus `playerDetails`. Reaper's
  Mark casts mark Deathbringer. 47 of 48 candidates were Deathbringer.
- 56 boss pulls, 107 trash pulls of 4 or more enemies, 10 single-enemy boss
  pulls, 498 Pillar of Frost windows, 26,099 casts.

Live spell values — nether tooltips and spell pages, IDs in the guide's Sources
list. The research notes are in the session scratchpad, not in the repo.

Written guides — mechanics only, priorities NOT trusted:

- <https://www.icy-veins.com/wow/frost-death-knight-pve-dps-rotation-cooldowns-abilities>
  and its `mythic-plus-tips`, `spec-builds-talents` and `stat-priority` pages
- <https://www.wowhead.com/guide/classes/death-knight/frost/rotation-cooldowns-pve-dps>,
  `talent-builds-pve-dps` and `stat-priority-pve-dps`
- <https://www.method.gg/guides/frost-death-knight/playstyle-and-rotation>,
  `talents` and `stats-races-and-consumables`
- <https://maxroll.gg/wow/class-guides/frost-death-knight-mythic-plus-guide> —
  updated 2026-08-17, stale talent and tier values
- <https://murlok.io/death-knight/frost/deathbringer/m+> — top-50 stats,
  weapons, runes and talent picks. Matched the logs on every point

Reddit:

- <https://www.reddit.com/r/CompetitiveWoW/comments/1vxe81k/frost_dk/>
- <https://www.reddit.com/r/CompetitiveWoW/comments/1wjkaro/m_dps_cds_optimisation/>

Sources that failed:

- The WCL API returned HTTP 429 for about 35 minutes mid-run, because another
  consumer of the same client had spent most of the hourly budget. See the
  cookbook in the `wow-rotation-guide` skill.
- Reddit `r/wownoob` search returned an empty body (discovery quota spent).
- Maxroll openers and stat priority are images.
- The Frostreaper buff tooltip (1230306) shows Icy Onslaught text, a talent no
  top player takes. What Frostreaper does was not confirmed.
- The Wowhead Cooldown Manager page was not re-read. The guide cites the read
  made for the Retribution Paladin guide.

> [!IMPORTANT]
> Icy Veins and Method share one author, Taeznak, so they count as one source.
> Method's Mythic+ build is labelled "Frostbane" but uses the Breath import
> string from Icy Veins and Wowhead. No sampled log used Razorice.

> [!TIP]
> `CombatantInfo` gear entries carry a `setID` field. Counting it per player
> gives the tier-set piece count directly. Set 2055 is the Frost patch 12.1
> set, and all 16 sampled players had 4 or more pieces.

> [!CAUTION]
> Three cooldowns in the logs contradict their tooltips: Raise Dead floors at
> 90 seconds (tooltip 2 minutes), Mind Freeze at 12 seconds (tooltip 15), and
> Empower Rune Weapon runs at 4.3 casts a minute on 2 charges with a 30-second
> recharge. The cause was not found for any of them.

> [!NOTE]
> Exterminate logs as a real cast (441424) 0.52 seconds after each Obliterate
> or Frostscythe, plus a `fake` cast (441426). Neither is a button. Filter both
> out of any press count. The Frostwyrm's Fury recall logs under its own ID,
> 1265384, and is off the global cooldown.

## Unholy DK

[`world-of-warcraft/rotations/unholy-dk-mplus-rotation.md`](unholy-dk-mplus-rotation.md)
— Mythic+ rotation for San'layn with a two-handed weapon. Covers the Midnight
rework (Lesser Ghoul stacks replace Festering Wound), a systems overview, the
single-target and AoE lists, the target-count swap, the two burst presses
(Army press and plain Dark Transformation press), the in-window order of
Putrefy, Soul Reaper and Blightfall, the four button swaps, openers, rates
split by Army and Dark Transformation state, troubleshooting, observed rates,
cooldown gaps, buttons not pressed, a no-tier-set section, macros, Cooldown
Manager buffs, and gear and stats. Numbered citations. **Written 2026-10-01
from 16 keys at level 16 to 18, played 24 to 29 September 2026.**

Primary source — Warcraft Logs, through the MCP server:

- 16 Mythic+ keys, 2 per dungeon in zone 55. `characterRankings` with
  `bracket: 17` (key 18) and `bracket: 16` or `15` (keys 17 and 16), page 8.
  CN 7, US 6, EU 3.
- Hero tree by `table(abilityID: 433895)` per candidate. Vampiric Strike casts
  mark San'layn. 47 of 48 candidates were San'layn.
- Three keys from before the 22–23 September Blightfall hotfixes were found by
  report `startTime` and replaced.
- 56 boss pulls, 108 trash pulls of 4 or more enemies, 11 single-enemy boss
  pulls, 518 Dark Transformation windows, 24,609 casts.

Live spell values — nether tooltips and spell pages, IDs in the guide's Sources
list. Hotfix history from the Wowhead blue tracker post
<https://www.wowhead.com/blue-tracker/news/us/hotfixes-september-24-2026-world-of-warcraft-blizzard-news-24296142>,
which lists every hotfix from 13 August to 29 September 2026.

Written guides — mechanics only, priorities NOT trusted:

- <https://www.icy-veins.com/wow/unholy-death-knight-pve-dps-rotation-cooldowns-abilities>
  and its `mythic-plus-tips`, `spec-builds-talents` and `stat-priority` pages
- <https://www.wowhead.com/guide/classes/death-knight/unholy/rotation-cooldowns-pve-dps>
  and `stat-priority-pve-dps`
- <https://www.method.gg/guides/unholy-death-knight/playstyle-and-rotation>,
  `talents` and `stats-races-and-consumables`
- <https://maxroll.gg/wow/class-guides/unholy-death-knight-mythic-plus-guide> —
  updated 2026-08-17, recommends Rider, still says "Pestilence"
- <https://murlok.io/death-knight/unholy/m+> — top-50 hero tree, stats,
  weapons, rune and talent picks. Slugs for one tree are `/san'layn/m+` and
  `/rider-of-the-apocalypse/m+`

Reddit:

- <https://www.reddit.com/r/CompetitiveWoW/comments/1w5703v/whats_going_on_with_dps_dk/>
- <https://www.reddit.com/r/CompetitiveWoW/comments/1wa3y1o/why_do_unholy_dk_magi_spawn_so_far_away/>

Sources that failed:

- `characterRankings` past page 20 — refused. Use the `bracket` argument, as
  the `wow-rotation-guide` cookbook now describes.
- Nether still serves tooltips for removed spells (Apocalypse, Festering
  Wound's old records, Abomination Limb). Check the live tree on murlok before
  trusting a nether page for Unholy.
- `wowhead.com/guide/classes/death-knight/unholy/hero-talents` — stale, titled
  for The War Within 11.2.7.
- Maxroll openers and stat priority are images.
- The main-hand rune enchant ID 6245 was not mapped to a name. murlok's
  Rune of the Apocalypse 48/50 suggests it.

> [!IMPORTANT]
> Icy Veins, Method and the Wowhead rotation, talent and stat pages share one
> author, Taeznak, for Unholy. Treat them as one source.

> [!CAUTION]
> Measure the global cooldown against the next **rotational** press. Counting
> Dark Transformation as an ordinary press made Army of the Dead look off the
> global cooldown, because the two share a macro. Excluding that pair showed
> Army on the global cooldown and Dark Transformation off it.

> [!NOTE]
> Necrotic Coil (1242174) and Graveyard (383269) appear only in the 30 seconds
> after Army of the Dead, through the Apex talent. Vampiric Strike (433895)
> replaces Scourge Strike for the whole of Dark Transformation. Count each pair
> as one button when comparing rates against a guide.

## Guardian Druid — defensives

[`world-of-warcraft/rotations/guardian-druid-mplus-defensives.md`](guardian-druid-mplus-defensives.md)
— Mythic+ defensive cycling for Elune's Chosen with the 4-piece. Covers a
systems overview, the big-pull opener and a 5-second coverage timeline for
the first minute, stagger against stack, Ironfur stack distribution,
Frenzied Regeneration, Survival Instincts, the response to health drops, five
surprising rules, troubleshooting, danger pulls per dungeon, observed rates,
cooldown timings, buttons not pressed, one macro, and gear and stats.
Numbered citations. **Written 2026-10-01 from 16 timed keys at level 21,
played 20 September to 1 October 2026.** The user asked for logs over
written guides, because guides are not written for high keys.

Primary source — Warcraft Logs, through the MCP server:

- 16 keys, 2 per dungeon in zone 55, from `characterRankings` with
  `bracket: 20` (key 21), page 1, taken from the middle of each list and
  timed only (score above 400). Key 22 (`bracket: 21`) held only 1 to 8
  Guardian tanks per dungeon.
- Tank rankings are one entry per character, so the lists are short (15 to
  59 per dungeon at key 21) and the same names recur. Cap each tank at 2 logs.
- Per log: `Casts` with `includeResources`, `Buffs` with `targetID`,
  `DamageTaken`, `Healing` and `Deaths`. The fetch procedure ran in four
  parallel agents writing raw pages to the scratchpad, then one Python pass
  analysed all of them.

Live spell values — nether tooltips and spell pages, IDs in the guide's
Sources list. <https://murlok.io/druid/guardian/m+> and
<https://murlok.io/druid/guardian/talents> for the 12.1 tree and top-50
picks.

Written guides — read only to check their claims:

- <https://www.icy-veins.com/wow/guardian-druid-pve-tank-rotation-cooldowns-abilities>,
  `mythic-plus-tips` and `stat-priority`
- <https://www.wowhead.com/guide/classes/druid/guardian/rotation-cooldowns-pve-tank>
- <https://www.method.gg/guides/guardian-druid/playstyle-and-rotation>
- <https://maxroll.gg/wow/class-guides/guardian-druid-mythic-plus-guide>

Sources that failed:

- `DamageTaken` events ignore `targetID`, `sourceID` and
  `filterExpression: "target.id = X"` and return nothing. Fetch unfiltered
  and filter on `targetID` in Python.
- `Buffs` with `targetID` alone returned only self-applied auras. Externals
  from other players are visible only in the `buffs` string on each damage
  event.
- Wowhead search suggestions were refused by Bright Data after one call.
- Reddit: one r/CompetitiveWoW search found only Season 1 POV threads. The
  r/wownoob search returned an empty body.
- One log (`9YBhtf8Mk1LJAHay`) carried no `combatantInfo`, so gear covers 15
  tanks.

> [!TIP]
> **Each `DamageTaken` event carries a `buffs` field**, a dot-separated list
> of every aura on the target at that hit, and the target's health when
> `resourceActor` is 2. That one stream answers "what was up when the damage
> landed" and "how low did health go" without joining the buff stream.

> [!IMPORTANT]
> Rank danger by **unmitigated** intake (`unmitigatedAmount`), not damage
> taken. Damage taken is already reduced by the defensives under study, so
> ranking by it hides the moments the defensives covered well.

> [!NOTE]
> Lunar Beam logs two cast IDs per press, 204066 and 1270292. The second is
> its damage effect. Count one. Rage of the Sleeper and Renewal are not in
> the 12.1 tree, and nether serves Rage of the Sleeper only as a Legion
> artifact trait.

## Guardian Druid — danger pulls

[`world-of-warcraft/rotations/guardian-druid-mplus-danger-pulls.md`](guardian-druid-mplus-danger-pulls.md)
— a per-pull defensive plan for three pulls the user named: the Murder Row
Punisher pack after Zaen Bladesorrow, the three Voidscar Arena pulls with a
Devouring Brutalizer, and the Kings' Rest opening Guardians with Bloodlust.
Each pull has its arrivals, the opener, a 5-second coverage table, what hurts,
and every tank's press timeline. **Written 2026-10-01 from 24 timed key 21
runs, 8 per dungeon.** Six per dungeon are the top key 21 runs by tanks not
already sampled. The other two are the logs from the defensives guide.

Method — splitting chain pulls:

- WCL `dungeonPulls` merges chained packs. Split them by **arrival**: the
  first `DamageTaken` event from each enemy `(sourceID, sourceInstance)`. A
  gap over 5 seconds between arrivals starts a new wave. The pull ends at
  the named enemy's last damage event.
- Enemy names come from `masterData { actors { id name type gameID } }`.
- The `buffs` field on each `DamageTaken` event shows which defensives were
  up on that exact hit. Grouping a named ability's hits by that field gives
  "damage per hit under Survival Instincts against Barkskin" directly.

> [!IMPORTANT]
> **Bloodlust is not in the tank's data.** It is not in the `buffs` string on
> damage events, and `Buffs` with `targetID` returns only self-cast auras.
> Fetch it as a group cast instead. One batched query covers every log:
> `report(code) { events(fightIDs, dataType: Casts, hostilityType:
> Friendlies, filterExpression: "ability.id in (2825, 32182, 80353, 264667,
> 390386, 466904, 444257)") }`, with one aliased `report` per log.

> [!WARNING]
> Parallel fetch agents share one tool-results directory. Two agents copied
> another agent's file by picking the newest one. Tell every fetch agent to
> copy by the exact path the tool prints, and validate afterwards: every
> event's `fight` and `timestamp` must sit inside the fight, and the tank's
> casts must be present.

> [!NOTE]
> In Kings' Rest, Incarnation was up at key start in all 8 logs and pressed
> again 42 to 52 seconds in, under its 78.5-second floor. The logs fit a
> cooldown reset at key start but cannot show it. Enemy buffs, such as the
> Animated Guardian Enrage, are not fetched. The Soothe timings stand in for
> the Enrage.

Added 2026-10-02 — the Murder Row pull of Warehouse Workers onto Zaen
Bladesorrow, from the same 8 logs:

- **Enemy casts and buffs show what an add does.** Fetch
  `events(dataType: Casts, hostilityType: Enemies, startTime, endTime)` and
  the same with `dataType: Buffs`, one aliased `report` per log in one
  query. A `begincast` with no `cast` within the cast time is an interrupt.
- **`dataType: Dispels` shows every Soothe, Tranquilizing Shot or self
  dispel,** with the removed aura in `extraAbilityGameID`. It showed that no
  player removed Back to Work! (1216970), and that tanks remove Zaen's
  Envenom (474515) from themselves with Remove Corruption.
- A buff that ends at the same fixed time on every target, here 3.6 seconds,
  is usually a second caster refreshing it, not a removal. Compare it
  against the enemy cast times before calling it a dispel.

## Balance Druid

[`world-of-warcraft/rotations/balance-druid-raid-rotation.md`](balance-druid-raid-rotation.md)
— raid rotation for Elune's Chosen with the 4-piece, in The Venomous Abyss,
with a Kith'ix plan. Covers a systems overview (Eclipse is now a 2-charge
button), the single-target list, the spender swap by target count, the
Incarnation window, Lunar Eclipse timing, the Kith'ix add waves and charge
plan, the opener, six surprising rules, troubleshooting bands, observed
rates, cooldown gaps, buttons not pressed, the hero tree split by boss, a
no-tier-set section, macros, Cooldown Manager buffs, and gear and stats.
Numbered citations. **Written 2026-10-17 from 27 Mythic kills played 14 to
17 October 2026, patch 12.1.5.** The user asked for Mythic Kith'ix first.
The same day it gained a "Common situations" section from the same logs:
how long to hold Fury of Elune, play with no Eclipse charges, DoT refreshes
inside an Eclipse, Incarnation over a running Eclipse, and smaller questions.

> [!TIP]
> **Fury of Elune's ready time can be modelled from casts alone.** Start a
> 45-second cooldown at each cast and subtract 1.5 seconds for each Arcane
> cast (Starfire, Starsurge, Starfall, Moonfire) while it runs. No cast in
> 357 came before the modelled ready time, so the model holds. It gives the
> hold time of every press.

Primary source — Warcraft Logs, through the MCP server:

- Zone 53 now holds 10 encounters. Kith'ix is 3513 and Nymrissa Wavecaller
  3379. Mythic is `difficulty: 5` on `characterRankings`. Kith'ix had only
  62 ranked Balance parses, all on page 1, so 12 of them cover the field.
- 12 Kith'ix logs at ranks 3 to 55, and 15 logs of other bosses from page 1
  ranks 44 to 85. EU 10, CN 9, US 5, KR 3.
- One GraphQL query per log fetched everything with name filters, about 8
  points each: `events(dataType: Casts, includeResources: true,
  filterExpression: "source.name = 'X'")`, the same for `DamageDone`,
  `Buffs` with `target.name`, `CombatantInfo`, plus `fights` and
  `masterData { actors(type: "NPC") }`. Damage events pass 10,000 on
  10-minute fights; fetch the second page from `nextPageTimestamp`.
- Astral Power is `classResources` type 8, scaled by 10, and is the value
  **before** the cast spends it.
- Single-target time is the 10-second slices where the druid damaged one
  distinct target and instance. Raid boss pulls carry adds, so whole-fight
  rates are not single-target rates.

> [!IMPORTANT]
> **The raid field splits by boss.** Force of Nature casters (the Keeper of
> the Grove signature) in 17 parses per boss: Sszorak 17, Nymrissa 16,
> Ula'tek 14, Vashnik 13, Entombed Sentinels and The Lost Explorers 0.
> Kith'ix 0 of 21. The first sample drew 8 Keeper logs on those four bosses
> and they were replaced. Check the hero tree before analysing any boss.
> Markers: Boundless Moonlight damage (428682) for Elune's Chosen, Dream
> Burst damage (433850) for Keeper. Full Moon damage (274283) appears in
> both and is **not** a marker.

> [!TIP]
> A `table(dataType: Casts, filterExpression: "source.name = 'X'")` in the
> default view lists only the top 5 abilities per player. Add
> `viewBy: Ability` for the full list. The default view does carry gear
> with item names, which `CombatantInfo` lacks.

Live spell values — nether tooltips and Wowhead spell pages, IDs in the
guide's Sources list. Research notes are in the session scratchpad, not in
the repo.

Written guides — mechanics only, priorities NOT trusted:

- <https://www.icy-veins.com/wow/balance-druid-pve-dps-rotation-cooldowns-abilities>,
  `stat-priority` and `spec-builds-talents` — updated 12 October 2026, Bora.
  Its list renders per hero tree with CSS toggles; filter by preset
- <https://www.wowhead.com/guide/classes/druid/balance/rotation-cooldowns-pve-dps>
  and `stat-priority-pve-dps` — Gamz
- <https://www.method.gg/guides/balance-druid/playstyle-and-rotation> — Gamz,
  so one source with Wowhead
- <https://maxroll.gg/wow/class-guides/balance-druid-raid-guide> — updated
  12 August 2026, stale
- <https://murlok.io/druid/balance/m+> — top 50 Mythic+ only. Its tooltip
  numbers disagree with Wowhead on several spells; do not quote them

Sources that failed:

- `murlok.io/druid/balance/raid` — empty body. murlok has no raid mode.
- `wowhead.com/guide/classes/druid/balance/hero-talents` — stale, titled
  for The War Within 11.2.7, and contradicts itself on raid.
- Reddit — `"balance druid"` in r/CompetitiveWoW returned zero, and the next
  search an empty body (discovery quota spent). No thread was read.
- The hero check query for Nek'zali timed out at 17 aliased tables.
  Twin Fangs and Coiled Altar were not checked. Batch smaller.
- The shared WCL client stood at 16,664 of 18,000 points when the session
  started. The run fitted in the remainder.

> [!CAUTION]
> Icy Veins advises holding spenders for the end of an Eclipse, where the
> tier 4-piece returns to 10%. The field front-loads instead: 32% of
> spenders in the first fifth of a plain Eclipse, 14% in the last fifth.
> The guide follows the logs.

> [!NOTE]
> Lunation makes Fury of Elune a 25-second button (floor 17.4 s, median
> 24.5 s), against its 45-second tooltip. Lunar Eclipse is never pressed
> inside Incarnation (0 of 313), and the first Starfire after each Eclipse
> is instant (308 of 309). Test buff state 50 ms before a cast: the
> Eclipse buff applies in the same millisecond as the Lunar Eclipse press.
