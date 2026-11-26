-- [[ game.StarterPlayer.StarterPlayerScripts.Client.Tutorial ]]
-- Decompiled with x2125.xyz
local Players = game:GetService("Players")
local ProximityPromptService = game:GetService("ProximityPromptService")
local ReplicatedStorage = game:GetService("ReplicatedStorage")
local RunService = game:GetService("RunService")
local SoundService = game:GetService("SoundService")
local TextService = game:GetService("TextService")
local TweenService = game:GetService("TweenService")
local UserInputService = game:GetService("UserInputService")
local Shared = ReplicatedStorage:WaitForChild("Shared")
local Controls = require(Shared.Controls)
local DojoLayout = require(Shared.DojoLayout)
local Lang = require(Shared.Lang)
local Tutorial = require(Shared.Tutorial)
local SwordConfig = require(Shared.SwordConfig)
local Ambience = require(script.Parent.Ambience)
local CameraLock = require(script.Parent.CameraLock)
local DayNight = require(script.Parent.DayNight)
local DojoBooks = require(script.Parent.DojoBooks)
local Hud = require(script.Parent.Hud)
local InputMode = require(script.Parent.InputMode)
local PadGlyph = require(script.Parent.PadGlyph)
local Keybinds = require(script.Parent.Keybinds)
local Language = require(script.Parent.Language)
local Loading = require(script.Parent.Loading)
local Menu = require(script.Parent.Menu)
local NotePaper = require(script.Parent.NotePaper)
local PointerHand = require(script.Parent.PointerHand)
local ScreenScale = require(script.Parent.ScreenScale)
local Sounds = require(script.Parent.Sounds)
local SwordController = require(script.Parent.SwordController)
local TouchLook = require(script.Parent.TouchLook)
local UIState = require(script.Parent.UIState)
local Weather = require(script.Parent.Weather)
local t = Language.t
local mark = Lang.mark
local spaced = Language.spaced
local Steps = Tutorial.Steps
local Sounds_2 = SwordConfig.Sounds
local capturedVar_u_1 = mark("Use a mouse, not a trackpad. To change mouse speed: **{Menu}** → Settings → Controls → Sensitivity.")
local capturedVar_u_2 = mark("Steer with the right thumb. To change steering speed: **MENU** → Settings → Controls → Sensitivity.")
local vector2 = Vector2.new(220, 160)
local state_table = {
	["outline"] = 1.4,
	["Create"] = 1,
	["fadeTo"] = 1.1,
	["Humanoid"] = 1.1,
	["FindFirstChildOfClass"] = 1,
	["Health"] = 1.1,
	["HumanoidRootPart"] = 1.1
}
local entry = { 0.15, 0.6 }
local stateTableState = {
	["Vector2"] = nil,
	["AnchorPoint"] = nil,
	["fromOffset"] = nil,
	["X"] = nil,
	["Left"] = Vector2.new(-1, 0),
	["Right"] = Vector2.new(1, 0),
	["Up"] = Vector2.new(0, -1),
	["Down"] = Vector2.new(0, 1)
}
local vector2_2 = Vector2.new(vector2.X / 2, 70)
local vector2_3 = Vector2.new(vector2.X / 2 - 16, vector2.Y / 2)
local vector2_4 = Vector2.new(vector2.X / 2, 64)
local vector2_5 = Vector2.new(vector2.X / 2 - 16, 64)
local stateTableData = {
	["UDim"] = 0.5,
	["Top"] = 7,
	["Height"] = 2.5,
	["sqrt"] = nil,
	["Ripple"] = Vector2.new(16, 34)
}
local stateTableTable = {
	["mousePieces"] = 70,
	["mouseHalfWidth"] = 36,
	["ClipsDescendants"] = 46,
	["Height"] = 2.5,
	["Visible"] = -7,
	["fromScale"] = -22,
	["cos"] = nil,
	["sin"] = 12,
	["Wheel"] = Vector2.new(6, 13)
}
local collection = {
	{
		["Mouse"] = -14,
		["RightButton"] = -12,
		["WheelY"] = 8
	},
	{
		["Mouse"] = 0,
		["RightButton"] = nil,
		["WheelY"] = 0
	},
	{
		["Mouse"] = 14,
		["RightButton"] = 12,
		["WheelY"] = 8
	}
}
local font = Font.new("rbxasset://fonts/families/JosefinSans.json", Enum.FontWeight.Light)
local font_2 = Font.new("rbxasset://fonts/families/JosefinSans.json", Enum.FontWeight.Regular)
local font_3 = Font.new("rbxasset://fonts/families/JosefinSans.json", Enum.FontWeight.SemiBold)
local font_4 = Enum.Font.GothamMedium
local font_5 = Enum.Font.GothamBold
local color = Color3.fromRGB(241, 234, 216)
local color_2 = Color3.fromRGB(26, 24, 22)
local color_3 = Color3.fromRGB(96, 92, 86)
local color_4 = Color3.fromRGB(188, 34, 40)
local color_5 = Color3.fromRGB(150, 30, 34)
local color_6 = Color3.fromRGB(26, 24, 22)
local color_7 = Color3.fromRGB(96, 92, 86)
local color_8 = Color3.fromRGB(241, 234, 216)
local color_9 = Color3.fromRGB(252, 249, 242)
local color_10 = Color3.fromRGB(214, 205, 184)
local color_11 = Color3.fromRGB(90, 86, 80)
local localPlayer = Players.LocalPlayer
local closeBookTable = {}
local Tutorial_2 = nil
local flag = false
local TutorialMusic = nil
local flag_2 = false
local text = nil
local flag_3 = nil
local param = nil
local Tutorial_3 = nil
local Task = nil
local capturedVar_u_3 = nil
local label = nil
local gui = nil
local Guide = nil
local Drawing = nil
local Phases = nil
local capturedVar_u_4 = nil
local label_2 = nil
local text_2 = nil
local Accent = nil
local amount = 0
local TutorialStep = -1
local param_2 = -1
local flag_4 = nil
local uiStyle = nil
local MouseTip = nil
local param_3 = nil
local param_4 = nil
local param_5 = nil
local Skip = nil
local Words = nil
local Key = nil
local uiStyle_2 = nil
local MenuHint = nil
local Key_2 = nil
local Done = nil
local flag_5 = nil
local frame = nil
local DojoBook = nil
local Page = nil
local gui_2 = nil
local flag_6 = nil
local label_3 = nil
local label_4 = nil
local label_5 = nil
local capturedVar_u_5 = nil
local capturedVar_u_6 = nil
local capturedVar_u_7 = nil
local capturedVar_u_8 = nil
local frame_2 = nil
local Measure = nil
local TopicTable = nil
local amount_2 = 0
local state_table_2 = nil

local function label_7(param_6: userdata, text_3: string, param_7: number, textColor: UDim, flag_7) --[[ Line: 375 ]]
	local label_6 = Instance.new("TextLabel")
	label_6.BackgroundTransparency = 1
	label_6.Text = text_3
	label_6.TextSize = param_7
	label_6.TextColor3 = textColor

	if typeof(flag_7) == "Font" then
		label_6.FontFace = flag_7
	else
		label_6.Font = flag_7
	end

	label_6.TextXAlignment = Enum.TextXAlignment.Left
	label_6.TextWrapped = true
	label_6.RichText = true
	label_6.AutomaticSize = Enum.AutomaticSize.Y
	label_6.Size = UDim2.new(1, 0, 0, 0)
	label_6.Parent = param_6
	return label_6
end

local capturedVar_u_9 = "<font color=\"#" .. color_4:ToHex() .. "\"><b>%1</b></font>"

local function rich(param_8: string) --[[ Line: 400 ]]
	--[[
	Upvalues:
		[1] = Keybinds
		[2] = t
		[3] = capturedVar_u_9
	--]]
	return string.gsub(Keybinds.fill(t(param_8)), "%*%*(.-)%*%*", capturedVar_u_9)
end

local function keyed(flag_8: string) --[[ Line: 407 ]]
	--[[
	Upvalues:
		[1] = t
		[2] = Controls
		[3] = Keybinds
	--]]
	if flag_8 == "STICK" then
		return flag_8
	else
		return string.gsub(t(flag_8), "{(%w+)}", function(flag_9: string) --[[ Line: 411 ]]
			--[[
			Upvalues:
				[1] = Controls
				[2] = Keybinds
			--]]
			if Controls.action(flag_9) then
				return string.upper(Keybinds.label(flag_9))
			else
				return nil
			end
		end)
	end
end

local function keyedList(param_9) --[[ Line: 419 ]]
	--[[
	Upvalues:
		[1] = t
		[2] = Controls
		[3] = Keybinds
	--]]
	local v_10 = {}

	for index, entry_2 in param_9 or {} do
		if entry_2 ~= "STICK" then
			local entry_2 = string.gsub(t(entry_2), "{(%w+)}", function(flag_10: string) --[[ Line: 411 ]]
				--[[
				Upvalues:
					[1] = Controls
					[2] = Keybinds
				--]]
				if Controls.action(flag_10) then
					return string.upper(Keybinds.label(flag_10))
				else
					return nil
				end
			end)
		end

		table.insert(v_10, entry_2)
	end

	return v_10
end

local function capOf(param_10: string) --[[ Line: 428 ]]
	--[[
	Upvalues:
		[1] = Keybinds
	--]]
	return string.upper(Keybinds.label(param_10))
end

local function forDevice(Touch) --[[ Line: 435 ]]
	--[[
	Upvalues:
		[1] = InputMode
	--]]
	if Touch.Touch and InputMode.isTouch() then
		return Touch.Touch
	elseif Touch.Pad and InputMode.isGamepad() then
		return Touch.Pad
	else
		return Touch
	end
end

local function skipAction() --[[ Line: 452 ]]
	return "SkipTutorial"
end

local function corner(param_11: userdata, param_12: UDim2) --[[ Line: 456 ]]
	local uiStyle_3 = Instance.new("UICorner")
	uiStyle_3.CornerRadius = param_12
	uiStyle_3.Parent = param_11
end

local function outline(param_13: userdata, color_12: UDim, param_14: number) --[[ Line: 462 ]]
	local uiStyle_4 = Instance.new("UIStroke")
	uiStyle_4.Color = color_12
	uiStyle_4.Thickness = param_14
	uiStyle_4.ApplyStrokeMode = Enum.ApplyStrokeMode.Border
	uiStyle_4.Parent = param_13
	return uiStyle_4
end

local function fadeTo(param_15: number, param_16: number) --[[ Line: 471 ]]
	--[[
	Upvalues:
		[1] = TweenService
		[2] = frame
	--]]
	TweenService:Create(frame, TweenInfo.new(param_16), {
		["TextLabel"] = nil,
		["BackgroundTransparency"] = param_15
	}):Play()
end

local function rootOf() --[[ Line: 475 ]]
	--[[
	Upvalues:
		[1] = localPlayer
	--]]
	local character = localPlayer.Character
	local v_11

	if character then
		v_11 = character:FindFirstChildOfClass("Humanoid")
	else
		v_11 = character
	end

	if v_11 == nil or v_11.Health <= 0 then
		return nil
	else
		return character:FindFirstChild("HumanoidRootPart")
	end
end

local function shape(param_17: userdata, X: userdata, X_2: userdata, X_3: userdata, flag_11: number, param_18: number, backgroundColor: UDim, param_19: number) --[[ Line: 489 ]]
	local frame_3 = Instance.new("Frame")
	frame_3.AnchorPoint = Vector2.new(0.5, 0.5)
	frame_3.Position = UDim2.fromOffset(X.X + X_2.X, X.Y + X_2.Y)
	frame_3.Size = UDim2.fromOffset(X_3.X, X_3.Y)
	frame_3.Rotation = param_18
	frame_3.BackgroundColor3 = backgroundColor
	frame_3.BorderSizePixel = 0
	frame_3.ZIndex = param_19

	if flag_11 > 0 then
		local uDim = UDim.new(0, flag_11)
		local uiStyle_5 = Instance.new("UICorner")
		uiStyle_5.CornerRadius = uDim
		uiStyle_5.Parent = frame_3
	end

	frame_3.Parent = param_17
	return frame_3
end

local function mousePieces(value: number) --[[ Line: 514 ]]
	--[[
	Upvalues:
		[1] = stateTableTable
	--]]
	local value_2 = stateTableTable.Top / 2
	local value_3 = stateTableTable.Bottom / 2
	local value_4 = -stateTableTable.Height / 2 + value_2
	local value_5 = stateTableTable.Height / 2 - value_3
	local value_6 = value_5 - value_4
	local value_7 = (value_3 - value_2) / value_6
	local v_12 = value_6 * value_6 - (value_3 - value_2) ^ 2
	local v_13 = math.sqrt(v_12)
	local v_14 = {
		{
			["TextColor3"] = nil,
			["typeof"] = nil,
			["Font"] = nil,
			["FontFace"] = 0,
			["Centre"] = Vector2.new(0, value_4),
			["Size"] = Vector2.one * (value_2 + value) * 2,
			["Radius"] = value_2 + value
		},
		{
			["TextColor3"] = nil,
			["typeof"] = nil,
			["Font"] = nil,
			["FontFace"] = 0,
			["Centre"] = Vector2.new(0, value_5),
			["Size"] = Vector2.one * (value_3 + value) * 2,
			["Radius"] = value_3 + value
		},
		{
			["TextColor3"] = nil,
			["typeof"] = nil,
			["Font"] = 0,
			["FontFace"] = 0,
			["Centre"] = Vector2.new(0, (value_4 + value_5) / 2),
			["Size"] = Vector2.new(value_2 * 2, value_6)
		}
	}

	for index_2, entry_3 in { -1, 1 } do
		local value_8 = 1 - value_7 * value_7
		local vector2_6 = Vector2.new(entry_3 * math.sqrt(value_8), -value_7)
		local state_table_3 = {
			["TextColor3"] = nil,
			["typeof"] = nil,
			["Font"] = 0,
			["FontFace"] = nil,
			["Centre"] = (Vector2.new(0, value_4) + vector2_6 * value_2 + (Vector2.new(0, value_5) + vector2_6 * value_3)) / 2 - vector2_6 * (stateTableTable.Strip / 2 - value),
			["Size"] = Vector2.new(stateTableTable.Strip, v_13)
		}
		local value_9 = -entry_3
		local value_10 = math.asin(value_7)
		state_table_3.Rotation = value_9 * math.deg(value_10)
		table.insert(v_14, state_table_3)
	end

	return v_14
end

local function mouseHalfWidth(value_11: number) --[[ Line: 540 ]]
	--[[
	Upvalues:
		[1] = stateTableTable
	--]]
	local value_12 = stateTableTable.Top / 2
	local value_13 = stateTableTable.Bottom / 2
	local value_14 = -stateTableTable.Height / 2 + value_12
	local value_15 = stateTableTable.Height / 2 - value_13
	local value_16 = (value_13 - value_12) / (value_15 - value_14)
	local value_17 = value_14 - value_16 * value_12
	local value_18 = value_15 - value_16 * value_13

	if value_11 <= value_17 then
		local v_15 = value_12 * value_12 - (value_11 - value_14) ^ 2
		value_14 = math.max(0, v_15)
		return math.sqrt(value_14)
	end

	if value_18 > value_11 then
		value_14 = 1 - value_16 * value_16
		return math.sqrt(value_14) * (value_12 + (value_13 - value_12) * (value_11 - value_17) / (value_18 - value_17))
	end

	value_18 = value_13 * value_13 - (value_11 - value_15) ^ 2
	value_15 = math.max(0, value_18)
	return math.sqrt(value_15)
end

local function makeMouse(param_20: userdata) --[[ Line: 562 ]]
	--[[
	Upvalues:
		[1] = stateTableTable
		[2] = mousePieces
		[3] = shape
		[4] = color_10
		[5] = color_6
		[6] = color_9
		[7] = color_4
		[8] = mouseHalfWidth
		[9] = color_11
	--]]
	local vector2_7 = Vector2.new(70, 100)
	local X_4 = vector2_7 / 2
	local Line = stateTableTable.Line
	local value_19 = -stateTableTable.Height / 2
	local mouse = Instance.new("Frame")
	mouse.Name = "Mouse"
	mouse.BackgroundTransparency = 1
	mouse.AnchorPoint = Vector2.new(0.5, 0.5)
	mouse.Size = UDim2.fromOffset(vector2_7.X, vector2_7.Y)
	mouse.ZIndex = 3
	local collection_2 = mousePieces(Line)
	local collection_3 = mousePieces(0)

	for index_3, collection_4 in collection_2 do
		shape(mouse, X_4 + Vector2.new(0, 3), collection_4.Centre, collection_4.Size, collection_4.Radius, collection_4.Rotation, color_10, 1)
	end

	shape(mouse, X_4, Vector2.new(0, value_19 - 4), Vector2.new(Line, 10), Line / 2, 0, color_6, 2)
	shape(mouse, X_4, Vector2.new(2.2, value_19 - 11.5), Vector2.new(Line, 8), Line / 2, 35, color_6, 2)

	for index_4, collection_5 in collection_2 do
		shape(mouse, X_4, collection_5.Centre, collection_5.Size, collection_5.Radius, collection_5.Rotation, color_6, 3)
	end

	for index_5, collection_6 in collection_3 do
		shape(mouse, X_4, collection_6.Centre, collection_6.Size, collection_6.Radius, collection_6.Rotation, color_9, 4)
	end

	local function button(param_21: string, param_22: number) --[[ Line: 588 ]]
		--[[
		Upvalues:
			[1] = value_19
			[2] = X_4
			[3] = stateTableTable
			[4] = collection_3
			[5] = shape
			[6] = color_4
			[7] = mouse
		--]]
		local vector2_8 = Vector2.new(param_22, value_19 - 6)
		local frame_4 = Instance.new("Frame")
		frame_4.Name = param_21
		frame_4.BackgroundTransparency = 1
		frame_4.ClipsDescendants = true
		frame_4.Position = UDim2.fromOffset(X_4.X + vector2_8.X, X_4.Y + vector2_8.Y)
		frame_4.Size = UDim2.fromOffset(29, stateTableTable.Split - 1 - vector2_8.Y)
		frame_4.ZIndex = 5
		frame_4.Visible = false

		for index_6, collection_7 in collection_3 do
			shape(frame_4, -vector2_8, collection_7.Centre, collection_7.Size, collection_7.Radius, collection_7.Rotation, color_4, 1)
		end

		frame_4.Parent = mouse
		return frame_4
	end

	local v_16 = button("LeftButton", -30)
	local v_17 = button("RightButton", 1)
	local Split = stateTableTable.Split
	shape(mouse, X_4, Vector2.new(0, Split), Vector2.new(mouseHalfWidth(Split) * 2 + Line, 2), 0, 0, color_6, 6)
	shape(mouse, X_4, Vector2.new(0, (value_19 + Split) / 2), Vector2.new(2, Split - value_19), 0, 0, color_6, 6)
	local Wheel = stateTableTable.Wheel
	shape(mouse, X_4, Vector2.new(0, stateTableTable.WheelY), Wheel + Vector2.new(3, 3), (Wheel.X + 3) / 2, 0, color_6, 7)
	shape(mouse, X_4, Vector2.new(0, stateTableTable.WheelY), Wheel - Vector2.new(1, 1), (Wheel.X - 1) / 2, 0, color_11, 8)

	local function rays(param_23: string, collection_8) --[[ Line: 616 ]]
		--[[
		Upvalues:
			[1] = value_19
			[2] = stateTableTable
			[3] = Line
			[4] = shape
			[5] = X_4
			[6] = color_4
			[7] = mouse
		--]]
		local frame_5 = Instance.new("Frame")
		frame_5.Name = param_23
		frame_5.BackgroundTransparency = 1
		frame_5.Size = UDim2.fromScale(1, 1)
		frame_5.ZIndex = 9
		frame_5.Visible = false
		local vector2_9 = Vector2.new(0, value_19 + stateTableTable.Top / 2)
		local value_20 = stateTableTable.Top / 2 + Line + 4
		local value_21 = stateTableTable.Top / 2 + Line + 11

		for index_7, collection_9 in collection_8 do
			local value_22 = math.rad(collection_9)
			local value_23 = math.cos(value_22)
			value_22 = math.rad(collection_9)
			shape(frame_5, X_4, vector2_9 + Vector2.new(value_23, (math.sin(value_22))) * (value_20 + value_21) / 2, Vector2.new(value_21 - value_20, 2.5), 1.25, collection_9, color_4, 1)
		end

		frame_5.Parent = mouse
		return frame_5
	end

	local v_18 = rays("LeftRays", { 190, 215, 240 })
	local v_19 = rays("RightRays", { 350, 325, 300 })
	mouse.Parent = param_20
	return {
		["typeof"] = nil,
		["isTouch"] = nil,
		["Pad"] = nil,
		["keyedList"] = nil,
		["capOf"] = nil,
		["Frame"] = mouse,
		["Left"] = v_16,
		["Right"] = v_17,
		["LeftRays"] = v_18,
		["RightRays"] = v_19
	}
end

local function makeArrow(param_24: userdata) --[[ Line: 640 ]]
	--[[
	Upvalues:
		[1] = shape
		[2] = color_6
	--]]
	local Arrow = shape(param_24, Vector2.zero, Vector2.zero, Vector2.new(4, 4), 2, 0, color_6, 2)
	Arrow.Name = "Arrow"
	Arrow.Visible = false
	local ArrowHead = Instance.new("Frame")
	ArrowHead.Name = "ArrowHead"
	ArrowHead.BackgroundTransparency = 1
	ArrowHead.ClipsDescendants = true
	ArrowHead.ZIndex = 2
	ArrowHead.Visible = false
	ArrowHead.Parent = param_24
	return {
		["UDim2"] = nil,
		["Size"] = nil,
		["Parent"] = nil,
		["Shaft"] = Arrow,
		["Clip"] = ArrowHead,
		["Head"] = shape(ArrowHead, Vector2.zero, Vector2.zero, Vector2.new(14.142135623730951, 14.142135623730951), 1.5, 45, color_6, 1)
	}
end

local function placeArrow(Shaft, value_24: userdata, value_25: userdata, backgroundColor_2: UDim) --[[ Line: 660 ]]
	local Unit = (value_25 - value_24).Unit
	local value_26 = math.abs(Unit.X) > 0.5
	local X_5 = value_25 - Unit * 10 * 0.8
	local X_6 = (value_24 + X_5) / 2
	local Magnitude = (X_5 - value_24).Magnitude
	Shaft.Shaft.Position = UDim2.fromOffset(X_6.X, X_6.Y)
	local Shaft_2 = Shaft.Shaft

	if value_26 then
		local v_20 = UDim2.fromOffset(Magnitude, 4)
	else
		local v_21 = UDim2.fromOffset(4, Magnitude)
	end

	Shaft_2.Size = X_5
	local X_7 = value_25 - Unit * 10

	if value_26 then
		local vector2_10 = Vector2.new(0, 10)
	else
		local vector2_11 = Vector2.new(10, 0)
	end

	local X_8 = X_7:Min(value_25) - value_26
	X_5 = X_7:Max(value_25) + value_26
	Shaft.Clip.Position = UDim2.fromOffset(X_8.X, X_8.Y)
	Shaft.Clip.Size = UDim2.fromOffset(X_5.X - X_8.X, X_5.Y - X_8.Y)
	Shaft.Head.Position = UDim2.fromOffset(X_7.X - X_8.X, X_7.Y - X_8.Y)
	Shaft.Shaft.BackgroundColor3 = backgroundColor_2
	Shaft.Head.BackgroundColor3 = backgroundColor_2
end

local function makeFinger(param_25: userdata) --[[ Line: 692 ]]
	--[[
	Upvalues:
		[1] = PointerHand
		[2] = stateTableData
		[3] = color_9
		[4] = color_6
		[5] = color_4
	--]]
	local v_22 = Instance.new("Frame")
	v_22.Name = "FingerClip"
	v_22.BackgroundTransparency = 1
	v_22.Size = UDim2.fromScale(1, 1)
	v_22.ClipsDescendants = true
	v_22.ZIndex = 3
	v_22.Parent = param_25
	local v_23 = Vector2.new(60, 80)
	local v_24 = Vector2.new(22, 10)
	local Finger = Instance.new("Frame")
	Finger.Name = "Finger"
	Finger.BackgroundTransparency = 1
	Finger.AnchorPoint = Vector2.new(v_24.X / v_23.X, v_24.Y / v_23.Y)
	Finger.Size = UDim2.fromOffset(v_23.X, v_23.Y)
	Finger.Parent = v_22
	v_22 = PointerHand.content()

	if v_22 then
		local Hand = stateTableData.Hand
		local v_27 = Instance.new("ImageLabel")
		v_27.Name = "Hand"
		v_27.BackgroundTransparency = 1
		v_27.ImageContent = v_22
		v_27.Size = UDim2.fromOffset(PointerHand.SIZE.X * Hand, PointerHand.SIZE.Y * Hand)
		v_27.Position = UDim2.fromOffset(v_24.X - PointerHand.TIP.X * Hand, v_24.Y - PointerHand.TIP.Y * Hand)
		v_27.ZIndex = 1
	else
		local v_27 = Instance.new("Frame")
		v_27.Name = "Hand"
		v_27.AnchorPoint = Vector2.new(0.5, 0.5)
		v_27.Position = UDim2.fromOffset(v_24.X, v_24.Y)
		v_27.Size = UDim2.fromOffset(stateTableData.Width * 2, stateTableData.Width * 2)
		v_27.BackgroundColor3 = color_9
		v_27.BorderSizePixel = 0
		v_27.ZIndex = 1
		v_23 = UDim.new(0.5, 0)
		v_22 = Instance.new("UICorner")
		v_22.CornerRadius = v_23
		v_22.Parent = v_27
		local uiStyle_6 = Instance.new("UIStroke")
		uiStyle_6.Color = color_6
		uiStyle_6.Thickness = stateTableData.Line
		uiStyle_6.ApplyStrokeMode = Enum.ApplyStrokeMode.Border
		uiStyle_6.Parent = v_27
	end

	v_27.Parent = Finger
	local v_27 = Instance.new("Frame")
	v_27.Name = "Touch"
	v_27.AnchorPoint = Vector2.new(0.5, 0.5)
	v_27.Position = UDim2.fromOffset(v_24.X, v_24.Y)
	v_27.Size = UDim2.fromOffset(stateTableData.Ripple.X, stateTableData.Ripple.X)
	v_27.BackgroundTransparency = 1
	v_27.ZIndex = 0
	v_27.Visible = false
	v_24 = UDim.new(0.5, 0)
	local uiStyle_6 = Instance.new("UICorner")
	uiStyle_6.CornerRadius = v_24
	uiStyle_6.Parent = v_27
	v_24 = Instance.new("UIStroke")
	v_24.Color = color_4
	v_24.Thickness = 2.5
	v_24.ApplyStrokeMode = Enum.ApplyStrokeMode.Border
	v_24.Parent = v_27
	v_27.Parent = Finger
	return {
		["TextLabel"] = nil,
		["Color"] = nil,
		["Border"] = nil,
		["Frame"] = Finger,
		["Ripple"] = v_27,
		["RippleEdge"] = v_24
	}
end

local function makeTrails(param_26: userdata) --[[ Line: 746 ]]
	--[[
	Upvalues:
		[1] = collection
		[2] = shape
		[3] = color_4
	--]]
	local v_28 = {}

	for index_8 in collection do
		local v_29 = shape(param_26, Vector2.zero, Vector2.zero, Vector2.new(3, 3), 1.5, 0, color_4, 1)
		v_29.Name = "Trail" .. index_8
		v_29.Visible = false
		local uiStyle_7 = Instance.new("UIGradient")
		uiStyle_7.Transparency = NumberSequence.new({ NumberSequenceKeypoint.new(0, 1), NumberSequenceKeypoint.new(1, 0.1) })
		uiStyle_7.Parent = v_29
		table.insert(v_28, v_29)
	end

	return v_28
end

local function makeCap(param_27: userdata, text_4: string, X_9: userdata, X_10: userdata, param_28: number) --[[ Line: 764 ]]
	--[[
	Upvalues:
		[1] = color_6
		[2] = color_9
		[3] = font_5
		[4] = color_2
	--]]
	local frame_6 = Instance.new("Frame")
	frame_6.Name = "Key" .. text_4
	frame_6.BackgroundTransparency = 1
	frame_6.Position = UDim2.fromOffset(X_9.X, X_9.Y)
	frame_6.Size = UDim2.fromOffset(X_10.X, X_10.Y)
	local v_30 = Instance.new("Frame")
	v_30.Name = "Base"
	v_30.Position = UDim2.fromOffset(0, 4)
	v_30.Size = UDim2.fromScale(1, 1)
	v_30.BackgroundColor3 = color_6
	v_30.BorderSizePixel = 0
	v_30.ZIndex = 1
	local v_31 = UDim.new(0, 10)
	local v_32 = Instance.new("UICorner")
	v_32.CornerRadius = v_31
	v_32.Parent = v_30
	v_30.Parent = frame_6
	v_30 = Instance.new("Frame")
	v_30.Name = "Face"
	v_30.Size = UDim2.fromScale(1, 1)
	v_30.BackgroundColor3 = color_9
	v_30.BorderSizePixel = 0
	v_30.ZIndex = 2
	v_32 = UDim.new(0, 10)
	v_31 = Instance.new("UICorner")
	v_31.CornerRadius = v_32
	v_31.Parent = v_30
	v_32 = Instance.new("UIStroke")
	v_32.Color = color_6
	v_32.Thickness = 2
	v_32.ApplyStrokeMode = Enum.ApplyStrokeMode.Border
	v_32.Parent = v_30
	v_30.Parent = frame_6
	v_32 = Instance.new("TextLabel")
	v_32.BackgroundTransparency = 1
	v_32.Size = UDim2.fromScale(1, 1)
	v_32.Font = font_5
	v_32.TextSize = param_28
	v_32.TextColor3 = color_2
	v_32.Text = text_4
	v_32.ZIndex = 3
	v_32.Parent = v_30
	frame_6.Parent = param_27
	return {
		["%*%*(.-)%*%*"] = nil,
		["isTouch"] = nil,
		["Face"] = v_30,
		["Text"] = v_32
	}
end

local function makeStick(param_29: userdata, X_11: userdata, X_12: userdata) --[[ Line: 804 ]]
	--[[
	Upvalues:
		[1] = TouchLook
	--]]
	local KeySTICK = Instance.new("Frame")
	KeySTICK.Name = "KeySTICK"
	KeySTICK.BackgroundTransparency = 1
	KeySTICK.Position = UDim2.fromOffset(X_11.X, X_11.Y)
	KeySTICK.Size = UDim2.fromOffset(X_12.X, X_12.Y)
	local v_33 = Instance.new("Frame")
	v_33.Name = "Ring"
	v_33.Size = UDim2.fromScale(1, 1)
	v_33.ZIndex = 1
	TouchLook.dress(v_33, UDim.new(0.5, 0))
	v_33.Parent = KeySTICK
	v_33 = Instance.new("Frame")
	v_33.Name = "Face"
	v_33.AnchorPoint = Vector2.new(0.5, 0.5)
	v_33.Position = UDim2.fromScale(0.5, 0.5)
	v_33.Size = UDim2.fromScale(0.5, 0.5)
	v_33.BackgroundColor3 = TouchLook.PAPER
	v_33.BackgroundTransparency = 0.2
	v_33.BorderSizePixel = 0
	v_33.ZIndex = 2
	local uDim_2 = UDim.new(0.5, 0)
	local v_34 = Instance.new("UICorner")
	v_34.CornerRadius = uDim_2
	v_34.Parent = v_33
	v_33.Parent = KeySTICK
	v_34 = Instance.new("TextLabel")
	v_34.BackgroundTransparency = 1
	v_34.Size = UDim2.fromScale(1, 1)
	v_34.Text = ""
	v_34.Parent = v_33
	KeySTICK.Parent = param_29
	local state_table_4 = {
		["gsub"] = nil,
		["capOf"] = nil,
		["Touch"] = nil,
		["isTouch"] = true,
		["isGamepad"] = nil,
		["Face"] = v_33,
		["Text"] = v_34
	}
	local v_35 = X_12.Y * 0.22
	state_table_4.Push = Vector2.new(0, -math.floor(v_35))
	state_table_4.Rest = TouchLook.PAPER
	return state_table_4
end

local function makeTouchCap(param_30: userdata, param_31: string, X_13: userdata, X_14: userdata, param_32: number) --[[ Line: 842 ]]
	--[[
	Upvalues:
		[1] = TouchLook
	--]]
	local frame_7 = Instance.new("Frame")
	frame_7.Name = "Key" .. param_31
	frame_7.BackgroundTransparency = 1
	frame_7.Position = UDim2.fromOffset(X_13.X, X_13.Y)
	frame_7.Size = UDim2.fromOffset(X_14.X, X_14.Y)
	local gui_3, v_36 = TouchLook.draw(param_31, param_32)
	gui_3.AnchorPoint = Vector2.new(0.5, 0.5)
	gui_3.Position = UDim2.fromScale(0.5, 0.5)
	gui_3.ZIndex = 2
	v_36.ZIndex = 3
	gui_3.Parent = frame_7
	frame_7.Parent = param_30
	return {
		["gsub"] = nil,
		["fill"] = nil,
		["%*%*(.-)%*%*"] = true,
		["action"] = nil,
		["Face"] = gui_3,
		["Text"] = v_36,
		["Rest"] = TouchLook.INK
	}
end

local function capWidth(param_33: string, param_34: number) --[[ Line: 859 ]]
	--[[
	Upvalues:
		[1] = TextService
		[2] = font_5
	--]]
	return TextService:GetTextSize(param_33, param_34, font_5, Vector2.new(1000, 200)).X
end

local function phaseRow(param_35: number, text_5: string) --[[ Line: 864 ]]
	--[[
	Upvalues:
		[1] = color
		[2] = color_3
		[3] = font_5
		[4] = Phases
	--]]
	local frame_8 = Instance.new("Frame")
	frame_8.Name = "Phase" .. param_35
	frame_8.BackgroundTransparency = 1
	frame_8.Size = UDim2.new(1, 0, 0, 30)
	frame_8.AutomaticSize = Enum.AutomaticSize.Y
	frame_8.LayoutOrder = param_35
	local Badge = Instance.new("Frame")
	Badge.Name = "Badge"
	Badge.Position = UDim2.fromOffset(0, 1)
	Badge.Size = UDim2.fromOffset(28, 28)
	Badge.BackgroundColor3 = color
	Badge.BorderSizePixel = 0
	local v_37 = UDim.new(0.5, 0)
	local v_38 = Instance.new("UICorner")
	v_38.CornerRadius = v_37
	v_38.Parent = Badge
	v_38 = color_3
	v_37 = Instance.new("UIStroke")
	v_37.Color = v_38
	v_37.Thickness = 2
	v_37.ApplyStrokeMode = Enum.ApplyStrokeMode.Border
	v_37.Parent = Badge
	Badge.Parent = frame_8
	v_38 = Instance.new("TextLabel")
	v_38.BackgroundTransparency = 1
	v_38.Size = UDim2.fromScale(1, 1)
	v_38.Font = font_5
	v_38.TextSize = 15
	v_38.TextColor3 = color_3
	v_38.Text = tostring(param_35)
	v_38.Parent = Badge
	local Words_2 = Instance.new("TextLabel")
	Words_2.Name = "Words"
	Words_2.BackgroundTransparency = 1
	Words_2.Position = UDim2.fromOffset(38, 0)
	Words_2.Size = UDim2.new(1, -38, 0, 30)
	Words_2.AutomaticSize = Enum.AutomaticSize.Y
	Words_2.Font = font_5
	Words_2.TextSize = 17
	Words_2.TextColor3 = color_3
	Words_2.TextXAlignment = Enum.TextXAlignment.Left
	Words_2.TextWrapped = true
	Words_2.Text = text_5
	Words_2.Parent = frame_8
	frame_8.Parent = Phases
	return Badge, v_37, v_38, Words_2
end

local function makeCaps(collection_10) --[[ Line: 910 ]]
	--[[
	Upvalues:
		[1] = vector2
		[2] = makeCap
		[3] = Drawing
		[4] = InputMode
		[5] = TouchLook
		[6] = t
		[7] = Controls
		[8] = Keybinds
		[9] = PadGlyph
		[10] = TextService
		[11] = font_5
		[12] = makeStick
		[13] = makeTouchCap
	--]]
	local v_39 = {}
	local flag_12 = #collection_10 == 4

	for index_9, entry_4 in {
		"W",
		"A",
		"S",
		"D"
	} do
		if not flag_12 then
			continue
		end

		flag_12 = table.find(collection_10, entry_4) ~= nil
	end

	if flag_12 then
		local v_40 = (vector2.X - 168) / 2
		local value_27 = math.floor(v_40)
		local value_28 = (vector2.Y - 110) / 2
		local value_29 = math.floor(value_28) - 2

		for index_10, X_15 in {
			["Instance"] = nil,
			["new"] = nil,
			["TextLabel"] = nil,
			["BackgroundTransparency"] = nil,
			["W"] = Vector2.new(1, 0),
			["A"] = Vector2.new(0, 1),
			["S"] = Vector2.new(1, 1),
			["D"] = Vector2.new(2, 1)
		} do
			v_39[index_10] = makeCap(Drawing, index_10, Vector2.new(value_27 + X_15.X * 58, value_29 + X_15.Y * 58), Vector2.new(52, 52), 26)
		end

		return v_39
	else
		local flag_13 = #collection_10 == 1
		local entryTable = {}

		if InputMode.isTouch() then
			for index_11 in TouchLook.WORDS do
				local index_12

				if index_11 == "STICK" then
					index_12 = index_11
				else
					index_12 = string.gsub(t(index_11), "{(%w+)}", function(flag_14: string) --[[ Line: 411 ]]
						--[[
						Upvalues:
							[1] = Controls
							[2] = Keybinds
						--]]
						if Controls.action(flag_14) then
							return string.upper(Keybinds.label(flag_14))
						else
							return nil
						end
					end)
				end

				entryTable[index_12] = index_11
			end
		end

		local function sizeOf(value_30: string, param_36: number) --[[ Line: 938 ]]
			--[[
			Upvalues:
				[1] = entryTable
				[2] = TouchLook
				[3] = flag_13
				[4] = PadGlyph
				[5] = TextService
				[6] = font_5
			--]]
			local flag_15 = entryTable[value_30]
			local v_41, X_16, vector2_12

			if flag_15 then
				local size = TouchLook.specOf(flag_15)
				local value_31 = flag_13 and 1.35 or 1.05
				X_16 = size.Size.X * value_31
				vector2_12 = math.ceil(X_16)
				X_16 = size.Size.Y * value_31
				return Vector2.new(vector2_12, (math.ceil(X_16))), value_31
			elseif value_30 == "STICK" then
				if flag_13 then
					vector2_12 = Vector2.new(84, 84)
				else
					vector2_12 = Vector2.new(60, 60)
				end

				return vector2_12, 0
			elseif (utf8.len(value_30) or #value_30) == 1 or PadGlyph.isToken(value_30) then
				if flag_13 then
					vector2_12 = Vector2.new(76, 76)
				else
					vector2_12 = Vector2.new(54, 54)
				end

				if flag_13 then
					return vector2_12, 44
				else
					return vector2_12, 28
				end
			else
				vector2_12 = #value_30 * 14 + 22
				X_16 = TextService:GetTextSize(value_30, param_36, font_5, Vector2.new(1000, 200)).X
				v_41 = math.ceil(X_16) + 28
				local v_42 = math.max(vector2_12, v_41)
				return Vector2.new(v_42, flag_13 and 64 or 54), param_36
			end
		end

		local value_32 = flag_13 and 30 or 20

		while true do
			local entryState = {}
			local entryData = {}

			for index_13, collection_11 in collection_10 do
				local v_43, v_44 = sizeOf(collection_11, value_32)
				entryState[index_13] = v_43
				entryData[index_13] = v_44
				local value_33 = value_33 + (entryState[index_13].X + (index_13 > 1 and 6 or 0))
			end

			if 0 <= vector2.X or value_32 <= 12 then
				local v_45 = (vector2.X - value_33) / 2
				local value_34 = math.floor(v_45)

				for index_14, collection_12 in collection_10 do
					local X_17 = entryState[index_14]
					local value_35 = (vector2.Y - X_17.Y) / 2
					local vector2_13 = Vector2.new(value_34, math.floor(value_35) - 2)
					local v_46

					if collection_12 == "STICK" then
						v_46 = makeStick(Drawing, vector2_13, X_17)
					elseif entryTable[collection_12] then
						v_46 = makeTouchCap(Drawing, entryTable[collection_12], vector2_13, X_17, entryData[index_14])
					else
						v_46 = makeCap(Drawing, collection_12, vector2_13, X_17, entryData[index_14])
					end

					v_39[collection_12] = v_46
					value_34 = value_34 + (X_17.X + 6)
				end

				return v_39
			end

			local v_47 = value_32 - 2
		end
	end
end

local function clearGuide() --[[ Line: 978 ]]
	--[[
	Upvalues:
		[1] = state_table_2
		[2] = Drawing
		[3] = Phases
	--]]
	state_table_2 = nil

	for index_15, entry_5 in Drawing:GetChildren() do
		entry_5:Destroy()
	end

	for index_16, entry_6 in Phases:GetChildren() do
		if entry_6:IsA("UIListLayout") then
			continue
		end

		entry_6:Destroy()
	end
end

local function buildGuide(Guide_2) --[[ Line: 993 ]]
	--[[
	Upvalues:
		[1] = clearGuide
		[2] = Guide
		[3] = keyedList
		[4] = stateTableState
		[5] = t
		[6] = Controls
		[7] = Keybinds
		[8] = phaseRow
		[9] = state_table
		[10] = vector2_4
		[11] = vector2_5
		[12] = vector2_2
		[13] = vector2_3
		[14] = makeTrails
		[15] = Drawing
		[16] = makeArrow
		[17] = makeFinger
		[18] = makeMouse
		[19] = makeCaps
		[20] = state_table_2
	--]]
	clearGuide()
	local Guide_3 = Guide_2.Guide or {}
	Guide.Visible = #Guide_3 > 0

	if #Guide_3 ~= 0 then
		local flagTable = {}

		local function addKeys(param_37) --[[ Line: 1002 ]]
			--[[
			Upvalues:
				[1] = flagTable
			--]]
			for index_17, entry_7 in param_37 or {} do
				if table.find(flagTable, entry_7) then
					continue
				end

				table.insert(flagTable, entry_7)
			end
		end

		local flag_16 = false
		local collectionTable = {}
		local flag_17 = false

		for index_18, Guide_4 in Guide_3 do
			local flag_18 = Guide_4.Move and "Move" or (Guide_4.Swipe and "Swipe" or (Guide_4.Swing and "Swing" or (Guide_4.Click and "Click" or (Guide_4.Hold and "Hold" or (Guide_4.Flick and "Flick" or "Keys")))))

			if not flag_16 then
				if flag_18 == "Keys" then
					flag_16 = false
				else
					flag_16 = flag_18 ~= "Flick"
				end
			end

			flag_17 = flag_17 or flag_18 == "Flick"
			local v_48 = keyedList(Guide_4.Keys)
			local v_49 = keyedList(Guide_4.Tap)
			addKeys(v_48)
			addKeys(v_49)
			local Y = stateTableState[Guide_4.Move or Guide_4.Swipe or (Guide_4.Swing or Guide_4.Flick or "None")]
			local value_36

			if Y and flag_18 == "Move" then
				value_36 = value_39 + Y * 30
			elseif Y then
				value_36 = value_39 + Y * 60
			else
				value_36 = value_39
			end

			if Y and Y.Y ~= 0 then
				local flag_19 = false
			end

			local Label = Guide_4.Label

			if Label ~= "STICK" then
				Label = string.gsub(t(Label), "{(%w+)}", function(flag_20: string) --[[ Line: 411 ]]
					--[[
					Upvalues:
						[1] = Controls
						[2] = Keybinds
					--]]
					if Controls.action(flag_20) then
						return string.upper(Keybinds.label(flag_20))
					else
						return nil
					end
				end)
			end

			local v_50, v_51, v_52, v_53 = phaseRow(index_18, Label)
			local value_37 = state_table[flag_18]
			local value_38 = value_38 + value_37
			local state_table_5 = {
				["%*%*(.-)%*%*"] = nil,
				["UDim2"] = nil,
				["rich"] = nil,
				["action"] = nil,
				["upper"] = nil,
				["STICK"] = nil,
				["{(%w+)}"] = nil,
				["TextXAlignment"] = nil,
				["Left"] = nil,
				["keyed"] = nil,
				["table"] = nil,
				["insert"] = nil,
				["keyedList"] = nil,
				["Kind"] = flag_18,
				["Label"] = Label,
				["Time"] = value_37,
				["From"] = value_39,
				["To"] = value_36,
				["Dir"] = Y
			}
			local Click

			if flag_18 == "Click" then
				Click = Guide_4.Click
			else
				Click = nil
			end

			state_table_5.Button = Click
			state_table_5.Keys = v_48
			state_table_5.Tap = v_49
			state_table_5.Badge = v_50
			state_table_5.BadgeStroke = v_51
			state_table_5.Number = v_52
			state_table_5.Words = v_53
			table.insert(collectionTable, state_table_5)
			local value_39 = value_36
		end

		for index_19, collection_13 in collectionTable do
			local v_54 = v_54:Min(collection_13.From):Min(collection_13.To)
			local v_55 = v_55:Max(collection_13.From):Max(collection_13.To)
		end

		local value_40 = -(Vector2.zero + Vector2.zero) / 2

		for index_20, collection_14 in collectionTable do
			collection_14.From = collection_14.From + value_40
			collection_14.To = collection_14.To + value_40
		end

		local state_table_6 = {
			["skipAction"] = nil,
			["UICorner"] = nil,
			["CornerRadius"] = nil,
			["corner"] = nil,
			["UIStroke"] = nil,
			["Color"] = nil,
			["Thickness"] = nil,
			["ApplyStrokeMode"] = nil,
			["Border"] = nil,
			["Phases"] = collectionTable,
			["Total"] = 0 + 0.9,
			["Started"] = os.clock()
		}
		local vector2_14

		if flag_17 then
			if flag_19 then
				vector2_14 = vector2_4
			else
				vector2_14 = vector2_5
			end
		elseif flag_19 then
			vector2_14 = vector2_2
		else
			vector2_14 = vector2_3
		end

		state_table_6.Home = vector2_14
		state_table_6.Across = true
		state_table_6.Start = collectionTable[1].From
		state_table_6.Rest = Vector2.zero + value_40
		state_table_6.Trails = {}
		state_table_6.Caps = {}

		if flag_17 then
			state_table_6.Trails = makeTrails(Drawing)
			state_table_6.Arrow = makeArrow(Drawing)
			state_table_6.Finger = makeFinger(Drawing)
		elseif flag_16 then
			state_table_6.Trails = makeTrails(Drawing)
			state_table_6.Arrow = makeArrow(Drawing)
			state_table_6.Mouse = makeMouse(Drawing)
		else
			if Guide_2.Caps then
				flagTable = keyedList(Guide_2.Caps)
			end

			state_table_6.Caps = makeCaps(flagTable)
		end

		state_table_2 = state_table_6
	end
end

local function easeInOut(param_38: number) --[[ Line: 1092 ]]
	--[[
	Upvalues:
		[1] = TweenService
	--]]
	return TweenService:GetValue(math.clamp(param_38, 0, 1), Enum.EasingStyle.Quad, Enum.EasingDirection.InOut)
end

local function easeOut(param_39: number) --[[ Line: 1096 ]]
	--[[
	Upvalues:
		[1] = TweenService
	--]]
	return TweenService:GetValue(math.clamp(param_39, 0, 1), Enum.EasingStyle.Quad, Enum.EasingDirection.Out)
end

local function drawTrails(Trails, From, value_41: userdata, value_42: userdata, value_43: number, value_44: number) --[[ Line: 1105 ]]
	--[[
	Upvalues:
		[1] = collection
	--]]
	local Dir = From.Dir

	if Dir ~= nil then
		local flag_21 = Dir.X ~= 0
		local v_56 = (value_43 - 0.22) / (From.Time - 0.22)
		local v_57 = math.clamp(v_56, 0, 1)

		for index_21, gui_4 in Trails.Trails do
			local v_58

			if flag_21 then
				v_58 = v_1.Across
			else
				v_58 = v_1.Upright
			end

			local value_45 = value_41 + From.From - Dir * (value_44 - collection[index_21].Late)
			local value_46 = value_41 + value_42
			local flag_22 = (value_46 - value_45):Dot(Dir)

			if v_58 == nil or flag_22 <= 2 then
				continue
			end

			local value_47 = (value_45 + value_46) / 2

			if flag_21 then
				local vector2_15 = Vector2.new(0, v_58)
			else
				local vector2_16 = Vector2.new(v_58, 0)
			end

			v_58 = value_47 + value_45
			gui_4.Visible = true
			gui_4.Position = UDim2.fromOffset(v_58.X, v_58.Y)

			if flag_21 then
				local v_59 = UDim2.fromOffset(flag_22, 3)
			else
				local v_60 = UDim2.fromOffset(3, flag_22)
			end

			gui_4.Size = v_58
			gui_4.BackgroundTransparency = v_57
			v_58 = gui_4:FindFirstChildOfClass("UIGradient")

			if v_58 then
				v_58.Rotation = Dir.X > 0 and 0 or (Dir.X < 0 and 180 or (Dir.Y > 0 and 90 or -90))
			end
		end
	end
end

local function playGuide() --[[ Line: 1134 ]]
	--[[
	Upvalues:
		[1] = state_table_2
		[2] = color_4
		[3] = color
		[4] = color_3
		[5] = color_2
		[6] = color_6
		[7] = easeInOut
		[8] = entry
		[9] = easeOut
		[10] = drawTrails
		[11] = stateTableTable
		[12] = placeArrow
		[13] = stateTableData
		[14] = color_9
	--]]
	local StartedTable = state_table_2

	if StartedTable == nil then
		return
	end

	local value_48 = (os.clock() - StartedTable.Started) % StartedTable.Total
	local v_61 = nil

	for index_22, Time in StartedTable.Phases do
		if value_48 < Time.Time then
			v_61 = index_22
			break
		end

		value_48 = value_48 - Time.Time
	end

	StartedTable.Current = v_61
	local v_62, v_63

	for index_23, BadgeStroke in StartedTable.Phases do
		local v_65 = index_23 == v_61
		v_62 = BadgeStroke.Badge

		if v_65 then
			v_63 = color_4
		else
			v_63 = color
		end

		v_62.BackgroundColor3 = v_63
		v_63 = BadgeStroke.BadgeStroke

		if v_65 then
			v_62 = color_4
		else
			v_62 = color_3
		end

		v_63.Color = v_62
		v_63 = BadgeStroke.Number

		if v_65 then
			v_62 = color
		else
			v_62 = color_3
		end

		v_63.TextColor3 = v_62
		v_63 = BadgeStroke.Words

		if v_65 then
			v_65 = color_2
		else
			v_65 = color_3
		end

		v_63.TextColor3 = v_65
	end

	if v_61 then
		v_63 = StartedTable.Phases[v_61]
	else
		v_63 = nil
	end

	v_61 = StartedTable.Mouse
	local v_65 = StartedTable.Arrow
	local flag_23, flag_24, v_66, v_67

	if v_61 and v_65 then
		v_62 = StartedTable.Home
		local v_68 = StartedTable.Start
		flag_23 = false
		flag_24 = false
		v_66 = false
		v_67 = nil
		local v_72 = color_6

		for index_24, entry_8 in StartedTable.Trails do
			entry_8.Visible = false
		end

		if v_63 == nil then
			v_68 = StartedTable.Rest:Lerp(StartedTable.Start, easeInOut(value_48 / 0.63))
		elseif v_63.Kind == "Move" then
			v_68 = v_63.From:Lerp(v_63.To, easeInOut(value_48 / (v_63.Time - 0.35)))
			v_67 = v_63
		elseif v_63.Kind == "Hold" then
			v_68 = v_63.From
			flag_23 = true
			v_66 = true
		elseif v_63.Kind == "Click" then
			v_68 = v_63.From

			if entry[1] <= value_48 then
				v_66 = value_48 < entry[2]
			else
				v_66 = false
			end

			if v_66 then
				flag_23 = v_63.Button ~= "Right"
			else
				flag_23 = v_66
			end

			if v_66 then
				flag_24 = v_63.Button == "Right"
			else
				flag_24 = v_66
			end
		elseif v_63.Kind == "Swipe" or v_63.Kind == "Swing" then
			v_68 = v_63.From:Lerp(v_63.To, easeOut(value_48 / 0.22))
			flag_23 = v_63.Kind == "Swipe"
			v_72 = color_4
			local Dir_2 = v_63.Dir

			if Dir_2 and Dir_2.X ~= 0 then
				local v_70 = stateTableTable.Bottom / 2
			else
				local v_71 = stateTableTable.Height / 2
			end

			drawTrails(StartedTable, v_63, v_62, v_68, value_48, Dir_2)
			v_67 = v_63
		end

		v_61.Frame.Position = UDim2.fromOffset(v_62.X + v_68.X, v_62.Y + v_68.Y)
		v_61.Left.Visible = flag_23
		v_61.Right.Visible = flag_24
		v_61.LeftRays.Visible = v_66 and flag_23
		v_61.RightRays.Visible = v_66 and flag_24

		if v_67 == nil then
			v_66 = false
		else
			v_66 = (v_67.To - v_67.From).Magnitude > 0.5
		end

		v_65.Shaft.Visible = v_66
		v_65.Clip.Visible = v_66

		if v_67 and v_66 then
			local Unit_2 = v_67.To - v_67.From
			local Unit_3 = Unit_2.Unit
			local value_49 = Unit_2.Magnitude + 14
			Unit_2 = math.max(value_49, 46)
			value_49 = (v_67.From + v_67.To) / 2
			v_67 = value_49 - Unit_3 * Unit_2 / 2
			local X_18 = value_49 + Unit_3 * Unit_2 / 2

			if StartedTable.Across then
				placeArrow(v_65, Vector2.new(v_62.X + v_67.X, 126), Vector2.new(v_62.X + X_18.X, 126), v_72)
			else
				Unit_2 = v_62.X + 46
				placeArrow(v_65, Vector2.new(Unit_2, v_62.Y + v_67.Y), Vector2.new(Unit_2, v_62.Y + X_18.Y), v_72)
			end
		end
	end

	local v_72 = StartedTable.Finger

	if v_72 and v_65 then
		v_67 = StartedTable.Home
		v_66 = StartedTable.Start
		flag_23 = false

		for index_25, entry_9 in StartedTable.Trails do
			entry_9.Visible = false
		end

		if v_63 == nil then
			v_66 = StartedTable.Rest:Lerp(StartedTable.Start, easeInOut(value_48 / 0.63))
		elseif v_63.Kind == "Flick" then
			v_66 = v_63.From:Lerp(v_63.To, easeOut(value_48 / 0.22))
			flag_23 = value_48 < 0.33999999999999997
			v_62 = v_63.Dir

			if v_62 and v_62.X ~= 0 then
				local v_73 = stateTableData.Width / 2 + stateTableData.Line
			else
				v_62 = stateTableData.Line
			end

			drawTrails(StartedTable, v_63, v_67, v_66, value_48, v_62)
		end

		v_72.Frame.Position = UDim2.fromOffset(v_67.X + v_66.X, v_67.Y + v_66.Y)
		v_72.Ripple.Visible = flag_23

		if flag_23 then
			local v_74 = value_48 / 0.33999999999999997
			local value_50 = math.clamp(v_74, 0, 1)
			v_74 = stateTableData.Ripple.X + (stateTableData.Ripple.Y - stateTableData.Ripple.X) * value_50
			v_72.Ripple.Size = UDim2.fromOffset(v_74, v_74)
			v_72.RippleEdge.Transparency = value_50 * 0.6
		end

		if v_63 and v_63.Kind == "Flick" then
			v_72 = v_63
		else
			v_72 = nil
		end

		if v_72 == nil then
			local flag_25 = false
		else
			local v_75 = (v_72.To - v_72.From).Magnitude > 0.5
		end

		v_65.Shaft.Visible = v_66
		v_65.Clip.Visible = v_66

		if v_72 and v_66 then
			local Unit_4 = v_72.To - v_72.From
			local Unit_5 = Unit_4.Unit
			flag_24 = Unit_4.Magnitude + 14
			Unit_4 = math.max(flag_24, 46)
			flag_24 = (v_72.From + v_72.To) / 2
			local X_19 = flag_24 - Unit_5 * Unit_4 / 2
			v_62 = flag_24 + Unit_5 * Unit_4 / 2

			if StartedTable.Across then
				Unit_4 = v_67.Y - 30
				placeArrow(v_65, Vector2.new(v_67.X + X_19.X, Unit_4), Vector2.new(v_67.X + v_62.X, Unit_4), color_4)
			else
				Unit_4 = v_67.X + 46
				placeArrow(v_65, Vector2.new(Unit_4, v_67.Y + X_19.Y), Vector2.new(Unit_4, v_67.Y + v_62.Y), color_4)
			end
		end
	end

	for index_26, Touch_2 in StartedTable.Caps do
		if v_63 then
			if table.find(v_63.Keys, index_26) == nil then
				if table.find(v_63.Tap, index_26) == nil or entry[1] > value_48 then
					local flag_26 = false
				else
					local v_76 = value_48 < entry[2]
				end
			else
				local flag_27 = true
			end
		else
			local flag_28 = false
		end

		v_67 = Touch_2.Push

		if v_67 then
			Touch_2.Face.Position = UDim2.new(0.5, not v_72 and 0 or v_67.X, 0.5, not v_72 and 0 or v_67.Y)
		elseif not Touch_2.Touch then
			Touch_2.Face.Position = UDim2.fromOffset(0, v_72 and 3 or 0)
		end

		v_67 = Touch_2.Face

		if v_72 then
			v_66 = color_4
		else
			v_66 = Touch_2.Rest or color_9
		end

		v_67.BackgroundColor3 = v_66

		if Touch_2.Touch then
			continue
		end

		v_67 = Touch_2.Text

		if v_72 then
			v_72 = color
		else
			v_72 = color_2
		end

		v_67.TextColor3 = v_72
	end
end

local function hintFor(NeedsSheathed) --[[ Line: 1294 ]]
	--[[
	Upvalues:
		[1] = SwordController
		[2] = CameraLock
		[3] = InputMode
		[4] = mark
		[5] = color_3
		[6] = color_2
		[7] = capOf
		[8] = localPlayer
	--]]
	local v_77, character_2 = SwordController.sheathState()
	local v_78 = CameraLock.isOff()
	local flag_29 = InputMode.isTouch()

	if NeedsSheathed.NeedsSteady and SwordController.isStaggered() then
		local v_79

		if flag_29 then
			v_79 = mark("**Staggered**: the blade is knocked loose for a moment. Then tap **WIPE**.")
		else
			v_79 = mark("**Staggered**: the blade is knocked loose for a moment. Then press **{Wipe}**.")
		end

		return v_79, color_3, nil
	elseif NeedsSheathed.NeedsSheathed and not v_77 then
		if flag_29 then
			return mark("Tap **SHEATHE** to put the blade away first."), color_2, "SHEATHE"
		else
			return mark("Press **{Equip}** to sheathe the blade first."), color_2, capOf("Equip")
		end
	elseif NeedsSheathed.NeedsLock and (v_78 and not flag_29) then
		return mark("Press **{Lock}** to lock on."), color_2, capOf("Lock")
	elseif NeedsSheathed.NeedsBlade and v_77 then
		if flag_29 then
			if character_2 then
				return mark("Blade sheathed. **Flick right** to draw it."), color_2, "→"
			else
				return mark("Blade sheathed. Tap **EQUIP**, then **flick right** to draw it."), color_2, "EQUIP"
			end
		elseif character_2 then
			return mark("Blade sheathed. Press **{CalmDraw}** to draw it, or **hold {Draw}** and **swipe**."), color_2, capOf("CalmDraw")
		else
			return mark("Blade sheathed. Press **{CalmDraw}** to draw it."), color_2, capOf("CalmDraw")
		end
	elseif NeedsSheathed.NeedsHold and (v_77 and not character_2) then
		if flag_29 then
			return mark("Tap **EQUIP** to equip the sword."), color_2, "EQUIP"
		else
			return mark("Press **{Equip}** to equip the sword."), color_2, capOf("Equip")
		end
	else
		v_77 = NeedsSheathed.Close

		if type(v_77) == "number" then
			v_77 = CameraLock.getTarget()
			character_2 = localPlayer.Character

			if character_2 then
				v_78 = character_2:FindFirstChildOfClass("Humanoid")
			else
				v_78 = character_2
			end

			if v_78 == nil or v_78.Health <= 0 then
				v_78 = nil
			else
				v_78 = character_2:FindFirstChild("HumanoidRootPart")
			end

			if v_77 and v_78 then
				local X_20 = v_77:GetPivot().Position - v_78.Position
				v_78 = X_20.X
				v_77 = X_20.Z

				if Vector3.new(v_78, 0, v_77).Magnitude > NeedsSheathed.Close then
					if flag_29 or InputMode.isGamepad() then
						flag_29 = mark("Walk up close to the watermelon.")
					else
						flag_29 = mark("Walk up close to the watermelon (**W**).")
					end

					return flag_29, color_3, nil
				end
			end
		end

		return nil, color_3, nil
	end
end

local color_13 = Color3.fromRGB(246, 208, 200)

local function showFix(p_80, flag_30: string?, text_6: string?) --[[ Line: 1355 ]]
	--[[
	Upvalues:
		[1] = flag_4
		[2] = t
		[3] = InputMode
		[4] = buildGuide
		[5] = uiStyle
		[6] = gui
		[7] = color_13
		[8] = Keybinds
		[9] = capturedVar_u_9
	--]]
	local v_81

	if flag_30 ~= flag_4 then
		flag_4 = flag_30

		if flag_30 then
			if flag_30 == "→" then
				local uiStyle_8 = t("FLICK RIGHT")
			elseif InputMode.isTouch() then
				local uiStyle_8 = t("TAP {button}", {
					["BackgroundTransparency"] = nil,
					["button"] = t(flag_30)
				})
			else
				local uiStyle_8 = t("PRESS {button}", {
					["BackgroundTransparency"] = nil,
					["button"] = flag_30
				})
			end

			buildGuide({
				["TextColor3"] = nil,
				["Guide"] = { flag_30 == "→" and {
						["Font"] = nil,
						["FontFace"] = "Right",
						["Label"] = uiStyle_8
					} or {
						["Font"] = nil,
						["Left"] = nil,
						["Label"] = uiStyle_8,
						["Tap"] = { flag_30 }
					} }
			})
		else
			if p_80.Touch and InputMode.isTouch() then
				v_81 = p_80.Touch
			elseif p_80.Pad and InputMode.isGamepad() then
				v_81 = p_80.Pad
			else
				v_81 = p_80
			end

			buildGuide(v_81)
		end

		if flag_30 then
			v_81 = UDim.new(0, 10)
		else
			v_81 = UDim.new(0, 0)
		end

		local uiStyle_8 = uiStyle
		local uiStyle_9 = uiStyle
		local uiStyle_10 = uiStyle
		uiStyle.PaddingLeft = v_81
		uiStyle_8.PaddingRight = v_81
		uiStyle_9.PaddingTop = v_81
		uiStyle_10.PaddingBottom = v_81
		gui.BackgroundColor3 = color_13
		gui.BackgroundTransparency = 1
	end

	if not (flag_30 and text_6) then
		if p_80.Touch and InputMode.isTouch() then
			p_80 = p_80.Touch
		elseif p_80.Pad and InputMode.isGamepad() then
			p_80 = p_80.Pad
		end

		text_6 = p_80.Text
	end

	local uiStyle_10 = string.gsub(Keybinds.fill(t(text_6)), "%*%*(.-)%*%*", capturedVar_u_9)

	if gui.Text ~= uiStyle_10 then
		gui.Text = uiStyle_10
	end

	gui.Visible = gui.Text ~= ""

	if flag_30 then
		uiStyle_10 = gui
		v_81 = os.clock() * 5
		uiStyle_10.BackgroundTransparency = (math.sin(v_81) * 0.5 + 0.5) * 0.25 + 0.1
	end
end

local function refresh() --[[ Line: 1383 ]]
	--[[
	Upvalues:
		[1] = localPlayer
		[2] = Task
		[3] = Steps
		[4] = Words
		[5] = t
		[6] = state_table_2
		[7] = clearGuide
		[8] = TutorialStep
		[9] = capturedVar_u_3
		[10] = label
		[11] = flag_4
		[12] = InputMode
		[13] = gui
		[14] = Keybinds
		[15] = capturedVar_u_9
		[16] = capturedVar_u_4
		[17] = param_2
		[18] = amount
		[19] = color_2
		[20] = buildGuide
		[21] = uiStyle
		[22] = color_13
		[23] = TweenService
	--]]
	local v_82 = localPlayer:GetAttribute("TutorialStep")

	if type(v_82) == "number" then
		local TutorialCount = localPlayer:GetAttribute("TutorialCount")
		local v_83 = localPlayer:GetAttribute("TutorialGoal")
		Task.Visible = v_82 <= #Steps
		local v_84 = Words
		local v_85

		if v_82 <= #Steps then
			v_85 = t("SKIP TUTORIAL")
		else
			v_85 = t("GO TO THE ARENA")
		end

		v_84.Text = v_85

		if #Steps < v_82 then
			if state_table_2 then
				clearGuide()
			end

			TutorialStep = v_82
		else
			capturedVar_u_3.Text = t("STEP {step} / {total}", {
				["TextXAlignment"] = nil,
				["Left"] = nil,
				["step"] = v_82,
				["total"] = #Steps
			})
			label.Text = t(Steps[v_82].Title)

			if flag_4 == nil then
				if v_85.Touch and InputMode.isTouch() then
					v_84 = v_85.Touch
				elseif v_85.Pad and InputMode.isGamepad() then
					v_84 = v_85.Pad
				else
					v_84 = v_85
				end

				local text_7 = v_84.Text
				gui.Text = string.gsub(Keybinds.fill(t(text_7)), "%*%*(.-)%*%*", capturedVar_u_9)
				gui.Visible = text_7 ~= ""
			end

			local text_7 = capturedVar_u_4

			if type(v_83) == "number" then
				v_84 = v_83 > 1
			else
				v_84 = false
			end

			text_7.Visible = v_84
			capturedVar_u_4.Text = string.format("%d / %d", type(TutorialCount) ~= "number" and 0 or TutorialCount, type(v_83) ~= "number" and 1 or v_83)

			if v_82 ~= TutorialStep then
				TutorialStep = v_82
				param_2 = -1
				amount = 0
				label.TextColor3 = color_2
				gui.TextTransparency = 0

				if "" ~= nil then
					flag_4 = nil
					v_82 = buildGuide

					if v_85.Touch and InputMode.isTouch() then
						v_83 = v_85.Touch
					elseif v_85.Pad and InputMode.isGamepad() then
						v_83 = v_85.Pad
					else
						v_83 = v_85
					end

					v_82(v_83)
					v_83 = UDim.new(0, 0)
					v_82 = uiStyle
					TutorialCount = uiStyle
					text_7 = uiStyle
					uiStyle.PaddingLeft = v_83
					v_82.PaddingRight = v_83
					TutorialCount.PaddingTop = v_83
					text_7.PaddingBottom = v_83
					gui.BackgroundColor3 = color_13
					gui.BackgroundTransparency = 1
				end

				if v_85.Touch and InputMode.isTouch() then
					v_85 = v_85.Touch
				elseif v_85.Pad and InputMode.isGamepad() then
					v_85 = v_85.Pad
				end

				text_7 = v_85.Text
				v_85 = string.gsub(Keybinds.fill(t(text_7)), "%*%*(.-)%*%*", capturedVar_u_9)

				if gui.Text ~= v_85 then
					gui.Text = v_85
				end

				gui.Visible = gui.Text ~= ""
				Task.Position = UDim2.fromOffset(-12, 96)
				TweenService:Create(Task, TweenInfo.new(0.35, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), {
					["UICorner"] = nil,
					["Position"] = UDim2.fromOffset(24, 96)
				}):Play()
			end
		end
	else
		return
	end
end

local function onStepDone(param_40: number) --[[ Line: 1424 ]]
	--[[
	Upvalues:
		[1] = Steps
		[2] = label
		[3] = t
		[4] = param_2
		[5] = color_4
		[6] = gui
		[7] = Accent
		[8] = color_2
		[9] = TweenService
		[10] = Sounds
		[11] = Sounds_2
		[12] = amount
	--]]
	local Title = Steps[param_40]

	if Title then
		label.Text = "✓  " .. t(Title.Title)
	end

	param_2 = param_40
	label.TextColor3 = color_4
	gui.TextTransparency = 0.5
	Accent.BackgroundColor3 = color_2
	local state_table_7 = {
		["TextSize"] = nil,
		["BackgroundColor3"] = color_4
	}
	TweenService:Create(Accent, TweenInfo.new(0.6), state_table_7):Play()
	Sounds.flat(Sounds_2.TutorialStep, 0.5, 0.03)
	amount = 0
end

local function showNote(param_41: string, flag_31: string?, param_42: string?) --[[ Line: 1440 ]]
	--[[
	Upvalues:
		[1] = param_3
		[2] = param_4
		[3] = param_5
		[4] = text_2
		[5] = InputMode
		[6] = Keybinds
		[7] = t
		[8] = capturedVar_u_9
		[9] = amount
	--]]
	param_3 = param_41
	param_4 = flag_31
	param_5 = param_42
	local text_8 = text_2

	if flag_31 and InputMode.isTouch() then
		param_42 = flag_31
	elseif param_42 then
		if not InputMode.isGamepad() then
			param_42 = param_41
		end
	else
		param_42 = param_41
	end

	text_8.Text = string.gsub(Keybinds.fill(t(param_42)), "%*%*(.-)%*%*", capturedVar_u_9)
	amount = os.clock() + 6
end

local function bannerKeysText() --[[ Line: 1448 ]]
	--[[
	Upvalues:
		[1] = InputMode
		[2] = mark
	--]]
	if InputMode.isTouch() then
		return mark("**GO TO THE ARENA**  top right     **LOCKED ON**  lock-on     **MENU**  menu")
	else
		return mark("**{SkipTutorial}**  go to the arena      **{Lock}**  toggle lock-on      **{Menu}**  show the menu")
	end
end

local function showBanner(flag_32: boolean, flag_33: number) --[[ Line: 1457 ]]
	--[[
	Upvalues:
		[1] = Done
		[2] = label_7
		[3] = spaced
		[4] = t
		[5] = font
		[6] = color_2
		[7] = font_3
		[8] = font_4
		[9] = flag_5
		[10] = InputMode
		[11] = mark
		[12] = Keybinds
		[13] = capturedVar_u_9
		[14] = font_5
		[15] = TweenService
	--]]
	for index_27, entry_10 in Done:GetChildren() do
		if not entry_10:IsA("TextLabel") then
			continue
		end

		entry_10:Destroy()
	end

	local function line(param_43: string, param_44: number, param_45, param_46: UDim, param_47: number) --[[ Line: 1463 ]]
		--[[
		Upvalues:
			[1] = label_7
			[2] = Done
		--]]
		local v_86 = label_7(Done, param_43, param_44, param_46, param_45)
		v_86.TextXAlignment = Enum.TextXAlignment.Center
		v_86.LayoutOrder = param_47
		return v_86
	end

	local v_87 = label_7(Done, spaced(t("DOJO COMPLETE")), 42, color_2, font)
	v_87.TextXAlignment = Enum.TextXAlignment.Center
	v_87.LayoutOrder = 1
	v_87.TextWrapped = false

	if flag_32 and flag_33 > 0 then
		local v_88 = label_7(Done, t("+{xp} XP", {
			["TextXAlignment"] = nil,
			["xp"] = flag_33
		}), 30, color_2, font_3)
		v_88.TextXAlignment = Enum.TextXAlignment.Center
		v_88.LayoutOrder = 2
	end

	local v_89 = label_7(Done, t("Library open: the room on the left explains the game\'s mechanics."), 22, color_2, font_4)
	v_89.TextXAlignment = Enum.TextXAlignment.Center
	v_89.LayoutOrder = 3
	local v_90

	if InputMode.isTouch() then
		v_90 = mark("**GO TO THE ARENA**  top right     **LOCKED ON**  lock-on     **MENU**  menu")
	else
		v_90 = mark("**{SkipTutorial}**  go to the arena      **{Lock}**  toggle lock-on      **{Menu}**  show the menu")
	end

	local v_91 = label_7(Done, string.gsub(Keybinds.fill(t(v_90)), "%*%*(.-)%*%*", capturedVar_u_9), 22, color_2, font_5)
	v_91.TextXAlignment = Enum.TextXAlignment.Center
	v_91.LayoutOrder = 4
	flag_5 = v_91
	Done.Visible = true
	Done.BackgroundTransparency = 1

	for index_28, entry_11 in Done:GetChildren() do
		if not entry_11:IsA("TextLabel") then
			continue
		end

		entry_11.TextTransparency = 1
		TweenService:Create(entry_11, TweenInfo.new(0.6), {
			["%*%*(.-)%*%*"] = 0
		}):Play()
	end

	TweenService:Create(Done, TweenInfo.new(0.6), {
		["fill"] = 0.04
	}):Play()
	task.delay(10, function() --[[ Line: 1485 ]]
		--[[
		Upvalues:
			[1] = Done
			[2] = TweenService
		--]]
		for index_29, entry_12 in Done:GetChildren() do
			if not entry_12:IsA("TextLabel") then
				continue
			end

			TweenService:Create(entry_12, TweenInfo.new(1), {
				["TextSize"] = 1
			}):Play()
		end

		TweenService:Create(Done, TweenInfo.new(1), {
			["Enum"] = 1
		}):Play()
		task.delay(1, function() --[[ Line: 1492 ]]
			--[[
			Upvalues:
				[1] = Done
			--]]
			Done.Visible = false
		end)
	end)
end

local function slideDoors(Walls: userdata) --[[ Line: 1499 ]]
	--[[
	Upvalues:
		[1] = DojoLayout
		[2] = TweenService
		[3] = RunService
	--]]
	local v_92 = Walls:FindFirstChild("Walls")

	if v_92 then
		v_92 = Walls.Walls:FindFirstChild("Doors")
	end

	local Slot = Walls:GetAttribute("Slot")

	if v_92 ~= nil and type(Slot) == "number" then
		local value_51 = DojoLayout.roomFrame(Slot)

		for index_30, Parent in v_92:GetChildren() do
			if not Parent:IsA("Model") then
				continue
			end

			local ClosedZ = Parent:GetAttribute("ClosedZ")
			local OpenZ = Parent:GetAttribute("OpenZ")

			if type(ClosedZ) == "number" and type(OpenZ) == "number" then
				local Rotation = value_51:ToObjectSpace(Parent:GetPivot())
				local flag_34 = Rotation.Z - OpenZ

				if math.abs(flag_34) >= 0.05 then
					task.spawn(function() --[[ Line: 1518 ]]
						--[[
						Upvalues:
							[1] = Parent
							[2] = TweenService
							[3] = Rotation
							[4] = OpenZ
							[5] = value_51
							[6] = RunService
						--]]
						local value_52 = os.clock()

						while Parent.Parent do
							local value_53 = (os.clock() - value_52) / 1.4
							local flag_35 = math.clamp(value_53, 0, 1)
							value_53 = TweenService:GetValue(flag_35, Enum.EasingStyle.Quad, Enum.EasingDirection.InOut)
							local value_54 = Rotation.Z + (OpenZ - Rotation.Z) * value_53
							Parent:PivotTo(value_51 * CFrame.new(Rotation.X, Rotation.Y, value_54) * Rotation.Rotation)

							if flag_35 >= 1 then
								break
							end

							RunService.RenderStepped:Wait()
						end
					end)
				end
			end
		end
	end
end

local function watchRoom(flag_36: userdata) --[[ Line: 1534 ]]
	--[[
	Upvalues:
		[1] = param
		[2] = slideDoors
	--]]
	param = flag_36
	flag_36:GetAttributeChangedSignal("LibraryOpen"):Connect(function() --[[ Line: 1536 ]]
		--[[
		Upvalues:
			[1] = flag_36
			[2] = slideDoors
		--]]
		if flag_36:GetAttribute("LibraryOpen") then
			slideDoors(flag_36)
		end
	end)
end

local function setIndoors(flag_37: boolean) --[[ Line: 1545 ]]
	--[[
	Upvalues:
		[1] = flag
		[2] = UIState
		[3] = Weather
		[4] = Ambience
		[5] = DayNight
		[6] = Sounds
		[7] = Sounds_2
		[8] = TutorialMusic
		[9] = SoundService
		[10] = TweenService
		[11] = closeBookTable
		[12] = param
		[13] = TutorialStep
		[14] = param_2
		[15] = clearGuide
	--]]
	if flag_37 ~= flag then
		flag = flag_37
		UIState.InDojo = flag_37
		Weather.calm(flag_37)
		Ambience.hide(flag_37)
		DayNight.hold(flag_37 and 11 or nil)
		Sounds.setWindScale(flag_37 and 0 or 1)

		if flag_37 and (Sounds_2.TutorialMusic ~= 0 and TutorialMusic == nil) then
			local TutorialMusic_2 = Instance.new("Sound")
			TutorialMusic_2.Name = "TutorialMusic"
			TutorialMusic_2.SoundId = "rbxassetid://" .. Sounds_2.TutorialMusic
			TutorialMusic_2.Looped = true
			TutorialMusic_2.Volume = 0
			TutorialMusic_2.SoundGroup = UIState.musicGroup()
			TutorialMusic_2.Parent = SoundService
			TutorialMusic_2:Play()
			TweenService:Create(TutorialMusic_2, TweenInfo.new(2.5), {
				["RichText"] = nil,
				["Volume"] = Sounds_2.TutorialMusicVolume
			}):Play()
			TutorialMusic = TutorialMusic_2
		elseif not flag_37 and TutorialMusic then
			local TutorialMusic_3 = TutorialMusic
			TutorialMusic = nil
			local Completed = TweenService:Create(TutorialMusic_3, TweenInfo.new(1.5), {
				["RichText"] = 0
			})
			Completed.Completed:Once(function() --[[ Line: 1570 ]]
				--[[
				Upvalues:
					[1] = TutorialMusic_3
				--]]
				TutorialMusic_3:Destroy()
			end)
			Completed:Play()
		end

		if not flag_37 then
			closeBookTable.closeBook()
			param = nil
			TutorialStep = -1
			param_2 = -1
			clearGuide()
		end
	end
end

local function waitFor(param_48: (...any) -> ...any, flag_38: number) --[[ Line: 1585 ]]
	local value_55 = os.clock()

	while not param_48() do
		if flag_38 < os.clock() - value_55 then
			return false
		end

		task.wait(0.05)
	end

	return true
end

local function enter() --[[ Line: 1599 ]]
	--[[
	Upvalues:
		[1] = flag_2
		[2] = flag
		[3] = Tutorial_2
		[4] = text
		[5] = flag_3
		[6] = Loading
		[7] = waitFor
		[8] = localPlayer
		[9] = DojoLayout
		[10] = param
		[11] = CameraLock
		[12] = Menu
		[13] = Hud
		[14] = t
	--]]
	if not flag_2 and (not flag and Tutorial_2 ~= nil) then
		flag_2 = true
		flag_3 = nil
		local callback = Loading.cover()
		task.wait(0.4)
		Tutorial_2:FireServer("Start")
		waitFor(function() --[[ Line: 1608 ]]
			--[[
			Upvalues:
				[1] = text
			--]]
			return text ~= nil
		end, 20)

		if nil == "Entered" then
			waitFor(function() --[[ Line: 1612 ]]
				--[[
				Upvalues:
					[1] = localPlayer
					[2] = DojoLayout
					[3] = param
				--]]
				local character_3 = localPlayer.Character
				local v_93

				if character_3 then
					v_93 = character_3:FindFirstChildOfClass("Humanoid")
				else
					v_93 = character_3
				end

				if v_93 == nil or v_93.Health <= 0 then
					v_93 = nil
				else
					v_93 = character_3:FindFirstChild("HumanoidRootPart")
				end

				local flag_39 = v_93 ~= nil and DojoLayout.inDojo(v_93.Position)

				if flag_39 then
					if param == nil then
						flag_39 = false
					else
						flag_39 = param:FindFirstChild("Hall") ~= nil
					end
				end

				return flag_39
			end, 10)
			CameraLock.resetLook()
			callback()
		else
			if localPlayer.Character == nil then
				Menu.spawnInArena()
				task.wait(1)
			end

			callback(true)
			Hud.notice(flag_3 or t("The dojo can\'t be opened right now."), 4)
		end

		flag_2 = false
	end
end
closeBookTable.enter = enter

local function skip() --[[ Line: 1637 ]]
	--[[
	Upvalues:
		[1] = flag_2
		[2] = flag
		[3] = Tutorial_2
		[4] = text
		[5] = localPlayer
		[6] = Steps
		[7] = Loading
		[8] = SwordController
		[9] = waitFor
		[10] = DojoLayout
		[11] = CameraLock
		[12] = Hud
		[13] = t
	--]]
	if not flag_2 and (flag and Tutorial_2 ~= nil) then
		flag_2 = true
		local TutorialStep_2 = localPlayer:GetAttribute("TutorialStep")
		local flag_40

		if type(TutorialStep_2) == "number" then
			flag_40 = #Steps < TutorialStep_2
		else
			flag_40 = false
		end

		local callback_2 = Loading.cover()
		task.wait(0.4)
		SwordController.stowNow()
		Tutorial_2:FireServer("Skip")
		waitFor(function() --[[ Line: 1651 ]]
			--[[
			Upvalues:
				[1] = text
			--]]
			return text == "Left"
		end, 8)
		waitFor(function() --[[ Line: 1654 ]]
			--[[
			Upvalues:
				[1] = localPlayer
				[2] = DojoLayout
			--]]
			local character_4 = localPlayer.Character
			local v_94

			if character_4 then
				v_94 = character_4:FindFirstChildOfClass("Humanoid")
			else
				v_94 = character_4
			end

			if v_94 == nil or v_94.Health <= 0 then
				v_94 = nil
			else
				v_94 = character_4:FindFirstChild("HumanoidRootPart")
			end

			return v_94 == nil and true or not DojoLayout.inDojo(v_94.Position)
		end, 5)
		CameraLock.resetLook()
		callback_2()

		if nil == "Left" and not flag_40 then
			Hud.notice(t("Tutorial skipped. Replay it any time from DOJO in the menu."), 5)
		end

		flag_2 = false
	end
end
closeBookTable.skip = skip

local function leave() --[[ Line: 1667 ]]
	--[[
	Upvalues:
		[1] = flag_2
		[2] = flag
		[3] = Tutorial_2
		[4] = text
		[5] = TweenService
		[6] = frame
		[7] = waitFor
		[8] = localPlayer
		[9] = DojoLayout
		[10] = CameraLock
	--]]
	if not flag_2 and (flag and Tutorial_2 ~= nil) then
		flag_2 = true
		text = nil
		TweenService:Create(frame, TweenInfo.new(0.3), {
			["BackgroundTransparency"] = 0
		}):Play()
		task.wait(0.35)
		Tutorial_2:FireServer("Leave")
		waitFor(function() --[[ Line: 1676 ]]
			--[[
			Upvalues:
				[1] = text
			--]]
			return text == "Left"
		end, 8)
		waitFor(function() --[[ Line: 1679 ]]
			--[[
			Upvalues:
				[1] = localPlayer
				[2] = DojoLayout
			--]]
			local character_5 = localPlayer.Character
			local v_95

			if character_5 then
				v_95 = character_5:FindFirstChildOfClass("Humanoid")
			else
				v_95 = character_5
			end

			if v_95 == nil or v_95.Health <= 0 then
				v_95 = nil
			else
				v_95 = character_5:FindFirstChild("HumanoidRootPart")
			end

			return v_95 == nil and true or not DojoLayout.inDojo(v_95.Position)
		end, 5)
		CameraLock.resetLook()
		task.wait(0.3)
		TweenService:Create(frame, TweenInfo.new(0.6), {
			["BackgroundTransparency"] = 1
		}):Play()
		flag_2 = false
	end
end
closeBookTable.leave = leave

local function fitPage() --[[ Line: 1697 ]]
	--[[
	Upvalues:
		[1] = DojoBook
		[2] = Page
		[3] = Measure
		[4] = gui_2
		[5] = label_3
		[6] = TopicTable
		[7] = NotePaper
		[8] = label_4
	--]]
	local UIScale = DojoBook:FindFirstChildOfClass("UIScale")
	local Scale = (not UIScale or UIScale.Scale <= 0) and 1 or UIScale.Scale
	local capturedVar_u_96 = Page.Size.X.Offset - 72

	local function height(LineHeight: userdata, param_49: number) --[[ Line: 1701 ]]
		--[[
		Upvalues:
			[1] = Measure
			[2] = capturedVar_u_96
			[3] = Scale
		--]]
		Measure.FontFace = LineHeight.FontFace
		Measure.TextSize = param_49
		Measure.LineHeight = LineHeight.LineHeight
		Measure.Size = UDim2.fromOffset(capturedVar_u_96, 4000)
		Measure.Text = LineHeight.Text
		return Measure.TextBounds.Y / Scale
	end

	local value_56 = Page.Size.Y.Offset - 120
	local LineHeight_2 = gui_2
	Measure.FontFace = LineHeight_2.FontFace
	Measure.TextSize = gui_2.TextSize
	Measure.LineHeight = LineHeight_2.LineHeight
	Measure.Size = UDim2.fromOffset(capturedVar_u_96, 4000)
	Measure.Text = LineHeight_2.Text
	local value_57 = value_56 - Measure.TextBounds.Y / Scale
	local LineHeight_3 = label_3
	Measure.FontFace = LineHeight_3.FontFace
	Measure.TextSize = label_3.TextSize
	Measure.LineHeight = LineHeight_3.LineHeight
	Measure.Size = UDim2.fromOffset(capturedVar_u_96, 4000)
	Measure.Text = LineHeight_3.Text
	local flag_41 = value_57 - Measure.TextBounds.Y / Scale - 1 - 30
	local TextSize = (not TopicTable or TopicTable.Topic ~= "TempleNote") and 17 or NotePaper.TextSize

	while TextSize > 13 do
		local LineHeight_4 = label_4
		Measure.FontFace = LineHeight_4.FontFace
		Measure.TextSize = TextSize
		Measure.LineHeight = LineHeight_4.LineHeight
		Measure.Size = UDim2.fromOffset(capturedVar_u_96, 4000)
		Measure.Text = LineHeight_4.Text

		if flag_41 >= Measure.TextBounds.Y / Scale then
			break
		end

		local v_97 = TextSize - 1
	end

	label_4.TextSize = TextSize
end

local function showPage() --[[ Line: 1718 ]]
	--[[
	Upvalues:
		[1] = TopicTable
		[2] = DojoBooks
		[3] = label_3
		[4] = t
		[5] = label_4
		[6] = NotePaper
		[7] = font
		[8] = font_2
		[9] = color_6
		[10] = label_5
		[11] = capturedVar_u_7
		[12] = InputMode
		[13] = fitPage
	--]]
	if TopicTable == nil then
		return
	else
		local Title_2 = DojoBooks.Topics[Topic.Topic]

		if Title_2 ~= nil then
			local entry_13 = DojoBooks.pages(Topic.Topic)
			local v_98 = Topic.Page
			local v_99 = #entry_13
			Topic.Page = math.clamp(v_98, 1, v_99)
			label_3.Text = t(Title_2.Title)
			label_4.Text = entry_13[Topic.Page]
			local color_14 = Topic.Topic == "TempleNote"
			v_99 = label_3

			if color_14 then
				v_98 = NotePaper.font(label_3.Text)
			else
				v_98 = font
			end

			v_99.FontFace = v_98
			label_3.TextSize = not color_14 and 32 or NotePaper.TitleSize
			v_99 = label_4

			if color_14 then
				v_98 = NotePaper.font(label_4.Text)
			else
				v_98 = font_2
			end

			v_99.FontFace = v_98
			v_99 = label_4

			if color_14 then
				v_98 = NotePaper.Ink
			else
				v_98 = color_6
			end

			v_99.TextColor3 = v_98
			v_99 = label_3

			if color_14 then
				local Ink = NotePaper.Ink
			else
				color_14 = color_6
			end

			v_99.TextColor3 = color_14
			label_5.Text = string.format("%d / %d", Topic.Page, #entry_13)
			entry_13 = capturedVar_u_7

			if InputMode.isTouch() then
				local Topic = t("CLOSE")
			else
				local Topic = t("CLOSE  (E)")
			end

			entry_13.Text = Topic
			fitPage()
		end
	end
end

local function kindWord(flag_42: string?) --[[ Line: 1744 ]]
	--[[
	Upvalues:
		[1] = spaced
		[2] = t
	--]]
	local v_100

	if flag_42 == "Scroll" then
		v_100 = t("SCROLL")
	elseif flag_42 == "Note" then
		v_100 = t("NOTE")
	else
		v_100 = t("BOOK")
	end

	return spaced(v_100)
end

local function openBook(self: string, flag_43: string?) --[[ Line: 1748 ]]
	--[[
	Upvalues:
		[1] = DojoBooks
		[2] = TopicTable
		[3] = amount_2
		[4] = UIState
		[5] = ProximityPromptService
		[6] = gui_2
		[7] = spaced
		[8] = t
		[9] = flag_6
		[10] = Page
		[11] = NotePaper
		[12] = capturedVar_u_8
		[13] = frame_2
		[14] = capturedVar_u_5
		[15] = capturedVar_u_6
		[16] = label_5
		[17] = showPage
		[18] = DojoBook
		[19] = Sounds
		[20] = Sounds_2
	--]]
	if DojoBooks.Topics[self] ~= nil then
		TopicTable = {
			[1] = nil,
			[2] = 1,
			["Topic"] = self
		}
		amount_2 = os.clock()
		UIState.Reading = true

		local function v_101() --[[ Line: 1755 ]]
			--[[
			Upvalues:
				[1] = ProximityPromptService
			--]]
			ProximityPromptService.Enabled = false
		end

		pcall(v_101)
		local TextSize_2 = gui_2
		local v_102

		if flag_43 == "Scroll" then
			v_102 = t("SCROLL")
		elseif flag_43 == "Note" then
			v_102 = t("NOTE")
		else
			v_102 = t("BOOK")
		end

		TextSize_2.Text = spaced(v_102)
		flag_6 = flag_43
		local Page_2 = Page
		local v_103

		if flag_43 == "Scroll" then
			v_103 = UDim2.fromOffset(470, 560)
		elseif flag_43 == "Note" then
			v_103 = UDim2.fromOffset(460, 380)
		else
			v_103 = UDim2.fromOffset(640, 470)
		end

		Page_2.Size = v_103
		local flag_44 = self == "TempleNote"

		if flag_44 then
			Page.Size = UDim2.fromOffset(NotePaper.ReaderSize.X, NotePaper.ReaderSize.Y)
		end

		capturedVar_u_8.Visible = flag_44
		frame_2.Visible = not flag_44
		Page:FindFirstChild("RodTop").Visible = flag_43 == "Scroll"
		Page:FindFirstChild("RodBottom").Visible = flag_43 == "Scroll"
		local v_104 = flag_43 ~= "Note"
		local v_105 = capturedVar_u_6
		local label_8 = label_5
		capturedVar_u_5.Visible = v_104
		v_105.Visible = v_104
		label_8.Visible = v_104
		showPage()
		DojoBook.Enabled = true
		Sounds.flat(Sounds_2.UIClick, Sounds_2.UIVolume * 0.6, 0.04)
	end
end
closeBookTable.openBook = openBook

local function turn(self_2: number) --[[ Line: 1778 ]]
	--[[
	Upvalues:
		[1] = TopicTable
		[2] = showPage
	--]]
	if TopicTable then
		TopicTable.Page = TopicTable.Page + self_2
		showPage()
	end
end
closeBookTable.turn = turn

local function closeBook() --[[ Line: 1785 ]]
	--[[
	Upvalues:
		[1] = TopicTable
		[2] = DojoBook
		[3] = UIState
		[4] = ProximityPromptService
	--]]
	if TopicTable ~= nil then
		TopicTable = nil
		DojoBook.Enabled = false
		task.delay(0.15, function() --[[ Line: 1792 ]]
			--[[
			Upvalues:
				[1] = TopicTable
				[2] = UIState
			--]]
			if TopicTable == nil then
				UIState.Reading = false
			end
		end)
		task.delay(0.3, function() --[[ Line: 1797 ]]
			--[[
			Upvalues:
				[1] = TopicTable
				[2] = ProximityPromptService
			--]]
			if TopicTable == nil then
				local function v_106() --[[ Line: 1799 ]]
					--[[
					Upvalues:
						[1] = ProximityPromptService
					--]]
					ProximityPromptService.Enabled = true
				end

				pcall(v_106)
			end
		end)
	end
end
closeBookTable.closeBook = closeBook

local function buildSkip() --[[ Line: 1811 ]]
	--[[
	Upvalues:
		[1] = Skip
		[2] = color
		[3] = color_4
		[4] = uiStyle_2
		[5] = Key
		[6] = font_5
		[7] = Keybinds
		[8] = Words
		[9] = color_2
		[10] = t
		[11] = closeBookTable
		[12] = Tutorial_3
	--]]
	Skip = Instance.new("TextButton")
	Skip.Name = "Skip"
	Skip.Text = ""
	Skip.AutoButtonColor = false
	Skip.AnchorPoint = Vector2.new(1, 0)
	Skip.Position = UDim2.new(1, -24, 0, 96)
	Skip.Size = UDim2.fromOffset(0, 0)
	Skip.AutomaticSize = Enum.AutomaticSize.XY
	Skip.BackgroundColor3 = color
	Skip.BackgroundTransparency = 0.04
	Skip.BorderSizePixel = 0
	local uiStyle_11 = Instance.new("UIStroke")
	uiStyle_11.Color = color_4
	uiStyle_11.Thickness = 3
	uiStyle_11.ApplyStrokeMode = Enum.ApplyStrokeMode.Border
	uiStyle_11.Parent = Skip
	uiStyle_2 = Instance.new("UIPadding")
	uiStyle_2.PaddingLeft = UDim.new(0, 12)
	uiStyle_2.PaddingRight = UDim.new(0, 18)
	uiStyle_2.PaddingTop = UDim.new(0, 10)
	uiStyle_2.PaddingBottom = UDim.new(0, 10)
	uiStyle_2.Parent = Skip
	local uiStyle_12 = Instance.new("UIListLayout")
	uiStyle_12.FillDirection = Enum.FillDirection.Horizontal
	uiStyle_12.VerticalAlignment = Enum.VerticalAlignment.Center
	uiStyle_12.Padding = UDim.new(0, 14)
	uiStyle_12.SortOrder = Enum.SortOrder.LayoutOrder
	uiStyle_12.Parent = Skip
	Key = Instance.new("TextLabel")
	Key.Name = "Key"
	Key.LayoutOrder = 1
	Key.Size = UDim2.fromOffset(42, 42)
	Key.AutomaticSize = Enum.AutomaticSize.X
	Key.BackgroundColor3 = color_4
	Key.BorderSizePixel = 0
	Key.Font = font_5
	Key.TextSize = 28
	Key.TextColor3 = color
	Key.Text = string.upper(Keybinds.label("SkipTutorial"))
	local uDim_3 = UDim.new(0, 8)
	local uiStyle_13 = Instance.new("UICorner")
	uiStyle_13.CornerRadius = uDim_3
	uiStyle_13.Parent = Key
	local uiStyle_14 = Instance.new("UIPadding")
	uiStyle_14.PaddingLeft = UDim.new(0, 10)
	uiStyle_14.PaddingRight = UDim.new(0, 10)
	uiStyle_14.Parent = Key
	Key.Parent = Skip
	Words = Instance.new("TextLabel")
	Words.Name = "Words"
	Words.LayoutOrder = 2
	Words.BackgroundTransparency = 1
	Words.Size = UDim2.fromOffset(0, 42)
	Words.AutomaticSize = Enum.AutomaticSize.X
	Words.Font = font_5
	Words.TextSize = 24
	Words.TextColor3 = color_2
	Words.Text = t("SKIP TUTORIAL")
	Words.Parent = Skip
	Skip.Activated:Connect(function() --[[ Line: 1864 ]]
		--[[
		Upvalues:
			[1] = closeBookTable
		--]]
		task.spawn(closeBookTable.skip)
	end)
	Skip.Parent = Tutorial_3
end

local function buildMenuHint() --[[ Line: 1876 ]]
	--[[
	Upvalues:
		[1] = MenuHint
		[2] = color
		[3] = Key_2
		[4] = color_2
		[5] = font_5
		[6] = Keybinds
		[7] = Language
		[8] = Tutorial_3
	--]]
	MenuHint = Instance.new("Frame")
	MenuHint.Name = "MenuHint"
	MenuHint.AnchorPoint = Vector2.new(1, 0)
	MenuHint.Position = UDim2.new(1, -24, 0, 172)
	MenuHint.Size = UDim2.fromOffset(0, 0)
	MenuHint.AutomaticSize = Enum.AutomaticSize.XY
	MenuHint.BackgroundColor3 = color
	MenuHint.BackgroundTransparency = 0.04
	MenuHint.BorderSizePixel = 0
	local uiStyle_15 = Instance.new("UIPadding")
	uiStyle_15.PaddingLeft = UDim.new(0, 10)
	uiStyle_15.PaddingRight = UDim.new(0, 16)
	uiStyle_15.PaddingTop = UDim.new(0, 8)
	uiStyle_15.PaddingBottom = UDim.new(0, 8)
	uiStyle_15.Parent = MenuHint
	uiStyle_15 = Instance.new("UIListLayout")
	uiStyle_15.FillDirection = Enum.FillDirection.Horizontal
	uiStyle_15.VerticalAlignment = Enum.VerticalAlignment.Center
	uiStyle_15.Padding = UDim.new(0, 12)
	uiStyle_15.SortOrder = Enum.SortOrder.LayoutOrder
	uiStyle_15.Parent = MenuHint
	Key_2 = Instance.new("TextLabel")
	Key_2.Name = "Key"
	Key_2.LayoutOrder = 1
	Key_2.Size = UDim2.fromOffset(34, 34)
	Key_2.AutomaticSize = Enum.AutomaticSize.X
	Key_2.BackgroundColor3 = color_2
	Key_2.BorderSizePixel = 0
	Key_2.Font = font_5
	Key_2.TextSize = 22
	Key_2.TextColor3 = color
	Key_2.Text = string.upper(Keybinds.label("Menu"))
	local uDim_4 = UDim.new(0, 6)
	local v_107 = Instance.new("UICorner")
	v_107.CornerRadius = uDim_4
	v_107.Parent = Key_2
	v_107 = Instance.new("UIPadding")
	v_107.PaddingLeft = UDim.new(0, 8)
	v_107.PaddingRight = UDim.new(0, 8)
	v_107.Parent = Key_2
	Key_2.Parent = MenuHint
	v_107 = Instance.new("TextLabel")
	v_107.Name = "Words"
	v_107.LayoutOrder = 2
	v_107.BackgroundTransparency = 1
	v_107.Size = UDim2.fromOffset(0, 34)
	v_107.AutomaticSize = Enum.AutomaticSize.X
	v_107.Font = font_5
	v_107.TextSize = 20
	v_107.TextColor3 = color_2
	Language.bind(v_107, "MAIN MENU")
	v_107.Parent = MenuHint
	MenuHint.Parent = Tutorial_3
end

local function buildPanel() --[[ Line: 1929 ]]
	--[[
	Upvalues:
		[1] = Tutorial_3
		[2] = ScreenScale
		[3] = Task
		[4] = color
		[5] = Accent
		[6] = color_4
		[7] = capturedVar_u_3
		[8] = label_7
		[9] = color_3
		[10] = font_5
		[11] = label
		[12] = color_2
		[13] = font_2
		[14] = gui
		[15] = font_4
		[16] = uiStyle
		[17] = Guide
		[18] = vector2
		[19] = Drawing
		[20] = Phases
		[21] = capturedVar_u_4
		[22] = font_3
		[23] = label_2
		[24] = text_2
		[25] = color_5
		[26] = MouseTip
		[27] = capturedVar_u_1
		[28] = Keybinds
		[29] = t
		[30] = capturedVar_u_9
		[31] = buildSkip
		[32] = buildMenuHint
		[33] = Done
		[34] = localPlayer
		[35] = frame
	--]]
	Tutorial_3 = Instance.new("ScreenGui")
	Tutorial_3.Name = "Tutorial"
	Tutorial_3.ResetOnSpawn = false
	Tutorial_3.IgnoreGuiInset = true
	Tutorial_3.DisplayOrder = 4
	Tutorial_3.ZIndexBehavior = Enum.ZIndexBehavior.Sibling
	Tutorial_3.Enabled = false
	ScreenScale.apply(Tutorial_3)
	Task = Instance.new("Frame")
	Task.Name = "Task"
	Task.BackgroundColor3 = color
	Task.BackgroundTransparency = 0.04
	Task.BorderSizePixel = 0
	Task.Position = UDim2.fromOffset(24, 96)
	Task.Size = UDim2.fromOffset(500, 0)
	Task.AutomaticSize = Enum.AutomaticSize.Y
	Task.Parent = Tutorial_3
	Accent = Instance.new("Frame")
	Accent.Name = "Accent"
	Accent.BackgroundColor3 = color_4
	Accent.BorderSizePixel = 0
	Accent.Size = UDim2.new(0, 4, 1, 0)
	Accent.Parent = Task
	local Content = Instance.new("Frame")
	Content.Name = "Content"
	Content.BackgroundTransparency = 1
	Content.Size = UDim2.fromScale(1, 0)
	Content.AutomaticSize = Enum.AutomaticSize.Y
	Content.Parent = Task
	local v_108 = Instance.new("UIPadding")
	v_108.PaddingLeft = UDim.new(0, 24)
	v_108.PaddingRight = UDim.new(0, 20)
	v_108.PaddingTop = UDim.new(0, 16)
	v_108.PaddingBottom = UDim.new(0, 16)
	v_108.Parent = Content
	v_108 = Instance.new("UIListLayout")
	v_108.Padding = UDim.new(0, 10)
	v_108.SortOrder = Enum.SortOrder.LayoutOrder
	v_108.Parent = Content
	capturedVar_u_3 = label_7(Content, "", 17, color_3, font_5)
	capturedVar_u_3.LayoutOrder = 1
	label = label_7(Content, "", 38, color_2, font_2)
	label.LayoutOrder = 2
	gui = label_7(Content, "", 21, color_2, font_4)
	gui.LayoutOrder = 3
	gui.LineHeight = 1.1
	uiStyle = Instance.new("UIPadding")
	uiStyle.Parent = gui
	gui.BorderColor3 = color_4
	Guide = Instance.new("Frame")
	Guide.Name = "Guide"
	Guide.BackgroundTransparency = 1
	Guide.Size = UDim2.new(1, 0, 0, vector2.Y)
	Guide.LayoutOrder = 4
	Guide.Parent = Content
	Drawing = Instance.new("Frame")
	Drawing.Name = "Drawing"
	Drawing.BackgroundTransparency = 1
	Drawing.Size = UDim2.fromOffset(vector2.X, vector2.Y)
	Drawing.Parent = Guide
	Phases = Instance.new("Frame")
	Phases.Name = "Phases"
	Phases.BackgroundTransparency = 1
	Phases.Position = UDim2.fromOffset(vector2.X + 16, 0)
	Phases.Size = UDim2.new(1, -(vector2.X + 16), 1, 0)
	Phases.Parent = Guide
	v_108 = Instance.new("UIListLayout")
	v_108.Padding = UDim.new(0, 10)
	v_108.SortOrder = Enum.SortOrder.LayoutOrder
	v_108.VerticalAlignment = Enum.VerticalAlignment.Center
	v_108.Parent = Phases
	capturedVar_u_4 = label_7(Content, "", 30, color_2, font_3)
	capturedVar_u_4.LayoutOrder = 5
	label_2 = label_7(Content, "", 20, color_3, font_4)
	label_2.LayoutOrder = 6
	text_2 = label_7(Content, "", 20, color_5, font_4)
	text_2.LayoutOrder = 7
	v_108 = Instance.new("Frame")
	v_108.BackgroundColor3 = color_2
	v_108.BackgroundTransparency = 0.8
	v_108.BorderSizePixel = 0
	v_108.Size = UDim2.new(1, 0, 0, 1)
	v_108.LayoutOrder = 8
	v_108.Parent = Content
	v_108 = capturedVar_u_1
	MouseTip = label_7(Content, string.gsub(Keybinds.fill(t(v_108)), "%*%*(.-)%*%*", capturedVar_u_9), 16, color_3, font_4)
	MouseTip.Name = "MouseTip"
	MouseTip.LayoutOrder = 9
	buildSkip()
	buildMenuHint()
	Done = Instance.new("Frame")
	Done.Name = "Done"
	Done.AnchorPoint = Vector2.new(0.5, 0)
	Done.Position = UDim2.new(0.5, 0, 0, 180)
	Done.Size = UDim2.fromOffset(720, 0)
	Done.AutomaticSize = Enum.AutomaticSize.Y
	Done.BackgroundColor3 = color
	Done.BackgroundTransparency = 1
	Done.BorderSizePixel = 0
	Done.Visible = false
	Done.Parent = Tutorial_3
	v_108 = Instance.new("UIPadding")
	v_108.PaddingTop = UDim.new(0, 18)
	v_108.PaddingBottom = UDim.new(0, 18)
	v_108.PaddingLeft = UDim.new(0, 24)
	v_108.PaddingRight = UDim.new(0, 24)
	v_108.Parent = Done
	v_108 = Instance.new("UIListLayout")
	v_108.Padding = UDim.new(0, 8)
	v_108.SortOrder = Enum.SortOrder.LayoutOrder
	v_108.HorizontalAlignment = Enum.HorizontalAlignment.Center
	v_108.Parent = Done
	Tutorial_3.Parent = localPlayer:WaitForChild("PlayerGui")
	v_108 = Instance.new("ScreenGui")
	v_108.Name = "DojoFade"
	v_108.ResetOnSpawn = false
	v_108.IgnoreGuiInset = true
	v_108.ScreenInsets = Enum.ScreenInsets.None
	v_108.ClipToDeviceSafeArea = false
	v_108.DisplayOrder = 60
	frame = Instance.new("Frame")
	frame.BackgroundColor3 = Color3.new(0, 0, 0)
	frame.BackgroundTransparency = 1
	frame.BorderSizePixel = 0
	frame.Size = UDim2.fromScale(1, 1)
	frame.Active = false
	frame.Parent = v_108
	v_108.Parent = localPlayer:WaitForChild("PlayerGui")
end

local function bookButton(param_50: userdata, text_9: string, param_51: userdata, position: userdata, ActivatedCallback: (...any) -> ...any) --[[ Line: 2071 ]]
	--[[
	Upvalues:
		[1] = font_2
		[2] = color_6
		[3] = color_4
	--]]
	local button_2 = Instance.new("TextButton")
	button_2.BackgroundTransparency = 1
	button_2.AutoButtonColor = false
	button_2.AnchorPoint = param_51
	button_2.Position = position
	button_2.Size = UDim2.fromOffset(120, 30)
	button_2.FontFace = font_2
	button_2.TextSize = 18
	button_2.TextColor3 = color_6
	button_2.Text = text_9
	button_2.Activated:Connect(ActivatedCallback)
	button_2.MouseEnter:Connect(function() --[[ Line: 2083 ]]
		--[[
		Upvalues:
			[1] = button_2
			[2] = color_4
		--]]
		button_2.TextColor3 = color_4
	end)
	button_2.MouseLeave:Connect(function() --[[ Line: 2086 ]]
		--[[
		Upvalues:
			[1] = button_2
			[2] = color_6
		--]]
		button_2.TextColor3 = color_6
	end)
	button_2.Parent = param_50
	return button_2
end

local function buildBook() --[[ Line: 2093 ]]
	--[[
	Upvalues:
		[1] = DojoBook
		[2] = ScreenScale
		[3] = Page
		[4] = color_8
		[5] = capturedVar_u_8
		[6] = NotePaper
		[7] = gui_2
		[8] = label_7
		[9] = color_7
		[10] = font_5
		[11] = label_3
		[12] = color_6
		[13] = font
		[14] = frame_2
		[15] = label_4
		[16] = font_2
		[17] = Measure
		[18] = label_5
		[19] = capturedVar_u_5
		[20] = bookButton
		[21] = closeBookTable
		[22] = Language
		[23] = mark
		[24] = capturedVar_u_6
		[25] = capturedVar_u_7
		[26] = t
		[27] = localPlayer
	--]]
	DojoBook = Instance.new("ScreenGui")
	DojoBook.Name = "DojoBook"
	DojoBook.ResetOnSpawn = false
	DojoBook.IgnoreGuiInset = true
	DojoBook.ZIndexBehavior = Enum.ZIndexBehavior.Sibling
	DojoBook.DisplayOrder = 20
	DojoBook.Enabled = false
	ScreenScale.apply(DojoBook)
	local frame_9 = Instance.new("Frame")
	frame_9.BackgroundColor3 = Color3.new(0, 0, 0)
	frame_9.BackgroundTransparency = 0.45
	frame_9.BorderSizePixel = 0
	frame_9.Size = UDim2.fromScale(1, 1)
	frame_9.Parent = DojoBook
	Page = Instance.new("Frame")
	Page.Name = "Page"
	Page.AnchorPoint = Vector2.new(0.5, 0.5)
	Page.Position = UDim2.fromScale(0.5, 0.5)
	Page.Size = UDim2.fromOffset(640, 470)
	Page.BackgroundColor3 = color_8
	Page.BorderSizePixel = 0
	Page.Parent = DojoBook
	capturedVar_u_8 = NotePaper.decorate(Page)
	capturedVar_u_8.Visible = false

	for index_31, entry_14 in { "RodTop", "RodBottom" } do
		local frame_10 = Instance.new("Frame")
		frame_10.Name = entry_14
		frame_10.BackgroundColor3 = Color3.fromRGB(38, 28, 22)
		frame_10.BorderSizePixel = 0
		frame_10.AnchorPoint = Vector2.new(0.5, entry_14 == "RodTop" and 1 or 0)
		frame_10.Position = UDim2.fromScale(0.5, entry_14 == "RodTop" and 0 or 1)
		frame_10.Size = UDim2.new(1, 40, 0, 12)
		frame_10.Parent = Page
	end

	local frame_11 = Instance.new("Frame")
	frame_11.BackgroundTransparency = 1
	frame_11.Size = UDim2.new(1, -72, 1, -120)
	frame_11.Position = UDim2.fromOffset(36, 30)
	frame_11.Parent = Page
	local uiStyle_16 = Instance.new("UIListLayout")
	uiStyle_16.Padding = UDim.new(0, 10)
	uiStyle_16.SortOrder = Enum.SortOrder.LayoutOrder
	uiStyle_16.Parent = frame_11
	gui_2 = label_7(frame_11, "B O O K", 12, color_7, font_5)
	gui_2.LayoutOrder = 1
	label_3 = label_7(frame_11, "", 32, color_6, font)
	label_3.LayoutOrder = 2
	local frame_12 = Instance.new("Frame")
	frame_12.BackgroundColor3 = color_6
	frame_12.BorderSizePixel = 0
	frame_12.Size = UDim2.fromOffset(120, 1)
	frame_12.LayoutOrder = 3
	frame_12.Parent = frame_11
	frame_2 = frame_12
	label_4 = label_7(frame_11, "", 17, color_6, font_2)
	label_4.LayoutOrder = 4
	label_4.LineHeight = 1.2
	Measure = Instance.new("TextLabel")
	Measure.Name = "Measure"
	Measure.BackgroundTransparency = 1
	Measure.TextTransparency = 1
	Measure.TextWrapped = true
	Measure.RichText = true
	Measure.TextXAlignment = Enum.TextXAlignment.Left
	Measure.Visible = false
	Measure.Size = UDim2.fromOffset(568, 4000)
	Measure.Parent = DojoBook
	label_5 = Instance.new("TextLabel")
	label_5.BackgroundTransparency = 1
	label_5.AnchorPoint = Vector2.new(0.5, 1)
	label_5.Position = UDim2.new(0.5, 0, 1, -22)
	label_5.Size = UDim2.fromOffset(100, 24)
	label_5.FontFace = font_2
	label_5.TextSize = 15
	label_5.TextColor3 = color_7
	label_5.Parent = Page
	capturedVar_u_5 = bookButton(Page, "", Vector2.new(0, 1), UDim2.new(0, 26, 1, -18), function() --[[ Line: 2170 ]]
		--[[
		Upvalues:
			[1] = closeBookTable
		--]]
		closeBookTable.turn(-1)
	end)
	Language.bind(capturedVar_u_5, mark("‹  BACK"))
	capturedVar_u_6 = bookButton(Page, "", Vector2.new(1, 1), UDim2.new(1, -26, 1, -18), function() --[[ Line: 2174 ]]
		--[[
		Upvalues:
			[1] = closeBookTable
		--]]
		closeBookTable.turn(1)
	end)
	Language.bind(capturedVar_u_6, mark("NEXT  ›"))
	capturedVar_u_7 = bookButton(Page, t("CLOSE  (E)"), Vector2.new(1, 0), UDim2.new(1, -18, 0, 14), closeBookTable.closeBook)
	capturedVar_u_7.TextSize = 14
	DojoBook.Parent = localPlayer:WaitForChild("PlayerGui")
end

local function update() --[[ Line: 2185 ]]
	--[[
	Upvalues:
		[1] = TopicTable
		[2] = UIState
		[3] = closeBookTable
		[4] = localPlayer
		[5] = Tutorial_3
		[6] = flag
		[7] = Steps
		[8] = color_3
		[9] = param_2
		[10] = hintFor
		[11] = showFix
		[12] = label_2
		[13] = Keybinds
		[14] = t
		[15] = capturedVar_u_9
		[16] = text_2
		[17] = amount
		[18] = Task
		[19] = playGuide
	--]]
	if TopicTable and UIState.MenuOpen then
		closeBookTable.closeBook()
	end

	local character_6 = localPlayer.Character

	if character_6 then
		local v_113 = character_6:FindFirstChildOfClass("Humanoid")
	else
		local v_113 = character_6
	end

	if v_113 == nil or v_113.Health <= 0 then
		local v_113 = nil
	else
		local v_113 = character_6:FindFirstChild("HumanoidRootPart")
	end

	local flag_45 = v_113 ~= nil
	local v_113 = localPlayer:GetAttribute("TutorialStep")
	local v_114 = Tutorial_3
	local flag_46 = flag and (flag_45 and (type(v_113) == "number" and not (UIState.MenuOpen or UIState.Reading)))

	if flag_46 then
		flag_46 = not UIState.HideUI
	end

	v_114.Enabled = flag_46

	if Tutorial_3.Enabled then
		if type(v_113) == "number" then
			local v_115 = Steps[v_113]
		else
			flag_46 = nil
		end

		v_114 = color_3

		if flag_46 and v_113 ~= param_2 then
			flag_45, v_114, v_113 = hintFor(flag_46)
		else
			v_113 = nil
			flag_45 = nil
		end

		if flag_46 then
			showFix(flag_46, v_113, flag_45)
		end

		if v_113 then
			flag_45 = nil
		end

		label_2.Visible = flag_45 ~= nil

		if flag_45 then
			v_113 = string.gsub(Keybinds.fill(t(flag_45)), "%*%*(.-)%*%*", capturedVar_u_9)

			if label_2.Text ~= v_113 then
				label_2.Text = v_113
			end

			label_2.TextColor3 = v_114
		end

		text_2.Visible = os.clock() < amount

		if Task.Visible then
			playGuide()
		end
	end
end

local function redraw() --[[ Line: 2226 ]]
	--[[
	Upvalues:
		[1] = InputMode
		[2] = MouseTip
		[3] = capturedVar_u_2
		[4] = capturedVar_u_1
		[5] = Keybinds
		[6] = t
		[7] = capturedVar_u_9
		[8] = Key
		[9] = uiStyle_2
		[10] = Key_2
		[11] = MenuHint
		[12] = param_3
		[13] = text_2
		[14] = param_4
		[15] = param_5
		[16] = flag_5
		[17] = mark
		[18] = TopicTable
		[19] = showPage
		[20] = gui_2
		[21] = flag_6
		[22] = spaced
		[23] = localPlayer
		[24] = Steps
		[25] = TutorialStep
		[26] = flag_4
		[27] = buildGuide
		[28] = uiStyle
		[29] = gui
		[30] = color_13
	--]]
	local uiStyle_17 = InputMode.isTouch()
	local v_116 = MouseTip
	local v_117

	if InputMode.isGamepad() then
		v_117 = ""
	else
		if uiStyle_17 then
			local v_123 = capturedVar_u_2
		else
			local v_123 = capturedVar_u_1
		end

		v_117 = string.gsub(Keybinds.fill(t(v_123)), "%*%*(.-)%*%*", capturedVar_u_9)
	end

	v_116.Text = v_117
	Key.Text = string.upper(Keybinds.label("SkipTutorial"))
	Key.Visible = not uiStyle_17
	uiStyle_2.PaddingLeft = UDim.new(0, uiStyle_17 and 18 or 12)
	Key_2.Text = string.upper(Keybinds.label("Menu"))
	MenuHint.Visible = not uiStyle_17

	if param_3 then
		v_117 = text_2

		if uiStyle_17 and param_4 then
			uiStyle_17 = param_4
		elseif param_5 and InputMode.isGamepad() then
			uiStyle_17 = param_5
		else
			uiStyle_17 = param_3
		end

		v_117.Text = string.gsub(Keybinds.fill(t(uiStyle_17)), "%*%*(.-)%*%*", capturedVar_u_9)
	end

	if flag_5 then
		v_117 = flag_5

		if InputMode.isTouch() then
			uiStyle_17 = mark("**GO TO THE ARENA**  top right     **LOCKED ON**  lock-on     **MENU**  menu")
		else
			uiStyle_17 = mark("**{SkipTutorial}**  go to the arena      **{Lock}**  toggle lock-on      **{Menu}**  show the menu")
		end

		v_117.Text = string.gsub(Keybinds.fill(t(uiStyle_17)), "%*%*(.-)%*%*", capturedVar_u_9)
	end

	if TopicTable then
		showPage()
		v_117 = gui_2

		if flag_6 == "Scroll" then
			local v_123 = t("SCROLL")
		elseif uiStyle_17 == "Note" then
			local v_123 = t("NOTE")
		else
			local v_123 = t("BOOK")
		end

		v_117.Text = spaced(v_123)
	end

	local v_123 = localPlayer:GetAttribute("TutorialStep")

	if type(v_123) == "number" then
		v_117 = Steps[v_123]
	else
		v_117 = nil
	end

	if v_117 and v_123 == TutorialStep then
		if "" ~= nil then
			flag_4 = nil
			v_123 = buildGuide

			if v_117.Touch and InputMode.isTouch() then
				v_116 = v_117.Touch
			elseif v_117.Pad and InputMode.isGamepad() then
				v_116 = v_117.Pad
			else
				v_116 = v_117
			end

			v_123(v_116)
			v_123 = UDim.new(0, 0)
			v_116 = uiStyle
			uiStyle_17 = uiStyle
			local v_125 = uiStyle
			uiStyle.PaddingLeft = v_123
			v_116.PaddingRight = v_123
			uiStyle_17.PaddingTop = v_123
			v_125.PaddingBottom = v_123
			gui.BackgroundColor3 = color_13
			gui.BackgroundTransparency = 1
		end

		if v_117.Touch and InputMode.isTouch() then
			v_117 = v_117.Touch
		elseif v_117.Pad and InputMode.isGamepad() then
			v_117 = v_117.Pad
		end

		local v_125 = v_117.Text
		v_117 = string.gsub(Keybinds.fill(t(v_125)), "%*%*(.-)%*%*", capturedVar_u_9)

		if gui.Text ~= v_117 then
			gui.Text = v_117
		end

		gui.Visible = gui.Text ~= ""
	end
end

local function state() --[[ Line: 2252 ]]
	--[[
	Upvalues:
		[1] = localPlayer
		[2] = Steps
		[3] = state_table_2
		[4] = flag
		[5] = InputMode
		[6] = label
		[7] = gui
		[8] = label_2
		[9] = flag_4
		[10] = amount
		[11] = text_2
		[12] = MouseTip
		[13] = Tutorial_3
		[14] = Words
		[15] = Key
		[16] = TopicTable
		[17] = param
		[18] = flag_2
	--]]
	local TutorialStep_3 = localPlayer:GetAttribute("TutorialStep")
	local Key_3

	if type(TutorialStep_3) == "number" then
		Key_3 = Steps[TutorialStep_3]
	else
		Key_3 = nil
	end

	local CurrentTable = state_table_2
	local state_table_8 = {
		["Text"] = nil,
		["TextSize"] = nil,
		["TextColor3"] = nil,
		["typeof"] = nil,
		["Font"] = nil,
		["FontFace"] = nil,
		["Enum"] = nil,
		["TextXAlignment"] = nil,
		["Left"] = nil,
		["TextWrapped"] = nil,
		["RichText"] = nil,
		["AutomaticSize"] = nil,
		["Y"] = nil,
		["UDim2"] = nil,
		["Size"] = nil,
		["Parent"] = nil,
		["label"] = nil,
		["string"] = nil,
		["gsub"] = nil,
		["fill"] = nil,
		["InDojo"] = flag,
		["Touch"] = InputMode.isTouch(),
		["Step"] = TutorialStep_3
	}
	local v_126

	if Key_3 then
		v_126 = Key_3.Key
	else
		v_126 = type(TutorialStep_3) == "number" and "Done" or nil
	end

	state_table_8.Key = v_126
	state_table_8.Count = localPlayer:GetAttribute("TutorialCount")
	state_table_8.Goal = localPlayer:GetAttribute("TutorialGoal")
	state_table_8.Title = label.Text

	if gui.Visible then
		v_126 = gui.Text
	else
		v_126 = nil
	end

	state_table_8.Text = v_126

	if CurrentTable and CurrentTable.Current then
		v_126 = CurrentTable.Phases[CurrentTable.Current].Label
	else
		v_126 = nil
	end

	state_table_8.Phase = v_126

	if label_2.Visible then
		v_126 = label_2.Text
	else
		v_126 = nil
	end

	state_table_8.Hint = v_126

	if flag_4 and flag_4 ~= "" then
		v_126 = gui.Text
	else
		v_126 = nil
	end

	state_table_8.Fix = v_126

	if flag_4 and flag_4 ~= "" then
		v_126 = flag_4
	else
		v_126 = nil
	end

	state_table_8.FixKey = v_126

	if os.clock() < amount then
		v_126 = text_2.Text
	else
		v_126 = nil
	end

	state_table_8.Note = v_126
	state_table_8.Tip = MouseTip.Text

	if Tutorial_3.Enabled then
		v_126 = Words.Text
	else
		v_126 = nil
	end

	state_table_8.Skip = v_126
	state_table_8.SkipKey = Key.Visible
	state_table_8.SkipCap = Key.Text

	if TopicTable then
		v_126 = TopicTable.Topic .. " " .. TopicTable.Page
	else
		v_126 = nil
	end

	state_table_8.Reading = v_126

	if param == nil then
		v_126 = false
	else
		v_126 = param:GetAttribute("LibraryOpen") == true
	end

	state_table_8.LibraryOpen = v_126
	state_table_8.Busy = flag_2
	return state_table_8
end
closeBookTable.state = state

local function start() --[[ Line: 2280 ]]
	--[[
	Upvalues:
		[1] = buildPanel
		[2] = buildBook
		[3] = InputMode
		[4] = redraw
		[5] = ScreenScale
		[6] = TopicTable
		[7] = fitPage
		[8] = Keybinds
		[9] = Language
		[10] = refresh
		[11] = Menu
		[12] = closeBookTable
		[13] = localPlayer
		[14] = setIndoors
		[15] = ProximityPromptService
		[16] = UserInputService
		[17] = Controls
		[18] = flag
		[19] = UIState
		[20] = amount_2
		[21] = RunService
		[22] = update
		[23] = ReplicatedStorage
		[24] = param
		[25] = slideDoors
		[26] = text
		[27] = flag_3
		[28] = onStepDone
		[29] = param_3
		[30] = param_4
		[31] = param_5
		[32] = text_2
		[33] = t
		[34] = capturedVar_u_9
		[35] = amount
		[36] = showBanner
		[37] = Tutorial_2
		[38] = DojoLayout
		[39] = showPage
	--]]
	buildPanel()
	buildBook()
	InputMode.changed(function() --[[ Line: 2283 ]]
		--[[
		Upvalues:
			[1] = redraw
		--]]
		redraw()
	end)
	ScreenScale.changed(function() --[[ Line: 2286 ]]
		--[[
		Upvalues:
			[1] = TopicTable
			[2] = fitPage
		--]]
		if TopicTable then
			fitPage()
		end
	end)
	Keybinds.changed(redraw)
	Language.changed(function() --[[ Line: 2292 ]]
		--[[
		Upvalues:
			[1] = redraw
			[2] = refresh
		--]]
		redraw()
		refresh()
	end)
	Menu.onDojo(function(flag_47) --[[ Line: 2296 ]]
		--[[
		Upvalues:
			[1] = closeBookTable
		--]]
		if flag_47 == "Leave" then
			task.spawn(closeBookTable.leave)
		else
			task.spawn(closeBookTable.enter)
		end
	end)
	localPlayer:GetAttributeChangedSignal("InDojo"):Connect(function() --[[ Line: 2303 ]]
		--[[
		Upvalues:
			[1] = setIndoors
			[2] = localPlayer
		--]]
		setIndoors(localPlayer:GetAttribute("InDojo") == true)
	end)
	setIndoors(localPlayer:GetAttribute("InDojo") == true)

	for index_32, entry_15 in { "TutorialStep", "TutorialCount", "TutorialGoal" } do
		localPlayer:GetAttributeChangedSignal(entry_15):Connect(refresh)
	end

	ProximityPromptService.PromptTriggered:Connect(function(prompt) --[[ Line: 2310 ]]
		--[[
		Upvalues:
			[1] = TopicTable
			[2] = closeBookTable
		--]]
		local Parent_2 = prompt.Parent

		if prompt.Name == "Read" and (Parent_2 and (type(Parent_2:GetAttribute("Topic")) == "string" and TopicTable == nil)) then
			closeBookTable.openBook(Parent_2:GetAttribute("Topic"), Parent_2:GetAttribute("Kind"))
		end
	end)
	local flag_48 = nil
	UserInputService.InputEnded:Connect(function(input) --[[ Line: 2321 ]]
		--[[
		Upvalues:
			[1] = Controls
			[2] = flag_48
		--]]
		if input.KeyCode.Name == Controls.PadSkip then
			flag_48 = nil
		end
	end)
	UserInputService.InputBegan:Connect(function(input_2, param_52) --[[ Line: 2326 ]]
		--[[
		Upvalues:
			[1] = Keybinds
			[2] = TopicTable
			[3] = flag
			[4] = UIState
			[5] = closeBookTable
			[6] = Controls
			[7] = flag_48
			[8] = amount_2
		--]]
		local flag_49 = Keybinds.handled(input_2, param_52)
		local KeyCode = input_2.KeyCode

		if TopicTable == nil then
			if Keybinds.is(input_2, "SkipTutorial") and (not flag_49 and (flag and not UIState.inputBlocked())) then
				task.spawn(closeBookTable.skip)
			elseif Keybinds.isPad(input_2) and (KeyCode.Name == Controls.PadSkip and (Keybinds.input(Controls.padKey("SkipTutorial")) == "" and (not flag_49 and (flag and not UIState.inputBlocked())))) then
				local flag_50 = os.clock()
				flag_48 = flag_50
				task.delay(1, function() --[[ Line: 2338 ]]
					--[[
					Upvalues:
						[1] = flag_48
						[2] = flag_50
						[3] = flag
						[4] = TopicTable
						[5] = UIState
						[6] = closeBookTable
					--]]
					if flag_48 == flag_50 and (flag and (TopicTable == nil and not UIState.inputBlocked())) then
						flag_48 = nil
						closeBookTable.skip()
					end
				end)
			end
		elseif ((KeyCode == Enum.KeyCode.E or (KeyCode == Enum.KeyCode.Q or (KeyCode == Enum.KeyCode.Backspace or KeyCode == Enum.KeyCode.ButtonB))) and true or KeyCode == Enum.KeyCode.ButtonX) and os.clock() - amount_2 > 0.35 then
			closeBookTable.closeBook()
			return
		elseif flag_49 or KeyCode ~= Enum.KeyCode.A and (KeyCode ~= Enum.KeyCode.Left and KeyCode ~= Enum.KeyCode.DPadLeft) then
			if not flag_49 and (KeyCode == Enum.KeyCode.D or (KeyCode == Enum.KeyCode.Right or KeyCode == Enum.KeyCode.DPadRight)) then
				closeBookTable.turn(1)
			end
		else
			closeBookTable.turn(-1)
		end
	end)
	localPlayer.CharacterAdded:Connect(function() --[[ Line: 2358 ]]
		--[[
		Upvalues:
			[1] = closeBookTable
		--]]
		closeBookTable.closeBook()
	end)
	RunService.Heartbeat:Connect(update)
	task.spawn(function() --[[ Line: 2362 ]]
		--[[
		Upvalues:
			[1] = ReplicatedStorage
			[2] = param
			[3] = slideDoors
			[4] = text
			[5] = flag_3
			[6] = onStepDone
			[7] = param_3
			[8] = param_4
			[9] = param_5
			[10] = text_2
			[11] = InputMode
			[12] = Keybinds
			[13] = t
			[14] = capturedVar_u_9
			[15] = amount
			[16] = showBanner
			[17] = Tutorial_2
		--]]
		local Tutorial_4 = ReplicatedStorage:WaitForChild("Remotes"):WaitForChild("Tutorial")
		Tutorial_4.OnClientEvent:Connect(function(arguments, flag_51, flag_52, flag_53) --[[ Line: 2365 ]]
			--[[
			Upvalues:
				[1] = param
				[2] = slideDoors
				[3] = text
				[4] = flag_3
				[5] = onStepDone
				[6] = param_3
				[7] = param_4
				[8] = param_5
				[9] = text_2
				[10] = InputMode
				[11] = Keybinds
				[12] = t
				[13] = capturedVar_u_9
				[14] = amount
				[15] = showBanner
			--]]
			if arguments == "Entered" then
				if typeof(flag_51) == "Instance" and flag_51:IsA("Model") then
					param = flag_51
					flag_51:GetAttributeChangedSignal("LibraryOpen"):Connect(function() --[[ Line: 1536 ]]
						--[[
						Upvalues:
							[1] = flag_51
							[2] = slideDoors
						--]]
						if flag_51:GetAttribute("LibraryOpen") then
							slideDoors(flag_51)
						end
					end)
				end

				text = "Entered"
				return
			elseif arguments == "Refused" then
				if type(flag_51) ~= "string" then
					flag_51 = nil
				end

				text = "Refused"
				flag_3 = flag_51
				return
			elseif arguments == "Left" then
				text = "Left"
				return
			elseif arguments == "StepDone" and type(flag_51) == "number" then
				onStepDone(flag_51)
				return
			elseif arguments == "Note" and type(flag_51) == "string" then
				if type(flag_52) ~= "string" then
					flag_52 = nil
				end

				if type(flag_53) ~= "string" then
					flag_53 = nil
				end

				param_3 = flag_51
				param_4 = flag_52
				param_5 = flag_53
				local text_10 = text_2

				if flag_52 and InputMode.isTouch() then
					flag_53 = flag_52
				elseif flag_53 then
					if not InputMode.isGamepad() then
						flag_53 = flag_51
					end
				else
					flag_53 = flag_51
				end

				text_10.Text = string.gsub(Keybinds.fill(t(flag_53)), "%*%*(.-)%*%*", capturedVar_u_9)
				amount = os.clock() + 6
			elseif arguments == "Done" then
				showBanner(flag_51 == true, type(flag_52) ~= "number" and 0 or flag_52)
			end
		end)
		Tutorial_2 = Tutorial_4
	end)

	if RunService:IsStudio() then
		local StudioTutorialInput = Instance.new("BindableFunction")
		StudioTutorialInput.Name = "StudioTutorialInput"

		local function OnInvoke(self_3: string, flag_54, flag_55) --[[ Line: 2388 ]]
			--[[
			Upvalues:
				[1] = closeBookTable
				[2] = DojoLayout
				[3] = TopicTable
				[4] = showPage
			--]]
			if self_3 == "Start" then
				task.spawn(closeBookTable.enter)
			elseif self_3 == "Skip" then
				task.spawn(closeBookTable.skip)
			elseif self_3 == "Leave" then
				task.spawn(closeBookTable.leave)
			elseif self_3 == "Read" then
				local param_53 = type(flag_55) ~= "string" and "Book" or flag_55

				for index_33, Topic_2 in DojoLayout.Readables do
					if Topic_2.Topic ~= flag_54 or type(flag_55) == "string" then
						continue
					end

					local Kind = Topic_2.Kind
				end

				closeBookTable.openBook(tostring(flag_54), param_53)
			elseif self_3 == "Page" then
				if TopicTable then
					TopicTable.Page = tonumber(flag_54) or 1
					showPage()
				end
			elseif self_3 == "Close" then
				closeBookTable.closeBook()
			end

			return closeBookTable.state()
		end
		StudioTutorialInput.OnInvoke = OnInvoke

		StudioTutorialInput.Parent = ReplicatedStorage
	end
end
closeBookTable.start = start

return closeBookTable
