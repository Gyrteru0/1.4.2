-- [[ game.StarterPlayer.PlayerModule.CameraModule.BaseCamera ]]
-- Decompiled with x2125.xyz
local Players = game:GetService("Players")
local VRService = game:GetService("VRService")
local GuiService = game:GetService("GuiService")
local UserGameSettings = UserSettings():GetService("UserGameSettings")
local CommonUtils = require(script.Parent.Parent:WaitForChild("CommonUtils"))
local new_2 = CommonUtils.get("ConnectionUtil")
CommonUtils.get("FlagUtil")
local CameraUtils = require(script.Parent:WaitForChild("CameraUtils"))
local ZoomController = require(script.Parent:WaitForChild("ZoomController"))
local CameraToggleStateController = require(script.Parent:WaitForChild("CameraToggleStateController"))
local CameraInput = require(script.Parent:WaitForChild("CameraInput"))
local CameraUI = require(script.Parent:WaitForChild("CameraUI"))
local CameraGamepadZoomAction = script.Parent.Parent:WaitForChild("InputContexts"):WaitForChild("CameraContext"):WaitForChild("CameraGamepadZoomAction")
local localPlayer = Players.LocalPlayer
local capturedVar_u_1 = {}
capturedVar_u_1.__index = capturedVar_u_1

local function new() --[[ Line: 77 ]]
	--[[
	Upvalues:
		[1] = capturedVar_u_1
		[2] = new_2
		[3] = localPlayer
		[4] = CameraGamepadZoomAction
		[5] = UserGameSettings
	--]]
	local lastSubjectPosition = setmetatable({}, capturedVar_u_1)
	lastSubjectPosition._connections = new_2.new()
	lastSubjectPosition.gamepadZoomLevels = { 0, 10, 20 }
	lastSubjectPosition.FIRST_PERSON_DISTANCE_THRESHOLD = 1
	lastSubjectPosition.cameraType = nil
	lastSubjectPosition.cameraMovementMode = nil
	lastSubjectPosition.lastCameraTransform = nil
	lastSubjectPosition.lastUserPanCamera = tick()
	lastSubjectPosition.humanoidRootPart = nil
	lastSubjectPosition.humanoidCache = {}
	lastSubjectPosition.lastSubject = nil
	lastSubjectPosition.lastSubjectPosition = Vector3.new(0, 5, 0)
	lastSubjectPosition.lastSubjectCFrame = CFrame.new(lastSubjectPosition.lastSubjectPosition)
	lastSubjectPosition.currentSubjectDistance = math.clamp(12.5, localPlayer.CameraMinZoomDistance, localPlayer.CameraMaxZoomDistance)
	lastSubjectPosition.inFirstPerson = false
	lastSubjectPosition.inMouseLockedMode = false
	lastSubjectPosition.resetCameraAngle = true
	lastSubjectPosition.enabled = false
	lastSubjectPosition.cameraChangedConn = nil
	lastSubjectPosition.shouldUseVRRotation = false
	lastSubjectPosition.VRRotationIntensityAvailable = false
	lastSubjectPosition.lastVRRotationIntensityCheckTime = 0
	lastSubjectPosition.lastVRRotationTime = 0
	lastSubjectPosition.vrRotateKeyCooldown = {}
	lastSubjectPosition.cameraTranslationConstraints = Vector3.new(1, 1, 1)
	lastSubjectPosition.humanoidJumpOrigin = nil
	lastSubjectPosition.trackingHumanoid = nil
	lastSubjectPosition.cameraFrozen = false
	lastSubjectPosition.subjectStateChangedConn = nil
	lastSubjectPosition.gamepadZoomPressConnection = CameraGamepadZoomAction.Pressed:Connect(function() --[[ Line: 126 ]]
		--[[
		Upvalues:
			[1] = lastSubjectPosition
		--]]
		lastSubjectPosition:GamepadZoomPress()
	end)
	lastSubjectPosition.mouseLockOffset = Vector3.new(0, 0, 0)
	UserGameSettings:SetCameraYInvertVisible()
	UserGameSettings:SetGamepadCameraSensitivityVisible()
	return lastSubjectPosition
end
capturedVar_u_1.new = new

local function GetModuleName(self) --[[ Line: 139 ]]
	return "BaseCamera"
end
capturedVar_u_1.GetModuleName = GetModuleName

local function onSelectedObjectChanged() --[[ Line: 143 ]]
	--[[
	Upvalues:
		[1] = CameraGamepadZoomAction
		[2] = GuiService
	--]]
	CameraGamepadZoomAction.Enabled = not GuiService.SelectedObject
end

local function _setUpConfigurations(self_2) --[[ Line: 147 ]]
	--[[
	Upvalues:
		[1] = localPlayer
		[2] = GuiService
		[3] = CameraGamepadZoomAction
	--]]
	self_2._connections:trackConnection("CHARACTER_ADDED", localPlayer.CharacterAdded:Connect(function(character) --[[ Line: 150 ]]
		--[[
		Upvalues:
			[1] = self_2
		--]]
		self_2:OnCharacterAdded(character)
	end))
	self_2.humanoidRootPart = nil
	self_2._connections:trackConnection("CAMERA_MODE_CHANGED", localPlayer:GetPropertyChangedSignal("CameraMode"):Connect(function() --[[ Line: 158 ]]
		--[[
		Upvalues:
			[1] = self_2
		--]]
		self_2:OnPlayerCameraPropertyChange()
	end))
	self_2._connections:trackConnection("CAMERA_MIN_DISTANCE_CHANGED", localPlayer:GetPropertyChangedSignal("CameraMinZoomDistance"):Connect(function() --[[ Line: 164 ]]
		--[[
		Upvalues:
			[1] = self_2
		--]]
		self_2:OnPlayerCameraPropertyChange()
	end))
	self_2._connections:trackConnection("CAMERA_MAX_DISTANCE_CHANGED", localPlayer:GetPropertyChangedSignal("CameraMaxZoomDistance"):Connect(function() --[[ Line: 170 ]]
		--[[
		Upvalues:
			[1] = self_2
		--]]
		self_2:OnPlayerCameraPropertyChange()
	end))
	self_2._connections:trackConnection("SELECTION_MODE_CHANGED", GuiService:GetPropertyChangedSignal("SelectedObject"):Connect(function() --[[ Line: 176 ]]
		--[[
		Upvalues:
			[1] = CameraGamepadZoomAction
			[2] = GuiService
		--]]
		CameraGamepadZoomAction.Enabled = not GuiService.SelectedObject
	end))
	self_2:OnPlayerCameraPropertyChange()
end
capturedVar_u_1._setUpConfigurations = _setUpConfigurations

local function OnCharacterAdded(self_3, param) --[[ Line: 183 ]]
	self_3.resetCameraAngle = self_3.resetCameraAngle or self_3:GetEnabled()
	self_3.humanoidRootPart = nil
end
capturedVar_u_1.OnCharacterAdded = OnCharacterAdded

local function GetHumanoidRootPart(self_4) --[[ Line: 190 ]]
	--[[
	Upvalues:
		[1] = localPlayer
	--]]
	local RootPart = not self_4.humanoidRootPart and (localPlayer.Character and localPlayer.Character:FindFirstChildOfClass("Humanoid"))

	if RootPart then
		self_4.humanoidRootPart = RootPart.RootPart
	end

	return self_4.humanoidRootPart
end
capturedVar_u_1.GetHumanoidRootPart = GetHumanoidRootPart

local function GetSubjectCFrame(self_5) --[[ Line: 202 ]]
	local v_2 = self_5.lastSubjectCFrame
	local v_3 = workspace.CurrentCamera

	if v_3 then
		v_3 = v_3.CameraSubject
	end

	if not v_3 then
		return v_2
	end

	if v_3:IsA("Humanoid") then
		local value = v_3:GetState() == Enum.HumanoidStateType.Dead
		local CameraOffset = v_3.CameraOffset

		if self_5:GetIsMouseLocked() then
			local vector3 = Vector3.new()
		end

		local RootPart_2 = v_3.RootPart

		if value and (v_3.Parent and v_3.Parent:IsA("Model")) then
			local Head = v_3.Parent:FindFirstChild("Head") or RootPart_2
		end

		if RootPart_2 and RootPart_2:IsA("BasePart") then
			local position

			if v_3.RigType == Enum.HumanoidRigType.R15 then
				if v_3.AutomaticScalingEnabled then
					position = Vector3.new(0, 1.5, 0)
					local RootPart_3 = v_3.RootPart

					if RootPart_2 == RootPart_3 then
						local value_2 = (RootPart_3.Size.Y - 2) / 2
						position = position + Vector3.new(0, value_2, 0)
					end
				else
					position = Vector3.new(0, 2, 0)
				end
			else
				position = Vector3.new(0, 1.5, 0)
			end

			local v_4 = RootPart_2.CFrame * CFrame.new((value and Vector3.new(0, 0, 0) or position) + CameraOffset)
		end
	elseif v_3:IsA("BasePart") then
		v_2 = v_3.CFrame
	elseif v_3:IsA("Model") then
		if v_3.PrimaryPart then
			local v_5 = v_3:GetPrimaryPartCFrame()
		else
			local cFrame = CFrame.new()
		end
	end

	if v_2 then
		self_5.lastSubjectCFrame = v_2
	end

	return v_2
end
capturedVar_u_1.GetSubjectCFrame = GetSubjectCFrame

local function GetSubjectVelocity(self_6) --[[ Line: 273 ]]
	local v_6 = workspace.CurrentCamera

	if v_6 then
		v_6 = v_6.CameraSubject
	end

	if not v_6 then
		return Vector3.new(0, 0, 0)
	end

	if v_6:IsA("BasePart") then
		return v_6.Velocity
	end

	local RootPart_4

	if v_6:IsA("Humanoid") then
		RootPart_4 = v_6.RootPart

		if RootPart_4 then
			return RootPart_4.Velocity
		end
	else
		RootPart_4 = v_6:IsA("Model") and v_6.PrimaryPart

		if RootPart_4 then
			return RootPart_4.Velocity
		end
	end

	return Vector3.new(0, 0, 0)
end
capturedVar_u_1.GetSubjectVelocity = GetSubjectVelocity

local function GetSubjectRotVelocity(self_7) --[[ Line: 300 ]]
	local v_7 = workspace.CurrentCamera

	if v_7 then
		v_7 = v_7.CameraSubject
	end

	if not v_7 then
		return Vector3.new(0, 0, 0)
	end

	if v_7:IsA("BasePart") then
		return v_7.RotVelocity
	end

	local RootPart_5

	if v_7:IsA("Humanoid") then
		RootPart_5 = v_7.RootPart

		if RootPart_5 then
			return RootPart_5.RotVelocity
		end
	else
		RootPart_5 = v_7:IsA("Model") and v_7.PrimaryPart

		if RootPart_5 then
			return RootPart_5.RotVelocity
		end
	end

	return Vector3.new(0, 0, 0)
end
capturedVar_u_1.GetSubjectRotVelocity = GetSubjectRotVelocity

local function StepZoom(self_8, param_2: number?) --[[ Line: 327 ]]
	--[[
	Upvalues:
		[1] = CameraInput
		[2] = ZoomController
	--]]
	local currentSubjectDistance = self_8.currentSubjectDistance
	local value_3 = CameraInput.getZoomDelta(param_2)

	if math.abs(value_3) > 0 then
		local v_8, v_9

		if value_3 > 0 then
			local v_10 = currentSubjectDistance + value_3 * (currentSubjectDistance * 0.5 + 1)
			v_9 = math.max(v_10, self_8.FIRST_PERSON_DISTANCE_THRESHOLD)
		else
			v_8 = (currentSubjectDistance + value_3) / (1 - value_3 * 0.5)
			v_9 = math.max(v_8, 0.5)
		end

		self_8:SetCameraToSubjectDistance(v_9 < self_8.FIRST_PERSON_DISTANCE_THRESHOLD and 0.5 or v_9)
	end

	return ZoomController.GetZoomRadius()
end
capturedVar_u_1.StepZoom = StepZoom

local function GetSubjectPosition(self_9) --[[ Line: 352 ]]
	local v_11 = self_9.lastSubjectPosition
	local v_12 = game.Workspace.CurrentCamera

	if v_12 then
		v_12 = v_12.CameraSubject
	end

	if not v_12 then
		return nil
	end

	if v_12:IsA("Humanoid") then
		local value_4 = v_12:GetState() == Enum.HumanoidStateType.Dead
		local CameraOffset_2 = v_12.CameraOffset

		if self_9:GetIsMouseLocked() then
			local vector3_2 = Vector3.new()
		end

		local RootPart_6 = v_12.RootPart

		if value_4 and (v_12.Parent and v_12.Parent:IsA("Model")) then
			local Head_2 = v_12.Parent:FindFirstChild("Head") or RootPart_6
		end

		if RootPart_6 and RootPart_6:IsA("BasePart") then
			local position_2

			if v_12.RigType == Enum.HumanoidRigType.R15 then
				if v_12.AutomaticScalingEnabled then
					position_2 = Vector3.new(0, 1.5, 0)

					if RootPart_6 == v_12.RootPart then
						local value_5 = v_12.RootPart.Size.Y / 2 - 1
						position_2 = position_2 + Vector3.new(0, value_5, 0)
					end
				else
					position_2 = Vector3.new(0, 2, 0)
				end
			else
				position_2 = Vector3.new(0, 1.5, 0)
			end

			local v_13 = RootPart_6.CFrame.Position + RootPart_6.CFrame:vectorToWorldSpace((value_4 and Vector3.new(0, 0, 0) or position_2) + CameraOffset_2)
		end
	elseif v_12:IsA("VehicleSeat") then
		local v_14 = v_12.CFrame.Position + v_12.CFrame:vectorToWorldSpace(Vector3.new(0, 5, 0))
	elseif v_12:IsA("SkateboardPlatform") then
		local v_15 = v_12.CFrame.Position + Vector3.new(0, 5, 0)
	elseif v_12:IsA("BasePart") then
		v_11 = v_12.CFrame.Position
	elseif v_12:IsA("Model") then
		if v_12.PrimaryPart then
			local position_3 = v_12:GetPrimaryPartCFrame().Position
		else
			local position_4 = v_12:GetModelCFrame().Position
		end
	end

	self_9.lastSubject = v_12
	self_9.lastSubjectPosition = v_11
	return v_11
end
capturedVar_u_1.GetSubjectPosition = GetSubjectPosition

local function OnCurrentCameraChanged(self_10) --[[ Line: 430 ]]
	if self_10.cameraSubjectChangedConn then
		self_10.cameraSubjectChangedConn:Disconnect()
		self_10.cameraSubjectChangedConn = nil
	end

	local camera = game.Workspace.CurrentCamera

	if camera then
		self_10.cameraSubjectChangedConn = camera:GetPropertyChangedSignal("CameraSubject"):Connect(function() --[[ Line: 439 ]]
			--[[
			Upvalues:
				[1] = self_10
			--]]
			self_10:OnNewCameraSubject()
		end)
		self_10:OnNewCameraSubject()
	end
end
capturedVar_u_1.OnCurrentCameraChanged = OnCurrentCameraChanged

local function OnPlayerCameraPropertyChange(self_11) --[[ Line: 446 ]]
	self_11:SetCameraToSubjectDistance(self_11.currentSubjectDistance)
end
capturedVar_u_1.OnPlayerCameraPropertyChange = OnPlayerCameraPropertyChange

local function InputTranslationToCameraAngleChange(self_12, value_6, value_7) --[[ Line: 451 ]]
	return value_6 * value_7
end
capturedVar_u_1.InputTranslationToCameraAngleChange = InputTranslationToCameraAngleChange

local function GamepadZoomPress(self_13) --[[ Line: 457 ]]
	--[[
	Upvalues:
		[1] = localPlayer
	--]]
	local flag = self_13:GetCameraToSubjectDistance()
	local v_16 = localPlayer.CameraMaxZoomDistance

	for index = #self_13.gamepadZoomLevels, 1, -1 do
		local CameraMinZoomDistance = self_13.gamepadZoomLevels[index]

		if v_16 < CameraMinZoomDistance then
			continue
		end

		if CameraMinZoomDistance < localPlayer.CameraMinZoomDistance then
			CameraMinZoomDistance = localPlayer.CameraMinZoomDistance

			if v_16 == CameraMinZoomDistance then
				break
			end
		end

		if CameraMinZoomDistance + (v_16 - CameraMinZoomDistance) / 2 < flag then
			self_13:SetCameraToSubjectDistance(CameraMinZoomDistance)
			return
		end

		v_16 = CameraMinZoomDistance
	end

	self_13:SetCameraToSubjectDistance(self_13.gamepadZoomLevels[#self_13.gamepadZoomLevels])
end
capturedVar_u_1.GamepadZoomPress = GamepadZoomPress

local function Enable(self_14, flag_2: boolean) --[[ Line: 494 ]]
	if self_14.enabled ~= flag_2 then
		self_14.enabled = flag_2
		self_14:OnEnabledChanged()
	end
end
capturedVar_u_1.Enable = Enable

local function OnEnabledChanged(self_15) --[[ Line: 502 ]]
	--[[
	Upvalues:
		[1] = CameraInput
		[2] = CameraGamepadZoomAction
		[3] = localPlayer
	--]]
	if self_15.enabled then
		self_15:_setUpConfigurations()
		CameraInput.setInputEnabled(true)
		CameraGamepadZoomAction.Enabled = true

		if localPlayer.CameraMode == Enum.CameraMode.LockFirstPerson then
			self_15.currentSubjectDistance = 0.5

			if not self_15.inFirstPerson then
				self_15:EnterFirstPerson()
			end
		end

		if self_15.cameraChangedConn then
			self_15.cameraChangedConn:Disconnect()
			self_15.cameraChangedConn = nil
		end

		self_15.cameraChangedConn = workspace:GetPropertyChangedSignal("CurrentCamera"):Connect(function() --[[ Line: 521 ]]
			--[[
			Upvalues:
				[1] = self_15
			--]]
			self_15:OnCurrentCameraChanged()
		end)
		self_15:OnCurrentCameraChanged()
	else
		self_15._connections:disconnectAll()
		CameraInput.setInputEnabled(false)
		CameraGamepadZoomAction.Enabled = false
		self_15:Cleanup()
	end
end
capturedVar_u_1.OnEnabledChanged = OnEnabledChanged

local function GetEnabled(self_16) --[[ Line: 536 ]]
	return self_16.enabled
end
capturedVar_u_1.GetEnabled = GetEnabled

local function Cleanup(self_17) --[[ Line: 540 ]]
	--[[
	Upvalues:
		[1] = CameraUtils
	--]]
	if self_17.subjectStateChangedConn then
		self_17.subjectStateChangedConn:Disconnect()
		self_17.subjectStateChangedConn = nil
	end

	if self_17.cameraChangedConn then
		self_17.cameraChangedConn:Disconnect()
		self_17.cameraChangedConn = nil
	end

	self_17.lastCameraTransform = nil
	self_17.lastSubjectCFrame = nil
	CameraUtils.restoreMouseBehavior()
end
capturedVar_u_1.Cleanup = Cleanup

local function UpdateMouseBehavior(self_18) --[[ Line: 557 ]]
	--[[
	Upvalues:
		[1] = UserGameSettings
		[2] = CameraUI
		[3] = CameraInput
		[4] = CameraToggleStateController
		[5] = CameraUtils
	--]]
	local flag_3 = UserGameSettings.ComputerMovementMode == Enum.ComputerMovementMode.ClickToMove

	if self_18.isCameraToggle and flag_3 == false then
		CameraUI.setCameraModeToastEnabled(true)
		CameraInput.enableCameraToggleInput()
		CameraToggleStateController(self_18.inFirstPerson)
		return
	else
		CameraUI.setCameraModeToastEnabled(false)
		CameraInput.disableCameraToggleInput()

		if self_18.inFirstPerson or self_18.inMouseLockedMode then
			CameraUtils.setRotationTypeOverride(Enum.RotationType.CameraRelative)
			CameraUtils.setMouseBehaviorOverride(Enum.MouseBehavior.LockCenter)
			return
		else
			CameraUtils.restoreRotationType()

			if CameraInput.getPanActivated() then
				CameraUtils.setMouseBehaviorOverride(Enum.MouseBehavior.LockCurrentPosition)
			else
				CameraUtils.restoreMouseBehavior()
			end
		end
	end
end
capturedVar_u_1.UpdateMouseBehavior = UpdateMouseBehavior

local function UpdateForDistancePropertyChange(self_19) --[[ Line: 585 ]]
	self_19:SetCameraToSubjectDistance(self_19.currentSubjectDistance)
end
capturedVar_u_1.UpdateForDistancePropertyChange = UpdateForDistancePropertyChange

local function SetCameraToSubjectDistance(self_20, value_8: number) --[[ Line: 591 ]]
	--[[
	Upvalues:
		[1] = localPlayer
		[2] = ZoomController
	--]]
	if localPlayer.CameraMode == Enum.CameraMode.LockFirstPerson then
		self_20.currentSubjectDistance = 0.5

		if not self_20.inFirstPerson then
			self_20:EnterFirstPerson()
		end
	else
		local flag_4 = math.clamp(value_8, localPlayer.CameraMinZoomDistance, localPlayer.CameraMaxZoomDistance)

		if flag_4 < 1 then
			self_20.currentSubjectDistance = 0.5

			if not self_20.inFirstPerson then
				self_20:EnterFirstPerson()
			end
		else
			self_20.currentSubjectDistance = flag_4

			if self_20.inFirstPerson then
				self_20:LeaveFirstPerson()
			end
		end
	end

	local v_17 = value_8 - self_20.currentSubjectDistance
	ZoomController.SetZoomParameters(self_20.currentSubjectDistance, (math.sign(v_17)))
	return self_20.currentSubjectDistance
end
capturedVar_u_1.SetCameraToSubjectDistance = SetCameraToSubjectDistance

local function SetCameraType(self_21, param_3) --[[ Line: 629 ]]
	self_21.cameraType = param_3
end
capturedVar_u_1.SetCameraType = SetCameraType

local function GetCameraType(self_22) --[[ Line: 634 ]]
	return self_22.cameraType
end
capturedVar_u_1.GetCameraType = GetCameraType

local function SetCameraMovementMode(self_23, param_4) --[[ Line: 639 ]]
	self_23.cameraMovementMode = param_4
end
capturedVar_u_1.SetCameraMovementMode = SetCameraMovementMode

local function GetCameraMovementMode(self_24) --[[ Line: 643 ]]
	return self_24.cameraMovementMode
end
capturedVar_u_1.GetCameraMovementMode = GetCameraMovementMode

local function SetIsMouseLocked(self_25, param_5: boolean) --[[ Line: 647 ]]
	self_25.inMouseLockedMode = param_5
end
capturedVar_u_1.SetIsMouseLocked = SetIsMouseLocked

local function GetIsMouseLocked(self_26) --[[ Line: 651 ]]
	return self_26.inMouseLockedMode
end
capturedVar_u_1.GetIsMouseLocked = GetIsMouseLocked

local function SetMouseLockOffset(self_27, param_6) --[[ Line: 655 ]]
	self_27.mouseLockOffset = param_6
end
capturedVar_u_1.SetMouseLockOffset = SetMouseLockOffset

local function GetMouseLockOffset(self_28) --[[ Line: 659 ]]
	return self_28.mouseLockOffset
end
capturedVar_u_1.GetMouseLockOffset = GetMouseLockOffset

local function InFirstPerson(self_29) --[[ Line: 663 ]]
	return self_29.inFirstPerson
end
capturedVar_u_1.InFirstPerson = InFirstPerson

local function EnterFirstPerson(self_30) --[[ Line: 667 ]]
	self_30.inFirstPerson = true
	self_30:UpdateMouseBehavior()
end
capturedVar_u_1.EnterFirstPerson = EnterFirstPerson

local function LeaveFirstPerson(self_31) --[[ Line: 672 ]]
	self_31.inFirstPerson = false
	self_31:UpdateMouseBehavior()
end
capturedVar_u_1.LeaveFirstPerson = LeaveFirstPerson

local function GetCameraToSubjectDistance(self_32) --[[ Line: 678 ]]
	return self_32.currentSubjectDistance
end
capturedVar_u_1.GetCameraToSubjectDistance = GetCameraToSubjectDistance

local function GetMeasuredDistanceToFocus(self_33) --[[ Line: 685 ]]
	local camera_2 = game.Workspace.CurrentCamera

	if camera_2 then
		return (camera_2.CoordinateFrame.Position - camera_2.Focus.Position).magnitude
	else
		return nil
	end
end
capturedVar_u_1.GetMeasuredDistanceToFocus = GetMeasuredDistanceToFocus

local function GetCameraLookVector(self_34) --[[ Line: 693 ]]
	return game.Workspace.CurrentCamera and game.Workspace.CurrentCamera.CFrame.LookVector or Vector3.new(0, 0, 1)
end
capturedVar_u_1.GetCameraLookVector = GetCameraLookVector

local function CalculateNewLookCFrameFromArg(self_35, param_7: vector?, X: userdata) --[[ Line: 697 ]]
	local Y = param_7 or self_35:GetCameraLookVector()
	local value_9 = math.asin(Y.Y)
	local v_18 = value_9 + -1.3962634015954636
	local v_19 = value_9 + 1.3962634015954636
	value_9 = math.clamp(X.Y, v_18, v_19)
	local vector2 = Vector2.new(X.X, value_9)
	local cFrame_2 = CFrame.new(Vector3.new(0, 0, 0), Y)
	return CFrame.Angles(0, -vector2.X, 0) * cFrame_2 * CFrame.Angles(-vector2.Y, 0, 0)
end
capturedVar_u_1.CalculateNewLookCFrameFromArg = CalculateNewLookCFrameFromArg

local function CalculateNewLookVectorFromArg(self_36, param_8: vector?, param_9: userdata) --[[ Line: 709 ]]
	return self_36:CalculateNewLookCFrameFromArg(param_8, param_9).LookVector
end
capturedVar_u_1.CalculateNewLookVectorFromArg = CalculateNewLookVectorFromArg

local function CalculateNewLookVectorVRFromArg(self_37, X_2: userdata) --[[ Line: 714 ]]
	local unit = ((self_37:GetSubjectPosition() - game.Workspace.CurrentCamera.CFrame.Position) * Vector3.new(1, 0, 1)).unit
	local vector2_2 = Vector2.new(X_2.X, 0)
	local cFrame_3 = CFrame.new(Vector3.new(0, 0, 0), unit)
	return ((CFrame.Angles(0, -vector2_2.X, 0) * cFrame_3 * CFrame.Angles(-vector2_2.Y, 0, 0)).LookVector * Vector3.new(1, 0, 1)).unit
end
capturedVar_u_1.CalculateNewLookVectorVRFromArg = CalculateNewLookVectorVRFromArg

local function GetHumanoid(self_38) --[[ Line: 728 ]]
	--[[
	Upvalues:
		[1] = localPlayer
	--]]
	local v_20 = localPlayer

	if v_20 then
		v_20 = localPlayer.Character
	end

	if not v_20 then
		return nil
	end

	local humanoid = self_38.humanoidCache[localPlayer]

	if humanoid and humanoid.Parent == v_20 then
		return humanoid
	end

	self_38.humanoidCache[localPlayer] = nil
	humanoid = v_20:FindFirstChildOfClass("Humanoid")

	if humanoid then
		self_38.humanoidCache[localPlayer] = humanoid
	end

	return humanoid
end
capturedVar_u_1.GetHumanoid = GetHumanoid

local function OnNewCameraSubject(self_39) --[[ Line: 746 ]]
	if self_39.subjectStateChangedConn then
		self_39.subjectStateChangedConn:Disconnect()
		self_39.subjectStateChangedConn = nil
	end
end
capturedVar_u_1.OnNewCameraSubject = OnNewCameraSubject

local function IsInFirstPerson(self_40) --[[ Line: 753 ]]
	return self_40.inFirstPerson
end
capturedVar_u_1.IsInFirstPerson = IsInFirstPerson

local function Update(self_41, param_10) --[[ Line: 757 ]]
	error("BaseCamera:Update() This is a virtual function that should never be getting called.", 2)
end
capturedVar_u_1.Update = Update

local function GetCameraHeight(self_42) --[[ Line: 761 ]]
	--[[
	Upvalues:
		[1] = VRService
	--]]
	return (not VRService.VREnabled or self_42.inFirstPerson) and 0 or 0.25881904510252074 * self_42.currentSubjectDistance
end
capturedVar_u_1.GetCameraHeight = GetCameraHeight

return capturedVar_u_1
