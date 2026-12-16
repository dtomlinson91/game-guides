# Writing the synergies section

The guide is generic: a reader must be able to use it with the Agents they
own. So the guide keeps two kinds of synergy apart.

| Kind | Meaning | Where it goes |
| --- | --- | --- |
| Generic | A need that any Agent with a given role, Specialty, Attribute or action can meet, for example "a teammate whose EX Special applies an Anomaly" | A table under "What <Agent> needs from the team" |
| Hard | An interaction with one named Agent that another Agent of the same type cannot copy | Its own `###` block, one for each partner, marked so that a reader sees at once that it needs that Agent |

The how-to-play section stays generic. A hard synergy that changes the loop
goes in its block, not in the loop.

## Sort each synergy

Ask one question: **can another Agent of the same Specialty or Attribute
replace the partner and keep the effect?**

- **Yes:** the synergy is generic. Write the need, and give the partner only
  as an example.
- **No:** the synergy is hard. It names the partner, or it uses a mechanic
  that only the partner has.
- **Not sure:** look at the ranked teams. A partner that fills one slot in
  almost every ranked team, while the other slot changes, is a hard synergy.
- **Only a few named Agents have the mechanic.** Ye Shunguang gains points
  from any teammate's Ether Veil, and only a few Agents have one: Sunna, Zhao,
  Lucia and Cissia. No other Agent of the same Specialty can copy it, but the
  partners can replace each other. Put the need in the generic table and name
  every Agent that meets it. Then give a hard synergy block to each partner
  whose kit adds more than the shared mechanic, or who holds a fixed slot in
  the ranked teams.

### The Remielle example

Prydwen's ranked teams for Remielle on 2026-12-16 (20 teams, 10 in each
mode):

- **Velina** was in 10 of 10 Shiyu Defense teams and 8 of 10 Deadly Assault
  teams. Prydwen calls her "an indispensable partner" and "the one unit that
  enables Remielle to do as well as she does". This is a hard synergy.
- **The third slot** held ten different Agents across the 20 teams: Phoenix,
  Aria, Burnice, Promeia, Jane Doe, Yanagi, Vivian, Grace, Alice and Miyabi.
  This is a generic synergy: the slot needs an Anomaly Agent. Her
  Additional Ability gives the squad 40% of her ATK with three Anomaly Agents,
  and 12% with two. Remielle and Velina are both Anomaly Agents, so the third
  slot decides between 40% and 12%.
- **Agents that keep working during her long animations** fit better. Prydwen
  names Burnice (Afterburns) and Vivian (Ablooms). This is generic: it is about
  off-field damage, not about one Agent.
- **Jane Doe** is a poor fit at low Mindscapes. Remielle's Luminize damage
  does not benefit from Jane's Core Passive CRIT effect, and her long
  animations make Jane's W-Engine harder to keep up. Prydwen adds that at M2
  or higher Jane's damage is high enough that this does not matter. Mark this
  as conditional.

## Research

Find synergies in these places:

1. **The Agent's own kit text.** The Additional Ability names its condition,
   for example "When another character in your squad is a Support character
   or shares the same faction". The Core Passive names the actions of a
   teammate that it uses, for example "When any squad member triggers
   Disorder". These are generic synergies.
2. **Prydwen's `Teams & Synergy` tab.** It names partners and gives reasons.
   Sort each one with the question above.
3. **Prydwen's ranked teams.** Count how often each partner appears. See the
   CSS extractor in [research.md](research.md#prydwen).
4. **The partner's kit text.** For each hard synergy, read the partner's
   Prydwen page. The guide must explain the interaction from both kits, with
   numbers.
5. **The canna team test video**, and the team chapters of the guide video.
6. **Reddit team threads.** Search the Agent's subreddit for `team` and for
   each partner's name.

For each synergy, answer:

- What does the partner do, and which part of the Agent's kit does it feed?
- Is it generic or hard?
- Does it change how to play: the order of actions, the swap timing, or what
  to save for the Stun window?
- What is the closest replacement, and what is lost without it?

## Write the generic synergies

Use a table. The first column is the need, not an Agent.

```markdown
### What Remielle needs from the team

| Need | Why | Agents that meet it |
| --- | --- | --- |
| Two more Anomaly Agents | Her team ATK buff is 40% of her ATK with three Anomaly Agents, 12% with two [3] | Any Anomaly Agent. Aria, Promeia and Burnice are the strongest [3] |
| High Anomaly buildup | Each Anomaly makes a Voidflare, and three Voidflares let her swap in [3] | Aria, Promeia |
| Damage that continues during her animations | Her burst animations are long [3] | Burnice (Afterburns), Vivian (Ablooms) [3] |
```

Generic synergies can also be about actions, for example "a teammate's EX
Special that applies an Anomaly fills a Voidflare without a swap". Write
these as needs, with the action in the first column.

## Write each hard synergy

Give each one its own `###` block under `## Synergies`, in this form:

```markdown
### Hard synergy: Velina

> [!NOTE]
> **Only with Velina.** The rest of this guide works without her.

- **Why it works:** <the interaction, from both kits, with numbers and
  citations>
- **How play changes:** <the change to the loop, as steps or a combo. "No
  change" is a valid answer>
- **Evidence:** <for example: in 10 of 10 Shiyu Defense teams and 8 of 10
  Deadly Assault teams on Prydwen on 2026-12-16 [3]>
- **Without Velina:** <the closest replacement, and what is lost>
```

- Put the strongest hard synergy first.
- List the hard synergies in the quick-reference table too, with a link to
  each block.
- If the Agent has no hard synergy, say so in one line. Do not promote a
  generic synergy to fill the space.

## Write the poor fits

Under `### Poor fits`, write one line for each Agent or kind of Agent that
works badly with the Agent, with the reason and any condition. Use the same
generic or hard test.
