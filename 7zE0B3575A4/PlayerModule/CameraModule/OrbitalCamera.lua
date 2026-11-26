-- [[ game.StarterPlayer.PlayerModule.CameraModule.OrbitalCamera ]]
-- Decompiled with x2125.xyz
local flag = require(script.Parent.Parent:WaitForChild("CommonUtils")).get("FlagUtil").getUserFlag("UserFixOrbitalCameraAzimuth")
require(script.Parent:WaitForChild("CameraUtils"))
local CameraInput = require(script.Parent:WaitForChild("CameraInput"))
local Players = game:GetService("Players")
local BaseCamera = require(script.Parent:WaitForChild("BaseCamera"))
local capturedVar_u_1 = setmetatable({}, BaseCamera)
capturedVar_u_1.__index = capturedVar_u_1

local function new() --[[ Line: 34 ]]
	--[[
	Upvalues:
		[1] = BaseCamera
		[2] = capturedVar_u_1
	--]]
	local baseCamera = BaseCamera.new()
	local externalProperties = setmetatable(baseCamera, capturedVar_u_1)
	externalProperties.lastUpdate = tick()
	externalProperties.changedSignalConnections = {}
	externalProperties.refAzimuthRad = nil
	externalProperties.curAzimuthRad = nil
	externalProperties.minAzimuthAbsoluteRad = nil
	externalProperties.maxAzimuthAbsoluteRad = nil
	externalProperties.useAzimuthLimits = nil
	externalProperties.curElevationRad = nil
	externalProperties.minElevationRad = nil
	externalProperties.maxElevationRad = nil
	externalProperties.curDistance = nil
	externalProperties.minDistance = nil
	externalProperties.maxDistance = nil
	externalProperties.gamepadDollySpeedMultiplier = 1
	externalProperties.lastUserPanCamera = tick()
	externalProperties.externalProperties = {}
	externalProperties.externalProperties.InitialDistance = 25
	externalProperties.externalProperties.MinDistance = 10
	externalProperties.externalProperties.MaxDistance = 100
	externalProperties.externalProperties.InitialElevation = 35
	externalProperties.externalProperties.MinElevation = 35
	externalProperties.externalProperties.MaxElevation = 35
	externalProperties.externalProperties.ReferenceAzimuth = -45
	externalProperties.externalProperties.CWAzimuthTravel = 90
	externalProperties.externalProperties.CCWAzimuthTravel = 90
	externalProperties.externalProperties.UseAzimuthLimits = false
	externalProperties:LoadNumberValueParameters()
	return externalProperties
end
capturedVar_u_1.new = new

local function LoadOrCreateNumberValueParameter(self, flag_2: string, flag_3, capCallback) --[[ Line: 73 ]]
	local instance = script:FindFirstChild(flag_2)

	if instance and instance:IsA(flag_3) then
		self.externalProperties[flag_2] = instance.Value
	else
		if self.externalProperties[flag_2] == nil then
			return
		end

		instance = Instance.new(flag_3)
		instance.Name = flag_2
		instance.Parent = script
		instance.Value = self.externalProperties[flag_2]
	end

	if capCallback then
		if self.changedSignalConnections[flag_2] then
			self.changedSignalConnections[flag_2]:Disconnect()
		end

		self.changedSignalConnections[flag_2] = instance.Changed:Connect(function(param) --[[ Line: 93 ]]
			--[[
			Upvalues:
				[1] = self
				[2] = flag_2
				[3] = capCallback
			--]]
			self.externalProperties[flag_2] = param
			capCallback(self)
		end)
	end
end
capturedVar_u_1.LoadOrCreateNumberValueParameter = LoadOrCreateNumberValueParameter

local function SetAndBoundsCheckAzimuthValues(self_2) --[[ Line: 100 ]]
	local value = math.rad(self_2.externalProperties.ReferenceAzimuth)
	local value_2 = math.rad(self_2.externalProperties.CWAzimuthTravel)
	self_2.minAzimuthAbsoluteRad = value - math.abs(value_2)
	value = math.rad(self_2.externalProperties.ReferenceAzimuth)
	local value_3 = math.rad(self_2.externalProperties.CCWAzimuthTravel)
	self_2.maxAzimuthAbsoluteRad = value + math.abs(value_3)
	self_2.useAzimuthLimits = self_2.externalProperties.UseAzimuthLimits

	if self_2.useAzimuthLimits then
		self_2.curAzimuthRad = math.max(self_2.curAzimuthRad, self_2.minAzimuthAbsoluteRad)
		self_2.curAzimuthRad = math.min(self_2.curAzimuthRad, self_2.maxAzimuthAbsoluteRad)
	end
end
capturedVar_u_1.SetAndBoundsCheckAzimuthValues = SetAndBoundsCheckAzimuthValues

local function SetAndBoundsCheckElevationValues(self_3) --[[ Line: 112 ]]
	local v_2 = math.max(self_3.externalProperties.MinElevation, -80)
	local v_3 = math.min(self_3.externalProperties.MaxElevation, 80)
	local v_4 = math.min(v_2, v_3)
	self_3.minElevationRad = math.rad(v_4)
	v_4 = math.max(v_2, v_3)
	self_3.maxElevationRad = math.rad(v_4)
	self_3.curElevationRad = math.max(self_3.curElevationRad, self_3.minElevationRad)
	self_3.curElevationRad = math.min(self_3.curElevationRad, self_3.maxElevationRad)
end
capturedVar_u_1.SetAndBoundsCheckElevationValues = SetAndBoundsCheckElevationValues

local function SetAndBoundsCheckDistanceValues(self_4) --[[ Line: 128 ]]
	self_4.minDistance = self_4.externalProperties.MinDistance
	self_4.maxDistance = self_4.externalProperties.MaxDistance
	self_4.curDistance = math.max(self_4.curDistance, self_4.minDistance)
	self_4.curDistance = math.min(self_4.curDistance, self_4.maxDistance)
end
capturedVar_u_1.SetAndBoundsCheckDistanceValues = SetAndBoundsCheckDistanceValues

local function LoadNumberValueParameters(self_5) --[[ Line: 136 ]]
	--[[
	Upvalues:
		[1] = flag
	--]]
	self_5:LoadOrCreateNumberValueParameter("InitialElevation", "NumberValue", nil)
	self_5:LoadOrCreateNumberValueParameter("InitialDistance", "NumberValue", nil)

	if flag then
		local v_6 = self_5.SetAndBoundsCheckAzimuthValues
	else
		local v_6 = self_5.SetAndBoundsCheckAzimuthValue
	end

	self_5:LoadOrCreateNumberValueParameter("ReferenceAzimuth", "NumberValue", v_6)
	self_5:LoadOrCreateNumberValueParameter("CWAzimuthTravel", "NumberValue", self_5.SetAndBoundsCheckAzimuthValues)
	self_5:LoadOrCreateNumberValueParameter("CCWAzimuthTravel", "NumberValue", self_5.SetAndBoundsCheckAzimuthValues)
	self_5:LoadOrCreateNumberValueParameter("MinElevation", "NumberValue", self_5.SetAndBoundsCheckElevationValues)
	self_5:LoadOrCreateNumberValueParameter("MaxElevation", "NumberValue", self_5.SetAndBoundsCheckElevationValues)
	self_5:LoadOrCreateNumberValueParameter("MinDistance", "NumberValue", self_5.SetAndBoundsCheckDistanceValues)
	self_5:LoadOrCreateNumberValueParameter("MaxDistance", "NumberValue", self_5.SetAndBoundsCheckDistanceValues)
	self_5:LoadOrCreateNumberValueParameter("UseAzimuthLimits", "BoolValue", self_5.SetAndBoundsCheckAzimuthValues)
	self_5.curAzimuthRad = math.rad(self_5.externalProperties.ReferenceAzimuth)
	self_5.curElevationRad = math.rad(self_5.externalProperties.InitialElevation)
	self_5.curDistance = self_5.externalProperties.InitialDistance
	self_5:SetAndBoundsCheckAzimuthValues()
	self_5:SetAndBoundsCheckElevationValues()
	self_5:SetAndBoundsCheckDistanceValues()
end
capturedVar_u_1.LoadNumberValueParameters = LoadNumberValueParameters

local function GetModuleName(self_6) --[[ Line: 167 ]]
	return "OrbitalCamera"
end
capturedVar_u_1.GetModuleName = GetModuleName

local function GetCameraToSubjectDistance(self_7) --[[ Line: 173 ]]
	return self_7.curDistance
end
capturedVar_u_1.GetCameraToSubjectDistance = GetCameraToSubjectDistance

local function SetCameraToSubjectDistance(self_8, param_2) --[[ Line: 177 ]]
	--[[
	Upvalues:
		[1] = Players
	--]]
	if Players.LocalPlayer then
		self_8.currentSubjectDistance = math.clamp(param_2, self_8.minDistance, self_8.maxDistance)
		self_8.currentSubjectDistance = math.max(self_8.currentSubjectDistance, self_8.FIRST_PERSON_DISTANCE_THRESHOLD)
	end

	self_8.inFirstPerson = false
	self_8:UpdateMouseBehavior()
	return self_8.currentSubjectDistance
end
capturedVar_u_1.SetCameraToSubjectDistance = SetCameraToSubjectDistance

local function CalculateNewLookVector(self_9, param_3: vector, X: userdata) --[[ Line: 190 ]]
	local Y = param_3 or self_9:GetCameraLookVector()
	local value_4 = math.asin(Y.Y)
	local v_7 = value_4 - 1.3962634015954636
	local v_8 = value_4 - -1.3962634015954636
	value_4 = math.clamp(X.Y, v_7, v_8)
	local vector2 = Vector2.new(X.X, value_4)
	local cFrame = CFrame.new(Vector3.new(0, 0, 0), Y)
	return (CFrame.Angles(0, -vector2.X, 0) * cFrame * CFrame.Angles(-vector2.Y, 0, 0)).LookVector
end
capturedVar_u_1.CalculateNewLookVector = CalculateNewLookVector

local function Update(self_10, param_4: number) --[[ Line: 209 ]]
	--[[
	Upvalues:
		[1] = CameraInput
		[2] = Players
	--]]
	local value_5 = tick()
	local value_6 = value_5 - self_10.lastUpdate
	local value_7 = CameraInput.getRotation(param_4) ~= Vector2.new()
	local camera = workspace.CurrentCamera
	local localPlayer = Players.LocalPlayer
	local v_9

	if camera then
		v_9 = camera.CameraSubject
	else
		v_9 = camera
	end

	local v_10

	if v_9 then
		v_10 = v_9:IsA("VehicleSeat")
	else
		v_10 = v_9
	end

	local v_11

	if v_9 then
		v_11 = v_9:IsA("SkateboardPlatform")
	else
		v_11 = v_9
	end

	if self_10.lastUpdate == nil or value_6 > 1 then
		self_10.lastCameraTransform = nil
	end

	if value_7 then
		self_10.lastUserPanCamera = tick()
	end

	value_7 = self_10:GetSubjectPosition()

	if value_7 and (localPlayer and camera) then
		if self_10.gamepadDollySpeedMultiplier ~= 1 then
			self_10:SetCameraToSubjectDistance(self_10.currentSubjectDistance * self_10.gamepadDollySpeedMultiplier)
		end

		local cFrame_2 = CFrame.new(value_7)
		local X_2 = CameraInput.getRotation(param_4)
		self_10.curAzimuthRad = self_10.curAzimuthRad - X_2.X

		if self_10.useAzimuthLimits then
			self_10.curAzimuthRad = math.clamp(self_10.curAzimuthRad, self_10.minAzimuthAbsoluteRad, self_10.maxAzimuthAbsoluteRad)
		else
			if self_10.curAzimuthRad == 0 then
				local amount = 0
			else
				value_6 = math.sign(self_10.curAzimuthRad)
				local amount = value_6 * (math.abs(self_10.curAzimuthRad) % (math.pi * 2)) or 0
			end

			self_10.curAzimuthRad = amount
		end

		local amount = self_10.curElevationRad + X_2.Y
		self_10.curElevationRad = math.clamp(amount, self_10.minElevationRad, self_10.maxElevationRad)
		local v_12 = value_7 + self_10.currentSubjectDistance * (CFrame.fromEulerAnglesYXZ(-self_10.curElevationRad, self_10.curAzimuthRad, 0) * Vector3.new(0, 0, 1))
		local cFrame_3 = CFrame.new(v_12, value_7)
		self_10.lastCameraTransform = cFrame_3
		self_10.lastCameraFocus = cFrame_2

		if (v_10 or v_11) and v_9:IsA("BasePart") then
			self_10.lastSubjectCFrame = v_9.CFrame
		else
			self_10.lastSubjectCFrame = nil
		end
	end

	self_10.lastUpdate = value_5
	return camera.CFrame, camera.Focus
end
capturedVar_u_1.Update = Update

return capturedVar_u_1
