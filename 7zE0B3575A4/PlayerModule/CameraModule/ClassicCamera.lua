-- [[ game.StarterPlayer.PlayerModule.CameraModule.ClassicCamera ]]
-- Decompiled with x2125.xyz
local amount = 0
local lookVector = CFrame.fromOrientation(-0.2617993877991494, 0, 0)
local flag = require(script.Parent.Parent:WaitForChild("CommonUtils")).get("FlagUtil").getUserFlag("UserFixCameraFPError")
local Players = game:GetService("Players")
local CameraInput = require(script.Parent:WaitForChild("CameraInput"))
local CameraUtils = require(script.Parent:WaitForChild("CameraUtils"))
local BaseCamera = require(script.Parent:WaitForChild("BaseCamera"))
local capturedVar_u_1 = setmetatable({}, BaseCamera)
capturedVar_u_1.__index = capturedVar_u_1

local function new() --[[ Line: 37 ]]
	--[[
	Upvalues:
		[1] = BaseCamera
		[2] = capturedVar_u_1
		[3] = CameraUtils
	--]]
	local baseCamera = BaseCamera.new()
	local v_2 = setmetatable(baseCamera, capturedVar_u_1)
	v_2.isFollowCamera = false
	v_2.isCameraToggle = false
	v_2.lastUpdate = tick()
	v_2.cameraToggleSpring = CameraUtils.Spring.new(5, 0)
	return v_2
end
capturedVar_u_1.new = new

local function GetCameraToggleOffset(self, value: number) --[[ Line: 48 ]]
	--[[
	Upvalues:
		[1] = CameraInput
		[2] = CameraUtils
	--]]
	if not self.isCameraToggle then
		return Vector3.new()
	end

	if CameraInput.getTogglePan() then
		local cameraToggleSpring = self.cameraToggleSpring
		local value_2 = CameraUtils.map(v_1, 0.5, self.FIRST_PERSON_DISTANCE_THRESHOLD, 0, 1)
		cameraToggleSpring.goal = math.clamp(value_2, 0, 1)
	else
		self.cameraToggleSpring.goal = 0
	end

	local value_2 = CameraUtils.map(self.currentSubjectDistance, 0.5, 64, 0, 1)
	local value_3 = math.clamp(value_2, 0, 1) + 1
	value_2 = self.cameraToggleSpring:step(value) * value_3
	return Vector3.new(0, value_2, 0)
end
capturedVar_u_1.GetCameraToggleOffset = GetCameraToggleOffset

local function SetCameraMovementMode(self_2, param) --[[ Line: 67 ]]
	--[[
	Upvalues:
		[1] = BaseCamera
	--]]
	BaseCamera.SetCameraMovementMode(self_2, param)
	self_2.isFollowCamera = param == Enum.ComputerCameraMovementMode.Follow
	self_2.isCameraToggle = param == Enum.ComputerCameraMovementMode.CameraToggle
end
capturedVar_u_1.SetCameraMovementMode = SetCameraMovementMode

local function Update(self_3, value_4) --[[ Line: 74 ]]
	--[[
	Upvalues:
		[1] = lookVector
		[2] = Players
		[3] = CameraInput
		[4] = amount
		[5] = CameraUtils
		[6] = flag
	--]]
	local value_5 = tick()
	local camera = workspace.CurrentCamera
	local lookVector_2

	if self_3.resetCameraAngle then
		local localPlayer = self_3:GetHumanoidRootPart()

		if localPlayer then
			lookVector_2 = (localPlayer.CFrame * lookVector).lookVector
		else
			lookVector_2 = lookVector.lookVector
		end

		self_3.resetCameraAngle = false
	else
		lookVector_2 = nil
	end

	local localPlayer = Players.LocalPlayer
	local CameraOffset = self_3:GetHumanoid()
	local CameraSubject = camera.CameraSubject
	local v_3

	if CameraSubject then
		v_3 = CameraSubject:IsA("VehicleSeat")
	else
		v_3 = CameraSubject
	end

	local v_4

	if CameraSubject then
		v_4 = CameraSubject:IsA("SkateboardPlatform")
	else
		v_4 = CameraSubject
	end

	local v_5

	if CameraOffset then
		v_5 = CameraOffset:GetState() == Enum.HumanoidStateType.Climbing
	else
		v_5 = CameraOffset
	end

	if self_3.lastUpdate == nil or value_4 > 1 then
		self_3.lastCameraTransform = nil
	end

	local value_6 = CameraInput.getRotation(value_4)
	self_3:StepZoom(value_4)
	local value_7 = self_3:GetCameraHeight()

	if value_6 ~= Vector2.new() then
		amount = 0
		self_3.lastUserPanCamera = tick()
	end

	local value_8 = value_5 - self_3.lastUserPanCamera < 2
	local position = self_3:GetSubjectPosition()

	if position and (localPlayer and camera) then
		localPlayer = self_3:GetCameraToSubjectDistance()
		local localPlayer_2 = localPlayer < 0.5 and 0.5 or localPlayer
		local cFrame, cFrame_2

		if self_3:GetIsMouseLocked() and not self_3:IsInFirstPerson() then
			localPlayer = self_3:CalculateNewLookCFrameFromArg(lookVector_2, value_6)
			cFrame = self_3:GetMouseLockOffset()

			if CameraOffset then
				cFrame = cFrame + CameraOffset.CameraOffset
			end

			cFrame_2 = cFrame.X * localPlayer.RightVector + cFrame.Y * localPlayer.UpVector + cFrame.Z * localPlayer.LookVector

			if CameraUtils.IsFiniteVector3(cFrame_2) then
				position = position + cFrame_2
			end
		elseif value_6 == Vector2.new() and self_3.lastCameraTransform then
			cFrame_2 = self_3:IsInFirstPerson()

			if (v_3 or (v_4 or self_3.isFollowCamera and v_5)) and (self_3.lastUpdate and (CameraOffset and CameraOffset.Torso)) then
				if cFrame_2 then
					if self_3.lastSubjectCFrame and (v_3 or v_4) and CameraSubject:IsA("BasePart") then
						v_5 = -CameraUtils.GetAngleBetweenXZVectors(self_3.lastSubjectCFrame.lookVector, CameraSubject.CFrame.lookVector)

						if CameraUtils.IsFinite(v_5) then
							local v_6 = value_6 + Vector2.new(v_5, 0)
						end

						amount = 0
					end
				elseif not value_8 then
					v_5 = CameraOffset.Torso.CFrame.lookVector
					CameraOffset = amount + 3.839724354387525 * value_4
					amount = math.clamp(CameraOffset, 0, 4.363323129985824)
					CameraOffset = amount * value_4
					cFrame = math.clamp(CameraOffset, 0, 1)
					local cFrame_3 = self_3:IsInFirstPerson() and not (self_3.isFollowCamera and self_3.isClimbing) and 1 or cFrame
					local lookVector_3 = CameraUtils.GetAngleBetweenXZVectors(v_5, self_3:GetCameraLookVector())

					if CameraUtils.IsFinite(lookVector_3) and math.abs(lookVector_3) > 0.0001 then
						local v_7 = value_6 + Vector2.new(lookVector_3 * cFrame_3, 0)
					end
				end
			elseif self_3.isFollowCamera and not (cFrame_2 or value_8) then
				cFrame_2 = -(self_3.lastCameraTransform.Position - position)
				local cFrame_4 = CameraUtils.GetAngleBetweenXZVectors(cFrame_2, self_3:GetCameraLookVector())

				if CameraUtils.IsFinite(cFrame_4) and (math.abs(cFrame_4) > 0.0001 and math.abs(cFrame_4) > 0.4 * value_4) then
					local v_8 = value_6 + Vector2.new(cFrame_4, 0)
				end
			end
		end

		if self_3.isFollowCamera then
			value_8 = self_3:CalculateNewLookVectorFromArg(lookVector_2, value_6)
			cFrame_2 = CFrame.new(position)

			if flag then
				cFrame = CFrame.lookAlong(cFrame_2.Position - localPlayer_2 * value_8, value_8)
			else
				cFrame = CFrame.new(cFrame_2.Position - localPlayer_2 * value_8, cFrame_2.Position) + Vector3.new(0, value_7, 0)
			end
		else
			cFrame_2 = CFrame.new(position)
			position = cFrame_2.Position
			value_8 = self_3:CalculateNewLookVectorFromArg(lookVector_2, value_6)

			if flag then
				cFrame = CFrame.lookAlong(position - localPlayer_2 * value_8, value_8)
			else
				cFrame = CFrame.new(position - localPlayer_2 * value_8, position)
			end
		end

		position = self_3:GetCameraToggleOffset(value_4)
		local v_9 = cFrame_2 + position
		local v_10 = cFrame + position
		self_3.lastCameraTransform = v_10
		self_3.lastCameraFocus = v_9

		if (v_3 or v_4) and CameraSubject:IsA("BasePart") then
			self_3.lastSubjectCFrame = CameraSubject.CFrame
		else
			self_3.lastSubjectCFrame = nil
		end
	end

	self_3.lastUpdate = value_5
	return camera.CFrame, camera.Focus
end
capturedVar_u_1.Update = Update

return capturedVar_u_1
