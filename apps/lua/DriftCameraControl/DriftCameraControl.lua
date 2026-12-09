local cameraControls = ac.connect{
  ac.StructItem.key('VSKirbyCam_v1'),
  ready = ac.StructItem.boolean(),
  height = ac.StructItem.double(),
  distance = ac.StructItem.double(),
  fov = ac.StructItem.double(),
  speedFov = ac.StructItem.double(),
  pitch = ac.StructItem.double(),
  yaw = ac.StructItem.double(),
  roll = ac.StructItem.double(),
  gforce = ac.StructItem.double()
}
local settingsPath = ac.getFolder(ac.FolderID.ACDocuments) .. '/cfg/vs_kirby_camera_controls.txt'
local function loadCameraControls()
  if cameraControls.ready then return end
  local values = {}
  for value in (io.load(settingsPath) or ''):gmatch('[^,]+') do values[#values + 1] = tonumber(value) end
  cameraControls.height = math.clamp(values[1] or 0, -3, 3)
  cameraControls.distance = math.clamp(values[2] or 0, -3, 12)
  cameraControls.fov = math.clamp(values[3] or 65, 30, 100)
  cameraControls.speedFov = math.clamp(values[4] or 0, 0, 45)
  cameraControls.pitch = math.clamp(values[5] or 0, -40, 40)
  cameraControls.yaw = math.clamp(values[6] or 0, -90, 90)
  cameraControls.roll = math.clamp(values[7] or 0, -45, 45)
  cameraControls.gforce = math.clamp(values[8] or 1, 0, 2)
  cameraControls.ready = true
end
loadCameraControls()

local saveDelay = -1
local defaults = {height=0, distance=0, fov=65, speedFov=0, pitch=0, yaw=0, roll=0, gforce=1}
local function saveSettings()
  io.save(settingsPath, string.format('%.4f,%.4f,%.4f,%.4f,%.4f,%.4f,%.4f,%.4f', cameraControls.height, cameraControls.distance, cameraControls.fov, cameraControls.speedFov, cameraControls.pitch, cameraControls.yaw, cameraControls.roll, cameraControls.gforce))
end
local function control(label, key, low, high, format)
  ui.text(label)
  ui.setNextItemWidth(420)
  local value, changed = ui.slider('##' .. key, cameraControls[key], low, high, format)
  if changed then cameraControls[key] = value; saveDelay = 0.35 end
end
function script.windowMain()
  ui.drawRectFilled(vec2(0,0), vec2(860,600), rgbm(0.035,0.035,0.045,1), 12)
  ui.drawImageRounded(ac.getFolder(ac.FolderID.ACApps) .. '/lua/DriftCameraControl/cover.png', vec2(14,14), vec2(314,540), rgbm(1,1,1,0.8), vec2(0,0), vec2(1,1), 12)
  ui.drawRectFilled(vec2(330,14), vec2(810,540), rgbm(0.065,0.065,0.075,1), 12)
  ui.drawRectFilled(vec2(350,36), vec2(400,40), rgbm(0.9,0.03,0.09,1), 2)
  ui.pushStyleColor(ui.StyleColor.SliderGrab, rgbm(0.9,0.03,0.09,1))
  ui.pushStyleColor(ui.StyleColor.SliderGrabActive, rgbm(1,0.13,0.2,1))
  ui.pushStyleColor(ui.StyleColor.Button, rgbm(0.42,0.025,0.05,1))
  ui.pushStyleColor(ui.StyleColor.ButtonHovered, rgbm(0.7,0.03,0.08,1))
  ui.setCursor(vec2(350,54))
  ui.text('VS DRIFT CAM')
  ui.setCursor(vec2(350,82))
  ui.text('KIRBYCAM LIVE CONTROLS / v3.0')
  ui.setCursor(vec2(350,120))
  ui.childWindow('controls', vec2(440,360), false, function()
    ui.text('POSITION')
    control('Height', 'height', -3, 3, '%.2f m')
    control('Distance', 'distance', -3, 12, '%.2f m')
    ui.separator()
    ui.text('ROTATION')
    control('Pitch / Up - Down', 'pitch', -40, 40, '%.1f deg')
    control('Yaw / Left - Right', 'yaw', -90, 90, '%.1f deg')
    control('Roll / Horizon tilt', 'roll', -45, 45, '%.1f deg')
    ui.separator()
    ui.text('MOTION')
    control('KirbyCam G-force (1 = original)', 'gforce', 0, 2, '%.2f')
    ui.separator()
    ui.text('LENS')
    control('Field of view', 'fov', 30, 100, '%.0f deg')
    control('Speed FOV boost', 'speedFov', 0, 45, '%.0f deg')
  end)
  ui.setCursor(vec2(350,490))
  if ui.button('Reset camera', vec2(200,32)) then
    for key,value in pairs(defaults) do cameraControls[key]=value end
    saveSettings()
  end
  ui.setCursor(vec2(350,530))
  ui.text('Changes apply live and save automatically.')
  ui.popStyleColor(4)
end
function script.update(dt)
  if saveDelay >= 0 then
    saveDelay = saveDelay - dt
    if saveDelay < 0 then saveSettings() end
  end
end
