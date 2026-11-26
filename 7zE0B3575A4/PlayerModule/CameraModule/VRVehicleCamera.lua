-- [[ game.StarterPlayer.PlayerModule.CameraModule.VRVehicleCamera ]]
-- Decompiled with x2125.xyz
local collection = { 0, 30 }
local VRBaseCamera = require(script.Parent:WaitForChild("VRBaseCamera"))
local CameraUtils = require(script.Parent:WaitForChild("CameraUtils"))
local CameraInput = require(script.Parent:WaitForChild("CameraInput"))
local Players = game:GetService("Players")
local RunService = game:GetService("RunService")
local VRService = game:GetService("VRService")
local Lighting = game:GetService("Lighting")
local localPlayer = Players.LocalPlayer
local mapClamp = CameraUtils.mapClamp
local VehicleCameraConfig = require(script.Parent:WaitForChild("VehicleCamera"):FindFirstChild("VehicleCameraConfig"))
local raycastParams = RaycastParams.new()
raycastParams.FilterType = Enum.RaycastFilterType.Exclude
raycastParams.IgnoreWater = true

local function yawVelocity(param: vector, YVector: userdata) --[[ Line: 37 ]]
	local v_1 = YVector.YVector:Dot(param)
	return math.abs(v_1)
end

local function computeCameraCFrame(delta: userdata, X: vector, value: number) --[[ Line: 41 ]]
	local value_2 = math.atan2(X.X, X.Z)
	return CFrame.new(delta.Position + X * value) * CFrame.Angles(0, value_2, 0)
end

local function vrOccludeDisplace(delta_2: userdata, X_2: vector, value_3: number, flag: userdata?) --[[ Line: 46 ]]
	--[[
	Upvalues:
		[1] = localPlayer
		[2] = raycastParams
	--]]
	local value_4 = math.atan2(X_2.X, X_2.Z)
	local gui = CFrame.new(delta_2.Position + X_2 * value_3) * CFrame.Angles(0, value_4, 0)
	local v_2 = workspace.CurrentCamera

	if not v_2 then
		return gui
	end

	local position = delta_2.Position
	local Unit = (gui.Position - position) * Vector3.new(1, 0, 1)
	local Magnitude = Unit.Magnitude

	if Magnitude < 0.5 then
		return gui
	end

	local v_3 = { v_2 }

	if flag then
		table.insert(v_3, flag)
	end

	v_2 = localPlayer

	if v_2 then
		local character = localPlayer.Character
	end

	if v_2 then
		table.insert(v_3, v_2)
	end

	raycastParams.FilterDescendantsInstances = v_3
	local Unit_2 = Unit.Unit
	v_2 = workspace:Raycast(position, Unit, raycastParams)

	if v_2 and v_2.Normal:Dot(Unit_2) < 0 then
		Unit = (v_2.Position - position).Magnitude - 0.5

		if Unit < Magnitude then
			local value_5 = math.max(Unit, 0.5)
			return CFrame.new(delta_2.Position + Unit_2 * value_5) * gui.Rotation
		end
	end

	return gui
end

local overlapParams = OverlapParams.new()
overlapParams.FilterType = Enum.RaycastFilterType.Exclude

local function findObstructions(value_6: userdata, position_2: userdata, value_7: number, flag_2: userdata?) --[[ Line: 82 ]]
	--[[
	Upvalues:
		[1] = VRService
		[2] = localPlayer
		[3] = raycastParams
		[4] = overlapParams
	--]]
	local v_4 = workspace.CurrentCamera

	if not v_4 then
		return 0, {}
	end

	local position_3 = position_2.Position
	local Magnitude_2 = VRService:GetUserCFrame(Enum.UserCFrame.Head)
	local LookVector = value_6 * (CFrame.new(Magnitude_2.Position * v_4.HeadScale) * Magnitude_2.Rotation)
	local Unit_3 = LookVector.Position - position_3
	Magnitude_2 = Unit_3.Magnitude

	if Magnitude_2 < 0.5 then
		return 0, {}
	end

	local v_5 = { v_4 }

	if flag_2 then
		table.insert(v_5, flag_2)
	end

	v_4 = localPlayer

	if v_4 then
		local character_2 = localPlayer.Character
	end

	if v_4 then
		table.insert(v_5, v_4)
	end

	raycastParams.FilterDescendantsInstances = v_5
	v_4 = workspace:Raycast(position_3, Unit_3, raycastParams)

	if v_4 then
		local Magnitude_3 = (v_4.Position - position_3).Magnitude

		if Magnitude_3 < Magnitude_2 then
			local v_6 = (1 - -Unit_3.Unit:Dot(LookVector.LookVector)) / 0.1339745962155613
			Unit_3 = math.clamp(v_6, 0, 1)
			v_6 = 1 - Magnitude_3 / value_7
			local v_7 = math.max(Unit_3, v_6, 0.15)
			local position_4 = v_4.Position
			v_4 = LookVector.Position
			local v_8 = (position_4 + v_4) / 2
			local vector3 = Vector3.new(2, 2, (v_4 - position_4).Magnitude)
			local v_9 = CFrame.lookAt(v_8, v_4)
			overlapParams.FilterDescendantsInstances = v_5
			return v_7, workspace:GetPartBoundsInBox(v_9, vector3, overlapParams)
		end
	end

	return 0, {}
end

local param_2 = 0.016666666666666666
local capturedVar_u_10 = setmetatable({}, VRBaseCamera)
capturedVar_u_10.__index = capturedVar_u_10

local function new() --[[ Line: 139 ]]
	--[[
	Upvalues:
		[1] = VRBaseCamera
		[2] = capturedVar_u_10
		[3] = RunService
		[4] = param_2
	--]]
	local vRBaseCamera = VRBaseCamera.new()
	local thirdPersonOptionChanged = setmetatable(vRBaseCamera, capturedVar_u_10)
	thirdPersonOptionChanged.skipOcclusion = true
	thirdPersonOptionChanged:Reset()

	if thirdPersonOptionChanged.thirdPersonOptionChanged then
		thirdPersonOptionChanged.thirdPersonOptionChanged:Disconnect()
		thirdPersonOptionChanged.thirdPersonOptionChanged = nil
	end

	RunService.Stepped:Connect(function(time: number, deltaTime: number) --[[ Line: 149 ]]
		--[[
		Upvalues:
			[1] = param_2
		--]]
		param_2 = deltaTime
	end)
	return thirdPersonOptionChanged
end
capturedVar_u_10.new = new

local function Reset(self) --[[ Line: 156 ]]
	--[[
	Upvalues:
		[1] = CameraUtils
		[2] = collection
	--]]
	local camera = workspace.CurrentCamera
	local v_11

	if camera then
		v_11 = camera.CameraSubject
	else
		v_11 = camera
	end

	assert(camera, "VRVehicleCamera initialization error")
	assert(v_11)
	assert(v_11:IsA("VehicleSeat"))
	self.lastOrbitalDir = nil
	self.wasInFirstPerson = nil
	local v_12 = v_11:GetConnectedParts(true)
	table.insert(v_12, v_11)
	local value_8, v_13 = CameraUtils.getLooseBoundingSphere(v_12)
	self.vehicleModel = v_11:FindFirstAncestorOfClass("Model") or v_11.Parent
	self.assemblyRadius = math.max(v_13, 5)
	self.assemblyOffset = v_11.CFrame:Inverse() * value_8
	self.gamepadZoomLevels = {}

	for index, collection_2 in collection do
		v_11 = collection_2 * self.headScale * self.assemblyRadius / 10
		table.insert(self.gamepadZoomLevels, v_11)
	end

	self.lastCameraFocus = nil

	if not self:IsInFirstPerson() then
		self:SetCameraToSubjectDistance(self.gamepadZoomLevels[#self.gamepadZoomLevels])
	end

	self.needsReset = false
end
capturedVar_u_10.Reset = Reset

local function _getThirdPersonLocalOffset(self_2) --[[ Line: 190 ]]
	--[[
	Upvalues:
		[1] = VehicleCameraConfig
	--]]
	local value_9 = self_2.assemblyRadius * VehicleCameraConfig.verticalCenterOffset
	return self_2.assemblyOffset + Vector3.new(0, value_9, 0)
end
capturedVar_u_10._getThirdPersonLocalOffset = _getThirdPersonLocalOffset

local function _getFirstPersonLocalOffset(self_3, value_10: userdata) --[[ Line: 194 ]]
	--[[
	Upvalues:
		[1] = localPlayer
	--]]
	local character_3 = localPlayer.Character

	if character_3 and character_3.Parent then
		local Head = character_3:FindFirstChild("Head")

		if Head and Head:IsA("BasePart") then
			return value_10:Inverse() * Head.Position
		end
	end

	return self_3:_getThirdPersonLocalOffset()
end
capturedVar_u_10._getFirstPersonLocalOffset = _getFirstPersonLocalOffset

local function _vrOccludeVignette(self_4, delta_3: userdata, X_3: vector, value_11: number) --[[ Line: 208 ]]
	--[[
	Upvalues:
		[1] = findObstructions
		[2] = Lighting
		[3] = localPlayer
	--]]
	local value_12 = math.atan2(X_3.X, X_3.Z)
	local v_14 = CFrame.new(delta_3.Position + X_3 * value_11) * CFrame.Angles(0, value_12, 0)
	local collection_4
	value_12, collection_4 = findObstructions(v_14, delta_3, value_11, self_4.vehicleModel)
	local v_16 = Lighting:FindFirstChild("VRFade")

	if not v_16 then
		v_16 = Instance.new("ColorCorrectionEffect")
		v_16.Name = "VRFade"
		v_16.Parent = Lighting
	end

	v_16.Brightness = -value_12

	if self_4.lastOccludedParts then
		for index_2, entry in self_4.lastOccludedParts do
			entry.LocalTransparencyModifier = 0
		end
	end

	if #collection_4 > 0 then
		for index_3, collection_3 in collection_4 do
			collection_3.LocalTransparencyModifier = 1
		end

		self_4:StartVREdgeBlur(localPlayer, true)
	end

	self_4.lastOccludedParts = collection_4
	return v_14
end
capturedVar_u_10._vrOccludeVignette = _vrOccludeVignette

local function Update(self_5) --[[ Line: 235 ]]
	--[[
	Upvalues:
		[1] = param_2
		[2] = localPlayer
	--]]
	local param_3 = param_2
	param_2 = 0
	self_5:UpdateFadeFromBlack(param_3)
	self_5:UpdateEdgeBlur(localPlayer, param_3)
	local v_17, v_18 = self_5:_updateStepRotation(param_3)
	return v_17, v_18
end
capturedVar_u_10.Update = Update

local function _updateStepRotation(self_6, param_4: number) --[[ Line: 247 ]]
	--[[
	Upvalues:
		[1] = mapClamp
		[2] = CameraInput
		[3] = VehicleCameraConfig
		[4] = vrOccludeDisplace
	--]]
	local LookVector_2 = self_6:GetSubjectCFrame()
	local value_13 = self_6:GetCameraToSubjectDistance()
	local value_14 = mapClamp(value_13, 0.5, self_6.assemblyRadius, 1, 0)
	local value_15 = LookVector_2 * self_6:_getThirdPersonLocalOffset():Lerp(self_6:_getFirstPersonLocalOffset(LookVector_2), value_14)
	local v_19 = self_6:GetCameraHeight()
	local cFrame = CFrame.new(value_15 + Vector3.new(0, v_19, 0))

	if self_6.needsReset or self_6.recentered then
		self_6.lastOrbitalDir = nil
		self_6.needsReset = false
		self_6.recentered = false
	end

	v_19 = self_6.lastOrbitalDir

	if not v_19 then
		v_19 = (LookVector_2.LookVector * Vector3.new(-1, 0, -1)).Unit
		self_6:StartFadeFromBlack()
	end

	local flag_3 = (self_6:GetSubjectVelocity() * Vector3.new(1, 0, 1)).Magnitude > 2

	if flag_3 then
		CameraInput.getRotation(param_4)
	else
		local value_16 = self_6:getRotation(param_4)

		if math.abs(value_16) > 0 then
			local Unit_4 = (CFrame.Angles(0, -value_16, 0) * CFrame.new(v_19)).Position.Unit
			self_6.lastRotateTime = os.clock()
		end
	end

	local value_18, value_19

	if self_6:IsInFirstPerson() then
		if not self_6.wasInFirstPerson or flag_3 then
			v_19 = (LookVector_2.LookVector * Vector3.new(-1, 0, -1)).Unit
			self_6.wasInFirstPerson = true
		end

		local value_17 = -LookVector_2.LookVector.X
		value_18 = -LookVector_2.LookVector.Z
		value_19 = math.atan2(value_17, value_18)

		if self_6.lastVehicleYaw then
			value_18 = (value_19 - self_6.lastVehicleYaw + math.pi) % (math.pi * 2) - math.pi

			if math.abs(value_18) > 0.001 then
				local Unit_5 = (CFrame.Angles(0, value_18, 0) * CFrame.new(v_19)).Position.Unit
			end
		end

		self_6.lastVehicleYaw = value_19
		value_17 = math.atan2(v_19.X, v_19.Z)
		local v_20 = CFrame.new(cFrame.Position + v_19 * value_13) * CFrame.Angles(0, value_17, 0)
	else
		self_6.wasInFirstPerson = false
		self_6.lastVehicleYaw = nil
		local lastRotateTime = self_6.lastRotateTime

		if lastRotateTime then
			local v_21 = os.clock() - self_6.lastRotateTime < VehicleCameraConfig.autocorrectDelay
		end

		if flag_3 and not lastRotateTime then
			local Unit_6 = (LookVector_2.LookVector * Vector3.new(-1, 0, -1)).Unit
			lastRotateTime = v_19:Dot(Unit_6)
			value_18 = math.clamp(lastRotateTime, -1, 1)
			local value_20 = math.acos(value_18)
			value_18 = self_6:GetSubjectRotVelocity()
			local v_22 = LookVector_2.YVector:Dot(value_18)
			value_18 = math.abs(v_22)
			v_22 = 0.01 + value_20 / math.pi * 0.05 + value_18 * 0.02
			v_19 = v_19:Lerp(Unit_6, (math.min(v_22, 0.15)))
		end

		value_19 = vrOccludeDisplace(cFrame, v_19, value_13, self_6.vehicleModel)
	end

	self_6.lastOrbitalDir = v_19
	return value_19, value_19 * CFrame.new(0, 0, -value_13)
end
capturedVar_u_10._updateStepRotation = _updateStepRotation

return capturedVar_u_10
