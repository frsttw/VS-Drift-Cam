# VS Drift Cam

Live in-game controls for KirbyCam 1.0b-public, with a red and black panel.

![Panel artwork](apps/lua/DriftCameraControl/cover.png)

## Features

- Adjust camera height, distance, pitch, yaw and horizon roll live.
- Set vertical FOV and speed-dependent FOV boost.
- Scale KirbyCam's existing G-force effects: 1 is original, 0 disables them.
- Save settings automatically, separately from older VS Drift Cam profiles.

KirbyCam retains its original velocity tracking, smoothing and camera movement. The panel does not add road-following logic or a second camera simulation.

## Installation

1. Install [KirbyCam 1.0b-public](https://www.overtake.gg/downloads/kirbycam-chaser-cam-for-custom-shaders-patch.45987/), Content Manager and Custom Shaders Patch.
2. Extract this project and run PowerShell in its folder:

```powershell
.\Install.ps1 -AssettoCorsaPath 'C:\Program Files (x86)\Steam\steamapps\common\assettocorsa'
```

3. Select **KirbyCam** in Content Manager > Settings > Custom Shaders Patch > Chaser Camera. Select it for the alternative camera too if that option is enabled.
4. Restart the driving session and open **VS Drift Cam** from the apps sidebar.

The author recommends a starting distance of 3.1 m, height of 1 m and pitch of 0 in Assetto Corsa's chase camera settings. Panel height and distance are offsets from those settings. Defaults use 65-degree vertical FOV, no speed FOV boost and original G-force strength.

Settings are saved in `Documents/Assetto Corsa/cfg/vs_kirby_camera_controls.txt`.

## Upgrading from v2

Install a fresh original KirbyCam before running this installer. Older DriftyCam installations and their settings are left available; choose KirbyCam to use this version. The installer backs up the existing panel and camera before writing changes.

## Uninstall

Restore the `camera.lua.before-vs-panel-*` backup and your previous panel backup. Select the desired camera script in Content Manager.

## Credits and license

Maintained by [frsttw](https://github.com/frsttw). KirbyCam is by kirbyguy22, based on x4fab's camera. This project distributes only the panel and integration patches; install KirbyCam separately. Preserve KirbyCam's original credits and terms. The panel code is MIT licensed; the cover artwork is excluded from that license.
