# Mortal Kombat

[Back to the main README](../README.md)

<img src="https://github.com/Gm0rk/Arcade-Midway-Y-Unit_MiSTer/blob/main/media/Mortal_Kombat.png" width="400" alt="Mortal Kombat title screen"> <img src="https://github.com/Gm0rk/Arcade-Midway-Y-Unit_MiSTer/blob/main/media/Mortal_Kombat_2.png" width="400" alt="Mortal Kombat gameplay">

| | |
|---|---|
| Sets | mkla4 (rev 4.0, main MRA); rev 3.0, 2.0, 1.0; prototypes 9.0, 8.0, 4.0; Turbo 3.0 / 3.1, Nifty Kombo / Nifty Kombo 666 and Reptile Man hacks; the Victor bootleg of rev 3.0; the four Yawdim bootlegs |
| ROM zip | `mk.zip` (MAME's merged Mortal Kombat set) |
| Players | 2 |
| Sound | ADPCM board (the Yawdim bootlegs: a Z80 with an OKI M6295) |

## Extra content

Mortal Kombat has the most extras: eight OSD features and its own button layout.

- **[Cheats](#cheats)** (Cheats menu): 23 cheats, among them infinite energy, one button fatalities, hit anywhere, no blocking, single round matches and Reptile's clues. They are the T-Unit game's, found in each Y-Unit ROM by matching the code.
- **[Auto Finishing Moves](#auto-finishing-moves)** (main page): pick a fighter's fatality, and the core enters it on the round winner's controls at the next FINISH HIM, for either player. The distance is measured the way the game does it, from the fighters' centres. Messages say when the fighter is too far or too close, the move waits for another fighter's FINISH HIM, FINISH HIM is over, the move was not taken, or it was cleared. **Clear the set move** drops it. The core does not type the combination: it has the game's own test of it answer yes while the move plays and taps only the move's key.
- **[Move List](#move-list)** (Off, On): a reference window over the dimmed title screen with each fighter's special moves, fatality and the distance it needs, and The Pit's uppercut in the footer. With the OSD closed, Left or Right turns to the other page. The game waits while it shows.
- **[Fixed AI Difficulty](#fixed-ai-difficulty)** (main page: Off, 0 to 9; Off by default): holds the CPU opponent at one of the game's ten levels, 0 (easiest) to 9, from the first fight to the last, as the Fixed AI Difficulty of Mortal Kombat: Legacy Kollection does. Off is the game's own curve, which starts easy and gets harder with every match you win. Set it in the OSD before you press Start to begin a game; the attract mode's demo fights keep the game's own level. Shang Tsung follows it like any fighter; Goro much less (see [Fixed AI Difficulty](#fixed-ai-difficulty)).
- **[Attract Sound](#attract-sound)** (Sound Options page: Original, Always On; Original by default): keeps the attract mode's sound playing; the game silences it after about 7½ minutes. Every set.
- **ADPCM Tempo** (Sound Options page: Original, MAME; Original by default): the music on the ADPCM sound board. Original holds the YM2151's interrupt line 2.2 µs, so no tick of the music is lost, and runs the YM2151 0.758 % (13 cents) above the board's nominal clock, as measured on a real board; MAME is the nominal clock with the interrupt passed straight through, as MAME plays it, about 6 % slower and 13 cents lower. See [Extra content](ExtraContent.md#sound). Every set but the four Yawdim bootlegs, which have their own Z80 sound board.
- **[EJB Menu shortcut](#hidden-developer-menu-ejb-menu)** (Hidden Items, every revision except prototype 4.0): plays the 27-press code on the two Block buttons in about 3 seconds, for diagnostics, audits, enter initials and character endings. The game takes the code only in attract mode, not during a game or the game-over screens that follow it. Start 1 and 2 are held released while it plays so a Start press cannot spoil it. Messages report the result.
- **[Reptile on demand](#reptile)** (Hidden Items, rev 3.0, rev 4.0, the Turbo hacks, the Victor bootleg and the Yawdim bootlegs): Reptile Fight Next and Moon Silhouettes Always (the Cheats menu has Always have Reptile Clues). The core changes a few of the game's instructions as the CPU fetches them; nothing is written to the ROM or the CMOS.
- **Button layout**: High Punch, Low Punch, High Kick, Low Kick, Block, then Start, Coin, Test, Pause. The board's second Block input stays unused, as the cabinet has one block button per player.
- **Coin 3** on the third controller's Coin button.

The [core-wide extras](ExtraContent.md#core-wide-features) (CRT Adjust, CRT V-Size, Video Timing, DIP Switches, Service Mode and the rest) apply to every game.

The game draws a few stray pixels in the first line of the picture: at the left of the title screen, and a couple that blink during a fight. A cabinet's overscan hides them; on HDMI, turn on [HDMI Top Row Pixel Fix](ExtraContent.md#video-output) in Video Settings to hide that line (the analog output does not change).

## Cheats

The Cheats item in the OSD lists the cheats of the game; switch on as many as you like. A cheat of kind On works for as long as it is on; a cheat of kind Once acts one time, when you switch it on, and switching it off and on again repeats it. The cheats come from the MAME cheat collection ([credits](../README.md#cheat-credits)). They are off while a test menu is selected (Service Mode, the Test button or the Test Switch DIP) and come back when it is left. The core takes up to 16 cheat units and 4 one-shot writes at once (a cheat is one to 7 units), so with many cheats on at the same time the last ones are ignored.

| Menu name | MAME cheat | Kind | Not in |
|---|---|---|---|
| Always Get Fatality Bonus | same | On | The two Nifty Kombo hacks, prototypes 8.0 and 9.0, rev 1.0, rev 2.0, prototype 4.0 |
| Always have Reptile Clues | same | On | The two Nifty Kombo hacks, prototypes 8.0 and 9.0, rev 1.0, rev 2.0, prototype 4.0, the Reptile Man hack |
| Always Secret Game Over | Always have Secret Game Over Screen | On | The two Nifty Kombo hacks, prototypes 8.0 and 9.0, prototype 4.0 |
| Attract Mode Volume Never | Attract Mode Volume Never Decreases | On | The two Nifty Kombo hacks, prototypes 8.0 and 9.0, rev 1.0, rev 2.0, prototype 4.0 |
| Bloody Floors | same | On | The two Nifty Kombo hacks, prototypes 8.0 and 9.0, rev 1.0, prototype 4.0 |
| Break Test Your Might | Always Break Test Your Might Challenge Object | On | Prototype 4.0 |
| CPU Performs Fatalities | CPU always finishes with a Fatality | On | The two Nifty Kombo hacks, prototypes 8.0 and 9.0, rev 1.0, rev 2.0, prototype 4.0 |
| CPU Players Won't Block | CPU Players Don't Avoid or Block Your Attacks | On | - |
| Disable Blocking | Disable Blocking Both Players | On | - |
| Enable 1-Round Matches | Enable Single Round Matches | On | - |
| Get Double Flawless Bonus | same | On | - |
| Hit Anywhere (P1 + P2) | Hit Anywhere (Both Players) | On | - |
| I Am Reptile. Find Me! | Restore I Am Reptile. Find Me! Clue | On | The two Nifty Kombo hacks, prototypes 8.0 and 9.0, rev 1.0, rev 2.0, prototype 4.0 |
| Infinite Fatality Time | same | On | The four Yawdim bootlegs, the two Turbo hacks, the two Nifty Kombo hacks, prototypes 8.0 and 9.0, rev 3.0 and the Victor bootleg, rev 1.0, rev 2.0, prototype 4.0 |
| Infinite Time | same | On | - |
| One Button Fatalities | same | On | The four Yawdim bootlegs, the two Turbo hacks, the two Nifty Kombo hacks, prototypes 8.0 and 9.0, rev 3.0 and the Victor bootleg, rev 1.0, rev 2.0, prototype 4.0 |
| P1 Drain All Energy Now! | same | Once | - |
| P1 Infinite Energy | same | On | - |
| P2 Drain All Energy Now! | same | Once | - |
| P2 Infinite Energy | same | On | - |
| Pit Bottom in Lineup | Pit Bottom Included In Stage Lineup | On | The two Nifty Kombo hacks, prototypes 8.0 and 9.0, rev 1.0, prototype 4.0 |
| Single Opponent Endurance | Enable Single Opponent Endurance Matches | On | The four Yawdim bootlegs, the two Turbo hacks, the two Nifty Kombo hacks, prototypes 8.0 and 9.0, rev 3.0 and the Victor bootleg, rev 1.0, rev 2.0, prototype 4.0 |
| View Ending after 1P Win | Defeat Any CPU Opponent To View Ending | On | The two Nifty Kombo hacks, prototypes 8.0 and 9.0, rev 1.0, rev 2.0, prototype 4.0 |

These are the cheats of the T-Unit game (rev 5.0 in the collection). Most of them change an instruction of the program ROM, so each was found in every Y-Unit ROM by matching the code around it; a cheat is offered in a set only where that code matched and held the same original instruction, which is why the older revisions and prototypes have fewer. The energy, drain and flawless cheats use the RAM variables the core already knows for each set. The core changes the instruction only as the CPU fetches it, so the ROM checksums see the ROM unchanged. They are placed by code matching and have not been played on hardware yet. Night Mode, in the T-Unit file, is not offered: its code is not in the Y-Unit ROMs. Always have Reptile Clues makes Reptile drop in with a hint before every round; it is in the sets that have Reptile, and the Reptile Man hack already has it on. While it is on the game also clears its audits (the EJB Menu's bookkeeping) before every round, as it does when Reptile shows up by himself, so leave it off if you want to keep them. P2 Drain All Energy Now! sets the energy only: the T-Unit cheat also writes a second value that has no known place in the Y-Unit game.

## Controls

| Input | Use |
|---|---|
| Stick | Move (8-way) |
| B1 | High Punch |
| B2 | Low Punch |
| B3 | High Kick |
| B4 | Low Kick |
| B5 | Block |
| Start / Coin | Players 1-2; the third controller's Coin is coin 3 |
| Test, Pause | Service mode switch, pause |

The cabinet has one block button per player; the board's second block input
("Block 2" in MAME) is not used.

## Auto Finishing Moves

**OSD → Auto Finishing Moves** lists each fighter's fatality. Pick the
fighter in **Fighter**, then the move: the core enters
it for you at the next FINISH HIM that fighter wins (either player), on the
winner's controls. Each line shows the distance the fighters must be apart,
in the Move List's words: Close, Sweep, Jump ("Close-sweep" is Close to sweep,
"Anywhere" has no limit; the pixel windows are in the table below). Stand at that distance; the core says
when you are too far or too close and waits while you step in or out, then takes
the controls for about a second (your own are ignored meanwhile). A move set
before FINISH HIM, or at another fighter's FINISH HIM, waits for the right one;
it is used once. **Clear the set move** drops it.

The core does not type the combination. Each fighter's fatality has a
handler in the game that asks its joystick matcher whether the combination
was entered and skips the move when it was not. While the move plays, the
core turns that one test round (one bit of the handler's jump instruction,
as the CPU reads it), so the handler goes on as if the combination had been
entered, and the core only taps the move's own key (the **Key tapped**
column), up to five times, until the game starts the fatality. The game
still does its own checks: FINISH HIM, the distance, the loser dizzy and the
winner standing, so a move at the wrong moment is refused like a mistyped
combination. The turned-round test is on only while the move plays and only
for that one word of the program, so the rest of the game (the ROM checks
included) sees the original program. The core knows the game took the move
when the game writes its finish flag; a value the flag kept from an earlier
fatality does not count. The seven handlers are found in every
revision's program (all 17 Mortal Kombat sets); a set without them would
get the combination typed instead.

How far it was checked: the game's own side of this, in MAME 0.264, on all 17
sets (the Reptile Man hack with the three program patches its MRA makes, which
it needs to start) and every fighter as player 1, and as player 2 on rev 4.0
(all seven fighters) and rev 3.0 (six of them). Each fight was played to FINISH HIM, then the same moment was
replayed three ways: with the test turned round and the key tapped, the game took
the move on the first tap; with the same taps and no turned-round test, it did
not; and 8 pixels beyond the distance window it still refused the move (except
Liu Kang's and Sonya's, which have no far limit). The core's side, the move
player that turns the test round and taps, was run in simulation for all 17
sets, both players.

On a MiSTer, Johnny Cage's fatality plays on the original revisions, the Turbo hacks,
the Yawdim and Victor bootlegs and the Reptile Man hack. It does not play yet on
prototype 9.0 and the Nifty Kombo hacks: Johnny Cage punches the opponent and the
game counts the move, but the fatality animation does not start. Johnny Cage is the
fighter tested on those sets: the other fighters, and prototypes 8.0 and 4.0, are not
known to work.

| Fighter | Move | Command | Key tapped | Distance |
|---|---|---|---|---|
| Johnny Cage | Decapitation | F F F HP | High Punch | close (up to 70) |
| Kano | Heart Rip | B D F LP | Low Punch | close (up to 102) |
| Sub-Zero | Spine Rip | F D F HP | High Punch | close (up to 99) |
| Sonya | Kiss of Death | F F B B BL | Block | any |
| Raiden | Electrocution | F B B B HP | High Punch | 74-134 |
| Liu Kang | Cartwheel | D B U F D | Down | any |
| Scorpion | Fire Breath | (BL) U U | Up | 119-158 |

The Pit is not entered for you: on that stage an uppercut (D+HP) up close does it (the Move List's footer says so).

The Command column is the game's own combination (the one you would enter by
hand); the core taps only the key in the next column. Commands are for a
fighter facing right: F and B are toward and away from the opponent, (BL)
means Block held over the directions. Distances are between
the two fighters' centres, in pixels of the 400-pixel-wide picture; standing
as close as possible is about 62. They are the game's own limits (checked on
every revision) less 2 pixels.

Messages (shown after the OSD closes):

| Message | |
|---|---|
| Finishing move set: it plays at the next FINISH HIM | Set outside FINISH HIM |
| Not this fighter's FINISH HIM: the move waits for a later one | Set while another fighter is finishing |
| Too far: step closer / Too close: step back | The distance is outside the move's window |
| FINISH HIM is over: the move waits for the next one | FINISH HIM ended before the move could start |
| Move not taken | The game did not take it (the opponent was hit, the distance changed); shown for a set without direct data (an MRA of an earlier build) |
| Not taken: the game never ran the fatality handler | Direct move: the core never saw the game read the handler's jump (the game was not at that point, or the address is wrong) |
| Not taken: the site is not a jump (bad ROM data) | Direct move: the word the core watches is not a jump instruction (a wrong address in the MRA) |
| Not taken: the game ran the handler but refused it | Direct move: the jump was turned round and the game still said no (the distance, or another of its checks) |
| Finishing move cleared | After Clear the set move |

## Move List

**OSD → Move List** (Off, On) shows the move list over the game, on the
title screen dimmed: page 1 has Johnny Cage to Sonya, page 2 Raiden to
Scorpion (the select screen's order). Each fighter has the special moves and
the fatality with the distance it needs; The Pit's uppercut, the same for
all, is at the bottom. **Close the OSD** to see the page in full screen, and
press **Left or Right** on either controller to turn to the other page (the
d-pad steers the OSD while it is open, so the pages turn only with it
closed). The list starts on page 1 each time it is switched On. The game
waits while it is on; open the OSD and set Move List to **Off** to play on.
It is for reference: the core does not enter these moves (Auto Finishing Moves
does that for the fatalities).

Commands as the game reads them: F toward the opponent, B away; (BL B F)
means Block held while you enter B F; X+Y pressed together. Distances in
words: Close (touching to a little apart), Sweep (out to a sweep's reach),
Jump (beyond a sweep, about a jump away); "Close to sweep" and "Sweep to
jump" span two (the pixel windows are under Auto Finishing Moves). The list is the
one of rev 4.0; the prototypes may differ.

| Fighter | Move | Command | Distance |
|---|---|---|---|
| Johnny Cage | Green Bolt | B F LP |  |
|  | Shadow Kick | B F LK |  |
|  | Split Punch | LP+BL |  |
|  | Fatality: Decapitation | F F F HP | Close |
| Kano | Knife Throw | (BL B F) |  |
|  | Cannonball | F D B U |  |
|  | Fatality: Heart Rip | B D F LP | Close |
| Sub-Zero | Freeze | D F LP |  |
|  | Slide | B+LP+LK+BL |  |
|  | Fatality: Spine Rip | F D F HP | Close |
| Sonya | Ring Toss | LP B LP, quickly (all within about 0.4 s) |  |
|  | Leg Grab | D+LP+LK+BL |  |
|  | Square Wave | F B HP |  |
|  | Fatality: Kiss of Death | F F B B BL | Anywhere |
| Raiden | Lightning | D F LP |  |
|  | Teleport | D U |  |
|  | Torpedo | B B F |  |
|  | Fatality: Electrocution | F B B B HP | Close to sweep, not when touching |
| Liu Kang | Fireball | F F HP |  |
|  | Flying Kick | F F HK |  |
|  | Fatality: Cartwheel | D B U F D | Anywhere |
| Scorpion | Spear | B B LP |  |
|  | Teleport | D B HP |  |
|  | Fatality: Fire Breath | (BL) U U | Sweep to jump |

Every fighter, on The Pit stage only: an uppercut (D+HP), close. The core does not enter it.

## Fixed AI Difficulty

The game keeps the CPU opponent's difficulty as a **level from 0 (easiest) to
9**, and the CPU's behaviour follows it: the game's tables of how the CPU
fights are indexed by the level. A 1-player game starts at a level from the
game's own difficulty adjustment (0 on its default setting), the level goes up
after every match you win (by 1 on the default setting; more on the harder
ones), it is held at a minimum while you are on a winning streak, and it goes
down after a match you lose. That is why the CPU gets harder as you go.

**OSD → Fixed AI Difficulty** (Off, then 0 to 9; Off by default) holds the
level at the one you pick, so the CPU is as hard in the last fight as in the
first. It is modelled on the setting of the same name in Mortal Kombat:
Legacy Kollection, with the same range. Off leaves the game's own curve.

- **When to set it:** in the OSD, before you press Start to begin a game. The
  game sets the level the moment Start is pressed, before the character
  select, and the core replaces that level with yours, so the first fight is
  already at it. Putting the coin in before or after changes nothing; it is
  Start that counts.
- **The attract mode** is left alone. Its demo fights are played by two CPU
  fighters at the game's own demo level, 5, whatever the option says; the
  option holds the level of a game you start, from the first fight, and Start
  pressed during a demo fight is a new game like any other.
- **Changed during a game** (character select, a fight, the continue
  countdown), it takes effect at the next level the game sets, which is when
  the current match ends. Until then the CPU stays at the level it had. Set
  back to Off during a game, the level stays where it is and the game's own
  curve carries on from there: up after a match you win, down after one you
  lose.
- It is for 1-player games; a 2-player game has no CPU opponent.
- **Goro and Shang Tsung** have no difficulty curve of their own: like every
  other fighter they read the game's one level word. **Shang Tsung** follows
  it like the normal fighters: in MAME, replaying the start of his fight at
  level 0 and at level 9 with the same inputs, the two fights part within about
  two seconds, as Johnny Cage's and Sub-Zero's do. **Goro** follows it much
  less: his fight is identical at both levels for the first four and a half
  seconds, and after that the game reads the level only now and then, in
  short bursts, where the other fighters read it all the time. So the option
  changes Goro far less than anyone else; expect him to stay hard at a low
  setting and not to get much harder at a high one. How large the
  difference is (his damage, how often he attacks) was not measured, and these
  tests were run in MAME on mkla4 with one fighter, not on hardware.
- What the CPU does at each level is the game's own: the option picks the
  level, it does not change the game's AI.
- It is off while the test menu is selected (Service Mode, a Test button or
  the Test Switch DIP). The test menu's CPU board test writes patterns over
  the whole RAM and reads them back; with the level held it would report a
  fault.
- The core does it on the board: every time the game writes a level (0 to 9)
  to its level word, the level you picked is stored instead. The program ROM
  is not changed. The word is at 0104D6E0 in rev 1.0 to 4.0, the Turbo hacks,
  the Reptile Man hack and the bootlegs, at 0104D6C0 or 0104D6D0 in the
  prototypes and Nifty Kombo (`tools/yunit_fmoves.py`, `level_scan`, finds it
  in every set from the routine that moves the level).
- One write is let through: the demo's. The game's state word (0104CEB0 in rev
  1.0 to 4.0 and their variants, 0104CE90 in the prototypes and Nifty Kombo)
  is 1 all through the attract mode; the demo's setup writes level 5 to the
  level word there, and a game's start writes the level of the difficulty
  adjustment (0, 0, 0, 3, 4, or 6 in place of 4 in rev 1.0 and the prototypes)
  in the same state, one frame before the state turns 4. So a write of 5 while
  the state is 1 passes and every other write is replaced. The core follows the
  state word on the CPU's writes to it (`rtl/yunit_lvlpin.sv`); the sets with
  the hidden menu give its address in the MRA's word 0x30, the prototype rev
  4.0 (07-14-92), which has no hidden menu, in word 0x63. An older MRA of that
  set has no such word, and there the demo fights use the level you picked.

## Attract Sound

In attract mode the game plays its sound, but only for a while: a counter in the
attract sequence runs out after about 7½ minutes (458 seconds in MAME, from
power-up) and from then on the game keeps quiet until it is started again. It
also starts quiet when the **Attract Sound** DIP switch is Off.

**OSD → Sound Options → Attract Sound** (Original, Always On; Original by
default) keeps the sound playing. Always On changes one instruction of the
game's program as the CPU fetches it: the routine that silences the sound
returns at once instead, so neither the counter nor the DIP switch can silence
it. Original is the game as it was made. Nothing is written to the ROM or the
CMOS, and the sound during a game is the game's own either way.

- **The Sound Options page** is in the OSD of all 17 sets, with ADPCM Tempo
  as well in every set but the four Yawdim bootlegs. High Impact and Super High
  Impact have the page too (see their pages).
- **When to set it:** in the OSD at any time before the game goes quiet. If it
  has already gone quiet, Always On does not bring the sound back at once; a
  Reset does.
- **Checked in MAME 0.264:** on rev 4.0, 15 minutes of attract mode: without
  the patch the sound commands stop at 458 seconds, with it they continue to
  the end. On all 17 sets (the Reptile Man hack with the three patches its MRA
  makes applied), one minute of attract mode with the DIP switch Off: the game
  sends 8 to 12 sound commands without the patch and 108 to 232 with it. Not
  yet tried on a MiSTer.
- The word is found in every set by its code (`tools/yunit_fmoves.py`,
  `attract_scan`): at FFC8C6F0 in rev 3.0 and 4.0, the Turbo hacks, the Reptile
  Man hack and the bootlegs, at FFC8BFF0 in rev 2.0, FFC8C110 in rev 1.0,
  FFC8B980 in prototype 9.0 and the Nifty Kombo hacks, FFC89520 in prototype
  8.0 and FFC891E0 in prototype 4.0.

## Hidden developer menu: EJB Menu

Every revision except prototype 4.0 hides the **EJB Menu**: diagnostics, coin
bookkeeping, game audits, "Hello", enter initials and character endings.
**OSD → Hidden Items → EJB Menu** enters the code for you (about 3 seconds; leave
the controls alone); with "Pause when OSD is open" it starts when the OSD closes.

**When it is accessible.** The game takes the code only while it is in its
attract mode, whether the core enters it or you do by hand:

- **Accessible:** the attract mode that runs from power-up until a game is
  started, and again once a game is over, from the MIDWAY PRESENTS screen on.
- **Not accessible:** during a game (character select, the fights, the
  continue countdown) and during the game-over sequence that follows it: the
  GAME OVER screen, the winning-streaks table and the Mortal Kombat comic book
  offer. The game is not in attract mode yet, although it looks like it. In a
  test game that was lost without entering anything this lasted about 47
  seconds; wait for MIDWAY PRESENTS, then use the shortcut.

A message says how it went: "EJB Menu: code entered" when the menu opens,
"Not now: the code works in the attract mode" when the game is not in attract
mode (during a game or the game-over sequence; the code is not entered),
and "Code not taken: try again" if the menu did not open. Prototype 4.0 has no
such menu, so its OSD has no Hidden Items page.

By hand: press P1 Block (0) and P2 Block (1) in the order
`0 0 0 0 0 1 1 1 1 1 1 1 1 1 1 0 0 1 0 0 1 1 1 0 0 0 0`, each press within
about a quarter of a second of the last.

## Reptile

Rev 4.0, rev 3.0, the two Turbo hacks, the Victor bootleg and the Yawdim
bootlegs (rev 3.0's program) have Reptile, the secret green ninja (the older revisions, the
prototypes and Nifty Kombo do not; the Reptile Man hack changes this part of
the program, so the core offers no Reptile options on it). In the
game you meet him in a 1-player game, after a match on The Pit while a
silhouette crosses the moon: win both rounds flawless, never press Block and
finish with a fatality, and Reptile challenges you on the spikes below. The
silhouettes come rarely: after power-up the game counts 40 won matches, the
next match on The Pit then has them, and the count starts over. Before a
round Reptile very rarely drops in with a hint ("LOOK TO LA LUNA", "BLOCKING
WILL GET YOU NOWHERE", ...): rev 4.0 counts every round the cabinet plays in
the CMOS (the GREEN NINJA COUNTER audit) and sends him at 2000.

On these sets **OSD → Hidden Items** has two more lines:

| Item | |
|---|---|
| Reptile Fight Next | Reptile comes after the next match you win in a 1-player game, wherever it is and however you won. Select it again to cancel; it is used up when his fight starts |
| Moon Silhouettes Always | Every match on The Pit has the silhouettes, and with them the chance: the flawless, no-block, fatality win there brings Reptile |

Messages: "Reptile fight set: win a match in a 1-player game" and "Reptile
fight cleared". Moon Silhouettes Always stays on until you turn it off. The
core changes a few of the game's instructions as the CPU fetches them
(nothing is written to the ROM or the CMOS, and the game's ROM checks still
see the original), so turning an option off puts the game back at once.
For a hint before every round, switch on the cheat Always have Reptile Clues
in the Cheats menu. When Reptile shows up by himself the game also clears its
audits (the EJB Menu's bookkeeping), and the cheat does the same before every
round.

The Turbo hacks changed the rules: Turbo 3.0 drops the moon and block
conditions, Turbo 3.1 also lets two players and the second stage bring
Reptile and needs no flawless rounds. The options work the same on them.

## Hacks and bootlegs

Some sets of the `_alternatives` folder need a word:

- **Reptile Man hack** (mkrep): a hack of rev 4.0 (9/28/92). MAME marks it as
  not working because its protection is not emulated, and patches that
  protection out when it starts the game; the MRA does the same with three
  `<patch>` entries after the program ROM, so the program the core runs is the
  one MAME runs. Auto Finishing Moves and the EJB Menu shortcut work as on rev 4.0;
  Hidden Items has no Reptile lines (see [Reptile](#reptile)).
- **Victor bootleg of rev 3.0** (mkla3bl): rev 3.0's program with its sound,
  on a bootleg board whose graphics ROMs are three 2 MB files with the bytes of
  the original ROMs interleaved in pairs. MAME puts them back in order when it
  starts; the core does it while the ROMs load (the MRA lists the three files as
  they are). Everything else is rev 3.0: Auto Finishing Moves, the EJB Menu shortcut
  and the Reptile lines work as on it.
- **Yawdim bootlegs** (mkyawdim, mkyawdim2, mkyawdim3, mkyawdim4: "Mortal Kombat
  (Yawdim bootleg, set 1)" to "set 4"): rev 3.0 (about 330 bytes of its program
  changed for the bootleg board) on a board with no protection and without
  Williams' sound board. The sound comes from a Z80 (4 MHz)
  that plays samples through an OKI M6295 (1 MHz, no music chip); the main board
  sends it a command byte and the Z80 starts the sample. The core has this board
  (a Z80 core under `rtl/tv80`, `rtl/sound/yawdim_sound.sv`), and it follows
  MAME's driver in the details that differ between the sets:
  - Sets 1, 3 and 4 interrupt the Z80 with every command; set 2 holds the interrupt
    until the Z80 has read the command.
  - The OKI plays from banks of 256 KB, chosen by a Z80 write: two bits (1 MB of
    samples) in sets 1, 3 and 4, three bits (2 MB) in set 2.
  - The bootleg's graphics hardware draws horizontally flipped sprites differently
    from the original board; the core does it the way MAME does for these sets.
  - The ADPCM board's interrupt line (input bit 14) is not connected.

  The bootleg board has a 48 MHz oscillator (MAME's driver runs the 34010 at 40 MHz),
  and the core runs it at 48 MHz, like Mortal Kombat. MAME marks sets 3 and 4 as
  having imperfect sound and says that some sound effects are missing on the real
  PCB of set 2; the core plays what MAME plays. Auto Finishing Moves, the EJB Menu
  shortcut and the Reptile lines work as on rev 3.0 (the game's variables are at the
  same addresses in all four sets). Sets 1 and 2 have the same program; sets 3 and 4
  differ from set 1 by 3 and 27 bytes.
