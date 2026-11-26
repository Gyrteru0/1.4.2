-- [[ game.StarterPlayer.StarterPlayerScripts.Client.KillStreak ]]
-- Decompiled with x2125.xyz
local Players = game:GetService("Players")
local ReplicatedStorage = game:GetService("ReplicatedStorage")
local RunService = game:GetService("RunService")
local Shared = ReplicatedStorage:WaitForChild("Shared")
local SwordConfig = require(Shared.SwordConfig)
local Lang = require(Shared.Lang)
local StreakBuff = require(Shared.StreakBuff)
local JapaneseText = require(script.Parent.JapaneseText)
local Language = require(script.Parent.Language)
local LiveFire = require(script.Parent.LiveFire)
local ScreenScale = require(script.Parent.ScreenScale)
local Sounds = require(script.Parent.Sounds)
local UIState = require(script.Parent.UIState)
local color = Color3.fromRGB(240, 236, 226)
local color_2 = Color3.fromRGB(24, 22, 20)
local color_3 = Color3.fromRGB(206, 30, 40)
local color_4 = Color3.fromRGB(8, 6, 6)
local font = Font.new("rbxasset://fonts/families/JosefinSans.json", Enum.FontWeight.Light)
local font_2 = Font.new("rbxasset://fonts/families/JosefinSans.json", Enum.FontWeight.Regular)
local mark = Lang.mark
local t = Language.t
local collection = {
	4,
	7,
	10,
	15
}
local collectionTable = {
	{
		["IgnoreGuiInset"] = 1,
		["Enabled"] = 0,
		["Frame"] = 1,
		["Streak"] = 0,
		["Visible"] = false,
		["Color3"] = 3
	},
	{
		["IgnoreGuiInset"] = 2,
		["Enabled"] = -0.45,
		["Frame"] = 0.8,
		["Streak"] = 0.7,
		["Visible"] = true,
		["Color3"] = 1
	},
	{
		["IgnoreGuiInset"] = 2,
		["Enabled"] = 0.45,
		["Frame"] = 0.85,
		["Streak"] = 1.4,
		["Visible"] = false,
		["Color3"] = 1
	}
}
local entry = {
	1,
	1,
	1.1,
	1.3
}
local collectionState = {
	{
		["Buff"] = 10,
		["table"] = "Title10",
		["TitleFlame"] = "妖刀",
		["Mirror"] = nil,
		["Gloss"] = mark("cursed blade")
	},
	{
		["Buff"] = 20,
		["table"] = "Title20",
		["TitleFlame"] = "人斬り",
		["Mirror"] = nil,
		["Gloss"] = mark("manslayer")
	},
	{
		["Buff"] = 30,
		["table"] = "Title30",
		["TitleFlame"] = "修羅",
		["Mirror"] = nil,
		["Gloss"] = mark("asura")
	},
	{
		["Buff"] = 40,
		["table"] = "Title40",
		["TitleFlame"] = "鬼神",
		["Mirror"] = nil,
		["Gloss"] = mark("demon god")
	},
	{
		["Buff"] = 50,
		["table"] = "Title50",
		["TitleFlame"] = "死神",
		["Mirror"] = nil,
		["Gloss"] = mark("shinigami, god of death")
	}
}
local collectionData = {
	{
		["Streak"] = 1.05,
		["spaced"] = nil,
		["STREAK"] = 1.5,
		["utf8"] = 2.1,
		["Visible"] = true,
		["Color3"] = 3,
		["Colour"] = Color3.fromRGB(8, 6, 6)
	},
	{
		["Streak"] = 0.35,
		["spaced"] = nil,
		["STREAK"] = 1.15,
		["utf8"] = 1.6,
		["Visible"] = false,
		["Color3"] = 4,
		["Colour"] = Color3.new(1, 1, 1)
	}
}
local localPlayer = Players.LocalPlayer
local v_1 = {}
local KillStreak = nil
local Streak = nil
local AbsoluteSize = nil
local UIScale = nil
local capturedVar_u_2 = nil
local Rule = nil
local capturedVar_u_3 = nil
local v_u_4 = nil
local v_u_5 = nil
local label = nil
local UIScale_2 = nil
local UIScale_3 = nil
local Gloss = nil
local v_u_6 = nil
local amount = 0
local amount_2 = 0
local entryTable = {}
local collection_2 = {}
local zero = Vector2.zero
local value = 0
local liveFire = nil
local Streak_2 = 0
local amount_3 = 0
local index = (-1 / 0)
local index_2 = (-1 / 0)
local index_3 = (-1 / 0)
local amount_4 = 0
local flag = 0
local amount_5 = (-1 / 0)
local amount_6 = 0
local index_4 = (-1 / 0)
local amount_7 = 0
local amount_8 = 0

local function tierOf(flag_2: number) --[[ Line: 165 ]]
	--[[
	Upvalues:
		[1] = collection
	--]]
	for index_5, collection_3 in collection do
		if collection_3 > flag_2 then
			continue
		end

		local index_6 = index_5
	end

	return 0
end

local function text_2(param: string, text: string, value_2: number, param_2: userdata, param_3: number) --[[ Line: 175 ]]
	--[[
	Upvalues:
		[1] = color
		[2] = color_2
		[3] = Streak
	--]]
	local label_2 = Instance.new("TextLabel")
	label_2.Name = param
	label_2.BackgroundTransparency = 1
	label_2.AnchorPoint = Vector2.new(1, 0)
	label_2.Position = UDim2.new(1, 0, 0, param_3)
	label_2.Size = UDim2.fromOffset(240, value_2 + 4)
	label_2.FontFace = param_2
	label_2.TextSize = value_2
	label_2.TextColor3 = color
	label_2.TextXAlignment = Enum.TextXAlignment.Right
	label_2.TextStrokeColor3 = color_2
	label_2.TextStrokeTransparency = 0.65
	label_2.Text = text
	label_2.ZIndex = 6
	label_2.Parent = Streak
	return label_2
end

local function flameImage(param_4: string, param_5: number, param_6: number, flag_3: boolean) --[[ Line: 194 ]]
	--[[
	Upvalues:
		[1] = liveFire
		[2] = Streak
	--]]
	local ilabel = Instance.new("ImageLabel")
	ilabel.Name = param_4
	ilabel.BackgroundTransparency = 1
	ilabel.AnchorPoint = Vector2.new(0.5, 1)

	if liveFire then
		ilabel.ImageContent = liveFire.Contents[param_6]

		if flag_3 then
			ilabel.ImageRectOffset = Vector2.new(liveFire.Size.X, 0)
			ilabel.ImageRectSize = Vector2.new(-liveFire.Size.X, liveFire.Size.Y)
		end
	end

	ilabel.ImageTransparency = 1
	ilabel.ZIndex = param_5
	ilabel.Parent = Streak
	return ilabel
end

local function build() --[[ Line: 213 ]]
	--[[
	Upvalues:
		[1] = KillStreak
		[2] = ScreenScale
		[3] = Streak
		[4] = JapaneseText
		[5] = color_3
		[6] = v_u_4
		[7] = UIScale_3
		[8] = v_u_5
		[9] = label
		[10] = UIScale_2
		[11] = Gloss
		[12] = font_2
		[13] = color
		[14] = color_2
		[15] = v_u_6
		[16] = collectionTable
		[17] = collectionData
		[18] = liveFire
		[19] = LiveFire
		[20] = entryTable
		[21] = flameImage
		[22] = collection_2
		[23] = capturedVar_u_2
		[24] = text_2
		[25] = AbsoluteSize
		[26] = font
		[27] = UIScale
		[28] = Rule
		[29] = capturedVar_u_3
		[30] = localPlayer
	--]]
	KillStreak = Instance.new("ScreenGui")
	KillStreak.Name = "KillStreak"
	KillStreak.ResetOnSpawn = false
	KillStreak.IgnoreGuiInset = true
	KillStreak.DisplayOrder = 3
	KillStreak.Enabled = true
	ScreenScale.apply(KillStreak)
	Streak = Instance.new("Frame")
	Streak.Name = "Streak"
	Streak.Visible = false
	Streak.BackgroundTransparency = 1
	Streak.AnchorPoint = Vector2.new(1, 0)
	Streak.Position = UDim2.new(1, -44, 0, 74)
	Streak.Size = UDim2.fromOffset(260, 150)
	Streak.Parent = KillStreak
	local state_table = JapaneseText.build("Streak", Color3.new(1, 1, 1))

	if state_table then
		local v_9 = Instance.new("ImageLabel")
		v_9.ImageContent = Content.fromObject(state_table)
		state_table = JapaneseText.sizeOf("Streak")
		v_9.Size = UDim2.fromOffset(state_table.X, state_table.Y)
		v_9.ImageColor3 = color_3
		v_9.ImageTransparency = 1
	else
		local v_9 = Instance.new("TextLabel")
		v_9.Size = UDim2.fromOffset(150, 70)
		v_9.Text = "連斬"
		v_9.TextSize = 60
		v_9.TextColor3 = color_3
		v_9.TextTransparency = 1
	end

	v_u_4 = v_9
	v_u_4.Name = "Mark"
	v_u_4.BackgroundTransparency = 1
	v_u_4.AnchorPoint = Vector2.new(1, 0.5)
	v_u_4.Position = UDim2.new(1, 26, 0, 62)
	v_u_4.ZIndex = 5
	v_u_4.Parent = Streak
	UIScale_3 = Instance.new("UIScale")
	UIScale_3.Parent = v_u_4
	v_u_5 = Instance.new("ImageLabel")
	v_u_5.Name = "Title"
	v_u_5.BackgroundTransparency = 1
	v_u_5.AnchorPoint = Vector2.new(1, 0)
	v_u_5.ImageTransparency = 1
	v_u_5.ZIndex = 5
	v_u_5.Parent = Streak
	label = Instance.new("TextLabel")
	label.BackgroundTransparency = 1
	label.Size = UDim2.fromScale(1, 1)
	label.TextScaled = true
	label.TextColor3 = color_3
	label.TextTransparency = 1
	label.Text = ""
	label.ZIndex = 5
	label.Parent = v_u_5
	UIScale_2 = Instance.new("UIScale")
	UIScale_2.Parent = v_u_5
	Gloss = Instance.new("TextLabel")
	Gloss.Name = "Gloss"
	Gloss.BackgroundTransparency = 1
	Gloss.AnchorPoint = Vector2.new(1, 0.5)
	Gloss.Size = UDim2.fromOffset(220, 16)
	Gloss.FontFace = font_2
	Gloss.TextSize = 13
	Gloss.TextColor3 = color
	Gloss.TextStrokeColor3 = color_2
	Gloss.TextStrokeTransparency = 0.5
	Gloss.TextXAlignment = Enum.TextXAlignment.Right
	Gloss.TextTransparency = 1
	Gloss.Text = ""
	Gloss.ZIndex = 5
	Gloss.Parent = Streak
	v_u_6 = Gloss:Clone()
	v_u_6.Name = "Buff"
	v_u_6.AnchorPoint = Vector2.new(1, 0)
	v_u_6.Size = UDim2.fromOffset(320, 14)
	v_u_6.TextSize = 12
	v_u_6.Text = ""
	v_u_6.Parent = Streak
	local v_9 = {}

	for index_7, collection_4 in collectionTable do
		v_9[index_7] = collection_4.Behind
	end

	for index_8, collection_5 in collectionData do
		table.insert(v_9, collection_5.Behind)
	end

	liveFire = LiveFire.new(v_9)

	for index_9, collection_6 in collectionData do
		entryTable[index_9] = flameImage("TitleFlame", collection_6.Z, #collectionTable + index_9, collection_6.Mirror)
	end

	for index_10, collection_7 in collectionTable do
		state_table = {
			["Across"] = nil,
			["Scale"] = nil,
			["Shown"] = nil,
			["FlameEdge"] = nil,
			["Flame"] = nil,
			["Label"] = 0,
			["Edge"] = flameImage("FlameEdge", collection_7.Z, index_10, collection_7.Mirror),
			["Image"] = flameImage("Flame", collection_7.Z + 1, index_10, collection_7.Mirror),
			["From"] = collection_7.From,
			["Across"] = collection_7.Across,
			["Scale"] = collection_7.Scale
		}
		table.insert(collection_2, state_table)
	end

	capturedVar_u_2 = text_2("Label", "", 13, font_2, 0)
	capturedVar_u_2.TextTransparency = 0.25
	AbsoluteSize = text_2("Count", "0", 72, font, 16)
	AbsoluteSize.AutomaticSize = Enum.AutomaticSize.X
	AbsoluteSize.Size = UDim2.fromOffset(0, 76)
	UIScale = Instance.new("UIScale")
	UIScale.Parent = AbsoluteSize
	Rule = Instance.new("Frame")
	Rule.Name = "Rule"
	Rule.BorderSizePixel = 0
	Rule.AnchorPoint = Vector2.new(1, 0)
	Rule.Position = UDim2.new(1, 0, 0, 98)
	Rule.Size = UDim2.fromOffset(36, 1)
	Rule.BackgroundColor3 = color
	Rule.BackgroundTransparency = 0.35
	Rule.ZIndex = 6
	Rule.Parent = Streak
	capturedVar_u_3 = text_2("Best", "", 13, font_2, 106)
	capturedVar_u_3.TextTransparency = 0.3
	KillStreak.Parent = localPlayer:WaitForChild("PlayerGui")
end

local function percentText(value_3: number) --[[ Line: 352 ]]
	local value_4 = value_3 * 1000 + 0.5
	local value_5 = math.floor(value_4) / 10

	if value_5 % 1 == 0 then
		return string.format("%d", value_5)
	else
		return string.format("%.1f", value_5)
	end
end

local function setBuff() --[[ Line: 361 ]]
	--[[
	Upvalues:
		[1] = StreakBuff
		[2] = Streak_2
		[3] = amount_2
		[4] = SwordConfig
		[5] = localPlayer
		[6] = v_u_6
		[7] = t
	--]]
	if StreakBuff.steps(Streak_2) > 0 then
		amount_2 = Streak_2
	end

	local value_6 = StreakBuff.share(math.max(amount_2, SwordConfig.StreakBuff.Every), localPlayer:GetAttribute("Family")) * 1000 + 0.5
	local value_7 = math.floor(value_6) / 10

	if value_7 % 1 == 0 then
		value_6 = string.format("%d", value_7)
	else
		value_6 = string.format("%.1f", value_7)
	end

	v_u_6.Text = t("+{walk}%  SPEED   ·   +{recovery}%  POISE RECOVERY", {
		["ZIndex"] = nil,
		["Parent"] = nil,
		["walk"] = value_6,
		["recovery"] = value_6
	})
end

local function setWords() --[[ Line: 371 ]]
	--[[
	Upvalues:
		[1] = capturedVar_u_2
		[2] = Language
		[3] = t
		[4] = setBuff
		[5] = collectionState
		[6] = flag
		[7] = Gloss
	--]]
	capturedVar_u_2.Text = Language.spaced(t("STREAK"))
	setBuff()
	local Gloss_2 = collectionState[flag]

	if Gloss_2 then
		Gloss.Text = t(Gloss_2.Gloss)
	end
end

local function setTitle(flag_4: number) --[[ Line: 381 ]]
	--[[
	Upvalues:
		[1] = flag
		[2] = collectionState
		[3] = JapaneseText
		[4] = v_u_5
		[5] = label
		[6] = Gloss
		[7] = t
		[8] = amount_5
	--]]
	if flag_4 == flag then
		return
	else
		local flag_5 = flag < flag_4
		flag = flag_4
		local Gloss_3 = collectionState[flag_4]

		if Gloss_3 ~= nil then
			local X = JapaneseText.build(Gloss_3.Image, Color3.new(1, 1, 1))

			if X then
				v_u_5.ImageContent = Content.fromObject(X)
				X = JapaneseText.sizeOf(Gloss_3.Image)
				v_u_5.Size = UDim2.fromOffset(X.X, X.Y)
				label.Text = ""
			else
				v_u_5.Size = UDim2.fromOffset(36 * utf8.len(Gloss_3.Text), 36)
				label.Text = Gloss_3.Text
			end

			Gloss.Text = t(Gloss_3.Gloss)

			if flag_5 then
				amount_5 = os.clock()
			end
		end
	end
end

local function slamScale(value_8: number) --[[ Line: 408 ]]
	if value_8 < 0 then
		return 1
	end

	if value_8 < 0.14 then
		local value_9 = value_8 / 0.14
		return 1 + 1.1 * (1 - (1 - value_9) * (1 - value_9))
	end

	if value_8 < 0.22000000000000003 then
		local value_9 = (value_8 - 0.14) / 0.08
		return 2.1 + -1.2400000000000002 * value_9 * value_9
	end

	if value_8 >= 0.52 then
		return 1
	end

	local value_9 = (value_8 - 0.14 - 0.08) / 0.3
	return 0.86 + 0.14 * (1 - (1 - value_9) * (1 - value_9))
end

local function titleFor(flag_6: number) --[[ Line: 424 ]]
	--[[
	Upvalues:
		[1] = collectionState
	--]]
	for index_11, collection_8 in collectionState do
		if collection_8.At > flag_6 then
			continue
		end

		local index_12 = index_11
	end

	return 0
end

local function onStreak() --[[ Line: 434 ]]
	--[[
	Upvalues:
		[1] = localPlayer
		[2] = Streak_2
		[3] = setTitle
		[4] = collectionState
		[5] = setBuff
		[6] = index_4
		[7] = Sounds
		[8] = SwordConfig
		[9] = index
		[10] = amount_3
		[11] = index_2
		[12] = index_3
		[13] = AbsoluteSize
	--]]
	local Streak_3 = localPlayer:GetAttribute("Streak")
	local v_10 = type(Streak_3) ~= "number" and 0 or Streak_3
	v_10, Streak_2 = Streak_2, v_10 -- parallel
	local setTitle_2 = setTitle
	local index_13 = 0

	for index_14, collection_9 in collectionState do
		if collection_9.At > v_10 then
			continue
		end

		index_13 = index_14
	end

	setTitle_2(index_13)
	setBuff()
	index_13 = os.clock()
	setTitle_2 = v_10 / 10
	local value_10 = math.floor(setTitle_2)
	local amount_9

	if value_10 >= 1 then
		setTitle_2 = Streak_3 / 10

		if math.floor(setTitle_2) < value_10 then
			index_4 = index_13
			amount_9 = (value_10 - 1) * 0.06 + 1
			Sounds.flat(SwordConfig.Sounds.StreakTitle, 0.9, 0, (math.min(amount_9, 1.6)))
		end
	end

	if v_10 < v_10 then
		index = index_13

		if amount_3 < v_10 and v_10 >= 2 then
			index_2 = index_13
		end

		amount_9 = amount_3
		amount_3 = math.max(amount_9, v_10)
	elseif v_10 == 0 and Streak_3 >= 2 then
		index_3 = index_13
	end

	AbsoluteSize.Text = tostring(v_10)
end

local function onBest() --[[ Line: 460 ]]
	--[[
	Upvalues:
		[1] = localPlayer
		[2] = amount_3
	--]]
	local BestStreak = localPlayer:GetAttribute("BestStreak")

	if type(BestStreak) == "number" then
		local amount_10 = amount_3
		amount_3 = math.max(amount_10, BestStreak)
	end
end

local entryState = {}

local function put(param_7: userdata, flag_7: string, flag_8) --[[ Line: 472 ]]
	--[[
	Upvalues:
		[1] = entryState
	--]]
	local entryData = entryState[param_7]

	if entryData == nil then
		local v_11 = {}
		entryState[param_7] = v_11
	end

	if entryData[flag_7] ~= flag_8 then
		entryData[flag_7] = flag_8
		param_7[flag_7] = flag_8
	end
end

local function update(value_11: number) --[[ Line: 485 ]]
	--[[
	Upvalues:
		[1] = localPlayer
		[2] = UIState
		[3] = Streak
		[4] = Streak_2
		[5] = index_3
		[6] = collection
		[7] = color_3
		[8] = color
		[9] = slamScale
		[10] = index_4
		[11] = UIScale
		[12] = index
		[13] = entryState
		[14] = AbsoluteSize
		[15] = Rule
		[16] = index_2
		[17] = capturedVar_u_3
		[18] = t
		[19] = amount_3
		[20] = UIScale_3
		[21] = amount_4
		[22] = v_u_4
		[23] = amount_6
		[24] = flag
		[25] = amount_5
		[26] = UIScale_2
		[27] = color_4
		[28] = v_u_5
		[29] = label
		[30] = value
		[31] = zero
		[32] = Gloss
		[33] = amount
		[34] = SwordConfig
		[35] = v_u_6
		[36] = amount_7
		[37] = amount_8
		[38] = collection_2
		[39] = liveFire
		[40] = collectionData
		[41] = entryTable
		[42] = entry
	--]]
	local v_12 = localPlayer.Character

	if v_12 then
		v_12 = localPlayer.Character:FindFirstChildOfClass("Humanoid")
	end

	local Playing = UIState.Playing

	if Playing then
		if v_12 == nil then
			local flag_9 = false
		else
			local v_13 = v_12.Health > 0
		end
	end

	v_12 = Streak
	local value_12 = Playing and not (UIState.ImpactFrame or UIState.HideUI)

	if value_12 then
		value_12 = Streak_2 >= 2 and true or os.clock() - index_3 < 0.6
	end

	v_12.Visible = value_12
	value_12 = os.clock()
	local index_15 = 0

	for index_16, collection_10 in collection do
		if collection_10 > v_12 then
			continue
		end

		index_15 = index_16
	end

	if index_15 >= 1 then
		v_12 = color_3
	else
		v_12 = color
	end

	local ImageTransparency = slamScale(value_12 - index_4)
	local UIScale_4 = UIScale
	local value_13 = -(value_12 - index) * 9
	local Streak_4 = (math.exp(value_13) * 0.45 + 1) * ImageTransparency
	local Scale = entryState[UIScale_4]

	if Scale == nil then
		local v_14 = {}
		entryState[UIScale_4] = v_14
	end

	if Scale.Scale ~= Streak_4 then
		Scale.Scale = Streak_4
		UIScale_4.Scale = Streak_4
	end

	Streak_4 = value_12 - index_4 - 0.14 - 0.08
	UIScale_4 = (Streak_4 < 0 or Streak_4 >= 0.3) and 0 or 6 * (1 - Streak_4 / 0.3)
	Streak_4 = Streak
	local uDim2 = UDim2.new(1, -44 + (math.random() * 2 - 1) * UIScale_4, 0, 74 + (math.random() * 2 - 1) * UIScale_4)
	local position = entryState[Streak_4]

	if position == nil then
		local v_15 = {}
		entryState[Streak_4] = v_15
	end

	if position.Position ~= uDim2 then
		position.Position = uDim2
		Streak_4.Position = uDim2
	end

	Streak_4 = (value_12 - index) / 0.35
	local v_16 = math.clamp(Streak_4, 0, 1)
	Streak_4 = AbsoluteSize
	position = Color3.new(1, 1, 1):Lerp(color, v_16)
	local gui = entryState[Streak_4]

	if gui == nil then
		local v_17 = {}
		entryState[Streak_4] = v_17
	end

	if gui.TextColor3 ~= position then
		gui.TextColor3 = position
		Streak_4.TextColor3 = position
	end

	Streak_4 = AbsoluteSize
	local value_14 = index_15 >= 1 and 0 or 0.65
	gui = entryState[Streak_4]

	if gui == nil then
		local v_18 = {}
		entryState[Streak_4] = v_18
	end

	if gui.TextStrokeTransparency ~= value_14 then
		gui.TextStrokeTransparency = value_14
		Streak_4.TextStrokeTransparency = value_14
	end

	Streak_4 = value_12 - index_3
	value_14 = Streak_4 >= 0.6 and 0 or Streak_4 / 0.6
	local uDim2_2 = UDim2.new(1, 0, 0, 16 + value_14 * 24)
	local position_2 = entryState[AbsoluteSize]

	if position_2 == nil then
		local v_19 = {}
		entryState[Streak_4] = v_19
	end

	if position_2.Position ~= uDim2_2 then
		position_2.Position = uDim2_2
		Streak_4.Position = uDim2_2
	end

	local v_20 = Streak_2 == 0 and 0.55 or 0
	local gui_2 = math.max(v_20, value_14)
	local label_3 = entryState[AbsoluteSize]

	if label_3 == nil then
		local v_21 = {}
		entryState[uDim2_2] = v_21
	end

	if label_3.TextTransparency ~= gui_2 then
		label_3.TextTransparency = gui_2
		uDim2_2.TextTransparency = gui_2
	end

	local background_color = entryState[Rule]

	if background_color == nil then
		local v_22 = {}
		entryState[gui_2] = v_22
	end

	if background_color.BackgroundColor3 ~= Streak_2 then
		background_color.BackgroundColor3 = v_12
		gui_2.BackgroundColor3 = v_12
	end

	local label_4 = UDim2.fromOffset(math.min(Streak_2, 25) * 7 + 36, index_15 >= 1 and 2 or 1)
	local gui_3 = entryState[Rule]

	if gui_3 == nil then
		local v_23 = {}
		entryState[gui_2] = v_23
	end

	if gui_3.Size ~= label_4 then
		gui_3.Size = label_4
		gui_2.Size = label_4
	end

	local flag_10 = value_12 - index_2 < 2.2

	if flag_10 then
		gui_3 = t("NEW BEST")
	else
		gui_3 = t("BEST {count}", {
			["TextScaled"] = nil,
			["count"] = amount_3
		})
	end

	label_3 = entryState[capturedVar_u_3]

	if label_3 == nil then
		local v_24 = {}
		entryState[label_4] = v_24
	end

	if label_3.Text ~= gui_3 then
		label_3.Text = gui_3
		label_4.Text = gui_3
	end

	if flag_10 then
		gui_3 = color_3
	else
		gui_3 = color
	end

	label_3 = entryState[capturedVar_u_3]

	if label_3 == nil then
		local v_25 = {}
		entryState[label_4] = v_25
	end

	if label_3.TextColor3 ~= gui_3 then
		label_3.TextColor3 = gui_3
		label_4.TextColor3 = gui_3
	end

	if flag_10 then
		local value_15 = value_12 * 12
		local v_26 = (math.sin(value_15) * 0.5 + 0.5) * 0.25 + 0.05
	else
		local amount_11 = 0.3
	end

	local TextTransparency = entryState[capturedVar_u_3]

	if TextTransparency == nil then
		local v_27 = {}
		entryState[label_4] = v_27
	end

	if TextTransparency.TextTransparency ~= gui_3 then
		TextTransparency.TextTransparency = gui_3
		label_4.TextTransparency = gui_3
	end

	local Offset = Streak.Size.X.Offset
	local value_16 = Streak.AbsoluteSize.X / Offset
	local value_17 = math.max(value_16, 0.01)
	value_16 = AbsoluteSize.AbsoluteSize.X / value_17
	local value_18 = value_16 / math.max(UIScale.Scale, 0.1)
	local Scale_2 = entryState[UIScale_3]

	if Scale_2 == nil then
		local v_28 = {}
		entryState[v_2] = v_28
	end

	if Scale_2.Scale ~= ImageTransparency then
		Scale_2.Scale = ImageTransparency
		v_2.Scale = ImageTransparency
	end

	local value_19 = Offset - value_18 / 2
	local value_20 = 94 + value_14 * 24
	local ImageTransparency_2 = amount_4
	local value_21 = (index_15 >= 3 and 1 or 0) - amount_4
	local v_29 = -value_11 * 5
	amount_4 = ImageTransparency_2 + value_21 * (1 - math.exp(v_29))
	v_29 = v_u_4
	local uDim2_3 = UDim2.new(1, -value_18 - 12, 0, 56.32000000000001)
	ImageTransparency_2 = entryState[v_29]

	if ImageTransparency_2 == nil then
		local v_30 = {}
		entryState[v_29] = v_30
	end

	if ImageTransparency_2.Position ~= uDim2_3 then
		ImageTransparency_2.Position = uDim2_3
		v_29.Position = uDim2_3
	end

	if v_u_4:IsA("ImageLabel") then
		local flag_11 = 1 - amount_4
		ImageTransparency_2 = entryState[v_u_4]

		if ImageTransparency_2 == nil then
			local v_31 = {}
			entryState[v_29] = v_31
		end

		if ImageTransparency_2.ImageTransparency ~= flag_11 then
			ImageTransparency_2.ImageTransparency = flag_11
			v_29.ImageTransparency = flag_11
		end
	elseif v_u_4:IsA("TextLabel") then
		local flag_12 = 1 - amount_4
		ImageTransparency_2 = entryState[v_u_4]

		if ImageTransparency_2 == nil then
			local v_32 = {}
			entryState[v_29] = v_32
		end

		if ImageTransparency_2.TextTransparency ~= flag_12 then
			ImageTransparency_2.TextTransparency = flag_12
			v_29.TextTransparency = flag_12
		end
	end

	v_29 = amount_6
	local value_22 = (flag > 0 and 1 or 0) - amount_6
	local value_23 = -value_11 * 5
	amount_6 = v_29 + value_22 * (1 - math.exp(value_23))
	v_29 = value_12 - amount_5
	value_23 = -v_29 * 7
	local flag_13 = (math.exp(value_23) * 0.5 + 1) * ImageTransparency
	local Scale_3 = entryState[UIScale_2]

	if Scale_3 == nil then
		local v_33 = {}
		entryState[value_22] = v_33
	end

	if Scale_3.Scale ~= flag_13 then
		Scale_3.Scale = flag_13
		value_22.Scale = flag_13
	end

	local color_5 = Color3.new(1, 1, 1)
	local v_34 = v_29 / 0.6
	v_29 = color_5:Lerp(color_4, (math.clamp(v_34, 0, 1)))
	local color_6 = entryState[v_u_5]

	if color_6 == nil then
		local v_35 = {}
		entryState[color_5] = v_35
	end

	if color_6.ImageColor3 ~= v_29 then
		color_6.ImageColor3 = v_29
		color_5.ImageColor3 = v_29
	end

	color_6 = entryState[label]

	if color_6 == nil then
		local v_36 = {}
		entryState[color_5] = v_36
	end

	if color_6.TextColor3 ~= v_29 then
		color_6.TextColor3 = v_29
		color_5.TextColor3 = v_29
	end

	if value_12 - value > 0.03333333333333333 then
		value = value_12
		local v_37 = Vector2.new(math.random() * 2 - 1, math.random() * 2 - 1) * 1.6
	end

	local size = v_u_5.Size
	local v_38 = UDim2.new(1, -value_18 - 12 + zero.X, 0, 108.32000000000001 + zero.Y)
	color_6 = entryState[v_u_5]

	if color_6 == nil then
		local v_39 = {}
		entryState[color_5] = v_39
	end

	if color_6.Position ~= v_38 then
		color_6.Position = v_38
		color_5.Position = v_38
	end

	local flag_14 = 1 - amount_6 * (1 - value_14)
	v_38 = v_u_5
	color_6 = entryState[v_38]

	if color_6 == nil then
		local v_40 = {}
		entryState[v_38] = v_40
	end

	if color_6.ImageTransparency ~= flag_14 then
		color_6.ImageTransparency = flag_14
		v_38.ImageTransparency = flag_14
	end

	v_38 = label
	color_6 = entryState[v_38]

	if color_6 == nil then
		local v_41 = {}
		entryState[v_38] = v_41
	end

	if color_6.TextTransparency ~= flag_14 then
		color_6.TextTransparency = flag_14
		v_38.TextTransparency = flag_14
	end

	v_38 = Gloss
	local uDim2_4 = UDim2.new(1, -value_18 - 12 - size.X.Offset - 10, 0, 108.32000000000001 + size.Y.Offset / 2)
	local TextStrokeTransparency = entryState[v_38]

	if TextStrokeTransparency == nil then
		local v_42 = {}
		entryState[v_38] = v_42
	end

	if TextStrokeTransparency.Position ~= uDim2_4 then
		TextStrokeTransparency.Position = uDim2_4
		v_38.Position = uDim2_4
	end

	v_38 = Gloss
	local value_24 = 1 - amount_6 * 0.85 * (1 - value_14)
	TextStrokeTransparency = entryState[v_38]

	if TextStrokeTransparency == nil then
		local v_43 = {}
		entryState[v_38] = v_43
	end

	if TextStrokeTransparency.TextTransparency ~= value_24 then
		TextStrokeTransparency.TextTransparency = value_24
		v_38.TextTransparency = value_24
	end

	v_38 = Gloss
	value_24 = 1 - amount_6 * 0.5 * (1 - value_14)
	TextStrokeTransparency = entryState[v_38]

	if TextStrokeTransparency == nil then
		local v_44 = {}
		entryState[v_38] = v_44
	end

	if TextStrokeTransparency.TextStrokeTransparency ~= value_24 then
		TextStrokeTransparency.TextStrokeTransparency = value_24
		v_38.TextStrokeTransparency = value_24
	end

	v_38 = amount
	value_24 = (Streak_2 >= SwordConfig.StreakBuff.Every and 1 or 0) - amount
	local value_25 = -value_11 * 5
	amount = v_38 + value_24 * (1 - math.exp(value_25))
	v_38 = v_u_6
	local uDim2_5 = UDim2.new(1, -value_18 - 12, 0, 108.32000000000001 + size.Y.Offset + 12)
	local TextStrokeTransparency_2 = entryState[v_38]

	if TextStrokeTransparency_2 == nil then
		local v_45 = {}
		entryState[v_38] = v_45
	end

	if TextStrokeTransparency_2.Position ~= uDim2_5 then
		TextStrokeTransparency_2.Position = uDim2_5
		v_38.Position = uDim2_5
	end

	v_38 = v_u_6
	local amount_12 = 1 - amount * 0.85 * (1 - value_14)
	TextStrokeTransparency_2 = entryState[v_38]

	if TextStrokeTransparency_2 == nil then
		local v_46 = {}
		entryState[v_38] = v_46
	end

	if TextStrokeTransparency_2.TextTransparency ~= amount_12 then
		TextStrokeTransparency_2.TextTransparency = amount_12
		v_38.TextTransparency = amount_12
	end

	v_38 = v_u_6
	amount_12 = 1 - amount * 0.5 * (1 - value_14)
	TextStrokeTransparency_2 = entryState[v_38]

	if TextStrokeTransparency_2 == nil then
		local v_47 = {}
		entryState[v_38] = v_47
	end

	if TextStrokeTransparency_2.TextStrokeTransparency ~= amount_12 then
		TextStrokeTransparency_2.TextStrokeTransparency = amount_12
		v_38.TextStrokeTransparency = amount_12
	end

	v_38 = amount_7
	amount_12 = (index_15 >= 3 and 1 or 0) - amount_7
	local Playing_2 = -value_11 * 8
	amount_7 = v_38 + amount_12 * (1 - math.exp(Playing_2))

	if index_15 >= 4 then
		local amount_13 = 1.65
	elseif index_15 >= 3 then
		local amount_14 = 1.4
	elseif index_15 >= 1 then
		amount_12 = Streak_2 - collection[1]
		local v_48 = math.min(amount_12, 5) * 0.05 + 1.1
	else
		local amount_15 = 1.1
	end

	amount_12 = amount_8
	Playing_2 = v_38 - amount_8
	local value_26 = -value_11 * 5
	amount_8 = amount_12 + Playing_2 * (1 - math.exp(value_26))
	value_26 = math.max(value_18, 39.6)

	for index_17, collection_11 in collection_2 do
		if Playing then
			if collection_11.From <= index_15 then
				local v_49 = liveFire ~= nil
			else
				local flag_15 = false
			end
		else
			Playing_2 = Playing
		end

		local value_27 = (Playing_2 and 1 or 0) - collection_11.Shown
		Playing_2 = -value_11 * 7
		collection_11.Shown = collection_11.Shown + value_27 * (1 - math.exp(Playing_2))
		value_27 = 1 - collection_11.Shown * (1 - value_14)
		ImageTransparency = entryState[collection_11.Image]

		if ImageTransparency == nil then
			local v_50 = {}
			entryState[v_3] = v_50
		end

		if ImageTransparency.ImageTransparency ~= value_27 then
			ImageTransparency.ImageTransparency = value_27
			v_3.ImageTransparency = value_27
		end

		local value_28 = 1 - (1 - value_27) * amount_7
		local ImageTransparency_3 = entryState[collection_11.Edge]

		if ImageTransparency_3 == nil then
			local v_51 = {}
			entryState[v_3] = v_51
		end

		if ImageTransparency_3.ImageTransparency ~= value_28 then
			ImageTransparency_3.ImageTransparency = value_28
			v_3.ImageTransparency = value_28
		end

		if collection_11.Shown < 0.01 then
			continue
		end

		local value_29 = amount_8 * 72 * collection_11.Scale * (collection_11.Shown * 0.15 + 0.85)
		value_28 = value_29 * liveFire.Size.X / liveFire.Size.Y
		local v_52 = value_19 + collection_11.Across * value_26
		collection_11.Image.Size = UDim2.fromOffset(value_28, value_29)
		collection_11.Image.Position = UDim2.fromOffset(v_52, value_20)
		collection_11.Image.ImageColor3 = color_3:Lerp(color_4, amount_7)
		collection_11.Edge.Size = UDim2.fromOffset(value_28 * 1.05, value_29 * 1.05)
		collection_11.Edge.Position = UDim2.fromOffset(v_52, value_20 + value_29 * 0.015)
		collection_11.Edge.ImageColor3 = color_3
		local flag_16 = true
	end

	value_26 = Offset - value_18 - 12 - size.X.Offset / 2
	value_18 = 108.32000000000001 + size.Y.Offset + 6

	for index_18, collection_12 in collectionData do
		local ImageTransparency_4 = entryState[entryTable[index_18]]

		if ImageTransparency_4 == nil then
			local v_53 = {}
			entryState[Offset] = v_53
		end

		if ImageTransparency_4.ImageTransparency ~= flag_14 then
			ImageTransparency_4.ImageTransparency = flag_14
			Offset.ImageTransparency = flag_14
		end

		if amount_6 < 0.01 or liveFire == nil then
			continue
		end

		Offset.Size = UDim2.fromOffset(size.X.Offset * collection_12.Width, size.Y.Offset * collection_12.Height * (amount_6 * 0.15 + 0.85))
		Offset.Position = UDim2.fromOffset(value_26, value_18)
		Offset.ImageColor3 = collection_12.Colour
		local flag_16 = true
	end

	if false and liveFire then
		liveFire:step(value_11, entry[math.max(index_15, 1)])
	end
end

local function start() --[[ Line: 610 ]]
	--[[
	Upvalues:
		[1] = build
		[2] = capturedVar_u_2
		[3] = Language
		[4] = t
		[5] = setBuff
		[6] = collectionState
		[7] = flag
		[8] = Gloss
		[9] = setWords
		[10] = localPlayer
		[11] = onStreak
		[12] = onBest
		[13] = amount_3
		[14] = RunService
		[15] = update
		[16] = Streak_2
	--]]
	build()
	capturedVar_u_2.Text = Language.spaced(t("STREAK"))
	setBuff()
	local Gloss_4 = collectionState[flag]

	if Gloss_4 then
		Gloss.Text = t(Gloss_4.Gloss)
	end

	Language.changed(setWords)
	localPlayer:GetAttributeChangedSignal("Streak"):Connect(onStreak)
	localPlayer:GetAttributeChangedSignal("BestStreak"):Connect(onBest)
	localPlayer:GetAttributeChangedSignal("Family"):Connect(setBuff)
	local BestStreak_2 = localPlayer:GetAttribute("BestStreak")

	if type(BestStreak_2) == "number" then
		local amount_16 = amount_3
		amount_3 = math.max(amount_16, BestStreak_2)
	end

	onStreak()
	RunService.RenderStepped:Connect(update)

	if RunService:IsStudio() then
		local StudioStreakInput = Instance.new("BindableFunction")
		StudioStreakInput.Name = "StudioStreakInput"

		local function getStreak(self: number?) --[[ Line: 626 ]]
			--[[
			Upvalues:
				[1] = localPlayer
				[2] = Streak_2
			--]]
			localPlayer:SetAttribute("Streak", self or 0)
			return Streak_2
		end
		StudioStreakInput.OnInvoke = getStreak

		StudioStreakInput.Parent = game:GetService("ReplicatedStorage")
	end
end
v_1.start = start

return v_1
