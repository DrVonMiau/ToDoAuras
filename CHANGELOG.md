# ToDoAuras

## 1.8.1
- Shaman: Lightning Shield and Water Shield are now **one row**, like the weapon imbues.
  Either shield clears it, in any spec. When neither is up it names the one your spec
  uses (Water Shield for Restoration, Lightning Shield otherwise).
- Water Shield lost mid-fight now shows as expired too, counted from hits like Lightning
  Shield.
- Ticks per spec now really follow your spec. On Forever, the game's spec function doesn't
  follow a dual-spec swap; ToDoAuras now reads your talents instead (the talent column with
  the most points, in the active spec's talents). Ticks saved before this may have landed
  under the wrong spec, so they now count for every spec, except the Maelstrom Weapon x5
  alert, which goes back to its spec default (on for Enhancement only).

## 1.8.0
- Ticks are now saved **per spec**. With dual spec, each spec keeps its own list, and
  ToDoAuras switches when you swap. The settings window shows which spec you're editing.
  Ticks from before 1.8 still apply to every spec until you change them there.
- Shaman: the defaults follow your spec. Lightning Shield is ticked for Elemental and
  Enhancement, and the new **Water Shield** for Restoration. The Maelstrom Weapon x5 alert
  is on for Enhancement only. Earthliving Weapon counts as a weapon imbue.

## 1.7.3
- Lightning Shield lost mid-fight now reads "Lightning Shield expired" (red) instead of the
  yellow "may be gone". Counting charges has proved accurate in play.

## 1.7.2
- The Maelstrom Weapon bar is now a simple alert: a gold, gently pulsing **"Maelstrom Weapon
  x5"** with its icon, shown only at 5 stacks. In play, the game wouldn't light partial
  segments. The 5-stack part works, in combat too, so that is what stays. It still sits
  above your cast bar and moves on its own (*Move bar* or `/tda bar`).

## 1.7.1
- Fix: the Maelstrom Weapon bar only lit up at 5 stacks. Each segment is now its own layer
  that the game shows from that many stacks, so 1 to 4 stacks fill segment by segment.
- The bar now moves on its own, apart from the list. Use *Move bar* next to its checkbox in
  `/tda`, or type `/tda bar`, then drag it and lock it the same way.

## 1.7.0
- New for shamans: a **Maelstrom Weapon bar** above your cast bar. It has five segments that fill
  blue as stacks build, and the whole bar turns gold with a pulsing glow at 5. The game draws
  it itself, so it works in combat too, where Forever hides stacks from addons. It's
  hidden when you have no stacks. Untick it in `/tda`, and move it with *Move list*.

## 1.6.0
- Removed Maelstrom Weapon tracking. Forever hides stacks gained mid-fight from addons,
  and mid-fight is when a Maelstrom reminder matters. The `/tda stacks` command and the
  stack setting are gone with it.
- Lightning Shield's "may be gone" guess from 1.5.x stays. It was confirmed in play.

## 1.5.2
- Lightning Shield charge counting confirmed in play: every "may be gone" in a recorded
  fight matched the moment the shield faded.
- Maelstrom Weapon: removed the Lightning Bolt cast-time check, because Forever doesn't change
  the reported cast time. Stacks gained mid-fight can't be seen. A "ready" row from before
  the fight stays until you spend it.
- Fix: out of combat, a slow Healing Wave or Lightning Bolt no longer clears "ready" for a
  moment. The buff itself decides.

## 1.5.1
- Lightning Shield guess, fixed and tightened: ToDoAuras now counts the shield's charges.
  A hit uses one, at most every 3.5 seconds, which matches how the shield behaved in
  recorded fights. Out of combat it reads the real count. "May be gone" appears when the
  charges run out, or when a buff fades at the very moment of a hit with one charge left.
  This avoids 1.5.0's false alarm on a fresh shield.
- Maelstrom Weapon in combat: Forever sends no spell glow. Instead, ToDoAuras checks whether
  Lightning Bolt has become instant, which happens at full stacks.

## 1.5.0
- In combat, Forever hides all buff information from addons: names, IDs and lookups.
  ToDoAuras now works from what still comes through:
  - **Lightning Shield:** when the game reports that one of your buffs faded right after you
    were hit, and not because of a cast of yours, a yellow "Lightning Shield may be gone" row
    appears. Recasting clears it. After combat, the game's real answer replaces the guess.
  - **Maelstrom Weapon:** a "ready" row no longer disappears when combat starts. At full
    stacks the game makes Lightning Bolt glow on your bars, and ToDoAuras uses that glow to
    show "ready" mid-fight (if Forever sends it).

## 1.4.4
- In combat, ToDoAuras now asks the game about your buff by its ID: the one it saw before the
  fight. If the game answers, a buff lost mid-fight shows as expired at once. If the game
  hides that too, nothing changes. 1.4.2's removed-buff notices turned out to be hidden in
  combat.

## 1.4.3
- Fix: recasting a buff that can go on others (Thorns, Mark of the Wild, Fortitude, Arcane
  Intellect...) on yourself during combat now clears its "expired" row at once. Before, it
  stayed until combat ended. ToDoAuras checks who the spell went on. With no target, yourself
  or an enemy targeted, it went on you. Group versions (Gift of the Wild, Prayer of
  Fortitude, Arcane Brilliance...) always count.

## 1.4.2
- Fix: 1.4.1's combat-text check never fired on Forever. The game sends the messages under
  another name and hides which buff faded. ToDoAuras now remembers each tracked buff's
  ID and notices at once when the game removes that buff, even in combat. A recast that
  replaces the buff is not counted as a loss.
- `/tda log` also records buffs being added and removed, by ID.

## 1.4.1
- Faster in combat: ToDoAuras now listens to the game's floating combat text
  ("Lightning Shield fades", "+Lightning Shield"). A buff lost mid-fight shows as expired
  at once, and a regained one clears straight away, even while Forever hides buffs from
  addons in combat. Needs floating combat text for auras turned on (the default).

## 1.4.0
- Alignment: rows can be left-aligned, centred or right-aligned (icon on the right).
  Settings window or `/tda align left|center|right`.
- Fading: "expired" and "ready" rows can fade out after a set time (default: never).
  They come back when the item expires or gets ready again. Settings window or
  `/tda fade <seconds>` (0 = never).

## 1.3.1
- Fix: Maelstrom Weapon (and other procs not in the spellbook) showed no icon. Icons now come
  from the buff itself and are remembered per character.

## 1.3.0
- Settings window: `/tda` opens a movable window with everything to tick and tune
  (Escape closes it). Options → AddOns → ToDoAuras has a button to it.
- Fix: re-applying a weapon imbue or poison during combat clears its "expired" row right
  away, even when the game hides weapon enchants in combat. A second imbue cast fills a
  missing off-hand.
- `/tda log` records casts, what the game reports and row changes into the saved
  variables, to help hunt down bugs.

## 1.2.0
- Shaman: Maelstrom Weapon. A green row ("Maelstrom Weapon x5") when the stacks are ready,
  with "fades in Xs" when they're about to drop. Clears when you cast Lightning Bolt,
  Chain Lightning or a heal. Set the stack count in `/tda` or with `/tda stacks <n>`.
- `/tda debug` also shows stack counts.

## 1.1.1
- Fix: a buff could stay on the list as "expired" while it was active, mostly when
  recast during combat. Buffs are now also looked up by spell ID and recognised from
  your own casts, and an unconfirmed "not found" during combat is no longer trusted.
- `/tda debug` shows what the game reports for each tracked buff.

## 1.1.0
- Settings page (`/tda`): tick what to track per character, warning time, list size, move and reset.
- Modules for all classes: Warrior, Paladin, Hunter, Rogue, Priest, Mage, Warlock and Druid,
  next to Shaman.
- Group buffs count, for example Prayer of Fortitude or Greater Blessings.
- Rogue poisons tracked like shaman imbues, on both weapons.
- `/tda warn <seconds>` to change when rows appear.

## 1.0.0
- First release with the Shaman module: weapon imbue, Lightning Shield and totems.
