-- [[ game.StarterPlayer.PlayerModule.CameraModule.VRBaseCamera ]]
-- Decompiled with x2125.xyz
local VRService = game:GetService("VRService")
local localPlayer = game:GetService("Players").LocalPlayer
local Lighting = game:GetService("Lighting")
local RunService = game:GetService("RunService")
local UserGameSettings = UserSettings():GetService("UserGameSettings")
local CameraInput = require(script.Parent:WaitForChild("CameraInput"))
local ZoomController = require(script.Parent:WaitForChild("ZoomController"))
require(script.Parent.Parent:WaitForChild("CommonUtils")).get("FlagUtil")
local CameraGamepadResetAction = script.Parent.Parent:WaitForChild("InputContexts"):WaitForChild("CameraContext"):WaitForChild("CameraGamepadResetAction")
local BaseCamera = require(script.Parent:WaitForChild("BaseCamera"))
local capturedVar_u_1 = setmetatable({}, BaseCamera)
capturedVar_u_1.__index = capturedVar_u_1

local function new() --[[ Line: 38 ]]
	--[[
	Upvalues:
		[1] = BaseCamera
		[2] = capturedVar_u_1
		[3] = CameraGamepadResetAction
	--]]
	local baseCamera = BaseCamera.new()
	local capturedVar_u_2 = setmetatable(baseCamera, capturedVar_u_1)
	capturedVar_u_2.gamepadZoomLevels = { 0, 7 }
	capturedVar_u_2.headScale = 1
	capturedVar_u_2:SetCameraToSubjectDistance(7)
	capturedVar_u_2.VRFadeResetTimer = 0
	capturedVar_u_2.VREdgeBlurTimer = 0
	capturedVar_u_2.needsReset = true
	capturedVar_u_2.recentered = false
	capturedVar_u_2.gamepadResetConnection = CameraGamepadResetAction.Pressed:Connect(function() --[[ Line: 57 ]]
		--[[
		Upvalues:
			[1] = capturedVar_u_2
		--]]
		capturedVar_u_2:GamepadReset()
	end)
	capturedVar_u_2:Reset()
	return capturedVar_u_2
end
capturedVar_u_1.new = new

local function Reset(self) --[[ Line: 67 ]]
	self.stepRotateTimeout = 0
end
capturedVar_u_1.Reset = Reset

local function GetModuleName(self_2) --[[ Line: 71 ]]
	return "VRBaseCamera"
end
capturedVar_u_1.GetModuleName = GetModuleName

local function GamepadZoomPress(self_3) --[[ Line: 75 ]]
	--[[
	Upvalues:
		[1] = BaseCamera
	--]]
	BaseCamera.GamepadZoomPress(self_3)
	self_3:GamepadReset()
	self_3:ResetZoom()
end
capturedVar_u_1.GamepadZoomPress = GamepadZoomPress

local function GamepadReset(self_4) --[[ Line: 83 ]]
	self_4.stepRotateTimeout = 0
	self_4.needsReset = true
end
capturedVar_u_1.GamepadReset = GamepadReset

local function ResetZoom(self_5) --[[ Line: 88 ]]
	--[[
	Upvalues:
		[1] = ZoomController
	--]]
	ZoomController.SetZoomParameters(self_5.currentSubjectDistance, 0)
	ZoomController.ReleaseSpring()
end
capturedVar_u_1.ResetZoom = ResetZoom

local function OnEnabledChanged(self_6) --[[ Line: 93 ]]
	--[[
	Upvalues:
		[1] = BaseCamera
		[2] = CameraGamepadResetAction
		[3] = VRService
		[4] = Lighting
	--]]
	BaseCamera.OnEnabledChanged(self_6)

	if self_6.enabled then
		CameraGamepadResetAction.Enabled = true
		self_6.thirdPersonOptionChanged = VRService:GetPropertyChangedSignal("ThirdPersonFollowCamEnabled"):Connect(function() --[[ Line: 101 ]]
			--[[
			Upvalues:
				[1] = self_6
			--]]
			self_6:Reset()
		end)
		self_6.vrRecentered = VRService.UserCFrameChanged:Connect(function(flag, param) --[[ Line: 105 ]]
			--[[
			Upvalues:
				[1] = self_6
			--]]
			if flag == Enum.UserCFrame.Floor then
				self_6.recentered = true
			end
		end)
	else
		if self_6.inFirstPerson then
			self_6:GamepadZoomPress()
		end

		if self_6.thirdPersonOptionChanged then
			self_6.thirdPersonOptionChanged:Disconnect()
			self_6.thirdPersonOptionChanged = nil
		end

		if self_6.vrRecentered then
			self_6.vrRecentered:Disconnect()
			self_6.vrRecentered = nil
		end

		if self_6.cameraHeadScaleChangedConn then
			self_6.cameraHeadScaleChangedConn:Disconnect()
			self_6.cameraHeadScaleChangedConn = nil
		end

		CameraGamepadResetAction.Enabled = false
		local VRFade = Lighting:FindFirstChild("VRFade")

		if VRFade then
			VRFade.Brightness = 0
		end
	end
end
capturedVar_u_1.OnEnabledChanged = OnEnabledChanged

local function OnCurrentCameraChanged(self_7) --[[ Line: 142 ]]
	--[[
	Upvalues:
		[1] = BaseCamera
	--]]
	BaseCamera.OnCurrentCameraChanged(self_7)

	if self_7.cameraHeadScaleChangedConn then
		self_7.cameraHeadScaleChangedConn:Disconnect()
		self_7.cameraHeadScaleChangedConn = nil
	end

	local camera = workspace.CurrentCamera

	if camera then
		self_7.cameraHeadScaleChangedConn = camera:GetPropertyChangedSignal("HeadScale"):Connect(function() --[[ Line: 154 ]]
			--[[
			Upvalues:
				[1] = self_7
			--]]
			self_7:OnHeadScaleChanged()
		end)
		self_7:OnHeadScaleChanged()
	end
end
capturedVar_u_1.OnCurrentCameraChanged = OnCurrentCameraChanged

local function OnHeadScaleChanged(self_8) --[[ Line: 161 ]]
	local HeadScale = workspace.CurrentCamera.HeadScale

	for index, entry in self_8.gamepadZoomLevels do
		self_8.gamepadZoomLevels[index] = entry * HeadScale / self_8.headScale
	end

	self_8:SetCameraToSubjectDistance(self_8:GetCameraToSubjectDistance() * HeadScale / self_8.headScale)
	self_8.headScale = HeadScale
end
capturedVar_u_1.OnHeadScaleChanged = OnHeadScaleChanged

local function GetVRFocus(self_9, x, value) --[[ Line: 176 ]]
	local y = self_9.lastCameraFocus or x
	local v_3 = self_9.cameraTranslationConstraints.y + value
	local v_4 = math.min(1, v_3)
	self_9.cameraTranslationConstraints = Vector3.new(self_9.cameraTranslationConstraints.x, v_4, self_9.cameraTranslationConstraints.z)
	v_4 = self_9:GetCameraHeight()
	local vector3 = Vector3.new(0, v_4, 0)
	return CFrame.new(Vector3.new(x.x, y.y, x.z):Lerp(x + vector3, self_9.cameraTranslationConstraints.y))
end
capturedVar_u_1.GetVRFocus = GetVRFocus

local function StartFadeFromBlack(self_10) --[[ Line: 195 ]]
	--[[
	Upvalues:
		[1] = UserGameSettings
		[2] = Lighting
	--]]
	if UserGameSettings.VignetteEnabled ~= false then
		local v_5 = Lighting:FindFirstChild("VRFade")

		if not v_5 then
			v_5 = Instance.new("ColorCorrectionEffect")
			v_5.Name = "VRFade"
			v_5.Parent = Lighting
		end

		v_5.Brightness = -1
		self_10.VRFadeResetTimer = 0.1
	end
end
capturedVar_u_1.StartFadeFromBlack = StartFadeFromBlack

local function UpdateFadeFromBlack(self_11, value_2: number) --[[ Line: 210 ]]
	--[[
	Upvalues:
		[1] = Lighting
	--]]
	local VRFade_2 = Lighting:FindFirstChild("VRFade")

	if self_11.VRFadeResetTimer > 0 then
		local VRFade_3 = self_11.VRFadeResetTimer - value_2
		self_11.VRFadeResetTimer = math.max(VRFade_3, 0)
		VRFade_3 = Lighting:FindFirstChild("VRFade")

		if VRFade_3 and VRFade_3.Brightness < 0 then
			local v_6 = VRFade_3.Brightness + value_2 * 10
			VRFade_3.Brightness = math.min(v_6, 0)
			return
		end
	elseif VRFade_2 then
		VRFade_2.Brightness = 0
	end
end
capturedVar_u_1.UpdateFadeFromBlack = UpdateFadeFromBlack

local function StartVREdgeBlur(self_12, gui, flag_2) --[[ Line: 226 ]]
	--[[
	Upvalues:
		[1] = UserGameSettings
		[2] = RunService
		[3] = VRService
	--]]
	if flag_2 or UserGameSettings.VignetteEnabled ~= false then
		local VRBlurPart_2 = workspace.CurrentCamera:FindFirstChild("VRBlurPart")

		if not VRBlurPart_2 then
			local VRBlurPart = Instance.new("Part")
			VRBlurPart.Name = "VRBlurPart"
			VRBlurPart.Parent = workspace.CurrentCamera
			VRBlurPart.CanTouch = false
			VRBlurPart.CanCollide = false
			VRBlurPart.CanQuery = false
			VRBlurPart.Anchored = true
			VRBlurPart.Size = Vector3.new(0.44, 0.47, 1)
			VRBlurPart.Transparency = 1
			VRBlurPart.CastShadow = false
			RunService.RenderStepped:Connect(function(deltaTime) --[[ Line: 246 ]]
				--[[
				Upvalues:
					[1] = VRService
					[2] = VRBlurPart
				--]]
				local position = VRService:GetUserCFrame(Enum.UserCFrame.Head)
				local LookVector = workspace.CurrentCamera.CFrame * (CFrame.new(position.Position * workspace.CurrentCamera.HeadScale) * (position - position.Position))
				VRBlurPart.CFrame = LookVector * CFrame.Angles(0, math.pi, 0) + LookVector.LookVector * (1.05 * workspace.CurrentCamera.HeadScale)
				VRBlurPart.Size = Vector3.new(0.44, 0.47, 1) * workspace.CurrentCamera.HeadScale
			end)
			VRBlurPart_2 = VRBlurPart
		end

		local VRBlurScreen_2 = gui.PlayerGui:FindFirstChild("VRBlurScreen")
		local v_7

		if VRBlurScreen_2 then
			v_7 = VRBlurScreen_2:FindFirstChild("VRBlur")
		else
			v_7 = nil
		end

		if not v_7 then
			local VRBlurScreen = VRBlurScreen_2 or Instance.new("SurfaceGui")
			VRBlurScreen.Name = "VRBlurScreen"
			VRBlurScreen.Parent = gui.PlayerGui
			VRBlurScreen.Adornee = VRBlurPart_2
			v_7 = Instance.new("ImageLabel")
			v_7.Name = "VRBlur"
			v_7.Parent = VRBlurScreen
			v_7.Image = "rbxasset://textures/ui/VR/edgeBlur.png"
			v_7.AnchorPoint = Vector2.new(0.5, 0.5)
			v_7.Position = UDim2.new(0.5, 0, 0.5, 0)
			local v_8 = workspace.CurrentCamera.ViewportSize.X * 2.3 / 512
			local v_9 = workspace.CurrentCamera.ViewportSize.Y * 2.3 / 512
			v_7.Size = UDim2.fromScale(v_8, v_9)
			v_7.BackgroundTransparency = 1
			v_7.Active = true
			v_7.ScaleType = Enum.ScaleType.Stretch
		end

		v_7.Visible = true
		v_7.ImageTransparency = 0
		self_12.VREdgeBlurTimer = 0.14
	end
end
capturedVar_u_1.StartVREdgeBlur = StartVREdgeBlur

local function UpdateEdgeBlur(self_13, gui_2, value_3) --[[ Line: 300 ]]
	local VRBlurScreen_3 = gui_2.PlayerGui:FindFirstChild("VRBlurScreen")
	local VRBlur

	if VRBlurScreen_3 then
		VRBlur = VRBlurScreen_3:FindFirstChild("VRBlur")
	else
		VRBlur = nil
	end

	if VRBlur then
		if self_13.VREdgeBlurTimer > 0 then
			self_13.VREdgeBlurTimer = self_13.VREdgeBlurTimer - value_3
			VRBlurScreen_3 = gui_2.PlayerGui:FindFirstChild("VRBlurScreen")
			local flag_3 = VRBlurScreen_3 and VRBlurScreen_3:FindFirstChild("VRBlur")

			if flag_3 then
				flag_3.ImageTransparency = 1 - math.clamp(self_13.VREdgeBlurTimer, 0.01, 0.14) * 7.142857142857142
				return
			end
		else
			VRBlur.Visible = false
		end
	end
end
capturedVar_u_1.UpdateEdgeBlur = UpdateEdgeBlur

local function GetCameraHeight(self_14) --[[ Line: 326 ]]
	return self_14.inFirstPerson and 0 or 0.25881904510252074 * self_14.currentSubjectDistance
end
capturedVar_u_1.GetCameraHeight = GetCameraHeight

local function GetSubjectCFrame(self_15) --[[ Line: 333 ]]
	--[[
	Upvalues:
		[1] = BaseCamera
	--]]
	local v_10 = BaseCamera.GetSubjectCFrame(self_15)
	local v_11 = workspace.CurrentCamera

	if v_11 then
		v_11 = v_11.CameraSubject
	end

	if not v_11 then
		return v_10
	end

	if v_11:IsA("Humanoid") and (v_11:GetState() == Enum.HumanoidStateType.Dead and v_11 == self_15.lastSubject) then
		v_10 = self_15.lastSubjectCFrame
	end

	if v_10 then
		self_15.lastSubjectCFrame = v_10
	end

	return v_10
end
capturedVar_u_1.GetSubjectCFrame = GetSubjectCFrame

local function GetSubjectPosition(self_16) --[[ Line: 359 ]]
	--[[
	Upvalues:
		[1] = BaseCamera
	--]]
	local v_12 = BaseCamera.GetSubjectPosition(self_16)
	local v_13 = game.Workspace.CurrentCamera

	if v_13 then
		v_13 = v_13.CameraSubject
	end

	if not v_13 then
		return nil
	end

	if v_13:IsA("Humanoid") then
		if v_13:GetState() == Enum.HumanoidStateType.Dead and v_13 == self_16.lastSubject then
			v_12 = self_16.lastSubjectPosition
		end
	elseif v_13:IsA("VehicleSeat") then
		v_12 = v_13.CFrame.Position + v_13.CFrame:vectorToWorldSpace(Vector3.new(0, 4, 0))
	end

	self_16.lastSubjectPosition = v_12
	return v_12
end
capturedVar_u_1.GetSubjectPosition = GetSubjectPosition

local function getRotation(self_17, value_4) --[[ Line: 388 ]]
	--[[
	Upvalues:
		[1] = CameraInput
		[2] = UserGameSettings
	--]]
	local X = CameraInput.getRotation(value_4)

	if UserGameSettings.VRSmoothRotationEnabled then
		return X.X
	end

	local X_2 = X.X

	if math.abs(X_2) > 0.03 then
		if self_17.stepRotateTimeout > 0 then
			self_17.stepRotateTimeout = self_17.stepRotateTimeout - value_4
		end

		if self_17.stepRotateTimeout <= 0 then
			local v_14 = (X.X < 0 and -1 or 1) * 0.5235987755982988
			self_17:StartFadeFromBlack()
			self_17.stepRotateTimeout = 0.25
			return v_14
		end
	else
		X_2 = X.X

		if math.abs(X_2) < 0.02 then
			self_17.stepRotateTimeout = 0
		end
	end

	return 0
end
capturedVar_u_1.getRotation = getRotation

local function HandleSubjectDistance(self_18, IsInFirstPerson) --[[ Line: 422 ]]
	if IsInFirstPerson and (IsInFirstPerson.IsInFirstPerson and IsInFirstPerson:IsInFirstPerson()) then
		self_18:SetCameraToSubjectDistance(0)
	end
end
capturedVar_u_1.HandleSubjectDistance = HandleSubjectDistance

return capturedVar_u_1
