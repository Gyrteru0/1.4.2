-- [[ game.StarterPlayer.PlayerModule.CameraModule.VehicleCamera ]]
-- Decompiled with x2125.xyz
local collection = { 0, 15, 30 }
local Players = game:GetService("Players")
local RunService = game:GetService("RunService")
local BaseCamera = require(script.Parent:WaitForChild("BaseCamera"))
local CameraInput = require(script.Parent:WaitForChild("CameraInput"))
local CameraUtils = require(script.Parent:WaitForChild("CameraUtils"))
require(script.Parent:WaitForChild("ZoomController"))
local VehicleCameraCore = require(script:WaitForChild("VehicleCameraCore"))
local VehicleCameraConfig = require(script:WaitForChild("VehicleCameraConfig"))
local localPlayer = Players.LocalPlayer
local map = CameraUtils.map
local Spring = CameraUtils.Spring
local mapClamp = CameraUtils.mapClamp
local sanitizeAngle = CameraUtils.sanitizeAngle

local function pitchVelocity(param, XVector) --[[ Line: 31 ]]
	local v_1 = XVector.XVector:Dot(param)
	return math.abs(v_1)
end

local function yawVelocity(param_2, YVector) --[[ Line: 36 ]]
	local v_2 = YVector.YVector:Dot(param_2)
	return math.abs(v_2)
end

local param_3 = 0.016666666666666666
RunService.Stepped:Connect(function(time, deltaTime) --[[ Line: 42 ]]
	--[[
	Upvalues:
		[1] = param_3
	--]]
	param_3 = deltaTime
end)
local capturedVar_u_3 = setmetatable({}, BaseCamera)
capturedVar_u_3.__index = capturedVar_u_3

local function new() --[[ Line: 49 ]]
	--[[
	Upvalues:
		[1] = BaseCamera
		[2] = capturedVar_u_3
	--]]
	local baseCamera = BaseCamera.new()
	local v_4 = setmetatable(baseCamera, capturedVar_u_3)
	v_4:Reset()
	return v_4
end
capturedVar_u_3.new = new

local function Reset(self) --[[ Line: 55 ]]
	--[[
	Upvalues:
		[1] = VehicleCameraCore
		[2] = Spring
		[3] = VehicleCameraConfig
		[4] = CameraUtils
		[5] = collection
	--]]
	self.vehicleCameraCore = VehicleCameraCore.new(self:GetSubjectCFrame())
	local v_5 = Spring.new
	self.pitchSpring = v_5(0, -math.rad(VehicleCameraConfig.pitchBaseAngle))
	self.yawSpring = Spring.new(0, 0)
	self.lastPanTick = 0
	local camera = workspace.CurrentCamera

	if camera then
		v_5 = camera.CameraSubject
	else
		v_5 = camera
	end

	assert(camera)
	assert(v_5)
	assert(v_5:IsA("VehicleSeat"))
	local v_6 = v_5:GetConnectedParts(true)
	local value, v_7 = CameraUtils.getLooseBoundingSphere(v_6)
	self.assemblyRadius = math.max(v_7, 5)
	self.assemblyOffset = v_5.CFrame:Inverse() * value
	self.gamepadZoomLevels = {}

	for index, collection_2 in collection do
		local v_8 = collection_2 * self.assemblyRadius / 10
		table.insert(self.gamepadZoomLevels, v_8)
	end

	self:SetCameraToSubjectDistance(self.gamepadZoomLevels[#self.gamepadZoomLevels])
end
capturedVar_u_3.Reset = Reset

local function _StepRotation(self_2, param_4, param_5) --[[ Line: 85 ]]
	--[[
	Upvalues:
		[1] = CameraInput
		[2] = sanitizeAngle
		[3] = VehicleCameraConfig
		[4] = mapClamp
	--]]
	local yawSpring = self_2.yawSpring
	local pitchSpring = self_2.pitchSpring
	local X = CameraInput.getRotation(param_4)
	local value_2 = -X.X
	local value_3 = -X.Y
	yawSpring.pos = sanitizeAngle(yawSpring.pos + value_2)
	local value_4 = pitchSpring.pos + value_3
	pitchSpring.pos = sanitizeAngle((math.clamp(value_4, -1.3962634015954636, 1.3962634015954636)))

	if CameraInput.getRotationActivated() then
		self_2.lastPanTick = os.clock()
	end

	value_4 = -math.rad(VehicleCameraConfig.pitchBaseAngle)
	value_3 = math.rad(VehicleCameraConfig.pitchDeadzoneAngle)

	if os.clock() - self_2.lastPanTick > VehicleCameraConfig.autocorrectDelay then
		local flag = mapClamp(param_5, VehicleCameraConfig.autocorrectMinCarSpeed, VehicleCameraConfig.autocorrectMaxCarSpeed, 0, VehicleCameraConfig.autocorrectResponse)
		yawSpring.freq = flag
		pitchSpring.freq = flag

		if yawSpring.freq < 0.001 then
			yawSpring.vel = 0
		end

		if pitchSpring.freq < 0.001 then
			pitchSpring.vel = 0
		end

		flag = sanitizeAngle(value_4 - pitchSpring.pos)

		if math.abs(flag) <= value_3 then
			pitchSpring.goal = pitchSpring.pos
		else
			pitchSpring.goal = value_4
		end
	else
		yawSpring.freq = 0
		yawSpring.vel = 0
		pitchSpring.freq = 0
		pitchSpring.vel = 0
		pitchSpring.goal = value_4
	end

	return CFrame.fromEulerAnglesYXZ(pitchSpring:step(param_4), yawSpring:step(param_4), 0)
end
capturedVar_u_3._StepRotation = _StepRotation

local function _GetThirdPersonLocalOffset(self_3) --[[ Line: 144 ]]
	--[[
	Upvalues:
		[1] = VehicleCameraConfig
	--]]
	local value_5 = self_3.assemblyRadius * VehicleCameraConfig.verticalCenterOffset
	return self_3.assemblyOffset + Vector3.new(0, value_5, 0)
end
capturedVar_u_3._GetThirdPersonLocalOffset = _GetThirdPersonLocalOffset

local function _GetFirstPersonLocalOffset(self_4, value_6: userdata) --[[ Line: 148 ]]
	--[[
	Upvalues:
		[1] = localPlayer
	--]]
	local character = localPlayer.Character

	if character and character.Parent then
		local Head = character:FindFirstChild("Head")

		if Head and Head:IsA("BasePart") then
			return value_6:Inverse() * Head.Position
		end
	end

	return self_4:_GetThirdPersonLocalOffset()
end
capturedVar_u_3._GetFirstPersonLocalOffset = _GetFirstPersonLocalOffset

local function Update(self_5) --[[ Line: 162 ]]
	--[[
	Upvalues:
		[1] = param_3
		[2] = mapClamp
	--]]
	local camera_2 = workspace.CurrentCamera

	if camera_2 then
		local v_11 = camera_2.CameraSubject
	else
		local v_11 = camera_2
	end

	local vehicleCameraCore = self_5.vehicleCameraCore
	assert(camera_2)
	assert(v_11)
	assert(v_11:IsA("VehicleSeat"))
	local v_11 = param_3
	param_3 = 0
	camera_2 = self_5:GetSubjectCFrame()
	local v_12 = self_5:GetSubjectVelocity()
	local v_13 = self_5:GetSubjectRotVelocity()
	local value_7 = v_12:Dot(camera_2.ZVector)
	v_12 = math.abs(value_7)
	value_7 = camera_2.YVector:Dot(v_13)
	local v_14 = math.abs(value_7)
	value_7 = camera_2.XVector:Dot(v_13)
	v_13 = math.abs(value_7)
	value_7 = self_5:StepZoom(v_11)
	local value_8 = self_5:_StepRotation(v_11, v_12)
	v_12 = mapClamp(value_7, 0.5, self_5.assemblyRadius, 1, 0)
	local value_9 = self_5:_GetThirdPersonLocalOffset():Lerp(self_5:_GetFirstPersonLocalOffset(camera_2), v_12)
	vehicleCameraCore:setTransform(camera_2)
	local value_10 = vehicleCameraCore:step(v_11, v_13, v_14, v_12)
	local value_11 = CFrame.new(camera_2 * value_9) * value_10 * value_8
	return value_11 * CFrame.new(0, 0, value_7), value_11
end
capturedVar_u_3.Update = Update

return capturedVar_u_3
