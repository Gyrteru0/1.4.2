-- [[ game.StarterPlayer.PlayerModule.CameraModule.LegacyCamera ]]
-- Decompiled with x2125.xyz
require(script.Parent:WaitForChild("CameraUtils"))
local CameraInput = require(script.Parent:WaitForChild("CameraInput"))
local Players = game:GetService("Players")
local BaseCamera = require(script.Parent:WaitForChild("BaseCamera"))
local capturedVar_u_1 = setmetatable({}, BaseCamera)
capturedVar_u_1.__index = capturedVar_u_1

local function new() --[[ Line: 22 ]]
	--[[
	Upvalues:
		[1] = BaseCamera
		[2] = capturedVar_u_1
	--]]
	local baseCamera = BaseCamera.new()
	local v_2 = setmetatable(baseCamera, capturedVar_u_1)
	v_2.cameraType = Enum.CameraType.Fixed
	v_2.lastUpdate = tick()
	v_2.lastDistanceToSubject = nil
	return v_2
end
capturedVar_u_1.new = new

local function GetModuleName(self) --[[ Line: 32 ]]
	return "LegacyCamera"
end
capturedVar_u_1.GetModuleName = GetModuleName

local function Update(self_2, value: number) --[[ Line: 36 ]]
	--[[
	Upvalues:
		[1] = Players
		[2] = CameraInput
	--]]
	if not self_2.cameraType then
		return nil, nil
	end

	local value_2 = tick()
	local value_3 = value_2 - self_2.lastUpdate
	local camera = workspace.CurrentCamera
	local v_3 = Players.LocalPlayer
	local Y = CameraInput.getRotation(value)

	if self_2.lastUpdate == nil or value_3 > 1 then
		self_2.lastDistanceToSubject = nil
	end

	value_3 = self_2:GetSubjectPosition()
	local value_4, position

	if self_2.cameraType == Enum.CameraType.Fixed then
		if value_3 and (v_3 and camera) then
			value_4 = self_2:GetCameraToSubjectDistance()
			position = self_2:CalculateNewLookVectorFromArg(nil, Y)
			local Focus = camera.Focus
			local cFrame = CFrame.new(camera.CFrame.Position, camera.CFrame.Position + value_4 * position)
		end
	else
		local magnitude

		if self_2.cameraType == Enum.CameraType.Attach then
			position = self_2:GetSubjectCFrame()
			value_4 = camera.CFrame:ToEulerAnglesYXZ()
			local v_4
			v_4, magnitude = position:ToEulerAnglesYXZ()
			v_4 = value_4 - Y.Y
			local value_5 = math.clamp(v_4, -1.3962634015954636, 1.3962634015954636)
			local value_6 = CFrame.new(position.Position) * CFrame.fromEulerAnglesYXZ(value_5, magnitude, 0)
			local v_5 = value_6 * CFrame.new(0, 0, self_2:StepZoom(value))
		else
			if self_2.cameraType ~= Enum.CameraType.Watch then
				return camera.CFrame, camera.Focus
			end

			if value_3 and (v_3 and camera) then
				if value_3 == camera.CFrame.Position then
					warn("Camera cannot watch subject in same position as itself")
					return camera.CFrame, camera.Focus
				end

				magnitude = self_2:GetHumanoid()

				if magnitude and magnitude.RootPart then
					magnitude = value_3 - camera.CFrame.Position
					v_3 = magnitude.unit

					if self_2.lastDistanceToSubject and self_2.lastDistanceToSubject == self_2:GetCameraToSubjectDistance() then
						self_2:SetCameraToSubjectDistance(magnitude.magnitude)
					end
				end

				magnitude = self_2:GetCameraToSubjectDistance()
				camera = self_2:CalculateNewLookVectorFromArg(nil, Y)
				local cFrame_2 = CFrame.new(value_3)
				local cFrame_3 = CFrame.new(value_3 - magnitude * camera, value_3)
				self_2.lastDistanceToSubject = magnitude
			end
		end
	end

	self_2.lastUpdate = value_2
	return camera.CFrame, camera.Focus
end
capturedVar_u_1.Update = Update

return capturedVar_u_1
