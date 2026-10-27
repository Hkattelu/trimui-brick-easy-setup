# Path to a PortMaster release

Updated October 27, 2026 against the official
[porting guide](https://portmaster.games/porting.html) and
[packaging guide](https://portmaster.games/packaging.html).

The intended release supplies the open-source compatibility runtime, preparation
tools and launcher. Each player supplies their purchased game files. No Steam
client is needed on the Brick. PortMaster documents runners that use original
game data and WestonPack display support, which fit this technical approach.
Catalogue acceptance and redistribution review remain outstanding.

October 27 follow-up: the in-game Exit Game action is broken in the accepted
runtime because its AIR exit method is a stub. The [runtime fix and original
regression](diagnostics/runtime/ruffle-exit/README.md) pass the focused headless
check. Its ARM64 build and dependency audit passed. Native menu exit exposed a
graphics-wrapper panic; a [local EGL proxy](diagnostics/brick/EGL-SHUTDOWN.md)
then allowed the candidate to return cleanly to NX with status 0 and release
the Weston mount. The existing playtest and latest save are preserved.

The next native check exposed a later-game save-writer defect on both runtimes.
The [AMF3 writer correction](diagnostics/runtime/ruffle-amf-writer/README.md)
passes its original regression and existing headless checks. The frozen backup
has a separately verified recovery copy that reaches the native main menu.
The corrected writer's ARM build is blocked by host disk space. Repeated native
save/reload validation is required before promoting the runtime or player
package. ALSA errors in the silent package-path test also need investigation.

## Current evidence

Himan accepted combat, audio, quick quit, the skill tree, Encyclopedia and Options
on the original TrimUI Brick with NX Redux. Copied-profile tests cover ordinary
launch/quit, dungeon checkpoint reload and skill purchases/activation. These are
scoped observations, not a claim that every dungeon or firmware works.

The installed movie is `df2b4af6...`, paired with accepted runtime `4db2a603...`.
The stash action panel passed native transfers, equipment swap, discard,
full-chest handling and save/reload on a disposable profile. The bounded final
ordinary-play check and separate rendered cleanup pass are complete. The normal
Tools entry retains the unchanged human save, audio and quick quit. Human feedback
on this stash revision remains open. See [stash evidence](diagnostics/offline/STASH-ACTIONS.md).

## Remaining release work

1. Verify a new installation. The private-install helper now accepts the current
   movie with the pinned `4db2a603...` runtime, matching dependency report and
   tested helpers. It preserves renderer/float-mix/GC settings and normal audio.
   Host assembly, integrity and refusal checks pass; device startup/reload remains
   a separate gate. The old silent preset is retained for legacy comparisons only.
2. Verify the portable launcher and save migration on hardware. The adapter now
   discovers PortMaster, uses its conventional game directory and supplies the
   Weston runtime path. Host fixtures pass setup, relocation, integrity refusals,
   NX script normalization and exit propagation. The inactive-profile importer
   passed both bank formats, preserves a backup and refuses existing progress.
   Ordinary native startup/quit/reload through the new entry remains open.
3. Validate the assembled preview. The local builder now creates the conventional
   `deepdungeonsofdoom` catalogue tree and ZIP with metadata, credits, a 1024x768
   native gameplay capture, dependency notices and preparation sources. The name
   was absent from the catalogue lookup on October 27; no name is reserved.
   The actual archive passed clean extraction, real integrity/refusal checks and
   save-preserving update checks on the host. Device installation is still open.
4. Finish redistribution review and native installation. The local source bundle
   now retains the complete accepted Ruffle diff, eight exact crate sources,
   helper sources and all 16 Ubuntu source packages. The notice inventory keeps
   969 texts and explicitly records RealFFT's missing standalone notice.
   PortMaster's own catalogue readers and packager passed; the packaged tools
   reproduced the exact working movie from purchased inputs. Public source
   availability, license review and ordinary native installation still remain.

See [the desktop validation record](portmaster/HOST-VALIDATION.md) for exact
artifact identities, checks and limits. The player ZIP contains no purchased
game movie, proprietary extensions, saves or private logs. Neither the preview
nor its separate source-materials archive has been uploaded.

The standard catalogue WestonPack archive differs from the NX-provided runtime
used in accepted play. The adapter deliberately retains the tested runtime pin.
The source comparison is in [adapter notes](portmaster/README.md); stock-runtime
compatibility is a concrete release gate, not an established capability.

Owned-file preparation now defaults to `StashActions`; `AcceptedMenus` and `Legacy`
retain the comparison paths. Each step pins its input, source helper and output.
The source archive uses an explicit allowlist and includes the accepted
movie helpers, native-tested stash helper and runtime fix sources. It remains a
research/source archive, not the player catalogue ZIP. Its build does not prove
playability, installation correctness or distribution permission.

No name is reserved, no additional device is certified, and no PR, upload or
publication has occurred. Prepare a reviewable submission after the remaining
gates; publishing is a separate user decision.
