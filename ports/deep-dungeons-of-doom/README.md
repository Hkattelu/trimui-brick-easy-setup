# Deep Dungeons of Doom on TrimUI Brick

This is a compatibility experiment for a locally supplied, purchased copy of
Deep Dungeons of Doom on the original TrimUI Brick with NX Redux and PortMaster.
The private build has reached the first dungeon, attacked an enemy, changed
floors and returned safely to NX Redux. It is **not yet a validated playable port**.
The selected route uses ARM64 Ruffle and the existing PortMaster display runtime.
It requires no Steam client on the Brick.

## Current status — October 25, 2026

| Area | Evidence and remaining work |
| --- | --- |
| Rendering | Actual title, main menu and first dungeon inspected on the Brick. Logo color bands correspond to an intentional game effect. |
| Combat and exit | Controlled shoulder-button attack and floor navigation worked. Holding Start+Select for 800 ms stopped the owned runtime and returned to NX Redux. Physical input feel remains untested. |
| Button-only menus | A combined private candidate covers map, map shop, extras, stash selection/transfer/information and guarded dungeon-shop actions. It also corrects an inherited stash focus bug. Discard remains mouse-only. All new paths need a rendered device check. |
| Saves | The ARM64 dist runtime passed the five-phase save-reference regression on the Brick: expected baseline failure, patched reading of the preserved baseline fixture, and a fresh patched write/reload. Actual DDD progression save/reload remains pending. |
| Normal launcher | Source and local ownership/manifest/logging checks passed. The private payload is staged and its manifest and native loader verified on the Brick. The ordinary Ports-menu entry is not installed or tested yet. |
| Input performance | A separate bounded gamepad-queue candidate and original timing fixture are built. No on-device latency improvement is claimed. The initial prepared installation uses the save-fix-only runtime. |
| Audio | Both DDD and a firmware test tone were inaudible to the user. The cause remains unknown; audio work is explicitly deferred. |

USB reconnected and the isolated ARM save regression passed on October 25.
The next device pass must validate actual game saves, map/options controls and the ordinary launcher, then
inspect the result again after any cleanup. Screenshots and clean logs cannot
establish physical control feel, sound quality or full-game compatibility.

## Where to continue

- [Controls and their validation limits](CONTROLS.md)
- [Private installation preparation](PRIVATE-INSTALL.md)
- [Ordinary launcher and focused checks](launcher/README.md)
- [Verified gameplay milestone](diagnostics/offline/GAMEPLAY-MILESTONE.md)
- [WorldMap button adaptation](diagnostics/offline/WORLD-MAP-BUTTONS.md)
- [Separate shop and extras button candidate](diagnostics/offline/SHOP-EXTRAS-BUTTONS.md)
- [Separate stash button candidate](diagnostics/offline/STASH-BUTTONS.md)
- [Guarded dungeon-shop controls](diagnostics/offline/DUNGEON-SHOP-BUTTONS.md)
- [Stash selection correction](diagnostics/offline/STASH-FOCUS.md)
- [Save-reference fix and ARM build](diagnostics/runtime/ruffle-amf/README.md)
- [Separate input timing candidate](diagnostics/runtime/ruffle-input/README.md)
- [Controller and deferred audio findings](diagnostics/offline/CONTROLLER-AUDIO.md)

## Local preparation and source package

Start with the [AIR-library preparer](Prepare-AirLibraryProbe.ps1), which reads
the installed manifest and extension libraries from the purchased game. The
[offline startup preparer](diagnostics/offline/README.md),
[ButtonMenu preparer](diagnostics/offline/KEYBOARD-MENU.md) and WorldMap preparer
then make separate, hash-checked private outputs. Each adaptation has a narrow
recorded purpose; none overwrites the original installed movie.

For the combined candidate, follow WorldMap preparation with the shop/extras,
stash, guarded DungeonShop and stash-focus helpers, in that order. Each accepts
only the recorded outputs of its predecessor. Preserve the intermediate files
for comparison; the whole combined candidate remains unvalidated on hardware.

The offline adaptation permits the game's existing local achievement/score
fallback when native initialization fails. Its separate ownership-failure branch
is unchanged. The earlier Windows Steam diagnostics are historical compatibility
evidence, not the Brick architecture. Details remain in
[native-extension diagnostics](diagnostics/README.md) and
[runtime experiments](diagnostics/runtime/README.md).

`Prepare-PrivateInstall.ps1` combines a recognized private movie, locally built
ARM64 helpers, a reviewed runtime/dependency report and portable libraries into
a new folder. It writes an integrity manifest and can copy a complete inactive
save profile. It does not contact the Brick. See the private preparation guide
before using it; preparation is not hardware validation.

To build the source archive with PowerShell 7:

```powershell
./Build-Package.ps1 -OutputDirectory C:/private-tests/ddd-source-package
```

The explicit allowlist includes original preparation/launcher code, original
test-fixture sources, identified runtime patches, documentation and license
texts. It excludes game SWFs, game assets, decompiled game code, AIR/Steam
libraries, compiled runtimes, logs and saves. The builder refuses to replace an
existing archive and writes a manifest of its entries and digests.

Keep generated game files and the entire prepared private installation private.
The project's license grants no rights to redistribute the game. This is an
unofficial compatibility project, with no claim of legal clearance or PortMaster
acceptance. The game and its trademarks belong to their respective owners.

## Pinned foundations

- [Ruffle nightly-2026-10-24](https://github.com/ruffle-rs/ruffle/releases/tag/nightly-2026-10-24), source commit `159d7dbbca40bd475c8693df011b3dbf66213844`.
- [Isolated Brick runtime assembly](diagnostics/brick/README.md), using the existing PortMaster Weston runtime.
- [Earlier Stage3D fixture](diagnostics/stage3d/README.md); its clear-only black frame is distinct from the subsequently rendered DDD gameplay.
- [Buy the game on Steam](https://store.steampowered.com/app/325090/Deep_Dungeons_of_Doom/).
