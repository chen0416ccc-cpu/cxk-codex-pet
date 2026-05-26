param(
    [string]$DestinationRoot = (Join-Path $env:USERPROFILE ".codex\pets")
)

$ErrorActionPreference = "Stop"

$repoRoot = Split-Path -Parent $MyInvocation.MyCommand.Path
$sourceDir = Join-Path $repoRoot "pets\tieshan-kun"
$destinationDir = Join-Path $DestinationRoot "tieshan-kun"

if (-not (Test-Path -LiteralPath (Join-Path $sourceDir "pet.json"))) {
    throw "Missing pet.json in $sourceDir"
}

if (-not (Test-Path -LiteralPath (Join-Path $sourceDir "spritesheet.webp"))) {
    throw "Missing spritesheet.webp in $sourceDir"
}

New-Item -ItemType Directory -Force -Path $destinationDir | Out-Null
Copy-Item -LiteralPath (Join-Path $sourceDir "pet.json") -Destination $destinationDir -Force
Copy-Item -LiteralPath (Join-Path $sourceDir "spritesheet.webp") -Destination $destinationDir -Force

Write-Host "Installed TieShan Kun to $destinationDir"
Write-Host "Restart Codex, then select it from /pet or Appearance settings."
