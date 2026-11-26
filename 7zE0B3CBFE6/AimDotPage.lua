-- [[ game.StarterPlayer.StarterPlayerScripts.Client.AimDotPage ]]
-- Decompiled with x2125.xyz
local ReplicatedStorage = game:GetService("ReplicatedStorage")
local RunService = game:GetService("RunService")
local Shared = ReplicatedStorage:WaitForChild("Shared")
local Lang = require(Shared.Lang)
local SavedSettings = require(Shared.SavedSettings)
local ColourWheel = require(script.Parent.ColourWheel)
local Language = require(script.Parent.Language)
local NewDots = require(script.Parent.NewDots)
local UIState = require(script.Parent.UIState)
local mark = Lang.mark
local t = Language.t
local v_1 = {}
local color = Color3.fromRGB(24, 22, 20)
local config = {
	["UICorner"] = nil,
	["UDim"] = nil,
	["AimDotColour"] = {
		["Parent"] = "Default",
		["Enum"] = nil,
		["Start"] = { 0, 0.85, 0.95 }
	},
	["AimDotOutline"] = {
		["Parent"] = "Off",
		["Enum"] = nil,
		["Start"] = { 0, 0, 0 }
	}
}
local entry = {}
local flag = "AimDotColour"
local flag_2 = nil

local function hexOf(H) --[[ Line: 99 ]]
	--[[
	Upvalues:
		[1] = SavedSettings
	--]]
	return SavedSettings.hexOf(Color3.fromHSV(H.H, H.S, H.V))
end

local function pickOf(param: string) --[[ Line: 106 ]]
	--[[
	Upvalues:
		[1] = entry
		[2] = UIState
		[3] = SavedSettings
		[4] = config
	--]]
	local H_2 = entry[param]
	local Start = UIState.Settings[param]
	local state_table = SavedSettings.colourOf(Start)

	if not state_table or H_2 and SavedSettings.hexOf(Color3.fromHSV(H_2.H, H_2.S, H_2.V)) == Start then
		if H_2 == nil then
			Start = config[param].Start
			local stateTableState = {
				["V"] = nil,
				["Settings"] = nil,
				["colourOf"] = nil,
				["H"] = Start[1],
				["S"] = Start[2],
				["V"] = Start[3]
			}
			entry[param] = stateTableState
		end

		return H_2
	end

	local v_2
	H_2, Start, v_2 = state_table:ToHSV()
	state_table = {
		["V"] = nil,
		["Settings"] = nil,
		["colourOf"] = nil,
		["H"] = H_2,
		["S"] = Start,
		["V"] = v_2
	}
	entry[param] = state_table
	return state_table
end

local function inUse(param_2: string) --[[ Line: 122 ]]
	--[[
	Upvalues:
		[1] = SavedSettings
		[2] = UIState
	--]]
	return SavedSettings.colourOf(UIState.Settings[param_2]) ~= nil
end

local function write(param_3: string, param_4) --[[ Line: 128 ]]
	--[[
	Upvalues:
		[1] = entry
		[2] = UIState
		[3] = hexOf
	--]]
	entry[param_3] = param_4
	UIState.set(param_3, hexOf(param_4))
end

local function redraw() --[[ Line: 133 ]]
	--[[
	Upvalues:
		[1] = flag_2
	--]]
	if flag_2 then
		flag_2()
	end
end

local function swatch(param_5: userdata, param_6: number, color_2: userdata) --[[ Line: 140 ]]
	local frame = Instance.new("Frame")
	frame.Size = UDim2.fromOffset(param_6, param_6)
	frame.BorderSizePixel = 0
	local uiStyle = Instance.new("UICorner")
	uiStyle.CornerRadius = UDim.new(1, 0)
	uiStyle.Parent = frame
	uiStyle = Instance.new("UIStroke")
	uiStyle.ApplyStrokeMode = Enum.ApplyStrokeMode.Border
	uiStyle.Color = color_2
	uiStyle.Thickness = 1
	uiStyle.Parent = frame
	frame.Parent = param_5
	return frame
end

local function disc(param_7: userdata, param_8: string, param_9: number, param_10: number) --[[ Line: 156 ]]
	local frame_2 = Instance.new("Frame")
	frame_2.Name = param_8
	frame_2.AnchorPoint = Vector2.new(0.5, 0.5)
	frame_2.Size = UDim2.fromOffset(param_9, param_9)
	frame_2.BorderSizePixel = 0
	frame_2.ZIndex = param_10
	local uiStyle_2 = Instance.new("UICorner")
	uiStyle_2.CornerRadius = UDim.new(1, 0)
	uiStyle_2.Parent = frame_2
	frame_2.Parent = param_7
	return frame_2
end

local function build(self) --[[ Line: 170 ]]
	--[[
	Upvalues:
		[1] = mark
		[2] = UIState
		[3] = Language
		[4] = NewDots
		[5] = swatch
		[6] = SavedSettings
		[7] = config
		[8] = flag
		[9] = pickOf
		[10] = entry
		[11] = hexOf
		[12] = flag_2
		[13] = ColourWheel
		[14] = disc
		[15] = t
		[16] = color
		[17] = redraw
		[18] = RunService
		[19] = ReplicatedStorage
	--]]
	local Visible, capturedVar_u_3 = self.Subpage("AimDot", mark("AIM DOT"), 10)
	local callback = self.Toggle(capturedVar_u_3, mark("AIM DOT"), 1, UIState.Settings.AimDot, function(param_11) --[[ Line: 174 ]]
		--[[
		Upvalues:
			[1] = UIState
		--]]
		UIState.set("AimDot", param_11)
	end)

	local function colourRow(param_12: string, param_13: number, capCallback: (...any) -> ...any) --[[ Line: 180 ]]
		--[[
		Upvalues:
			[1] = self
			[2] = Language
			[3] = NewDots
			[4] = swatch
			[5] = capturedVar_u_3
		--]]
		local frame_3 = Instance.new("Frame")
		frame_3.Name = param_12
		frame_3.BackgroundTransparency = 1
		frame_3.Size = UDim2.fromOffset(480, 30)
		frame_3.LayoutOrder = param_13
		local v_4 = self.Text(frame_3, "", 15, self.Bold, self.Ink)
		v_4.Position = UDim2.fromOffset(0, 6)
		Language.bind(v_4, param_12)
		local capturedVar_u_5 = self.RowDot(v_4, param_12)
		local Value = Instance.new("Frame")
		Value.Name = "Value"
		Value.BackgroundTransparency = 1
		Value.Position = UDim2.fromOffset(250, 0)
		Value.Size = UDim2.fromOffset(230, 30)
		local uiStyle_3 = Instance.new("UIListLayout")
		uiStyle_3.FillDirection = Enum.FillDirection.Horizontal
		uiStyle_3.VerticalAlignment = Enum.VerticalAlignment.Center
		uiStyle_3.SortOrder = Enum.SortOrder.LayoutOrder
		uiStyle_3.Padding = UDim.new(0, 10)
		uiStyle_3.Parent = Value
		local Choice = Instance.new("TextButton")
		Choice.Name = "Choice"
		Choice.BackgroundTransparency = 1
		Choice.AutoButtonColor = false
		Choice.AutomaticSize = Enum.AutomaticSize.X
		Choice.Size = UDim2.fromOffset(0, 30)
		Choice.FontFace = self.Regular
		Choice.TextSize = 15
		Choice.TextXAlignment = Enum.TextXAlignment.Left
		Choice.TextColor3 = self.Ink
		Choice.LayoutOrder = 1
		Choice.Activated:Connect(function() --[[ Line: 212 ]]
			--[[
			Upvalues:
				[1] = NewDots
				[2] = capturedVar_u_5
				[3] = capCallback
			--]]
			NewDots.seen(capturedVar_u_5)
			capCallback()
		end)
		Choice.Parent = Value
		local Swatch = swatch(Value, 14, self.Ink)
		Swatch.Name = "Swatch"
		Swatch.LayoutOrder = 2
		Value.Parent = frame_3
		frame_3.Parent = capturedVar_u_3
		return Choice, Swatch
	end

	local function flip(flag_3: string) --[[ Line: 224 ]]
		--[[
		Upvalues:
			[1] = SavedSettings
			[2] = UIState
			[3] = config
			[4] = flag
			[5] = pickOf
			[6] = entry
			[7] = hexOf
			[8] = flag_2
		--]]
		if SavedSettings.colourOf(UIState.Settings[flag_3]) ~= nil then
			UIState.set(flag_3, config[flag_3].Off)
		else
			flag = flag_3
			local v_6 = pickOf(flag_3)
			entry[flag_3] = v_6
			UIState.set(flag_3, hexOf(v_6))
		end

		if flag_2 then
			flag_2()
		end
	end

	local text, gui_2 = colourRow(mark("COLOUR"), 2, function() --[[ Line: 233 ]]
		--[[
		Upvalues:
			[1] = SavedSettings
			[2] = UIState
			[3] = config
			[4] = flag
			[5] = pickOf
			[6] = entry
			[7] = hexOf
			[8] = flag_2
		--]]
		if SavedSettings.colourOf(UIState.Settings.AimDotColour) ~= nil then
			UIState.set("AimDotColour", config.AimDotColour.Off)
		else
			flag = "AimDotColour"
			local v_7 = pickOf("AimDotColour")
			entry.AimDotColour = v_7
			UIState.set("AimDotColour", hexOf(v_7))
		end

		if flag_2 then
			flag_2()
		end
	end)
	local text_2, gui_3 = colourRow(mark("OUTLINE"), 3, function() --[[ Line: 236 ]]
		--[[
		Upvalues:
			[1] = SavedSettings
			[2] = UIState
			[3] = config
			[4] = flag
			[5] = pickOf
			[6] = entry
			[7] = hexOf
			[8] = flag_2
		--]]
		if SavedSettings.colourOf(UIState.Settings.AimDotOutline) ~= nil then
			UIState.set("AimDotOutline", config.AimDotOutline.Off)
		else
			flag = "AimDotOutline"
			local v_9 = pickOf("AimDotOutline")
			entry.AimDotOutline = v_9
			UIState.set("AimDotOutline", hexOf(v_9))
		end

		if flag_2 then
			flag_2()
		end
	end)
	local Tabs = Instance.new("Frame")
	Tabs.Name = "Tabs"
	Tabs.BackgroundTransparency = 1
	Tabs.Size = UDim2.fromOffset(380, 30)
	Tabs.LayoutOrder = 4
	local uiStyle_4 = Instance.new("UIListLayout")
	uiStyle_4.FillDirection = Enum.FillDirection.Horizontal
	uiStyle_4.SortOrder = Enum.SortOrder.LayoutOrder
	uiStyle_4.Padding = UDim.new(0, 28)
	uiStyle_4.Parent = Tabs
	local collection = {}

	for index, Label in {
		{
			["Color"] = "AimDotColour",
			["swatch"] = nil,
			["set"] = "Dot",
			["Label"] = mark("DOT")
		},
		{
			["Color"] = "AimDotOutline",
			["swatch"] = nil,
			["set"] = "Outline",
			["Label"] = mark("OUTLINE")
		}
	} do
		local button = Instance.new("TextButton")
		button.Name = Label.Name
		button.BackgroundTransparency = 1
		button.AutoButtonColor = false
		button.AutomaticSize = Enum.AutomaticSize.X
		button.Size = UDim2.fromOffset(0, 30)
		button.FontFace = self.Bold
		button.TextSize = 15
		button.TextXAlignment = Enum.TextXAlignment.Left
		button.LayoutOrder = index
		Language.bind(button, Label.Label)
		local Line = Instance.new("Frame")
		Line.Name = "Line"
		Line.BackgroundColor3 = self.Ink
		Line.BorderSizePixel = 0
		Line.Position = UDim2.fromOffset(0, 26)
		Line.Size = UDim2.new(1, 0, 0, 1)
		Line.Parent = button
		button.Activated:Connect(function() --[[ Line: 271 ]]
			--[[
			Upvalues:
				[1] = flag
				[2] = Label
				[3] = flag_2
			--]]
			local Key = Label.Key

			if flag_2 then
				flag_2()
			end
		end)
		button.Parent = Tabs
		local stateTableData = {
			["Color"] = nil,
			["AutoButtonColor"] = nil,
			["FillDirection"] = nil,
			["Key"] = Label.Key,
			["Button"] = button,
			["Line"] = Line
		}
		table.insert(collection, stateTableData)
	end

	Tabs.Parent = capturedVar_u_3
	local Picker = Instance.new("Frame")
	Picker.Name = "Picker"
	Picker.BackgroundTransparency = 1
	Picker.Size = UDim2.fromOffset(380, 180)
	Picker.LayoutOrder = 5
	local pressAt = ColourWheel.wheel(Picker, 170, function(param_14: number, param_15: number) --[[ Line: 286 ]]
		--[[
		Upvalues:
			[1] = pickOf
			[2] = flag
			[3] = entry
			[4] = UIState
			[5] = hexOf
			[6] = flag_2
		--]]
		local V = pickOf(flag)
		V.H = param_14
		V.S = param_15

		if V.V < 0.05 then
			V.V = 1
		end

		entry[v_22] = V
		UIState.set(flag, hexOf(V))

		if flag_2 then
			flag_2()
		end
	end)
	pressAt.Frame.Position = UDim2.fromOffset(0, 5)
	local v_11 = UDim2.fromOffset(268, 90)
	local gui = disc(Picker, "PreviewOutline", 36, 1)
	gui.Position = v_11
	local capturedVar_u_12 = disc(Picker, "PreviewDot", 27, 2)
	capturedVar_u_12.Position = v_11
	Picker.Parent = capturedVar_u_3
	local BRIGHTNESS = Instance.new("Frame")
	BRIGHTNESS.Name = "BRIGHTNESS"
	BRIGHTNESS.BackgroundTransparency = 1
	BRIGHTNESS.Size = UDim2.fromOffset(380, 44)
	BRIGHTNESS.LayoutOrder = 6
	local v_13 = self.Text(BRIGHTNESS, "", 15, self.Bold, self.Ink)
	Language.bind(v_13, mark("BRIGHTNESS"))
	local capturedVar_u_14 = self.RowDot(v_13, mark("BRIGHTNESS"))
	local Shown = self.Text(BRIGHTNESS, "", 15, self.Regular, self.Soft)
	Shown.Name = "Shown"
	Shown.Position = UDim2.fromOffset(250, 24)
	local pressAt_2 = ColourWheel.bar(BRIGHTNESS, 230, function(param_16: number) --[[ Line: 315 ]]
		--[[
		Upvalues:
			[1] = NewDots
			[2] = capturedVar_u_14
			[3] = pickOf
			[4] = flag
			[5] = entry
			[6] = UIState
			[7] = hexOf
			[8] = flag_2
		--]]
		NewDots.seen(capturedVar_u_14)
		local v_15 = pickOf(flag)
		v_15.V = param_16
		entry[v_23] = v_15
		UIState.set(flag, hexOf(v_15))

		if flag_2 then
			flag_2()
		end
	end)
	pressAt_2.Frame.Position = UDim2.fromOffset(0, 22)
	BRIGHTNESS.Parent = capturedVar_u_3
	self.Item(capturedVar_u_3, mark("BACK"), 99, function() --[[ Line: 325 ]]
		--[[
		Upvalues:
			[1] = self
		--]]
		self.Show("Interface")
	end)

	flag_2 = function() --[[ Line: 329 ]]
		--[[
		Upvalues:
			[1] = callback
			[2] = AimDotOutline
			[3] = SavedSettings
			[4] = UIState
			[5] = pickOf
			[6] = text
			[7] = t
			[8] = gui_2
			[9] = text_2
			[10] = self
			[11] = gui_3
			[12] = collection
			[13] = flag
			[14] = pressAt
			[15] = pressAt_2
			[16] = Shown
			[17] = capturedVar_u_12
			[18] = color
			[19] = gui
		--]]
		callback(AimDotOutline.AimDot)
		local flag_4 = SavedSettings.colourOf(UIState.Settings.AimDotColour) ~= nil
		local flag_5 = SavedSettings.colourOf(UIState.Settings.AimDotOutline) ~= nil
		local color_3 = pickOf("AimDotColour")
		local v_16 = pickOf("AimDotOutline")
		local color_4 = Color3.fromHSV(color_3.H, color_3.S, color_3.V)
		color_3 = Color3.fromHSV(v_16.H, v_16.S, v_16.V)
		v_16 = text

		if flag_4 then
			local label = t("CUSTOM")
		else
			local label = t("DEFAULT")
		end

		v_16.Text = label
		gui_2.Visible = flag_4
		gui_2.BackgroundColor3 = color_4
		local label = text_2

		if flag_5 then
			v_16 = t("ON")
		else
			v_16 = t("OFF")
		end

		label.Text = v_16
		label = text_2

		if flag_5 then
			v_16 = self.Ink
		else
			v_16 = self.Soft
		end

		label.TextColor3 = v_16
		gui_3.Visible = flag_5
		gui_3.BackgroundColor3 = color_3

		for index_2, collection_2 in collection do
			label = collection_2.Key == flag
			v_16 = collection_2.Button

			if label then
				local v_19 = self.Ink
			else
				local v_19 = self.Soft
			end

			v_16.TextColor3 = v_19
			collection_2.Line.Visible = label
		end

		label = pickOf(flag)
		local v_19 = flag
		v_16 = SavedSettings.colourOf(UIState.Settings[v_19]) ~= nil
		pressAt.set(label.H, label.S, label.V, not v_16)
		pressAt_2.set(label.H, label.S, label.V, not v_16)
		v_19 = Shown

		if v_16 then
			local v_20 = label.V * 100 + 0.5
			label = string.format("%d%%", (math.floor(v_20)))
		else
			label = ""
		end

		v_19.Text = label
		v_19 = capturedVar_u_12

		if not flag_4 then
			color_4 = color
		end

		v_19.BackgroundColor3 = color_4
		gui.Visible = flag_5
		gui.BackgroundColor3 = color_3
	end

	flag_2()
	Language.changed(redraw)
	UIState.changed(function(flag_6: string) --[[ Line: 358 ]]
		--[[
		Upvalues:
			[1] = config
			[2] = flag_2
		--]]
		if (flag_6 == "AimDot" or config[flag_6]) and flag_2 then
			flag_2()
		end
	end)
	Visible:GetPropertyChangedSignal("Visible"):Connect(function() --[[ Line: 364 ]]
		--[[
		Upvalues:
			[1] = Visible
			[2] = pressAt
			[3] = flag_2
		--]]
		if Visible.Visible then
			pressAt.show()

			if flag_2 then
				flag_2()
			end
		end
	end)

	if RunService:IsStudio() and RunService:IsRunning() then
		local StudioAimDotInput = Instance.new("BindableFunction")
		StudioAimDotInput.Name = "StudioAimDotInput"

		local function getStateTable(self_2: string, flag_7, value, value_2) --[[ Line: 374 ]]
			--[[
			Upvalues:
				[1] = flag
				[2] = flag_2
				[3] = SavedSettings
				[4] = UIState
				[5] = config
				[6] = pickOf
				[7] = entry
				[8] = hexOf
				[9] = pressAt
				[10] = pressAt_2
				[11] = ColourWheel
				[12] = AimDotOutline
				[13] = text
				[14] = text_2
				[15] = Shown
			--]]
			if self_2 == "Tab" then
				local v_21 = flag_7 == "Outline" and "AimDotOutline" or "AimDotColour"

				if flag_2 then
					flag_2()
				end
			elseif self_2 == "Click" then
				local stateTableTable = flag_7 == "Outline" and "AimDotOutline" or "AimDotColour"

				if SavedSettings.colourOf(UIState.Settings[stateTableTable]) ~= nil then
					UIState.set(stateTableTable, config[stateTableTable].Off)
				else
					flag = stateTableTable
					local plain = pickOf(stateTableTable)
					entry[stateTableTable] = plain
					UIState.set(stateTableTable, hexOf(plain))
				end

				if flag_2 then
					flag_2()
				end
			elseif self_2 == "Point" and flag_7 == "Wheel" then
				pressAt.show()
				local plain = pressAt.Frame
				pressAt.pressAt(plain.AbsolutePosition + plain.AbsoluteSize * Vector2.new(value, value_2))
			elseif self_2 == "Point" and flag_7 == "Bar" then
				local plain = pressAt_2.Frame
				pressAt_2.pressAt(plain.AbsolutePosition + plain.AbsoluteSize * Vector2.new(value, 0.5))
			elseif self_2 == "Square" then
				ColourWheel.useSquare(flag_7 == true)

				if flag_2 then
					flag_2()
				end
			end

			local function plain(H_3) --[[ Line: 391 ]]
				return { H_3.H, H_3.S, H_3.V }
			end

			local state_table_2 = {
				nil,
				["UDim"] = nil,
				["CornerRadius"] = nil,
				["Parent"] = nil,
				["hexOf"] = nil,
				["UIStroke"] = nil,
				["Enum"] = nil,
				["Start"] = nil,
				["UDim2"] = nil,
				["Tab"] = flag == "AimDotOutline" and "Outline" or "Dot",
				["Shape"] = pressAt.state().Shape,
				["AimDot"] = AimDotOutline.AimDot,
				["Colour"] = AimDotOutline.AimDotColour,
				["Outline"] = AimDotOutline.AimDotOutline
			}
			local stateTableTable = {
				["Border"] = nil,
				["hexOf"] = nil
			}
			local H_4 = pickOf("AimDotColour")
			stateTableTable.Dot = { H_4.H, H_4.S, H_4.V }
			H_4 = pickOf("AimDotOutline")
			stateTableTable.Outline = { H_4.H, H_4.S, H_4.V }
			state_table_2.Picks = stateTableTable
			state_table_2.Words = {
				["Parent"] = nil,
				["hexOf"] = nil,
				["AnchorPoint"] = nil,
				["Colour"] = text.Text,
				["Outline"] = text_2.Text,
				["Brightness"] = Shown.Text
			}
			state_table_2.Wheel = pressAt.state()
			state_table_2.Bar = pressAt_2.state()
			return state_table_2
		end
		StudioAimDotInput.OnInvoke = getStateTable

		StudioAimDotInput.Parent = ReplicatedStorage
	end

	return Visible
end
v_1.build = build

local function refresh() --[[ Line: 413 ]]
	--[[
	Upvalues:
		[1] = flag_2
	--]]
	if flag_2 then
		flag_2()
	end
end
v_1.refresh = refresh

return v_1
