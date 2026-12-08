# VS Drift Cam

Live camera controls for Assetto Corsa, with a red and black interface and persistent settings.

![VS Drift Cam artwork](apps/lua/DriftCameraControl/cover.png)

## Features

- Adjust camera height and distance while driving.
- Set pitch, yaw and horizon roll independently.
- Adjust acceleration and braking movement with **G-force strength** (zero disables it).
- Tune base field of view and speed-dependent FOV boost.
- Save automatically and restore defaults with one click.
- Keep the drift camera's existing movement and velocity tracking.

## Requirements

Assetto Corsa for Windows, Content Manager, Custom Shaders Patch with Lua apps and Chaser Camera support, and [DriftyCam by 28FURKAN28](https://www.overtake.gg/downloads/driftycam-chaser-camera-kirbycam-edit.67938/).

DriftyCam is a separate dependency. This repository does not distribute its source or the commercial Dream package. The installer patches your existing camera and creates backups.

## Install

1. Download and extract the latest release.
2. Install DriftyCam separately.
3. Open PowerShell in the extracted folder and run:

```powershell
.\Install.ps1 -AssettoCorsaPath 'C:\Program Files (x86)\Steam\steamapps\common\assettocorsa'
```

Use your actual game folder. The installer never downloads or runs third-party software.

4. In Content Manager, enable **Settings  >  Custom Shaders Patch  >  Chaser Camera  >  Active** and select **DriftyCam**. If you use an alternative script for the second camera, select DriftyCam there too.
5. Restart the driving session and open **VS Drift Cam** from the in-game apps sidebar.

Height and distance are offsets from the existing chase camera settings. Rotation changes the viewing direction; yaw does not orbit the camera position. Settings are saved under `Documents/Assetto Corsa/cfg/drift_camera_controls.txt`.

## Uninstall

Close the game, restore the `camera.lua.before-vs-drift-cam-*` backup as `camera.lua`, and remove `apps/lua/DriftCameraControl`. Keep your settings file if you plan to reinstall.

## Compatibility

The installer checks expected source markers before patching. Existing VS Drift Cam v2 installations can be upgraded with the same installer. Modified DriftyCam versions may require adaptation. Back up your installation before upgrading CSP or camera scripts. The interface controls the external DriftyCam camera only.

## Credits

Maintained by [frsttw](https://github.com/frsttw). DriftyCam is by 28FURKAN28, based on KirbyCam by kirbyguy22 and the CSP base camera by x4fab. Those camera scripts retain their original authorship and terms. VS Drift Cam's original code is available under the MIT license. The supplied cover artwork is excluded from that license.
