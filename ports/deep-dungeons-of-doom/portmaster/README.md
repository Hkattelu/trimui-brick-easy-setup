# PortMaster adapter and save migration

This is an unpublished preview for the original TrimUI Brick with NX Redux.
The existing private playtest has native and human acceptance evidence. The new
PortMaster entry has host checks only; it still needs ordinary startup, quit and
save reload on the Brick. Other devices and firmware are unverified.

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
