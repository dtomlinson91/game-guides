# Zenless Zone Zero

Guides live in `zenless-zone-zero/`, with character guides in
`zenless-zone-zero/agents/<slug>.md`. The game changes with every patch, so
always research a subject rather than answering from memory. Damage values,
tier placements, and recommended teams go stale within a version or two.

On 2026-12-15 the live version is 3.4, released on 2026-12-02. Game8 expects
version 3.5 on 2027-01-22. Each version has two banner phases.

> [!IMPORTANT]
> **For a character (Agent) guide, use the `zzz-character-guide` skill** in
> `.agents/skills/zzz-character-guide/`. The focus of a character guide is a
> clear how-to-play section, distilled from the kit, the videos and Reddit.
> The skill holds the method, the guide layout, and the scripts that download
> video captions.

## Research sources

The list below is a starting point, not an exclusive one. Prefer two
independent sources for any number that goes into a guide, and prefer a source
that shows its working over one that only states a conclusion. All of these
were checked on 2026-12-15.

| Source | Good for |
| --- | --- |
| `prydwen.gg/zenless/` | Full kit text, Mindscape values, written reviews, W-Engine and Drive Disc rankings with calculated percentages, usage rates, and ranked teams with average scores in Shiyu Defense and Deadly Assault. Agent pages are at `/zenless/characters/<name>` |
| `icy-veins.com/zenless-zone-zero/` | An independent cross-check for builds and teams. The agent database was current to 3.4. Each Agent's `/<name>-profile-skills-mindscapes` page gives the full kit text through the ZenRows `css_extractor` `{"text":"div.page_content p, div.page_content li"}`: a cheap way to read a partner's kit |
| `game8.co/games/Zenless-Zone-Zero` | Quick build summaries, mode guides, reset schedules and version dates. Useful as a cross-check, thinner on mechanics. Returned a full page through ZenRows. The Star Rail pages returned an empty body through Bright Data |
| `mobalytics.gg/zzz` | Build guides by one author, updated each release. Its community team pages are often a year old |
| `zenless-zone-zero.fandom.com` | Exact game text: Mindscape effects, and system pages such as `W-Engine` and `Specialty`. Read it as `/wiki/<Page>?action=raw` |
| Official patch notes | Balance changes and new mechanics, on HoYoLAB and `zenless.hoyoverse.com` |
| YouTube canna (`@cannaaaa`) | Video guides for many Agents: kit, how to play, combos, teams, Drive Discs, W-Engines and Mindscapes, plus team tests. Read through the captions in `captions/<agent>/`, which the `zzz-character-guide` skill downloads. Check each video's upload date: a guide titled "UPDATED" can be many versions old |

**For a game mode,** the Fandom wiki splits the mode into subpages. List
them with `api.php?action=query&list=allpages&apprefix=<Mode>&format=json`,
then read each with `?action=raw`. The mode guide
`enigma-of-the-labyrinth.md` used this, plus creator videos and
`r/EnigmaLabyrinthZZZ`. Its section in `SOURCES.md` lists the channels.

There is no live datamine source for this game. Do not search for these again:

- **KQM** has no Zenless Zone Zero site. `zzz.keqingmains.com` does not
  resolve, and a search returns only Genshin Impact guides.
- **HomDGCat** is gone. `homdgcat.wiki` returned an expired-domain page on
  2026-12-15, after a HoYoverse lawsuit. This also applies to Star Rail.
- **Hakushin**: `hakush.in` and `zzz.hakush.in` do not resolve.

For an unreleased Agent, use Prydwen (it lists some with a `3.X` tag) and the
leaks subreddit. Treat both as provisional.

## Source traps

> [!WARNING]
> The date at the top of a Prydwen agent page is not the date of its review.
> Each page has an "Update tracker" with separate dates for the review, the
> build and the teams. The Miyabi page showed 02/December/2026, but its review
> dated from Patch 1.5, its build from 2.1 and its teams from 2.5. Its review
> said Frostburn adds 20% Anomaly Buildup, and its own kit text said 14%.
> Read the tracker first. Trust the kit text over the review text.

- **Prydwen team lists lose their members in a plaintext scrape.** The agents
  are portraits, so plaintext shows each team's rank, appearance rate and
  scores, but no names. The ZenRows `css_extractor` gets the names from the
  image alt text. The skill's `references/research.md` gives the selectors and
  how to pair names with ranks.
- **A plain Fandom page returns an empty body.** Add `?action=raw`. The raw
  page holds the Mindscape text, but the skill values sit in templates and do
  not show.
- **Agent names differ between sites.** Prydwen uses short names (`Miyabi`,
  `Lycaon`, `Anby: Soldier 0`). Icy Veins and Fandom use full names
  (`Hoshimi Miyabi`, `Von Lycaon`, `Soldier 0 - Anby`). A Fandom page title is
  the full name. Search for both forms.
- **Icy Veins calls Zhao a Stun Agent.** Prydwen and her kit say Defense.
  Follow Prydwen. Check a partner's Specialty on Prydwen when a synergy
  depends on it.
- **Kit values on Prydwen are at Core Skill level 1.** The kit view shows the
  Core Passive at level 1, so a value can be half the maximum: Sigrid's CRIT
  Rate buff shows +33% against +66% at the maximum. Icy Veins, the reviews
  and the videos use the maximum. Say which level a number is for.
- **Official pages do not render through ZenRows.** A HoYoLAB article
  returns "Loading..." and a `zenless.hoyoverse.com` news page returns
  "数据加载中". Read a HoYoLAB post through its API:
  `https://bbs-api-os.hoyolab.com/community/post/wapi/getPostFull?post_id=<id>`.
  The text is HTML in `data.post.post.content`. Many guide posts are
  infographic images, and the API gives only their URLs.
- **Crossover Agents share names with Star Rail.** Robin arrived in 3.4
  through the Star Rail collaboration, and Kafka follows in the same
  collaboration. A source or subreddit named only
  "Kafka" is usually about the Star Rail character. Check which game it means.

## Reddit sources

Reddit carries the player-level detail that guide sites omit: rotation habits,
what actually goes wrong in a fight, and account-specific advice.

| Subreddit | Members | Use |
| --- | --- | --- |
| `r/ZenlessZoneZero` | 490k | The unofficial main subreddit. Broad and noisy. The build-check threads sampled had 3 to 14 comments |
| `r/ZZZ_Official` | 330k | Its description reads as HoYoverse's own. The build-check threads sampled had 3 to 45 comments |
| `r/ZZZ_Discussion` | 51k | Prefers text posts, so it may suit mechanical questions better than the two above |
| `r/ZZZ_Advice` | 3.9k | Account, pull and build advice for new and returning players |
| `r/Zenlesszonezeroleaks_` | 177k | Kits before release. The name ends in an underscore. Treat anything from here as provisional |
| `r/EnigmaLabyrinthZZZ` | 5.5k | Enigma of the Labyrinth (Operation Bagel), the extraction mode. Long player guides and maps |

No subreddit matches `r/StarRailStation` for statistics and analysis. A
community search for "zzz theorycraft" returned none.

**Per-character subreddits** exist for many Agents. The naming is less
consistent than in Star Rail, so search rather than guess a URL. Five
patterns were seen:

- `r/<Name>Mains`: `r/ZhaoMains`, `r/SeedMains`, `r/PromeiaMains`,
  `r/YeShunguangMains`, `r/SunbringerMains`
- `r/<Name>_Mains`: `r/Remielle_Mains`, `r/Sigrid_Mains`, `r/YiXuan_Mains`
- `r/<Name>Mains_ZZZ`: `r/AliceMains_ZZZ`, `r/KafkaMains_ZZZ`
- `r/<Name>MainsZZZ`: `r/PhoenixMainsZZZ`, `r/KafkaMainsZZZ`,
  `r/DialynMainsZZZ`, `r/YeShunguangMainsZZZ`
- `r/<Name>_Mains_ZZZ`: `r/Hugie_Mains_ZZZ`

The subreddits used for the guides so far:

| Agent | Subreddit | Members |
| --- | --- | --- |
| Sigrid | `r/Sigrid_Mains` | 24k |
| Dialyn | `r/DialynMainsZZZ` | 16k |
| Yixuan | `r/YiXuan_Mains` | 10k |
| Ye Shunguang | `r/YeShunguangMains` (main), `r/YeShunguangMainsZZZ` (quieter) | 30k, 21k |
| Sunbringer | `r/SunbringerMains` (main), `r/SunbringerMainsZZZ` | 19k, 5.5k |

Sunbringer is three characters, and two of them have their own subreddit:
`r/DracaeneMains` (16k) and `r/LindverneMains` (13k). Their descriptions are
about the characters, not about play. They were not searched.

An Agent revealed in leaks can also have a subreddit under the leak-era name.
Remielle has `r/Remielle_Mains` (9.0k) and `r/RamielMainsZZZ` (6.7k), and
the second one now points readers to the first. Auto-captions also use the
leak-era name: they write Remielle as "Ramiel".

Kafka has two subreddits, `r/KafkaMains_ZZZ` (6.8k) and `r/KafkaMainsZZZ`
(3.4k). A Kafka subreddit without a ZZZ tag in its name is probably about
Star Rail. This was not checked.

> [!TIP]
> To find a subreddit, scrape a Redlib community search:
> `https://redlib.zanity.net/search?q=<name>+zzz&type=communities`. It returns
> up to 10 subreddits with member counts and descriptions. This route is not
> in the `reddit-search` skill.

> [!NOTE]
> Character subreddits are often thin. Say so in the guide rather than
> implying the advice came from players when it came from a guide site.

## Chain Attacks and manual mode

**Assume that every reader plays with manual Chain Attack mode on.** Every
character guide must say how the Agent's skills behave in manual mode,
wherever it changes what the player does.

How Chain Attacks work
([Game8](https://game8.co/games/Zenless-Zone-Zero/archives/435717)):

- Fill an enemy's Daze gauge to Stun it. A heavy attack on a Stunned enemy
  opens a Chain Attack window. Heavy attacks include the last Basic hit, a
  Special Attack, an EX Special, a Dodge Counter, a Quick Assist, and some
  Agent-specific moves.
- In the window, choose one of the other two Agents. That Agent switches in
  and uses their Chain Attack.
- One Stun allows 1 Chain Attack on a normal enemy, 2 on an elite and 3 on a
  boss. A Bangboo Chain Attack adds one more.
- Since version 1.1 the player can cancel a window and stay on the current
  Agent.
- An Ultimate does not count as a Chain Attack
  ([Prydwen](https://www.prydwen.gg/zenless/characters/dialyn)).

Manual Chain Attack mode, also since version 1.1:

- If the player holds the button of an attack while it hits, that attack does
  not open a Chain Attack window. A tap or an early release opens it as
  normal (Game8, above).
- Players use it to keep the on-field Agent acting at the start of a Stun, and
  to cancel or delay a chain. canna says it lets Sigrid spend more Energy and
  held skills before the chain starts
  ([video](https://youtu.be/rA5rqYK_8yA?t=359)).
- **The trap is a skill that is itself a held button.** Holding the skill
  also stops the chain:
  - Dialyn's "Get Lost!" (hold Basic): keep holding and she forces a window
    that costs 90 Positive Reviews. Release at once and she uses the Stun's
    own window for 60 ([thread](https://www.reddit.com/r/DialynMainsZZZ/comments/1p723fa/kit_not_working_as_described_consuming_excess/),
    [thread](https://www.reddit.com/r/DialynMainsZZZ/comments/1wj4yzg/how_do_you_do_stun_rotations_with_dialyn/)).
  - Sigrid's enhanced Basic (hold Basic): a player cancels the second chain
    "easier with manual chain", because she holds Basic anyway (second
    thread above).
  - Ye Shunguang's Special in her Enlightened Mind state: holding it to stop
    a chain starts Soaring Light, which spends all her points. **A hold is
    safe only if the held button does not start another skill at that
    moment.** See `agents/ye-shunguang.md`.
  - Sunbringer's Gathering Blades (hold Basic): keep holding and it opens no
    window, so Ult 1 or EEX1 can come first. Release before its flag throw
    hits to Chain at once. See `agents/sunbringer.md`.
  - Game8 suggests auto mode for held attacks such as Lycaon's charged Basic.
- For each Agent, research which skills are held, and whether the Stun combo
  stops, delays or cancels a Chain Attack. Search the Agent's subreddit for
  `manual chain`.

## Terminology

Terms that appear across every guide and are worth using consistently.

- **Agent**: a playable character.
- **Attribute**: the element. Game8 lists Physical, Fire, Ice, Electric,
  Ether, Wind and Lumiflux. Some Agents have a variant. Miyabi's Frost counts
  as Ice for Ice DMG bonuses, but it has its own Anomaly gauge.
- **Specialty**: the role. Attack, Stun, Anomaly, Support, Defense, Rupture
  and Armorer.
- **Armorer mechanics**: on 2026-12-16 the Armorers are Claret and
  Sunbringer. Their Sharp DMG scales with DEF. A CRIT adds Laceration DMG in
  place of CRIT DMG, and CRIT Rate above 100% gives a second Laceration
  check. Initial CRIT DMG converts to CRIT Rate at 1 to 0.35. Sharpness
  replaces Energy. Hits build Gash on the enemy, up to 3 stacks, and a heavy
  hit consumes them to trigger Maim. CRIT DMG buffs from teammates do nothing
  for them. See `agents/sunbringer.md`.
- **Faction**: the group an Agent belongs to, such as Section 6. Many
  Additional Abilities need a teammate of the same Faction or of a given
  Specialty.
- **Additional Ability**: a passive that turns on only when the team meets its
  condition.
- **Core Skill**: the passive skill, upgraded with materials. Prydwen calls it
  the Core Passive. Its values grow with its level (see
  [Source traps](#source-traps)).
- **Potential**: an upgrade that version 3.4 added for some older Agents,
  which raises their kit values. Ju Fufu got Potential upgrades in 3.4 (see
  `agents/yixuan.md`). Prydwen pages from before 3.4 do not include them.
  Check whether an Agent or a partner has them.
- **Mindscape Cinema**: the duplicate upgrade, `M0` to `M6`. Each level uses
  an Agent Focus item from a duplicate. Guide numbers are normally quoted at
  `M0` unless stated. Prydwen gives a separate average score at `M2`.
- **W-Engine**: the weapon. Any Agent can equip any W-Engine, but its effect
  works only when the Specialty matches. A duplicate overclocks it to the next
  Phase, up to Phase 5, which improves the effect only. Every Agent has an
  exclusive (signature) W-Engine of the same rank.
- **Drive Disc**: the gear. Six slots, with 2-piece and 4-piece set bonuses.
  Slots 4, 5 and 6 have a choice of main stat.
- **Bangboo**: a companion unit in the squad, with its own rank and level.
- **Ether Veil**: a field that some Agents activate, with its own name for
  each Agent. The wiki lists four: Verdict (Ye Shunguang), Wellspring (Zhao,
  and Lucia in her Dream state), Delusion Reprise (Sunna) and Cold-Blooded
  (Cissia). Some kits count only a new activation, not an extension. See
  `agents/ye-shunguang.md`.
- **Windswept and Contamination**: Wind Anomaly buildup puts an enemy in
  Windswept. The first hit of another Attribute on a Windswept enemy triggers
  that Attribute's Contamination, which some kits buff.
- **Chain Attack window**: the prompt to choose the next Agent after a heavy
  attack on a Stunned enemy. See [Chain Attacks and manual
  mode](#chain-attacks-and-manual-mode).
- **Daze and Stun**: Daze fills an enemy's Stun gauge. A full gauge Stuns the
  enemy and opens a window of extra damage.
- **Attribute Anomaly and Disorder**: hits build up an Anomaly per Attribute.
  A full gauge triggers that Anomaly. A different Anomaly on an enemy that
  already has one triggers Disorder.
- **Endgame modes**: Shiyu Defense (`SD`) and Deadly Assault (`DA`). Prydwen
  ranks Agents on these two. Game8 says both reset every other Friday. Other
  modes include Hollow Zero (Withered Domain and Lost Void), the Battle Tower
  and Threshold Simulation. A character can be strong in one mode and weak in
  another, so always name the mode.
