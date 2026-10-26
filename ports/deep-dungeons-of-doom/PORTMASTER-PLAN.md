# Path to a PortMaster release

Updated October 26, 2026 against the official
[porting guide](https://portmaster.games/porting.html) and
[packaging guide](https://portmaster.games/packaging.html).

The intended release supplies the open-source compatibility runtime, preparation
tools and launcher. Each player supplies their purchased game files. No Steam
client is needed on the Brick. PortMaster documents runners that use original
game data and WestonPack display support, which fit this technical approach.
Catalogue acceptance and redistribution review remain outstanding.

## Current evidence

Himan accepted combat, audio, quick quit, the skill tree, Encyclopedia and Options
on the original TrimUI Brick with NX Redux. Copied-profile tests cover ordinary
launch/quit, dungeon checkpoint reload and skill purchases/activation. These are
scoped observations, not a claim that every dungeon or firmware works.

The accepted movie is `0dbeb95b...`, paired with runtime `4db2a603...`.
The stash action-panel candidate `df2b4af6...` has PC checks but awaits native
rendered interaction and save/transaction checks. The requested final autonomous
play pass remains pending while Himan has the Brick unplugged. On reconnect,
first verify whether the interrupted launcher restoration completed.

## Remaining release work

1. Finish the stash checks on a disposable profile: Move/Discard selection,
   transfers both ways, equipment swapping, cancellation, full-chest handling,
   save/reload and Back. Inspect the rendered result and do the separate cleanup
   pass. Reuse accepted combat/audio evidence unless a new regression appears.
2. Keep owned-file preparation reproducible. The one-command preparer now defaults
   to `AcceptedMenus`; `StashActions` is explicit opt-in and `Legacy` retains the
   old comparison path. Promote the stash variant only after native validation.
3. Update runtime installation. The private-install helper still binds the legacy
   `7406fc2c...`/`b381ea22...` pair and silent audio. Integrate the accepted runtime,
   dependency report, renderer/float-mix/GC settings and current quit helper, then
   verify a new installation. A successful movie build does not satisfy this gate.
4. Adapt the launcher to PortMaster discovery and runtime interfaces. Replace
   hardcoded research paths and the NX Weston location while retaining process
   ownership, cleanup, button controls and the persistent save origin. Make any
   save migration verified and reversible; never overwrite the player's profile.
5. Assemble the catalogue layout. A provisional name is `deepdungeonsofdoom`;
   uniqueness is unverified. The current research folder's hyphens do not meet
   the catalogue naming rules. Include metadata, matching folder/launcher,
   instructions, developer credits, gameplay screenshot and dependency licenses.
   The official guide requires a 4:3 screenshot of at least 640x480. Claim only
   hardware/firmware support established by testing.
6. Audit distributed files and test clean-package installation. Trace every
   runtime/library to its source, version and license; provide required notices
   and source. Exclude purchased SWFs, game/extension bytecode, proprietary
   libraries, saves and private logs. Check missing files, unsupported versions,
   interrupted preparation, updates, ordinary launch/quit and save preservation.

The source archive uses an explicit allowlist and now includes the accepted
movie helpers, optional stash helper and runtime fix sources. It remains a
research/source archive, not the player catalogue ZIP. Its build does not prove
playability, installation correctness or distribution permission.

No name is reserved, no additional device is certified, and no PR, upload or
publication has occurred. Prepare a reviewable submission after the remaining
gates; publishing is a separate user decision.
