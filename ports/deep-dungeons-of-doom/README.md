# Deep Dungeons of Doom launcher experiment

This is an early compatibility experiment for running a purchased copy of
Deep Dungeons of Doom on a TrimUI Brick. It is **not a working Brick port**.
Desktop testing is in progress; no playable build has been established.

The package contains original launcher code, input mappings and documentation
under the repository's MIT license. It contains no game SWF, game assets,
decompiled game code, Adobe AIR libraries, Steam libraries, or save files.
It does not patch the game or replace its subscription checks.

## Desktop compatibility probe

Requires Windows x64 and PowerShell 7. Locate the game in Steam using
Manage > Browse local files, then run:

```powershell
pwsh -File ./Test-Desktop.ps1 -GameFile 'C:/path/to/deepdungeonsofdoom/ddd-0.1-SNAPSHOT.swf'
```

The script downloads upstream Ruffle nightly-2026-10-24, verifies its published
SHA-256, and runs the unchanged SWF in AIR mode for 15 seconds. The default
probe is muted and requests a hidden window. It closes only its own process.
Results go in `.work/runs/`; saves go in `.work/saves/`, separately from the
original game. Source-file hashes before and after the run detect changes.

Use `-PrepareOnly` to verify and unpack the runtime without launching it, or
`-Interactive` for a normal window that remains open until you close it.
`-WorkDirectory` puts all downloads, results and test saves in another folder.
Logs can contain local paths; review them before sharing.

A window opening or a zero exit code does not prove the game works. Check
startup, combat, audio, saving, loading and exit before calling a build playable.
The probe disables external links, TCP sockets and noninteractive filesystem
access. Those settings are recorded in each result and may affect compatibility.

## Known feasibility concerns

The Steam build uses AIR 3.8, Starling/Stage3D and an AIR native Steamworks
extension. Its startup checks a Steam subscription. A standalone SWF player
does not automatically supply that integration.

[Ruffle Handheld](https://github.com/SilverPsychoo/Ruffle-Handheld) reports tests
on NextUI/Brick, but that does not establish compatibility with this game or
NX Redux. Its cited ruffle4consoles renderer has unfinished Stage3D operations.
Further work must preserve the game's entitlement checks and establish a
functioning runtime before a Brick launcher is offered as playable.

## Build a source-only archive

From this repository checkout:

```powershell
pwsh -File ./Build-Package.ps1
```

The builder includes only five explicitly named text files. Downloads, logs,
game content and saves are excluded even when present beside the scripts.
It refuses to overwrite an existing archive. Use `-OutputDirectory` for another
build. `manifest.json` records the archive entries and their hashes.

## Sources

- [Ruffle nightly-2026-10-24](https://github.com/ruffle-rs/ruffle/releases/tag/nightly-2026-10-24)
- [Ruffle Handheld](https://github.com/SilverPsychoo/Ruffle-Handheld)
- [ruffle4consoles renderer](https://github.com/Hexadecinull/ruffle4consoles/blob/master/ruffle_render_glow/src/context3d/mod.rs)
- [Buy the game on Steam](https://store.steampowered.com/app/325090/Deep_Dungeons_of_Doom/)

This is an unofficial compatibility project. The game and its trademarks belong
to their respective rights holders. The launcher license grants no rights to
redistribute or modify the game. A source-only package is not a legal clearance
for future runtime changes or patches.
