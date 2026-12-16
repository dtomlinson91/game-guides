# Writing the how-to-play section

The how-to-play section is the reason the guide exists. Zenless Zone Zero has
a high skill ceiling, and a kit page is hard to read: it lists every skill at
the same weight, with its own invented terms. The guide must turn the kit into
the few things a player does, in order, and the details that make them work.

A reader must be able to play the Agent correctly after one read, and must be
able to find a step again in the middle of a session.

## The kit is not the playstyle

Remielle is the example to keep in mind. Her kit text lists 15 skills, a Core
Passive and an Additional Ability. It uses many custom terms, among them
Floating Radiance, Phase Flow, Lumiflux Buildup, Refringe, Voidflare, Luminize
and Luminous Reflection. Yet the "How to play" part of Prydwen's review is four
steps:

1. Hold Special to enter Phase Flow early in the fight.
2. Apply 3 Anomalies with the team to make 3 Voidflares.
3. Swap to Remielle for her Assist, use her Ultimate if it is ready, then hold
   Basic for her enhanced Basic Attack.
4. Hold Special to enter Phase Flow again.

canna's guide says the same: "despite her complex kit, she's actually
surprisingly simple to play" (video `xt6GyGycaQ4`, 7:27).

The guide must find that loop, and then add the details that the loop leaves
out. For Remielle these are:

- Swap to her when Floating Radiance is under 90. Above 90, her swap-in
  Assist uses 40 Floating Radiance and does not give Luminous Reflection, so
  her strongest Basic (Fleeting Grace, double multiplier) is not available.
- Do not Chain Attack into her before she has 3 Voidflares. She then loses her
  swap-in Assist, and Phase Flow clears the Voidflares she had.
- With full Floating Radiance, a Special or EX Special that hits a Stunned
  enemy lets her enter Phase Flow on the swap at once. No wait is needed.

## The method

### 1. Make the skill table

Read the kit text on Prydwen (`Kit` tab), or the Fandom page with
`?action=raw`. For each skill, write:

- the input: tap, hold, or a condition such as "after a Defensive Assist";
- what it does, in one plain sentence;
- the resource it gives or uses, with the number.

Do not copy the kit text. Rewrite each line so a reader who has not seen the
kit understands it.

**The kit text loses the button icons.** Prydwen and Icy Veins show "Hold
to activate" with the button missing. Take each input from canna's creator
captions, from Prydwen's review, or from a video transcript, and record in
`SOURCES.md` where the inputs came from. If no source gives an input, say so
in the skill table.

### 2. Sort every skill into three groups

| Group | Meaning | Remielle example |
| --- | --- | --- |
| Use | Part of the loop | Hold Special or EX Special, the swap-in Assist, Ultimate, Hold Basic with Voidflares |
| Situational | Use it only in a named situation | Ultimate: save it for a Stun that is close, if that costs no Ultimate later in the fight |
| Skip | Not worth a button press, with the reason | Basic Attack string and Hold Basic without Voidflares: her enhanced Basics already refill Floating Radiance. Dodges, Quick Assist and Defensive Assist: Phase Flow locks her out. Chain Attack in most fights: she loses her swap-in Assist |

Take the groups from sources, not from your own reading of the kit:

- Prydwen's review often says which skills "don't see use".
- canna's videos have a skill priority chapter and a combo chapter.
- Reddit "how do I play" and "rotation" threads show what players press.

The "Skip" group is as useful to the reader as the "Use" group. It tells them
which parts of the kit they can stop reading.

### 3. Find what drives the loop

Name the one or two resources that decide when to act, and where the screen
shows them. For Remielle: the three Voidflare marks under her portrait, and
her Floating Radiance gauge. For Miyabi: six Fallen Frost marks, and a full
charge needs all six.

State the start value, the maximum, each way to gain it, and what clears it.
This is the "how it works" part that rule 5 of the root `AGENTS.md` asks for.

### 4. Write the loop

Write three to six numbered steps. Each step is one action, the cue that tells
the player to do it, and, if needed, the reason.

> 3. **When the three Voidflare marks are full,** swap to Remielle. Her
>    swap-in Assist starts by itself.

If the loop has a one-time opener, write it as step 0 or as a separate short
list. Give a one-line form of the loop for the quick-reference table, for
example: `Hold Special → swap out → (3 Voidflares) swap in → Ult → Hold Basic
→ repeat`.

### 5. Write the combos

Write each combo as a sequence of actions with arrows, in the notation below.
Name the situation of each one: opener, standard (out of Stun), Stun window,
Ultimate. Write only the combos that the sources give. If the Agent has one
combo that is moved into the Stun window, say that, as canna does for
Remielle. Do not invent variants.

| Write | Means |
| --- | --- |
| `Basic` | Tap Basic Attack. `Basic ×3` means three taps |
| `Hold Basic` | Hold Basic Attack |
| `Special`, `EX` | Special Attack, EX Special Attack |
| `Hold Special`, `Hold EX` | Hold the Special button |
| `Ult` | Ultimate, at maximum Decibels |
| `Chain` | Choose this Agent at a Chain Attack prompt |
| `Cancel` | Cancel the next Chain Attack prompt, and stay on the current Agent |
| `(hold)`, `(release)` | Keep holding the button through the hit, or release it at once. Use these where manual mode changes the result |
| `Swap` | Switch to another Agent. `Swap → <name>` names the Agent |
| `Dodge`, `Perfect Dodge`, `Dodge Counter` | The dodge actions |
| `Defensive Assist`, `Quick Assist` | The assist actions |

Give the game's name for a skill once, in brackets, after its first use:
`Hold Basic (Rainbow's End)`.

**A button that changes with a state.** Some kits change what a button does
in a state. Ye Shunguang's Special in her Enlightened Mind state is the dive,
Soaring Light, Clean Exit or the finisher, depending on the step. Write the
button with the skill in brackets each time: `Special (Soaring Light)`. Add a
button map: a table with one row for each button and one column for each
state, under the systems overview.

### 6. Write for manual Chain Attack mode

Assume that the reader plays with manual Chain Attack mode on. In manual mode,
a held button stops the Chain Attack of the attack it holds.
`zenless-zone-zero/AGENTS.md` explains the mode and its traps.

- List the Agent's held skills. For each one, say what happens to the Chain
  Attack window when the player keeps holding, and when the player releases.
- For each Stun combo, mark where to stop, delay or cancel a Chain Attack.
- If manual mode changes a cost or a result, put it in a "Manual Chain
  Attacks" subsection with a table. Dialyn is the example: her "Get Lost!" is
  a held Basic. Held through the hit, it forces a window for 90 Positive
  Reviews. Released at once, it uses the Stun's own window for 60.
- **Check that the hold is safe.** Holding a button to stop a Chain Attack
  works only if the held button does not start another skill. Ye Shunguang's
  held Special in her state starts Soaring Light and spends all her points.
  For each step where the guide tells the player to hold, check what the held
  button does at that moment.
- If manual mode changes nothing for the Agent, leave the subsection out.

### 7. Add the details

These details separate correct play from good play. Look for each one in the
sources, and give it only when a source states it:

- swap timing, and the conditions on a swap-in skill;
- animation cancels, and attacks that finish after a swap. Prydwen says
  Miyabi's charged Shimotsuki still completes after a swap, which saves time;
- what to do in the Stun window, and what to save for it;
- how to manage Energy and Decibels;
- field time, and which teammate needs it more.

Mark a conditional detail as conditional, and name the condition. Prydwen
says Remielle's enhanced Basic "isn't always worth using in stun" in Abloom or
Vortex teams. canna says to put her whole burst in the Stun window. That is a
conflict: name both sides in the guide, and say which one it follows.

### 8. Keep the loop generic

Write the loop for any team that meets the Agent's generic needs. If one
named partner changes the loop, write that change in the partner's hard
synergy block, as [synergies.md](synergies.md) describes. Do not put it in the
loop, and do not repeat the whole loop in the block.

### 9. List the common mistakes

Write the mistakes as "do not" lines with the cost of each one. Take them from
the sources: Prydwen's cons and notes, the video's tips, and Reddit help
threads, where players describe what went wrong.

### 10. Check each step against the kit text

For each step and combo, check the numbers and the conditions against the
current kit text: resource counts, thresholds, cooldowns, durations. A step
that the kit text does not support is wrong, or comes from an older version.
Correct it, and record the conflict.

## Presentation

- Put the loop first, as a numbered list. Put the skill groups next, as a
  table. Put the combos after that.
- Use bold for the cue at the start of each step.
- Use one `> [!IMPORTANT]` alert for the rule that costs the most damage when
  it is broken. Do not use more than two alerts in the section.
- Keep the kit detail out of the loop. Put it in the systems overview, where
  the loop can link to it.
