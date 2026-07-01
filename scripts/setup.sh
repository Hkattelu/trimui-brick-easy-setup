#!/usr/bin/env bash
# One-shot NextUI setup for the TrimUI Brick (tg5040) on macOS / Linux.
# Installs only free, open-source software onto an already-exFAT-formatted SD card.
# You add your own ROMs / BIOS / music afterward.
#
# Usage: ./setup.sh "/Volumes/YOUR_SD_CARD"
set -euo pipefail

SD="${1:-}"
if [[ -z "$SD" || ! -d "$SD" ]]; then
  echo "Usage: $0 <path-to-exFAT-SD-card>    (e.g. /Volumes/NEXTUI)"
  exit 1
fi

command -v curl  >/dev/null || { echo "curl is required"; exit 1; }
command -v unzip >/dev/null || { echo "unzip is required"; exit 1; }

PLATFORM="tg5040"
WORK="$(mktemp -d)"
trap 'rm -rf "$WORK"' EXIT

echo "==> This will add NextUI files to: $SD"
read -r -p "    Continue? [y/N] " ans
[[ "$ans" =~ ^([yY]|[yY][eE][sS])$ ]] || { echo "Aborted."; exit 0; }

# ------------------------------------------------------------------ 1. NextUI OS
echo "==> Fetching latest NextUI release..."
NEXTUI_URL="$(curl -sL https://api.github.com/repos/LoveRetro/NextUI/releases/latest \
  | grep browser_download_url | grep -- '-all.zip' | head -1 | cut -d '"' -f4)"
[[ -n "$NEXTUI_URL" ]] || { echo "Could not find the NextUI -all.zip asset"; exit 1; }
echo "    downloading $(basename "$NEXTUI_URL")"
curl -L "$NEXTUI_URL" -o "$WORK/nextui-all.zip"
unzip -oq "$WORK/nextui-all.zip" -d "$SD"
echo "    OK  NextUI installed"

# repo  asset  destsub  folder
install_pak() {
  echo "==> $4"
  curl -sL "https://github.com/$1/releases/latest/download/$2" -o "$WORK/$2"
  mkdir -p "$SD/$3/$4"
  unzip -oq "$WORK/$2" -d "$SD/$3/$4"
}

# ------------------------------------------------------------------ 2. emulators
install_pak "josegonzalez/minui-nintendo-ds-pak" "NDS.pak.zip" "Emus/$PLATFORM" "NDS.pak"
install_pak "josegonzalez/minui-n64-pak"         "N64.pak.zip" "Emus/$PLATFORM" "N64.pak"
install_pak "ben16w/minui-psp"                   "PSP.pak.zip" "Emus/$PLATFORM" "PSP.pak"
mkdir -p "$SD/Roms/Nintendo DS (NDS)" "$SD/Roms/Nintendo 64 (N64)" "$SD/Roms/Sony PSP (PSP)"

# ------------------------------------------------------------------ 3. tools
install_pak "Leviathanium/NextUI-Theme-Manager"         "Theme.Manager.pak.zip"    "Tools/$PLATFORM" "Theme-Manager.pak"
install_pak "josegonzalez/minui-artwork-scraper-pak"    "Artwork.Scraper.pak.zip"  "Tools/$PLATFORM" "Artwork Scraper.pak"
install_pak "tyrannotorus/c-trimui-trimpod-classic-pak" "Trimpod.pak.zip"          "Tools/$PLATFORM" "Trimpod.pak"
install_pak "ericreinsmidt/nextui-fontleroy"            "Fontleroy.tg5040.pak.zip" "Tools/$PLATFORM" "Fontleroy.pak"

# ------------------------------------------------------------------ 4. music folder
mkdir -p "$SD/Music"

echo ""
echo "DONE. Next steps:"
echo "  1. Add your own ROMs under Roms/ (a console appears once its folder has a game)."
echo "  2. (PS1, optional) put your own psxonpsp660.bin in Bios/PS/."
echo "  3. Add .mp3 files to Music/ for TrimPod Classic."
echo "  4. Eject the card SAFELY, boot the Brick (first boot self-installs)."
echo "  5. Theme: Tools -> Theme Manager -> Sync Catalog -> Download -> Consolized."
