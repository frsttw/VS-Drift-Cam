param([Parameter(Mandatory=$true)][string]$AssettoCorsaPath)
$ErrorActionPreference = 'Stop'
$game = (Resolve-Path -LiteralPath $AssettoCorsaPath).Path
$camera = Join-Path $game 'extension\lua\chaser-camera\kirbycam\camera.lua'
if (-not (Test-Path -LiteralPath $camera)) { throw 'Install KirbyCam 1.0b-public first.' }
$source = [IO.File]::ReadAllText($camera)
if ($source.Contains('VSKirbyCam_v1')) { throw 'The KirbyCam panel is already installed.' }
$patches = Get-Content -LiteralPath (Join-Path $PSScriptRoot 'kirbycam-patches.json') -Raw | ConvertFrom-Json
foreach ($patch in $patches) {
    if (-not $source.Contains($patch[0])) { throw "Unsupported KirbyCam version: missing $($patch[0]). No files changed." }
    $source = $source.Replace($patch[0], $patch[1])
}
$source = $source.Replace('local OPT_baseFOV = 65 --base vertical FOV', '')
$source = $source.Replace('local OPT_dynamicFOV = false --enable speed-based FOV increase (arcade-like)', '')
$stamp = Get-Date -Format 'yyyyMMdd-HHmmss'
Copy-Item -LiteralPath $camera -Destination ($camera + '.before-vs-panel-' + $stamp)
$app = Join-Path $game 'apps\lua\DriftCameraControl'
if (Test-Path -LiteralPath $app) {
    $backup = Join-Path $game ('mod-backups\vs-kirby-panel-' + $stamp)
    New-Item -ItemType Directory -Path $backup -Force | Out-Null
    Copy-Item -LiteralPath $app -Destination $backup -Recurse
}
New-Item -ItemType Directory -Path $app -Force | Out-Null
Copy-Item -Path (Join-Path $PSScriptRoot 'apps\lua\DriftCameraControl\*') -Destination $app -Force
$shared = [IO.File]::ReadAllText((Join-Path $app 'shared.lua'))
[IO.File]::WriteAllText($camera, $shared + "`n" + $source, [Text.UTF8Encoding]::new($false))
Write-Output 'Installed. Select KirbyCam in CSP > Chaser Camera, restart the session, and open VS Drift Cam.'
