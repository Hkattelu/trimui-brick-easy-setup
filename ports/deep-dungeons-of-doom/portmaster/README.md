# PortMaster adapter and save migration

This is an unpublished preview for the original TrimUI Brick with NX Redux.
The existing private playtest has native and human acceptance evidence. The new
PortMaster entry has host checks only; it still needs ordinary startup, quit and
save reload on the Brick. Other devices and firmware are unverified.
The dated checks and exact archive identities are in [HOST-VALIDATION.md](HOST-VALIDATION.md).

The conventional layout is `Deep Dungeons of Doom.sh` alongside
`deepdungeonsofdoom/`. PortMaster supplies the ports directory and
`libs/weston_pkg_0.2.squashfs`; the latter must match the tested SHA256
`4c929287617b1276b5cbffcd188eea77aa979a2a84524fd222d03ed3d408c82b`.
The core retains the accepted renderer, audio settings and process-owned quit
cleanup. The adapter does not launch gptokeyb or call its global process cleanup.
It retains PortMaster's message-close exit hook. NX still performs its normal
outer Ports setup and cleanup.

Run `bash "Deep Dungeons of Doom.sh" --check` within an appropriate PortMaster
environment for an integrity check without graphics, input or DDD execution.
Missing purchased game data is reported before display setup. An ordinary launch
has no test deadline. This preview requires an aarch64 system with the original
Brick's privileged display setup and controller; the architecture check alone
does not establish device support.

## Carry forward playtest progress

Wait until the player has finished and exited the game. Copy the **latest complete
profile**, including `localhost/ddd-offline/ddd-offline.swf/`, to a separate PC
directory. Do not use an earlier diagnostic snapshot or copy a running save.
Keep the original installation and export until the new entry loads the expected
progress in-game.

With PowerShell 7.2 or later, from the parent source directory:

```powershell
./Import-Save.ps1 -ProfileDirectory C:/private/latest-profile `
  -PortDirectory E:/ports/deepdungeonsofdoom
```

Use the actual unpacked port location on a mounted SD card or an inactive staging
tree. This helper does not connect to or stop the handheld. The destination must
have the current runtime/movie identities in its manifest and an absent or empty
`profile/`. It will never replace an existing populated profile.

The importer checks SOL headers and the selected save bank, makes a hash-verified
backup under `save-backups/`, stages another verified copy and moves it into
`profile/`. It preserves the original export and records a receipt. The source
must remain inactive. A lock prevents a new launch during import; it does not stop
an already running game. Native reload is a separate check. The stable save origin
remains `file:///ddd-offline/ddd-offline.swf`.

Package updates must exclude `profile/`, `save-backups/` and logs. If the
destination already has progress, stop and compare the two saves; do not delete
one to force an import. Keep both copies until the player chooses.

## Host checks

`python3 test-launcher.py` uses fake platform services and disposable files. It
checks discovery, setup, relocation, NX rewrites, corrupt/missing-file refusal,
exit propagation and preservation of PortMaster's exit hook. No display or input
device is opened. `../tests/Test-SaveImport.ps1` takes an external inactive profile
and checks exact copying, backup retention and failure paths. Both bank formats
passed on October 27, 2026. These checks do not establish rendered or audible
behavior through the new entry.

## Build an unpublished preview

Use Python 3.11 or later. Prepare a current private installation first, without
an imported player profile. `build-preview.py` checks every input against
`payload.lock.json`, then copies only that allowlist, excluding `ddd.swf`. It
replaces local package-download paths with public provenance records, includes
the minimal preparation tool sources and creates executable archive modes.

```sh
python3 build-preview.py --payload /private/install/payload \
  --notices /private/collected-notices --screenshot /private/native-gameplay.jpg \
  --output /private/new-preview
```

The output contains a conventional catalogue tree, `deepdungeonsofdoom.zip` and
a checksum/report. The output directory must be new. The player ZIP places
`port.json`, `gameinfo.xml`, `screenshot.jpg` and `deepdungeonsofdoom.md` inside
the installed game directory, matching PortMaster's packager. The catalogue keeps
one source copy of each item so that repackaging cannot create duplicate entries.
No game, profile, backup or log is included, so unpacking an update preserves
those files. Source preparation still writes private movies outside the extracted
tools folder.

`fetch-notices.py --output /private/upstream-notices` retrieves 49 checksum-pinned
texts omitted by published crates. Pass that folder as `--supplement` to
`collect-notices.py`, together with locked Cargo metadata, the accepted clean
Ruffle checkout and portable libraries. The collected inventory retains source
locations, nested third-party notices and the unresolved RealFFT notice gap.

`collect-native-sources.py` fetches the exact Ubuntu source package versions
identified by the pinned binary indexes. `collect-runtime-sources.py` collects
the complete accepted Ruffle patch and locked source crates. Run the latter in
the environment containing the accepted clean checkout and Cargo cache:

```sh
python3 collect-runtime-sources.py --ruffle-source /private/ruffle \
  --cargo-home /private/cargo --inventory /private/collected-notices/inventory.json \
  --output /private/runtime-sources
python3 build-source-materials.py --native-sources /private/native-sources \
  --runtime-sources /private/runtime-sources --output /private/ddd-source-materials.zip
```

The source archive is separate from the player ZIP. The builders verify hashes,
record their limits and keep outputs outside this source repository. See
`RUNTIME-SOURCE.md` for reconstruction instructions and `SOURCE-AND-LICENSES.md`
for the remaining release review.

`test-preview.py` takes a built preview, private prepared movie, tested Weston
archive and fresh output directory. On Linux it unpacks the actual ZIP, checks
its closed contents and executable modes, exercises the real shell integrity
check, refuses absent game data and a corrupt runtime, then overlays an update
and verifies preservation of private progress, backup and game-file sentinels.
It does not start Ruffle or contact the handheld.

## Runtime compatibility still to verify

On October 27 the official catalogue supplied WestonPack 0.2.7.1, SHA256
`0bccaeebc11296bb1fe4278c9677cb82965c5a04bcd63745fa09d78228bc1a93`.
The tested NX build identifies itself as 0.2.8 Preview 1. A read-only comparison
found 3332 identical files/links, three entries absent from the catalogue build
and four changed entries. The additional NX `cm_compat/libEGL.so.1` matters to the
graphics compatibility review. The new adapter currently accepts only the tested
NX digest. Do not interpret the standard runtime name in `port.json` as evidence
that both revisions work. Resolve this through an isolated hardware check before
submitting the package for general installation.
