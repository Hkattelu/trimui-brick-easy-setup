# Prepare a private installation candidate

`Prepare-PrivateInstall.ps1` creates a new private folder on the PC. It does not
contact the Brick, replace an installation or create a redistributable game
package. Use PowerShell 7 and keep the output outside this source checkout.

This preparer currently supports the **legacy installation**, not the accepted
October 26 combat/menu runtime or the new stash candidate. Those newer movie
variants are deliberately refused. Updating the runtime/dependency preset and
validating the resulting launcher is a remaining release gate.

For a legacy comparison, supply `ddd.swf` from
[Prepare-GameCandidate.ps1](PREPARE-GAME.md) with `-Candidate Legacy`, the pipeline-cache ARM64
Ruffle build and its matching dependency report, the reviewed portable runtime
tree, and the three compiled ARM64 helpers. Build provenance is recorded in the
[save-fix notes](diagnostics/runtime/ruffle-amf/README.md),
[exit-watcher notes](diagnostics/brick/DDD-EXIT.md),
[audio recovery notes](diagnostics/brick/ALSA-RECOVERY.md) and
[launcher source](launcher/README.md).

```powershell
./Prepare-PrivateInstall.ps1 `
  -PrivateGameFile C:/private/game-candidate/ddd.swf `
  -RuntimeFile C:/private/arm64-dist/ruffle-ddd-pipeline-cache-dist `
  -RuntimeDependencyReport C:/private/arm64-dist/dependency-report.json `
  -PortableDirectory C:/private/portable `
  -ExitWatcherFile C:/private/ddd-exit-watch-arm64 `
  -LogDrainFile C:/private/ddd-log-drain `
  -AudioRecoveryFile C:/private/libddd_alsa_poll_recovery.so `
  -OutputDirectory C:/private/ddd-install-candidate
```

The legacy movie, `7406fc2c...`, requires runtime SHA-256
`b381ea2275a9b9b720115cf7620965036227001e2fbc2761bc9084700f8ffd70`.
The preparer enables its tested Stage3D cache and controller draining, disables
diagnostic timing/batching and keeps logging at warning level. It also selects
NullAudio, matching that historical silent human-play build. The later accepted
build has working audio and performance fixes; this preset does not include them.
Earlier recognized movies retain the older
launcher settings; this preset is restricted to the recorded movie/runtime pair.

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

The current movie/runtime pair completed the Sewer during human play, but this
newly generated ordinary installation has not been run on the Brick. Its next
focused check must cover ordinary startup with the copied profile, owned quit,
cleanup and reload. Remaining adapted menus and earned-item persistence still
need their own evidence. This preparation does not certify full-game playability.

## Current candidate preparation — October 26, 2026

The generated candidate contains 461 immutable manifest entries and two copied
save files from the completed human play session. The ordinary launcher's
manifest validator accepted the payload; shell syntax passed and both save
copies matched their inactive inputs byte for byte. Supplying the separate
diagnostic runtime instead of the tested runtime was rejected before creating
output. No device was contacted or existing installation changed.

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
