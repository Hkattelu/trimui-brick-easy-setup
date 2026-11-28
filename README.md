# TrimUI Brick — Easy NX Redux Setup

Prepare a **fresh, empty** microSD card for the original TrimUI Brick with [NX Redux](https://nxredux.com/). The script downloads the latest official Brick release and copies it to the card. NX Redux includes its own emulators, tools and music player; add your own games, BIOS files and music afterward.

**Already using NX Redux?** Update on the Brick over Wi-Fi using **Tools → Settings → About**. Do not use this fresh-card installer on your existing card. See the [NX Redux update guide](https://nxredux.com/getting-started/).

**Coming from NextUI or another setup?** This installer does not migrate existing cards, games, saves, save states or settings. Keep the old card and make a backup before any migration; saves may need extra attention. The script refuses nonempty destinations.

## What you need

- The original TrimUI Brick, with stock TrimUI firmware **1.1.1 or newer**. Other devices need their own NX Redux release.
- A separate, empty, reliable microSD card, formatted exFAT.
- A Windows, macOS or Linux computer with an SD card reader and internet access. macOS/Linux also need `curl`, `unzip` and Python 3.

Formatting erases a card. Check you selected the correct card and back up anything on it first. The scripts do not format cards.

## Prepare the card

1. Insert the empty, formatted card in the computer.
2. Clone this repository, then run the matching command. Check the destination carefully:

   **Windows PowerShell** (replace `E` with the card's drive letter):

   ```powershell
   git clone https://github.com/Hkattelu/trimui-brick-easy-setup
   cd trimui-brick-easy-setup
   .\scripts\setup.ps1 -Drive E
   ```

   **macOS / Linux** (replace the path with your card's mount point):

   ```bash
   git clone https://github.com/Hkattelu/trimui-brick-easy-setup
   cd trimui-brick-easy-setup
   bash scripts/setup.sh "/Volumes/YOUR_SD_CARD"
   ```

3. Safely eject the card, insert it in the Brick and turn it on. Let installation finish without turning off the device. Keep `MinUI.zip` zipped.
4. Add your own games and, where needed, BIOS files. The [NX Redux guide](https://nxredux.com/getting-started/) explains folder names and the first boot.

The release includes NX Redux's emulator and tool packages. This project does not download community paks automatically. Later updates are available from **Settings → About** over Wi-Fi.

## Games and credits

See [GAMES.md](GAMES.md) for a suggested game list. This project does not distribute games, BIOS files or music. NX Redux is developed by its [contributors](https://github.com/nx-redux/nx-handheld); see their [documentation and licenses](https://nxredux.com/reference/licenses/). This repository is MIT licensed; see [LICENSE](LICENSE).
