# Guides written: World of Warcraft

## Tanking macros

[`world-of-warcraft/tanking-macros.md`](tanking-macros.md)
— general tank macros that any class can adapt. Starts with a "spell on a
named mob, fall back to the current target, then swap back" macro, built on
`/focus`, `/targetexact` and `/target focus`, for Soothing the Territorial
Matriarch's Mother's Wrath in Den of Nalorakk. Also a mouseover variant and
the macro rules behind both. **Written 2026-10-03.** Add new tank macros
here; spec-only macros stay in that spec's guide.

Sources:

- Nether tooltips: Soothe (2908) and Mother's Wrath (1238053).
- <https://warcraft.wiki.gg/wiki/MACRO_targetexact> and
  <https://warcraft.wiki.gg/wiki/MACRO_focus>. Both pages are about 100 KB;
  strip the markup and search for "Usage".
- Warcraft Logs `Dispels` events with `filterExpression: "ability.id = 2908"`
  show every Soothe and what it removed, in `extraAbilityGameID`. That
  confirmed the mob and the Enrage name.
