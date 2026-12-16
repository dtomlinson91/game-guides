# Yixuan guide

Yixuan is an S-Rank Rupture Agent of the Yunkui Summit [[1]](#ref-1)[[3]](#ref-3).
Her Attribute is Auric Ink, a form of Ether with its own Anomaly gauge
[[1]](#ref-1). She is an on-field damage dealer. Her damage is Sheer DMG,
which scales with her Max HP and ignores enemy DEF, and she has two
Ultimates [[1]](#ref-1). The kit text is long, but the play is one cycle:
parry and dodge to build her resources, then spend all of them in the Stun
[[1]](#ref-1)[[10]](#ref-10).

Written for version 3.4, on 2026-12-16. Yixuan released in version 2.0 and was
last on a banner in version 2.6 [[3]](#ref-3)[[10]](#ref-10). Prydwen's review
dates from Patch 2.4, and its build and teams from Patch 2.5 [[1]](#ref-1).
canna's newest Yixuan guide is from 2026-02-03, for her 2.6 rerun, with
creator beta footage [[9]](#ref-9). canna's Ju Fufu guide of 2026-11-30 adds
Yixuan team tests for version 3.4 [[12]](#ref-12).

> [!TIP]
> **The loop:** out of the Stun, parry enemy attacks with `Hold Special →
> Special → Special`. Enter the Stun with about 80 Technique Points and 90 or
> more Adrenaline. In the Stun: `Hold Basic → Ult (Talisman) → Chain (Stun
> Agent) → Chain (Yixuan) → Ult (Skyshade) → Hold Basic` until the Stun ends.
> After the Stun, `Hold Dodge` (Auric Array) to refill Adrenaline.

- [Quick reference](#quick-reference)
- [How Yixuan works](#how-yixuan-works)
- [How to play](#how-to-play)
  - [The loop](#the-loop)
  - [Skills to use and skills to skip](#skills-to-use-and-skills-to-skip)
  - [Combos](#combos)
  - [The Chain Trigger Tech](#the-chain-trigger-tech)
  - [Manual Chain Attacks](#manual-chain-attacks)
  - [Advanced tips](#advanced-tips)
- [Synergies](#synergies)
  - [What Yixuan needs from the team](#what-yixuan-needs-from-the-team)
  - [Hard synergy: Lucia](#hard-synergy-lucia)
  - [Hard synergy: Dialyn](#hard-synergy-dialyn)
  - [Hard synergy: Ju Fufu](#hard-synergy-ju-fufu)
  - [Poor fits](#poor-fits)
- [Common mistakes](#common-mistakes)
- [Teams](#teams)
  - [Best teams](#best-teams)
  - [Alternatives](#alternatives)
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
| Role | Main DPS, Rupture, on the field. Her burst goes into the Stun |
| Loop | Parry out of the Stun. In the Stun: Cloud-Shaper → Talisman → Chain → Chain → Skyshade → Cloud-Shaper until it ends. Then Auric Array |
| Before each Stun | About 80 Technique Points, 90 or more Adrenaline, a full Decibel bar |
| Drive Discs | 4-piece Yunkui Tales. 2-piece Woodpecker Electro or Branch & Blade Song (Chaotic Metal also works) |
| Main stats | Disc 4 CRIT Rate or CRIT DMG, Disc 5 Ether DMG (HP% close), Disc 6 HP% |
| Stat targets | HP 16,000 to 18,000, CRIT Rate 80% to 100% in combat, CRIT DMG 140% to 160% or more |
| Substats | CRIT Rate = CRIT DMG > HP% > ATK% > flat HP. PEN and Energy Regen do nothing |
| W-Engine | Qingming Birdcage > Cauldron of Clarity > Radiowave Journey ≈ Puzzle Sphere |
| Most-used team | Yixuan, Dialyn, Lucia + Belion |
| Budget team | Yixuan, Pan Yinhu, Pulchra (M6) or Koleda |
| Hard synergies | [Lucia](#hard-synergy-lucia), [Dialyn](#hard-synergy-dialyn), [Ju Fufu](#hard-synergy-ju-fufu) |

## How Yixuan works

Two bars drive her play: Adrenaline and Technique Points. Everything else in
the kit feeds or spends them [[1]](#ref-1).

- **Sheer Force and Sheer DMG.** All her Auric Ink DMG is Sheer DMG. It
  ignores enemy DEF and uses Sheer Force as its multiplier. Every Rupture Agent
  turns 30% of ATK into Sheer Force, and Yixuan also gets 0.1 Sheer Force for
  each point of Max HP. So HP is her main stat, and PEN and DEF reduction do
  nothing for her [[1]](#ref-1).
- **Adrenaline** replaces Energy, and Energy Regen does not affect it. She
  starts each fight with a full bar of 120 [[1]](#ref-1)[[10]](#ref-10). She
  gains it from:
  - 2 each second, passively
  - 10 from each Perfect Block (a timed parry, see below)
  - 5 from a Perfect Dodge, at most once each second
  - 5, and a lightning strike for 225% of her Sheer Force, when a Perfect
    Assist switches her out
  - a regeneration for 10 seconds after a teammate's Ultimate. A repeat only
    refreshes the time
  - 10 when her Auric Ink Anomaly triggers, once every 10 seconds
  - 7 each second for up to 3 seconds (21) in Auric Array
    [[1]](#ref-1)
- **Technique Points** are the golden bar under her portrait. She gets 0.667
  for each point of Adrenaline she spends, up to 120. 120 Technique Points
  equal 180 Adrenaline spent [[1]](#ref-1)[[3]](#ref-3).
- **Two Ultimates.** Qingming Skyshade ("Skyshade" in this guide) costs a full
  Decibel bar and redistributes the squad's HP evenly. Endless Talisman
  Suppression ("Talisman", which players call "Tali ult") costs 120 Technique Points
  and no Decibels. **If both are ready, the Ultimate button uses Talisman
  first** [[1]](#ref-1)[[3]](#ref-3). After either one she enters Meditation:
  +40% CRIT DMG for 15 seconds [[1]](#ref-1).
- **Auric Ink Point.** Talisman gives one, shown to the right of the Technique
  bar. Hold Dodge to spend it on Auric Array: she channels for up to 3 seconds,
  invulnerable, gets 21 Adrenaline, and ends with the Qingming Eruption blast
  [[1]](#ref-1)[[10]](#ref-10).
- **Three EX Specials.**
  - Ink Manifestation (press or hold Special, 40 Adrenaline) is a charge that
    blocks attacks. A block at the moment the charge starts, or against an
    enemy's red or yellow flash, is a Perfect Block. It negates the hit and
    refunds 10 Adrenaline. It continues with Celestial Cloud Blitz - Break
    (Special, free) and Qingming Eruption - Break (Special, 20 Adrenaline)
    [[1]](#ref-1)[[11]](#ref-11).
  - Cloud-Shaper (hold Basic, with enough Adrenaline) charges for up to 2
    seconds and uses up to 60 Adrenaline. It ends with an orb explosion,
    Ashen Ink Becomes Shadows. Both parts deal +30% DMG to Stunned enemies
    [[1]](#ref-1)[[11]](#ref-11).
- **Her Additional Ability** needs a Stun, Support or Defense teammate. It
  gives the Adrenaline from teammates' Ultimates and Perfect Assists, the +30%
  Cloud-Shaper DMG, and Meditation [[1]](#ref-1).
- **Her Core Skill level matters.** At the maximum level it gives +60% DMG to
  Auric Array, Qingming Eruption, her EX Specials, Assist Follow-Up, Chain
  Attack and Ultimates. Prydwen's kit view, at level 1, shows +30%
  [[1]](#ref-1)[[3]](#ref-3).

## How to play

Prydwen calls her "simpler to put in practice" than her kit, and canna says
she feels "way more complicated to read [...] than to actually play"
[[1]](#ref-1)[[10]](#ref-10). She wants a lot of field time. Her Adrenaline
comes from parries, Perfect Dodges and Perfect Assists, so she is strongest
against an aggressive enemy and weaker against one that rarely attacks
[[1]](#ref-1)[[9]](#ref-9). Watch the Adrenaline bar and the Technique bar.

### The loop

1. **When an enemy attack flashes or is about to hit,** hold Special to parry
   with Ink Manifestation. Then press Special twice for the two Break
   follow-ups. This string has the best damage for its Adrenaline. It spends
   60 Adrenaline, gets 10 back on a Perfect Block, and gives 40 Technique
   Points [[1]](#ref-1)[[9]](#ref-9). Use at least one string before each
   Stun [[1]](#ref-1).
2. **When Adrenaline is low,** use Perfect Dodges and Dodge Counters, Basic
   Attacks, and Perfect Assists to swap out. A Perfect Assist also gives the
   Stun Agent field time to build Daze [[1]](#ref-1).
3. **Before the Stun,** have about 80 Technique Points, at least 90 Adrenaline
   and a full Decibel bar [[1]](#ref-1)[[10]](#ref-10). Do not use Cloud-Shaper
   yet [[1]](#ref-1)[[9]](#ref-9).
4. **In the Stun,** spend everything: Cloud-Shaper, both Ultimates and a Chain
   Attack, then Cloud-Shaper until the Stun ends. See [Combos](#combos).
5. **After the Stun,** hold Dodge for Auric Array to get 21 Adrenaline back,
   then return to step 1. Prydwen saves Auric Array for this point. canna
   also uses it in the Stun, unless Adrenaline is already full
   [[1]](#ref-1)[[9]](#ref-9).

> [!IMPORTANT]
> **Enter every Stun with about 80 Technique Points and at least 90
> Adrenaline.** The first Cloud-Shaper spends up to 60 Adrenaline, which gives
> 40 Technique Points: 80 + 40 = 120, so Talisman is ready in the Stun. The
> rest of the Adrenaline pays for more Cloud-Shapers. canna sets the same
> 80-point requirement, and Prydwen calls 90 to 100 Adrenaline "a good base,
> but the more the better" [[1]](#ref-1)[[10]](#ref-10).

### Skills to use and skills to skip

| Skill | Input | Use | When or why |
| --- | --- | --- | --- |
| EX: Ink Manifestation | Press or hold Special, 40 Adrenaline | Use | Out of the Stun, against an enemy attack. A Perfect Block refunds 10 Adrenaline [[1]](#ref-1) |
| EX: Celestial Cloud Blitz - Break, Qingming Eruption - Break | Special after Ink Manifestation. The second costs 20 Adrenaline | Use | The best damage for its Adrenaline out of the Stun [[1]](#ref-1) |
| EX: Cloud-Shaper → Ashen Ink Becomes Shadows | Hold Basic, with Adrenaline. Up to 60 | Use in the Stun | +30% DMG to Stunned enemies. "Outside of Stun, this EX Special can be ignored" [[1]](#ref-1). Players call it "hold BA" [[20]](#ref-20) |
| Ultimate: Endless Talisman Suppression | Ult, 120 Technique Points | Use | In the Stun. Gives the Auric Ink Point. Takes priority over Skyshade [[1]](#ref-1) |
| Ultimate: Qingming Skyshade | Ult, full Decibels | Use | In the Stun [[1]](#ref-1) |
| Chain Attack: Auric Ink Rush | Chain | Use | One Chain into Yixuan in Prydwen's Stun combo [[1]](#ref-1) |
| Perfect Assist | Swap out as an enemy attacks | Use | 5 Adrenaline, a lightning strike, and time for the Stun Agent [[1]](#ref-1) |
| Dodge Counter | After a Perfect Dodge | Use | The Perfect Dodge gives 5 Adrenaline [[1]](#ref-1) |
| Auric Array → Qingming Eruption | Hold Dodge with an Auric Ink Point, also straight after an Ultimate or Qingming Eruption - Break | Situational | 21 Adrenaline. After the Stun, or in it when Adrenaline is not full [[1]](#ref-1)[[9]](#ref-9) |
| Ink-Veil Cloud Coalescence | Hold Dodge, with no Auric Ink Point | Situational | After the 4th Basic hit, then swap out: it keeps hitting off the field [[10]](#ref-10). Prydwen: use it sparingly, because it blocks Perfect Assists and Dodge Counters [[1]](#ref-1) |
| Basic Attack: Cirrus Strike | Tap Basic | Situational | Filler while waiting for an enemy attack. A Quick Assist or Dodge Counter leads into the 4th hit, a Dash Attack into the 3rd [[1]](#ref-1) |
| Quick Assist | When the active Agent is launched | Situational | Then the 4th Basic hit [[1]](#ref-1)[[10]](#ref-10) |
| Special Attack: Shadow-Ignition | Special, without the Adrenaline for an EX | Skip | No source uses it in a route |
| Dodge: Nimbus Step | Hold Dodge while moving the stick | Skip | Flight for movement. It helps to chase a moving enemy [[1]](#ref-1)[[10]](#ref-10) |

### Combos

The combos use `Hold Special`, `Special`, `Hold Basic` (Cloud-Shaper), `Hold
Dodge` (Auric Array), `Ult (Talisman)`, `Ult (Skyshade)`, `Chain`, `Cancel`
(cancel the next Chain prompt) and `Swap`.

**Out of the Stun** (Prydwen and canna):

`Hold Special (Perfect Block) → Special → Special` on each enemy attack
[[1]](#ref-1)[[10]](#ref-10).

Between attacks, canna's fastest loop: `Quick Assist or Dodge Counter → Basic
(4th hit) → Hold Dodge (Ink-Veil) → Swap` [[10]](#ref-10). Prydwen limits it
(see the skill table) [[1]](#ref-1).

**Stun, standard** (Prydwen) [[1]](#ref-1):

`Hold Basic → Ult (Talisman, Chain Trigger Tech) → Chain (Stun Agent) → Chain
(Yixuan) → Ult (Skyshade) → Hold Dodge (optional) → Hold Basic → Hold Basic`

The Chain into the Stun Agent starts their 4-piece King of the Summit
[[1]](#ref-1). Leave out Auric Array if the run needs that Adrenaline later
[[1]](#ref-1). Players use the same shape [[25]](#ref-25).

**Stun, Skyshade first** (Prydwen's "most optimal") [[1]](#ref-1):

`Ult (Skyshade) → Cancel → Hold Basic → Ult (Talisman, Chain Trigger Tech) →
Chain (Stun Agent) → Chain (Yixuan) → Hold Basic → Hold Basic`

Meditation starts sooner and no Decibels go to waste. There is no time for
Auric Array, so when the Decibels are not needed it can deal less than the
standard combo [[1]](#ref-1). Talisman takes priority, so this combo needs
fewer than 120 Technique Points at the start [[1]](#ref-1). Players use this
order with Ju Fufu and Astra Yao (see [Ju Fufu](#hard-synergy-ju-fufu))
[[18]](#ref-18).

**Stun, double Chain** (canna, 2026) [[9]](#ref-9):

1. A teammate, not Yixuan, triggers the Stun. `Chain (Yixuan)`.
2. `Hold Basic`. `Swap` out before Yixuan opens the Chain prompt herself.
3. A teammate opens a new prompt with a heavy attack. `Chain (Yixuan)`.
4. `Ult (Talisman) → Ult (Skyshade)`.
5. `Hold Dodge` (Auric Array), or keep it for later if Adrenaline is full.
6. `Hold Basic` until the Stun ends.

A Chain prompt offers only the other two Agents [[8]](#ref-8), so a teammate
must open the prompt that brings Yixuan back. With Dialyn, canna skips step 3:
there is not enough time [[9]](#ref-9).

### The Chain Trigger Tech

This is Prydwen's name for the hardest part of her combo. Players call it the
"ult cancel" or "Tali ult cancel" [[1]](#ref-1)[[18]](#ref-18)[[19]](#ref-19).
It lets the Stun Agent's Chain Attack run while Talisman is still playing.

1. Hold Basic for Cloud-Shaper.
2. After a short time, release Basic and press Ult for Talisman.
3. The Ashen Ink orb lands after the Ultimate cutscene and opens a Chain
   prompt while Talisman plays. Choose the Stun Agent. Talisman finishes off
   the field [[1]](#ref-1)[[19]](#ref-19).

- **Too early,** and she casts no orb, so there is no prompt. **Too late,** and
  the orb lands before the Ultimate [[1]](#ref-1).
- **Timing.** One player releases Basic and presses Ult almost at once, in a
  window of "6 or 7 frames". Another counts 2.5 seconds from when the orb
  appears [[19]](#ref-19).
- **Some Chain Attacks are too fast.** After a Trigger Chain, Talisman is not
  finished when Yixuan's Chain starts, so a third Agent's Chain must come
  between them. Dialyn's Chain alone is enough, if the player waits in the
  Chain prompt as long as possible [[1]](#ref-1).
- **It is optional.** Without it the combo still works, with less time left
  for Cloud-Shapers [[1]](#ref-1). One player calls it "just style points" that
  save almost no time [[19]](#ref-19).

### Manual Chain Attacks

In manual mode, an attack that hits while its button is held opens no Chain
prompt [[8]](#ref-8). Players sum it up as "tap to trigger chain, hold to
suppress chain". For an attack that is itself held, release the button after
the attack starts if you want the prompt [[27]](#ref-27).

Her one held skill that matters in the Stun is Cloud-Shaper (`Hold Basic`).
Its heavy hit is the Ashen Ink orb, which opens a Chain prompt on a Stunned
enemy [[1]](#ref-1).

| Cloud-Shaper in the Stun | Released before the orb lands | Held through the orb |
| --- | --- | --- |
| Result | The orb opens a Chain prompt for the other two Agents [[1]](#ref-1)[[8]](#ref-8) | No prompt. Yixuan stays on the field [[8]](#ref-8) |
| Use it for | The Chain Trigger Tech, which already releases Basic before Ult [[1]](#ref-1) | The Cloud-Shapers at the end of the Stun, when a Chain is still left |

No Yixuan source tests the "held through the orb" column. It follows from the
manual mode rule [[8]](#ref-8). Her other held inputs, `Hold Special` and
`Hold Dodge`, are not part of her Stun combos, and no source says how they
behave with manual mode.

What manual mode changes in her Stun:

- **The last Cloud-Shapers.** A boss Stun allows 3 Chains in a row
  [[8]](#ref-8). In Prydwen's combo, a third Chain is still left after `Chain
  (Yixuan)`, so each later orb can bring the prompt back. In auto mode, cancel
  each one. In manual mode, keep holding Basic through the orb
  [[1]](#ref-1)[[8]](#ref-8).
- **canna's manual-mode combo.** canna's 2.0 guide has a second Stun combo for
  players who use manual mode. It keeps the Auric Ink Point until after the
  first EX Special, puts an Auric Array into the Stun for more Adrenaline, and
  picks the Chain at the last moment of the prompt timer. It needs 102 to 120
  Adrenaline, 80 Technique Points, and Talisman used just before the Stun
  [[10]](#ref-10). The spoken part of the video does not give every step.
- **Manual mode is not required.** canna's first combo uses normal Chain
  triggers [[10]](#ref-10). One player who uses neither manual mode nor
  animation cancels reports about 30k in Shiyu Defense and 25k in Deadly
  Assault [[23]](#ref-23).
- **With Dialyn,** see her [hard synergy block](#hard-synergy-dialyn): her own
  held Basic changes cost in manual mode.

### Advanced tips

- **Let a teammate trigger the Stun.** A Chain prompt offers only the other
  two Agents [[8]](#ref-8). canna swaps out of Yixuan before her Cloud-Shaper
  would trigger it, so that she can take the first Chain
  [[9]](#ref-9)[[10]](#ref-10).
- **Spread teammates' Ultimates.** Each one gives Yixuan Adrenaline for 10
  seconds, and a repeat only refreshes the time [[1]](#ref-1). One player
  uses Dialyn's Ultimate as the Stun ends and Lucia's while Yixuan channels
  Auric Array [[22]](#ref-22). Another uses teammates' Ultimates when Yixuan is
  low on resources [[22]](#ref-22).
- **Use the Stun Agent's EX Special before Yixuan's Ultimate.** 4-piece King of
  the Summit gives the squad CRIT DMG when a Stun Agent uses an EX Special or
  a Chain Attack [[2]](#ref-2). One player gives this order [[20]](#ref-20).
- **Go straight into Auric Array.** After either Ultimate, or after Qingming
  Eruption - Break, hold Dodge to start Auric Array at once
  [[1]](#ref-1)[[10]](#ref-10).
- **Cloud-Shaper is an EX Special.** It counts for effects that need an EX
  Special, such as Yunkui Tales and her W-Engines
  [[1]](#ref-1)[[2]](#ref-2)[[3]](#ref-3)[[20]](#ref-20).
- **Plan for a passive enemy.** Against a passive enemy she gets fewer parries and
  Perfect Assists, so plan more Adrenaline from Perfect Dodges and Auric
  Array [[1]](#ref-1)[[9]](#ref-9).

## Synergies

The guide above works with any team that has a Stun, Support or Defense
teammate. The hard synergies below are extras for a player who owns that
Agent.

### What Yixuan needs from the team

| Need | Why | Agents that meet it |
| --- | --- | --- |
| A Stun, Support or Defense teammate | Her Additional Ability needs one [[1]](#ref-1) | Any. 15 of her 20 ranked teams include a Stun Agent [[1]](#ref-1) |
| A Stun Agent more than a second Support | She wants as many Stuns as she can get. 3 replies in one thread prefer a Stun Agent [[15]](#ref-15) | Dialyn, Ju Fufu, Norma, Roxy, Trigger, Koleda [[1]](#ref-1) |
| Daze from off the field | She wants the field time [[1]](#ref-1). With an off-field Stun Agent she keeps it [[11]](#ref-11) | Ju Fufu, Trigger, Pulchra at M6 [[1]](#ref-1)[[11]](#ref-11) |
| Sheer Force, HP or ATK buffs | Sheer Force comes from HP and ATK. ATK counts at 30% [[1]](#ref-1) | Lucia and Pan Yinhu give Sheer Force [[5]](#ref-5)[[7]](#ref-7). Astra Yao's ATK turns into Sheer Force [[10]](#ref-10) |
| More Ultimates or Decibels | Her Ultimates are her biggest hits: about 45% of her damage in some teams [[12]](#ref-12) | Dialyn (free Ultimates), Ju Fufu (Decibel refunds) [[4]](#ref-4)[[6]](#ref-6). Astra Yao helps her Decibels [[18]](#ref-18) |
| Stun DMG Multiplier | Her burst sits in the Stun [[1]](#ref-1) | Trigger raises it even outside the Stun. Dialyn and Qingyi [[1]](#ref-1) |

### Hard synergy: Lucia

> [!NOTE]
> **Only with Lucia.** The rest of this guide works without her.

- **Why it works:** Lucia's EX Special, Chain Attack, Ultimate and Assist
  Follow-Up give the squad Darkbreaker for 20 seconds: +12 Sheer Force, plus
  7.40 for each 200 of Lucia's initial Max HP, up to +900 at 24,000
  [[5]](#ref-5). With a Rupture teammate, Darkbreaker also gives +30% CRIT DMG.
  Her Ether Veil gives the squad +5% Max HP, which Yixuan turns into more
  Sheer Force, and her buffs add +20% DMG [[1]](#ref-1)[[5]](#ref-5). Prydwen
  calls her "by far and away the best option" for Yixuan, with more Decibels
  and Daze than Astra Yao or Pan Yinhu [[1]](#ref-1).
- **How play changes:** no source gives a Lucia-specific Yixuan rotation. Her
  kit points to one rule: Darkbreaker lasts 20 seconds after her last Harmony
  skill, so use one just before the Stun [[5]](#ref-5). Lucia also needs some
  field time of her own to build Dream Points [[5]](#ref-5). One player uses
  Lucia's Ultimate while Yixuan channels Auric Array [[22]](#ref-22). A reply
  in another thread says Lucia needs 24,000 HP for the full buff
  [[15]](#ref-15), which matches her kit [[5]](#ref-5).
- **Evidence:** in 16 of Yixuan's 20 ranked teams on Prydwen on 2026-12-16: 9
  of 10 in Shiyu Defense and 7 of 10 in Deadly Assault. The other slot holds
  11 different Agents [[1]](#ref-1). She is in canna's best Yixuan team of
  2026 [[9]](#ref-9).
- **Without Lucia:** Pan Yinhu, an A-Rank Defense Agent. His EX Special gives
  the next Agent who enters through a Quick Assist or Chain up to 540 Sheer
  Force (720 at M6), and his Special makes the target take +20% DMG
  [[7]](#ref-7). Or Astra Yao: players prefer her over Pan Yinhu for her
  Decibel support [[18]](#ref-18).

### Hard synergy: Dialyn

> [!NOTE]
> **Only with Dialyn.** The rest of this guide works without her.

- **Why it works:** with at least 90 Positive Reviews, a Chain prompt that
  Dialyn opens turns the next Agent's Chain Attack into an Ultimate, for 60
  Positive Reviews. If her Get Lost! (`Hold Basic`) opens no prompt, she forces
  one for 90 [[4]](#ref-4). Prydwen says Dialyn gives Yixuan 3 Ultimates in
  one Stun: 2 from Decibels and 1 from Technique Points [[1]](#ref-1). Each
  Ultimate is one of Yixuan's biggest hits, refreshes Meditation (+40% CRIT
  DMG) and adds a Yunkui Tales stack [[1]](#ref-1)[[2]](#ref-2). With a Rupture
  teammate, Dialyn gives the squad +40% DMG, and her EX hits add 400% of the
  previous squad member's Sheer Force [[4]](#ref-4).
- **How play changes:**
  - Put Yixuan directly before Dialyn in the team order, for the Sheer Force
    damage on Dialyn's EX hits [[4]](#ref-4). All 3 of Yixuan's ranked teams
    with Dialyn use this order [[1]](#ref-1).
  - One player's Stun: Talisman with the Chain Trigger Tech, then Dialyn's free
    Ultimate and Yixuan's own Skyshade, then Cloud-Shaper until the Stun ends
    [[25]](#ref-25). Another player enters each Stun with "3 ults": 2 Decibel
    and 1 Technique [[22]](#ref-22).
  - canna skips the second Chain into Yixuan with Dialyn, because there is not
    enough time [[9]](#ref-9).
  - For the [Chain Trigger Tech](#the-chain-trigger-tech), Dialyn's Chain alone
    gives Talisman enough time, if the player waits in the Chain prompt as
    long as possible [[1]](#ref-1).
  - **4 Ultimates in one Stun.** Players use Dialyn's free Ultimate twice in
    one Stun. It works with an M0 team [[26]](#ref-26) and needs Dialyn
    [[23]](#ref-23). Replies say it suits Shiyu Defense, where damage must come
    early. In Deadly Assault it can leave nothing for the next Stun, so
    players use it in one Stun only, or against bosses that refund Energy
    [[26]](#ref-26).
  - No source says which Ultimate Dialyn's free one becomes when Yixuan has
    120 Technique Points. Players spend Talisman first [[25]](#ref-25).
- **Manual Chain Attacks:** Dialyn's Get Lost! is a held Basic. Release it at
  once for the 60-point route. If you keep holding, she forces a window for
  90. See the [Dialyn guide](dialyn.md#manual-chain-attacks).
- **Evidence:** Prydwen calls Dialyn "Yixuan's ideal partner" [[1]](#ref-1). She
  is in 3 of Yixuan's 20 ranked teams on 2026-12-16, including her most-used
  team: rank 11 in Shiyu Defense, 3.47% [[1]](#ref-1). canna's best Yixuan
  team in February 2026 was Yixuan, Dialyn and Lucia [[9]](#ref-9).
- **Sharing Dialyn with Ye Shunguang.** Both Agents want her. In one thread,
  7 replies give Dialyn to Ye Shunguang and Ju Fufu to Yixuan: without
  Dialyn, Ye Shunguang reaches her state much more slowly, while Yixuan still
  has strong damage outside her Ultimates. For an account without Ju Fufu, 2
  replies give Dialyn to Yixuan instead, because Yixuan depends more on Stun
  windows [[28]](#ref-28).
- **Without Dialyn:** Ju Fufu, or Norma. Two players found Norma better than
  Dialyn in one fight each: against a boss whose legs must be broken, and in
  a Shiyu Defense room of Fire-weak mobs [[22]](#ref-22)[[25]](#ref-25).

### Hard synergy: Ju Fufu

> [!NOTE]
> **Only with Ju Fufu.** The rest of this guide works without her.

- **Why it works:** with an Attack or Rupture teammate, Ju Fufu raises the
  squad's Decibel cap by 1,000, and an Attack or Rupture Agent gets 300
  Decibels back after each Ultimate [[6]](#ref-6). Yixuan has two Ultimates,
  and Prydwen says the refund works with both, so she gets Ultimates every
  Stun [[1]](#ref-1). Ju Fufu's Chain Attack, which she launches from off the
  field, gives Tiger's Roar for 30 seconds: +20% CRIT DMG for the squad (more
  if Ju Fufu has over 2,800 ATK), +20% Chain Attack DMG and +40% Ultimate DMG
  [[6]](#ref-6). She builds Daze off the field, so Yixuan keeps the field
  [[1]](#ref-1). Her 3.4 Potential upgrades add up to +25% Ultimate final DMG,
  up to +10% Chain Attack final DMG, more Daze, and +20% Stun DMG Multiplier
  [[6]](#ref-6)[[12]](#ref-12).
- **How play changes:** use the Skyshade-first combo. With Ju Fufu and Astra
  Yao, one player opens the Stun with `Ult (Skyshade) → Talisman with the Chain
  Trigger Tech → Chain (Ju Fufu) → Chain (Yixuan)`. The Decibel refunds start
  at once, so a spare Skyshade outside the Stun still comes back for the next
  Stun [[18]](#ref-18).
- **Evidence:** in 5 of Yixuan's 20 ranked teams on 2026-12-16, including her
  most-used Deadly Assault team: rank 51, 0.17% [[1]](#ref-1). Prydwen calls
  her the runner-up to Dialyn [[1]](#ref-1). In canna's 3.4 tests, Yixuan, Ju
  Fufu and Dialyn scored 22,900 in Shiyu Defense and 35,000 in Deadly
  Assault. With Lucia in place of Dialyn: 21,000 and 31,000 [[12]](#ref-12).
  After the buff, one reply says current calculations put Ju Fufu above
  Dialyn for Yixuan [[24]](#ref-24). Prydwen's teams date from 2.5, before the
  buff [[1]](#ref-1).
- **Without Ju Fufu:** Dialyn for Ultimates, or Trigger or Pulchra at M6 for
  Daze from off the field [[1]](#ref-1).

### Poor fits

- **PEN and DEF-reduction Supports, such as Rina and Nicole.** Sheer DMG
  ignores DEF, so their buffs do nothing. Trigger's signature W-Engine loses
  its value for the same reason [[1]](#ref-1)[[16]](#ref-16).
- **Energy Regen buffs and sets.** Adrenaline does not use Energy Regen
  [[1]](#ref-1)[[16]](#ref-16).
- **A second on-field damage dealer.** In canna's 2.0 tests, double-DPS teams
  cleared about 23% slower, and the two damage dealers fought for field time
  [[11]](#ref-11).
- **Pulchra below M6.** canna found her much weaker without M6, and 2 replies
  in one thread call her not worth it without M6
  [[10]](#ref-10)[[14]](#ref-14).
- **Two Agents with 4-piece King of the Summit.** The set does not stack
  [[2]](#ref-2). Put it on the Stun Agent [[20]](#ref-20).
- **Stun Agents with long field time (conditional).** In canna's 2.0 tests,
  Koleda, Anby and Qingyi did respectably, but less well than off-field Stun
  Agents. They are easier to play [[11]](#ref-11). Prydwen rates Qingyi as
  very strong for her, at times above Ju Fufu [[1]](#ref-1).

## Common mistakes

- **Do not use Cloud-Shaper out of the Stun.** Its +30% DMG works only on
  Stunned enemies, and the Adrenaline is needed in the Stun
  [[1]](#ref-1)[[9]](#ref-9).
- **Do not enter the Stun low on Adrenaline or Technique Points.** Without
  them there is no Talisman and no Cloud-Shaper in the Stun
  [[1]](#ref-1)[[10]](#ref-10).
- **Do not trigger the Stun with Yixuan when a teammate can.** Her own prompt
  cannot offer her a Chain [[8]](#ref-8)[[9]](#ref-9).
- **Do not keep holding Basic through the orb in the Chain Trigger Tech** in
  manual mode. The orb must open the prompt, so release Basic before the Ult
  [[1]](#ref-1)[[8]](#ref-8).
- **Do not use an ATK Disc 4.** Five replies in one thread call it a mistake,
  and one says an HP Disc 4 would be better [[15]](#ref-15).
- **Do not build PEN or Energy Regen.** They do nothing for her
  [[1]](#ref-1)[[16]](#ref-16).
- **Do not use Ink-Veil Cloud Coalescence all the time.** It blocks Perfect
  Assists and Dodge Counters, which give her Adrenaline [[1]](#ref-1).

## Teams

The needs are in [Synergies](#synergies). This section ranks complete teams.

### Best teams

Yixuan's ranked teams on Prydwen on 2026-12-16. The scores are the M0 column
[[1]](#ref-1).

| Team | Shiyu Defense | Deadly Assault |
| --- | --- | --- |
| Dialyn, Lucia + Belion | Rank 11, 3.47%, 30,414 | Rank 101, 0.04%, 20,710 |
| Ju Fufu, Lucia + Belion | Rank 17, 1.78%, 28,809 | Rank 51, 0.17%, 20,874 |
| Norma, Lucia + Belion | Rank 56, 0.20%, 30,367 | Rank 101, 0.04%, 21,726 |
| Lucia, Pan Yinhu + Belion | Rank 63, 0.18%, 27,945 | Rank 401, 0% |
| Lucia, Astra Yao + Belion | Rank 77, 0.13%, 28,281 | |
| Roxy, Lucia + Belion | Rank 121, 0.06%, 29,315 | Rank 173, 0.01%, 22,324 |
| Koleda, Lucia + Belion | Rank 146, 0.04%, 28,086 | |
| Pulchra, Lucia + Belion | Rank 262, 0.01%, 27,473 | |
| Orphie & Magus, Ju Fufu + Resonaboo | | Rank 173, 0.01%, 31,309 |

Her highest Deadly Assault appearance rate is 0.17%, so the current Deadly
Assault bosses may not suit her. Belion is the Bangboo in 17 of the 20 teams
[[1]](#ref-1).

canna's tests on the creator beta server. Compare scores only within one
video: the bosses and the mode buffs change between them.

| Team | Date | Shiyu Defense | Deadly Assault |
| --- | --- | --- | --- |
| Yixuan, Dialyn, Lucia | 2026-02 | 41,776 | 43,252 [[9]](#ref-9) |
| Yixuan, Dialyn, Lucia | 2026-08 | 34,200 | 38,000 [[13]](#ref-13) |
| Yixuan, Ju Fufu (3.4 buff), Dialyn | 2026-11 | 22,900 | 35,000 [[12]](#ref-12) |
| Yixuan, Ju Fufu (3.4 buff), Lucia | 2026-11 | 21,000 | 31,000 [[12]](#ref-12) |

In February 2026, canna's Dialyn and Lucia team beat every tested Evelyn,
Ellen, Soldier 11, Miyabi, Yanagi and Alice team, and only Ye Shunguang,
Dialyn and Sunna scored higher [[9]](#ref-9). canna adds that the November
2026 endgame had no Sheer Force buff [[12]](#ref-12).

### Alternatives

- **Instead of Lucia:** Pan Yinhu or Astra Yao. See the [Lucia block](#hard-synergy-lucia).
- **Instead of Dialyn or Ju Fufu:** Norma. Her team with Lucia averages
  30,367 in Shiyu Defense, close to Dialyn's 30,414. Roxy, Trigger and Koleda
  also appear in Yixuan's ranked teams [[1]](#ref-1).
- **Budget:** Pan Yinhu and Pulchra. canna found them strong free-to-play
  partners at version 2.0, but both depend on their Mindscapes: without M6,
  Pan Yinhu's team cleared about 9% slower and scored about 24% lower
  [[10]](#ref-10). Pan Yinhu is in the shop for 140 of its currency
  [[14]](#ref-14). Players suggest Koleda over Pulchra or a second Support
  [[14]](#ref-14)[[15]](#ref-15).
- **Older teams.** At release, canna's best teams were Pan Yinhu (M6), Trigger
  or Pulchra with Astra Yao. Without Astra Yao: Pan Yinhu with Caesar, or
  Lighter with Lucy [[11]](#ref-11). These tests predate Lucia, Dialyn and the
  Ju Fufu buff.

## Build

### Drive Discs

| Set | Use it when |
| --- | --- |
| 4-piece Yunkui Tales | Always. 2-piece: HP +10%. 4-piece: each EX Special, Chain Attack or Ultimate gives +4% CRIT Rate for 15 seconds, up to 3 stacks, and at 3 stacks Sheer DMG +10% [[2]](#ref-2). Prydwen calls it "the best (and frankly only) option" [[1]](#ref-1) |
| 2-piece Woodpecker Electro (CRIT Rate +8%) | Prydwen's choice [[1]](#ref-1). One build guide uses it below 68% CRIT Rate [[17]](#ref-17) |
| 2-piece Branch & Blade Song (CRIT DMG +16%) | When CRIT Rate is high enough: 68% or more in the same build guide [[17]](#ref-17). One player with the signature finds it a bit better than Woodpecker [[23]](#ref-23) |
| 2-piece Chaotic Metal (Ether DMG +10%) | canna lists it with the other two [[9]](#ref-9) |

Without Yunkui Tales, canna gives 4-piece Chaotic Metal with 2-piece
Woodpecker Electro, or the reverse, for a loss of 12% to 15%
[[9]](#ref-9)[[10]](#ref-10). A 2-piece with better substats beats a 2-piece
forced with poor ones [[9]](#ref-9).

### Main stats

| Disc | Main stat | Notes |
| --- | --- | --- |
| 4 | CRIT Rate or CRIT DMG | Prydwen rates them equal. canna chooses by the substats [[1]](#ref-1)[[9]](#ref-9). One build guide: CRIT DMG with the signature, CRIT Rate without [[17]](#ref-17). Never ATK% [[15]](#ref-15) |
| 5 | Ether DMG | HP% is about 3% to 5% behind [[1]](#ref-1)[[9]](#ref-9) |
| 6 | HP% | The only option [[1]](#ref-1)[[9]](#ref-9) |

### Stat targets

| Stat | Target | Why | What players report |
| --- | --- | --- | --- |
| HP | 16,000 to 18,000 or more | Each point gives 0.1 Sheer Force. Prydwen gives 16,000 to 18,000 or more, canna 17,000 [[1]](#ref-1)[[9]](#ref-9) | The build post aims for 18,000. Replies report 18,027, 18,753 and 18,780 [[16]](#ref-16) |
| Sheer Force | 2,100 to 2,400 | 10% of HP + 30% of ATK [[1]](#ref-1) | One player: 18,027 HP and 2,512 ATK give 2,555, and 18,780 HP and 2,415 ATK give 2,602. Both fit the formula [[16]](#ref-16) |
| CRIT Rate | 80% to 100% in combat | Prydwen's 80% to 90% includes the set bonus [[1]](#ref-1). See below | 3 replies call 80% to 95% enough [[16]](#ref-16) |
| CRIT DMG | 140% to 160% or more | Prydwen 140% to 160%, canna 150% [[1]](#ref-1)[[9]](#ref-9) | At least 130% (1 reply), 150% or more (1), 160% or more (2) [[14]](#ref-14)[[15]](#ref-15) |
| ATK | 1,800 to 2,000 or more | Prydwen [[1]](#ref-1). ATK gives Sheer Force at 30% | ATK is "not a must", but a piece with 1 or 2 ATK rolls is still good [[16]](#ref-16) |

**CRIT Rate.** The signature W-Engine gives 20% CRIT Rate, and 4-piece Yunkui
Tales gives up to 12% in combat [[2]](#ref-2)[[10]](#ref-10). The build post
counts both as CRIT Rate that the Drive Disc rolls need not give. Its stat
screen numbers are 88% without the signature, 68% with it, and 58% with it
and M1, which adds 10%. Each one adds up to 100% in combat: 88 + 12, 68 + 32
and 58 + 42 [[16]](#ref-16). One reply reports 58.6% and 155.6% CRIT DMG with
the signature [[16]](#ref-16). Prydwen's 80% to 90%, and players who accept 80%
to 95%, leave rolls for CRIT DMG and HP [[1]](#ref-1)[[16]](#ref-16). canna's
stat line has 50% CRIT Rate [[9]](#ref-9).

### Substats

CRIT Rate = CRIT DMG > HP% > ATK% > flat HP [[1]](#ref-1). When a player
cannot reach every target, this order says what comes first. One player
quotes a rule of thumb: an HP% roll is worth about two thirds of a CRIT roll,
and an ATK% roll about one third [[16]](#ref-16).

### W-Engines

| W-Engine | Prydwen value | Notes |
| --- | --- | --- |
| Qingming Birdcage (signature) | 100%, 96.76% usage | Base ATK, HP% and CRIT Rate. Its buff on EX Specials and at the start of combat gives Ether DMG and more Ether Sheer DMG to EX Specials and Ultimates [[1]](#ref-1). canna and players give its CRIT Rate as 20% [[10]](#ref-10)[[16]](#ref-16) |
| Cauldron of Clarity | 85.77%, 2.48% usage | Needs an EX Special every 20 seconds, which she does anyway. HP% main stat, DMG bonus, CRIT Rate [[1]](#ref-1). canna: 15% below the signature [[9]](#ref-9) |
| Radiowave Journey (Battle Pass) | 72.03% | Sheer Force after a Chain Attack or Ultimate, up to 3 stacks [[1]](#ref-1). canna: about 20% below the signature [[9]](#ref-9) |
| Puzzle Sphere (craftable) | 71.09% | CRIT DMG on EX Specials, and more EX DMG to targets under 50% HP, so weaker in Deadly Assault [[1]](#ref-1). canna: about 20% below [[9]](#ref-9) |
| Kraken's Cradle | 70.17% | Only its main stat helps her [[1]](#ref-1) |
| Grill O'Wisp | 68.62% | Only its HP% main stat helps, so Phase 1 is enough [[1]](#ref-1) |

canna rates the signature as better value than M1 [[9]](#ref-9). One player
says the signature is now "just nice", because a newer W-Engine closed the
gap, and that pulls are better spent on a Stun Agent for her
[[14]](#ref-14).

### Skill priority

canna levels the Core Skill first, then the Ultimate, Special and Basic, then
Assist and Dodge [[9]](#ref-9). Prydwen gives Chain Attack > Special > Basic >
Assist > Dodge [[1]](#ref-1). The two lists probably agree. The M3 and M5
text levels only Basic Attack, Dodge, Assist, Special Attack and Chain
Attack, so the Ultimate seems to level with the Chain Attack skill
[[1]](#ref-1). One player advises leveling Dodge and Assist too
[[14]](#ref-14).

## Mindscapes

| Mindscape | Effect | Value |
| --- | --- | --- |
| M1 | +10% CRIT Rate, 120 Technique Points on entering combat, and a lightning strike (50% of Sheer Force, 5 Adrenaline) on any squad hit, once every 6 seconds [[1]](#ref-1) | About +18% [[9]](#ref-9) |
| M2 | Ultimates and EX Specials ignore 15% Ether RES. Skyshade adds 3 seconds to a Stun, once per Stun. Talisman unlocks an extra EX follow-up, for up to 1,200% of Sheer Force [[1]](#ref-1) | About +20% [[9]](#ref-9)[[10]](#ref-10) |
| M4 | Each Ultimate gives a stack, up to 2. Each stack adds +30% to the next Cloud-Shaper [[1]](#ref-1) | About +5% to 7%, because she already has many DMG bonuses [[10]](#ref-10) |
| M6 | After Skyshade, one free Talisman, once every 30 seconds. +20% Sheer DMG in Meditation [[1]](#ref-1) | About +20% [[10]](#ref-10). canna calls it "absolutely crazy" with Dialyn in Shiyu Defense [[9]](#ref-9) |

canna puts all her Mindscapes together at about +105% [[10]](#ref-10).

## Source conflicts

- **Talisman before or in the Stun.** canna's 2.0 guide uses Talisman just
  before the Stun, for the Auric Ink Point and Meditation [[10]](#ref-10).
  Prydwen and canna's 2026 guide use it in the Stun [[1]](#ref-1)[[9]](#ref-9).
  This guide follows the newer sources.
- **One Chain into Yixuan or two.** canna uses two in both guides
  [[9]](#ref-9)[[10]](#ref-10). Prydwen says double Chains are "not quite worth
  using" when Adrenaline allows more Cloud-Shapers [[1]](#ref-1), and players
  use one [[18]](#ref-18)[[25]](#ref-25). This guide gives Prydwen's combo
  first and canna's as an option.
- **The value of the Chain Trigger Tech.** Prydwen says it leaves more time
  for Cloud-Shapers [[1]](#ref-1). One player says it saves almost no time
  [[19]](#ref-19). This guide marks it optional.
- **Ink-Veil swaps.** canna calls `Basic → Hold Dodge → Swap` her most
  efficient loop out of the Stun [[10]](#ref-10). Prydwen says to use it
  sparingly [[1]](#ref-1). This guide follows Prydwen.
- **Auric Array timing.** Prydwen saves it for after the Stun
  [[1]](#ref-1). canna uses it in the Stun unless Adrenaline is full
  [[9]](#ref-9). Both keep its Adrenaline from going to waste. This guide gives
  both.
- **CRIT Rate.** Prydwen aims for 80% to 90% in combat [[1]](#ref-1), and the
  build post for 100% [[16]](#ref-16). canna's stat line has 50%
  [[9]](#ref-9). 50% + 20% + 12% is 82%, so canna's figure may leave out the
  signature and set bonuses. This guide gives 80% to 100% in combat.
- **A-Rank W-Engines.** canna puts Radiowave Journey and Puzzle Sphere about 20%
  below the signature [[9]](#ref-9). Prydwen's numbers put them 28% to 29%
  below [[1]](#ref-1). This guide gives both.
- **2-piece sets.** canna's 2.0 guide also lists Astral Voice
  [[10]](#ref-10). canna's team test calls Astral Voice and Hormone Punk
  "considerably worse" [[11]](#ref-11). This guide follows the team test and
  the 2026 guide [[9]](#ref-9).
- **Dialyn or Ju Fufu.** Prydwen calls Dialyn the ideal partner and Ju Fufu
  the runner-up, from Patch 2.5 [[1]](#ref-1). Before Dialyn's release,
  replies split [[21]](#ref-21). After Ju Fufu's 3.4 buff, one reply puts her
  above Dialyn [[24]](#ref-24), and canna's best 3.4 test used both
  [[12]](#ref-12). In an older thread from before the buff, about 10 replies
  call Dialyn the stronger Stun Agent, and 2 favour Ju Fufu for Rupture
  Agents or for Yixuan [[29]](#ref-29). For an account that also has Ye
  Shunguang, players give Dialyn to her and Ju Fufu to Yixuan
  [[28]](#ref-28). This guide lists both as hard synergies and does not rank
  them.
- **Pan Yinhu or Astra Yao.** Prydwen calls Pan Yinhu "the most natural
  partner" from Patch 2.5 [[1]](#ref-1). Players prefer Astra Yao, for her
  Decibel support [[18]](#ref-18). canna's 2.0 tests put M6 Pan Yinhu with Astra
  Yao on top [[11]](#ref-11).
- **Teammates' Ultimates.** The kit says she "recovers 2 Adrenaline over 10s"
  [[1]](#ref-1). Prydwen's review reads it as 2 each second for 10 seconds
  [[1]](#ref-1). This guide does not give a total.
- **HP redistribution.** Prydwen's kit gives it only to Skyshade
  [[1]](#ref-1). Icy Veins and canna give it to both Ultimates
  [[3]](#ref-3)[[10]](#ref-10).
- **Core Skill values.** Prydwen's kit view shows +30% DMG, at Core Skill level
  1. Icy Veins and canna give +60%, the maximum-level value
  [[1]](#ref-1)[[3]](#ref-3)[[10]](#ref-10).

## Sources

<details open>
<summary>Game data and Prydwen</summary>

1. <a id="ref-1"></a>[Prydwen: Yixuan](https://www.prydwen.gg/zenless/characters/yixuan)
   — kit text with the Core Passive at level 1, review with "How to play" and
   the Chain Trigger Tech (Patch 2.4), build and synergy notes (Patch 2.5),
   W-Engine values, and the ranked teams of 2026-12-16. Team, W-Engine and
   Drive Disc names through the CSS extractor
2. <a id="ref-2"></a>[Prydwen: Drive Disk Sets](https://www.prydwen.gg/zenless/disk-drives)
   — the text of each set

</details>

<details open>
<summary>Guide sites and videos</summary>

3. <a id="ref-3"></a>[Icy Veins: Yixuan Skills, Kit and Mindscapes](https://www.icy-veins.com/zenless-zone-zero/yixuan-profile-skills-mindscapes)
   — kit text at the maximum Core Skill level, faction, banner history.
   Updated for 3.1
4. <a id="ref-4"></a>[Icy Veins: Dialyn Skills, Kit and Mindscapes](https://www.icy-veins.com/zenless-zone-zero/dialyn-profile-skills-mindscapes)
   — the free Ultimate, its costs, and her Additional Ability with a Rupture
   Agent
5. <a id="ref-5"></a>[Icy Veins: Lucia Skills, Kit and Mindscapes](https://www.icy-veins.com/zenless-zone-zero/lucia-profile-skills-mindscapes)
   — Darkbreaker, Ether Veil: Wellspring and her Additional Ability
6. <a id="ref-6"></a>[Icy Veins: Ju Fufu Skills, Kit and Mindscapes](https://www.icy-veins.com/zenless-zone-zero/ju-fufu-profile-skills-mindscapes)
   — Decibel refund, Tiger's Roar, and the 3.4 Potential upgrade
7. <a id="ref-7"></a>[Icy Veins: Pan Yinhu Skills, Kit and Mindscapes](https://www.icy-veins.com/zenless-zone-zero/pan-yinhu-profile-skills-mindscapes)
   — Meridian Flow and Depleted Qi
8. <a id="ref-8"></a>[Game8: How to Do Chain Attacks](https://game8.co/games/Zenless-Zone-Zero/archives/435717)
   — Chain prompts, cancelling, and manual Chain Attack mode
9. <a id="ref-9"></a>[canna: HER DAMAGE IS INSANE! The BEST UPDATED Guide to Yi Xuan](https://www.youtube.com/watch?v=Ns1Mg__9yUU)
   — 2026-02-03, for her 2.6 rerun, auto-captions, beta footage. Parts used:
   [how she works](https://youtu.be/Ns1Mg__9yUU?t=78),
   [kit](https://youtu.be/Ns1Mg__9yUU?t=125),
   [skill priority](https://youtu.be/Ns1Mg__9yUU?t=207),
   [gameplay goal](https://youtu.be/Ns1Mg__9yUU?t=224),
   [Stun combo](https://youtu.be/Ns1Mg__9yUU?t=267),
   [W-Engines](https://youtu.be/Ns1Mg__9yUU?t=316),
   [Drive Discs](https://youtu.be/Ns1Mg__9yUU?t=396),
   [stats](https://youtu.be/Ns1Mg__9yUU?t=436),
   [teams](https://youtu.be/Ns1Mg__9yUU?t=478),
   [Mindscapes](https://youtu.be/Ns1Mg__9yUU?t=636),
   [pros and cons](https://youtu.be/Ns1Mg__9yUU?t=724).
   Captions in `zenless-zone-zero/captions/yixuan/`
10. <a id="ref-10"></a>[canna: IS SHE A MUST PULL?! The BEST Guide to Yi Xuan](https://www.youtube.com/watch?v=136YmJv4eeA)
    — 2025-06-06, version 2.0, auto-captions. Parts used:
    [playstyle](https://youtu.be/136YmJv4eeA?t=33),
    [kit](https://youtu.be/136YmJv4eeA?t=102),
    [Basic Attack](https://youtu.be/136YmJv4eeA?t=263),
    [EX Specials](https://youtu.be/136YmJv4eeA?t=323),
    [Ultimates](https://youtu.be/136YmJv4eeA?t=470),
    [out-of-Stun combo](https://youtu.be/136YmJv4eeA?t=596),
    [Stun combo](https://youtu.be/136YmJv4eeA?t=718),
    [manual-mode combo](https://youtu.be/136YmJv4eeA?t=841),
    [build](https://youtu.be/136YmJv4eeA?t=949),
    [Mindscapes](https://youtu.be/136YmJv4eeA?t=1041),
    [teams](https://youtu.be/136YmJv4eeA?t=1171).
    Captions in `zenless-zone-zero/captions/yixuan/`
11. <a id="ref-11"></a>[canna: I Tried EVERY Yi Xuan Team in Zenless Zone Zero](https://www.youtube.com/watch?v=pASPvxjtwhk)
    — 2025-05-31, version 2.0 beta, creator captions. Parts used:
    [kit](https://youtu.be/pASPvxjtwhk?t=104),
    [double DPS](https://youtu.be/pASPvxjtwhk?t=488),
    [Stun and Support](https://youtu.be/pASPvxjtwhk?t=556),
    [best teams](https://youtu.be/pASPvxjtwhk?t=703),
    [Drive Discs](https://youtu.be/pASPvxjtwhk?t=798).
    Captions in `zenless-zone-zero/captions/yixuan/`
12. <a id="ref-12"></a>[canna: OH HER BUFF IS WILD ALRIGHT! The BEST UPDATED Guide to Ju Fufu](https://www.youtube.com/watch?v=ZJQK_EQ7x2g)
    — 2026-11-30, version 3.4 beta, auto-captions. Parts used:
    [her buffs](https://youtu.be/ZJQK_EQ7x2g?t=96),
    [Potential](https://youtu.be/ZJQK_EQ7x2g?t=350),
    [Yixuan teams](https://youtu.be/ZJQK_EQ7x2g?t=895).
    Captions in `zenless-zone-zero/captions/yixuan/`
13. <a id="ref-13"></a>[canna: IS SHE VOID HUNTER LEVEL?! The BEST UPDATED Guide to Dialyn](https://www.youtube.com/watch?v=IDy2O4RdZnc)
    — 2026-08-15. [Teams](https://youtu.be/IDy2O4RdZnc?t=576): the Yixuan,
    Dialyn and Lucia scores. Captions in `zenless-zone-zero/captions/dialyn/`

</details>

<details open>
<summary>Reddit</summary>

14. <a id="ref-14"></a>[r/YiXuan_Mains: How do i improve my yixuan?](https://www.reddit.com/r/YiXuan_Mains/comments/1rg7met/how_do_i_improve_my_yixuan/)
    — 2026-02-27, 24 comments. Pulchra below M6, CRIT DMG, the signature's
    value, Pan Yinhu in the shop
15. <a id="ref-15"></a>[r/YiXuan_Mains: My YiXuan team is falling behind](https://www.reddit.com/r/YiXuan_Mains/comments/1sbif8h/my_yixuan_team_is_falling_behind_something/)
    — 2026-04-03, 19 comments. Disc 4, CRIT targets, a Stun Agent over a
    second Support, Lucia's HP
16. <a id="ref-16"></a>[r/YiXuan_Mains: Since a lot of people keep on asking about their builds, here's what you need](https://www.reddit.com/r/YiXuan_Mains/comments/1l6s135/since_a_lot_of_people_keep_on_asking_about_their/)
    — 2025-06-09, 37 comments. Stat lines by investment, the CRIT Rate math,
    player stat sheets
17. <a id="ref-17"></a>[r/YiXuan_Mains: F2P Team Build Guide](https://www.reddit.com/r/YiXuan_Mains/comments/1l1lozy/f2p_team_build_guide/)
    — 2025-06-02, 42 comments. The post only: the 2-piece choice and Disc 4
18. <a id="ref-18"></a>[r/YiXuan_Mains: The reason to play Astra Yao instead of Pan Yinhu](https://www.reddit.com/r/YiXuan_Mains/comments/1mvq1jz/the_reason_to_play_astra_yao_instead_of_pan_yinhu/)
    — 2025-08-20, 19 comments. The Skyshade-first Stun with Ju Fufu and Astra
    Yao, Decibel management
19. <a id="ref-19"></a>[r/YiXuan_Mains: How to cancel talisman ultimate?](https://www.reddit.com/r/YiXuan_Mains/comments/1l9kvjr/how_to_cancel_talisman_ultimate/)
    — 2025-06-12, 15 comments. Timing of the Chain Trigger Tech
20. <a id="ref-20"></a>[r/YiXuan_Mains: Any tips on beating the ravager faster?](https://www.reddit.com/r/YiXuan_Mains/comments/1oyfuzz/any_tips_on_beating_the_ravager_faster/)
    — 2025-11-16, 14 comments. King of the Summit on the Stun Agent, the Stun
    Agent's EX before her Ultimate
21. <a id="ref-21"></a>[r/YiXuan_Mains: Ji fufu or dyalin?](https://www.reddit.com/r/YiXuan_Mains/comments/1oxffcr/ji_fufu_or_dyalin/)
    — 2025-11-15, 12 comments. Before Dialyn's release
22. <a id="ref-22"></a>[r/YiXuan_Mains: M2 Yixuan Kills](https://www.reddit.com/r/YiXuan_Mains/comments/1vf0u2u/m2_yixuan_kills/)
    — 2026-08-04, 16 comments. "3 ults" in each Stun, timing teammates'
    Ultimates, Norma against Dialyn
23. <a id="ref-23"></a>[r/YiXuan_Mains: How much would M0 -> M2 improve my Yixuan realistically in terms of scores?](https://www.reddit.com/r/YiXuan_Mains/comments/1u5tux8/how_much_would_m0_m2_improve_my_yixuan/)
    and [r/YiXuan_Mains: 50k Shiyu! 4 ult stun](https://www.reddit.com/r/YiXuan_Mains/comments/1tex9e9/50k_shiyu_4_ult_stun/)
    — 2026-06-14 (post only) and 2026-05-16 (27 comments). Scores without
    manual mode, the 2-piece choice, and the 4-Ultimate Stun needing Dialyn
24. <a id="ref-24"></a>[r/YiXuan_Mains: Fufu buffs, and her recommended team!](https://www.reddit.com/r/YiXuan_Mains/comments/1y9yvis/fufu_buffs_and_her_recommended_team_good_for_us/)
    — about 2026-12-02, 9 comments. Ju Fufu against Dialyn after the buff
25. <a id="ref-25"></a>[r/DialynMainsZZZ: Am I doing something wrong](https://www.reddit.com/r/DialynMainsZZZ/comments/1w77yky/am_i_doing_something_wrong/)
    — 2026-09-04, 47 comments. A Yixuan and Dialyn Stun, Norma against Dialyn
26. <a id="ref-26"></a>[r/ZZZ_Discussion: Yi Xuan old duble chain combo vs new 4 Ult combo](https://www.reddit.com/r/ZZZ_Discussion/comments/1ydvukl/yi_xuan_old_duble_chain_combo_vs_new_4_ult_combo/)
    — about 2026-12-06, 28 comments. Two Dialyn free Ultimates in one Stun,
    Shiyu Defense against Deadly Assault
27. <a id="ref-27"></a>[r/ZZZ_Discussion: Which agent would loose the most amount of damage without Manual Chains?](https://www.reddit.com/r/ZZZ_Discussion/comments/1wgku5t/which_agent_would_loose_the_most_amount_of_damage/)
    — 2026-09-15, 134 comments. How manual mode works for held attacks. It
    does not mention Yixuan
28. <a id="ref-28"></a>[r/DialynMainsZZZ: Which DPS should I prioritize putting Dialyn in? Yixuan or Ye Shunguang?](https://www.reddit.com/r/DialynMainsZZZ/comments/1q0yipa/which_dps_should_i_prioritize_putting_dialyn_in/)
    — 2026-01-01, 20 comments. Which of the two Agents gets Dialyn
29. <a id="ref-29"></a>[r/DialynMainsZZZ: Dialyn is better than Fufu?](https://www.reddit.com/r/DialynMainsZZZ/comments/1p2hj0u/dialyn_is_better_than_fufu/)
    — 2025-11-20, 41 comments, before Ju Fufu's 3.4 upgrade. Dialyn against
    Ju Fufu for Yixuan and Rupture teams

</details>
