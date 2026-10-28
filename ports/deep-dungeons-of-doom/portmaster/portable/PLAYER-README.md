# Deep Dungeons of Doom

This unpublished compatibility preview targets the original TrimUI Brick with NX Redux. Silent tests of this candidate covered the menu, Exit, a forced audio underrun and quick quit. Audible quality and performance have not been assessed by the player on this candidate. Other firmware and devices remain untested, and the offline bootstrap still needs a PortMaster policy assessment. The earlier accepted playtest remains unchanged.

## Supply your game

You need your own purchased Windows copy of [Deep Dungeons of Doom](https://store.steampowered.com/app/325090/). The package contains no game files or saves. No Steam client is needed on the handheld.

1. On a Windows PC, unpack `deepdungeonsofdoom/setup/ddd-preparation-tools.zip` into a separate folder. Install PowerShell 7.2 or later if needed.
2. Keep the purchased installation intact, including `META-INF`. From the extracted tools folder, run:

   ```powershell
   ./Prepare-GameCandidate.ps1 `
     -GameFile 'C:/Program Files (x86)/Steam/steamapps/common/deepdungeonsofdoom/ddd-0.1-SNAPSHOT.swf' `
     -OutputDirectory 'C:/private-ddd-prepared'
   ```

   Adjust the game path. The output directory must be new and outside the game and tools directories. Preparation checks the supported original revision and leaves the purchased installation unchanged.
3. Copy only the resulting `ddd.swf` into the port's `deepdungeonsofdoom` folder. Keep the prepared movie and intermediate files private. The expected SHA256 is `a2700be5d4bdc8c7cd2a9443024af2795b4fd40bc13eede4ce3abef25c876d44`.
4. Install WestonPack 0.2 through PortMaster, then launch the port from the Ports menu. WestonPack is supplied separately.

## Controls on the Brick

- D-pad: navigate menus. Left defends and right attacks in combat; L and R provide the same combat actions.
- A: confirm. B: back.
- Hold Start and press Select: quit using gptokeyb.

Consult the in-game prompts for other actions. In the stash, select an occupied slot and confirm to open its action panel. Back closes the panel, and discard uses the game's confirmation screen.

Steam achievements and leaderboards are unavailable. Honor's Trophies and Hi-score buttons are dimmed and skipped during navigation. Local Missions still work.

## Saves and updates

Progress is stored in `deepdungeonsofdoom/profile/`. Keep that folder and `save-backups/` during updates. Quit the game before copying or moving a save.

To carry forward progress, export the latest complete profile after quitting. From the extracted preparation tools, run:

```powershell
./Import-Save.ps1 -ProfileDirectory C:/private/latest-profile `
  -PortDirectory E:/ports/deepdungeonsofdoom
```

Adjust the SD card path. The importer creates a verified backup and refuses to overwrite existing progress. Keep the original installation and export until the copied progress has loaded in-game.

## Runtime and logs

The launcher uses firmware core libraries, SDL and EGL, plus the separately supplied WestonPack. It writes `log.txt` and a bounded `runtime.log` in the game folder; these logs may contain private session information. The modified Ruffle runtime SHA256 is `29735ea9dc077bf8e1253da74bde1cb9c71906cde18334d5e4ef6434bfe7f3ab`.

Thanks to Bossa Studios for Deep Dungeons of Doom and to the Ruffle contributors for the Flash runtime. This unofficial project is not endorsed by Bossa Studios or PortMaster. Port helpers are MIT licensed. See `licenses/` and `SOURCE-AND-LICENSES.md` for component notices and source information. This preview has not been submitted or published.
