# Deep Dungeons of Doom launcher experiment

This is an early compatibility experiment for running a purchased copy of
Deep Dungeons of Doom on a TrimUI Brick. It is **not a working Brick port**.
On October 24, 2026, the private Windows64 Lightspark experiment loaded the AIR
libraries, passed the real Steam ownership check for app 325090, and initialized
OpenGL 4.6. A runtime dispatch fallback and a small AIR enum resolved two startup
failures. The latest rendered test remains black before the title screen; it is
not playable. The installed game and the native Steam call's arguments and return
value remained unchanged. An isolated ARM64 Ruffle runtime
now displays an original synthetic color marker on the Brick's PowerVR GPU and
returns to NX Redux. That establishes basic screen output; DDD and Stage3D on the
device remain untested.

The package contains original launcher code, input mappings and documentation
under the repository's MIT license, plus identified Lightspark source patches
under LGPL-3.0-or-later with their license texts. It contains no game SWF, game assets,
decompiled game code, Adobe AIR libraries, Steam libraries, or save files.
It does not modify the installed game or replace its subscription checks.

## Current compatibility results

The reproduced Lightspark 0.10 Windows64 probe uses the public FRESteamWorks
Windows64 extension with the game's original ActionScript libraries. An optional
observer calls the original ownership function once and returns the same object.
It read app ID `325090` and Boolean `true`, with both FRE decodes succeeding.
Steam initialization alone would not have established that result.

The official runtime exited with an access violation at `libspark.dll+0x21f6a7`
in both rendered and headless tests. The private runtime fallback uses ordinary
property dispatch for the affected static call. An original compatibility enum
then resolves the missing AIR `AudioPlaybackMode` class while keeping the existing
mixer. See [the runtime experiments](diagnostics/runtime/README.md) for source,
provenance and precise limits.

The resulting rendered test survives its 60-second limit and reaches new-user
and save-loading events, but visual inspection at startup and roughly 30 seconds
shows a black window. It does not print Starling's initialization marker. A
separate headless scissor-queue fault is documented; its experimental fallback
is not part of that rendered run.
No gameplay was reached. Combat, audio, save/load, achievements and Brick controls
remain unvalidated. Runtime profile files appearing on disk do not prove saves work.

The latest private SWF contains the reviewed three-byte window-hint adaptation
and an inserted original-source enum. Removing that insertion restores the entire
window-hint input byte-for-byte. The installed SWF remains byte-identical, and the
native Steam interface and ownership result were preserved. Raw logs, game
inspection files and generated test content are excluded from the source package.

### Earlier Ruffle class-loading result

Ruffle nightly-2026-10-24 on Windows x64, with `--player-runtime air`, reported:

```text
VerifyError: Error #1014: Class mx.core::BitmapAsset could not be found.
ReferenceError: Error #1065: Variable MainDesktop is not defined.
```

The first standalone launch omitted AIR extension libraries. The missing Flex
classes are supplied by the purchased PlayHaven extension. A follow-up probe
loaded the manifest's 14 Windows/default extension libraries before the main
game's bytecode. That removed the class-loading errors and reached Starling
initialization. The log then confirmed that Steam initialization failed at
Ruffle's unimplemented native-extension call. Ruffle also stubs the requested
application exit, so its subsequent graphics initialization does not establish
a valid game launch.

The input SWF's SHA-256 was
`595142a1136f286e1d76913722b46bf7dd207a5a326fe174170feab90325b4e0`
and was identical afterward. The prepared test file's SHA-256 was
`28a86488621174be5bd7bcaf60db17f3afb31f0f332dd14159eeebe0c193c936`.
Removing the inserted library tags exactly restores every original decompressed
SWF body byte. Raw logs and game inspection files remain private
and are excluded from the package. Combat, audio, save/load, rendered gameplay
and Brick controls have not been validated. The installed files remain intact.

## Prepare the AIR libraries locally

Create a private folder outside the game installation, then run:

```powershell
pwsh -File ./Prepare-AirLibraryProbe.ps1 -GameFile 'C:/path/to/deepdungeonsofdoom/ddd-0.1-SNAPSHOT.swf' -OutputFile 'C:/private-tests/ddd-air-libraries.swf'
pwsh -File ./Test-Desktop.ps1 -GameFile 'C:/private-tests/ddd-air-libraries.swf'
```

The preparation script reads your installed AIR manifest and extension libraries.
It refuses to overwrite existing output or write inside the game installation.
The resulting SWF contains purchased game content: keep it private. Only the
preparation script belongs in a shared package. The sidecar records input hashes
and byte-preservation checks; it may contain private local paths.

This is an ABC-library loading experiment. It does not import extension assets
or implement native calls. A successful preparation is not a playable port.

## Lightspark window compatibility experiment

Lightspark's AIR mode loads the extension libraries itself. The current Windows
0.10 runtime gets past that loading step, but lacks `NativeWindow.minSize`.
The game's assignment is a minimum desktop-window-size hint.

```powershell
pwsh -File ./Prepare-WindowHintProbe.ps1 -GameFile 'C:/path/to/deepdungeonsofdoom/ddd-0.1-SNAPSHOT.swf' -OutputFile 'C:/private-tests/ddd-window-hint.swf'
```

This separate helper accepts only the original SWF hash recorded above. It
replaces exactly three bytes for that assignment with stack cleanup and a no-op,
preserving instruction lengths. An independent instruction comparison confirmed
no other bytecode changes. It refuses unknown revisions and existing output.
The installed game is unchanged; the generated SWF is private game content.

The helper removed the minimum-size exception in a runtime test. It is the only
game-bytecode adaptation in the initial successful Steam ownership probe. Both
rendered and headless launches of the official runtime then reached the interpreter
crash described above. The separate runtime fallback addresses that failure.
The old 0.9 Windows 32-bit runtime also crashes on an empty synthetic movie, so
its failure does not establish a DDD-specific incompatibility.

## Reproduce the native Steam probe

Use PowerShell 7, an extracted Lightspark 0.10 Windows64 runtime, your purchased
game installation, the pinned public FRESteamWorks ANE and the verified local
Steam API DLL. Exact versions, hashes, known API gaps and the optional observer's
build command are in [diagnostics/README.md](diagnostics/README.md). The preparer
does not download these files, and the source archive includes none of them.

For the observed probe, first generate `ddd-window-hint.swf` using the command
above and build the observer in your private test directory. Then run:

```powershell
pwsh -File ./Prepare-NativeSteamProbe.ps1 `
  -OriginalGameDirectory 'C:/path/to/deepdungeonsofdoom' `
  -OutputDirectory 'C:/private-tests/ddd-native' `
  -FreSteamWorksAne 'C:/downloads/FRESteamWorks.ane' `
  -SteamApi64File 'C:/path/to/Aseprite/steam_api64.dll' `
  -WindowHintFile 'C:/private-tests/ddd-window-hint.swf' `
  -ObserverDll 'C:/private-tests/FRESteamWorks-observer-64.dll'

pwsh -File ./Test-Lightspark.ps1 `
  -GameDirectory 'C:/private-tests/ddd-native' `
  -RuntimeDirectory 'C:/tools/lightspark-win64' `
  -OriginalGameFile 'C:/path/to/deepdungeonsofdoom/ddd-0.1-SNAPSHOT.swf' `
  -AdaptationReport 'C:/private-tests/ddd-window-hint.swf.json' `
  -WorkDirectory 'C:/private-tests/lightspark-runs' `
  -SmokeSeconds 15
```

The native preparer copies the adapted SWF, not its report. Pass the explicit
`-AdaptationReport` path shown above so the runner can verify its provenance.
The observer is optional; omit `-ObserverDll` to use the public native extension
directly, without ownership-result logging.

Steam must be running under the same user with the game owned. The runner is
muted and headless by default, isolates its profile, and stops only its own
process. Add `-Render` for a coordinated rendered comparison; it requests a hidden,
nonactivating window, but a runtime may still create a visible window. These runs
currently reproduce a crash, not a playable build.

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
does not automatically supply that integration. In the pinned Ruffle release,
`ExtensionContext.call()` is a stub that returns null; it does not execute the
Steam native extension. Progress requires runtime integration that preserves
the game's real entitlement checks.

[Ruffle Handheld](https://github.com/SilverPsychoo/Ruffle-Handheld) reports tests
on NextUI/Brick, but that does not establish compatibility with this game or
NX Redux. Its cited ruffle4consoles renderer has unfinished Stage3D operations.
The separate isolated ARM64 runtime passed its loader check and displayed an
original cyan SWF through the installed Ports runner. Root inspected the actual
1024x768 output, normal menu return and released private mount. The user's
temporary USB keep-awake setting was restored. Reproducible source and exact
dependencies are in [the Brick diagnostic](diagnostics/brick/README.md).
Further work must preserve the game's entitlement checks and establish a
functioning runtime before a Brick launcher is offered as playable.

HARMAN documents Linux ARM64 support for AIR, but requires a commercial SDK
license. That is a separate route to investigate; it does not establish that
this game's Steam extension, graphics and packaging work on the Brick.

## Build a source-only archive

From this repository checkout:

```powershell
pwsh -File ./Build-Package.ps1
```

The builder uses an explicit allowlist of scripts and documentation. Downloads, logs,
game content and saves are excluded even when present beside the scripts.
It refuses to overwrite an existing archive. Use `-OutputDirectory` for another
build. `manifest.json` records the archive entries and their hashes.

## Sources

- [Ruffle nightly-2026-10-24](https://github.com/ruffle-rs/ruffle/releases/tag/nightly-2026-10-24)
- [Ruffle native extension stub in that release](https://github.com/ruffle-rs/ruffle/blob/nightly-2026-10-24/core/src/avm2/globals/flash/external/ExtensionContext.as)
- [Ruffle Handheld inspected revision](https://github.com/SilverPsychoo/Ruffle-Handheld/tree/961a0de06847ff7db3bc5bf2d52d0fd32f52014b)
- [Lightspark releases](https://github.com/lightspark/lightspark/releases)
- [Tested FRESteamWorks release](https://github.com/RossD20Studios/FRESteamWorks/releases/tag/ANE_03_17_2025)
- [ruffle4consoles renderer inspected revision](https://github.com/Hexadecinull/ruffle4consoles/blob/d88628ff545cdacdc7c3e0f5bf1d13fce370693f/ruffle_render_glow/src/context3d/mod.rs)
- [HARMAN AIR on Linux](https://airsdk.dev/docs/basics/install/linux)
- [Buy the game on Steam](https://store.steampowered.com/app/325090/Deep_Dungeons_of_Doom/)

This is an unofficial compatibility project. The game and its trademarks belong
to their respective rights holders. The launcher license grants no rights to
redistribute or modify the game. A source-only package is not a legal clearance
for future runtime changes or patches.
