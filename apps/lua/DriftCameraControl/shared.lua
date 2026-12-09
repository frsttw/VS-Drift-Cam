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
