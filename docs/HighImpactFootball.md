# High Impact Football

[Back to the main README](../README.md)

<img src="https://github.com/Gm0rk/Arcade-Midway-Y-Unit_MiSTer/blob/main/media/High_Impact_Football.png" width="400" alt="High Impact Football title screen"> <img src="https://github.com/Gm0rk/Arcade-Midway-Y-Unit_MiSTer/blob/main/media/High_Impact_Football2.png" width="400" alt="High Impact Football gameplay">

| | |
|---|---|
| Sets | hiimpact (rev LA5, main MRA); LA4, LA3, LA2, LA1, prototype 8.6 |
| ROM zip | `hiimpact.zip` (merged set) |
| Players | 4 (or 2 with the Players DIP switch) |
| Sound | CVSD board |

## Extra content

- **[Cheats](#cheats)** (Cheats menu): 6 cheats: infinite time for each of the four players and for the quarter, and Finish Quarter Now.
- **[Attract Sound](#attract-sound)** (Sound Options page: Original, Always On; Original by default): keeps the attract mode's sound playing; the game silences it after 6½ minutes. All six sets.
- **[Octopus Bookkeeping shortcut](#hidden-developer-menu-octopus-bookkeeping)** (Hidden Items, revisions LA1-LA5): the core plays the two switch combinations for you, in about 4 seconds, any time in attract mode. A message reports "code entered", "Not now: the code works in the attract mode" or "Code not taken: try again". The prototype has no menu and does not show the item. It follows the Players DIP switch (4 or 2 players).
- **Readable Coinage menu**: Coinage lists the USA settings so every one can be reached from the OSD, written short, for example "2C/1C - 4C/3C".
- **Coins 3 and 4** on the third and fourth controllers' Coin buttons.

The [core-wide extras](ExtraContent.md#core-wide-features) (CRT Adjust, CRT V-Size, Video Timing, DIP Switches, Service Mode and the rest) apply to every game.

## Cheats

The Cheats item in the OSD lists the cheats of the game; switch on as many as you like. A cheat of kind On works for as long as it is on; a cheat of kind Once acts one time, when you switch it on, and switching it off and on again repeats it. The cheats come from the MAME cheat collection ([credits](../README.md#cheat-credits)). They are off while a test menu is selected (Service Mode, the Test button or the Test Switch DIP) and come back when it is left. The core takes up to 16 cheat units and 4 one-shot writes at once (a cheat is one to 2 units), so with many cheats on at the same time the last ones are ignored.

| Menu name | MAME cheat | Kind | Not in |
|---|---|---|---|
| Finish Quarter Now | Finish Quarter Now! | Once | - |
| Infinite Quarter Time | same | On | - |
| P1 Infinite Time | same | On | - |
| P2 Infinite Time | same | On | - |
| P3 Infinite Time | same | On | - |
| P4 Infinite Time | same | On | - |

## Controls

| Input | Use |
|---|---|
| Stick | Move (8-way) |
| B1 | Action |
| Start / Coin | Players 1-4; the third and fourth controllers' Coin are coins 3 and 4 |
| Test, Pause | Service mode switch, pause |

The **Players** DIP switch (OSD, DIP Switches) sets a 4-player or 2-player
cabinet.

**Coinage** lists the USA settings: 1 Coin/1 Credit, 2 Coins/1 Credit,
2C/1C - 4C/3C (2 coins for 1 credit, 4 coins for 3), 2C/1C - 4C/4C, ECA and
Free Play. With **Country** at German or French the same positions give that
country's coin values, as on the operator's DIP switch chart.

## Attract Sound

In attract mode the game plays its sound, but only for a while: a counter in the
attract sequence runs out after 6½ minutes from power-up (8 minutes on the
prototype, in MAME) and from then on the game keeps quiet until it is started
again. The service menu's **ATTRACT MODE SOUNDS** adjustment can also turn the
sound off from the start.

**OSD → Sound Options → Attract Sound** (Original, Always On; Original by
default) keeps the sound playing. Always On changes two instructions of the
game's program as the CPU fetches them, the two places that switch the sound
off (the adjustment's, at the start of attract mode, and the counter's); each
stores "not off" instead. Original is the game as it was made. Nothing is
written to the ROM or the CMOS, and the sound during a game is the game's own
either way.

- **When to set it:** in the OSD at any time before the game goes quiet. If it
  has already gone quiet, Always On does not bring the sound back at once; a
  Reset does.
- **Checked in MAME 0.264**, at least 11 minutes of attract mode on each of the
  six sets: without the patch the sound commands stop at 6½ minutes (8 on the
  prototype), with it they continue to the end. Not yet tried on a MiSTer.
- The words are found in every set by their code (`tools/yunit_fmoves.py`,
  `attract_scan`).

## Hidden developer menu: Octopus Bookkeeping

Revisions LA1-LA5 hide a page of developer audits behind two switch
combinations. **OSD → Hidden Items → Octopus Bookkeeping** enters them for you
(about 4 seconds; leave the controls alone). Use it any time in attract mode,
before a game is started; with "Pause when OSD is open" it starts when the
OSD closes. A button turns the page. The prototype has no such menu.

A message says how it went: "Octopus Bookkeeping: code entered" when the
pages open, "Not now: the code works in the attract mode" during a game (the
code is not entered), and "Code not taken: try again" if they did not open.
The prototype does not show the item (Hidden Items is empty there).

By hand: hold P2 Down + P3 Up and press P3 Action for about a second; let go,
and within a second hold P2 Right + P3 Left and press P2 Action. Nothing else
may be pressed. With the Players DIP switch at 2: P1 Down + P2 Up + P2
Action, then P1 Right + P2 Left + P1 Action.
