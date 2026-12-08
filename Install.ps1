param([Parameter(Mandatory=$true)][string]$AssettoCorsaPath)
$ErrorActionPreference = 'Stop'
$game = (Resolve-Path -LiteralPath $AssettoCorsaPath).Path
$camera = Join-Path $game 'extension\lua\chaser-camera\driftycam\camera.lua'
$appSource = Join-Path $PSScriptRoot 'apps\lua\DriftCameraControl'
if (-not (Test-Path -LiteralPath $camera)) { throw 'Install DriftyCam before installing VS Drift Cam.' }
$source = [IO.File]::ReadAllText($camera)
if ($source.Contains('VSDriftCam_v2')) { throw 'VS Drift Cam v2 is already installed. Restore the camera backup before reinstalling.' }
$cameraBackup = $camera + '.before-vs-drift-cam-' + (Get-Date -Format 'yyyyMMdd-HHmmss')
Copy-Item -LiteralPath $camera -Destination $cameraBackup
if ($source.Contains("ac.StructItem.key('DriftCameraControl_v1')")) {
    $start = $source.IndexOf('--------')
    if ($start -lt 0) { throw 'Unrecognized camera header.' }
    $source = $source.Substring($start)
    $source = $source.Replace(' + cameraControls.height', '')
    $source = $source.Replace('math.max(1.5, cameraParameters.distance + wheelbase + cameraControls.distance)', 'cameraParameters.distance + (wheelbase)')
    $source = $source.Replace('cameraControls.speedFov*', '35*')
    $source = $source.Replace('ac.Camera.fov = cameraControls.fov + fovAdd', 'ac.Camera.fov = OPT_baseFOV + fovAdd')
}
$required = @('local height = cameraParameters.height', 'local distance = cameraParameters.distance + (wheelbase)', 'ac.Camera.direction = cameraDir', 'ac.Camera.fov = OPT_baseFOV + fovAdd')
foreach ($marker in $required) {
    if (-not $source.Contains($marker)) { throw "Unsupported camera version: missing $marker. No camera files changed." }
}
$source = $source.Replace('local height = cameraParameters.height', 'local height = cameraParameters.height + cameraControls.height')
$source = $source.Replace('local distance = cameraParameters.distance + (wheelbase)', 'local distance = math.max(1.5, cameraParameters.distance + wheelbase + cameraControls.distance)')
$source = [regex]::Replace($source, '\d+\*math.sin\(math.atan\(\(carSpeedSmooth.val\)/50\)\)', 'cameraControls.speedFov*math.sin(math.atan((carSpeedSmooth.val)/50))')
$source = $source.Replace('ac.Camera.fov = OPT_baseFOV + fovAdd', 'ac.Camera.fov = math.clamp(cameraControls.fov + fovAdd, 30, 135)')
$source = $source.Replace('  ac.Camera.direction = cameraDir', @'
  cameraDir:rotate(quat.fromAngleAxis(math.radians(cameraControls.yaw), vec3(0,1,0)))
  local controlRight = math.cross(cameraDir, vec3(0,1,0)):normalize()
  cameraDir:rotate(quat.fromAngleAxis(math.radians(cameraControls.pitch), controlRight))
  ac.Camera.direction = cameraDir
'@)
$source = [regex]::Replace($source, '(?m)^\s*ac\.Camera\.up = .+$', @'
  local controlUp = vec3(0,1,0)
  controlUp:rotate(quat.fromAngleAxis(math.radians(cameraControls.roll), cameraDir))
  ac.Camera.up = controlUp
'@)
$shared = [IO.File]::ReadAllText((Join-Path $appSource 'shared.lua'))
$destination = Join-Path $game 'apps\lua\DriftCameraControl'
if (Test-Path -LiteralPath $destination) {
    $appBackup = Join-Path $game ('extension\config\vs-drift-cam-backups\' + (Get-Date -Format 'yyyyMMdd-HHmmss'))
    New-Item -ItemType Directory -Force -Path $appBackup | Out-Null
    Copy-Item -LiteralPath $destination -Destination $appBackup -Recurse
}
New-Item -ItemType Directory -Force -Path $destination | Out-Null
Copy-Item -Path (Join-Path $appSource '*') -Destination $destination -Force
[IO.File]::WriteAllText($camera, $shared + "`r`n" + $source, [Text.UTF8Encoding]::new($false))
Write-Output "Installed VS Drift Cam. Camera backup: $cameraBackup"
Write-Output 'Restart your session. Enable CSP > Chaser Camera and select DriftyCam. Open VS Drift Cam from the in-game apps menu.'
