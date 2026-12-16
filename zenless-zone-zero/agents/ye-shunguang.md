# Ye Shunguang guide

Ye Shunguang is an S-Rank Physical Attack Agent of Yunkui Summit
[[1]](#ref-1)[[3]](#ref-3)[[6]](#ref-6). She is a main damage dealer. She builds a resource
called Qingming Sword Force, spends it in a 16-second enhanced state, and then
builds it again. In that state her own Ether Veil gives her the enemy's Stun
damage bonus at all times, so she does not need a Stun window to deal her
damage [[1]](#ref-1)[[6]](#ref-6). Her kit is long, but the play is one loop:
fill six points, enter the state, spend the points with one of two combos,
finish, repeat [[1]](#ref-1)[[11]](#ref-11).

Written for version 3.4, on 2026-12-16. Ye Shunguang released on 2025-12-30,
in version 2.5, and had a rerun in 3.0 [[3]](#ref-3)[[11]](#ref-11). Prydwen's
review, build and team notes date from Patch 2.5. Its ranked teams are from
2026-12-16 [[1]](#ref-1). canna's updated guide is from 2026-06-14, for 3.0,
with footage from the creator server. canna says her kit did not change after
her release [[11]](#ref-11).

> [!TIP]
> **The loop:** `Basic, EX and teammates' Ether Veils until 6 Sword Force →
> buff the team → Swap in (Entry Skill) or Ult → Basic ×4 → Special → Basic ×3
> → Hold Special → repeat`.

- [Quick reference](#quick-reference)
- [How Ye Shunguang works](#how-ye-shunguang-works)
  - [The Enlightened Mind buttons](#the-enlightened-mind-buttons)
- [How to play](#how-to-play)
  - [The loop](#the-loop)
  - [Skills to use and skills to skip](#skills-to-use-and-skills-to-skip)
  - [Combos](#combos)
  - [Manual Chain Attacks](#manual-chain-attacks)
  - [Advanced tips](#advanced-tips)
- [Synergies](#synergies)
  - [What Ye Shunguang needs from the team](#what-ye-shunguang-needs-from-the-team)
  - [Hard synergy: Sunna](#hard-synergy-sunna)
  - [Hard synergy: Dialyn](#hard-synergy-dialyn)
  - [Hard synergy: Zhao](#hard-synergy-zhao)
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
| Role | Main DPS, Physical, Attack. She brings her own Stun damage bonus |
| Loop | Build 6 Sword Force → enter the state → `Basic ×4 → Special → Basic ×3 → Hold Special` → repeat |
| Enter the state with | The Entry Skill (swap in, or hold Basic) at 6 Sword Force, or `Ult` at 3 Sword Force or fewer |
| Drive Discs | 4-piece White Water Ballad + 2-piece Branch & Blade Song (Puffer Electro against bosses with normal DEF) |
| Main stats | Disc 4 ATK% or CRIT DMG, Disc 5 PEN Ratio or ATK%, Disc 6 ATK% |
| Stat targets | CRIT Rate exactly 50% on the stat screen (100% in combat), ATK 3,000 or more, CRIT DMG 180% to 200% |
| Substats | CRIT DMG = CRIT Rate (only to 50%) > ATK% > PEN > flat ATK |
| W-Engine | Cloudcleave Radiance > The Brimstone at Phase 5 > Severed Innocence > The Brimstone > Starlight Engine |
| Most-used team | Ye Shunguang, Sunna, Zhao + Sprout |
| Budget team | Ye Shunguang, Nicole, Zhao |
| Hard synergies | [Sunna](#hard-synergy-sunna), [Dialyn](#hard-synergy-dialyn), [Zhao](#hard-synergy-zhao). She needs at least one of the three |

## How Ye Shunguang works

Her kit has one resource, one state and one finisher that drive everything
else. This guide calls Qingming Sword Force "Sword Force" for short.

- **Sword Force** is her resource: six diamonds and a small gauge under her
  portrait. Out of the enhanced state, her hits fill the gauge, and each full
  gauge gives 1 point, up to 6. Her EX Special gives 1 point, her Ultimate
  gives 6 [[1]](#ref-1)[[6]](#ref-6).
- **Teammates' Ether Veils give 3 Sword Force each.** Her Additional Ability
  needs a Support or Defense teammate. Then each time a squadmate activates
  an Ether Veil, she gains 3 points [[6]](#ref-6). Prydwen stresses
  "activate (not extend!)": a teammate who only extends a Veil gives nothing
  [[1]](#ref-1).
- **Bearer stores the overflow.** Each point above 6 becomes 1 Bearer stack,
  up to 3 (6 at M2). A teammate's Ether Veil in the enhanced state gives 3
  Bearer. When she leaves the state, each Bearer stack turns back into 1
  Sword Force. Her true maximum is 9 [[1]](#ref-1)[[6]](#ref-6). canna says
  that, because of Bearer, her resource gain in the state "never goes to
  waste" [[11]](#ref-11).
- **The Enlightened Mind state** is her enhanced state. She enters it with
  her Entry Skill at 6 Sword Force, or with her Ultimate. It lasts 16 seconds,
  and the timer pauses while she is off the field. Her Energy bar becomes the
  timer. The six diamonds turn white: these are the points she spends in the
  state [[1]](#ref-1)[[6]](#ref-6).
- **Ether Veil: Verdict** is active for the whole state. An enemy that
  enters it gains Veil Vulnerability, based on its current Stun DMG
  Multiplier. Her own hits then use Veil Vulnerability in place of the Stun
  DMG Multiplier, up to 110% (200% at M4). It applies only to her, not to the
  team [[1]](#ref-1)[[6]](#ref-6). In practice she gets Stun-level damage
  without a Stun [[11]](#ref-11)[[12]](#ref-12).
- **Honed Edge.** In the state her damage becomes Honed Edge. It counts as
  Physical for bonuses and RES, has its own Anomaly gauge, and removes Miasma
  1.5 times faster [[1]](#ref-1).
- **Culmination** is a free point. Her dive (Annihilation) with 2 or more
  Sword Force spends 2 points and gives Culmination. Her next Soaring Light
  spends the Culmination in place of a point. At M0 she holds 1 at a time
  [[1]](#ref-1)[[6]](#ref-6).
- **Two finishers.** Return to Dust ends the state. Cleaving Heavens replaces
  it only when an Ultimate that spent Decibels started the state. Prydwen
  calls it 60% stronger than her first Ultimate. An Entry Skill, or a free
  Ultimate from Dialyn, gives Return to Dust only [[1]](#ref-1).
- **Unity:** on entering the battlefield she gains +30% CRIT Rate and +25%
  DMG, at the maximum Core Skill level. At Core Skill level 1 the values are
  15% and 10% [[1]](#ref-1)[[6]](#ref-6).

### The Enlightened Mind buttons

In the state, the Basic and Special buttons change with her position:
airborne or grounded. The Entry Skill, her first Ultimate, Soaring Light
after Maximum, and her Chain Attack in the state all leave her airborne. Her dive
always lands her [[1]](#ref-1)[[6]](#ref-6). The Special button needs no
Energy in the state, and canna and players call it "EX"
[[11]](#ref-11)[[17]](#ref-17).

| Where she is | Basic | Special (tap) | Hold Special |
| --- | --- | --- | --- |
| Airborne | Sunderlight: up to 2 slashes. A 3rd press does the dive, Annihilation | Annihilation (the dive) at once | Soaring Light [[1]](#ref-1) |
| Grounded, right after Annihilation | Maximum, a wide slash: 1 Sword Force | Soaring Light, a quick hit. Basic then gives Maximum | Soaring Light |
| Grounded, right after Maximum | Splitting Currents | Soaring Light: 1 point or the Culmination. She goes back up in the air | Soaring Light |
| Grounded, other times | Splitting Currents: 3 hits, the 3rd becomes Skyward Ascent if she has Sword Force | Clean Exit, a dodge. After a Perfect Dodge, Basic gives Maximum | Soaring Light. It spends every point until you release. At 0 points: the finisher |

**Annihilation is the core of her damage.** With 2 or more Sword Force it is
one of her highest multipliers, and the goal in the state is to fit in as
many as possible [[11]](#ref-11). Press `Ult` at any time in the state for
the finisher. It ends the state at once [[1]](#ref-1). If she is airborne
when you swap her out, or you wait, she uses Annihilation by herself. After
her Chain Attack, Prydwen counts this as an unenhanced Annihilation that
costs no Sword Force [[1]](#ref-1).

Nearly every move in the state is invulnerable. The exception is the first 2
hits of Splitting Currents [[1]](#ref-1).

## How to play

Prydwen calls her "remarkably simple to play" despite a "ridiculously
verbose" kit, with a low skill floor. Stun alignment, Energy and Decibel
timing matter only at the highest level [[1]](#ref-1). canna warns of a short
learning curve: the timing of her abilities and the order of her inputs
[[11]](#ref-11). Watch two things: the six diamonds out of the state, and the
white diamonds and timer in it.

### The loop

1. **Out of the state, fill the six diamonds.** Loop her Basic string
   through the Dash Attack: `Basic ×4 → Dash Attack → Basic ×3 → ...`
   [[11]](#ref-11). Use `EX` at 60 Energy for 1 point [[1]](#ref-1). Swap to a
   teammate who activates an Ether Veil: each activation gives 3
   [[6]](#ref-6).
2. **At 6 points, set up the team.** Apply team buffs and Stun DMG
   Multiplier debuffs before she enters, for example King of the Summit,
   Astral Voice or Dialyn's Paper [[1]](#ref-1). Her Veil Vulnerability uses
   the enemy's Stun DMG Multiplier when it enters her Veil [[6]](#ref-6).
3. **Enter the state.** Swap her in for the Entry Skill, or hold Basic if she
   is on the field. canna prefers the swap-in: it avoids long animations
   [[1]](#ref-1)[[11]](#ref-11). **With full Decibels and 3 points or
   fewer,** use `Ult` instead. It adds 6 points and unlocks Cleaving Heavens
   [[1]](#ref-1).
4. **Spend all the white points with a combo.** The default is the Standard
   combo: two rounds of dive, Maximum and Soaring Light. See
   [Combos](#combos) [[1]](#ref-1)[[11]](#ref-11).
5. **Finish when the points are gone:** hold Special, or press `Ult`. Her
   Bearer stacks turn back into Sword Force, and the loop starts again at
   step 1 [[1]](#ref-1)[[6]](#ref-6).

> [!IMPORTANT]
> **Tap Special in the combo. Hold it only at 0 points, or in the last
> seconds of a fight.** A held Special starts Soaring Light, which spends
> every point until you release it [[1]](#ref-1). One player measured 1.34
> million damage for a state spent with a held Special, against 2.74 million
> for a full combo [[17]](#ref-17). canna gives the same warning
> [[11]](#ref-11)[[12]](#ref-12).

### Skills to use and skills to skip

| Skill | Input | Use | When or why |
| --- | --- | --- | --- |
| Basic Attack (Swiftedge) and Dash Attack (Phantasm Dash) | `Basic ×4`, then Dodge and Basic | Use | Builds Sword Force. The Dash Attack after the 4th hit leads into hits 2 to 4 [[1]](#ref-1)[[11]](#ref-11) |
| EX Special (Gale Suppression) | `EX`, out of the state | Use | +1 Sword Force [[6]](#ref-6). It has a long animation: swap out to teammates after it [[1]](#ref-1) |
| Entry Skill (Illuminating Darkness) | Swap in, or `Hold Basic`, at 6 Sword Force | Use | Enters the state. Counts as a Quick Assist for Astral Voice and Starlight Engine [[1]](#ref-1) |
| Ultimate (Chasing Storms) | `Ult` | Use | Enters the state with +6 Sword Force. Use it at 3 points or fewer, or the overflow goes past the Bearer cap [[1]](#ref-1) |
| Sunderlight, Annihilation, Maximum, Soaring Light | `Basic` and `Special` in the state | Use | The combo. See [the buttons](#the-enlightened-mind-buttons) [[1]](#ref-1) |
| Return to Dust, or Cleaving Heavens | `Hold Special` at 0 points, or `Ult` | Use | The finisher. Ends the state [[1]](#ref-1)[[6]](#ref-6) |
| Chain Attack in the state (Lure Thunder) | `Chain` | Use in a Stun | Costs no Sword Force, does not end the state, and leaves her airborne. It builds Decibels [[1]](#ref-1). One player uses it at least once in each Stun [[19]](#ref-19) |
| Dodge Counter (Swallow Strike) | After a Perfect Dodge | Situational | To avoid a hit while she builds. Decent Sword Force [[1]](#ref-1) |
| Special Attack (Guiding Tides) | `Special`, out of the state | Situational | Uses a dodge charge. After a Perfect Dodge it adds a flying sword and the 2nd Basic hit [[6]](#ref-6). One player says this fills about 75% of a point [[19]](#ref-19) |
| Chain Attack out of the state (Smite the Wicked) | `Chain` | Situational | Long animation, little Sword Force. Prydwen uses it only when she needs Decibels [[1]](#ref-1) |
| Defensive Assist → Assist Follow-Up, Quick Assist | Assist inputs | Situational | The Follow-Up builds Decibels fast but little Sword Force. The Quick Assist is used when the team needs it, for example for Astral Voice [[1]](#ref-1) |
| Clean Exit | `Special`, grounded, in the state | Situational | A dodge. Use it to recover from a broken combo (see [Manual Chain Attacks](#manual-chain-attacks)). Prydwen calls it not worth using in the combo [[1]](#ref-1)[[20]](#ref-20) |
| Soaring Light held through all points | `Hold Special` in the state | Situational | Only when no combo fits before the fight ends [[17]](#ref-17) |
| Splitting Currents (grounded Basics) | `Basic`, grounded, in the state | Skip | Only in the Extended combo. Its first 2 hits are not invulnerable [[1]](#ref-1) |
| Skyward Ascent after a Perfect Dodge | Basic after a Perfect Dodge, in the state | Skip | Weak. Soaring Light deals far more [[1]](#ref-1) |
| Hold Basic with fewer than 6 points (Cloudstream Sword Will) | `Hold Basic` | Skip | "Never worth using": low damage and little Sword Force [[1]](#ref-1)[[11]](#ref-11) |
| Wandering Cloud | Hold Dodge while moving | Skip | Fast movement only [[1]](#ref-1) |

### Combos

The combos use the notation `Basic`, `Special`, `Hold Special`, `EX`, `Ult`,
`Chain`, `Cancel` and `Swap`. In the state, `Special` needs no Energy. Each
state combo starts after the Entry Skill or `Ult`, with her in the air.

**Build Sword Force** (canna) [[11]](#ref-11):

`EX → Basic ×4 → Dash Attack → Basic ×3 → Dash Attack → Basic ×3 → ...`

With a teammate who activates an Ether Veil on the swap, such as Zhao:

`Basic ×4 → Swap (teammate, Ether Veil) → Swap (Ye) → Basic ×3 → EX → Basic → Dash Attack → Basic ×3`

**Standard** (Prydwen's default, and canna's first combo)
[[1]](#ref-1)[[11]](#ref-11):

`Basic ×4 → Special → Basic ×3 → Hold Special`

Two Sunderlight slashes, the dive (2 points and Culmination), Maximum (1
point), and Soaring Light on the Culmination, which takes her back up. Then
Sunderlight, the dive (2 points and Culmination) and Maximum (1 point). The
held Special spends the Culmination on Soaring Light and then gives the
finisher [[1]](#ref-1).

**Short** (Prydwen, canna's second combo, and a player's test)
[[1]](#ref-1)[[11]](#ref-11)[[17]](#ref-17):

`Special → Basic → Special → Special → Basic → Hold Special`

The same two rounds without the Sunderlight slashes: dive, Maximum, Soaring
Light, dive, Maximum, finisher.

**Extended** (Prydwen) [[1]](#ref-1):

`Basic ×6 → Special → Basic ×2 → Special → Basic ×4 → Hold Special`

It adds the grounded Splitting Currents. It has the most damage per state but
takes the longest, and Splitting Currents is not fully invulnerable.

**Last seconds** (a player's test) [[17]](#ref-17):

`Hold Special`

| Combo | Use it when |
| --- | --- |
| Standard | Default for most fights [[1]](#ref-1). A player's close variant, `Basic ×4 → Special → Basic ×3 → Special → Basic → Hold Special`, dealt 2.74 million per state at M2 in about 10.3 seconds of combo [[17]](#ref-17) |
| Short | The next state comes soon, for example with Dialyn and Sunna or Zhao. It has the highest damage per second: 2.53 million in about 8.1 seconds at M2 [[1]](#ref-1)[[17]](#ref-17). A player and the tester warn that it can leave the supports without resources for the next state [[17]](#ref-17) |
| Extended | Only when no further state fits before the fight ends [[1]](#ref-1). One player suggests longer combos when the team lacks Ether Veil and Ultimate support [[17]](#ref-17) |
| Held Special only | The last seconds of a fight, when no combo fits [[17]](#ref-17) |

At M1 the tester found the Standard-type combo best, with the short and long
ones behind it [[17]](#ref-17).

**Stun window.** Her damage does not need the Stun, so do not save the state
for it [[1]](#ref-1). A Stun still gives Chain Attacks, and Chain Attacks give
Decibels for more Ultimates [[11]](#ref-11)[[13]](#ref-13). In the state:

`Chain (Ye) → continue the combo in the air`

For two of her Chain Attacks in one Stun (Prydwen's "double Chain Attacks"),
cancel the next prompt, swap to a teammate with a fast heavy attack, and
chain into her again. The swap-out after her Chain Attack gives an
unenhanced Annihilation that costs no Sword Force [[1]](#ref-1). The method is the same as in the
[Dialyn guide](dialyn.md#stun-combos):

`Chain (Ye) → Cancel → Swap (teammate) → heavy attack → Chain (Ye)`

Prydwen names Dialyn's fast heavy attacks for this [[1]](#ref-1). Each Chain
Attack uses one of the Stun's Chain Attacks: 3 on a boss
[[10]](#ref-10).

### Manual Chain Attacks

In manual mode, an attack whose button is held through the hit opens no
Chain Attack window [[10]](#ref-10). Ye Shunguang has three held inputs:
`Hold Basic` (the Entry Skill at 6 points, or Cloudstream Sword Will),
`Hold Special` in the state (Soaring Light, then the finisher), and
`Hold Dodge` (movement) [[1]](#ref-1)[[6]](#ref-6). Manual mode matters most in
the state, when a Stun starts in the middle of her combo.

| Situation | What happens | What to do |
| --- | --- | --- |
| A Stun starts while she is in the state | A Special press in the combo can open a window. One player in manual mode triggers it by accident with the dive. The window breaks the chain of moves that takes her back into the air [[20]](#ref-20) | One player keeps the window shut by holding EX or Basic as the animation finishes [[20]](#ref-20). A held Special can start Soaring Light, which spends every point until you release it [[1]](#ref-1). No source says which hold is safe at each step |
| A window opened and broke the combo | She is on the ground, and Splitting Currents is not invulnerable [[1]](#ref-1)[[20]](#ref-20) | Choose a teammate's Chain, then Chain into her. Her Chain Attack in the state keeps the state and puts her in the air [[1]](#ref-1)[[20]](#ref-20). Or `Cancel`, tap Special for Clean Exit, and after a Perfect Dodge press `Basic` (Maximum) and `Basic` again (Skyward Ascent). This needs an enemy attack to dodge, and Maximum needs Sword Force [[1]](#ref-1)[[20]](#ref-20) |
| You want her Chain Attacks in the Stun | Her Chain Attack in the state costs no Sword Force and gives Decibels [[1]](#ref-1) | Release the button, take `Chain (Ye)`, then `Cancel` the next prompt to stay on her, or set up a second Chain (see [Combos](#combos)) |
| The finisher on a Stunned enemy | `Hold Special` at 0 points is a held input [[1]](#ref-1) | By the manual-mode rule it opens no window [[10]](#ref-10). No source tested this on her |
| Dialyn's free Ultimate in a Stun | Dialyn's "Get Lost!" is a held Basic. Held through the hit, it forces its own window for 90 Positive Reviews | Release Basic at once to use the Stun's window for 60. See the [Dialyn guide](dialyn.md#manual-chain-attacks) and [Hard synergy: Dialyn](#hard-synergy-dialyn) |

No source says whether her Entry Skill opens a Chain Attack window on a
Stunned enemy.

### Advanced tips

- **Pause the timer by swapping out.** The 16 seconds count only while she is
  on the field. Swap out for a teammate's Defensive Assist or a boss
  mechanic, and the state waits [[1]](#ref-1)[[11]](#ref-11). Prydwen holds
  the state back at times to complete a boss mechanic first
  [[1]](#ref-1).
- **Time the state around boss invulnerability.** One player calls this the
  real challenge of the team [[16]](#ref-16). Another waits for a boss's
  invulnerable phase to end before dealing damage [[19]](#ref-19).
- **Swap out after her normal EX Special.** It has a long animation. Use the
  time for teammates' resources, buffs and debuffs [[1]](#ref-1).
- **Use her Special as a dodge while she builds.** It spends a dodge charge.
  After a Perfect Dodge it adds a flying sword and the 2nd Basic hit
  [[6]](#ref-6). One player says this fills about 75% of a point
  [[19]](#ref-19).
- **Keep 3 points or fewer before a Decibel Ultimate.** 3 points plus 6 is 9:
  6 points and 3 Bearer. A 4th point is lost [[1]](#ref-1).
- **Plan Decibels around Defensive Assists.** One player uses her Decibel
  Ultimate before gaining more Decibels from Defensive Assists
  [[19]](#ref-19). One Chain Attack gives about 240 Decibels, so
  two give 16% of an Ultimate, by one player's count [[13]](#ref-13).
- **The swap-out after the finisher.** One player swaps out during the exit
  animation and re-enters with Dialyn, but warns that bad timing cancels
  some damage [[16]](#ref-16).
- **Choose the combo by how fast the next state comes.** If the team gives
  points fast, several Short combos can beat the Standard one. The Extended
  combo is for the end of a fight [[1]](#ref-1)[[17]](#ref-17).

## Synergies

The guide above works with any team that meets the needs below. In practice
she needs at least one of Sunna, Zhao or Dialyn. Each has a hard synergy
block. Prydwen lists over-dependence on specific teammates as her first con,
"albeit still strong regardless" [[1]](#ref-1).

### What Ye Shunguang needs from the team

| Need | Why | Agents that meet it |
| --- | --- | --- |
| A Support or Defense teammate | Her Additional Ability needs one. Without it, teammates' Ether Veils give her no Sword Force [[6]](#ref-6) | Sunna (Support) [[8]](#ref-8), Zhao (Defence) [[5]](#ref-5). canna's Support teams also use Astra Yao and Nicole [[12]](#ref-12) |
| Ether Veil activations | Each activation gives 3 Sword Force. Extensions give nothing [[1]](#ref-1)[[6]](#ref-6) | [Sunna](#hard-synergy-sunna) and [Zhao](#hard-synergy-zhao). Lucia activates hers only when she enters her Dream state, and her EX and Ultimate extend it [[9]](#ref-9). One player says it refreshes too rarely to help [[14]](#ref-14). The wiki lists four Ether Veils: hers, Sunna's, Zhao's and Cissia's [[4]](#ref-4). Cissia is an Attack Agent [[5]](#ref-5), and no source tested her with Ye Shunguang |
| Stun DMG Multiplier increases | Her Veil Vulnerability uses the enemy's Stun DMG Multiplier, up to 110% [[6]](#ref-6) | Sunna, Dialyn (Paper), Trigger [[1]](#ref-1) |
| Extra Ultimates or Decibels | Each Ultimate is a state entry with 6 points [[1]](#ref-1) | Dialyn's free Ultimates. Ju Fufu's Decibel refund [[1]](#ref-1) |
| Short field time | She needs a lot of field time to build Sword Force [[1]](#ref-1)[[12]](#ref-12) | Trigger, Ju Fufu, Zhao [[1]](#ref-1) |
| A Quick Assist buff | Her Entry Skill counts as a Quick Assist, so it builds Astral Voice stacks [[1]](#ref-1) | Any Support with 4-piece Astral Voice. One player puts one in the third slot and never swaps to it [[14]](#ref-14) |

### Hard synergy: Sunna

> [!NOTE]
> **Only with Sunna.** The rest of this guide works without her.

- **Why it works:** Sunna's EX Special, followed by a second press or a held
  Special, activates Ether Veil: Delusion Reprise. A new activation ends the
  old one, so each pair of EX Specials is a fresh activation
  [[8]](#ref-8). Each one gives Ye Shunguang 3 Sword Force [[6]](#ref-6).
  Prydwen says this happens about every 25 seconds or less with her
  signature W-Engine or Miasma Shield mechanics, more often than Zhao or
  Dialyn give points [[1]](#ref-1). With an Attack teammate, Sunna's
  Additional Ability raises the Stun DMG Multiplier of each target hit
  inside her Veil by 30% for 40 seconds [[8]](#ref-8), which feeds Veil
  Vulnerability [[1]](#ref-1). Her Core Skill gives the squad ATK equal to
  30% of her ATK, up to 1,050 at 3,500 ATK [[8]](#ref-8). Her split EX keeps
  Moonlight Lullaby up [[1]](#ref-1).
- **How play changes:** use Sunna's EX pair before Ye Shunguang enters the
  state, for the 3 points and the Stun DMG Multiplier. You do not need to
  wait for the whole EX animation: tap or double-tap it and swap out, as one
  player advises [[14]](#ref-14). Players build Sunna to about 3,500 ATK
  with Energy Regen [[13]](#ref-13).
- **Evidence:** Sunna is in 4 of Ye Shunguang's 20 ranked teams on
  2026-12-16, but two of them are her two most-used Shiyu Defense teams:
  rank 3 (7.18%) and rank 6 (4.82%) [[1]](#ref-1). In a thread with 90
  comments, about 25 replies tell a new player to pull Sunna first, and 5
  disagree or advise to wait [[14]](#ref-14). In another thread, 3 replies
  put Sunna above Astra Yao for her, and 2 call Astra Yao more useful across
  an account [[18]](#ref-18). canna calls Sunna "a mainstay" of her teams
  [[11]](#ref-11).
- **Without Sunna:** Zhao gives the same 3 points from her own Ether Veil.
  Astra Yao is a general Support. One player estimates that Sunna gives about
  4 more states than Astra Yao in a Deadly Assault fight
  [[14]](#ref-14).

### Hard synergy: Dialyn

> [!NOTE]
> **Only with Dialyn.** The rest of this guide works without her.

- **Why it works:** Dialyn can turn the next Agent's Chain Attack into an
  Ultimate. The [Dialyn guide](dialyn.md#what-get-lost-does) gives the
  costs. Ye Shunguang's Ultimate enters the state with 6 Sword Force, so each
  free Ultimate is a free state. Prydwen calls this "one of the most
  accessible ways" into the state [[1]](#ref-1). The 30% Stun DMG
  Multiplier increase from Dialyn's Paper (Malicious Complaint) applies
  outside the Stun through Ether Veil: Verdict [[1]](#ref-1). Dialyn's cheap EX Specials keep King of the Summit
  up for every state, and her fast heavy attacks make double Chain Attacks
  easy [[1]](#ref-1).
- **How play changes:**
  - Give her the free Ultimate only at 3 Sword Force or fewer. One player
    warns that more points are wiped out [[16]](#ref-16). The 6-point rule is
    the same as for her own Ultimate [[1]](#ref-1).
  - A free Ultimate spends no Decibels, so that state ends with Return to
    Dust, not Cleaving Heavens. Her own Decibels stay for a later Ultimate
    [[1]](#ref-1).
  - Land Paper before she enters the state [[1]](#ref-1).
  - Use the free Ultimate in a Stun, on a Chain Attack the Stun allows. It
    is cheaper there: 60 Positive Reviews, not 90
    ([Dialyn guide](dialyn.md#what-get-lost-does)). One player counts 4
    free states in a Deadly Assault fight with this, against 3 without, and
    2 states in Shiyu Defense before the first minute, against 1
    [[16]](#ref-16). In
    manual mode, release Dialyn's held Basic at once
    ([Dialyn guide](dialyn.md#manual-chain-attacks)).
  - A player rotation with Zhao: Ye `EX` → `Swap` Zhao (Ether Veil) →
    `Swap` Ye, fill to 6 → `Swap` Dialyn, `EX` ×3 → `Swap` Zhao, `EX` →
    `Swap` Ye (Entry Skill), full combo → `Swap` Dialyn, `Hold Basic` → free
    Ultimate on Ye, full combo [[16]](#ref-16).
- **Evidence:** Dialyn is in 8 of Ye Shunguang's 20 ranked teams on
  2026-12-16, including her most-used Deadly Assault team: rank 20, 0.76%
  [[1]](#ref-1). Ye Shunguang, Dialyn and Zhao scored highest in canna's
  release tests, and highest in Shiyu Defense in the 3.0 tests
  [[11]](#ref-11)[[12]](#ref-12). Prydwen calls Dialyn
  "an invaluable partner" [[1]](#ref-1). The
  [Dialyn guide](dialyn.md#hard-synergy-ye-shunguang) gives the same
  interaction from Dialyn's side. When a player owns both Ye Shunguang and
  Yixuan, 7 replies in one thread give Dialyn to Ye Shunguang, because she
  builds Sword Force too slowly without her. One reply adds that Ye Shunguang
  wants the Stun DMG Multiplier more than the Stun window [[21]](#ref-21).
- **Without Dialyn:** Trigger or Ju Fufu, Stun Agents with short field time
  [[1]](#ref-1). In canna's release tests, Ye Shunguang, Zhao and Astra Yao
  scored 56,800, against 61,000 with Dialyn and Zhao [[12]](#ref-12). Without
  Dialyn the team loses the free states and the Paper bonus.

### Hard synergy: Zhao

> [!NOTE]
> **Only with Zhao.** The rest of this guide works without her.

- **Why it works:** Zhao enters a fight with 100 Frostbite Points, the
  maximum. At 100, swapping her in uses her Entry Skill, which activates
  Ether Veil: Wellspring. Her held Basic, EX Special, Ultimate, Chain Attack
  and Assist Follow-Up also activate it when the points are full. She gains
  6 points each time the active Agent hits, at most once every 3 seconds,
  plus 20 for her EX Special or Ultimate [[7]](#ref-7). Each activation gives
  Ye Shunguang 3 Sword Force [[6]](#ref-6) and the squad +1,000 ATK for 50
  seconds. With an Attack teammate, the squad also deals up to 40% more
  damage while Zhao is in any Ether Veil, at 27,000 HP [[7]](#ref-7). Prydwen
  adds her very low field time [[1]](#ref-1). Zhao is a Defense Agent
  [[5]](#ref-5), so she also turns on Ye Shunguang's Additional Ability.
- **How play changes:** swap Zhao in for her Ether Veil, then swap straight
  back, in the middle of Ye Shunguang's Basic string. See the second build
  combo in [Combos](#combos) [[11]](#ref-11)[[16]](#ref-16). One player
  gives Zhao Bunny in Wonderland, and says Astral Voice on her needs careful
  planning [[16]](#ref-16).
- **Evidence:** Zhao is in 13 of the 20 ranked teams on 2026-12-16: 8 of 10
  in Shiyu Defense and 5 of 10 in Deadly Assault. The other slot changes
  across Sunna, Dialyn, Astra Yao, Seed, Ju Fufu, Norma, Rina and Trigger
  [[1]](#ref-1). Ye Shunguang, Sunna and Zhao is her most-used team:
  rank 3 in Shiyu Defense, 7.18% [[1]](#ref-1). Players could claim Zhao for
  free in versions 2.5 and 2.6 [[11]](#ref-11).
- **Without Zhao:** Sunna. canna says any Ether Veil source, or Astra Yao,
  still makes her strong [[11]](#ref-11). Zhao was last on a banner in 2.5
  [[7]](#ref-7), and players doubt she will return soon [[14]](#ref-14).

### Poor fits

- **A team with none of Sunna, Zhao or Dialyn.** In the 90-comment thread,
  several replies call her "nearly unusable" or "a brick" without one of
  them [[14]](#ref-14). One player disagrees and reports 24k to 40k with other
  teams [[14]](#ref-14). Prydwen and canna agree that she still works, with
  less damage [[1]](#ref-1)[[11]](#ref-11).
- **Teammates who need a lot of field time.** Seed and Ye Shunguang compete
  for it, and canna found that team harder to time
  [[1]](#ref-1)[[12]](#ref-12). Prydwen adds that they still do well,
  because Ye Shunguang can deal her damage outside the Stun and Seed inside
  it [[1]](#ref-1).
- **Nicole as a debuffer.** One player notes that Nicole's debuff needs
  frequent quick swaps, so it drops during Ye Shunguang's long time on the
  field [[14]](#ref-14). canna still uses Nicole in the budget teams
  [[11]](#ref-11)[[12]](#ref-12).
- **Zhao with Astra Yao.** One player calls the pair awkward, because
  neither wants to be swapped to [[14]](#ref-14). canna's first tests scored
  the pair close to the best teams [[12]](#ref-12).
- **Lucia as the Ether Veil source.** Her skills mostly extend her Veil, and
  only an activation gives points [[1]](#ref-1)[[9]](#ref-9).

## Common mistakes

- **Do not hold Special as the main combo.** It spends every point at once,
  for about half the damage of a full combo
  [[1]](#ref-1)[[17]](#ref-17).
- **Do not use an Ultimate with more than 3 Sword Force.** The 6 new points
  go past the Bearer cap and some are lost. This also applies to Dialyn's
  free Ultimate [[1]](#ref-1)[[16]](#ref-16).
- **Do not overcap CRIT Rate.** Aim for exactly 50% on the stat screen. See
  [Stat targets](#stat-targets) [[1]](#ref-1)[[13]](#ref-13).
- **Do not use Steel Cushion as a CRIT Rate shortcut.** 5 replies in one
  thread advise The Brimstone or Starlight Engine instead
  [[13]](#ref-13).
- **Do not enter the state before the buffs.** Her Veil Vulnerability uses
  the enemy's Stun DMG Multiplier when the enemy enters her Veil
  [[1]](#ref-1)[[6]](#ref-6).
- **Do not use the grounded Basic string in the combo.** Its first 2 hits are
  not invulnerable [[1]](#ref-1).
- **Do not press `Ult` in the state while points are left.** It ends the
  state at once [[1]](#ref-1).
- **Do not leave her skills low.** Many replies in one help thread name low
  skill levels as the main cause of a low score [[13]](#ref-13).

## Teams

The needs are in [Synergies](#synergies). This section ranks complete teams.

### Best teams

Ye Shunguang's ranked teams on Prydwen on 2026-12-16, with the M0 average
scores [[1]](#ref-1):

| Team | Shiyu Defense | Deadly Assault |
| --- | --- | --- |
| Sunna, Zhao + Sprout | Rank 3, 7.18%, 28,761 | Rank 35, 0.37%, 21,211 |
| Dialyn, Sunna + Sprout | Rank 6, 4.82%, 30,802 | Rank 20, 0.76%, 21,717 |
| Dialyn, Zhao + Sprout | Rank 16, 2.29%, 28,097 | Rank 49, 0.19%, 21,572 |
| Astra Yao, Zhao + Sprout | Rank 46, 0.26%, 27,069 | |
| Dialyn, Astra Yao + Sprout | Rank 203, 0.02%, 28,532 | Rank 173, 0.01%, 20,056 |
| Norma, Zhao + Sprout | Rank 165, 0.03%, 27,562 | Rank 173, 0.01%, 22,918 |
| Ju Fufu, Zhao + Sprout | Rank 165, 0.03%, 27,729 | Rank 173, 0.01%, 20,166 |
| Seed, Zhao + Sprout or Belion | Rank 165, 0.03%, 27,573 | Rank 401, under 0.01% |
| Rina, Zhao + Sprout | Rank 203, 0.02%, 27,754 | |
| Trigger, Zhao + Sprout | Rank 203, 0.02%, 26,420 | |

Sprout is the Bangboo in 18 of the 20 teams [[1]](#ref-1). The Shiyu Defense
rates are high: her top team is rank 3 of all teams. Her best Deadly Assault
rate is 0.76% [[1]](#ref-1).

canna's tests for version 3.0, on the creator server. canna notes that the
buffs of both bosses did not suit her [[11]](#ref-11):

| Team | Shiyu Defense | Deadly Assault |
| --- | --- | --- |
| Ye Shunguang, Dialyn, Zhao | 38.4k | 35.6k |
| Ye Shunguang, Dialyn, Sunna | 34.6k | 37.0k |
| Ye Shunguang, Zhao, Sunna | 33.2k | |
| Ye Shunguang, Trigger, Sunna | 31.6k | 26.7k |
| Ye Shunguang, Nicole, Zhao | About 28k | 24.1k |
| Ye Shunguang, Pulchra, Zhao | 27.5k | About 24k |

canna's release tests, Deadly Assault, on the creator beta server in December
2025 [[12]](#ref-12):

| Team | Score | Clear time |
| --- | --- | --- |
| Ye Shunguang, Dialyn, Zhao | 61,000 on average | 39 s |
| Ye Shunguang, Dialyn, Astra Yao | 57,400 | 45 s |
| Ye Shunguang, Zhao, Astra Yao | 56,800 | 43 s |
| Ye Shunguang, Seed, Zhao | 52,400 | 34 s |
| Ye Shunguang, Seed, Astra Yao | 52,000 | 47 s |
| Ye Shunguang, Nicole, Astra Yao | 50,800 | 50 s |
| Ye Shunguang, Pulchra, Zhao | 48,700 | 52 s |
| Ye Shunguang, Nicole, Zhao | 44,800 | 46 s |

The captions of the Seed and Zhao team are unclear ("Seiao"). The ranked teams
include Seed with Zhao [[1]](#ref-1)[[12]](#ref-12).

### Alternatives

- **Instead of Sunna:** Zhao, or Astra Yao, with fewer states
  [[11]](#ref-11)[[14]](#ref-14).
- **Instead of Dialyn:** Trigger or Ju Fufu [[1]](#ref-1), or Astra Yao
  [[12]](#ref-12).
- **Instead of Zhao:** Sunna, or Astra Yao [[11]](#ref-11).
- **Budget:** Nicole and Zhao, or Pulchra and Zhao
  [[11]](#ref-11)[[12]](#ref-12). Without Zhao, one player suggests Nicole and
  any Support with 4-piece Astral Voice [[14]](#ref-14).

## Build

### Drive Discs

| 4-piece | Use it when |
| --- | --- |
| White Water Ballad | Always. In any Ether Veil, +10% CRIT Rate. When an Attack Agent activates or extends an Ether Veil, +10% CRIT Rate and +10% ATK for 30 seconds [[2]](#ref-2). Her own Veil keeps both up in every state [[1]](#ref-1). Every source names it first [[1]](#ref-1)[[11]](#ref-11)[[12]](#ref-12) |
| Puffer Electro | An option with Dialyn's free Ultimates (canna's release video) [[12]](#ref-12). +20% Ultimate DMG, and +15% ATK for 12 seconds after an Ultimate [[2]](#ref-2). Prydwen does not list it [[1]](#ref-1) |

| 2-piece | Effect | Notes |
| --- | --- | --- |
| Branch & Blade Song | CRIT DMG +16% [[2]](#ref-2) | Prydwen's recommended choice [[1]](#ref-1). 4 replies in one thread advise it over Puffer Electro [[13]](#ref-13) |
| Puffer Electro | PEN Ratio +8% [[2]](#ref-2) | Prydwen calls it best against bosses with normal DEF, and worse against low-DEF bosses such as Primordial Nightmare [[1]](#ref-1) |
| Fanged Metal | Physical DMG +10% [[2]](#ref-2) | [[1]](#ref-1)[[11]](#ref-11) |
| Astral Voice, Hormone Punk | ATK +10% [[2]](#ref-2) | [[1]](#ref-1) |
| Woodpecker Electro | CRIT Rate +8% [[2]](#ref-2) | Only if she is short of 50% CRIT Rate. canna rates it below the others, because her kit already gives a lot of CRIT Rate [[11]](#ref-11)[[12]](#ref-12) |

canna adds that the 2-piece choice matters less than the substats on the
discs [[12]](#ref-12).

### Main stats

| Disc | Main stat | Notes |
| --- | --- | --- |
| 4 | ATK% or CRIT DMG | Prydwen puts ATK% first [[1]](#ref-1). In one thread, 3 replies prefer ATK% and 1 prefers CRIT DMG. 2 replies call the gap small [[15]](#ref-15). canna lists CRIT DMG or ATK% [[11]](#ref-11) |
| 5 | PEN Ratio or ATK% | Prydwen rates them equal [[1]](#ref-1). One player: PEN Ratio at M0 against every boss except low-DEF ones, and ATK% at M1 or higher, where her Mindscapes ignore DEF [[15]](#ref-15). canna also lists Physical DMG [[11]](#ref-11) |
| 6 | ATK% | All sources [[1]](#ref-1)[[11]](#ref-11)[[12]](#ref-12) |

### Stat targets

| Stat | Target | Why | What players report |
| --- | --- | --- | --- |
| CRIT Rate | Exactly 50% on the stat screen, 100% in combat | Unity +30%, White Water Ballad +10% in a Veil and +10% on activation: 50 + 30 + 10 + 10 = 100 [[2]](#ref-2)[[6]](#ref-6). Prydwen: "max. 50%" [[1]](#ref-1) | 5 replies in one thread say a player overcaps CRIT Rate, and 3 of them name 50% [[13]](#ref-13). Each CRIT Rate roll is 2.4% [[15]](#ref-15) |
| ATK | 3,000 or more | Prydwen's target [[1]](#ref-1). canna's first video aims for about 3,000 [[12]](#ref-12) | 2 replies aim for 3,000 [[13]](#ref-13). One player suggests 3,700 or more with an ATK% Disc 5 and 180% CRIT DMG [[15]](#ref-15) |
| CRIT DMG | 180% to 200% | Prydwen's range [[1]](#ref-1). canna's first video aims for 150% [[12]](#ref-12) | 2 replies aim for 200% [[13]](#ref-13). One player keeps 180% or more and warns that her signature and partners already give a lot [[15]](#ref-15) |
| Substat count | 30, then 35 | | One reply: 30 to start, 35 is a good stop [[13]](#ref-13). Count only CRIT Rate, CRIT DMG and ATK% [[15]](#ref-15). canna's targets assume 32 to 36 usable substats [[12]](#ref-12) |

Her stat screen starts at 19.4% CRIT Rate at level 60: 5% base and 3 Core
Skill steps of 4.8% [[1]](#ref-1)[[3]](#ref-3). The missing 30.6% comes from
substats, a CRIT Rate W-Engine, or a CRIT Rate Disc 4, which canna's first
video lists [[12]](#ref-12). Reach 50% first, then balance ATK and CRIT DMG
[[15]](#ref-15).

> [!IMPORTANT]
> The 50% target assumes her Core Skill at the maximum level, where Unity
> gives +30%. At level 1 it gives +15% [[1]](#ref-1). Level the Core Skill
> first [[11]](#ref-11).

### Substats

Prydwen gives CRIT DMG = CRIT Rate > ATK% > PEN > flat ATK, with CRIT Rate
only up to 50% on the stat screen [[1]](#ref-1). canna gives CRIT DMG = ATK%
> CRIT Rate > flat ATK and flat PEN [[11]](#ref-11).

### W-Engines

| W-Engine | Prydwen value | Notes |
| --- | --- | --- |
| Cloudcleave Radiance (signature) | 100%, 98.68% usage | 48% CRIT DMG main stat. Ignores 20% Physical RES. +25% CRIT DMG and DMG when she activates an Ether Veil [[11]](#ref-11). Each state counts, so the buff is always up [[1]](#ref-1) |
| The Brimstone, Phase 5 | 91.01% | Standard W-Engine. 30% ATK main stat. +3.5% ATK per stack, up to 8, from Basic, Dash Attack and Dodge Counter [[11]](#ref-11). Use airborne Basics to build stacks, and watch the stacks before an Ultimate [[1]](#ref-1). Copies are sold in the store [[11]](#ref-11) |
| Severed Innocence | 81.11% | Soldier 0 - Anby's signature. 48% CRIT DMG main stat, +30% CRIT DMG, and up to 3 stacks of +10% CRIT DMG [[11]](#ref-11). Prydwen assumes 1 stack, and 2 are possible [[1]](#ref-1) |
| The Brimstone, Phase 1 | 79.64% | Better than any A-Rank W-Engine [[1]](#ref-1) |
| Starlight Engine | 71.52% | Craftable. +12% ATK after a Dodge Counter or Quick Assist [[11]](#ref-11). Her Entry Skill counts as a Quick Assist. An entry with her Ultimate does not, so use a Quick Assist before an Ultimate [[1]](#ref-1) |

Other limited W-Engines with a CRIT Rate stat can push her past 50%
[[11]](#ref-11). Players advise against Steel Cushion for the same reason
[[13]](#ref-13).

### Skill priority

canna levels the Core Skill first, then her Ultimate, EX Special and Basic,
then Dodge and Assist [[11]](#ref-11). Prydwen lists the Ultimates under
Chain Attack, and gives Basic Attack > Chain Attack > Special Attack > Dodge
> Assist [[1]](#ref-1). Players stress that skill levels are a direct
multiplier on her damage [[13]](#ref-13).

## Mindscapes

| Mindscape | Effect | Value |
| --- | --- | --- |
| M1 | +6 Sword Force on entering the battlefield. Unity gives +10% more DMG and ignores 20% DEF [[1]](#ref-1)[[3]](#ref-3) | canna gives 20%, 23% and 28% for M1 and M2. The captions do not show which number belongs to which [[11]](#ref-11). canna argues that M1 can be worth more than the signature, with The Brimstone at Phase 5 [[11]](#ref-11) |
| M2 | Bearer up to 6, Culmination up to 9. Each point spent in the state gives 1 Culmination. Soaring Light and Cleaving Heavens ignore 40% DEF [[1]](#ref-1)[[3]](#ref-3) | See M1. At M2 the Short combo has the best damage per second [[17]](#ref-17) |
| M4 | +1,000 Decibels on entering the battlefield. Veil Vulnerability cap 200% [[1]](#ref-1)[[3]](#ref-3) | |
| M6 | Lantern Wish: with 3 stacks, Cleaving Heavens replaces Return to Dust. Both finishers' last hit deals 1,500% of ATK more [[1]](#ref-1)[[3]](#ref-3) | 45% to 55% more damage [[11]](#ref-11) |

## Source conflicts

- **Unity DMG.** The kit gives +25% at the maximum Core Skill level
  [[6]](#ref-6). canna's updated video says 30% [[11]](#ref-11). This guide
  follows the kit.
- **Veil Vulnerability cap.** The kit gives 110% [[6]](#ref-6). Prydwen's
  review gives "a cap of 210% Stun DMG Multiplier" [[1]](#ref-1). This guide
  uses the kit value.
- **Her normal Chain Attack.** Prydwen avoids it unless she needs Decibels
  [[1]](#ref-1). canna and players value Chain Attacks for Decibels
  [[11]](#ref-11)[[13]](#ref-13). This guide takes her Chain Attack in the
  state, where all sources agree, and the normal one only for Decibels.
- **Does she need Stuns?** In one thread, several replies say Stuns still help
  her through Decibels and Dialyn's cheaper free Ultimate. A few say she does
  not care about Stuns [[13]](#ref-13). This guide follows the first view for
  Decibels, and Prydwen's view that her damage does not need the Stun
  [[1]](#ref-1).
- **Short or Standard combo.** Prydwen makes the Standard combo the default
  [[1]](#ref-1). A player's test found the Short combo best per second at M2,
  and one reply and the tester then warned about resources
  [[17]](#ref-17). This guide follows Prydwen.
- **Disc 4.** Prydwen: ATK% [[1]](#ref-1). canna: CRIT DMG or ATK%
  [[11]](#ref-11). canna's first video: CRIT Rate or CRIT DMG
  [[12]](#ref-12). Players lean to ATK% [[15]](#ref-15). This guide follows
  Prydwen.
- **2-piece.** Prydwen marks Branch & Blade Song "Recommended", but its text
  calls Puffer Electro best against normal DEF [[1]](#ref-1). Players prefer
  Branch & Blade Song [[13]](#ref-13). This guide gives both, with the
  condition.
- **Substat order.** Prydwen: CRIT DMG = CRIT Rate > ATK% [[1]](#ref-1).
  canna: CRIT DMG = ATK% > CRIT Rate [[11]](#ref-11). Both stop CRIT Rate at
  the cap. This guide follows Prydwen.
- **CRIT Rate and CRIT DMG targets.** canna's release video aims for about 70%
  CRIT Rate and 150% CRIT DMG [[12]](#ref-12), on the beta server. Prydwen and
  players use 50% on the stat screen and 180% to 200%
  [[1]](#ref-1)[[13]](#ref-13). This guide follows Prydwen.
- **Steel Cushion.** canna's release video lists it as an option
  [[12]](#ref-12). 5 replies advise against it [[13]](#ref-13). This guide
  follows the players.
- **Signature passive.** canna's release video gives +20% CRIT DMG, from the
  beta server [[12]](#ref-12). The updated video gives +25% [[11]](#ref-11).
  This guide follows the updated video.
- **Zhao's Specialty.** Icy Veins calls her a Stun Agent [[7]](#ref-7).
  Prydwen lists Defence [[5]](#ref-5). This guide follows Prydwen.
- **How much she needs Sunna, Zhao or Dialyn.** Most players call her poor
  without one [[14]](#ref-14). One player's tests disagree
  [[14]](#ref-14), and Prydwen calls her "still strong regardless"
  [[1]](#ref-1). This guide treats one of the three as needed for endgame
  scores.

## Sources

<details open>
<summary>Game data and Prydwen</summary>

1. <a id="ref-1"></a>[Prydwen: Ye Shunguang](https://www.prydwen.gg/zenless/characters/ye-shunguang)
   — kit text with the Core Passive at level 1, review with "How to play"
   and the Short, Standard and Extended combos, W-Engine and Drive Disc
   rankings, stat targets, synergy notes, and the ranked teams of 2026-12-16
   (names through the CSS extractor). Review, build and teams from Patch 2.5
2. <a id="ref-2"></a>[Prydwen: Drive Disk Sets](https://www.prydwen.gg/zenless/disk-drives)
   — the text of each set
3. <a id="ref-3"></a>[Zenless Zone Zero Wiki: Ye Shunguang](https://zenless-zone-zero.fandom.com/wiki/Ye_Shunguang)
   — release date, faction, Core Skill enhancement (CRIT Rate 4.8%) and the
   Mindscape text
4. <a id="ref-4"></a>[Zenless Zone Zero Wiki: Ether Veil](https://zenless-zone-zero.fandom.com/wiki/Ether_Veil)
   and [Ether Veil: Cold-Blooded](https://zenless-zone-zero.fandom.com/wiki/Ether_Veil:_Cold-Blooded)
   — the list of Ether Veils, and Cissia as the owner of the fourth
5. <a id="ref-5"></a>Prydwen agent pages — the Attribute and Specialty of
   [Zhao](https://www.prydwen.gg/zenless/characters/zhao) and
   [Cissia](https://www.prydwen.gg/zenless/characters/cissia)

</details>

<details open>
<summary>Guide sites and videos</summary>

6. <a id="ref-6"></a>[Icy Veins: Ye Shunguang Skills, Kit and Mindscapes](https://www.icy-veins.com/zenless-zone-zero/ye-shunguang-profile-skills-mindscapes)
   — kit text at the maximum Core Skill level
7. <a id="ref-7"></a>[Icy Veins: Zhao Skills, Kit and Mindscapes](https://www.icy-veins.com/zenless-zone-zero/zhao-profile-skills-mindscapes)
   — Frostbite Points, Ether Veil: Wellspring, Additional Ability, banner
   history
8. <a id="ref-8"></a>[Icy Veins: Sunna Skills, Kit and Mindscapes](https://www.icy-veins.com/zenless-zone-zero/sunna-profile-skills-mindscapes)
   — Ether Veil: Delusion Reprise, Stun DMG Multiplier, ATK buff
9. <a id="ref-9"></a>[Icy Veins: Lucia Skills, Kit and Mindscapes](https://www.icy-veins.com/zenless-zone-zero/lucia-profile-skills-mindscapes)
   — when Lucia activates and extends her Ether Veil
10. <a id="ref-10"></a>[Game8: How to Do Chain Attacks](https://game8.co/games/Zenless-Zone-Zero/archives/435717)
    — heavy attacks, Chain Attack counts, cancelling, and manual mode
11. <a id="ref-11"></a>[canna: STILL THE BEST EVER?! The BEST Updated Guide to Ye Shunguang](https://www.youtube.com/watch?v=f2sLD-Rop9o)
    — 2026-06-14, version 3.0, creator server footage, auto-captions. Parts
    used:
    [how she works](https://youtu.be/f2sLD-Rop9o?t=28),
    [kit](https://youtu.be/f2sLD-Rop9o?t=68),
    [Veil and Additional Ability](https://youtu.be/f2sLD-Rop9o?t=191),
    [Basic and Special](https://youtu.be/f2sLD-Rop9o?t=252),
    [Annihilation](https://youtu.be/f2sLD-Rop9o?t=312),
    [Entry Skill and Chain Attack](https://youtu.be/f2sLD-Rop9o?t=374),
    [skill priority](https://youtu.be/f2sLD-Rop9o?t=476),
    [combos](https://youtu.be/f2sLD-Rop9o?t=502),
    [state combos](https://youtu.be/f2sLD-Rop9o?t=563),
    [W-Engines](https://youtu.be/f2sLD-Rop9o?t=602),
    [Drive Discs](https://youtu.be/f2sLD-Rop9o?t=704),
    [stats](https://youtu.be/f2sLD-Rop9o?t=740),
    [teams](https://youtu.be/f2sLD-Rop9o?t=764),
    [budget teams](https://youtu.be/f2sLD-Rop9o?t=825),
    [without Zhao](https://youtu.be/f2sLD-Rop9o?t=913),
    [Mindscapes](https://youtu.be/f2sLD-Rop9o?t=956),
    [pros and cons](https://youtu.be/f2sLD-Rop9o?t=1042).
    Captions in `zenless-zone-zero/captions/ye-shunguang/`
12. <a id="ref-12"></a>[canna: I REALLY Tested EVERY Ye Shunguang Team in Zenless Zone Zero](https://www.youtube.com/watch?v=IqJmZVVrDro)
    — 2025-12-26, creator beta server, auto-captions. Parts used:
    [how she works](https://youtu.be/IqJmZVVrDro?t=57),
    [kit](https://youtu.be/IqJmZVVrDro?t=161),
    [held EX](https://youtu.be/IqJmZVVrDro?t=221),
    [Chain Attack](https://youtu.be/IqJmZVVrDro?t=281),
    [W-Engines](https://youtu.be/IqJmZVVrDro?t=376),
    [Drive Discs](https://youtu.be/IqJmZVVrDro?t=498),
    [stats](https://youtu.be/IqJmZVVrDro?t=554),
    [team tests](https://youtu.be/IqJmZVVrDro?t=590),
    [Double Support](https://youtu.be/IqJmZVVrDro?t=649),
    [Double DPS](https://youtu.be/IqJmZVVrDro?t=679),
    [budget](https://youtu.be/IqJmZVVrDro?t=736),
    [pros and cons](https://youtu.be/IqJmZVVrDro?t=881).
    Captions in `zenless-zone-zero/captions/ye-shunguang/`

</details>

<details open>
<summary>Reddit</summary>

13. <a id="ref-13"></a>[r/YeShunguangMains: Am I really this bad?](https://www.reddit.com/r/YeShunguangMains/comments/1wkhxf5/am_i_really_this_bad/)
    — 2026-09-19, 141 comments. The CRIT Rate cap, Steel Cushion, the
    2-piece, skill levels, and the debate on Stuns and Decibels
14. <a id="ref-14"></a>[r/YeShunguangMains: Need Recommendation on YSG Team Build](https://www.reddit.com/r/YeShunguangMains/comments/1uu6b7n/need_recommendation_on_ysg_team_build/)
    — 2026-07-12, 90 comments. Her need for Sunna, Zhao or Dialyn, budget
    teams, Nicole, Lucia, and Zhao with Astra Yao
15. <a id="ref-15"></a>[r/YeShunguangMains: Am i out of the mines?](https://www.reddit.com/r/YeShunguangMains/comments/1q4xeva/am_i_out_of_the_mines/)
    — 2026-01-05, 108 comments. Disc 4 and Disc 5, ATK and CRIT DMG
    targets, substat counts
16. <a id="ref-16"></a>[r/YeShunguangMains: How to properly rotate this team](https://www.reddit.com/r/YeShunguangMains/comments/1ulf82q/how_to_properly_rotate_this_team/)
    — 2026-07-02, 36 comments. Rotations with Dialyn and Zhao, the free
    Ultimate above 3 points, and Stun timing for Dialyn
17. <a id="ref-17"></a>[r/YeShunguangMains: Just some combo tests for Ye shunguang](https://www.reddit.com/r/YeShunguangMains/comments/1q27gsm/just_some_combo_tests_for_ye_shunguang_take_with/)
    — 2026-01-02, 7 comments. Measured damage and time of six combos at M1
    and M2
18. <a id="ref-18"></a>[r/YeShunguangMains: Astra vs sunna?](https://www.reddit.com/r/YeShunguangMains/comments/1qtjj82/astra_vs_sunna/)
    — 2026-02-02, 14 comments
19. <a id="ref-19"></a>[r/YeShunguangMainsZZZ: 65000 The Thrall - M0W1 Ye Shunguang](https://www.reddit.com/r/YeShunguangMainsZZZ/comments/1slb4cy/65000_the_thrall_m0w1_ye_shunguang_m1w1_dialyn/)
    — 2026-04-14, a run post with tips and no comments. Her Chain Attack in a
    Stun, the Special as a dodge, Decibel timing
20. <a id="ref-20"></a>[r/ZenlessZoneZero: (Help) (Kit) Ye Shunguang / Dialyn?](https://www.reddit.com/r/ZenlessZoneZero/comments/1wjwb6l/help_kit_ye_shunguang_dialyn/)
    — 2026-09-18, 3 comments. A Chain Attack window in manual mode that
    breaks her combo, and how to recover
21. <a id="ref-21"></a>[r/DialynMainsZZZ: Which DPS should I prioritize putting Dialyn in? Yixuan or Ye Shunguang?](https://www.reddit.com/r/DialynMainsZZZ/comments/1q0yipa/which_dps_should_i_prioritize_putting_dialyn_in/)
    — 2026-01-01, 20 comments. Which of the two Agents gets Dialyn

</details>
