# Path to a PortMaster release

Updated October 27, 2026. The proposed release supplies the compatibility runtime, preparation tools and launcher. Each player supplies their purchased Windows game files. No Steam client is needed on the Brick. The player archive excludes the purchased game and player profiles. The layout preview contains a 640×480 screenshot resized from an actual gameplay capture. The player and source archives are separate and remain local.

## Current evidence

Himan previously accepted combat, audio, quick quit, the skill tree, Encyclopedia and Options in the private playtest on the original TrimUI Brick with NX Redux. These observations do not cover every dungeon or other devices and firmware.

The isolated candidate runtime `9df2b904c7e5ffbb31c189ba9431d3197a15c131c7844546994c25fbcbbd85d1`, built from clean source `ddb9a7c16792378837d95d62ee69927015882c6f`, retains the accepted performance, audio and menu implementation and adds the save-writer and AIR Exit fixes. Its ARM build and ELF audit passed. The verified player ZIP is installed in the isolated Tools → DDD PortMaster Test entry, with a recovered profile staged for ordinary-play review. Himan subsequently reported that the installed PortMaster Test played well, with all buttons and in-game Exit working. The old Tools/DDD PlayTest menu wrapper was archived; its installation and original save remain untouched.

On a recovered copy of the backed-up profile, save, Exit, world-map reload and a second Exit passed. Both runtime and launcher returned zero on both runs. Gold, careers, altars and the active witch skill were preserved. Recovery corrected 14 references in 15 bytes of a private copy. The original backup and human profile remain untouched; the old writer cannot load that original save.

The standard PortMaster WestonPack and the NX WestonPack are supported by their pinned hashes. On the original Brick with NX Redux, the standard pack passed a native menu, Adventure and Exit check with NX cleanup. The packaged Ubuntu EGL library is byte-identical to the NX compatibility library. Its exact source and copyright are collected. The Weston image is supplied separately and is not bundled.

Host checks cover package assembly, integrity, save-import safeguards and PortMaster packaging tools. The runtime replacement helper passed checks using the real validator: modified libraries and added dependencies were accepted after an explicit manifest refresh, while the original manifest, prepared game digest and saves were protected. See [runtime modification instructions](portmaster/MODIFYING-RUNTIME.md).

## Remaining work

1. Complete the contribution requirements below and rebuild the player and matching source archives. The accepted installed player ZIP is `c0ae1b6ecbc648e88082ed81f299d7adf29e9da88b32eee4f796b53f73567960`. Its source ZIP is `bb3ebf94b60902929808e966f7bdae7719cd980ec5fe01f1351929e94eb97548`. See [the validation record](portmaster/HOST-VALIDATION.md) for archive checks and limits.
2. Review the draft with Himan, establish corresponding source links alongside any binary publication, and then seek PortMaster maintainer review. The source and notice materials are prepared, but this does not establish catalogue acceptance.

No PR, upload or publication has occurred. See [source and licenses](portmaster/SOURCE-AND-LICENSES.md) for the collected materials and remaining publication work.

## PortMaster contribution compliance

The earlier archive passed PortMaster's structural readers and packager. Those checks do not establish compliance with the upstream contribution rules. Build and test a separate candidate while preserving the accepted private candidate.

- Rebuild the native runtime against an appropriately low glibc baseline and remove bundled core system, SDL and graphics libraries, including EGL, as required by the upstream rules. Verify the resulting dependencies and test on supported hardware.
- Replace NX-specific launcher assumptions with portable firmware helpers and use `pm_finish`. Simplify launcher validation to the checks needed for the port, and verify executable modes.
- The layout-only preview has flat component license files and a 640×480 screenshot. Keep the underlying sources and notices available for review and validate the final compliance package.
- Expand the [testing matrix](portmaster/TESTING-MATRIX.md) only with actual device, firmware and resolution results. Current native evidence covers the original Brick with NX Redux at 1024×768 only.
- Assess the offline bootstrap change against the upstream prohibition on DRM bypass and Steam-emulation tooling. It removes the exit after failed Steam initialization while leaving the successful-initialization ownership branch unchanged. This description does not establish policy acceptance or a legal conclusion.

Do not open a pull request until this work and its checks are ready for review. Keep local checkpoints; the earlier PR body remains a private provisional draft.

The uninstalled layout-only preview SHA256 is `74ce8046b3f382abce741cd2df52bab2c32b94cf143aa7fa492d410e4cbec367`. It retains the working `9df2b904...` runtime and dependencies, so it is not a contribution-compliant runtime or a new hardware-validated package. The separate Focal ARM64 candidate passed silent menu, Adventure and in-game Exit checks with NX Weston. With catalogue Weston it reached the title and menu and passed Start+Select cleanup. Process maps confirmed firmware libc, SDL and EGL. A forced audio underrun recovery check passed with the rebuilt ALSA library; firmware ALSA was rejected after repeated invalid frame counts. Audible quality, performance and user acceptance remain unverified. Exact dependency provenance is being added, and no new player or source archive has been assembled. The accepted playable candidate and latest profile remain untouched. Other firmware testing and the offline-bootstrap policy assessment remain open.
