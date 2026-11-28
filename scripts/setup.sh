#!/usr/bin/env bash
# Prepare an empty SD card for NX Redux on the original TrimUI Brick.
set -euo pipefail

SD="${1:-}"
if [[ -z "$SD" || ! -d "$SD" ]]; then
  echo "Usage: $0 <path-to-empty-SD-card>" >&2
  exit 1
fi
command -v curl >/dev/null || { echo 'curl is required' >&2; exit 1; }
command -v unzip >/dev/null || { echo 'unzip is required' >&2; exit 1; }
command -v python3 >/dev/null || { echo 'python3 is required' >&2; exit 1; }

check_empty() {
  local entry
  while IFS= read -r -d '' entry; do
    case "${entry##*/}" in
      'System Volume Information'|'$RECYCLE.BIN'|.Spotlight-V100|.Trashes|.fseventsd) ;;
      *) echo "Destination is not empty: $SD. Use a fresh card; this does not update or migrate an existing card." >&2; exit 1 ;;
    esac
  done < <(find "$SD" -mindepth 1 -maxdepth 1 -print0)
}
check_empty
printf "Install NX Redux for the original Brick to empty destination '%s'? [y/N] " "$SD"
read -r answer
[[ "$answer" =~ ^([yY]|[yY][eE][sS])$ ]] || { echo 'Cancelled.'; exit 0; }

WORK="$(mktemp -d)"
trap 'rm -rf "$WORK"' EXIT
curl -fsSL -H 'User-Agent: trimui-brick-easy-setup' https://api.github.com/repos/nx-redux/nx-handheld/releases/latest -o "$WORK/release.json"
python3 - "$WORK/release.json" "$WORK/asset.txt" <<'PY'
import json, re, sys
with open(sys.argv[1], encoding='utf-8') as f:
    release = json.load(f)
assets = [a for a in release['assets'] if re.fullmatch(r'NXRedux-v[^/]+-brick\.zip', a['name'])]
if len(assets) != 1:
    raise SystemExit('Could not identify exactly one original-Brick release archive.')
asset = assets[0]
with open(sys.argv[2], 'w', encoding='utf-8') as f:
    f.write(asset['browser_download_url'] + '\n' + str(asset['size']) + '\n')
print('Downloading NX Redux ' + release['tag_name'] + ' for Brick...')
PY
URL="$(sed -n '1p' "$WORK/asset.txt")"
SIZE="$(sed -n '2p' "$WORK/asset.txt")"
curl -fsSL "$URL" -o "$WORK/release.zip"
[[ "$(wc -c < "$WORK/release.zip" | tr -d ' ')" = "$SIZE" ]] || { echo 'Download size does not match release metadata.' >&2; exit 1; }
mkdir "$WORK/release"
unzip -q "$WORK/release.zip" -d "$WORK/release"
[[ -f "$WORK/release/MinUI.zip" && -d "$WORK/release/trimui" ]] || { echo 'Release is missing MinUI.zip or trimui/; nothing was copied.' >&2; exit 1; }
check_empty
echo "Copying release to $SD..."
cp -R "$WORK/release/." "$SD/"
echo 'Done. Safely eject the card, put it in the Brick, and power on. Leave MinUI.zip zipped.'
