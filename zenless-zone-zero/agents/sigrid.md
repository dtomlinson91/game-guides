# Sigrid guide

Sigrid is an S-Rank Ice Attack Agent of the Airspace Patrol Department
[[1]](#ref-1)[[2]](#ref-2)[[9]](#ref-9). She is a main damage dealer. She
builds a timed stance with a short list of "Unbridled Spear" attacks, and each
time she refreshes it she gets one stronger enhanced Basic Attack. The kit
reads as complex, but the play is one loop: land an Unbridled Spear attack,
hold Basic, repeat [[1]](#ref-1)[[10]](#ref-10).

Written for version 3.4, on 2026-12-16. Sigrid released on 2026-08-19, in
version 3.1 [[2]](#ref-2)[[10]](#ref-10). Both canna videos used here are from August 2026
and show footage from the creator beta server [[10]](#ref-10)[[11]](#ref-11).
Prydwen's review, build and team notes date from Patch 3.1 [[1]](#ref-1).

> [!TIP]
> **The loop:** `Unbridled Spear attack → Hold Basic (EBA) → Unbridled Spear
> attack → Hold Basic → ...`, before the stance gauge runs out. In a Stun:
> `Chain → Hold Basic ×3 (free EBA 1-2-3) → EX → Ult`.

- [Quick reference](#quick-reference)
- [How Sigrid works](#how-sigrid-works)
- [How to play](#how-to-play)
  - [The loop](#the-loop)
  - [Skills to use and skills to skip](#skills-to-use-and-skills-to-skip)
  - [Combos](#combos)
  - [Manual Chain Attacks](#manual-chain-attacks)
  - [Advanced tips](#advanced-tips)
- [Synergies](#synergies)
  - [What Sigrid needs from the team](#what-sigrid-needs-from-the-team)
  - [Hard synergy: Norma](#hard-synergy-norma)
  - [Hard synergy: Roxy](#hard-synergy-roxy)
  - [Hard synergy: Dialyn](#hard-synergy-dialyn)
  - [Poor fits](#poor-fits)
- [Common mistakes](#common-mistakes)
- [Teams](#teams)
- [Build](#build)
  - [Drive Discs](#drive-discs)
  - [Main stats](#main-stats)
  - [Stat targets](#stat-targets)
  - [Substats](#substats)
  - [W-Engines](#w-engines)
  - [Skill priority](#skill-priority)
- [Mindscapes](#mindscapes)
- [Source conflicts](#source-conflicts)
- [Sources](#sources)

## Quick reference

| | |
| --- | --- |
| Role | Main DPS, Ice, Attack |
| Loop | Unbridled Spear attack → Hold Basic → repeat. In a Stun: Chain → Hold Basic ×3 → EX → Ult |
| Drive Discs | 4-piece Hormone Punk or Dawn's Bloom (about equal). 4-piece Puffer Electro only with Dialyn. 2-piece Puffer Electro, Branch & Blade Song or an ATK set |
| Main stats | Disc 4 CRIT DMG or ATK%, Disc 5 PEN Ratio, Disc 6 ATK% |
| Stat targets | CRIT Rate 33.8% on the stat screen (100% in combat), ATK 3,000 or more, CRIT DMG 150% to 230% |
| Substats | CRIT Rate (6 rolls only) > CRIT DMG = ATK% > PEN > flat ATK |
| W-Engine | Knight's Extolment > The Brimstone > Severed Innocence > Starlight Engine |
| Most-used team | Sigrid, Norma, Rina + Ultra Jake |
| Budget team | Sigrid, Lycaon, Rina |
| Hard synergies | [Norma](#hard-synergy-norma), [Roxy](#hard-synergy-roxy), [Dialyn](#hard-synergy-dialyn) |

## How Sigrid works

Sigrid's kit has one state and one attack that drive everything else
[[1]](#ref-1).

- **Unbridled Spear attacks** are the 4th hit of her Basic Attack, her EX
  Special Attacks, Dodge Counter, Assist Follow-Up, Chain Attack and Ultimate.
  Her Special Attack, Quick Assist and the first three Basic hits are not
  [[1]](#ref-1).
- **Aerial Patrol Spear** is her stance. A gauge under her portrait shows it.
  An Unbridled Spear hit starts or refreshes it, and gives one use of her
  enhanced Basic Attack. The uses do not stack: a second Unbridled Spear hit
  before she spends the use only refreshes the timer [[1]](#ref-1).
- **The enhanced Basic Attack (EBA)** is Basic Attack: Converging Spear. Hold
  Basic to use it. It has three stages: EBA1, EBA2 and EBA3, each stronger
  than the last. Each use moves to the next stage, and after EBA3 it goes back
  to EBA1 [[1]](#ref-1).
- **The timer gets shorter at each stage:** 8, 7 and 6 seconds. Using an EBA
  does not refresh it. If the gauge runs out, the stage drops by one, and
  Sigrid leaves the stance. Switching Sigrid off the field pauses the timer
  [[1]](#ref-1).
- **Each start or refresh of the stance gives CRIT Rate** for 8 seconds, and
  repeated triggers extend it up to 40 seconds. The kit page shows +33% at
  Core Skill level 1. The review, the video and players use +66%, the value at
  the maximum Core Skill level [[1]](#ref-1)[[10]](#ref-10)[[13]](#ref-13). In
  the stance her attacks also get +20% Stun DMG Multiplier against a Stunned
  enemy [[1]](#ref-1).
- **Formation Breaker.** When her Chain Attack hits a Stunned elite or boss for
  the first time, the game stores her EBA stage and sets it to EBA1. She can
  then hold Basic for EBA1, EBA2 and EBA3 in a row, with no Unbridled Spear
  attack between them, and the timer does not run. After EBA3 the stored stage
  comes back. This happens once per Stun [[1]](#ref-1).
- **The Chain Attack also gives Tempered:** +20% EBA DMG for 50 seconds
  [[1]](#ref-1).
- **Her EX Special has two forms.** Out of the stance it costs 60 Energy. In
  the stance it costs 50 Energy and deals over 2.3 times the damage
  [[1]](#ref-1). In this guide, `EX` means the form in the stance.
- **Her Additional Ability** needs a Stun or Support teammate. It gives her up
  to 840 ATK, which grows with her level, and +15% DMG against enemies in the
  Contamination state [[1]](#ref-1). Contamination needs a Wind teammate; see
  [Synergies](#synergies).

## How to play

Prydwen and canna both call Sigrid simple to understand. The difficulty is in
the execution: fitting as many EBAs as possible into a fight, and the most
valuable skills into each Stun [[1]](#ref-1)[[10]](#ref-10). canna adds that she
rewards knowing each boss's attack pattern, because Dodge Counters and
Defensive Assists feed her loop [[11]](#ref-11).

### The loop

1. **When the stance gauge is empty or grey,** land an Unbridled Spear
   attack: the 4th Basic hit, a Dodge Counter or an Assist Follow-Up. While
   the gauge is grey, `EX` also works. The gauge turns blue and a point
   flashes: an EBA is ready [[1]](#ref-1).
2. **When the point flashes,** hold Basic for the EBA. The stage moves up by
   one [[1]](#ref-1).
3. **Before the gauge runs out** (8, 7 or 6 seconds), land the next Unbridled
   Spear attack. This refreshes the stance and gives the next EBA
   [[1]](#ref-1).
4. **Repeat up to EBA3,** then the cycle starts again at EBA1
   [[1]](#ref-1)[[10]](#ref-10).
5. **Before a Stun,** hold EBA3 ready, save at least 50 Energy for `EX`, and
   build Decibels for her Ultimate. Switch Sigrid out to pause the timer if
   the Stun is not ready yet [[1]](#ref-1)[[10]](#ref-10)[[13]](#ref-13).

> [!IMPORTANT]
> **Spend the EBA before the next Unbridled Spear attack.** A second
> Unbridled Spear hit while an EBA is ready only refreshes the timer. It does
> not give a second EBA [[1]](#ref-1).

### Skills to use and skills to skip

| Skill | Input | Use | When or why |
| --- | --- | --- | --- |
| Basic Attack (Frost-Tipped Spear) | Tap Basic ×4 | Use | The 4th hit is an Unbridled Spear attack [[1]](#ref-1) |
| Enhanced Basic (Converging Spear) | Hold Basic, in the stance | Use | Her main damage [[1]](#ref-1) |
| EX Special in the stance (Shattered Jade) | EX, 50 Energy | Use | Unbridled Spear, 2.3× the damage of the other EX. Save it for the Stun [[1]](#ref-1) |
| Chain Attack (Encroaching Ice) | Chain | Use | Unbridled Spear, Tempered, and Formation Breaker on the first hit of a Stun [[1]](#ref-1) |
| Ultimate (Frozen Heavens) | Ult | Use | Unbridled Spear. Use it in the Stun [[1]](#ref-1)[[11]](#ref-11) |
| Defensive Assist → Assist Follow-Up | Defensive Assist, then the follow-up | Use | The Follow-Up is an Unbridled Spear attack. Defensive Assists give many Decibels [[1]](#ref-1)[[10]](#ref-10) |
| Dodge Counter (Counterthrust) | During a Perfect Dodge | Use | Unbridled Spear, and it keeps the stage of her Basic string [[1]](#ref-1) |
| Shield block | Take a hit while charging EBA1 or EBA2 | Situational | Refreshes the stance, gives the next EBA and +100% Daze on it, but deals no damage. Prydwen says the lost time can make it worse than more attacks [[1]](#ref-1) |
| Quick Assist | When the active Agent is launched | Situational | Not an Unbridled Spear attack [[1]](#ref-1) |
| EX Special out of the stance (Scattered Jade) | EX, 60 Energy | Skip | Prydwen says the stance EX "is the only EX that should ever be used" [[1]](#ref-1) |
| Special Attack (Frostflower) | Special | Skip | Not an Unbridled Spear attack [[1]](#ref-1) |
| Dodge, Dash Attack | Dodge | Skip | Standard. Dodge only to survive [[1]](#ref-1) |

### Combos

The combos use the notation `Basic`, `Hold Basic`, `EX`, `Ult`, `Chain` and
`Swap`. `EBA1` to `EBA3` are the stages of `Hold Basic`.

**Out of Stun:** build the stage to EBA3 with Basic ×4, Dodge Counters or
Defensive Assists, then use the EBAs [[10]](#ref-10).

`Basic ×4 → EBA → (Basic ×4, Dodge Counter or Assist Follow-Up) → EBA → ... → EBA3`

canna uses `EX` as the Unbridled Spear attack after an EBA, to skip the slow
first hits of the Basic string [[11]](#ref-11). Keep at least 50 Energy for
the Stun.

**Stun window** (canna, for any team) [[10]](#ref-10):

1. A Support or Stun teammate starts their team buff before the Stun, for
   example their 4-piece King of the Summit or Moonlight Lullaby.
2. A teammate, not Sigrid, triggers the Stun.
3. `Chain` with Sigrid. Formation Breaker starts. Cancel the next Chain prompt,
   so that Sigrid stays on the field.
4. `Hold Basic` until EBA3 (EBA1 → EBA2 → EBA3).
5. `Swap` to a teammate, and trigger a Chain Attack with them.
6. `Chain` with Sigrid again, cancel the next Chain prompt, and `Hold Basic`.
7. `Ult`, then `EX`.

Prydwen gives the same rule for every Stun: fit as many EBAs as possible
between the EX, Chain Attacks and Ultimate. The exact order changes with the
Stun duration, whether the enemy can be Frozen, and the team
[[1]](#ref-1).

### Manual Chain Attacks

Her EBA is a held Basic, so manual Chain Attack mode changes her Stun
combos. In manual mode, an attack that hits while its button is held opens no
Chain Attack window [[12]](#ref-12).

- **Hold an EBA through its hit to stay on Sigrid.** One player cancels the
  next chain "easier with manual chain, especially on Sigrid since she will be
  holding basic atk anyway" [[17]](#ref-17).
- **Spend her resources before the chain.** canna says manual mode "does add
  decent value": with the chain delayed, more `EX` and EBAs fit at the start
  of the Stun. With Dialyn there is less room for this [[10]](#ref-10).
- **Formation Breaker EBAs open no window in any mode.** Her kit says so for
  EBAs in Formation Breaker [[1]](#ref-1).
- **With Dialyn,** release Basic at once for her held Basic, or it costs more.
  See the [Dialyn guide](dialyn.md#manual-chain-attacks).

### Advanced tips

- **Start the Stun with EBA3 ready.** Prydwen calls it a form of skill
  expression: time the attacks, or switch Sigrid out so that the short
  6-second EBA3 timer is still running when the Stun starts. Formation Breaker
  stores the stage, so EBA3 can also wait until the middle of the Stun
  [[1]](#ref-1). Players do the same: keep Sigrid off the field for a few
  seconds before the Stun, with EBA3 ready [[13]](#ref-13).
- **Do not land an Unbridled Spear attack just before the last EBA of
  Formation Breaker.** That EBA uses up a stored EBA too, and the timer starts
  again when it lands [[1]](#ref-1).
- **Use Defensive Assists before the Stun.** They give many Decibels, which
  puts her Ultimate in reach for the Stun [[10]](#ref-10). Getting an Ultimate
  into each Stun window needs good Decibel management [[11]](#ref-11).
- **Use a Dodge Counter in the middle of a Basic string.** It gives an EBA,
  and her Basic string then continues at the same hit:
  `Basic ×3 → Dodge Counter → EBA → Basic (4th hit) → EBA` [[1]](#ref-1).
- **Swap during an EBA animation.** Prydwen times a teammate's Chain
  conversion "while Sigrid is in animation to speed things up"
  [[1]](#ref-1). Players swap to the Stun Agent in the middle of an EBA in
  the same way [[14]](#ref-14).
- **Keep the Stun Agent's field time short.** One player told another to use
  Dialyn on the field only for her EX Special, and to keep Sigrid on the field
  as much as possible [[15]](#ref-15).
- **Expect to retry.** canna compares her to Evelyn: a perfect run can need a
  number of restarts [[10]](#ref-10).

## Synergies

The guide above works with any team that has a Stun Agent or a Support. The
hard synergies below are extras for a player who owns that Agent.

### What Sigrid needs from the team

| Need | Why | Agents that meet it |
| --- | --- | --- |
| A Stun Agent or a Support | Her Additional Ability gives her up to 840 ATK only with one of them [[1]](#ref-1) | Any. canna's tests scored highest with one Stun Agent and one Support, or two Stun Agents [[10]](#ref-10) |
| Extra Chain Attacks | Each Chain Attack is an Unbridled Spear attack, and her first one in a Stun starts Formation Breaker. Prydwen says extra Chain Attacks also help her Decibels [[1]](#ref-1) | Norma, Astra Yao (her Ultimate's Chain Attack conversions) [[1]](#ref-1) |
| A longer Stun | More EBAs, EX and Ultimates fit in the window [[1]](#ref-1) | Norma, Dialyn and Roxy each add 2 seconds [[6]](#ref-6)[[7]](#ref-7)[[8]](#ref-8). Prydwen names Lighter's extension [[1]](#ref-1). These extensions do not stack with similar effects |
| A Wind teammate | Wind puts the enemy in Windswept. Her next Ice hit then triggers Ice Contamination, and her Additional Ability adds 15% DMG [[1]](#ref-1)[[5]](#ref-5) | Roxy, a Wind Stun Agent [[4]](#ref-4). Prydwen lists the lack of Wind as a con [[1]](#ref-1) |
| Buffs that are not CRIT Rate or DMG% | She is already saturated in CRIT Rate and in common multipliers, so these buffs add less [[1]](#ref-1)[[13]](#ref-13) | Rina, for PEN Ratio [[1]](#ref-1) |

### Hard synergy: Norma

> [!NOTE]
> **Only with Norma.** The rest of this guide works without her.

- **Why it works:** with at least 80% Preheated Chamber, Norma's held Basic
  (Hat Trick) triggers the previous Agent's Quick Assist, even on cooldown,
  and replaces it with a Chain Attack [[6]](#ref-6). Swap from Sigrid to
  Norma, use Hat Trick, and Sigrid comes back with a Chain Attack: an
  Unbridled Spear attack, an EBA, and Tempered [[1]](#ref-1). Norma's
  Additional Ability, with an Attack teammate, adds Stun DMG Multiplier, 2
  seconds of Stun, and +20% squad DMG while her turrets are out
  [[6]](#ref-6). Prydwen calls her "the all-around best
  choice" for Sigrid [[1]](#ref-1).
- **How play changes:** Prydwen's sample Stun combo with Norma. Use her
  conversion between EBAs, while Sigrid is in animation [[1]](#ref-1):

  `EBA3 → Chain (Sigrid) → EBA1 → EBA2 → EBA3 → Chain (Sigrid) → EBA1 → EX → EBA2 → Norma's Chain conversion → EBA3 → Ult`

  A player rotation with Norma: Support buff → EBA3 →
  `Swap` Norma mid-animation → Norma Special → Sigrid `Chain` → EBA1-2-3 →
  Norma EX → Sigrid `Chain` → EBA1 → `EX` → EBA2 → `Ult` → EBA3 → Norma Hat
  Trick → Sigrid `Chain` → EBA1 [[14]](#ref-14).
- **Evidence:** Norma is in 6 of Sigrid's 20 ranked teams on Prydwen on
  2026-12-16, including her most-used team in both modes [[1]](#ref-1). In
  canna's tests, Sigrid, Norma and Sunna scored 41.8k in Shiyu Defense, the
  best Stun-and-Support team there [[10]](#ref-10).
- **Without Norma:** Roxy or Dialyn. Players rate Roxy about equal
  ([Roxy](#hard-synergy-roxy)).

### Hard synergy: Roxy

> [!NOTE]
> **Only with Roxy.** The rest of this guide works without her.

- **Why it works:** Roxy is a Wind Stun Agent [[4]](#ref-4). Her Wind
  applies Windswept. The first Ice hit on a Windswept enemy triggers Ice
  Contamination [[5]](#ref-5), which turns on Sigrid's +15% DMG
  [[1]](#ref-1). When any squad member triggers Contamination, Roxy gives the
  squad CRIT DMG on DMG of that Attribute: +0.4% for each 1% of Roxy's CRIT
  Rate, up to +40%, for 50 seconds. Her Additional Ability, with an Attack
  teammate, adds +30% Stun DMG Multiplier, 2 seconds of Stun, +8% direct DMG
  of the Contamination Attribute, and 20 seconds of Windswept
  [[8]](#ref-8).
- **How play changes:** no source describes a change to Sigrid's loop.
- **Evidence:** Roxy is in 5 of Sigrid's 20 ranked teams on 2026-12-16. Sigrid
  with Roxy and Rina has the highest average score of all her ranked teams in
  both modes: 32,543 in Shiyu Defense and 28,618 in Deadly Assault. Its
  appearance rates are 0.09% and 0.02%, so the samples are small
  [[1]](#ref-1). In one thread, 6 replies call Roxy her best Stun Agent, two
  of them only if the team still reaches the same number of Stuns. 2 replies
  prefer Norma for her Chain Attacks, and 2 put the difference at about 2%
  [[16]](#ref-16). Prydwen's synergy notes predate Roxy [[1]](#ref-1).
- **Without Roxy:** Norma. Other Wind Agents also apply Windswept
  [[5]](#ref-5), but only Roxy fills the Stun slot in Sigrid's ranked teams
  [[1]](#ref-1).

### Hard synergy: Dialyn

> [!NOTE]
> **Only with Dialyn.** The rest of this guide works without her.

- **Why it works:** with at least 90 Positive Reviews, a Chain Attack window
  that Dialyn triggers upgrades the next Agent's Chain Attack to an Ultimate
  [[7]](#ref-7). Sigrid's Ultimate is an Unbridled Spear attack
  [[1]](#ref-1). Prydwen says Dialyn allows at least 1 Ultimate in each Stun,
  often 2 [[1]](#ref-1). Dialyn's Additional Ability, with an Attack teammate,
  gives the squad +40% DMG for 15 seconds after her EX Special or Ultimate.
  Her EX hits also deal extra damage equal to 320% of the previous Attack
  Agent's ATK [[7]](#ref-7).
- **How play changes:**
  - Build Sigrid with 4-piece Puffer Electro (+20% Ultimate DMG, and +15% ATK
    for 12 seconds after an Ultimate). Prydwen, canna and players all limit
    this set to Dialyn teams [[1]](#ref-1)[[3]](#ref-3)[[11]](#ref-11)[[13]](#ref-13).
  - A player rotation: Support buff near the full Stun gauge → EBA (ideally
    EBA3) → `Swap` Dialyn mid-animation → Dialyn enhanced Basic triggers the
    Stun → Sigrid `Chain`, upgraded to `Ult` → EBA → Dialyn EX → Sigrid
    `Chain` → EBA1-2-3 → `Ult` → EBA1 → `EX` → EBA2 [[14]](#ref-14). The
    first Sigrid entry is an Ultimate, not a Chain Attack, so Formation Breaker
    comes with the second [[1]](#ref-1).
  - Two Ultimates leave little room for anything else in the Stun
    [[10]](#ref-10). Keep some Energy in case Dialyn has no free Ultimate ready
    [[10]](#ref-10).
- **Evidence:** Dialyn is in 5 of Sigrid's 20 ranked teams on 2026-12-16
  [[1]](#ref-1). In canna's tests, Sigrid, Dialyn and Sunna scored 57.2k in
  Deadly Assault, the highest Deadly Assault score in the video
  [[10]](#ref-10).
- **Manual Chain Attacks:** Dialyn's free Ultimate from her held Basic costs
  more if the button stays held. See the
  [Dialyn guide](dialyn.md#manual-chain-attacks).
- **Without Dialyn:** use Hormone Punk or Dawn's Bloom, not Puffer Electro.

### Poor fits

- **No Stun Agent.** canna's best team of two Supports scored 35.5k in Shiyu
  Defense, against 38.2k to 42.6k for the teams with a Stun Agent. canna adds that those
  stages rewarded Daze [[10]](#ref-10)[[11]](#ref-11).
- **Buffers that give mainly CRIT Rate or DMG%.** Prydwen says she "can be too
  saturated in certain multipliers, which lessen some teammates' value"
  [[1]](#ref-1).
- **M1 Sunna with a PEN Ratio build.** M1 Sunna's DEF reduction lowers the
  value of PEN Ratio. Use a DMG% Disc 5 in that team [[13]](#ref-13).

## Common mistakes

- **Do not use the EX Special outside the stance.** It costs 10 more Energy
  and deals less than half the damage [[1]](#ref-1).
- **Do not use her Special Attack.** It is not an Unbridled Spear attack
  [[1]](#ref-1).
- **Do not land two Unbridled Spear attacks in a row.** The second one only
  refreshes the timer. Spend the EBA between them [[1]](#ref-1).
- **Do not let the gauge run out at EBA2 or EBA3.** The stage drops by one
  [[1]](#ref-1).
- **Do not trigger the Stun with Sigrid if a teammate can.** canna starts the
  Stun with a teammate, so that Sigrid can take the first Chain Attack and
  start Formation Breaker [[10]](#ref-10).
- **Do not overcap CRIT Rate.** Every CRIT Rate substat after the 6th is
  wasted. See [Stat targets](#stat-targets) [[13]](#ref-13).
- **Do not keep the Stun Agent on the field for long** [[15]](#ref-15).

## Teams

The needs are in [Synergies](#synergies). This section ranks complete teams.

Sigrid's ranked teams on Prydwen on 2026-12-16, for the current phases. The
highest has an appearance rate of 0.17%, so these are small samples, and the
current bosses may not suit her [[1]](#ref-1). The scores are the M0 column.

| Team | Shiyu Defense | Deadly Assault |
| --- | --- | --- |
| Norma, Rina + Ultra Jake | Rank 67, 0.17%, 31,799 | Rank 94, 0.05%, 26,600 |
| Norma, Sunna + Ultra Jake or Snap | Rank 70, 0.15%, 30,564 | Rank 101, 0.04%, 24,967 |
| Roxy, Rina + Ultra Jake or Snap | Rank 99, 0.09%, 32,543 | Rank 131, 0.02%, 28,618 |
| Roxy, Sunna + Biggest Fan | Rank 99, 0.09%, 32,016 | |
| Dialyn, Astra Yao + Snap or Birkblick | Rank 74, 0.14%, 27,488 | Rank 122, 0.03%, 21,874 |
| Norma, Astra Yao + Ultra Jake | Rank 77, 0.13%, 29,556 | Rank 131, 0.02%, 23,277 |
| Dialyn, Sunna + Snap or Biggest Fan | Rank 99, 0.09%, 29,032 | Rank 131, 0.02%, 22,766 |
| Lycaon, Rina + Butler | | Rank 131, 0.02%, 22,336 |

The most common Bangboo are Ultra Jake and Snap, 7 of 20 teams each
[[1]](#ref-1).

canna's tests on the creator beta server in August 2026 [[10]](#ref-10):

| Team | Shiyu Defense | Deadly Assault |
| --- | --- | --- |
| Sigrid, Dialyn, Norma | 42.6k | 45.2k |
| Sigrid, Norma, Sunna | 41.8k | 52.1k |
| Sigrid, Dialyn, Sunna | 40.3k | 57.2k |
| Sigrid, Lighter, Sunna | 38.7k | 49.9k |
| Sigrid, Norma, Astra Yao | 38.4k | 47.9k |
| Sigrid, Sunna, Astra Yao | 35.5k | 40.9k |

Supports: Prydwen rates Sunna as the best for most players. Rina can match or
beat her at equal Stun counts ("especially at M2+"), because PEN Ratio is
unsaturated on Sigrid [[1]](#ref-1). One player rates M1 Rina equal to M0
Sunna, and better with M2 Sigrid [[13]](#ref-13). Astra Yao is strong for her
Chain Attack conversions [[1]](#ref-1).

Budget: Lycaon, a standard Agent, gives good buffs and Daze, and matches Ice
weaknesses [[1]](#ref-1). Prydwen lists Sigrid, Lycaon and Rina as one of its
four example teams [[1]](#ref-1).

## Build

### Drive Discs

| 4-piece | Use it when |
| --- | --- |
| Hormone Punk | Any team. +25% ATK for 10 seconds on entering combat or switching in, once every 20 seconds [[3]](#ref-3) |
| Dawn's Bloom | Any team. +20% Basic Attack DMG, and +20% more for 25 seconds after an EX or Ultimate [[3]](#ref-3). Use `EX` just before or at the start of a combo [[1]](#ref-1) |
| Puffer Electro | Only with Dialyn [[1]](#ref-1)[[11]](#ref-11)[[13]](#ref-13) |
| Astral Voice | Only with Astra Yao, who then wears Moonlight Lullaby, so the team gets both buffs [[13]](#ref-13) |

Hormone Punk and Dawn's Bloom are close, and the sources rank them
differently (see [Source conflicts](#source-conflicts)). Hormone Punk's buff
lasts 10 seconds of every 20 [[3]](#ref-3), and it is best when it is up in
the Stun [[13]](#ref-13). Sigrid swaps in often during a Stun, so it often triggers
there anyway [[13]](#ref-13). Dawn's Bloom is easier: its condition is an EX
or an Ultimate [[3]](#ref-3). Choose the set with the better substats
[[13]](#ref-13).

| 2-piece | Effect | Notes |
| --- | --- | --- |
| Puffer Electro | PEN Ratio +8% | Recommended, but less useful with M1 Sunna [[1]](#ref-1)[[13]](#ref-13) |
| Branch & Blade Song | CRIT DMG +16% | [[1]](#ref-1)[[11]](#ref-11)[[13]](#ref-13) |
| Hormone Punk, Astral Voice | ATK +10% | [[1]](#ref-1)[[13]](#ref-13) |
| Polar Metal, Notes From the Chained | Ice DMG +10% | Can fall behind, because DMG% is a common team buff [[10]](#ref-10)[[11]](#ref-11)[[13]](#ref-13) |

> [!WARNING]
> **Do not use Woodpecker Electro**, as a 2-piece or a 4-piece. Its CRIT Rate
> overcaps her [[10]](#ref-10)[[11]](#ref-11). **Do not use 4-piece Branch &
> Blade Song.** Its CRIT DMG needs 115 Anomaly Mastery [[3]](#ref-3), and
> Sigrid has 92 [[13]](#ref-13).

### Main stats

| Disc | Main stat | Notes |
| --- | --- | --- |
| 4 | CRIT DMG or ATK% | Prydwen puts CRIT DMG first. Players find them about equal. Use the one with better substats [[1]](#ref-1)[[13]](#ref-13) |
| 5 | PEN Ratio | Her other damage stats are saturated, so PEN Ratio is worth more [[1]](#ref-1)[[13]](#ref-13). Ice DMG is one to two substats behind. Use it instead with M1 Sunna or with Lycaon, who gives no DMG% [[13]](#ref-13). Against a boss with low DEF, PEN Ratio also loses value [[15]](#ref-15) |
| 6 | ATK% | [[1]](#ref-1)[[10]](#ref-10)[[13]](#ref-13) |

### Stat targets

| Stat | Target | Why | What players report |
| --- | --- | --- | --- |
| CRIT Rate | 33.8% on the stat screen, which is 99.8% in combat | 5% base + 14.4% from Core Skill enhancements = 19.4% on the stat screen. +66% from the stance makes 85.4% in combat. 6 CRIT Rate substats add the missing 14.4% [[1]](#ref-1)[[2]](#ref-2)[[13]](#ref-13) | Two comments give the same math. A 7th roll gives 36.2%, which is wasted [[13]](#ref-13) |
| ATK | 3,000 to 3,400 or more | Prydwen's endgame range [[1]](#ref-1). canna aims for 3,000 [[10]](#ref-10) | One player reports 3,500 ATK and 186% CRIT DMG [[15]](#ref-15) |
| CRIT DMG | 150% to 210% or more | Prydwen's range. The W-Engine and Disc 4 make it wide [[1]](#ref-1). canna aims for 230% [[10]](#ref-10) | |
| Substat count | 30 or more, aim for 40 | | The build guide's author [[13]](#ref-13) |

A first goal from canna: 2,500 ATK, 85% CRIT Rate in combat (no CRIT Rate
substats) and 140% to 170% CRIT DMG [[10]](#ref-10)[[11]](#ref-11).

> [!IMPORTANT]
> All CRIT Rate targets assume her Core Skill at the maximum level, where the
> stance gives +66%. At level 1 it gives +33% [[1]](#ref-1). Level her Core
> Skill first [[10]](#ref-10).

### Substats

CRIT Rate until 6 rolls (33.8% on the stat screen) > CRIT DMG = ATK% > PEN >
flat ATK [[1]](#ref-1). Flat PEN is almost as good as CRIT DMG with her
signature W-Engine, a PEN Ratio Disc 5 and Puffer Electro [[13]](#ref-13).

### W-Engines

| W-Engine | Prydwen value | Notes |
| --- | --- | --- |
| Knight's Extolment (signature) | 100%, 116.85% at max copies | 48% CRIT DMG main stat. Basic and EX hits give up to 2 stacks of +32% CRIT DMG, and 2 stacks ignore 20% Ice RES [[10]](#ref-10). Use an EX early for the 2nd stack [[1]](#ref-1). 79% usage [[1]](#ref-1) |
| The Brimstone | 80.03%, 89.96% at max copies | Best non-limited choice. Her frequent Basics keep its stacks up [[1]](#ref-1). 15.8% usage [[1]](#ref-1) |
| Severed Innocence | 82.87% | Soldier 0 - Anby's signature [[1]](#ref-1). Sigrid cannot trigger Aftershocks, so it loses its last stack [[10]](#ref-10)[[11]](#ref-11). One player says max-copy Brimstone beats it by 5% to 8% [[13]](#ref-13) |
| Starlight Engine | 73.69% | Craftable. Gilded Blossom performs about the same [[1]](#ref-1)[[13]](#ref-13) |

### Skill priority

canna levels the Core Skill first, then Basic Attack, then Special and Chain
Attack evenly, then Assist, then Dodge [[10]](#ref-10). Prydwen gives Basic
Attack > Chain Attack > Special > Assist > Dodge [[1]](#ref-1).

## Mindscapes

| Mindscape | Effect | Value |
| --- | --- | --- |
| M1 | +25% ATK. After EBA3, re-enters the stance with an extra EBA use, and an overflow adds 100% ATK as Ice DMG [[1]](#ref-1) | About +17% damage [[10]](#ref-10) |
| M2 | +24% PEN Ratio for Unbridled Spear attacks and EBAs, +2 seconds of stance, +10% Decibel generation [[1]](#ref-1) | About +13% damage [[10]](#ref-10). PEN Ratio gains more value at M2 [[13]](#ref-13) |
| M4 | +18% DMG for 8 seconds on each stance gain, up to 40 seconds [[1]](#ref-1) | |
| M6 | Extra Ice DMG on each EBA, and no limit on Formation Breaker per Stun [[1]](#ref-1) | canna calls it a large increase [[10]](#ref-10) |

canna rates the signature W-Engine above M1 [[10]](#ref-10). One player says an
owner of a max-copy Brimstone may prefer M1 to the signature
[[13]](#ref-13).

## Source conflicts

- **Best general 4-piece.** Prydwen puts Hormone Punk first and Dawn's Bloom
  close behind [[1]](#ref-1). canna's first video put Dawn's Bloom first
  [[10]](#ref-10), and the newer team video puts Hormone Punk first when its
  uptime is kept [[11]](#ref-11). The r/Sigrid_Mains build guide calls them
  about equal [[13]](#ref-13). This guide treats them as equal.
- **Disc 4.** Prydwen puts CRIT DMG above ATK% [[1]](#ref-1). Players find
  them about equal [[13]](#ref-13). This guide lists both.
- **Disc 5.** Prydwen gives only PEN Ratio [[1]](#ref-1). canna lists Ice DMG,
  PEN Ratio or ATK% [[10]](#ref-10). This guide follows Prydwen and the player
  build guide, with the exceptions that the build guide names
  [[13]](#ref-13).
- **Substat order.** Prydwen: CRIT DMG = ATK%, then PEN [[1]](#ref-1). The
  build guide: ATK%, then CRIT DMG, then flat PEN [[13]](#ref-13). canna: CRIT
  DMG, then ATK% [[10]](#ref-10). This guide follows Prydwen.
- **The Brimstone at max copies.** One player calls it "a couple percent"
  from the signature [[13]](#ref-13). Prydwen's numbers put it about 10% below
  [[1]](#ref-1). This guide follows Prydwen.
- **Budget CRIT DMG.** canna gives 140% in the guide and 170% in the team
  video [[10]](#ref-10)[[11]](#ref-11). This guide gives the range.
- **The stance CRIT Rate.** Prydwen's kit view shows +33%, at Core Skill level
  1. Its review, canna and players use +66% [[1]](#ref-1)[[10]](#ref-10)[[13]](#ref-13).
  This guide uses +66% for a maxed Core Skill.
- **Faction.** Prydwen lists "Unknown Faction" [[1]](#ref-1). The wiki lists
  the Airspace Patrol Department [[2]](#ref-2). This guide follows the wiki.
- **Roxy or Norma.** Prydwen's 3.1 notes rank Norma first, before Roxy's
  release [[1]](#ref-1). Players are split, with a gap of about 2% where they
  measure it [[16]](#ref-16). This guide lists both as hard synergies.
- **Stun opener.** Prydwen opens the Stun with EBA3 before her Chain Attack
  [[1]](#ref-1). canna starts with her Chain Attack [[10]](#ref-10). Both work:
  Formation Breaker stores the stage, so EBA3 is not lost [[1]](#ref-1).

## Sources

<details open>
<summary>Game data and Prydwen</summary>

1. <a id="ref-1"></a>[Prydwen: Sigrid](https://www.prydwen.gg/zenless/characters/sigrid)
   — kit text with the Core Passive at level 1, review with "How to play"
   and the Norma combo, W-Engine and Drive Disc rankings, stat targets,
   synergy notes, and the ranked teams of 2026-12-16 (names through the CSS
   extractor). Review, build and teams from Patch 3.1
2. <a id="ref-2"></a>[Zenless Zone Zero Wiki: Sigrid de L'Azur](https://zenless-zone-zero.fandom.com/wiki/Sigrid_de_L%27Azur)
   — Core Skill enhancement (CRIT Rate 4.8%), faction, release date
3. <a id="ref-3"></a>[Prydwen: Drive Disk Sets](https://www.prydwen.gg/zenless/disk-drives)
   — the text of each set
4. <a id="ref-4"></a>Prydwen agent pages — the Attribute and Specialty of
   [Roxy](https://www.prydwen.gg/zenless/characters/roxy),
   [Norma](https://www.prydwen.gg/zenless/characters/norma),
   [Dialyn](https://www.prydwen.gg/zenless/characters/dialyn),
   [Sunna](https://www.prydwen.gg/zenless/characters/sunna),
   [Rina](https://www.prydwen.gg/zenless/characters/rina) and
   [Nangong Yu](https://www.prydwen.gg/zenless/characters/nangong-yu)

</details>

<details open>
<summary>Guide sites and videos</summary>

5. <a id="ref-5"></a>[Icy Veins: Wind Attribute, Anomaly Effect and Characters](https://www.icy-veins.com/zenless-zone-zero/wind-attribute-anomaly-effect-and-characters)
   — Windswept and Contamination
6. <a id="ref-6"></a>[Icy Veins: Norma Skills, Kit and Mindscapes](https://www.icy-veins.com/zenless-zone-zero/norma-profile-skills-mindscapes)
   — Norma's Chain Attack conversion and Additional Ability
7. <a id="ref-7"></a>[Icy Veins: Dialyn Skills, Kit and Mindscapes](https://www.icy-veins.com/zenless-zone-zero/dialyn-profile-skills-mindscapes)
   — Dialyn's Chain-to-Ultimate upgrade and Additional Ability
8. <a id="ref-8"></a>[Icy Veins: Roxy Skills, Kit and Mindscapes](https://www.icy-veins.com/zenless-zone-zero/roxy-profile-skills-mindscapes)
   — Roxy's Contamination buff and Additional Ability. Updated for 3.4
9. <a id="ref-9"></a>[Game8: Zenless Zone Zero](https://game8.co/games/Zenless-Zone-Zero)
    — Sigrid in the list of S-Rank characters
10. <a id="ref-10"></a>[canna: IS SHE VOID HUNTER LEVEL?! The BEST Guide to Sigrid](https://www.youtube.com/watch?v=rA5rqYK_8yA)
   — 2026-08-14, creator captions, beta footage. Parts used:
   [how she works](https://youtu.be/rA5rqYK_8yA?t=40),
   [kit](https://youtu.be/rA5rqYK_8yA?t=69),
   [skill priority](https://youtu.be/rA5rqYK_8yA?t=277),
   [combos](https://youtu.be/rA5rqYK_8yA?t=296),
   [Stun combo](https://youtu.be/rA5rqYK_8yA?t=359),
   [W-Engines](https://youtu.be/rA5rqYK_8yA?t=408),
   [Drive Discs](https://youtu.be/rA5rqYK_8yA?t=499),
   [stats](https://youtu.be/rA5rqYK_8yA?t=544),
   [teams](https://youtu.be/rA5rqYK_8yA?t=585),
   [Mindscapes](https://youtu.be/rA5rqYK_8yA?t=784),
   [pros and cons](https://youtu.be/rA5rqYK_8yA?t=864).
   Captions in `zenless-zone-zero/captions/sigrid/`
11. <a id="ref-11"></a>[canna: I Tested EVERY Sigrid Team in Zenless Zone Zero](https://www.youtube.com/watch?v=MX9tIHhYsek)
    — 2026-08-19, auto-captions, beta footage. Parts used:
    [how she works](https://youtu.be/MX9tIHhYsek?t=64),
    [kit](https://youtu.be/MX9tIHhYsek?t=170),
    [double Support](https://youtu.be/MX9tIHhYsek?t=374),
    [build](https://youtu.be/MX9tIHhYsek?t=632),
    [Drive Discs](https://youtu.be/MX9tIHhYsek?t=693),
    [stats](https://youtu.be/MX9tIHhYsek?t=753),
    [pros and cons](https://youtu.be/MX9tIHhYsek?t=778).
    Captions in `zenless-zone-zero/captions/sigrid/`

12. <a id="ref-12"></a>[Game8: How to Do Chain Attacks](https://game8.co/games/Zenless-Zone-Zero/archives/435717)
    — Chain Attack windows and manual Chain Attack mode

</details>

<details open>
<summary>Reddit</summary>

13. <a id="ref-13"></a>[r/Sigrid_Mains: Shorthand guide on building Sigrid](https://www.reddit.com/r/Sigrid_Mains/comments/1vob95i/shorthand_guide_on_building_sigrid/)
    — 2026-08-14, 54 comments. Sets, main stats, the CRIT Rate math,
    substats, W-Engines, and the discussion of the sets and Supports
14. <a id="ref-14"></a>[r/Sigrid_Mains: How would I do stun rotations on Sigrid?](https://www.reddit.com/r/Sigrid_Mains/comments/1w92t6m/how_would_i_do_stun_rotations_on_sigrid/)
    — 2026-09-06, 11 comments. Player Stun rotations with Dialyn and Norma
15. <a id="ref-15"></a>[r/Sigrid_Mains: How can I improve? 17k Sanguine Seeker](https://www.reddit.com/r/Sigrid_Mains/comments/1w2uhp3/how_can_i_improve_17k_sanguine_seeker/)
    — 2026-08-30, 12 comments. PEN Ratio against a low-DEF boss, Stun Agent
    field time
16. <a id="ref-16"></a>[r/Sigrid_Mains: Roxy good for sigrid?](https://www.reddit.com/r/Sigrid_Mains/comments/1wsqayu/roxy_good_for_sigrid/)
    — 2026-09-28, 27 comments. Roxy against Norma
17. <a id="ref-17"></a>[r/DialynMainsZZZ: How do you do stun rotations with Dialyn?](https://www.reddit.com/r/DialynMainsZZZ/comments/1wj4yzg/how_do_you_do_stun_rotations_with_dialyn/)
    — 2026-09-17, 11 comments. Manual mode with Sigrid's held Basic

</details>
