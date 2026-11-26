-- [[ game.StarterPlayer.PlayerModule.ControlModule.ClassicThumbstick ]]
-- Decompiled with x2125.xyz
local GuiService = game:GetService("GuiService")
local Players = game:GetService("Players")
local getUserFlag = require(script.Parent.Parent:WaitForChild("CommonUtils")).get("FlagUtil")
local flag = getUserFlag.getUserFlag("UserPlayerScriptsCCLIntegrationD") or getUserFlag.getUserFlag("UserPlayerScriptsCCLIntegrationDGA")
local capturedVar_u_1 = getUserFlag.getUserFlag("UserPlayerScriptsClassicThumbstickRenameUI")
local flag_2 = getUserFlag.getUserFlag("UserAbilitiesUserInterfaceC")
local flag_3 = getUserFlag.getUserFlag("UserPlayerScriptsResetDTTouchOnCreate")
local ThumbstickAction = script.Parent.Parent:WaitForChild("InputContexts"):WaitForChild("TransformerContext"):WaitForChild("ThumbstickAction")
local vector2 = Vector2.new(-1, -1)
local AvatarAbilitiesInterface = require(script.Parent:WaitForChild("AvatarAbilitiesInterface"))
local capturedVar_u_2

if flag then
	capturedVar_u_2 = AvatarAbilitiesInterface.get(Players.LocalPlayer)
else
	capturedVar_u_2 = nil
end

local ActionController = require(script.Parent:WaitForChild("ActionController"))
local capturedVar_u_3 = setmetatable({}, ActionController)
capturedVar_u_3.__index = capturedVar_u_3

local function new(self) --[[ Line: 34 ]]
	--[[
	Upvalues:
		[1] = ActionController
		[2] = capturedVar_u_3
	--]]
	local actionController = ActionController.new()
	local v_4 = setmetatable(actionController, capturedVar_u_3)
	v_4.data = self
	v_4.enabled = false
	v_4.isTouchActive = false
	v_4.isFollowStick = false
	v_4.thumbstickFrame = nil
	v_4.screenPos = nil
	v_4.stickImage = nil
	v_4.thumbstickSize = nil
	return v_4
end
capturedVar_u_3.new = new

local function setupThumbstickInput(thumbstickButton) --[[ Line: 51 ]]
	--[[
	Upvalues:
		[1] = ThumbstickAction
	--]]
	for index, Name in ThumbstickAction:GetChildren() do
		if Name.Name ~= "DynamicTouchBinding" and Name.Name ~= "ClassicTouchBinding" then
			continue
		end

		Name:Destroy()
	end

	local ClassicTouchBinding = Instance.new("InputBinding")
	ClassicTouchBinding.Name = "ClassicTouchBinding"
	ClassicTouchBinding.KeyCode = Enum.KeyCode.TouchPosition
	ClassicTouchBinding.UIModifier = thumbstickButton.thumbstickButton
	ClassicTouchBinding.Parent = ThumbstickAction
end

local function enableThumbstickInput(thumbstickStateChangedConn, flag_4: boolean) --[[ Line: 64 ]]
	--[[
	Upvalues:
		[1] = setupThumbstickInput
		[2] = ThumbstickAction
	--]]
	if flag_4 then
		setupThumbstickInput(thumbstickStateChangedConn)
		thumbstickStateChangedConn.thumbstickStateChangedConn = ThumbstickAction.StateChanged:Connect(thumbstickStateChangedConn.onStateChanged)
		ThumbstickAction.Enabled = true
	else
		ThumbstickAction.Enabled = false

		if thumbstickStateChangedConn.thumbstickStateChangedConn then
			thumbstickStateChangedConn.thumbstickStateChangedConn:Disconnect()
			thumbstickStateChangedConn.thumbstickStateChangedConn = nil
		end
	end
end

local function Enable(self_2, flag_5: boolean?, param) --[[ Line: 78 ]]
	--[[
	Upvalues:
		[1] = ActionController
		[2] = flag_3
		[3] = setupThumbstickInput
		[4] = ThumbstickAction
	--]]
	if flag_5 == nil then
		return false
	end

	local flag_6 = flag_5 and true or false

	if self_2.enabled == flag_6 then
		return true
	end

	ActionController.Enable(self_2, flag_6)
	self_2.isJumping = false

	if flag_6 then
		if not self_2.thumbstickFrame then
			self_2:Create(param)
		end

		if flag_3 then
			setupThumbstickInput(self_2)
		end

		self_2.thumbstickStateChangedConn = ThumbstickAction.StateChanged:Connect(self_2.onStateChanged)
		ThumbstickAction.Enabled = true
		self_2.thumbstickFrame.Visible = true
	else
		if flag_3 then
			ThumbstickAction.Enabled = false

			if self_2.thumbstickStateChangedConn then
				self_2.thumbstickStateChangedConn:Disconnect()
				self_2.thumbstickStateChangedConn = nil
			end
		else
			ThumbstickAction.Enabled = false

			if self_2.thumbstickStateChangedConn then
				self_2.thumbstickStateChangedConn:Disconnect()
				self_2.thumbstickStateChangedConn = nil
			end
		end

		self_2.thumbstickFrame.Visible = false
		self_2:OnInputEnded()
	end

	self_2.enabled = flag_6
end
capturedVar_u_3.Enable = Enable

local function OnInputEnded(self_3) --[[ Line: 119 ]]
	self_3.isTouchActive = false
	self_3.thumbstickFrame.Position = self_3.screenPos
	self_3.stickImage.Position = UDim2.new(0, self_3.thumbstickFrame.Size.X.Offset / 2 - self_3.thumbstickSize / 4, 0, self_3.thumbstickFrame.Size.Y.Offset / 2 - self_3.thumbstickSize / 4)
	local ClassicThumbstickScriptableBinding = self_3.data.controlModule.actions.MoveAction:FindFirstChild("ClassicThumbstickScriptableBinding")

	if ClassicThumbstickScriptableBinding then
		ClassicThumbstickScriptableBinding:Fire(Vector2.zero)
	end

	self_3.isJumping = false
	self_3.thumbstickFrame.Position = self_3.screenPos
end
capturedVar_u_3.OnInputEnded = OnInputEnded

local function Create(self_4, AbsolutePosition) --[[ Line: 137 ]]
	--[[
	Upvalues:
		[1] = ThumbstickAction
		[2] = capturedVar_u_1
		[3] = flag
		[4] = capturedVar_u_2
		[5] = AvatarAbilitiesInterface
		[6] = flag_3
		[7] = flag_2
		[8] = vector2
		[9] = GuiService
	--]]
	if self_4.thumbstickFrame then
		ThumbstickAction.Enabled = false

		if self_4.thumbstickStateChangedConn then
			self_4.thumbstickStateChangedConn:Disconnect()
			self_4.thumbstickStateChangedConn = nil
		end

		self_4.thumbstickFrame:Destroy()
		self_4.thumbstickFrame = nil

		if self_4.absoluteSizeChangedConn then
			self_4.absoluteSizeChangedConn:Disconnect()
			self_4.absoluteSizeChangedConn = nil
		end

		if self_4.avatarAbilitiesEnabledChangedConn then
			self_4.avatarAbilitiesEnabledChangedConn:Disconnect()
			self_4.avatarAbilitiesEnabledChangedConn = nil
		end
	end

	self_4.thumbstickFrame = Instance.new("Frame")
	self_4.thumbstickFrame.Name = capturedVar_u_1 and "ClassicThumbstickFrame" or "ThumbstickFrame"
	self_4.thumbstickFrame.Active = true
	self_4.thumbstickFrame.Visible = false
	self_4.thumbstickFrame.BackgroundTransparency = 1
	local OuterImage = Instance.new("ImageLabel")
	OuterImage.Name = "OuterImage"
	OuterImage.Image = "rbxasset://textures/ui/TouchControlsSheet.png"
	OuterImage.ImageRectOffset = Vector2.new()
	OuterImage.ImageRectSize = Vector2.new(220, 220)
	OuterImage.BackgroundTransparency = 1
	OuterImage.Position = UDim2.new(0, 0, 0, 0)
	self_4.stickImage = Instance.new("ImageLabel")
	self_4.stickImage.Name = "StickImage"
	self_4.stickImage.Image = "rbxasset://textures/ui/TouchControlsSheet.png"
	self_4.stickImage.ImageRectOffset = Vector2.new(220, 0)
	self_4.stickImage.ImageRectSize = Vector2.new(111, 111)
	self_4.stickImage.BackgroundTransparency = 1
	self_4.stickImage.ZIndex = 2

	local function ResizeThumbstick() --[[ Line: 180 ]]
		--[[
		Upvalues:
			[1] = AbsolutePosition
			[2] = flag
			[3] = capturedVar_u_2
			[4] = AvatarAbilitiesInterface
			[5] = self_4
			[6] = OuterImage
		--]]
		local Y = AbsolutePosition.AbsoluteSize.Y
		local value = math.min(AbsolutePosition.AbsoluteSize.X, Y) <= 500

		if flag then
			Y = capturedVar_u_2:isEnabled()
		else
			Y = AvatarAbilitiesInterface.isEnabled()
		end

		if Y then
			self_4.thumbstickSize = value and 72 or 120
			self_4.screenPos = UDim2.new(0, value and 64 or 100, 1, -self_4.thumbstickSize - (value and 64 or 112))
		else
			self_4.thumbstickSize = value and 70 or 120
			self_4.screenPos = value and UDim2.new(0, self_4.thumbstickSize / 2 - 10, 1, -self_4.thumbstickSize - 20) or UDim2.new(0, self_4.thumbstickSize / 2, 1, -self_4.thumbstickSize * 1.75)
		end

		self_4.thumbstickFrame.Size = UDim2.new(0, self_4.thumbstickSize, 0, self_4.thumbstickSize)
		self_4.thumbstickFrame.Position = self_4.screenPos
		OuterImage.Size = UDim2.new(0, self_4.thumbstickSize, 0, self_4.thumbstickSize)
		self_4.stickImage.Size = UDim2.new(0, self_4.thumbstickSize / 2, 0, self_4.thumbstickSize / 2)
		self_4.stickImage.Position = UDim2.new(0, self_4.thumbstickSize / 2 - self_4.thumbstickSize / 4, 0, self_4.thumbstickSize / 2 - self_4.thumbstickSize / 4)
	end

	ResizeThumbstick()
	self_4.absoluteSizeChangedConn = AbsolutePosition:GetPropertyChangedSignal("AbsoluteSize"):Connect(ResizeThumbstick)

	if flag then
		self_4.avatarAbilitiesEnabledChangedConn = capturedVar_u_2:GetEnabledChangedSignal():Connect(ResizeThumbstick)
	else
		self_4.avatarAbilitiesEnabledChangedConn = AvatarAbilitiesInterface.GetEnabledChangedSignal():Connect(ResizeThumbstick)
	end

	OuterImage.Parent = self_4.thumbstickFrame
	self_4.stickImage.Parent = self_4.thumbstickFrame
	self_4.thumbstickButton = Instance.new("ImageButton")
	self_4.thumbstickButton.Name = "ClassicThumbstickUIModifier"
	self_4.thumbstickButton.BackgroundTransparency = 1
	self_4.thumbstickButton.ImageTransparency = 1
	self_4.thumbstickButton.AutoButtonColor = false
	self_4.thumbstickButton.Size = UDim2.new(1, 0, 1, 0)
	self_4.thumbstickButton.ZIndex = self_4.thumbstickFrame.ZIndex
	self_4.thumbstickButton.Visible = true
	self_4.thumbstickButton.Active = false
	self_4.thumbstickButton.Parent = self_4.thumbstickFrame

	if not flag_3 then
		local ClassicTouchBinding_2 = Instance.new("InputBinding")
		ClassicTouchBinding_2.Name = "ClassicTouchBinding"
		ClassicTouchBinding_2.KeyCode = Enum.KeyCode.TouchPosition
		ClassicTouchBinding_2.UIModifier = self_4.thumbstickButton
		ClassicTouchBinding_2.Parent = ThumbstickAction
	end

	local vector2_2 = nil

	local function DoMove(value_2: userdata) --[[ Line: 246 ]]
		--[[
		Upvalues:
			[1] = self_4
		--]]
		local magnitude = value_2 / (self_4.thumbstickSize / 2)
		local magnitude_2 = magnitude.magnitude

		if magnitude_2 < 0.05 then
			local v_9 = Vector2.new()
		else
			local v_8 = magnitude.unit
			magnitude = (magnitude_2 - 0.05) / 0.95
			local v_9 = v_8 * math.min(1, magnitude)
		end

		local v_8 = Vector2.new(v_9.X, -v_9.Y)
		local v_9 = self_4.data.controlModule.actions.MoveAction:FindFirstChild("ClassicThumbstickScriptableBinding")

		if v_9 then
			v_9:Fire(v_8)
		end
	end

	local function MoveStick(X: vector) --[[ Line: 266 ]]
		--[[
		Upvalues:
			[1] = vector2_2
			[2] = self_4
			[3] = flag_2
			[4] = AbsolutePosition
		--]]
		local vector2_3 = Vector2.new(X.X - vector2_2.X, X.Y - vector2_2.Y)
		local magnitude_3 = vector2_3.magnitude
		local value_3 = self_4.thumbstickFrame.AbsoluteSize.X / 2
		local X_2

		if self_4.isFollowStick and value_3 < magnitude_3 then
			X_2 = vector2_3.unit * value_3

			if flag_2 then
				local AbsolutePosition_2 = AbsolutePosition.AbsolutePosition
				self_4.thumbstickFrame.Position = UDim2.new(0, X.X - AbsolutePosition_2.X - self_4.thumbstickFrame.AbsoluteSize.X / 2 - X_2.X, 0, X.Y - AbsolutePosition_2.Y - self_4.thumbstickFrame.AbsoluteSize.Y / 2 - X_2.Y)
			else
				self_4.thumbstickFrame.Position = UDim2.new(0, X.X - self_4.thumbstickFrame.AbsoluteSize.X / 2 - X_2.X, 0, X.Y - self_4.thumbstickFrame.AbsoluteSize.Y / 2 - X_2.Y)
			end
		else
			X_2 = math.min(magnitude_3, value_3)
			local v_10 = vector2_3.unit * X_2
		end

		self_4.stickImage.Position = UDim2.new(0, vector2_3.X + self_4.stickImage.AbsoluteSize.X / 2, 0, vector2_3.Y + self_4.stickImage.AbsoluteSize.Y / 2)
	end

	local function onStateChanged(self_5: userdata) --[[ Line: 300 ]]
		--[[
		Upvalues:
			[1] = vector2
			[2] = GuiService
			[3] = self_4
			[4] = flag_2
			[5] = AbsolutePosition
			[6] = vector2_2
			[7] = DoMove
			[8] = MoveStick
		--]]
		if self_5 == vector2 then
			if self_4.isTouchActive then
				self_4:OnInputEnded()
			end

			return
		else
			local Min = GuiService:GetInsetArea(Enum.ScreenInsets.None).Min
			local v_11 = self_5.X + Min.X
			local v_12 = self_5.Y + Min.Y
			local vector3 = Vector3.new(v_11, v_12, 0)

			if self_4.isTouchActive then
				vector2_2 = Vector2.new(self_4.thumbstickFrame.AbsolutePosition.X + self_4.thumbstickFrame.AbsoluteSize.X / 2, self_4.thumbstickFrame.AbsolutePosition.Y + self_4.thumbstickFrame.AbsoluteSize.Y / 2)
				DoMove((Vector2.new(vector3.X - vector2_2.X, vector3.Y - vector2_2.Y)))
				MoveStick(vector3)
			else
				self_4.isTouchActive = true

				if flag_2 then
					local AbsolutePosition_3 = AbsolutePosition.AbsolutePosition
					self_4.thumbstickFrame.Position = UDim2.new(0, vector3.X - AbsolutePosition_3.X - self_4.thumbstickFrame.Size.X.Offset / 2, 0, vector3.Y - AbsolutePosition_3.Y - self_4.thumbstickFrame.Size.Y.Offset / 2)
				else
					self_4.thumbstickFrame.Position = UDim2.new(0, vector3.X - self_4.thumbstickFrame.Size.X.Offset / 2, 0, vector3.Y - self_4.thumbstickFrame.Size.Y.Offset / 2)
				end

				vector2_2 = Vector2.new(self_4.thumbstickFrame.AbsolutePosition.X + self_4.thumbstickFrame.AbsoluteSize.X / 2, self_4.thumbstickFrame.AbsolutePosition.Y + self_4.thumbstickFrame.AbsoluteSize.Y / 2)
			end
		end
	end
	self_4.onStateChanged = onStateChanged

	GuiService.MenuOpened:Connect(function() --[[ Line: 343 ]]
		--[[
		Upvalues:
			[1] = self_4
		--]]
		if self_4.isTouchActive then
			self_4:OnInputEnded()
		end
	end)
	self_4.thumbstickFrame.Parent = AbsolutePosition
end
capturedVar_u_3.Create = Create

return capturedVar_u_3
