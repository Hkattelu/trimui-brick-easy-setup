# Prepare a private installation candidate

`Prepare-PrivateInstall.ps1` creates a new private folder on the PC. It does not
contact the Brick, replace an installation or create a redistributable game
package. Use PowerShell 7 and keep the output outside this source checkout.

Supply the locally prepared WorldMap baseline or final combined button movie,
the save-fix ARM64 Ruffle build and its matching dependency report, the reviewed portable runtime tree,
and the three compiled ARM64 helpers. Build provenance is recorded in the
[save-fix notes](diagnostics/runtime/ruffle-amf/README.md),
[exit-watcher notes](diagnostics/brick/DDD-EXIT.md),
[audio recovery notes](diagnostics/brick/ALSA-RECOVERY.md) and
[launcher source](launcher/README.md).

```powershell
./Prepare-PrivateInstall.ps1 `
  -PrivateGameFile C:/private/ddd-stash-focus.swf `
  -RuntimeFile C:/private/arm64-dist/ruffle-amf-fixed-dist `
  -RuntimeDependencyReport C:/private/arm64-dist/dependency-report.json `
  -PortableDirectory C:/private/portable `
  -ExitWatcherFile C:/private/ddd-exit-watch-arm64 `
  -LogDrainFile C:/private/ddd-log-drain `
  -AudioRecoveryFile C:/private/libddd_alsa_poll_recovery.so `
  -OutputDirectory C:/private/ddd-install-candidate
```

Optionally pass `-ProfileDirectory` for a complete, inactive profile root
containing `localhost/ddd-offline/ddd-offline.swf/`. Only `saveSlotData.sol` and
`userdata.sol`/`userdata1.sol` are accepted. Bank zero has no numeric suffix in
the game's `getBank` method; a real Brick save rotation confirmed these names.
The bank selector and at least one
userdata bank are required. Copying preserves bytes; it does not establish that
the save data is semantically valid. The original profile stays untouched.
Omitting the argument creates an empty profile for a fresh game.

The preparer refuses existing output, output within the source checkout or
input profile, linked paths, unknown game revisions, non-ARM64 binaries, changed
portable dependencies and incomplete/ambiguous dependency reports. Report
coverage and file hashes are checked; ELF symbol-version correctness relies on
the recorded build audit. Re-audit a newly built runtime before supplying it.

The output contains:

- `payload/`: the eight fixed launcher/runtime/movie files, all portable files,
  `manifest.sha256` and the separate persistent `profile/`.
- `menu/Deep Dungeons of Doom.sh`: the ordinary Ports menu entry.
- `preparation.json`: exact game/runtime identities, runtime build profile and explicit uninstalled,
  hardware-unvalidated status.

The launcher uses `/mnt/SDCARD/.ports/deep-dungeons-of-doom` and the menu entry
belongs in `/mnt/SDCARD/Roms/Ports (PORTS)/`. These are prospective destinations,
not evidence that installation happened. When staging on a connected Brick,
first confirm the target paths are unused, retain the existing diagnostic setup,
copy into a new location and verify every manifest hash. Ensure the loader,
runtime, helpers and shell entries are executable. Never overwrite an active
profile or an existing installation as part of a test.

The next hardware check must cover normal Ports-menu startup, map and options
navigation, combat, Start+Select return, display cleanup and a save/reload cycle.
Inspect those same screens again after any corrections. The prepared candidate
uses the save-fix-only runtime; compare the separate input-queue candidate only
after establishing that baseline. Audio testing is deferred at the user's
request. Human testing is still needed to judge physical button feel. Discard
remains mouse-only; the combined candidate does not establish complete control
coverage or full-game playability.

## Local preparation evidence — October 25, 2026

The reviewed candidate contains 461 manifest entries and two copied save files.
The actual launcher's `ddd_validate_manifest` accepted it under WSL; the copied
saves are byte-identical, and normalized launcher scripts match current source.
The original purchased movie retains SHA256
`595142a1136f286e1d76913722b46bf7dd207a5a326fe174170feab90325b4e0`.

Focused refusal checks covered existing output, output in the source checkout,
an unknown movie, output inside the input profile, a missing dependency provider,
a duplicate provider and an invalid helper ELF. Refused preparations created no
new output. The independent four-case safety review also rehashed all 461 input
files and confirmed the profile tree unchanged. No device was contacted.
