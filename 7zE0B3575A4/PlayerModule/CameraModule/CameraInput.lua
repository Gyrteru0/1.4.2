-- [[ game.StarterPlayer.PlayerModule.CameraModule.CameraInput ]]
-- Decompiled with x2125.xyz
game:GetService("ContextActionService")
local UserInputService = game:GetService("UserInputService")
game:GetService("Players")
local UserGameSettings = UserSettings():GetService("UserGameSettings")
game:GetService("VRService")
local GuiService = game:GetService("GuiService")
local getUserFlag = require(script.Parent.Parent:WaitForChild("CommonUtils")).get("FlagUtil")
local flag = getUserFlag.getUserFlag("UserPSTextboxResetCameraInput")
local flag_2 = getUserFlag.getUserFlag("UserPlayerScriptsSupportTVRemoteKeycodes")
local CameraContext = script.Parent.Parent:WaitForChild("InputContexts"):WaitForChild("CameraContext")
local CameraRotationAction = CameraContext:WaitForChild("CameraRotationAction")
local CameraZoomAction = CameraContext:WaitForChild("CameraZoomAction")
local GamepadBinding = CameraRotationAction:WaitForChild("GamepadBinding")
local MicroGamepadBinding

if flag_2 then
	MicroGamepadBinding = CameraRotationAction:WaitForChild("MicroGamepadBinding")
else
	MicroGamepadBinding = nil
end

local MouseBinding = CameraRotationAction:WaitForChild("MouseBinding")
local TrackpadBinding = CameraRotationAction:WaitForChild("TrackpadBinding")
local CameraToggleAction = CameraContext:WaitForChild("CameraToggleAction")
local CameraPanActiveAction = CameraContext:WaitForChild("CameraPanActiveAction")
local flag_3 = 1

local function updateCameraYInvert() --[[ Line: 38 ]]
	--[[
	Upvalues:
		[1] = UserGameSettings
		[2] = flag_3
		[3] = CameraRotationAction
	--]]
	local Vector2Scale = UserGameSettings:GetCameraYInvertValue()

	if Vector2Scale ~= flag_3 then
		flag_3 = Vector2Scale

		for index, Vector2Scale_2 in CameraRotationAction:GetChildren() do
			if not Vector2Scale_2:IsA("InputBinding") then
				continue
			end

			Vector2Scale = Vector2Scale_2.Vector2Scale
			Vector2Scale_2.Vector2Scale = Vector2.new(Vector2Scale.X, -Vector2Scale.Y)
		end
	end
end

local function updateMouseCameraSensitivity() --[[ Line: 59 ]]
	--[[
	Upvalues:
		[1] = UserGameSettings
		[2] = MouseBinding
		[3] = TrackpadBinding
	--]]
	local MouseSensitivity = UserGameSettings.MouseSensitivity
	MouseBinding.Scale = MouseSensitivity
	TrackpadBinding.Scale = MouseSensitivity
end

UserGameSettings:GetPropertyChangedSignal("GamepadCameraSensitivity"):Connect(function() --[[ Line: 52 ]]
	--[[
	Upvalues:
		[1] = GamepadBinding
		[2] = UserGameSettings
		[3] = flag_2
		[4] = MicroGamepadBinding
	--]]
	GamepadBinding.Scale = UserGameSettings.GamepadCameraSensitivity

	if flag_2 and MicroGamepadBinding then
		MicroGamepadBinding.Scale = UserGameSettings.GamepadCameraSensitivity
	end
end)
GamepadBinding.Scale = UserGameSettings.GamepadCameraSensitivity

if flag_2 and MicroGamepadBinding then
	MicroGamepadBinding.Scale = UserGameSettings.GamepadCameraSensitivity
end

UserGameSettings:GetPropertyChangedSignal("MouseSensitivity"):Connect(updateMouseCameraSensitivity)
local MouseSensitivity_2 = UserGameSettings.MouseSensitivity
MouseBinding.Scale = MouseSensitivity_2
TrackpadBinding.Scale = MouseSensitivity_2
updateCameraYInvert()

local function adjustTouchPitchSensitivity(Y: userdata) --[[ Line: 75 ]]
	local camera = workspace.CurrentCamera

	if not camera then
		return Y
	end

	local value = camera.CFrame:ToEulerAnglesYXZ()

	if Y.Y * value >= 0 then
		return Y
	end

	local value_2 = (1 - (math.abs(value) * 2 / math.pi) ^ 0.75) * 0.75 + 0.25
	return Vector2.new(1, value_2) * Y
end

local v_1 = {}
local amount = 0

local function incPanInputCount() --[[ Line: 106 ]]
	--[[
	Upvalues:
		[1] = amount
	--]]
	local v_2 = amount + 1
	amount = math.max(0, v_2)
end

local function decPanInputCount() --[[ Line: 110 ]]
	--[[
	Upvalues:
		[1] = amount
	--]]
	local v_3 = amount - 1
	amount = math.max(0, v_3)
end

local function resetPanInputCount() --[[ Line: 114 ]]
	--[[
	Upvalues:
		[1] = amount
	--]]
	amount = 0
end

local function getRotationActivated() --[[ Line: 118 ]]
	--[[
	Upvalues:
		[1] = amount
		[2] = CameraRotationAction
	--]]
	return amount > 0 and true or CameraRotationAction:GetState().Magnitude > 0
end
v_1.getRotationActivated = getRotationActivated

local function getPanActivated() --[[ Line: 123 ]]
	--[[
	Upvalues:
		[1] = amount
	--]]
	return amount > 0
end
v_1.getPanActivated = getPanActivated

local function getRotation(self) --[[ Line: 127 ]]
	--[[
	Upvalues:
		[1] = updateCameraYInvert
		[2] = CameraRotationAction
		[3] = UserInputService
		[4] = adjustTouchPitchSensitivity
	--]]
	updateCameraYInvert()
	local v_4 = CameraRotationAction:GetState() * self

	if UserInputService.PreferredInput == Enum.PreferredInput.Touch then
		v_4 = adjustTouchPitchSensitivity(v_4)
	end

	return v_4
end
v_1.getRotation = getRotation

local function getZoomDelta(self_2) --[[ Line: 136 ]]
	--[[
	Upvalues:
		[1] = CameraZoomAction
	--]]
	return CameraZoomAction:GetState() * self_2
end
v_1.getZoomDelta = getZoomDelta

CameraPanActiveAction.Pressed:Connect(incPanInputCount)
CameraPanActiveAction.Released:Connect(decPanInputCount)
local flag_4 = false

local function setInputEnabled(self_3) --[[ Line: 147 ]]
	--[[
	Upvalues:
		[1] = flag_4
		[2] = amount
		[3] = CameraZoomAction
		[4] = CameraRotationAction
		[5] = CameraPanActiveAction
	--]]
	if flag_4 == self_3 then
		return
	else
		amount = 0

		if self_3 then
			CameraZoomAction.Enabled = true
			CameraRotationAction.Enabled = true
			CameraPanActiveAction.Enabled = true
		else
			CameraZoomAction.Enabled = false
			CameraRotationAction.Enabled = false
			CameraPanActiveAction.Enabled = false
		end
	end
end
v_1.setInputEnabled = setInputEnabled

local function getInputEnabled() --[[ Line: 168 ]]
	--[[
	Upvalues:
		[1] = flag_4
	--]]
	return flag_4
end
v_1.getInputEnabled = getInputEnabled

UserInputService.WindowFocused:Connect(resetPanInputCount)
UserInputService.WindowFocusReleased:Connect(resetPanInputCount)
GuiService.MenuOpened:Connect(resetPanInputCount)

if flag then
	UserInputService.TextBoxFocusReleased:Connect(resetPanInputCount)
end

local flag_5 = false
local param = false
local amount_2 = 0

local function getHoldPan() --[[ Line: 187 ]]
	--[[
	Upvalues:
		[1] = flag_5
	--]]
	return flag_5
end
v_1.getHoldPan = getHoldPan

local function getTogglePan() --[[ Line: 191 ]]
	--[[
	Upvalues:
		[1] = param
	--]]
	return param
end
v_1.getTogglePan = getTogglePan

local function getPanning() --[[ Line: 195 ]]
	--[[
	Upvalues:
		[1] = param
		[2] = flag_5
	--]]
	return param or flag_5
end
v_1.getPanning = getPanning

local function setTogglePan(self_4: boolean) --[[ Line: 199 ]]
	--[[
	Upvalues:
		[1] = param
	--]]
	param = self_4
end
v_1.setTogglePan = setTogglePan

local flag_6 = false
CameraToggleAction.Pressed:Connect(function() --[[ Line: 207 ]]
	--[[
	Upvalues:
		[1] = flag_5
		[2] = amount_2
	--]]
	flag_5 = true
	amount_2 = tick()
end)
CameraToggleAction.Released:Connect(function() --[[ Line: 212 ]]
	--[[
	Upvalues:
		[1] = flag_5
		[2] = amount_2
		[3] = param
		[4] = UserInputService
	--]]
	flag_5 = false

	if tick() - amount_2 < 0.3 and (param or UserInputService:GetMouseDelta().Magnitude < 2) then
		param = not param
	end
end)

local function enableCameraToggleInput() --[[ Line: 219 ]]
	--[[
	Upvalues:
		[1] = flag_6
		[2] = flag_5
		[3] = param
		[4] = CameraToggleAction
	--]]
	if not flag_6 then
		flag_6 = true
		flag_5 = false
		param = false
		CameraToggleAction.Enabled = true
	end
end
v_1.enableCameraToggleInput = enableCameraToggleInput

local function disableCameraToggleInput() --[[ Line: 231 ]]
	--[[
	Upvalues:
		[1] = flag_6
		[2] = CameraToggleAction
	--]]
	if flag_6 then
		flag_6 = false
		CameraToggleAction.Enabled = false
	end
end
v_1.disableCameraToggleInput = disableCameraToggleInput

return v_1
