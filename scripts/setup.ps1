#Requires -Version 5.1
<#
.SYNOPSIS
    One-shot NextUI setup for the TrimUI Brick (tg5040).
    Downloads the latest NextUI + emulator/tool paks and lays them onto an
    already-exFAT-formatted SD card. It installs only free, open-source software;
    you add your own ROMs / BIOS / music afterward.

.PARAMETER Drive
    The SD card's drive letter, e.g. E

.PARAMETER Yes
    Skip the confirmation prompt.

.EXAMPLE
    .\setup.ps1 -Drive E
#>
[CmdletBinding()]
param(
    [Parameter(Mandatory = $true)]
    [ValidatePattern('^[A-Za-z]$')]
    [string]$Drive,
    [switch]$Yes
)

$ErrorActionPreference = 'Stop'
[Net.ServicePointManager]::SecurityProtocol = [Net.SecurityProtocolType]::Tls12
$ProgressPreference = 'SilentlyContinue'

$Root     = "${Drive}:\"
$Platform = 'tg5040'
$UA       = @{ 'User-Agent' = 'trimui-brick-easy-setup' }

function Info($m) { Write-Host "==> $m" -ForegroundColor Cyan }
function Ok($m)   { Write-Host "    OK  $m" -ForegroundColor Green }
function Warn($m) { Write-Host "    !!  $m" -ForegroundColor Yellow }

# ---------------------------------------------------------------- safety checks
if (-not (Test-Path $Root)) {
    throw "Drive $Root not found. Insert the SD card and format it exFAT first."
}
$vol = Get-Volume -DriveLetter $Drive -ErrorAction SilentlyContinue
if ($vol -and $vol.DriveType -ne 'Removable') {
    Warn "Drive $Drive reports as '$($vol.DriveType)', NOT removable."
    Warn "Make ABSOLUTELY sure this is your SD card and not an internal disk."
}
if (-not $Yes) {
    $label = if ($vol) { $vol.FileSystemLabel } else { '' }
    $size  = if ($vol) { [math]::Round($vol.Size / 1GB, 1) } else { '?' }
    $ans = Read-Host "Install NextUI onto ${Root} (label '$label', $size GB)? [y/N]"
    if ($ans -notmatch '^(y|yes)$') { Info 'Aborted.'; return }
}

$Work = Join-Path $env:TEMP ("nextui-setup-" + (Get-Random))
New-Item -ItemType Directory -Force -Path $Work | Out-Null

function Get-Latest($repo) {
    Invoke-RestMethod -Uri "https://api.github.com/repos/$repo/releases/latest" -Headers $UA
}
function Fetch($url, $out) {
    Invoke-WebRequest -Uri $url -OutFile $out -UseBasicParsing -Headers $UA
}
function Install-Pak($repo, $asset, $destDir, $folder) {
    $zip = Join-Path $Work $asset
    Fetch "https://github.com/$repo/releases/latest/download/$asset" $zip
    $target = Join-Path $destDir $folder
    New-Item -ItemType Directory -Force -Path $target | Out-Null
    Expand-Archive -LiteralPath $zip -DestinationPath $target -Force
}

# ---------------------------------------------------------------- 1. NextUI OS
Info 'Fetching latest NextUI release...'
$rel = Get-Latest 'LoveRetro/NextUI'
$all = $rel.assets | Where-Object { $_.name -like '*-all.zip' } | Select-Object -First 1
if (-not $all) { throw 'Could not find the NextUI *-all.zip asset.' }
$nz = Join-Path $Work $all.name
Info "Downloading $($all.name) ($([math]::Round($all.size / 1MB, 0)) MB)..."
Fetch $all.browser_download_url $nz
Info 'Extracting NextUI to the card root...'
Expand-Archive -LiteralPath $nz -DestinationPath $Root -Force
Ok "NextUI $($rel.tag_name)"

# ---------------------------------------------------------------- 2. emulators
$emus = @(
    @{ name = 'Nintendo DS (DraStic)';     repo = 'josegonzalez/minui-nintendo-ds-pak'; asset = 'NDS.pak.zip'; folder = 'NDS.pak'; roms = 'Nintendo DS (NDS)' }
    @{ name = 'Nintendo 64 (mupen64plus)'; repo = 'josegonzalez/minui-n64-pak';         asset = 'N64.pak.zip'; folder = 'N64.pak'; roms = 'Nintendo 64 (N64)' }
    @{ name = 'PSP (PPSSPP)';              repo = 'ben16w/minui-psp';                   asset = 'PSP.pak.zip'; folder = 'PSP.pak'; roms = 'Sony PSP (PSP)' }
)
$emuDir = Join-Path $Root "Emus\$Platform"
New-Item -ItemType Directory -Force -Path $emuDir | Out-Null
foreach ($e in $emus) {
    Info "Emulator: $($e.name)"
    Install-Pak $e.repo $e.asset $emuDir $e.folder
    New-Item -ItemType Directory -Force -Path (Join-Path $Root ("Roms\" + $e.roms)) | Out-Null
    Ok "$($e.folder)  (+ Roms\$($e.roms))"
}

# ---------------------------------------------------------------- 3. tools
$tools = @(
    @{ name = 'Theme Manager';   repo = 'Leviathanium/NextUI-Theme-Manager';        asset = 'Theme.Manager.pak.zip';    folder = 'Theme-Manager.pak' }
    @{ name = 'Artwork Scraper'; repo = 'josegonzalez/minui-artwork-scraper-pak';    asset = 'Artwork.Scraper.pak.zip';  folder = 'Artwork Scraper.pak' }
    @{ name = 'TrimPod Classic'; repo = 'tyrannotorus/c-trimui-trimpod-classic-pak'; asset = 'Trimpod.pak.zip';          folder = 'Trimpod.pak' }
    @{ name = 'Fontleroy';       repo = 'ericreinsmidt/nextui-fontleroy';            asset = 'Fontleroy.tg5040.pak.zip'; folder = 'Fontleroy.pak' }
)
$toolDir = Join-Path $Root "Tools\$Platform"
New-Item -ItemType Directory -Force -Path $toolDir | Out-Null
foreach ($t in $tools) {
    Info "Tool: $($t.name)"
    Install-Pak $t.repo $t.asset $toolDir $t.folder
    Ok $t.folder
}

# ---------------------------------------------------------------- 4. music folder
New-Item -ItemType Directory -Force -Path (Join-Path $Root 'Music') | Out-Null

Remove-Item -Recurse -Force $Work -ErrorAction SilentlyContinue

Info 'DONE.'
Write-Host ''
Write-Host 'Next steps:' -ForegroundColor Cyan
Write-Host '  1. Add your own ROMs to the matching folder under Roms\ (a console appears once its folder has a game).'
Write-Host '  2. (PS1, optional) put your own psxonpsp660.bin in Bios\PS\ if a game misbehaves.'
Write-Host '  3. Add .mp3 files to Music\ for TrimPod Classic.'
Write-Host '  4. Eject the card SAFELY, put it in the Brick, power on -> NextUI self-installs on first boot.'
Write-Host '  5. Theme: Tools -> Theme Manager -> Sync Catalog -> Download -> Consolized.'
