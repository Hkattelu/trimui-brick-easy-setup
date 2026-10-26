# Brick controls

The prepared launcher uses keyboard mappings and the game's existing button
navigation. Analog sticks are not required by this approach. The October 26
private skill-tree candidate has native Brick checks for the skill tree,
Encyclopedia and Options, including save/reload and returning to a paused game.
See the [menu coverage results](diagnostics/offline/MENU-COVERAGE.md).
Himan subsequently accepted these three screens during ordinary play. Printed
face-button labels remain unverified; this does not establish every game menu.

The [stash action-menu candidate](diagnostics/offline/STASH-ACTIONS.md) changes
Confirm from an immediate transfer to item inspection, then a visible Move or
Discard choice. It is prepared on PC and has not been installed or rendered on
the Brick. The stash notes below describe the preceding build.

| Ruffle logical control | Keyboard input | Action |
| --- | --- | --- |
| Left trigger / L shoulder | Left | Defend; previous choice where applicable |
| Right trigger / R shoulder | Right | Attack / pick up loot; next choice where applicable |
| D-pad | Arrow keys | Navigate menus, map links and character choices |
| South | Return | Confirm / enter dungeon |
| East | Escape | Back / main menu |
| West | Space | Use item; return focus to map / close map entry panel |
| North | C | Character information; focus map's stash/extras buttons |
| Start + Select together | Separate exit watcher | Quit on the chord press; holding either and tapping the other also works |

The skill-tree candidate adds these contextual controls without changing combat:

| Screen | Controls |
| --- | --- |
| Skill tree | Arrows select skills and scroll; Return buys or activates; Space cycles unlocked characters; C shows career stats; Escape closes stats or returns to the map. |
| Encyclopedia | Left/Right changes category; Up/Down selects entries; Escape returns to the main menu or Pause, depending on where it was opened. |
| Options | Up/Down cycles every choice in display order, including both columns; Return activates; Escape returns to the main menu. Reset confirmation uses Return for Yes and Escape for No. |

The following notes retain earlier diagnostics and their limitations. Statements
about an earlier candidate being uninstalled do not describe the latest menu trial.

These face-button names are Ruffle's logical controls, not verified physical
positions. In the October 25 ordinary run with NX's active Nintendo mapping,
raw button 304 mapped to Escape and opened Pause; raw 305 mapped to Return and
resumed the game. The automated input helper now checks that exact mapping.
Instrumented Down taps of about 161 ms produced five selection changes with
both normal audio and built-in NullAudio. The final NullAudio capture highlighted
Exit Dungeon. A later same-binary runtime A/B comparison recorded five moves with
ordinary polling and three with bounded draining (`0 → 1 → 2 → 0`). The release
had not yet occurred when the drain run read the press, so a single queue drain
could not prevent the following catch-up repeats. That runtime remains unselected.
Those slower runtimes still have unreliable menu navigation. A subsequent
pipeline-cache candidate with the Up-wrap correction passed six short direction
taps on the Brick's Pause and main menus: each moved once without repeats. A
one-second hold produced one fresh move and three repeats, with none after
release. Up wrapped correctly on both three- and four-option menus. This was
an instrumented candidate, and the ordinary installation was restored afterward.
See the [native button results](diagnostics/runtime/ruffle-stage3d/README.md#button-navigation-trial).
Printed button labels, physical feel and broader menu coverage still need review.

The same trial opened Encyclopedia with Return, changed Careers to Monsters
with Right, and opened and left Options. Escape from Encyclopedia returned to
the main menu instead of the preceding Pause menu. The separate
[Encyclopedia Back correction](diagnostics/offline/ENCYCLOPEDIA-BACK.md) subsequently
returned to Pause correctly in a native test; a fresh Resume returned to the
dungeon. Exit Dungeon confirmation cancellation also passed. That candidate is
not the ordinary installation. No Options setting was changed.

On the adapted WorldMap, C selects the stash/extras button area. Up/Down moves
between those buttons and Return selects one. Space restores map focus. Options
already uses the game's ButtonMenu path with Up/Down, Return and Escape. Further
nested screens must be checked in play before claiming every option is reachable.

The combined candidate additionally enables these context-specific controls:

| Screen | Controls |
| --- | --- |
| Map shop | Left/Right selects; Return opens the purchase panel; Escape leaves. Purchase confirmation uses Return/Escape. |
| Extras | Left/Right selects enabled buttons; Return activates; Escape closes. Online services remain unavailable. |
| Stash | Arrows select; Space switches inventory/chest; Return transfers; C inspects; Escape closes/back. The latest candidate adds the discard request described below. |
| Dungeon shop | Left skips an offer and spends finite stock; Return requests purchase; Return/Escape confirms/cancels. Input waits for arrival and is blocked during level-up/fade-out. |

Skipping a dungeon-shop offer is not reversible browsing. These new mappings and
the stash selection correction have structural and control-flow checks only;
they still require rendered play, save/reload and physical-button review.

Source review found a Back-routing conflict in the previous combined candidate:
Escape sets both HOME and BACK, and the global HOME handler can reach MainMenu
before the stash, map or map-shop screen handles BACK locally. The local
Escape actions in the table are therefore intended controls, not verified
behavior. The focused [routing correction](diagnostics/offline/LOCAL-BACK.md) is
installed and has rendered the dungeon, but its targeted submenus have not yet
been reached in the hardware checks.

The [discard adaptation](diagnostics/offline/STASH-DISCARD.md)
adds one contextual action: after C opens item information, release C and press
Space to request the existing discard confirmation. Return confirms and Escape
cancels. Normal stash paging remains on Space. The latest human-play candidate
includes this action, but it has not yet been exercised on hardware. Rendered
interaction and save/reload checks remain outstanding.

Start and Select are omitted from the launcher's game mapping so that the quit
chord does not also confirm or back out of a game screen. In the pinned Ruffle
source, a nonempty custom map replaces the default mapping. The separate watcher
accepts the second button's press, guards its runtime identity and handles controller
resynchronization; it does not exclusively grab the controller.

Controlled Brick tests established attack, floor navigation and the quit chord
with an earlier diagnostic launcher. These do not validate physical input feel,
the new normal launcher or the new WorldMap adaptation. The separate input-queue
candidate is experimental and is not the prepared installation's default.
