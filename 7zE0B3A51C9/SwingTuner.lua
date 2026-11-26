-- [[ game.StarterPlayer.StarterPlayerScripts.Client.SwingTuner ]]
-- Decompiled with x2125.xyz
local Players = game:GetService("Players")
local ReplicatedStorage = game:GetService("ReplicatedStorage")
local RunService = game:GetService("RunService")
local UserInputService = game:GetService("UserInputService")
local Shared = ReplicatedStorage:WaitForChild("Shared")
local Body = require(Shared.Body)
local SwordConfig = require(Shared.SwordConfig)
local Tunables = require(Shared.Tunables)
local ScreenScale = require(script.Parent.ScreenScale)
local UIState = require(script.Parent.UIState)
local v_1 = {}
local localPlayer = Players.LocalPlayer
local color = Color3.fromRGB(240, 236, 226)
local color_2 = Color3.fromRGB(150, 146, 138)
local color_3 = Color3.fromRGB(24, 24, 28)
local color_4 = Color3.fromRGB(60, 60, 68)
local color_5 = Color3.fromRGB(200, 60, 60)
local collection = {}
local SwingTune = nil
local SwingTuner = nil
local frame = nil
local label = nil
local capturedVar_u_2 = nil
local frame_2 = nil
local entry = "Set-up 90"
local entryTable = {}
local state_table = nil
local HumanoidRootPart = nil

local function swordHook(...) --[[ Line: 57 ]]
	--[[
	Upvalues:
		[1] = ReplicatedStorage
	--]]
	local StudioSwordInput = ReplicatedStorage:FindFirstChild("StudioSwordInput")

	if StudioSwordInput and StudioSwordInput:IsA("BindableFunction") then
		local Invoke, v_3 = pcall(StudioSwordInput.Invoke, StudioSwordInput, ...)

		if Invoke then
			return v_3
		else
			return nil
		end
	else
		return nil
	end
end

local function groupRoll(param: string) --[[ Line: 67 ]]
	local v_4 = string.match(param, "^Set%-up (%d+)$") or string.match(param, "^Cut (%d+)$")
	return tonumber(v_4)
end

local function handFor(value: number) --[[ Line: 72 ]]
	--[[
	Upvalues:
		[1] = SwordConfig
	--]]
	local v_5 = 270 - value
	local value_2 = math.rad(v_5)
	local HandRange = SwordConfig.Sheath.HandRange
	return HandRange * math.cos(value_2), HandRange * math.sin(value_2)
end

local function format(Step, param_2: number) --[[ Line: 78 ]]
	local v_6 = Step.Step >= 1 and 0 or (Step.Step >= 0.1 and 1 or 2)
	return string.format("%." .. v_6 .. "f", param_2)
end

local function refreshRow(param_3: string) --[[ Line: 83 ]]
	--[[
	Upvalues:
		[1] = entryTable
		[2] = Tunables
	--]]
	local Value = entryTable[param_3]
	local Step_2 = Tunables.get(param_3)

	if Value ~= nil and Step_2 ~= nil then
		local value_3 = Step_2.Get()

		if not Value.Value:IsFocused() then
			local Value_2 = Value.Value
			local Fill = Step_2.Step >= 1 and 0 or (Step_2.Step >= 0.1 and 1 or 2)
			Value_2.Text = string.format("%." .. Fill .. "f", value_3)
		end

		local Fill = Value.Fill
		local Value_2 = (value_3 - Step_2.Min) / (Step_2.Max - Step_2.Min)
		Fill.Size = UDim2.fromScale(math.clamp(Value_2, 0, 1), 1)
	end
end

local function set(flag: string, value_4: number) --[[ Line: 97 ]]
	--[[
	Upvalues:
		[1] = Tunables
		[2] = SwingTune
		[3] = refreshRow
	--]]
	local Step_3 = Tunables.get(flag)

	if Step_3 ~= nil then
		local value_5 = value_4 / Step_3.Step
		local v_7 = math.round(value_5) * Step_3.Step
		local Min = Step_3.Min
		local Max = Step_3.Max
		Step_3 = math.clamp(v_7, Min, Max)

		if Tunables.apply(flag, Step_3) and SwingTune then
			SwingTune:FireServer(flag, Step_3)
		end

		refreshRow(flag)
	end
end

local function label_3(param_4: userdata, text: string, param_5: number, param_6: userdata?) --[[ Line: 109 ]]
	--[[
	Upvalues:
		[1] = color
	--]]
	local label_2 = Instance.new("TextLabel")
	label_2.BackgroundTransparency = 1
	label_2.Size = UDim2.new(1, 0, 0, 0)
	label_2.AutomaticSize = Enum.AutomaticSize.Y
	label_2.Text = text
	label_2.TextWrapped = true
	label_2.TextXAlignment = Enum.TextXAlignment.Left
	label_2.Font = Enum.Font.Gotham
	label_2.TextSize = param_5
	label_2.TextColor3 = param_6 or color
	label_2.Parent = param_4
	return label_2
end

local function button_2(param_7: userdata, text_2: string, ActivatedCallback: (...any) -> ...any) --[[ Line: 124 ]]
	--[[
	Upvalues:
		[1] = color_4
		[2] = color
	--]]
	local button = Instance.new("TextButton")
	button.AutomaticSize = Enum.AutomaticSize.X
	button.Size = UDim2.fromOffset(0, 24)
	button.BackgroundColor3 = color_4
	button.BorderSizePixel = 0
	button.Text = text_2
	button.Font = Enum.Font.Gotham
	button.TextSize = 13
	button.TextColor3 = color
	local uiStyle = Instance.new("UIPadding")
	local uDim = UDim.new(0, 8)
	local uDim_2 = UDim.new(0, 8)
	uiStyle.PaddingLeft = uDim
	uiStyle.PaddingRight = uDim_2
	uiStyle.Parent = button
	button.Activated:Connect(ActivatedCallback)
	button.Parent = param_7
	return button
end

local function flow(param_8: userdata) --[[ Line: 142 ]]
	local frame_3 = Instance.new("Frame")
	frame_3.BackgroundTransparency = 1
	frame_3.Size = UDim2.new(1, 0, 0, 0)
	frame_3.AutomaticSize = Enum.AutomaticSize.Y
	local uiStyle_2 = Instance.new("UIListLayout")
	uiStyle_2.FillDirection = Enum.FillDirection.Horizontal
	uiStyle_2.Wraps = true
	uiStyle_2.Padding = UDim.new(0, 4)
	uiStyle_2.SortOrder = Enum.SortOrder.LayoutOrder
	uiStyle_2.Parent = frame_3
	frame_3.Parent = param_8
	return frame_3
end

local function valueAt(Max_2, AbsolutePosition: userdata, value_6: number) --[[ Line: 157 ]]
	local value_7 = value_6 - AbsolutePosition.AbsolutePosition.X
	local v_8 = value_7 / math.max(AbsolutePosition.AbsoluteSize.X, 1)
	local value_8 = math.clamp(v_8, 0, 1)
	return Max_2.Min + (Max_2.Max - Max_2.Min) * value_8
end

local function buildRows() --[[ Line: 163 ]]
	--[[
	Upvalues:
		[1] = frame_2
		[2] = entryTable
		[3] = Tunables
		[4] = entry
		[5] = label_3
		[6] = color_2
		[7] = button_2
		[8] = set
		[9] = color_4
		[10] = color_5
		[11] = state_table
		[12] = color
		[13] = refreshRow
	--]]
	for index, entry_2 in frame_2:GetChildren() do
		if not entry_2:IsA("GuiObject") then
			continue
		end

		entry_2:Destroy()
	end

	table.clear(entryTable)

	for index_2, Group in Tunables.list() do
		if Group.Group ~= entry then
			continue
		end

		local frame_4 = Instance.new("Frame")
		frame_4.BackgroundTransparency = 1
		frame_4.Size = UDim2.new(1, 0, 0, 0)
		frame_4.AutomaticSize = Enum.AutomaticSize.Y
		frame_4.LayoutOrder = index_2
		local uiStyle_3 = Instance.new("UIListLayout")
		uiStyle_3.Padding = UDim.new(0, 3)
		uiStyle_3.SortOrder = Enum.SortOrder.LayoutOrder
		uiStyle_3.Parent = frame_4
		label_3(frame_4, Group.Label, 13, color_2).LayoutOrder = 1
		local frame_5 = Instance.new("Frame")
		frame_5.BackgroundTransparency = 1
		frame_5.Size = UDim2.new(1, 0, 0, 24)
		frame_5.LayoutOrder = 2
		frame_5.Parent = frame_4
		local gui = button_2(frame_5, "-", function() --[[ Line: 189 ]]
			--[[
			Upvalues:
				[1] = set
				[2] = Group
			--]]
			set(Group.Name, Group.Get() - Group.Step)
		end)
		gui.AutomaticSize = Enum.AutomaticSize.None
		gui.Size = UDim2.fromOffset(24, 24)
		gui.Position = UDim2.fromOffset(0, 0)
		local frame_6 = Instance.new("Frame")
		frame_6.BackgroundColor3 = color_4
		frame_6.BorderSizePixel = 0
		frame_6.Position = UDim2.fromOffset(28, 6)
		frame_6.Size = UDim2.new(1, -148, 0, 12)
		frame_6.Active = true
		frame_6.Parent = frame_5
		local frame_7 = Instance.new("Frame")
		frame_7.BackgroundColor3 = color_5
		frame_7.BorderSizePixel = 0
		frame_7.Parent = frame_6
		frame_6.InputBegan:Connect(function(delta) --[[ Line: 206 ]]
			--[[
			Upvalues:
				[1] = state_table
				[2] = Group
				[3] = frame_6
				[4] = set
			--]]
			if delta.UserInputType == Enum.UserInputType.MouseButton1 then
				state_table = {
					["IsA"] = nil,
					["Invoke"] = nil,
					["Name"] = Group.Name,
					["Bar"] = frame_6
				}
				local Max_3 = Group
				local AbsolutePosition_2 = frame_6
				local value_9 = delta.Position.X - AbsolutePosition_2.AbsolutePosition.X
				local X = AbsolutePosition_2.AbsoluteSize.X
				AbsolutePosition_2 = value_9 / math.max(X, 1)
				local value_10 = math.clamp(AbsolutePosition_2, 0, 1)
				set(Group.Name, Max_3.Min + (Max_3.Max - Max_3.Min) * value_10)
			end
		end)
		local gui_2 = button_2(frame_5, "+", function() --[[ Line: 212 ]]
			--[[
			Upvalues:
				[1] = set
				[2] = Group
			--]]
			set(Group.Name, Group.Get() + Group.Step)
		end)
		gui_2.AutomaticSize = Enum.AutomaticSize.None
		gui_2.Size = UDim2.fromOffset(24, 24)
		gui_2.Position = UDim2.new(1, -116, 0, 0)
		local TextBox = Instance.new("TextBox")
		TextBox.BackgroundColor3 = color_4
		TextBox.BorderSizePixel = 0
		TextBox.Position = UDim2.new(1, -86, 0, 0)
		TextBox.Size = UDim2.fromOffset(86, 24)
		TextBox.Font = Enum.Font.Code
		TextBox.TextSize = 13
		TextBox.TextColor3 = color
		TextBox.ClearTextOnFocus = false
		TextBox.FocusLost:Connect(function() --[[ Line: 227 ]]
			--[[
			Upvalues:
				[1] = TextBox
				[2] = set
				[3] = Group
				[4] = refreshRow
			--]]
			local flag_2 = tonumber(TextBox.Text)

			if flag_2 then
				set(Group.Name, flag_2)
			else
				refreshRow(Group.Name)
			end
		end)
		TextBox.Parent = frame_5
		frame_4.Parent = frame_2
		entryTable[Group.Name] = {
			["Left"] = nil,
			["Font"] = nil,
			["Value"] = TextBox,
			["Fill"] = frame_7
		}
		refreshRow(Group.Name)
	end
end

local function showGroup(param_9: string) --[[ Line: 242 ]]
	--[[
	Upvalues:
		[1] = entry
		[2] = buildRows
	--]]
	entry = param_9
	buildRows()
end

local function refreshShowing() --[[ Line: 248 ]]
	--[[
	Upvalues:
		[1] = swordHook
		[2] = capturedVar_u_2
		[3] = Body
	--]]
	local Sheathed = swordHook("State")

	if type(Sheathed) == "table" then
		local Name, v_9, Drawing

		if Sheathed.Sheathed then
			local v_10 = math.rad(Sheathed.Hand[1])
			v_9 = math.rad(Sheathed.Hand[2])
			Name = Body.drawPlan(v_10, v_9)
			v_9 = capturedVar_u_2

			if Name.Roll then
				local Name_2 = Name.Name
				Drawing = Name.Roll + 0.5
				Name = string.format("Holding the sheath for: %s, blade turned %d", Name_2, (math.floor(Drawing)))
			else
				local text_3 = "Holding the sheath for: the calm draw"
			end

			v_9.Text = Name
		else
			v_9 = capturedVar_u_2
			Drawing = Sheathed.Drawing or "free"
			v_9.Text = string.format("Blade out (%s)", (tostring(Drawing)))
		end
	else
		capturedVar_u_2.Text = ""
		return
	end
end

local function nearestSetup() --[[ Line: 266 ]]
	--[[
	Upvalues:
		[1] = swordHook
		[2] = Body
	--]]
	local Hand = swordHook("State")
	local amount = 90
	local flag_3

	if type(Hand) == "table" and Hand.Hand then
		local amount_2 = math.rad(Hand.Hand[1])
		local Roll = Body.drawPlan(amount_2, (math.rad(Hand.Hand[2]))).Roll or amount
	end

	local amount_2 = (1 / 0)

	for index_3, Roll_2 in Body.CUT_SETUPS do
		flag_3 = Roll_2.Roll - amount
		Hand = math.abs(flag_3)
		flag_3 = amount_2 - amount

		if Hand >= math.abs(flag_3) then
			continue
		end

		local v_11 = string.format("Set-up %d", Roll_2.Roll)
		local Roll_3 = Roll_2.Roll
	end

	return "Set-up 90"
end

local function freeze(flag_4: boolean) --[[ Line: 282 ]]
	--[[
	Upvalues:
		[1] = UIState
		[2] = frame
		[3] = localPlayer
		[4] = HumanoidRootPart
		[5] = refreshShowing
		[6] = entry
		[7] = nearestSetup
		[8] = buildRows
	--]]
	UIState.Frozen = flag_4
	frame.Visible = flag_4
	local v_12 = localPlayer.Character

	if v_12 then
		v_12 = v_12:FindFirstChild("HumanoidRootPart")
	end

	if flag_4 and v_12 then
		v_12.Anchored = true
		HumanoidRootPart = v_12
	elseif not flag_4 and HumanoidRootPart then
		HumanoidRootPart.Anchored = false
		HumanoidRootPart = nil
	end

	if flag_4 then
		refreshShowing()
		v_12 = entry
		local param_10 = string.match(v_12, "^Set%-up (%d+)$") or string.match(v_12, "^Cut (%d+)$")

		if tonumber(param_10) then
			param_10 = nearestSetup()
		else
			param_10 = entry
		end

		entry = param_10
		buildRows()
	end
end

local function build() --[[ Line: 301 ]]
	--[[
	Upvalues:
		[1] = SwingTuner
		[2] = ScreenScale
		[3] = label
		[4] = color
		[5] = frame
		[6] = color_3
		[7] = label_3
		[8] = capturedVar_u_2
		[9] = color_2
		[10] = flow
		[11] = button_2
		[12] = entry
		[13] = SwordConfig
		[14] = swordHook
		[15] = refreshShowing
		[16] = UIState
		[17] = localPlayer
		[18] = HumanoidRootPart
		[19] = Tunables
		[20] = collection
		[21] = set
		[22] = buildRows
		[23] = frame_2
	--]]
	SwingTuner = Instance.new("ScreenGui")
	SwingTuner.Name = "SwingTuner"
	SwingTuner.ResetOnSpawn = false
	SwingTuner.DisplayOrder = 50
	SwingTuner.IgnoreGuiInset = true
	ScreenScale.apply(SwingTuner)
	label = Instance.new("TextLabel")
	label.BackgroundTransparency = 1
	label.AnchorPoint = Vector2.new(1, 0)
	label.Position = UDim2.new(1, -16, 0, 12)
	label.Size = UDim2.fromOffset(260, 18)
	label.Text = "T  freeze and tune the draw (Studio)"
	label.TextXAlignment = Enum.TextXAlignment.Right
	label.Font = Enum.Font.Gotham
	label.TextSize = 13
	label.TextColor3 = color
	label.TextTransparency = 0.35
	label.Parent = SwingTuner
	frame = Instance.new("ScrollingFrame")
	frame.Visible = false
	frame.AnchorPoint = Vector2.new(1, 0)
	frame.Position = UDim2.new(1, -8, 0, 8)
	frame.Size = UDim2.new(0, 400, 1, -16)
	frame.BackgroundColor3 = color_3
	frame.BackgroundTransparency = 0.08
	frame.BorderSizePixel = 0
	frame.CanvasSize = UDim2.new()
	frame.AutomaticCanvasSize = Enum.AutomaticSize.Y
	frame.ScrollBarThickness = 6
	local uiStyle_4 = Instance.new("UIPadding")
	local uDim_3 = UDim.new(0, 12)
	local uDim_4 = UDim.new(0, 16)
	uiStyle_4.PaddingLeft = uDim_3
	uiStyle_4.PaddingRight = uDim_4
	local uDim_5 = UDim.new(0, 10)
	local uDim_6 = UDim.new(0, 10)
	uiStyle_4.PaddingTop = uDim_5
	uiStyle_4.PaddingBottom = uDim_6
	uiStyle_4.Parent = frame
	local uiStyle_5 = Instance.new("UIListLayout")
	uiStyle_5.Padding = UDim.new(0, 8)
	uiStyle_5.SortOrder = Enum.SortOrder.LayoutOrder
	uiStyle_5.Parent = frame
	frame.Parent = SwingTuner
	local amount_3 = 0

	local function nextOrder(param_11: userdata) --[[ Line: 344 ]]
		--[[
		Upvalues:
			[1] = amount_3
		--]]
		amount_3 = amount_3 + 1
		param_11.LayoutOrder = amount_3
	end

	local v_13 = label_3(frame, "SWING TUNER  ·  frozen  ·  T carries on", 15)
	amount_3 = amount_3 + 1
	v_13.LayoutOrder = amount_3
	capturedVar_u_2 = label_3(frame, "", 13, color_2)
	local v_14 = capturedVar_u_2
	amount_3 = amount_3 + 1
	v_14.LayoutOrder = amount_3
	local v_15 = flow(frame)
	amount_3 = amount_3 + 1
	v_15.LayoutOrder = amount_3
	button_2(v_15, "Aim at this cut", function() --[[ Line: 354 ]]
		--[[
		Upvalues:
			[1] = entry
			[2] = SwordConfig
			[3] = swordHook
			[4] = refreshShowing
		--]]
		local entry_3 = entry
		local v_16 = string.match(entry_3, "^Set%-up (%d+)$") or string.match(entry_3, "^Cut (%d+)$")
		entry_3 = tonumber(v_16)

		if entry_3 then
			local v_17 = 270 - entry_3
			entry_3 = math.rad(v_17)
			local HandRange_2 = SwordConfig.Sheath.HandRange
			local v_18 = HandRange_2 * math.cos(entry_3)
			local v_19 = HandRange_2 * math.sin(entry_3)
			swordHook("Hand", math.deg(v_18), math.deg(v_19), true)
			task.wait(0.3)
			refreshShowing()
		end
	end)
	button_2(v_15, "Draw it (carries on)", function() --[[ Line: 363 ]]
		--[[
		Upvalues:
			[1] = entry
			[2] = UIState
			[3] = frame
			[4] = localPlayer
			[5] = HumanoidRootPart
			[6] = swordHook
		--]]
		local entry_4 = entry
		local v_20 = string.match(entry_4, "^Set%-up (%d+)$") or string.match(entry_4, "^Cut (%d+)$")
		entry_4 = tonumber(v_20) or 90
		UIState.Frozen = false
		frame.Visible = false
		local character = localPlayer.Character

		if character then
			character:FindFirstChild("HumanoidRootPart")
		end

		if HumanoidRootPart then
			HumanoidRootPart.Anchored = false
			HumanoidRootPart = nil
		end

		swordHook("Draw", entry_4, 1)
	end)
	button_2(v_15, "Put the blade away", function() --[[ Line: 368 ]]
		--[[
		Upvalues:
			[1] = UIState
			[2] = frame
			[3] = localPlayer
			[4] = HumanoidRootPart
			[5] = swordHook
		--]]
		UIState.Frozen = false
		frame.Visible = false
		local character_2 = localPlayer.Character

		if character_2 then
			character_2:FindFirstChild("HumanoidRootPart")
		end

		if HumanoidRootPart then
			HumanoidRootPart.Anchored = false
			HumanoidRootPart = nil
		end

		swordHook("Sheathe")
	end)
	button_2(v_15, "Reset this group", function() --[[ Line: 372 ]]
		--[[
		Upvalues:
			[1] = Tunables
			[2] = entry
			[3] = collection
			[4] = set
		--]]
		for index_4, Group_2 in Tunables.list() do
			if Group_2.Group ~= entry or not collection[Group_2.Name] then
				continue
			end

			set(Group_2.Name, collection[Group_2.Name])
		end
	end)
	button_2(v_15, "Reset everything", function() --[[ Line: 379 ]]
		--[[
		Upvalues:
			[1] = collection
			[2] = set
		--]]
		for index_5, collection_2 in collection do
			set(index_5, collection_2)
		end
	end)
	local v_21 = label_3(frame, "Sliders", 14)
	amount_3 = amount_3 + 1
	v_21.LayoutOrder = amount_3
	local v_22 = flow(frame)
	amount_3 = amount_3 + 1
	v_22.LayoutOrder = amount_3

	for index_6, entry_5 in Tunables.groups() do
		button_2(v_22, entry_5, function() --[[ Line: 389 ]]
			--[[
			Upvalues:
				[1] = entry_5
				[2] = entry
				[3] = buildRows
			--]]
			entry = entry_5
			buildRows()
		end)
	end

	frame_2 = Instance.new("Frame")
	frame_2.BackgroundTransparency = 1
	frame_2.Size = UDim2.new(1, 0, 0, 0)
	frame_2.AutomaticSize = Enum.AutomaticSize.Y
	local uiStyle_6 = Instance.new("UIListLayout")
	uiStyle_6.Padding = UDim.new(0, 8)
	uiStyle_6.SortOrder = Enum.SortOrder.LayoutOrder
	uiStyle_6.Parent = frame_2
	local frame_8 = frame_2
	amount_3 = amount_3 + 1
	frame_8.LayoutOrder = amount_3
	frame_2.Parent = frame
	local v_23 = label_3(frame, "Changes are kept for the next playtest by the Swing Lab plugin (tools/SwingLab).", 12, color_2)
	amount_3 = amount_3 + 1
	v_23.LayoutOrder = amount_3
	SwingTuner.Parent = localPlayer:WaitForChild("PlayerGui")
end

local function start() --[[ Line: 410 ]]
	--[[
	Upvalues:
		[1] = RunService
		[2] = Tunables
		[3] = collection
		[4] = build
		[5] = localPlayer
		[6] = label
		[7] = UIState
		[8] = UserInputService
		[9] = freeze
		[10] = state_table
		[11] = set
		[12] = frame
		[13] = HumanoidRootPart
		[14] = ReplicatedStorage
		[15] = SwingTune
		[16] = refreshRow
	--]]
	if RunService:IsStudio() then
		for index_7, Name_3 in Tunables.list() do
			collection[Name_3.Name] = Name_3.Get()
		end

		build()
		RunService.RenderStepped:Connect(function() --[[ Line: 419 ]]
			--[[
			Upvalues:
				[1] = localPlayer
				[2] = label
				[3] = UIState
			--]]
			local v_24 = localPlayer.Character

			if v_24 then
				v_24 = localPlayer.Character:FindFirstChildOfClass("Humanoid")
			end

			local label_4 = label
			local flag_5 = not UIState.Frozen

			if flag_5 then
				if v_24 == nil then
					flag_5 = false
				else
					flag_5 = v_24.Health > 0
				end
			end

			label_4.Visible = flag_5
		end)
		UserInputService.InputBegan:Connect(function(input, param_12) --[[ Line: 424 ]]
			--[[
			Upvalues:
				[1] = UserInputService
				[2] = UIState
				[3] = freeze
			--]]
			if input.KeyCode == Enum.KeyCode.T and not (UserInputService:GetFocusedTextBox() or (UIState.MenuOpen or UIState.Forging)) then
				freeze(not UIState.Frozen)
			end
		end)
		UserInputService.InputChanged:Connect(function(delta_2) --[[ Line: 429 ]]
			--[[
			Upvalues:
				[1] = state_table
				[2] = Tunables
				[3] = set
			--]]
			local NameTable = state_table
			local Max_4 = NameTable and (delta_2.UserInputType == Enum.UserInputType.MouseMovement and Tunables.get(NameTable.Name))

			if Max_4 then
				local Name_4 = NameTable.Name
				local Bar = NameTable.Bar
				NameTable = delta_2.Position.X - Bar.AbsolutePosition.X
				local v_25 = NameTable / math.max(Bar.AbsoluteSize.X, 1)
				local value_11 = math.clamp(v_25, 0, 1)
				set(Name_4, Max_4.Min + (Max_4.Max - Max_4.Min) * value_11)
			end
		end)
		UserInputService.InputEnded:Connect(function(input_2) --[[ Line: 438 ]]
			--[[
			Upvalues:
				[1] = state_table
			--]]
			if input_2.UserInputType == Enum.UserInputType.MouseButton1 then
				state_table = nil
			end
		end)
		localPlayer.CharacterAdded:Connect(function() --[[ Line: 443 ]]
			--[[
			Upvalues:
				[1] = UIState
				[2] = frame
				[3] = localPlayer
				[4] = HumanoidRootPart
			--]]
			if UIState.Frozen then
				UIState.Frozen = false
				frame.Visible = false
				local character_3 = localPlayer.Character

				if character_3 then
					character_3:FindFirstChild("HumanoidRootPart")
				end

				if HumanoidRootPart then
					HumanoidRootPart.Anchored = false
					HumanoidRootPart = nil
				end
			end
		end)
		task.spawn(function() --[[ Line: 450 ]]
			--[[
			Upvalues:
				[1] = ReplicatedStorage
				[2] = SwingTune
				[3] = Tunables
				[4] = refreshRow
			--]]
			local SwingTune_2 = ReplicatedStorage:WaitForChild("SwingTune", 60)
			local SwingTuning = ReplicatedStorage:WaitForChild("SwingTuning", 60)

			if SwingTune_2 and SwingTune_2:IsA("RemoteEvent") then
				SwingTune = SwingTune_2
			end

			if SwingTuning then
				for index_8, entry_6 in SwingTuning:GetAttributes() do
					Tunables.apply(index_8, entry_6)
				end

				SwingTuning.AttributeChanged:Connect(function(attribute) --[[ Line: 460 ]]
					--[[
					Upvalues:
						[1] = SwingTuning
						[2] = Tunables
						[3] = refreshRow
					--]]
					local flag_6 = SwingTuning:GetAttribute(attribute)

					if type(flag_6) == "number" then
						Tunables.apply(attribute, flag_6)
						refreshRow(attribute)
					end
				end)
			end
		end)
	end
end
v_1.start = start

return v_1
