-- [[ game.StarterPlayer.PlayerModule.ControlModule.DynamicThumbstick ]]
-- Decompiled with x2125.xyz
local entry = {
	0.10999999999999999,
	0.30000000000000004,
	0.4,
	0.5,
	0.6,
	0.7,
	0.75
}
local entryTable = {
	0.55,
	0.65,
	0.7,
	0.75,
	0.8,
	0.85,
	0.875
}
local value = #entry
local vector2 = Vector2.new(-1, -1)
local tweenInfo = TweenInfo.new(0.15, Enum.EasingStyle.Quad, Enum.EasingDirection.InOut)
local getUserFlag = require(script.Parent.Parent:WaitForChild("CommonUtils")).get("FlagUtil")
local flag = getUserFlag.getUserFlag("UserPlayerScriptsCCLIntegrationD") or getUserFlag.getUserFlag("UserPlayerScriptsCCLIntegrationDGA")
local capturedVar_u_1 = getUserFlag.getUserFlag("UserAllowAbilityControlsBonus")
local flag_2 = getUserFlag.getUserFlag("UserDoubleJumpButtonFix")
local flag_3 = getUserFlag.getUserFlag("UserPlayerScriptsResetDTTouchOnCreate")
local Players = game:GetService("Players")
local GuiService = game:GetService("GuiService")
local RunService = game:GetService("RunService")
local TweenService = game:GetService("TweenService")
local ThumbstickAction = script.Parent.Parent:WaitForChild("InputContexts"):WaitForChild("TransformerContext"):WaitForChild("ThumbstickAction")
local AvatarAbilitiesInterface = require(script.Parent:WaitForChild("AvatarAbilitiesInterface"))
local capturedVar_u_2

if flag then
	capturedVar_u_2 = AvatarAbilitiesInterface.get(Players.LocalPlayer)
else
	capturedVar_u_2 = nil
end

local localPlayer = Players.LocalPlayer

if not localPlayer then
	Players:GetPropertyChangedSignal("LocalPlayer"):Wait()
	localPlayer = Players.LocalPlayer
end

local ActionController = require(script.Parent:WaitForChild("ActionController"))
local capturedVar_u_3 = setmetatable({}, ActionController)
capturedVar_u_3.__index = capturedVar_u_3

local function new(self) --[[ Line: 70 ]]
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
	v_4.moveTouchFirstChanged = false
	v_4.moveTouchStartPosition = nil
	v_4.startImage = nil
	v_4.endImage = nil
	v_4.endImageStroke = nil
	v_4.endImageCenter = nil
	v_4.middleImages = {}
	v_4.startImageFadeTween = nil
	v_4.endImageFadeTween = nil
	v_4.endImageCenterFadeTween = nil
	v_4.middleImageFadeTweens = {}
	v_4.isFirstTouch = true
	v_4.thumbstickFrame = nil
	v_4.onRenderSteppedConn = nil
	v_4.fadeInAndOutBalance = 0.5
	v_4.fadeInAndOutHalfDuration = 0.3
	v_4.hasFadedBackgroundInPortrait = false
	v_4.hasFadedBackgroundInLandscape = false
	v_4.tweenInAlphaStart = nil
	v_4.tweenOutAlphaStart = nil
	v_4.newStyle = false
	return v_4
end
capturedVar_u_3.new = new

local function GetIsJumping(self_2) --[[ Line: 112 ]]
	self_2.isJumping = false
	return self_2.isJumping
end
capturedVar_u_3.GetIsJumping = GetIsJumping

local function setupThumbstickInput(thumbstickButton) --[[ Line: 118 ]]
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

	local DynamicTouchBinding = Instance.new("InputBinding")
	DynamicTouchBinding.Name = "DynamicTouchBinding"
	DynamicTouchBinding.KeyCode = Enum.KeyCode.TouchPosition
	DynamicTouchBinding.UIModifier = thumbstickButton.thumbstickButton
	DynamicTouchBinding.Parent = ThumbstickAction
end

local function enableThumbstickInput(thumbstickStateChangedConn, flag_4: boolean) --[[ Line: 131 ]]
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

local function Enable(self_3, flag_5: boolean?, param) --[[ Line: 145 ]]
	--[[
	Upvalues:
		[1] = ActionController
		[2] = flag
		[3] = capturedVar_u_2
		[4] = flag_3
		[5] = setupThumbstickInput
		[6] = ThumbstickAction
	--]]
	if flag_5 == nil then
		return false
	end

	local flag_6 = flag_5 and true or false

	if self_3.enabled == flag_6 then
		return true
	end

	ActionController.Enable(self_3, flag_6)

	if flag_6 then
		if not self_3.thumbstickFrame then
			self_3:Create(param)

			if flag and not self_3.avatarAbilitiesEnabledChangedConn then
				self_3.avatarAbilitiesEnabledChangedConn = capturedVar_u_2:GetEnabledChangedSignal():Connect(function() --[[ Line: 162 ]]
					--[[
					Upvalues:
						[1] = self_3
						[2] = param
						[3] = flag_3
						[4] = setupThumbstickInput
						[5] = ThumbstickAction
					--]]
					if self_3.enabled then
						self_3:Create(param)

						if flag_3 then
							local onStateChanged_2 = self_3
							setupThumbstickInput(onStateChanged_2)
							onStateChanged_2.thumbstickStateChangedConn = ThumbstickAction.StateChanged:Connect(onStateChanged_2.onStateChanged)
						else
							self_3.thumbstickStateChangedConn = ThumbstickAction.StateChanged:Connect(self_3.onStateChanged)
						end

						ThumbstickAction.Enabled = true
						self_3.thumbstickFrame.Visible = true
					end
				end)
			end
		end

		if flag_3 then
			setupThumbstickInput(self_3)
		end

		self_3.thumbstickStateChangedConn = ThumbstickAction.StateChanged:Connect(self_3.onStateChanged)
		ThumbstickAction.Enabled = true
	else
		if flag_3 then
			ThumbstickAction.Enabled = false

			if self_3.thumbstickStateChangedConn then
				self_3.thumbstickStateChangedConn:Disconnect()
				self_3.thumbstickStateChangedConn = nil
			end
		else
			ThumbstickAction.Enabled = false

			if self_3.thumbstickStateChangedConn then
				self_3.thumbstickStateChangedConn:Disconnect()
				self_3.thumbstickStateChangedConn = nil
			end
		end

		self_3:OnInputEnded()
	end

	self_3.enabled = flag_6
	self_3.thumbstickFrame.Visible = flag_6
	return nil
end
capturedVar_u_3.Enable = Enable

local function OnInputEnded(self_4) --[[ Line: 204 ]]
	self_4.isTouchActive = false
	local DynamicThumbstickScriptableBinding = self_4.data.controlModule.actions.MoveAction:FindFirstChild("DynamicThumbstickScriptableBinding")

	if DynamicThumbstickScriptableBinding then
		DynamicThumbstickScriptableBinding:Fire(Vector2.zero)
	end

	self_4:FadeThumbstick(false)
end
capturedVar_u_3.OnInputEnded = OnInputEnded

local function FadeThumbstick(self_5, flag_7: boolean?) --[[ Line: 213 ]]
	--[[
	Upvalues:
		[1] = flag
		[2] = TweenService
		[3] = tweenInfo
		[4] = entryTable
		[5] = entry
	--]]
	if flag_7 or not self_5.isTouchActive then
		if self_5.isFirstTouch then
			return
		else
			if self_5.startImageFadeTween then
				self_5.startImageFadeTween:Cancel()
			end

			if self_5.endImageFadeTween then
				self_5.endImageFadeTween:Cancel()
			end

			if flag and self_5.endImageCenterFadeTween then
				self_5.endImageCenterFadeTween:Cancel()
			end

			for index_2 = 1, #self_5.middleImages do
				if not self_5.middleImageFadeTweens[index_2] then
					continue
				end

				self_5.middleImageFadeTweens[index_2]:Cancel()
			end

			if flag_7 then
				if flag and self_5.newStyle then
					self_5.startImageFadeTween = TweenService:Create(self_5.startImage, tweenInfo, {
						["endImageStroke"] = 0.4
					})
					self_5.startImageFadeTween:Play()
					self_5.endImageFadeTween = TweenService:Create(self_5.endImageStroke, tweenInfo, {
						["middleImageFadeTweens"] = 0
					})
					self_5.endImageFadeTween:Play()
					self_5.endImageCenterFadeTween = TweenService:Create(self_5.endImageCenter, tweenInfo, {
						["endImageStroke"] = 0
					})
					self_5.endImageCenterFadeTween:Play()
				else
					self_5.startImageFadeTween = TweenService:Create(self_5.startImage, tweenInfo, {
						["fadeInAndOutHalfDuration"] = 0
					})
					self_5.startImageFadeTween:Play()
					self_5.endImageFadeTween = TweenService:Create(self_5.endImage, tweenInfo, {
						["fadeInAndOutHalfDuration"] = 0.2
					})
					self_5.endImageFadeTween:Play()
				end

				for index_3 = 1, #self_5.middleImages do
					if flag and self_5.newStyle then
						self_5.middleImageFadeTweens[index_3] = TweenService:Create(self_5.middleImages[index_3], tweenInfo, {
							["endImageStroke"] = nil,
							["BackgroundTransparency"] = entryTable[index_3]
						})
					else
						self_5.middleImageFadeTweens[index_3] = TweenService:Create(self_5.middleImages[index_3], tweenInfo, {
							["fadeInAndOutHalfDuration"] = nil,
							["ImageTransparency"] = entry[index_3]
						})
					end

					self_5.middleImageFadeTweens[index_3]:Play()
				end
			else
				if flag and self_5.newStyle then
					self_5.startImageFadeTween = TweenService:Create(self_5.startImage, tweenInfo, {
						["endImageStroke"] = 1
					})
					self_5.startImageFadeTween:Play()
					self_5.endImageFadeTween = TweenService:Create(self_5.endImageStroke, tweenInfo, {
						["middleImageFadeTweens"] = 1
					})
					self_5.endImageFadeTween:Play()
					self_5.endImageCenterFadeTween = TweenService:Create(self_5.endImageCenter, tweenInfo, {
						["endImageStroke"] = 1
					})
					self_5.endImageCenterFadeTween:Play()
				else
					self_5.startImageFadeTween = TweenService:Create(self_5.startImage, tweenInfo, {
						["fadeInAndOutHalfDuration"] = 1
					})
					self_5.startImageFadeTween:Play()
					self_5.endImageFadeTween = TweenService:Create(self_5.endImage, tweenInfo, {
						["fadeInAndOutHalfDuration"] = 1
					})
					self_5.endImageFadeTween:Play()
				end

				for index_4 = 1, #self_5.middleImages do
					if flag and self_5.newStyle then
						self_5.middleImageFadeTweens[index_4] = TweenService:Create(self_5.middleImages[index_4], tweenInfo, {
							["endImageStroke"] = 1
						})
					else
						self_5.middleImageFadeTweens[index_4] = TweenService:Create(self_5.middleImages[index_4], tweenInfo, {
							["fadeInAndOutHalfDuration"] = 1
						})
					end

					self_5.middleImageFadeTweens[index_4]:Play()
				end
			end
		end
	else
		return
	end
end
capturedVar_u_3.FadeThumbstick = FadeThumbstick

local function FadeThumbstickFrame(self_6, value_2: number, param_2: number) --[[ Line: 311 ]]
	self_6.fadeInAndOutHalfDuration = value_2 * 0.5
	self_6.fadeInAndOutBalance = param_2
	self_6.tweenInAlphaStart = tick()
end
capturedVar_u_3.FadeThumbstickFrame = FadeThumbstickFrame

local function DoFadeInBackground(self_7) --[[ Line: 317 ]]
	--[[
	Upvalues:
		[1] = localPlayer
	--]]
	local gui = localPlayer:FindFirstChildOfClass("PlayerGui")

	if gui then
		if gui.CurrentScreenOrientation == Enum.ScreenOrientation.LandscapeLeft or gui.CurrentScreenOrientation == Enum.ScreenOrientation.LandscapeRight then
			local hasFadedBackgroundInLandscape = self_7.hasFadedBackgroundInLandscape
			self_7.hasFadedBackgroundInLandscape = true
		elseif gui.CurrentScreenOrientation == Enum.ScreenOrientation.Portrait then
			local hasFadedBackgroundInPortrait = self_7.hasFadedBackgroundInPortrait
			self_7.hasFadedBackgroundInPortrait = true
		end
	end

	if not false then
		self_7.fadeInAndOutHalfDuration = 0.3
		self_7.fadeInAndOutBalance = 0.5
		self_7.tweenInAlphaStart = tick()
	end
end
capturedVar_u_3.DoFadeInBackground = DoFadeInBackground

local function DoMove(self_8, delta: userdata) --[[ Line: 342 ]]
	if delta.Magnitude < self_8.radiusOfDeadZone then
		local v_7 = Vector2.new()
	else
		local vector2_2 = (self_8.radiusOfMaxSpeed - delta.Magnitude) / self_8.radiusOfMaxSpeed
		local v_7 = delta.Unit * (1 - math.max(0, vector2_2))
	end

	local vector2_2 = Vector2.new(v_7.X, -v_7.Y)
	local v_7 = self_8.data.controlModule.actions.MoveAction:FindFirstChild("DynamicThumbstickScriptableBinding")

	if v_7 then
		v_7:Fire(vector2_2)
	end
end
capturedVar_u_3.DoMove = DoMove

local function LayoutMiddleImages(self_9, value_3: vector, value_4: vector) --[[ Line: 361 ]]
	--[[
	Upvalues:
		[1] = value
	--]]
	local value_5 = self_9.thumbstickSize / 2 + self_9.middleSize
	local Unit = value_4 - value_3
	local value_6 = Unit.Magnitude - self_9.thumbstickRingSize / 2 - self_9.middleSize
	local Unit_2 = Unit.Unit
	Unit = self_9.middleSpacing * value
	local middleSpacing = self_9.middleSpacing

	if Unit < value_6 then
		local v_8 = value_6 / value
	end

	for index_5 = 1, value do
		local gui_2 = self_9.middleImages[index_5]
		local X = value_5 + middleSpacing * (index_5 - 2)
		local value_7 = value_5 + middleSpacing * (index_5 - 1)

		if X < value_6 then
			X = value_4 - Unit_2 * value_7
			local v_9 = 1 - (value_7 - value_6) / middleSpacing
			value_7 = math.clamp(v_9, 0, 1)
			gui_2.Visible = true
			gui_2.Position = UDim2.new(0, X.X, 0, X.Y)
			gui_2.Size = UDim2.new(0, self_9.middleSize * value_7, 0, self_9.middleSize * value_7)
		else
			gui_2.Visible = false
		end
	end
end
capturedVar_u_3.LayoutMiddleImages = LayoutMiddleImages

local function MoveStick(self_10, X_2) --[[ Line: 392 ]]
	local v_10 = Vector2.new(self_10.moveTouchStartPosition.X, self_10.moveTouchStartPosition.Y) - self_10.thumbstickFrame.AbsolutePosition
	local X_3 = Vector2.new(X_2.X, X_2.Y) - self_10.thumbstickFrame.AbsolutePosition
	self_10.endImage.Position = UDim2.new(0, X_3.X, 0, X_3.Y)
	self_10:LayoutMiddleImages(v_10, X_3)
end
capturedVar_u_3.MoveStick = MoveStick

local function Create(self_11, AbsoluteSize: userdata) --[[ Line: 400 ]]
	--[[
	Upvalues:
		[1] = flag_3
		[2] = ThumbstickAction
		[3] = flag
		[4] = capturedVar_u_2
		[5] = flag_2
		[6] = value
		[7] = entryTable
		[8] = entry
		[9] = AvatarAbilitiesInterface
		[10] = capturedVar_u_1
		[11] = RunService
		[12] = vector2
		[13] = GuiService
		[14] = TweenService
		[15] = localPlayer
	--]]
	if self_11.thumbstickFrame then
		if flag_3 then
			ThumbstickAction.Enabled = false

			if self_11.thumbstickStateChangedConn then
				self_11.thumbstickStateChangedConn:Disconnect()
				self_11.thumbstickStateChangedConn = nil
			end
		else
			ThumbstickAction.Enabled = false

			if self_11.thumbstickStateChangedConn then
				self_11.thumbstickStateChangedConn:Disconnect()
				self_11.thumbstickStateChangedConn = nil
			end
		end

		self_11.thumbstickFrame:Destroy()
		self_11.thumbstickFrame = nil

		if self_11.onRenderSteppedConn then
			self_11.onRenderSteppedConn:Disconnect()
			self_11.onRenderSteppedConn = nil
		end

		if self_11.absoluteSizeChangedConn then
			self_11.absoluteSizeChangedConn:Disconnect()
			self_11.absoluteSizeChangedConn = nil
		end

		if not flag and self_11.avatarAbilitiesEnabledChangedConn then
			self_11.avatarAbilitiesEnabledChangedConn:Disconnect()
			self_11.avatarAbilitiesEnabledChangedConn = nil
		end

		if flag then
			if self_11.cameraChangedConn then
				self_11.cameraChangedConn:Disconnect()
				self_11.cameraChangedConn = nil
			end

			if self_11.currentCameraChangedConn then
				self_11.currentCameraChangedConn:Disconnect()
				self_11.currentCameraChangedConn = nil
			end

			if self_11.menuOpenedConnection then
				self_11.menuOpenedConnection:Disconnect()
				self_11.menuOpenedConnection = nil
			end

			if self_11.playerGuiChangedConn then
				self_11.playerGuiChangedConn:Disconnect()
				self_11.playerGuiChangedConn = nil
			end
		end
	end

	local function layoutThumbstickFrame(flag_8: boolean) --[[ Line: 448 ]]
		--[[
		Upvalues:
			[1] = self_11
		--]]
		if flag_8 then
			self_11.thumbstickFrame.Size = UDim2.new(1, 100, 0.4, 100)
			self_11.thumbstickFrame.Position = UDim2.new(0, -100, 0.6, 0)
		else
			self_11.thumbstickFrame.Size = UDim2.new(0.4, 100, 0.6666666666666666, 100)
			self_11.thumbstickFrame.Position = UDim2.new(0, -100, 0.3333333333333333, 0)
		end
	end

	local flag_9 = flag

	if flag_9 then
		flag_9 = capturedVar_u_2:isEnabled()
	end

	self_11.newStyle = flag_9
	self_11.thumbstickFrame = Instance.new("Frame")
	self_11.thumbstickFrame.BorderSizePixel = 0
	self_11.thumbstickFrame.Name = "DynamicThumbstickFrame"
	self_11.thumbstickFrame.Visible = false
	self_11.thumbstickFrame.BackgroundTransparency = 1
	self_11.thumbstickFrame.BackgroundColor3 = Color3.fromRGB(0, 0, 0)
	self_11.thumbstickFrame.Active = false
	self_11.thumbstickFrame.Size = UDim2.new(0.4, 100, 0.6666666666666666, 100)
	self_11.thumbstickFrame.Position = UDim2.new(0, -100, 0.3333333333333333, 0)
	self_11.thumbstickButton = Instance.new("ImageButton")
	self_11.thumbstickButton.Name = "DynamicThumbstickUIModifier"
	self_11.thumbstickButton.BackgroundTransparency = 1
	self_11.thumbstickButton.ImageTransparency = 1
	self_11.thumbstickButton.AutoButtonColor = false
	self_11.thumbstickButton.Size = UDim2.new(1, 0, 1, 0)
	self_11.thumbstickButton.ZIndex = self_11.thumbstickFrame.ZIndex
	self_11.thumbstickButton.Visible = true
	self_11.thumbstickButton.Active = false
	self_11.thumbstickButton.Parent = self_11.thumbstickFrame

	if not flag_3 then
		local v_11

		if flag_2 then
			v_11 = ThumbstickAction:FindFirstChild("DynamicTouchBinding")
		else
			v_11 = nil
		end

		if not v_11 then
			v_11 = Instance.new("InputBinding")
			v_11.Name = "DynamicTouchBinding"
			v_11.KeyCode = Enum.KeyCode.TouchPosition
			v_11.Parent = ThumbstickAction
		end

		v_11.UIModifier = self_11.thumbstickButton
	end

	if flag and self_11.newStyle then
		self_11.startImage = Instance.new("Frame")
		self_11.startImage.Name = "ThumbstickStart"
		self_11.startImage.BackgroundColor3 = Color3.fromRGB(18, 18, 21)
		self_11.startImage.BackgroundTransparency = 0.4
		self_11.startImage.AnchorPoint = Vector2.new(0.5, 0.5)
		self_11.startImage.ZIndex = 10
		self_11.startImage.Parent = self_11.thumbstickFrame
		local uiStyle = Instance.new("UICorner")
		uiStyle.CornerRadius = UDim.new(0.5, 0)
		uiStyle.Parent = self_11.startImage
		self_11.endImage = Instance.new("Frame")
		self_11.endImage.Name = "ThumbstickEnd"
		self_11.endImage.BackgroundTransparency = 1
		self_11.endImage.AnchorPoint = Vector2.new(0.5, 0.5)
		self_11.endImage.ZIndex = 10
		self_11.endImage.Parent = self_11.thumbstickFrame
		local uiStyle_2 = Instance.new("UICorner")
		uiStyle_2.CornerRadius = UDim.new(0.5, 0)
		uiStyle_2.Parent = self_11.endImage
		self_11.endImageStroke = Instance.new("UIStroke")
		self_11.endImageStroke.Thickness = flag_2 and 1.5 or 2
		self_11.endImageStroke.Color = Color3.fromRGB(213, 215, 221)
		self_11.endImageStroke.Parent = self_11.endImage
		self_11.endImageCenter = Instance.new("Frame")
		self_11.endImageCenter.Name = "ThumbstickEndCenter"
		self_11.endImageCenter.BackgroundTransparency = 0
		self_11.endImageCenter.BackgroundColor3 = Color3.fromRGB(213, 215, 221)
		self_11.endImageCenter.AnchorPoint = Vector2.new(0.5, 0.5)
		self_11.endImageCenter.Size = UDim2.new(0.74, 0, 0.74, 0)
		self_11.endImageCenter.Position = UDim2.new(0.5, 0, 0.5, 0)
		self_11.endImageCenter.ZIndex = 10
		self_11.endImageCenter.Parent = self_11.endImage
		local uiStyle_3 = Instance.new("UICorner")
		uiStyle_3.CornerRadius = UDim.new(0.5, 0)
		uiStyle_3.Parent = self_11.endImageCenter

		for index_6 = 1, value do
			self_11.middleImages[index_6] = Instance.new("Frame")
			self_11.middleImages[index_6].Name = "ThumbstickMiddle"
			self_11.middleImages[index_6].Visible = false
			self_11.middleImages[index_6].BackgroundTransparency = entryTable[index_6]
			self_11.middleImages[index_6].BackgroundColor3 = Color3.fromRGB(255, 255, 255)
			self_11.middleImages[index_6].AnchorPoint = Vector2.new(0.5, 0.5)
			self_11.middleImages[index_6].ZIndex = 9
			self_11.middleImages[index_6].Parent = self_11.thumbstickFrame
			local uiStyle_4 = Instance.new("UICorner")
			uiStyle_4.CornerRadius = UDim.new(0.5, 0)
			uiStyle_4.Parent = self_11.middleImages[index_6]
		end
	else
		self_11.startImage = Instance.new("ImageLabel")
		self_11.startImage.Name = "ThumbstickStart"
		self_11.startImage.Visible = true
		self_11.startImage.BackgroundTransparency = 1
		self_11.startImage.Image = "rbxasset://textures/ui/Input/TouchControlsSheetV2.png"
		self_11.startImage.ImageRectOffset = Vector2.new(1, 1)
		self_11.startImage.ImageRectSize = Vector2.new(144, 144)
		self_11.startImage.ImageColor3 = Color3.new(0, 0, 0)
		self_11.startImage.AnchorPoint = Vector2.new(0.5, 0.5)
		self_11.startImage.ZIndex = 10
		self_11.startImage.Parent = self_11.thumbstickFrame
		self_11.endImage = Instance.new("ImageLabel")
		self_11.endImage.Name = "ThumbstickEnd"
		self_11.endImage.Visible = true
		self_11.endImage.BackgroundTransparency = 1
		self_11.endImage.Image = "rbxasset://textures/ui/Input/TouchControlsSheetV2.png"
		self_11.endImage.ImageRectOffset = Vector2.new(1, 1)
		self_11.endImage.ImageRectSize = Vector2.new(144, 144)
		self_11.endImage.AnchorPoint = Vector2.new(0.5, 0.5)
		self_11.endImage.ZIndex = 10
		self_11.endImage.Parent = self_11.thumbstickFrame

		for index_7 = 1, value do
			self_11.middleImages[index_7] = Instance.new("ImageLabel")
			self_11.middleImages[index_7].Name = "ThumbstickMiddle"
			self_11.middleImages[index_7].Visible = false
			self_11.middleImages[index_7].BackgroundTransparency = 1
			self_11.middleImages[index_7].Image = "rbxasset://textures/ui/Input/TouchControlsSheetV2.png"
			self_11.middleImages[index_7].ImageRectOffset = Vector2.new(1, 1)
			self_11.middleImages[index_7].ImageRectSize = Vector2.new(144, 144)
			self_11.middleImages[index_7].ImageTransparency = entry[index_7]
			self_11.middleImages[index_7].AnchorPoint = Vector2.new(0.5, 0.5)
			self_11.middleImages[index_7].ZIndex = 9
			self_11.middleImages[index_7].Parent = self_11.thumbstickFrame
		end
	end

	local function ResizeThumbstick() --[[ Line: 590 ]]
		--[[
		Upvalues:
			[1] = AbsoluteSize
			[2] = flag
			[3] = self_11
			[4] = AvatarAbilitiesInterface
			[5] = capturedVar_u_1
		--]]
		local AbsoluteSize_2 = AbsoluteSize.AbsoluteSize
		local v_12 = AbsoluteSize_2.X
		local value_8 = math.min(v_12, AbsoluteSize_2.Y) > 500
		local v_13 = value_8 and 2 or 1

		if flag then
			v_12 = self_11.newStyle
		else
			v_12 = AvatarAbilitiesInterface.isEnabled()
		end

		local value_9 = capturedVar_u_1 and (v_12 and value_8) and 1.6216216216216217 or v_13
		self_11.thumbstickSize = 45 * value_9
		self_11.thumbstickRingSize = 20 * value_9
		self_11.middleSize = 10 * value_9
		self_11.middleSpacing = 14 * value_9
		self_11.radiusOfDeadZone = 2 * value_9
		self_11.radiusOfMaxSpeed = 20 * value_9
		local value_10 = 74 * value_9

		if not flag or self_11.isFirstTouch then
			if v_12 then
				self_11.startImage.Position = UDim2.new(0, value_10 * 0.5 + 100 + (value_8 and 100 or 64), 1, -value_10 * 0.5 - 100 - (value_8 and 112 or 64))
			else
				self_11.startImage.Position = UDim2.new(0, self_11.thumbstickRingSize * 3.3 + 100, 1, -self_11.thumbstickRingSize * 2.8 - 100)
			end

			self_11.startImage.Size = UDim2.new(0, value_10, 0, value_10)
		end

		self_11.endImage.Position = self_11.startImage.Position

		if flag and self_11.newStyle then
			self_11.endImage.Size = UDim2.new(0, self_11.thumbstickSize * 0.6, 0, self_11.thumbstickSize * 0.6)
		else
			self_11.endImage.Size = UDim2.new(0, self_11.thumbstickSize * 0.8, 0, self_11.thumbstickSize * 0.8)
		end
	end

	ResizeThumbstick()
	self_11.absoluteSizeChangedConn = AbsoluteSize:GetPropertyChangedSignal("AbsoluteSize"):Connect(ResizeThumbstick)

	if not flag then
		self_11.avatarAbilitiesEnabledChangedConn = AvatarAbilitiesInterface.GetEnabledChangedSignal():Connect(ResizeThumbstick)
	end

	local function onCurrentCameraChanged() --[[ Line: 656 ]]
		--[[
		Upvalues:
			[1] = self_11
			[2] = layoutThumbstickFrame
		--]]
		if self_11.cameraChangedConn then
			self_11.cameraChangedConn:Disconnect()
			self_11.cameraChangedConn = nil
		end

		local camera = workspace.CurrentCamera

		if camera then
			local function onViewportSizeChanged() --[[ Line: 663 ]]
				--[[
				Upvalues:
					[1] = camera
					[2] = layoutThumbstickFrame
				--]]
				local ViewportSize = camera.ViewportSize
				layoutThumbstickFrame(ViewportSize.X < ViewportSize.Y)
			end

			self_11.cameraChangedConn = camera:GetPropertyChangedSignal("ViewportSize"):Connect(onViewportSizeChanged)
			local ViewportSize_2 = camera.ViewportSize
			layoutThumbstickFrame(ViewportSize_2.X < ViewportSize_2.Y)
		end
	end

	self_11.currentCameraChangedConn = workspace:GetPropertyChangedSignal("CurrentCamera"):Connect(onCurrentCameraChanged)

	if workspace.CurrentCamera or flag then
		onCurrentCameraChanged()
	end

	self_11.startImageFadeTween = nil
	self_11.endImageFadeTween = nil
	self_11.endImageCenterFadeTween = nil
	self_11.middleImageFadeTweens = {}

	if flag_3 and self_11.isTouchActive then
		self_11:OnInputEnded()
	end

	self_11.moveTouchStartPosition = nil
	self_11.onRenderSteppedConn = RunService.RenderStepped:Connect(function() --[[ Line: 687 ]]
		--[[
		Upvalues:
			[1] = self_11
		--]]
		local value_11, value_12, thumbstickFrame, thumbstickFrame_2

		if self_11.tweenInAlphaStart == nil then
			if self_11.tweenOutAlphaStart ~= nil then
				value_11 = tick() - self_11.tweenOutAlphaStart
				value_12 = self_11.fadeInAndOutHalfDuration * 2 - self_11.fadeInAndOutHalfDuration * 2 * self_11.fadeInAndOutBalance
				thumbstickFrame = self_11.thumbstickFrame
				thumbstickFrame_2 = value_11 / value_12
				thumbstickFrame.BackgroundTransparency = math.min(thumbstickFrame_2, 1) * 0.35 + 0.65

				if value_12 < value_11 then
					self_11.tweenOutAlphaStart = nil
				end
			end
		else
			value_12 = tick() - self_11.tweenInAlphaStart
			value_11 = self_11.fadeInAndOutHalfDuration * 2 * self_11.fadeInAndOutBalance
			thumbstickFrame_2 = self_11.thumbstickFrame
			thumbstickFrame = value_12 / value_11
			thumbstickFrame_2.BackgroundTransparency = 1 - math.min(thumbstickFrame, 1) * 0.35

			if value_11 < value_12 then
				self_11.tweenOutAlphaStart = tick()
				self_11.tweenInAlphaStart = nil
				return
			end
		end
	end)

	local function onStateChanged(self_12: userdata) --[[ Line: 709 ]]
		--[[
		Upvalues:
			[1] = vector2
			[2] = GuiService
			[3] = self_11
			[4] = TweenService
			[5] = flag
		--]]
		if self_12 == vector2 then
			if self_11.isTouchActive then
				self_11:OnInputEnded()
			end
		else
			local Min = GuiService:GetInsetArea(Enum.ScreenInsets.None).Min
			local v_14 = self_12.X + Min.X
			local v_15 = self_12.Y + Min.Y
			local vector3 = Vector3.new(v_14, v_15, 0)

			if not self_11.isTouchActive then
				self_11.isTouchActive = true

				if self_11.isFirstTouch then
					self_11.isFirstTouch = false
					local tweenInfo_2 = TweenInfo.new(0.5, Enum.EasingStyle.Quad, Enum.EasingDirection.Out, 0, false, 0)
					TweenService:Create(self_11.startImage, tweenInfo_2, {
						["hasFadedBackgroundInLandscape"] = nil,
						["Size"] = UDim2.new(0, 0, 0, 0)
					}):Play()

					if not (flag and self_11.newStyle) then
						TweenService:Create(self_11.endImage, tweenInfo_2, {
							["hasFadedBackgroundInLandscape"] = nil,
							["DynamicTouchBinding"] = nil,
							["Size"] = UDim2.new(0, self_11.thumbstickSize, 0, self_11.thumbstickSize),
							["ImageColor3"] = Color3.new(0, 0, 0)
						}):Play()
					end
				end

				self_11.moveTouchStartPosition = vector3
				self_11.moveTouchFirstChanged = true
				self_11:DoFadeInBackground()
				return
			end

			if self_11.moveTouchFirstChanged then
				self_11.moveTouchFirstChanged = false
				local vector2_3 = Vector2.new(self_11.moveTouchStartPosition.X - self_11.thumbstickFrame.AbsolutePosition.X, self_11.moveTouchStartPosition.Y - self_11.thumbstickFrame.AbsolutePosition.Y)
				self_11.startImage.Visible = true
				self_11.startImage.Position = UDim2.new(0, vector2_3.X, 0, vector2_3.Y)
				self_11.endImage.Visible = true
				self_11.endImage.Position = self_11.startImage.Position
				self_11:FadeThumbstick(true)
				self_11:MoveStick(self_11.moveTouchStartPosition)
			end

			local vector2_4 = Vector2.new(vector3.X - self_11.moveTouchStartPosition.X, vector3.Y - self_11.moveTouchStartPosition.Y)

			if vector2_4.Magnitude > 0 then
				self_11:DoMove(vector2_4)
				self_11:MoveStick(vector3)
				return
			end
		end
	end
	self_11.onStateChanged = onStateChanged

	self_11.menuOpenedConnection = GuiService.MenuOpened:Connect(function() --[[ Line: 769 ]]
		--[[
		Upvalues:
			[1] = self_11
		--]]
		if self_11.isTouchActive then
			self_11:OnInputEnded()
		end
	end)
	local gui_3 = localPlayer:FindFirstChildOfClass("PlayerGui")

	while not gui_3 do
		localPlayer.ChildAdded:wait()
		gui_3 = localPlayer:FindFirstChildOfClass("PlayerGui")
	end

	local flag_10 = gui_3.CurrentScreenOrientation == Enum.ScreenOrientation.LandscapeLeft and true or gui_3.CurrentScreenOrientation == Enum.ScreenOrientation.LandscapeRight

	local function longShowBackground() --[[ Line: 785 ]]
		--[[
		Upvalues:
			[1] = self_11
		--]]
		self_11.fadeInAndOutHalfDuration = 2.5
		self_11.fadeInAndOutBalance = 0.05
		self_11.tweenInAlphaStart = tick()
	end

	self_11.playerGuiChangedConn = gui_3:GetPropertyChangedSignal("CurrentScreenOrientation"):Connect(function() --[[ Line: 791 ]]
		--[[
		Upvalues:
			[1] = flag_10
			[2] = gui_3
			[3] = self_11
		--]]
		if flag_10 and gui_3.CurrentScreenOrientation == Enum.ScreenOrientation.Portrait or not flag_10 and gui_3.CurrentScreenOrientation ~= Enum.ScreenOrientation.Portrait then
			self_11.playerGuiChangedConn:Disconnect()
			self_11.fadeInAndOutHalfDuration = 2.5
			self_11.fadeInAndOutBalance = 0.05
			self_11.tweenInAlphaStart = tick()

			if flag_10 then
				self_11.hasFadedBackgroundInPortrait = true
				return
			end

			self_11.hasFadedBackgroundInLandscape = true
		end
	end)
	self_11.thumbstickFrame.Parent = AbsoluteSize

	if game:IsLoaded() then
		self_11.fadeInAndOutHalfDuration = 2.5
		self_11.fadeInAndOutBalance = 0.05
		self_11.tweenInAlphaStart = tick()
	else
		coroutine.wrap(function() --[[ Line: 818 ]]
			--[[
			Upvalues:
				[1] = self_11
			--]]
			game.Loaded:Wait()
			self_11.fadeInAndOutHalfDuration = 2.5
			self_11.fadeInAndOutBalance = 0.05
			self_11.tweenInAlphaStart = tick()
		end)()
	end
end
capturedVar_u_3.Create = Create

return capturedVar_u_3
