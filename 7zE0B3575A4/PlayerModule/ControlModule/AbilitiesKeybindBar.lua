-- [[ game.StarterPlayer.PlayerModule.ControlModule.AbilitiesKeybindBar ]]
-- Decompiled with x2125.xyz
local UserInputService = game:GetService("UserInputService")
local CommonUtils = require(script.Parent.Parent:WaitForChild("CommonUtils"))
local InputSlots = require(script.Parent:WaitForChild("InputSlots"))
local new_2 = CommonUtils.get("ConnectionUtil")
local keyCode = Enum.KeyCode.DPadUp
local keyCode_2 = Enum.KeyCode.M
local color = Color3.fromRGB(18, 18, 21)
local font = Enum.Font.BuilderSans
local color_2 = Color3.fromRGB(247, 247, 248)
local font_2 = Enum.Font.BuilderSansBold
local color_3 = Color3.fromRGB(247, 247, 248)
local color_4 = Color3.fromRGB(18, 18, 21)
local entry = {}

for index, entry_2 in {
	Enum.KeyCode.ButtonA,
	Enum.KeyCode.ButtonB,
	Enum.KeyCode.ButtonX,
	Enum.KeyCode.ButtonY,
	Enum.KeyCode.ButtonL1,
	Enum.KeyCode.ButtonR1,
	Enum.KeyCode.ButtonL2,
	Enum.KeyCode.ButtonR2,
	Enum.KeyCode.ButtonL3,
	Enum.KeyCode.ButtonR3,
	Enum.KeyCode.ButtonStart,
	Enum.KeyCode.ButtonSelect,
	Enum.KeyCode.DPadLeft,
	Enum.KeyCode.DPadRight,
	Enum.KeyCode.DPadUp,
	Enum.KeyCode.DPadDown,
	Enum.KeyCode.Thumbstick1,
	Enum.KeyCode.Thumbstick2
} do
	entry[entry_2] = true
end

local entryTable = {
	[Enum.KeyCode.ButtonCenter] = true,
	[Enum.KeyCode.ButtonUp] = true,
	[Enum.KeyCode.ButtonDown] = true,
	[Enum.KeyCode.ButtonLeft] = true,
	[Enum.KeyCode.ButtonRight] = true
}

local function actionKeyCode(param: userdata) --[[ Line: 85 ]]
	--[[
	Upvalues:
		[1] = UserInputService
		[2] = entry
		[3] = entryTable
	--]]
	for index_2, KeyCode in param:GetChildren() do
		if not KeyCode:IsA("InputBinding") then
			continue
		end

		local KeyCode_2 = KeyCode.KeyCode
		local flag

		if UserInputService.PreferredInput == Enum.PreferredInput.Gamepad then
			flag = entry[KeyCode_2] == true
		else
			flag = KeyCode_2 ~= Enum.KeyCode.None and not entry[KeyCode_2]

			if flag then
				flag = not entryTable[KeyCode_2]
			end
		end

		if flag then
			return KeyCode_2
		end
	end

	return nil
end

local function createEntryFrame(param_2: userdata, param_3: string, param_4: number) --[[ Line: 105 ]]
	local frame = Instance.new("Frame")
	frame.Name = param_3
	frame.LayoutOrder = param_4
	frame.Size = UDim2.new(0, 0, 0, 28)
	frame.AutomaticSize = Enum.AutomaticSize.X
	frame.BackgroundTransparency = 1
	frame.BorderSizePixel = 0
	frame.Parent = param_2
	local uiStyle = Instance.new("UIPadding")
	uiStyle.PaddingRight = UDim.new(0, 8)
	uiStyle.Parent = frame
	uiStyle = Instance.new("UIListLayout")
	uiStyle.FillDirection = Enum.FillDirection.Horizontal
	uiStyle.VerticalAlignment = Enum.VerticalAlignment.Center
	uiStyle.SortOrder = Enum.SortOrder.LayoutOrder
	uiStyle.Padding = UDim.new(0, 4)
	uiStyle.Parent = frame
	return frame
end

local function createKeyIndicator(param_5: userdata, Name, param_6: number) --[[ Line: 130 ]]
	--[[
	Upvalues:
		[1] = UserInputService
		[2] = color_3
		[3] = font_2
		[4] = color_4
	--]]
	if Name and UserInputService.PreferredInput == Enum.PreferredInput.Gamepad then
		local Key = UserInputService:GetImageForKeyCode(Name)

		if Key ~= "" then
			local v_4 = Instance.new("ImageLabel")
			v_4.Name = "Key"
			v_4.LayoutOrder = param_6
			v_4.Size = UDim2.new(0, 24, 0, 24)
			v_4.BackgroundTransparency = 1
			v_4.Image = Key
			v_4.Parent = param_5
			return
		end
	end

	if Name and Name ~= Enum.KeyCode.None then
		local v_4 = UserInputService:GetStringForKeyCode(Name, Enum.KeyCodeStringFormat.Abbreviated)

		if v_4:match("^%s*$") then
			v_4 = Name.Name
		end
	else
		local v_4 = "?"
	end

	local Key = Instance.new("TextLabel")
	Key.Name = "Key"
	Key.LayoutOrder = param_6
	Key.AutomaticSize = Enum.AutomaticSize.XY
	Key.Size = UDim2.new(0, 0, 0, 0)
	Key.BackgroundColor3 = color_3
	Key.BackgroundTransparency = 0
	Key.BorderSizePixel = 0
	Key.Font = font_2
	Key.TextSize = 14
	Key.TextColor3 = color_4
	Key.Text = v_4
	Key.Parent = param_5
	local v_4 = Instance.new("UICorner")
	v_4.CornerRadius = UDim.new(0, 2)
	v_4.Parent = Key
	v_4 = Instance.new("UISizeConstraint")
	v_4.MinSize = Vector2.new(10, 10)
	v_4.Parent = Key
	v_4 = Instance.new("UIPadding")
	v_4.PaddingLeft = UDim.new(0, 5)
	v_4.PaddingRight = UDim.new(0, 5)
	v_4.PaddingTop = UDim.new(0, 1)
	v_4.PaddingBottom = UDim.new(0, 2)
	v_4.Parent = Key
end

local function createLabel(param_7: userdata, text: string, param_8: number) --[[ Line: 183 ]]
	--[[
	Upvalues:
		[1] = font
		[2] = color_2
	--]]
	local Label = Instance.new("TextLabel")
	Label.Name = "Label"
	Label.LayoutOrder = param_8
	Label.AutomaticSize = Enum.AutomaticSize.X
	Label.Size = UDim2.new(0, 0, 0, 28)
	Label.BackgroundTransparency = 1
	Label.Font = font
	Label.TextSize = 18
	Label.TextColor3 = color_2
	Label.Text = text
	Label.Parent = param_7
	local uiStyle_2 = Instance.new("UIPadding")
	uiStyle_2.PaddingTop = UDim.new(0, -0)
	uiStyle_2.PaddingBottom = UDim.new(0, 0)
	uiStyle_2.Parent = Label
end

local capturedVar_u_5 = {}
capturedVar_u_5.__index = capturedVar_u_5

local function new(self: userdata) --[[ Line: 211 ]]
	--[[
	Upvalues:
		[1] = capturedVar_u_5
		[2] = new_2
	--]]
	local v_6 = setmetatable({}, capturedVar_u_5)
	v_6.parent = self
	v_6.characterContext = nil
	v_6.created = false
	v_6.enabled = false
	v_6.bar = nil
	v_6.connections = new_2.new()
	v_6.contextConnections = new_2.new()
	return v_6
end
capturedVar_u_5.new = new

local function GetInputContextsParent(self_2) --[[ Line: 226 ]]
	return script:FindFirstAncestor("PlayerModule")
end
capturedVar_u_5.GetInputContextsParent = GetInputContextsParent

local function ResolveCharacterContext(self_3) --[[ Line: 230 ]]
	local InputContexts = self_3:GetInputContextsParent()

	if InputContexts then
		InputContexts = InputContexts:FindFirstChild("InputContexts")
	end

	if InputContexts then
		return InputContexts:FindFirstChild("CharacterContext")
	else
		return nil
	end
end
capturedVar_u_5.ResolveCharacterContext = ResolveCharacterContext

local function ResolveAndBind(self_4) --[[ Line: 239 ]]
	self_4.connections:disconnect("ResolveWatcher")
	local flag_2 = self_4:ResolveCharacterContext()

	if flag_2 then
		self_4:BindCharacterContext(flag_2)
		return
	else
		local ChildAdded = self_4:GetInputContextsParent()

		if ChildAdded then
			local function bindWhenCharacterContextReady(ChildAdded_2: userdata) --[[ Line: 253 ]]
				--[[
				Upvalues:
					[1] = self_4
				--]]
				local CharacterContext = ChildAdded_2:FindFirstChild("CharacterContext")

				if CharacterContext then
					self_4.connections:disconnect("ResolveWatcher")
					self_4:BindCharacterContext(CharacterContext)
				else
					self_4.connections:trackConnection("ResolveWatcher", ChildAdded_2.ChildAdded:Connect(function(child) --[[ Line: 262 ]]
						--[[
						Upvalues:
							[1] = self_4
						--]]
						if child.Name == "CharacterContext" then
							self_4.connections:disconnect("ResolveWatcher")
							self_4:BindCharacterContext(child)
						end
					end))
				end
			end

			local InputContexts_2 = ChildAdded:FindFirstChild("InputContexts")

			if InputContexts_2 then
				bindWhenCharacterContextReady(InputContexts_2)
			else
				self_4.connections:trackConnection("ResolveWatcher", ChildAdded.ChildAdded:Connect(function(child_2) --[[ Line: 278 ]]
					--[[
					Upvalues:
						[1] = bindWhenCharacterContextReady
					--]]
					if child_2.Name == "InputContexts" then
						bindWhenCharacterContextReady(child_2)
					end
				end))
			end
		else
			return
		end
	end
end
capturedVar_u_5.ResolveAndBind = ResolveAndBind

local function BindCharacterContext(self_5, ChildRemoved: userdata?) --[[ Line: 286 ]]
	--[[
	Upvalues:
		[1] = InputSlots
	--]]
	self_5.characterContext = ChildRemoved
	self_5.contextConnections:disconnectAll()

	if ChildRemoved then
		local function watchAction(AttributeChanged: userdata) --[[ Line: 292 ]]
			--[[
			Upvalues:
				[1] = self_5
			--]]
			self_5.contextConnections:trackConnection(AttributeChanged.Name .. "_Enabled", AttributeChanged:GetPropertyChangedSignal("Enabled"):Connect(function() --[[ Line: 295 ]]
				--[[
				Upvalues:
					[1] = self_5
				--]]
				self_5:Rebuild()
			end))
			self_5.contextConnections:trackConnection(AttributeChanged.Name .. "_AttributeChanged", AttributeChanged.AttributeChanged:Connect(function() --[[ Line: 301 ]]
				--[[
				Upvalues:
					[1] = self_5
				--]]
				self_5:Rebuild()
			end))
		end

		for index_3 = 1, InputSlots.GetNumAbilitySlots() do
			local flag_3 = ChildRemoved:FindFirstChild("AbilityAction" .. index_3)

			if not flag_3 then
				continue
			end

			watchAction(flag_3)
		end

		self_5.contextConnections:trackConnection("ChildAdded", ChildRemoved.ChildAdded:Connect(function(child_3) --[[ Line: 314 ]]
			--[[
			Upvalues:
				[1] = watchAction
				[2] = self_5
			--]]
			if child_3:IsA("InputAction") and string.match(child_3.Name, "^AbilityAction%d+$") then
				watchAction(child_3)
				self_5:Rebuild()
			end
		end))
		self_5.contextConnections:trackConnection("ChildRemoved", ChildRemoved.ChildRemoved:Connect(function(child_4) --[[ Line: 323 ]]
			--[[
			Upvalues:
				[1] = self_5
			--]]
			if child_4:IsA("InputAction") and string.match(child_4.Name, "^AbilityAction%d+$") then
				self_5.contextConnections:disconnect(child_4.Name .. "_Enabled")
				self_5.contextConnections:disconnect(child_4.Name .. "_AttributeChanged")
				self_5:Rebuild()
			end
		end))
	end

	self_5:Rebuild()
end
capturedVar_u_5.BindCharacterContext = BindCharacterContext

local function IsVisiblePlatform(self_6) --[[ Line: 336 ]]
	--[[
	Upvalues:
		[1] = UserInputService
	--]]
	local PreferredInput = UserInputService.PreferredInput
	return PreferredInput == Enum.PreferredInput.KeyboardAndMouse and true or PreferredInput == Enum.PreferredInput.Gamepad
end
capturedVar_u_5.IsVisiblePlatform = IsVisiblePlatform

local function Enable(self_7, flag_4: boolean) --[[ Line: 341 ]]
	if self_7.enabled ~= flag_4 then
		self_7.enabled = flag_4

		if flag_4 and not self_7.created then
			self_7:Create()
			self_7.created = true
		end

		self_7:Rebuild()
	end
end
capturedVar_u_5.Enable = Enable

local function CreateEntry(self_8, param_9: number, param_10: string, param_11) --[[ Line: 355 ]]
	--[[
	Upvalues:
		[1] = createEntryFrame
		[2] = createKeyIndicator
		[3] = createLabel
	--]]
	local v_7 = createEntryFrame(self_8.bar, "Slot" .. param_9, param_9)
	createKeyIndicator(v_7, param_11, 1)
	createLabel(v_7, param_10, 2)
end
capturedVar_u_5.CreateEntry = CreateEntry

local function CreateActionEntry(self_9, param_12: string, param_13: number, param_14: string, param_15) --[[ Line: 362 ]]
	--[[
	Upvalues:
		[1] = createEntryFrame
		[2] = createKeyIndicator
		[3] = createLabel
	--]]
	local v_8 = createEntryFrame(self_9.bar, param_12, param_13)
	createKeyIndicator(v_8, param_15, 1)
	createLabel(v_8, param_14, 2)
end
capturedVar_u_5.CreateActionEntry = CreateActionEntry

local function Rebuild(self_10) --[[ Line: 374 ]]
	--[[
	Upvalues:
		[1] = UserInputService
		[2] = InputSlots
		[3] = keyCode
		[4] = keyCode_2
		[5] = actionKeyCode
	--]]
	if self_10.bar then
		for index_4, entry_3 in self_10.bar:GetChildren() do
			if not entry_3:IsA("Frame") then
				continue
			end

			entry_3:Destroy()
		end

		local characterContext = self_10.characterContext

		if self_10.enabled and (self_10:IsVisiblePlatform() and characterContext) then
			local PreferredInput_2 = UserInputService.PreferredInput
			local DisplayName

			if #InputSlots.GetAbilitiesInOverflow() > 0 then
				if PreferredInput_2 == Enum.PreferredInput.Gamepad then
					DisplayName = keyCode
				elseif PreferredInput_2 == Enum.PreferredInput.KeyboardAndMouse then
					DisplayName = keyCode_2
				else
					DisplayName = nil
				end

				if DisplayName then
					self_10:CreateActionEntry("MoreActions", InputSlots.GetNumAbilitySlots() + 1, "More Actions", DisplayName)
					local flag_5 = true
				end
			end

			for index_5 = 1, InputSlots.GetNumAbilitySlots() do
				DisplayName = characterContext:FindFirstChild("AbilityAction" .. index_5)

				if not (DisplayName and DisplayName.Enabled) then
					continue
				end

				local DisplayName_2 = DisplayName.DisplayName

				if type(DisplayName_2) == "string" and DisplayName_2 ~= "" then
					self_10:CreateEntry(index_5, DisplayName_2, (actionKeyCode(DisplayName)))
					local flag_5 = true
				end
			end
		end

		self_10.bar.Visible = false
	else
		return
	end
end
capturedVar_u_5.Rebuild = Rebuild

local function Create(self_11) --[[ Line: 422 ]]
	--[[
	Upvalues:
		[1] = color
		[2] = UserInputService
		[3] = InputSlots
	--]]
	if self_11.parent then
		local AbilityKeybindBar = Instance.new("Frame")
		AbilityKeybindBar.Name = "AbilityKeybindBar"
		AbilityKeybindBar.AnchorPoint = Vector2.new(1, 1)
		AbilityKeybindBar.Position = UDim2.new(1, -17, 1, -17)
		AbilityKeybindBar.Size = UDim2.new(0, 0, 0, 28)
		AbilityKeybindBar.AutomaticSize = Enum.AutomaticSize.XY
		AbilityKeybindBar.BackgroundColor3 = color
		AbilityKeybindBar.BackgroundTransparency = 0.4
		AbilityKeybindBar.BorderSizePixel = 0
		AbilityKeybindBar.Visible = false
		AbilityKeybindBar.Parent = self_11.parent
		self_11.bar = AbilityKeybindBar
		local uiStyle_3 = Instance.new("UICorner")
		uiStyle_3.CornerRadius = UDim.new(1, 0)
		uiStyle_3.Parent = AbilityKeybindBar
		local uiStyle_4 = Instance.new("UIPadding")
		uiStyle_4.PaddingLeft = UDim.new(0, 16)
		uiStyle_4.PaddingRight = UDim.new(0, 12)
		uiStyle_4.PaddingTop = UDim.new(0, 4)
		uiStyle_4.PaddingBottom = UDim.new(0, 4)
		uiStyle_4.Parent = AbilityKeybindBar
		local uiStyle_5 = Instance.new("UIListLayout")
		uiStyle_5.FillDirection = Enum.FillDirection.Horizontal
		uiStyle_5.HorizontalAlignment = Enum.HorizontalAlignment.Center
		uiStyle_5.VerticalAlignment = Enum.VerticalAlignment.Center
		uiStyle_5.SortOrder = Enum.SortOrder.LayoutOrder
		uiStyle_5.Padding = UDim.new(0, 8)
		uiStyle_5.Parent = AbilityKeybindBar
		self_11.connections:trackConnection("PreferredInput", UserInputService:GetPropertyChangedSignal("PreferredInput"):Connect(function() --[[ Line: 461 ]]
			--[[
			Upvalues:
				[1] = self_11
			--]]
			self_11:Rebuild()
		end))
		self_11.connections:trackConnection("SlotMapChanged", InputSlots.GetSlotMapChangedSignal():Connect(function() --[[ Line: 468 ]]
			--[[
			Upvalues:
				[1] = self_11
			--]]
			self_11:Rebuild()
		end))
		self_11.connections:trackConnection("ParentDestroying", self_11.parent.Destroying:Connect(function() --[[ Line: 475 ]]
			--[[
			Upvalues:
				[1] = self_11
			--]]
			self_11:Teardown()
		end))
		self_11:ResolveAndBind()
	end
end
capturedVar_u_5.Create = Create

local function Teardown(self_12) --[[ Line: 483 ]]
	self_12.connections:disconnectAll()
	self_12.contextConnections:disconnectAll()

	if self_12.bar then
		self_12.bar:Destroy()
		self_12.bar = nil
	end

	self_12.created = false
end
capturedVar_u_5.Teardown = Teardown

return capturedVar_u_5
