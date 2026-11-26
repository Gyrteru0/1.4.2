-- [[ game.StarterPlayer.PlayerModule.CameraModule.VRCamera ]]
-- Decompiled with x2125.xyz
local Players = game:GetService("Players")
local VRService = game:GetService("VRService")
require(script.Parent:WaitForChild("CameraInput"))
require(script.Parent:WaitForChild("CameraUtils"))
local VRCameraTeleportDetector = require(script.Parent:WaitForChild("VRCameraTeleportDetector"))
local getUserFlag = require(script.Parent.Parent:WaitForChild("CommonUtils")).get("FlagUtil")
local flag = getUserFlag.getUserFlag("UserVRRecenterOnExternalTeleport")
local flag_2 = getUserFlag.getUserFlag("UserVRSkipOcclusionInFirstPerson")
local flag_3 = getUserFlag.getUserFlag("UserFixVRImmersionAutoRotate")
local VRBaseCamera = require(script.Parent:WaitForChild("VRBaseCamera"))
local capturedVar_u_1 = setmetatable({}, VRBaseCamera)
capturedVar_u_1.__index = capturedVar_u_1

local function new() --[[ Line: 36 ]]
	--[[
	Upvalues:
		[1] = VRBaseCamera
		[2] = capturedVar_u_1
	--]]
	local vRBaseCamera = VRBaseCamera.new()
	local v_2 = setmetatable(vRBaseCamera, capturedVar_u_1)
	v_2.lastUpdate = tick()
	v_2.focusOffset = CFrame.new()
	v_2:Reset()
	v_2.controlModule = require(script.Parent.Parent:WaitForChild("ControlModule"))
	v_2.savedAutoRotate = true
	v_2.autoRotateOverridden = false
	return v_2
end
capturedVar_u_1.new = new

local function Reset(self) --[[ Line: 50 ]]
	--[[
	Upvalues:
		[1] = VRBaseCamera
	--]]
	self.needsReset = true
	self.needsBlackout = true
	self.motionDetTime = 0
	self.blackOutTimer = 0
	self.lastCameraResetPosition = nil
	VRBaseCamera.Reset(self)
end
capturedVar_u_1.Reset = Reset

local function Update(self_2, flag_4) --[[ Line: 59 ]]
	--[[
	Upvalues:
		[1] = Players
		[2] = flag_2
		[3] = VRService
	--]]
	local camera = workspace.CurrentCamera
	local localPlayer = Players.LocalPlayer

	if self_2.lastUpdate == nil or flag_4 > 1 then
		self_2.lastCameraTransform = nil
	end

	self_2:UpdateFadeFromBlack(flag_4)
	local lastSubjectPosition = self_2.lastSubjectPosition
	local flag_5 = self_2:GetSubjectPosition()
	local value

	if self_2.needsBlackout then
		self_2:StartFadeFromBlack()
		value = math.clamp(flag_4, 0.0001, 0.1)
		self_2.blackOutTimer = self_2.blackOutTimer + value

		if self_2.blackOutTimer > 0.1 and game:IsLoaded() then
			self_2.needsBlackout = false
			self_2.needsReset = true
		end
	end

	if flag_5 and (localPlayer and camera) then
		camera = self_2:GetVRFocus(flag_5, flag_4)

		if flag_2 then
			value = self_2:IsInFirstPerson()

			if value then
				value = localPlayer.DevCameraOcclusionMode ~= Enum.DevCameraOcclusionMode.Invisicam
			end

			self_2.skipOcclusion = value
		end

		if self_2:IsInFirstPerson() then
			if VRService.AvatarGestures then
				local v_9, v_10 = self_2:UpdateImmersionCamera(flag_4, v_9, camera, lastSubjectPosition, flag_5)
			else
				local v_9, v_10 = self_2:UpdateFirstPersonTransform(flag_4, v_9, camera, lastSubjectPosition, flag_5)
			end
		elseif VRService.ThirdPersonFollowCamEnabled then
			local v_9, v_10 = self_2:UpdateThirdPersonFollowTransform(flag_4, v_9, camera, lastSubjectPosition, flag_5)
		else
			local v_9, v_10 = self_2:UpdateThirdPersonComfortTransform(flag_4, v_9, camera, lastSubjectPosition, flag_5)
		end

		self_2.lastCameraTransform = v_9
		self_2.lastCameraFocus = v_10
	end

	self_2.lastUpdate = tick()
	return camera.CFrame, camera.Focus
end
capturedVar_u_1.Update = Update

local function GetAvatarFeetWorldYValue(self_3) --[[ Line: 142 ]]
	local CameraSubject = workspace.CurrentCamera.CameraSubject

	if not CameraSubject then
		return nil
	end

	if not (CameraSubject:IsA("Humanoid") and CameraSubject.RootPart) then
		return nil
	end

	local RootPart = CameraSubject.RootPart
	return RootPart.Position.Y - RootPart.Size.Y / 2 - CameraSubject.HipHeight
end
capturedVar_u_1.GetAvatarFeetWorldYValue = GetAvatarFeetWorldYValue

local function UpdateFirstPersonTransform(self_4, param, param_2, position, param_3, param_4) --[[ Line: 157 ]]
	if self_4.needsReset then
		self_4:StartFadeFromBlack()
		self_4.needsReset = false
	end

	local position_2 = position.Position
	local Unit = self_4:GetCameraLookVector()
	local X = Unit.X
	local Z = Unit.Z
	Unit = Vector3.new(X, 0, Z).Unit
	local v_11 = self_4:getRotation(param)
	X = self_4:CalculateNewLookVectorFromArg(Unit, Vector2.new(v_11, 0))
	return CFrame.new(position_2 - 0.5 * X, position_2), position
end
capturedVar_u_1.UpdateFirstPersonTransform = UpdateFirstPersonTransform

local function UpdateImmersionCamera(self_5, value_2, param_5, param_6, X_2, X_3) --[[ Line: 177 ]]
	--[[
	Upvalues:
		[1] = Players
		[2] = flag
		[3] = flag_3
		[4] = VRService
		[5] = VRCameraTeleportDetector
	--]]
	local value_3 = self_5:GetSubjectCFrame()
	local camera_2 = workspace.CurrentCamera
	local HumanoidRootPart = self_5:GetHumanoid()

	if not HumanoidRootPart then
		return camera_2.CFrame, camera_2.Focus
	end

	local HumanoidRootPart_2 = Players.LocalPlayer.Character:FindFirstChild("HumanoidRootPart")

	if not HumanoidRootPart_2 then
		return camera_2.CFrame, camera_2.Focus
	end

	local value_4, v_12, Magnitude

	if flag then
		if X_2 then
			value_4 = X_3.X - X_2.X
			v_12 = X_3.Z - X_2.Z
			Magnitude = Vector3.new(value_4, 0, v_12).Magnitude
		else
			Magnitude = 0
		end
	else
		Magnitude = nil
	end

	self_5.characterOrientation = HumanoidRootPart_2:FindFirstChild("CharacterAlignOrientation")

	if not self_5.characterOrientation then
		v_12 = HumanoidRootPart_2:FindFirstChild("RootAttachment")

		if not v_12 then
			return
		end

		self_5.characterOrientation = Instance.new("AlignOrientation")
		self_5.characterOrientation.Name = "CharacterAlignOrientation"
		self_5.characterOrientation.Mode = Enum.OrientationAlignmentMode.OneAttachment
		self_5.characterOrientation.Attachment0 = v_12
		self_5.characterOrientation.RigidityEnabled = true
		self_5.characterOrientation.Parent = HumanoidRootPart_2
	end

	if self_5.characterOrientation.Enabled == false then
		self_5.characterOrientation.Enabled = true
	end

	if self_5.needsReset then
		self_5.needsReset = false

		if flag_3 then
			self_5:updateImmersionAutoRotate()
		else
			self_5.savedAutoRotate = HumanoidRootPart.AutoRotate
			HumanoidRootPart.AutoRotate = false
		end

		if flag then
			VRService:RecenterUserHeadCFrame()
			self_5.lastTeleportRecenter = tick()
		end

		self_5:StartFadeFromBlack()
	elseif not HumanoidRootPart.Sit then
		HumanoidRootPart = self_5.controlModule:GetEstimatedVRTorsoFrame()
		self_5.characterOrientation.CFrame = camera_2.CFrame * HumanoidRootPart

		if self_5.controlModule.inputMoveVector.Magnitude > 0 then
			self_5.motionDetTime = 0.1
		end

		if self_5.controlModule.inputMoveVector.Magnitude > 0 or self_5.motionDetTime > 0 then
			self_5.motionDetTime = self_5.motionDetTime - value_2
			HumanoidRootPart = VRService:GetUserCFrame(Enum.UserCFrame.Head)
			local value_5 = HumanoidRootPart.Rotation + HumanoidRootPart.Position * camera_2.HeadScale
			HumanoidRootPart = v_1.HumanoidRootPart
			v_12 = -0.7 * HumanoidRootPart.Size.Y / 2
			value_4 = camera_2.CFrame * value_5 * CFrame.new(0, v_12, 0)
			local LookVector = HumanoidRootPart.CFrame.LookVector
			local X_4 = X_3 - (value_4 - Vector3.new(LookVector.X, 0, LookVector.Z).Unit * HumanoidRootPart.Size.Y * 0.125).Position + camera_2.CFrame.Position
			local vector3 = Vector3.new(X_4.X, X_3.Y, X_4.Z)
			value_3 = camera_2.CFrame.Rotation + vector3
		elseif flag and VRCameraTeleportDetector.shouldRecenter(self_5.prevSubjStep, Magnitude, self_5.lastTeleportRecenter, tick()) then
			v_12 = VRService:GetUserCFrame(Enum.UserCFrame.Head)
			local value_6 = v_12.Rotation + v_12.Position * camera_2.HeadScale
			v_12 = v_1.HumanoidRootPart
			local value_7 = -0.7 * v_12.Size.Y / 2
			value_4 = camera_2.CFrame * value_6 * CFrame.new(0, value_7, 0)
			local LookVector_2 = v_12.CFrame.LookVector
			local X_5 = X_3 - (value_4 - Vector3.new(LookVector_2.X, 0, LookVector_2.Z).Unit * v_12.Size.Y * 0.125).Position + camera_2.CFrame.Position
			local vector3_2 = Vector3.new(X_5.X, X_3.Y, X_5.Z)
			value_3 = camera_2.CFrame.Rotation + vector3_2
			VRService:RecenterUserHeadCFrame()
			self_5:StartFadeFromBlack()
			self_5.lastTeleportRecenter = tick()
		else
			value_3 = camera_2.CFrame.Rotation + Vector3.new(camera_2.CFrame.Position.X, X_3.Y, camera_2.CFrame.Position.Z)
		end

		local value_6 = self_5:getRotation(value_2)

		if math.abs(value_6) > 0 then
			v_12 = VRService:GetUserCFrame(Enum.UserCFrame.Head)
			value_4 = v_12.Rotation + v_12.Position * camera_2.HeadScale
			v_12 = value_3 * value_4
			local cFrame = CFrame.new(v_12.Position)
			local value_8 = value_6 * 90
			value_3 = cFrame * CFrame.Angles(0, -math.rad(value_8), 0) * v_12.Rotation * value_4:Inverse()
		end
	end

	if flag then
		self_5.prevSubjStep = Magnitude
	end

	return value_3, value_3 * CFrame.new(0, 0, -0.5)
end
capturedVar_u_1.UpdateImmersionCamera = UpdateImmersionCamera

local function UpdateThirdPersonComfortTransform(self_6, value_9, cFrame_2, delta, value_10, value_11) --[[ Line: 339 ]]
	--[[
	Upvalues:
		[1] = VRService
	--]]
	local magnitude = self_6:GetCameraToSubjectDistance()
	local magnitude_2 = magnitude < 0.5 and 0.5 or magnitude

	if value_10 ~= nil and self_6.lastCameraFocus ~= nil then
		magnitude = value_10 - value_11
		local Torso = magnitude.magnitude > 0.01 and true or self_6.controlModule.inputMoveVector.magnitude > 0.01

		if Torso then
			self_6.motionDetTime = 0.1
		end

		self_6.motionDetTime = self_6.motionDetTime - value_9

		if (self_6.motionDetTime > 0 and true or Torso) and not self_6.needsReset then
			self_6.VRCameraFocusFrozen = true
			return cFrame_2, self_6.lastCameraFocus
		end

		Torso = self_6.lastCameraResetPosition == nil and true or (value_11 - self_6.lastCameraResetPosition).Magnitude > 1
		local value_12 = self_6:getRotation(value_9)

		if math.abs(value_12) > 0 then
			magnitude = delta:ToObjectSpace(cFrame_2)
			cFrame_2 = delta * CFrame.Angles(0, -value_12, 0) * magnitude
		end

		if self_6.VRCameraFocusFrozen and Torso or self_6.needsReset then
			VRService:RecenterUserHeadCFrame()
			self_6.VRCameraFocusFrozen = false
			self_6.needsReset = false
			self_6.lastCameraResetPosition = value_11
			self_6:ResetZoom()
			self_6:StartFadeFromBlack()
			Torso = self_6:GetHumanoid()
			local X_6 = Torso.Torso and Torso.Torso.CFrame.lookVector or Vector3.new(1, 0, 0)
			local vector3_3 = Vector3.new(X_6.X, 0, X_6.Z)
			local Y = delta.Position - vector3_3 * magnitude_2
			local vector3_4 = Vector3.new(delta.Position.X, Y.Y, delta.Position.Z)
			cFrame_2 = CFrame.new(Y, vector3_4)
		end
	end

	return cFrame_2, delta
end
capturedVar_u_1.UpdateThirdPersonComfortTransform = UpdateThirdPersonComfortTransform

local function UpdateThirdPersonFollowTransform(self_7, param_7, param_8, param_9, value_13, value_14) --[[ Line: 412 ]]
	--[[
	Upvalues:
		[1] = VRService
	--]]
	local camera_3 = workspace.CurrentCamera
	local value_15 = self_7:GetCameraToSubjectDistance()
	local position_3 = self_7:GetVRFocus(value_14, param_7)

	if self_7.needsReset then
		self_7.needsReset = false
		VRService:RecenterUserHeadCFrame()
		self_7:ResetZoom()
		self_7:StartFadeFromBlack()
	end

	if self_7.recentered then
		local gui = self_7:GetSubjectCFrame()

		if not gui then
			return camera_3.CFrame, camera_3.Focus
		end

		local gui_2 = position_3 * gui.Rotation * CFrame.new(0, 0, value_15)
		self_7.focusOffset = position_3:ToObjectSpace(gui_2)
		self_7.recentered = false
		return gui_2, position_3
	end

	local gui_2 = position_3:ToWorldSpace(self_7.focusOffset)
	local gui = value_13 - value_14
	local inputMoveVector = self_7.controlModule.inputMoveVector

	if gui.magnitude > 0.01 or inputMoveVector.magnitude > 0 then
		inputMoveVector = v_3:GetEstimatedVRTorsoFrame()
		local value_16 = inputMoveVector.Rotation + inputMoveVector.Position * camera_3.HeadScale
		local LookVector_3 = camera_3.CFrame * value_16
		local LookVector_4 = LookVector_3.LookVector
		local value_17 = Vector3.new(LookVector_4.X, 0, LookVector_4.Z).Unit * value_15
		local value_18 = position_3.Position - value_17
		gui_2 = gui_2:Lerp(CFrame.new(camera_3.CFrame.Position + value_18 - LookVector_3.Position) * gui_2.Rotation, 0.01)
	end

	local value_19 = self_7:getRotation(param_7)

	if math.abs(value_19) > 0 then
		inputMoveVector = position_3:ToObjectSpace(gui_2)
		gui_2 = position_3 * CFrame.Angles(0, -value_19, 0) * inputMoveVector
	end

	self_7.focusOffset = position_3:ToObjectSpace(gui_2)
	return gui_2, gui_2 * CFrame.new(0, 0, -value_15)
end
capturedVar_u_1.UpdateThirdPersonFollowTransform = UpdateThirdPersonFollowTransform

local function updateImmersionAutoRotate(self_8) --[[ Line: 491 ]]
	--[[
	Upvalues:
		[1] = VRService
	--]]
	local AutoRotate = self_8:GetHumanoid()

	if AutoRotate then
		if self_8:IsInFirstPerson() and VRService.AvatarGestures then
			if not self_8.autoRotateOverridden then
				self_8.savedAutoRotate = AutoRotate.AutoRotate
				self_8.autoRotateOverridden = true
			end

			AutoRotate.AutoRotate = false
		elseif self_8.autoRotateOverridden then
			AutoRotate.AutoRotate = self_8.savedAutoRotate
			self_8.autoRotateOverridden = false
		end
	else
		return
	end
end
capturedVar_u_1.updateImmersionAutoRotate = updateImmersionAutoRotate

local function OnEnabledChanged(self_9) --[[ Line: 511 ]]
	--[[
	Upvalues:
		[1] = VRBaseCamera
		[2] = flag_3
		[3] = VRService
	--]]
	VRBaseCamera.OnEnabledChanged(self_9)

	if flag_3 then
		if self_9.enabled then
			if not self_9.avatarGesturesChangedConn then
				self_9.avatarGesturesChangedConn = VRService:GetPropertyChangedSignal("AvatarGestures"):Connect(function() --[[ Line: 520 ]]
					--[[
					Upvalues:
						[1] = self_9
					--]]
					self_9:updateImmersionAutoRotate()
				end)
				return
			end
		elseif self_9.avatarGesturesChangedConn then
			self_9.avatarGesturesChangedConn:Disconnect()
			self_9.avatarGesturesChangedConn = nil
		end
	end
end
capturedVar_u_1.OnEnabledChanged = OnEnabledChanged

local function LeaveFirstPerson(self_10) --[[ Line: 530 ]]
	--[[
	Upvalues:
		[1] = VRBaseCamera
		[2] = flag_3
	--]]
	VRBaseCamera.LeaveFirstPerson(self_10)
	self_10.needsReset = true

	if self_10.VRBlur then
		self_10.VRBlur.Visible = false
	end

	if self_10.characterOrientation then
		self_10.characterOrientation.Enabled = false
	end

	if flag_3 then
		self_10:updateImmersionAutoRotate()
	else
		local flag_6 = self_10:GetHumanoid()

		if flag_6 then
			flag_6.AutoRotate = self_10.savedAutoRotate
		end
	end
end
capturedVar_u_1.LeaveFirstPerson = LeaveFirstPerson

return capturedVar_u_1
