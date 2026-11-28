# Super High Impact

[Back to the main README](../README.md)

<img src="https://github.com/Gm0rk/Arcade-Midway-Y-Unit_MiSTer/blob/main/media/Super_High_Impact_Football.png" width="400" alt="Super High Impact title screen"> | <img src="https://github.com/Gm0rk/Arcade-Midway-Y-Unit_MiSTer/blob/main/media/Super_High_Impact_Football_2.png" width="400" alt="Super High Impact gameplay"> 

| | |
|---|---|
| Sets | shimpact (rev LA2, main MRA); LA1, prototypes 6.0, 5.0, 4.0 |
| ROM zip | `shimpact.zip` (merged set) |
| Players | 4 (or 2 with the Players DIP switch) |
| Sound | CVSD board |

## Extra content

- **[Cheats](#cheats)** (Cheats menu): 6 cheats: infinite time for each of the four players and for the quarter, and End Quarter Now.
- **[Attract Sound](#attract-sound)** (Sound Options page: Original, Always On; Original by default): keeps the attract mode's sound playing; the game silences it after 3 minutes. Revisions LA2 and LA1 and prototype 6.0; prototypes 4.0 and 5.0 do not show the page.
- **[Octopus Bookkeeping shortcut](#hidden-developer-menu-octopus-bookkeeping)** (Hidden Items, revisions LA2 and LA1): the core plays the 27-press code for you, in about 3 seconds. The game accepts it only while attract mode shows HIGHEST PAID SUPERSTARS, so the core says "Not now" at any other time instead of spoiling the code. The prototypes have no menu and do not show the item.
- **Readable Coinage menu**: the USA settings, so all six can be reached from the OSD, written short.
- **Coins 3 and 4** on the third and fourth controllers' Coin buttons.

The [core-wide extras](ExtraContent.md#core-wide-features) (CRT Adjust, CRT V-Size, Video Timing, DIP Switches, Service Mode and the rest) apply to every game.

## Cheats

The Cheats item in the OSD lists the cheats of the game; switch on as many as you like. A cheat of kind On works for as long as it is on; a cheat of kind Once acts one time, when you switch it on, and switching it off and on again repeats it. The cheats come from the MAME cheat collection ([credits](../README.md#cheat-credits)). They are off while a test menu is selected (Service Mode, the Test button or the Test Switch DIP) and come back when it is left. The core takes up to 16 cheat units and 4 one-shot writes at once (a cheat is one to 2 units), so with many cheats on at the same time the last ones are ignored.

| Menu name | MAME cheat | Kind | Not in |
|---|---|---|---|
| End Quarter Now | End Quarter Now! | Once | - |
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
cabinet. **Coinage** lists the USA settings: 1 Coin/1 Credit, 2 Coins/1
Credit, 2C/1C - 4C/3C (2 coins for 1 credit, 4 coins for 3), 2C/1C - 4C/4C,
ECA and Free Play. With **Country** at German or French the same positions
give that country's coin values, as on the operator's DIP switch chart.

## Attract Sound

In attract mode the game plays its sound, but only for a while: a counter in the
attract sequence runs out after 3 minutes from power-up (in MAME) and from then
on the game keeps quiet until it is started again. The service menu's
**ATTRACT MODE SOUNDS** adjustment can also turn the sound off from the start.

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
- **Checked in MAME 0.264**, 7½ minutes of attract mode on revisions LA2 and LA1
  and prototype 6.0: without the patch the sound commands stop at 3 minutes,
  with it they continue to the end. Not yet tried on a MiSTer.
- **Prototypes 4.0 and 5.0** do not show the page. Prototype 5.0 never silences
  its sound by itself (15 minutes in MAME, with and without the patch), and
  prototype 4.0 hangs after its first demo screen in MAME, so the patch could not
  be checked there.

## Hidden developer menu: Octopus Bookkeeping

Revisions LA2 and LA1 hide a page of developer audits behind a 27-press code.
**OSD → Hidden Items → Octopus Bookkeeping** enters it for you (about 3 seconds;
leave the controls alone). The game only accepts it while attract mode shows
**HIGHEST PAID SUPERSTARS** (about 8 seconds, roughly half a minute into each
attract cycle), so select it while that screen is up; with "Pause when OSD is
open" it starts when the OSD closes. The prototypes have no such menu.

A message says how it went: "Octopus Bookkeeping: code entered" when the
page opens, "Not now: the code works while the attract mode shows HIGHEST
PAID SUPERSTARS" at any other time (the code is not entered), "Code not
taken: try again" if the page did not open (the screen changed while the
code played). The prototypes do not show the item (Hidden Items is empty
there).

By hand: press the Action buttons of P2 (0) and P3 (1) in the order
`0 0 0 0 0 1 1 1 1 1 1 1 1 1 1 0 0 1 0 0 1 1 1 0 0 0 0`, each press within
about a quarter of a second of the last; with the Players DIP switch at 2,
use P1 (0) and P2 (1).
