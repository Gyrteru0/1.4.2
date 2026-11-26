-- [[ game.StarterPlayer.PlayerModule.CameraModule.MouseLockController ]]
-- Decompiled with x2125.xyz
local getUserFlag = require(script.Parent.Parent:WaitForChild("CommonUtils")).get("FlagUtil")
local MouseLockSwitchAction = script.Parent.Parent:WaitForChild("InputContexts"):WaitForChild("CameraContext"):WaitForChild("MouseLockSwitchAction")
local Players = game:GetService("Players")
local UserInputService = game:GetService("UserInputService")
local GameSettings = UserSettings().GameSettings
local CameraUtils = require(script.Parent:WaitForChild("CameraUtils"))
local flag = getUserFlag.getUserFlag("UserFixStuckShiftLock")
local capturedVar_u_1 = {}
capturedVar_u_1.__index = capturedVar_u_1

local function new() --[[ Line: 36 ]]
	--[[
	Upvalues:
		[1] = capturedVar_u_1
		[2] = GameSettings
		[3] = Players
		[4] = UserInputService
		[5] = MouseLockSwitchAction
	--]]
	local capturedVar_u_2 = setmetatable({}, capturedVar_u_1)
	capturedVar_u_2.isMouseLocked = false
	capturedVar_u_2.savedMouseCursor = nil
	capturedVar_u_2.enabled = false
	capturedVar_u_2.mouseLockToggledEvent = Instance.new("BindableEvent")
	GameSettings.Changed:Connect(function(property) --[[ Line: 46 ]]
		--[[
		Upvalues:
			[1] = capturedVar_u_2
		--]]
		if property == "ControlMode" or property == "ComputerMovementMode" then
			capturedVar_u_2:UpdateMouseLockAvailability()
		end
	end)
	Players.LocalPlayer:GetPropertyChangedSignal("DevEnableMouseLock"):Connect(function() --[[ Line: 53 ]]
		--[[
		Upvalues:
			[1] = capturedVar_u_2
		--]]
		capturedVar_u_2:UpdateMouseLockAvailability()
	end)
	Players.LocalPlayer:GetPropertyChangedSignal("DevComputerMovementMode"):Connect(function() --[[ Line: 58 ]]
		--[[
		Upvalues:
			[1] = capturedVar_u_2
		--]]
		capturedVar_u_2:UpdateMouseLockAvailability()
	end)
	UserInputService:GetPropertyChangedSignal("PreferredInput"):Connect(function() --[[ Line: 62 ]]
		--[[
		Upvalues:
			[1] = capturedVar_u_2
		--]]
		capturedVar_u_2:UpdateMouseLockAvailability()
	end)
	capturedVar_u_2:UpdateMouseLockAvailability()
	MouseLockSwitchAction.Pressed:Connect(function() --[[ Line: 68 ]]
		--[[
		Upvalues:
			[1] = capturedVar_u_2
		--]]
		capturedVar_u_2:OnMouseLockToggled()
	end)
	return capturedVar_u_2
end
capturedVar_u_1.new = new

local function GetIsMouseLocked(self) --[[ Line: 75 ]]
	return self.isMouseLocked
end
capturedVar_u_1.GetIsMouseLocked = GetIsMouseLocked

local function GetBindableToggleEvent(self_2) --[[ Line: 79 ]]
	return self_2.mouseLockToggledEvent.Event
end
capturedVar_u_1.GetBindableToggleEvent = GetBindableToggleEvent

local function GetMouseLockOffset(self_3) --[[ Line: 83 ]]
	return Vector3.new(1.75, 0, 0)
end
capturedVar_u_1.GetMouseLockOffset = GetMouseLockOffset

local function UpdateMouseLockAvailability(self_4) --[[ Line: 87 ]]
	--[[
	Upvalues:
		[1] = Players
		[2] = GameSettings
		[3] = UserInputService
	--]]
	local v_3 = Players.LocalPlayer.DevComputerMovementMode == Enum.DevComputerMovementMode.Scriptable
	local v_4 = GameSettings.ControlMode == Enum.ControlMode.MouseLockSwitch
	local v_5 = GameSettings.ComputerMovementMode == Enum.ComputerMovementMode.ClickToMove
	local flag_2 = UserInputService.PreferredInput == Enum.PreferredInput.KeyboardAndMouse and (Players.LocalPlayer.DevEnableMouseLock and (v_4 and not v_5))

	if flag_2 then
		flag_2 = not v_3
	end

	if flag_2 ~= self_4.enabled then
		self_4:EnableMouseLock(flag_2)
	end
end
capturedVar_u_1.UpdateMouseLockAvailability = UpdateMouseLockAvailability

local function OnMouseLockToggled(self_5) --[[ Line: 107 ]]
	--[[
	Upvalues:
		[1] = CameraUtils
	--]]
	self_5.isMouseLocked = not self_5.isMouseLocked

	if self_5.isMouseLocked then
		local v_6 = script:FindFirstChild("CursorImage")

		if v_6 and (v_6:IsA("StringValue") and v_6.Value) then
			CameraUtils.setMouseIconOverride(v_6.Value)
		else
			if v_6 then
				v_6:Destroy()
			end

			v_6 = Instance.new("StringValue")
			assert(v_6, "")
			v_6.Name = "CursorImage"
			v_6.Value = "rbxasset://textures/MouseLockedCursor.png"
			v_6.Parent = script
			CameraUtils.setMouseIconOverride("rbxasset://textures/MouseLockedCursor.png")
		end
	else
		CameraUtils.restoreMouseIcon()
	end

	self_5.mouseLockToggledEvent:Fire()
end
capturedVar_u_1.OnMouseLockToggled = OnMouseLockToggled

local function IsMouseLocked(self_6) --[[ Line: 132 ]]
	local v_7 = self_6.enabled

	if v_7 then
		v_7 = self_6.isMouseLocked
	end

	return v_7
end
capturedVar_u_1.IsMouseLocked = IsMouseLocked

local function EnableMouseLock(self_7, flag_3: boolean) --[[ Line: 136 ]]
	--[[
	Upvalues:
		[1] = MouseLockSwitchAction
		[2] = CameraUtils
		[3] = flag
	--]]
	if flag_3 == self_7.enabled then
		return
	else
		self_7.enabled = flag_3

		if self_7.enabled then
			MouseLockSwitchAction.Enabled = true
		else
			CameraUtils.restoreMouseIcon()
			MouseLockSwitchAction.Enabled = false

			if flag then
				if self_7.isMouseLocked then
					self_7.isMouseLocked = false
					self_7.mouseLockToggledEvent:Fire()
					return
				end
			else
				if self_7.isMouseLocked then
					self_7.mouseLockToggledEvent:Fire()
				end

				self_7.isMouseLocked = false
			end
		end
	end
end
capturedVar_u_1.EnableMouseLock = EnableMouseLock

return capturedVar_u_1
