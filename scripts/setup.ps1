#Requires -Version 5.1
<# Prepare an EMPTY SD card for NX Redux on the original TrimUI Brick.
   Example: .\scripts\setup.ps1 -Drive E
   The card is never formatted by this script. #>
[CmdletBinding(DefaultParameterSetName = 'Drive')]
param(
    [Parameter(Mandatory = $true, ParameterSetName = 'Drive')]
    [ValidatePattern('^[A-Za-z]$')]
    [string]$Drive,
    [Parameter(Mandatory = $true, ParameterSetName = 'Path')]
    [string]$Destination,
    [switch]$Yes
)

$ErrorActionPreference = 'Stop'
[Net.ServicePointManager]::SecurityProtocol = [Net.SecurityProtocolType]::Tls12
$ProgressPreference = 'SilentlyContinue'
$root = if ($PSCmdlet.ParameterSetName -eq 'Drive') { "${Drive}:\" } else { $Destination }
if (-not (Test-Path -LiteralPath $root -PathType Container)) { throw "Destination not found: $root" }
$root = (Resolve-Path -LiteralPath $root).Path

function Assert-EmptyDestination {
    # Some operating systems create these folders automatically on a fresh card.
    $ignored = @('System Volume Information', '$RECYCLE.BIN', '.Spotlight-V100', '.Trashes', '.fseventsd')
    $items = @(Get-ChildItem -LiteralPath $root -Force | Where-Object { $_.Name -notin $ignored })
    if ($items.Count -gt 0) {
        throw "Destination is not empty: $root. This installer is for a fresh card only; it cannot update or migrate an existing card."
    }
}
Assert-EmptyDestination
if ($PSCmdlet.ParameterSetName -eq 'Drive') {
    $volume = Get-Volume -DriveLetter $Drive -ErrorAction SilentlyContinue
    if ($volume -and $volume.DriveType -ne 'Removable') {
        Write-Warning "Drive $Drive reports as $($volume.DriveType). Confirm it is the SD card."
    }
}
if (-not $Yes) {
    $answer = Read-Host "Install NX Redux for the original Brick to empty destination '$root'? [y/N]"
    if ($answer -notmatch '^(y|yes)$') { Write-Host 'Cancelled.'; return }
}

$work = Join-Path ([IO.Path]::GetTempPath()) ('nxredux-setup-' + [guid]::NewGuid().ToString('N'))
New-Item -ItemType Directory -Path $work | Out-Null
try {
    $headers = @{ 'User-Agent' = 'trimui-brick-easy-setup' }
    $release = Invoke-RestMethod -Uri 'https://api.github.com/repos/nx-redux/nx-handheld/releases/latest' -Headers $headers
    $assets = @($release.assets | Where-Object { $_.name -match '^NXRedux-v[^/]+-brick\.zip$' })
    if ($assets.Count -ne 1) { throw 'Could not identify exactly one official original-Brick release archive.' }
    $asset = $assets[0]
    $zip = Join-Path $work $asset.name
    Write-Host "Downloading NX Redux $($release.tag_name) for Brick..."
    Invoke-WebRequest -Uri $asset.browser_download_url -OutFile $zip -UseBasicParsing -Headers $headers
    if ((Get-Item -LiteralPath $zip).Length -ne [long]$asset.size) { throw 'Download size does not match the release metadata.' }
    $unpacked = Join-Path $work 'release'
    Expand-Archive -LiteralPath $zip -DestinationPath $unpacked
    if (-not (Test-Path -LiteralPath (Join-Path $unpacked 'MinUI.zip') -PathType Leaf) -or
        -not (Test-Path -LiteralPath (Join-Path $unpacked 'trimui') -PathType Container)) {
        throw 'The release archive is missing MinUI.zip or trimui/; nothing was copied to the card.'
    }
    Assert-EmptyDestination
    Write-Host "Copying NX Redux $($release.tag_name) to $root..."
    Get-ChildItem -LiteralPath $unpacked -Force | Copy-Item -Destination $root -Recurse
    Write-Host 'Done. Safely eject the card, put it in the Brick, and power on. Leave MinUI.zip zipped.'
} finally {
    if (Test-Path -LiteralPath $work) { Remove-Item -LiteralPath $work -Recurse -Force }
}
