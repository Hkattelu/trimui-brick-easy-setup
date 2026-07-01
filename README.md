# TrimUI Brick — Easy NextUI Setup

A one-command setup that turns a blank SD card into a ready-to-play **[NextUI](https://github.com/LoveRetro/NextUI)** card for the **TrimUI Brick** — with extra emulators, handy tools, and a music player already installed. Then you just drop in your own games.

> **This installs only free, open-source software.** It contains **no** games (ROMs), BIOS files, or music — you supply those yourself, from cartridges/discs you own. See [Legal](#legal).

## What you get

- **NextUI** — the custom OS (clean MinUI-style launcher, WiFi, box art, shaders, game switcher, RetroAchievements)
- **Extra emulators** (on top of the built-in NES / SNES / GB / GBC / GBA / Genesis / PS1 cores):
  - Nintendo DS (DraStic)
  - Nintendo 64 (mupen64plus)
  - PSP (PPSSPP)
- **Tools:**
  - **Theme Manager** — browse & apply themes on-device (grab **Consolized** for a slick console look)
  - **Artwork Scraper** — auto-download box art for your library
  - **TrimPod Classic** — an iPod-style music player with visualizers
  - **Fontleroy** — font manager
- A `Music/` folder wired up for TrimPod.

## You'll need

- A TrimUI Brick
- A microSD card (64 GB+ recommended), formatted **exFAT**
- A computer (Windows, macOS, or Linux) with a card reader

## Setup

### 1. Format the SD card as exFAT
- **Windows:** right-click the drive in File Explorer → Format → File system **exFAT** → Quick Format.
- **macOS:** Disk Utility → select the card → Erase → Format **exFAT**.

> Cards over 32 GB can't be FAT32 in the standard formatter — **exFAT is correct** and NextUI supports it on the Brick.

### 2. Run the setup script

**Windows (PowerShell):**
```powershell
git clone https://github.com/Hkattelu/trimui-brick-easy-setup
cd trimui-brick-easy-setup
# if the script is blocked by policy, unblock it for this session:
Set-ExecutionPolicy -Scope Process Bypass -Force
.\scripts\setup.ps1 -Drive E      # <- replace E with your SD card's drive letter
```

**macOS / Linux:**
```bash
git clone https://github.com/Hkattelu/trimui-brick-easy-setup
cd trimui-brick-easy-setup
chmod +x scripts/setup.sh
./scripts/setup.sh "/Volumes/YOUR_SD_CARD"     # <- your card's mount path
```

The script downloads the **latest** NextUI + all the paks straight from their authors and lays them onto the card. Takes a couple of minutes.

### 3. Add your own games, BIOS, and music
Drop ROMs into the matching folder under `Roms/`. The parenthetical tag in each folder name is what maps a game to its emulator:

| System | Folder | Notes |
|---|---|---|
| NES | `Roms/Nintendo Entertainment System (FC)` | |
| SNES | `Roms/Super Nintendo Entertainment System (SFC)` | `.zip` is fine |
| Game Boy / Color | `Roms/Game Boy (GB)` · `Roms/Game Boy Color (GBC)` | |
| Game Boy Advance | `Roms/Game Boy Advance (GBA)` | raw `.gba` |
| Nintendo 64 | `Roms/Nintendo 64 (N64)` | `.z64` / `.n64` |
| Nintendo DS | `Roms/Nintendo DS (NDS)` | raw `.nds` (**not** zipped) |
| PlayStation | `Roms/Sony PlayStation (PS)` | `.chd`, or `.cue`+`.bin` |
| PSP | `Roms/Sony PSP (PSP)` | `.iso` / `.chd` |

> **A console only appears in the menu once its folder has at least one game** — empty systems stay hidden. So don't panic if you only see a few at first.

**Multi-disc PS1 games** — make a subfolder + an `.m3u` playlist so the game shows as one entry with in-game disc swapping:
```
Roms/Sony PlayStation (PS)/Final Fantasy VII (USA)/
  Final Fantasy VII (USA).m3u            <- one disc's .cue per line
  Final Fantasy VII (USA) (Disc 1).cue
  Final Fantasy VII (USA) (Disc 1).bin
  Final Fantasy VII (USA) (Disc 2).cue
  Final Fantasy VII (USA) (Disc 2).bin
  ...
```

**Music:** drop `.mp3` files into `Music/` — that's where TrimPod Classic reads from.

**PS1 BIOS (optional):** most games run fine without it. If one misbehaves, put your own `psxonpsp660.bin` in `Bios/PS/`.

### 4. First boot
**Eject the card safely** (don't just yank it — that can corrupt exFAT). Put it in the Brick and power on: NextUI self-installs on the first boot and shuts down — power on again and you're in.

Apply the theme: **Tools → Theme Manager → Sync Catalog → Download Themes → Consolized.**

## What to play
See **[GAMES.md](GAMES.md)** for a curated backlog of the all-time classics worth loading up.

## Legal
This project installs only free, open-source software and creates empty folders. It ships **no** copyrighted games, BIOS, or music. Dump your own cartridges/discs — don't download games you don't own. Every emulator/tool pak is fetched from its author's official GitHub release at setup time (this repo doesn't rehost them).

## Credits
- [NextUI](https://github.com/LoveRetro/NextUI) by LoveRetro · [Pak Store](https://github.com/UncleJunVIP/nextui-pak-store)
- Paks: [josegonzalez](https://github.com/josegonzalez) (DS, N64, Artwork Scraper) · [ben16w](https://github.com/ben16w/minui-psp) (PSP) · [Leviathanium](https://github.com/Leviathanium/NextUI-Theme-Manager) (Theme Manager) · [tyrannotorus](https://github.com/tyrannotorus/c-trimui-trimpod-classic-pak) (TrimPod Classic) · [ericreinsmidt](https://github.com/ericreinsmidt/nextui-fontleroy) (Fontleroy)
- Consolized theme by Gamnrd (via the NextUI Themes catalog)

MIT licensed — see [LICENSE](LICENSE).
