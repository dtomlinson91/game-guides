# Researching builds, stat targets and teams

Each part of a guide has a best first source. None of them is the only
source. Prydwen has the data and the calculations. Reddit has what players
find in practice: which target matters first, what is reachable, and what goes
wrong. The videos explain how to play. Use all of them, and keep the kind of
evidence visible in the guide.

| Part | Start with | Then |
| --- | --- | --- |
| Drive Discs | Reddit, Prydwen `Build` tab | canna video, Game8 or Icy Veins as a cross-check |
| Stat targets | The kit text, then Prydwen "Best Endgame Stats" | Reddit build threads |
| Teams | Prydwen `Teams & Synergy` and ranked teams | Reddit, canna team test video |
| Synergies | The kit text of the Agent and of each partner, Prydwen ranked teams | Prydwen synergy notes, Reddit, videos. See [synergies.md](synergies.md) |
| How to play | canna video, Prydwen review | Reddit, other videos, the kit text as a check |

## Research questions

Write these questions down before you search. Answer each one in the guide,
or say that no source answered it.

**Drive Discs**

- Which 4-piece set is best, and what does its effect need: a condition, an
  uptime, a teammate?
- Which 2-piece sets work, and when is each one better? Prydwen states
  conditions such as "If her ATK needs are being met, then a 2-piece AP is
  best, otherwise fall back on ATK %".
- What main stat goes on Disc 4, 5 and 6? Do players agree with Prydwen?
- What is the substat priority, and where does it change?
- Is there a cheaper set for a player who has not farmed the best one?

**Stat targets**

- Which stats have a cap or a breakpoint in the kit text? Look for "up to a
  maximum of", "equal to X% of", "when CRIT Rate is", and Energy or Impact
  needs.
- What happens above each target: no gain, less gain, or a different
  benefit?
- Which target comes first when a player cannot reach all of them?
- What values do players reach with normal luck, with and without the
  signature W-Engine?

**How to play and manual Chain Attacks**

- Which of the Agent's skills are held? What does each one do to the Chain
  Attack window in manual mode, held and released?
- Does the Stun combo stop, delay or cancel a Chain Attack?
- Search the Agent's subreddit for `manual chain`. Players report traps
  there that no guide site mentions.

**Teams**

- What are the best teams in Shiyu Defense and in Deadly Assault, with usage
  and average score?
- What does each teammate add, and which slot can change?
- What is the best team for a player without the limited teammates?

**Synergies** (see [synergies.md](synergies.md))

- What does the Agent need from any teammate: a Specialty, an Attribute, an
  action such as an EX Special that applies an Anomaly?
- Which partners are hard synergies, which no other Agent of the same type can
  replace? What is the evidence?
- Does a hard synergy change how to play?
- Which teammates work badly, and under what condition?

## Stat targets come from the kit

Derive each target from the kit text first, and show the math in the guide.
A target with its reason lets the reader judge a build that is close.

- **Remielle, 4,000 ATK.** Her Additional Ability gives the squad 40% of her
  ATK with three Anomaly Agents, up to 1,600 ATK. 1,600 ÷ 0.40 = 4,000.
  Prydwen says that going above it "does not add meaningful damage".
- **Miyabi, 80% CRIT Rate.** Her Core Passive raises Frost Anomaly Buildup
  Rate by 100% of her CRIT Rate, up to 80%.

Then compare the target with Prydwen's "Best Endgame Stats" and with what
players report. Name any difference.

## Reddit

Reddit is the best source for player feedback on gear, stats and teams. Use
the `reddit-search` skill for the routes.

### Where to search

1. **The Agent's subreddit.** Find it with a community search for the name.
   The naming has no fixed pattern (see `zenless-zone-zero/AGENTS.md`). An
   Agent can have more than one subreddit. Remielle has `r/Remielle_Mains`
   (9.0k) and `r/RamielMainsZZZ` (6.7k), which was made under her leak-era
   name and now points readers to the first. Use the larger one, and say which.
2. **`r/ZenlessZoneZero` and `r/ZZZ_Official`**, with the Agent's name and one
   other word.
3. **`r/ZZZ_Discussion`**, for longer text posts.
4. **For manual Chain Attacks, search the main subreddits too.** For both
   Yixuan and Ye Shunguang, `manual chain` in their own subreddits found
   nothing. The one useful thread was in `r/ZenlessZoneZero`, found with
   `<name> manual`. Search `r/ZenlessZoneZero` and `r/ZZZ_Discussion` for
   `<name> manual`. If no source covers the Agent, apply the general rule in
   `zenless-zone-zero/AGENTS.md`, and say in the guide that no source tested
   it.

### What to search for

Search each subreddit with `sort=top` and `t=all`. Use one or two words:

| Topic | Queries |
| --- | --- |
| Drive Discs | `build`, `discs`, the set name |
| Stat targets | the stat name, for example `AP`, `crit`, `impact`, `energy` |
| Teams | `team`, a teammate's name |
| How to play | `rotation`, `combo`, `how to play`, `tips`, `manual chain` |

### How to read the threads

- Read the threads with the most comments first. A thread with 25 replies
  shows a view. A thread with 0 replies shows nothing.
- Read the full text of each chosen thread. Do not filter a thread down to
  regex-matched lines or a short character slice: that misses teammate Drive
  Discs, Bangboo notes, and rotation advice written in other words.
- Count what the replies agree on, and write the count: "8 replies put
  4,000 ATK first, and 1 preferred more AP". Do not write "players agree"
  from one reply.
- "Rate my build" threads show the stats that players reach. The build itself
  is in a screenshot, which the scrape cannot read. Use the numbers that the
  post or the replies write out.
- Note each debate and both sides. In the Remielle example below, Prydwen and
  most players disagree on Disc 4.
- Check each number against the kit text or Prydwen before the guide uses it.

### What Reddit found for Remielle

The thread "Is my AP too low?" (`r/Remielle_Mains`, 25 comments, July 2026)
compared ATK% against Anomaly Proficiency (AP) on Disc 4:

- 8 replies put 4,000 ATK first, because it maxes her team ATK buff. 1 reply
  preferred more AP.
- Replies gave ranges from 370 to 460 AP as enough, with more AP as a
  min-max goal.
- Prydwen puts AP on Disc 4. 2 replies advise ATK% on Disc 4 until the
  substats can reach 4,000 ATK with AP on Disc 4.
- One reply says the in-game build rank is not a good measure for Anomaly
  Agents.

None of this is on Prydwen. It is the kind of detail a guide needs.

## Prydwen

- **Team names.** A plaintext scrape loses the Agent names of the ranked
  teams. Use the ZenRows `css_extractor` with
  `{"alts":"div[class*=team] img[alt]@alt","rank":"div.team-header, .team-rank, .rank"}`. The `rank` list
  can start with "Team #1" to "Team #4" (Prydwen's own picks), then gives the
  Shiyu Defense ranks, then the Deadly Assault ranks. The `alts` list gives
  the picks first, with a different number of names each, then four names for
  each ranked team: three Agents and a Bangboo. **The picks can be absent.**
  Yixuan's and Ye Shunguang's pages had none. If the `alts` count is 4 times
  the number of "Rank" entries, there are no picks. Check the count before
  you pair them.
- **W-Engine and Drive Disc names** are images too. Use
  `{"engines":"div[class*=engine] img[alt]@alt"}` for the W-Engines, in the
  order of the build tab. For the set names, one worker used
  `{"alts":"img[alt]@alt"}`, which lists every image name on the page.
- **Attribute, Specialty and Faction** of any Agent, without the whole page:
  use the `css_extractor` `{"intro":"div[class*=intro]"}`. The result is one
  sentence, for example "Velina is an rank character with the Wind attribute
  who belongs to the Anomaly Specialty". The rank is an image, so it is
  missing from the sentence.
- **Update tracker.** Read the dates of the review, the build and the teams.
  For Remielle on 2026-12-16 all three were from Patch 3.1.
- **Average scores** have a second column for M2. Say which column the guide
  uses.

## Videos

- Use the newest canna guide and the newest team test video for the Agent.
  See step 4 of `SKILL.md`.
- If canna has no guide, search with the `youtube` skill:
  `.agents/skills/youtube/scripts/search.sh "<name> guide zenless zone zero"`,
  once by relevance and once with `--since year`. Run `video-info.sh` on the
  candidates, and choose with the rules in its `references/choosing-videos.md`.
  Compare the upload date with the patch of the Agent's last buff or new
  teammate. Skip a result whose title does not name the Agent: search results
  include other videos. For Remielle, the search found guides by Rivyn Elowen
  (188k views), koseoh (225k) and The Sacred Spear (126k). Prydwen credits
  Rivyn Elowen for its calculations, so a Rivyn Elowen video is not
  independent of Prydwen.
- `fetch-captions.sh` works for any video ID, not only canna's.

### Auto-caption names

Auto-captions write game names as similar words. Map each one with Prydwen's
agent list before you use it. Examples from canna's Remielle guide:

| Caption | Name |
| --- | --- |
| Ramiel | Remielle (her leak-era name) |
| Verena | Velina |
| Arya | Aria |
| Premia | Promeia |
| days | Daze |
| Seagreed, Cigreed, Secret, Seegrid | Sigrid |
| Dylane, Dilyan, Dailin, Dialin, Dylan, Dalian, Dailan | Dialyn |
| Ishwin, Ishwen, Ewen, Ewin, Eshwen, Ishwan, Iswen | Yixuan |
| Yasha Ghuang, Yashang Huang, Yae Sakura, Yishin Guang, Yin Guang, Ye Xuan Guang | Ye Shunguang |
| Xiao, Shao, Jiao | Zhao |
| Suna, Sona, Cyna | Sunna |
| Ashra, Ashao | Astra Yao |
| Jafufu, Jiefufu, Jefufu, Jofufu | Ju Fufu |
| Pinhoo, Paninu, Penhu | Pan Yinhu |
| Pulcra, Pulkra | Pulchra |
| Lyon, Lycan | Lycaon |
| Shu, Shoe | Shiyu (Defense) |
| decibb | Decibels |
| Thunder Light | Sunderlight |
| Pu-erh Electro | Puffer Electro |
| nice extolment | Knight's Extolment |
| Astrovoice | Astral Voice |
| Eltrada, Eldrada, Eldreta, Eldrida, Aldred, Aldredge | Eldreda (Sunbringer) |
| Lindwurm, Lind Wyrn, Linvern, Lin Thorne | Lindverne (Sunbringer) |
| Drossina, Jusina, Justina, Tristina | Dracaene (Sunbringer) |
| Witchfire | Wishfire |
| Flygorder | Flag Order |
| Amber Marks | Embermark |
| midnight sun | Eternal Day |
| Clara, Clarent | Claret |
| Caddy Luck | Catty Luck |
| Thorn Rose | Thorned Rose |

Names from the videos on Enigma of the Labyrinth, the extraction mode:

| Caption | Name |
| --- | --- |
| Beagle, Bago, Biegel, Ba'al, Big Go | Bagel (Operation Bagel) |
| Pyros, Pyrous, Pyro, Pero, Parvati | Pyrois |
| Uli Dem, Ulidem, Old Dim, Oledim, Eulalia, yulidim, Eulogy | Ulidim (the Hound) |
| Eos | Eous |
| Joyce | Joyous |
| Faith into | Phaethon |
| Janice, Jana Solution | Janus (Illusion) |
| Popcorn Hollow | Papago Hollow |
| Omon, Oman | Omond (Research Station) |
| Port May hub, Porceley Hub, Porceloy hub, porcelain hub | Porcelloy Hub |
| Bougie | Boojee |
| Boo Rigid, Boo Rigite | Boorigitte |
| Diada, D Ada | D. Ata |
| Doppelganger Bob | Doppelganger - Starlight - Billy |
| golden bamboo, golden Bane Boot, golden bangles | Golden Bangboo |
| ban bamboo | Bangboo |
| Thrakian | Thracian (Break) |
| Reaver vessel, river vessel | Reverb Vessel |
| ear coins | Gear Coins |
| Sissia | Cissia |
| Bitcoins | Bid Coins |
| Last Voyage | Lost Void |
| Zen rack | Z-rank |
| Wengen | W-Engine |

The `SOURCES.md` section of each guide lists more names from its videos.
