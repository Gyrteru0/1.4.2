-- [[ game.StarterPlayer.PlayerModule.ControlModule.TouchJump ]]
-- Decompiled with x2125.xyz
local CommonUtils = require(script.Parent.Parent:WaitForChild("CommonUtils"))
local new_2 = CommonUtils.get("ConnectionUtil")
local getChild = CommonUtils.get("CharacterUtil")
local getUserFlag = CommonUtils.get("FlagUtil")
local flag = getUserFlag.getUserFlag("UserPlayerScriptsCCLIntegrationD") or getUserFlag.getUserFlag("UserPlayerScriptsCCLIntegrationDGA")
local flag_2 = getUserFlag.getUserFlag("UserPlayerScriptsRefactor1")
local flag_3 = getUserFlag.getUserFlag("UserPlayerScriptsFixTouchJumpVisibility")
game:GetService("Players")
local AvatarAbilitiesInterface = require(script.Parent:WaitForChild("AvatarAbilitiesInterface"))
local entry = { "rbxasset://textures/ui/Input/JumpButtonRegular.png", "rbxasset://textures/ui/Input/JumpButtonPressed.png" }
local ActionController = require(script.Parent:WaitForChild("ActionController"))
local capturedVar_u_1 = setmetatable({}, ActionController)
capturedVar_u_1.__index = capturedVar_u_1

local function new(self) --[[ Line: 66 ]]
	--[[
	Upvalues:
		[1] = ActionController
		[2] = capturedVar_u_1
		[3] = flag_3
		[4] = new_2
	--]]
	local actionController = ActionController.new()
	local _active = setmetatable(actionController, capturedVar_u_1)
	_active.data = self
	_active._actionsReloadedConn = self.eventBus:subscribe("ACTIONS_RELOADED"):Connect(function() --[[ Line: 70 ]]
		--[[
		Upvalues:
			[1] = _active
			[2] = flag_3
		--]]
		_active:Create()

		if flag_3 and _active._active then
			_active._active = false
			_active:EnableButton(true)
		end
	end)
	_active.parentUIFrame = nil
	_active.jumpButton = nil
	_active.externallyEnabled = false
	_active._active = false
	_active._connectionUtil = new_2.new()
	return _active
end
capturedVar_u_1.new = new

local function _reset(self_2) --[[ Line: 88 ]]
	--[[
	Upvalues:
		[1] = flag
		[2] = AvatarAbilitiesInterface
		[3] = entry
	--]]
	if self_2.jumpButton then
		if not flag and AvatarAbilitiesInterface.isEnabled() then
			self_2.jumpButton.Image = entry[1]
			return
		end

		self_2.jumpButton.ImageRectOffset = Vector2.new(1, 146)
	end
end
capturedVar_u_1._reset = _reset

local function EnableButton(self_3, flag_4) --[[ Line: 101 ]]
	if flag_4 ~= self_3._active then
		if flag_4 then
			if not self_3.jumpButton then
				self_3:Create()
			end

			self_3.jumpButton.Visible = true
		elseif self_3.jumpButton then
			self_3.jumpButton.Visible = false
		end

		self_3:_reset()
		self_3._active = flag_4
	end
end
capturedVar_u_1.EnableButton = EnableButton

local function UpdateEnabled(self_4) --[[ Line: 120 ]]
	--[[
	Upvalues:
		[1] = getChild
	--]]
	local UseJumpPower = getChild.getChild("Humanoid", "Humanoid")

	if UseJumpPower and self_4.externallyEnabled and (UseJumpPower.UseJumpPower and UseJumpPower.JumpPower > 0 or not UseJumpPower.UseJumpPower and UseJumpPower.JumpHeight > 0) and UseJumpPower:GetStateEnabled(Enum.HumanoidStateType.Jumping) then
		self_4:EnableButton(true)
	else
		self_4:EnableButton(false)
	end
end
capturedVar_u_1.UpdateEnabled = UpdateEnabled

local function _setupConfigurations(self_5) --[[ Line: 134 ]]
	--[[
	Upvalues:
		[1] = getChild
	--]]
	local function update() --[[ Line: 135 ]]
		--[[
		Upvalues:
			[1] = self_5
		--]]
		self_5:UpdateEnabled()
	end

	local v_2 = getChild.onChild("Humanoid", "Humanoid", function(StateEnabledChanged) --[[ Line: 140 ]]
		--[[
		Upvalues:
			[1] = self_5
			[2] = update
		--]]
		self_5:UpdateEnabled()
		self_5:_reset()
		self_5._connectionUtil:trackConnection("HUMANOID_JUMP_POWER", StateEnabledChanged:GetPropertyChangedSignal("JumpPower"):Connect(update))
		self_5._connectionUtil:trackConnection("HUMANOID_JUMP_HEIGHT", StateEnabledChanged:GetPropertyChangedSignal("JumpHeight"):Connect(update))
		self_5._connectionUtil:trackConnection("HUMANOID_STATE_ENABLED_CHANGED", StateEnabledChanged.StateEnabledChanged:Connect(function(state, isEnabled) --[[ Line: 153 ]]
			--[[
			Upvalues:
				[1] = self_5
			--]]
			if state == Enum.HumanoidStateType.Jumping and isEnabled ~= self_5._active then
				self_5:UpdateEnabled()
			end
		end))
	end)
	self_5._connectionUtil:trackConnection("HUMANOID", v_2)
end
capturedVar_u_1._setupConfigurations = _setupConfigurations

local function Enable(self_6, flag_5, flag_6) --[[ Line: 165 ]]
	--[[
	Upvalues:
		[1] = ActionController
	--]]
	if flag_6 then
		self_6.parentUIFrame = flag_6
	end

	if self_6.externallyEnabled == flag_5 then
		return
	else
		self_6.externallyEnabled = flag_5
		ActionController.Enable(self_6, flag_5)
		self_6:UpdateEnabled()

		if flag_5 then
			self_6:_setupConfigurations()
		else
			self_6._connectionUtil:disconnectAll()
		end
	end
end
capturedVar_u_1.Enable = Enable

local function Destroy(self_7) --[[ Line: 185 ]]
	if self_7._actionsReloadedConn then
		self_7._actionsReloadedConn:Disconnect()
		self_7._actionsReloadedConn = nil
	end

	if self_7.jumpButton then
		self_7.jumpButton:Destroy()
		self_7.jumpButton = nil
	end

	if self_7.absoluteSizeChangedConn then
		self_7.absoluteSizeChangedConn:Disconnect()
		self_7.absoluteSizeChangedConn = nil
	end

	if self_7.avatarAbilitiesEnabledChangedConn then
		self_7.avatarAbilitiesEnabledChangedConn:Disconnect()
		self_7.avatarAbilitiesEnabledChangedConn = nil
	end

	self_7._connectionUtil:disconnectAll()
	self_7.externallyEnabled = false
	self_7._active = false
	self_7.parentUIFrame = nil
end
capturedVar_u_1.Destroy = Destroy

local function Create(self_8) --[[ Line: 208 ]]
	--[[
	Upvalues:
		[1] = flag
		[2] = flag_2
		[3] = AvatarAbilitiesInterface
		[4] = entry
	--]]
	if self_8.parentUIFrame then
		if self_8.jumpButton then
			self_8.jumpButton:Destroy()
			self_8.jumpButton = nil
		end

		if self_8.absoluteSizeChangedConn then
			self_8.absoluteSizeChangedConn:Disconnect()
			self_8.absoluteSizeChangedConn = nil
		end

		if not flag and self_8.avatarAbilitiesEnabledChangedConn then
			self_8.avatarAbilitiesEnabledChangedConn:Disconnect()
			self_8.avatarAbilitiesEnabledChangedConn = nil
		end

		self_8.jumpButton = Instance.new("ImageButton")
		self_8.jumpButton.Name = "JumpButton"
		self_8.jumpButton.Visible = false
		self_8.jumpButton.BackgroundTransparency = 1

		if flag_2 then
			self_8.jumpButton.ZIndex = 10
		end

		if flag or not AvatarAbilitiesInterface.isEnabled() then
			self_8.jumpButton.Image = "rbxasset://textures/ui/Input/TouchControlsSheetV2.png"
			self_8.jumpButton.ImageRectOffset = Vector2.new(1, 146)
			self_8.jumpButton.ImageRectSize = Vector2.new(144, 144)
		else
			self_8.jumpButton.Image = entry[1]
		end

		local function ResizeJumpButton() --[[ Line: 246 ]]
			--[[
			Upvalues:
				[1] = self_8
				[2] = flag
				[3] = AvatarAbilitiesInterface
				[4] = entry
			--]]
			local value = math.min(self_8.parentUIFrame.AbsoluteSize.x, self_8.parentUIFrame.AbsoluteSize.y) <= 500

			if flag or not AvatarAbilitiesInterface.isEnabled() then
				local value_2 = value and 70 or 120
				self_8.jumpButton.Image = "rbxasset://textures/ui/Input/TouchControlsSheetV2.png"
				self_8.jumpButton.ImageRectOffset = Vector2.new(1, 146)
				self_8.jumpButton.ImageRectSize = Vector2.new(144, 144)
				self_8.jumpButton.Size = UDim2.new(0, value_2, 0, value_2)
				self_8.jumpButton.Position = value and UDim2.new(1, -(value_2 * 1.5 - 10), 1, -value_2 - 20) or UDim2.new(1, -(value_2 * 1.5 - 10), 1, -value_2 * 1.75)
			else
				local value_3 = value and 72 or 120
				local v_3 = -value_3 - (value and 64 or 100)
				local v_4 = -value_3 - (value and 64 or 112)
				self_8.jumpButton.Image = entry[1]
				self_8.jumpButton.ImageRectOffset = Vector2.new(0, 0)
				self_8.jumpButton.ImageRectSize = Vector2.new(0, 0)
				self_8.jumpButton.Size = UDim2.new(0, value_3, 0, value_3)
				self_8.jumpButton.Position = UDim2.new(1, v_3, 1, v_4)
			end
		end

		ResizeJumpButton()
		self_8.absoluteSizeChangedConn = self_8.parentUIFrame:GetPropertyChangedSignal("AbsoluteSize"):Connect(ResizeJumpButton)

		if not flag then
			self_8.avatarAbilitiesEnabledChangedConn = AvatarAbilitiesInterface.GetEnabledChangedSignal():Connect(ResizeJumpButton)
		end

		self_8.jumpButton.Parent = self_8.parentUIFrame

		if self_8.data.controlModule.actions.JumpAction then
			self_8.data.controlModule.actions.JumpAction:WaitForChild("TouchBinding").UIButton = self_8.jumpButton
			self_8.data.controlModule.actions.JumpAction.Pressed:Connect(function() --[[ Line: 290 ]]
				--[[
				Upvalues:
					[1] = self_8
					[2] = flag
					[3] = AvatarAbilitiesInterface
					[4] = entry
				--]]
				if self_8.jumpButton then
					if flag or not AvatarAbilitiesInterface.isEnabled() then
						self_8.jumpButton.ImageRectOffset = Vector2.new(146, 146)
					else
						self_8.jumpButton.Image = entry[2]
					end
				else
					return
				end
			end)
			self_8.data.controlModule.actions.JumpAction.Released:Connect(function() --[[ Line: 302 ]]
				--[[
				Upvalues:
					[1] = self_8
					[2] = flag
					[3] = AvatarAbilitiesInterface
					[4] = entry
				--]]
				if self_8.jumpButton then
					if flag or not AvatarAbilitiesInterface.isEnabled() then
						self_8.jumpButton.ImageRectOffset = Vector2.new(1, 146)
					else
						self_8.jumpButton.Image = entry[1]
					end
				else
					return
				end
			end)
		end
	else
		return
	end
end
capturedVar_u_1.Create = Create

return capturedVar_u_1
