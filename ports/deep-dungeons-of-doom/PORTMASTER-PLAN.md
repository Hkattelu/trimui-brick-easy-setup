# Path to a PortMaster package

October 25, 2026. The intended community package would supply the compatibility
runtime, preparation tools and launcher. Each player would supply their purchased
game files. PortMaster's [porting guide](https://portmaster.games/porting.html)
includes engines and runners using original game data, and identifies WestonPack
as an option for ports needing a display backend. This supports the technical
approach; it does not establish acceptance or distribution rights.

The current package is a source experiment. Its launcher is specific to NX Redux:
`launcher/launch.sh` and `run-game.sh` use a fixed private directory under
`/mnt/SDCARD/.ports`, and the parent pins the installed Weston squashfs path.
These assumptions must become a reviewed platform adapter before supporting
other firmware. Preserve the tested process ownership, save location and cleanup
behavior during that change. Never migrate or overwrite a player's save merely
to change the installation layout.

The [packaging guide](https://portmaster.games/packaging.html) requires a unique
port name, matching folder and launcher layout, metadata, a README, gameplay
screenshot and dependency licenses. Its allowed port-name characters exclude
hyphens, so the current research directory name cannot be used unchanged. The
guide also describes runtime/control discovery and platform cleanup. A future
adapter must use the applicable PortMaster conventions and retain the Brick's
button-only controls. Hardware support must reflect actual tests.

Finish these project-specific gates before assembling a submission:

- Validate ordinary gameplay, a new checkpoint and reload, remaining mouse-based
  menus, and the final selected runtime. Obtain physical control feedback. Audio
  remains deferred by the user and must be reported as unresolved.
- Consolidate the reversible private preparation chain into a clear installation
  step for recognized, locally supplied game files. Retain original inputs and
  refuse unsupported versions without modifying them.
- Audit every redistributed runtime/library and its license/source obligations.
  Keep purchased SWFs, assets, proprietary libraries, saves and raw logs out of
  the public archive.
- Build and test the separate catalogue package and its missing-file behavior.
  Keep these source diagnostics available without presenting them as the player
  installation package.

No catalogue name is reserved, multi-device support is unverified, and no
submission or publication has occurred. The immediate priority remains a usable
Brick port.
