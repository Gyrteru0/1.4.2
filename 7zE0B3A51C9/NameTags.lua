-- [[ game.StarterPlayer.StarterPlayerScripts.Client.NameTags ]]
-- Decompiled with x2125.xyz
local CollectionService = game:GetService("CollectionService")
local Players = game:GetService("Players")
local ReplicatedStorage = game:GetService("ReplicatedStorage")
local RunService = game:GetService("RunService")
local Shared = ReplicatedStorage:WaitForChild("Shared")
local ArenaLayout = require(Shared.ArenaLayout)
local BeginnerMark = require(Shared.BeginnerMark)
local DuelMark = require(Shared.DuelMark)
local Outposts = require(Shared.Outposts)
local Leveling = require(Shared.Leveling)
local Names = require(Shared.Names)
local PeaceMark = require(Shared.PeaceMark)
local JapaneseText = require(script.Parent.JapaneseText)
local Language = require(script.Parent.Language)
local LiveFire = require(script.Parent.LiveFire)
local NameStyle = require(script.Parent.NameStyle)
local Ping = require(script.Parent.Ping)
local ScreenScale = require(script.Parent.ScreenScale)
local UIState = require(script.Parent.UIState)
local TempleExit = require(script.Parent.TempleExit)
local t = Language.t
local color = Color3.fromRGB(226, 222, 214)
local color_2 = Color3.fromRGB(16, 14, 12)
local font = Font.new("rbxasset://fonts/families/GothamSSm.json", Enum.FontWeight.SemiBold)
local color_3 = Color3.fromRGB(240, 236, 226)

local function kanjiShape(param: string) --[[ Line: 143 ]]
	--[[
	Upvalues:
		[1] = JapaneseText
		[2] = DuelMark
	--]]
	local vector2 = Vector2.new(JapaneseText.TEXTS[param].Width, JapaneseText.TEXTS[param].Height)
	local X = DuelMark.visible(vector2)
	return X, vector2.X * X.X / (vector2.Y * X.Y)
end

local PICTURE = DuelMark.PICTURE
local vector2_2 = Vector2.new(JapaneseText.TEXTS[PICTURE].Width, JapaneseText.TEXTS[PICTURE].Height)
local X_2 = DuelMark.visible(vector2_2)
local value = vector2_2.X * X_2.X / (vector2_2.Y * X_2.Y)
local collection = {
	{
		["Mirror"] = nil,
		["ImageRectOffset"] = "StreakMark",
		["Scale"] = "連斬",
		["dressStreak"] = nil,
		["ofBody"] = nil,
		["shown"] = false,
		["At"] = Leveling.Bounty.From,
		["Colour"] = DuelMark.RED,
		["Edge"] = DuelMark.OUTLINE
	},
	{
		["Mirror"] = 10,
		["ImageRectOffset"] = "TitleMark10",
		["Scale"] = "妖刀",
		["dressStreak"] = nil,
		["ofBody"] = nil,
		["shown"] = true,
		["Colour"] = Color3.fromRGB(206, 30, 40),
		["Edge"] = DuelMark.OUTLINE
	},
	{
		["Mirror"] = 20,
		["ImageRectOffset"] = "TitleMark20",
		["Scale"] = "人斬り",
		["dressStreak"] = nil,
		["ofBody"] = nil,
		["shown"] = true,
		["Colour"] = Color3.fromRGB(158, 84, 232),
		["Edge"] = DuelMark.OUTLINE
	},
	{
		["Mirror"] = 30,
		["ImageRectOffset"] = "TitleMark30",
		["Scale"] = "修羅",
		["dressStreak"] = nil,
		["ofBody"] = nil,
		["shown"] = true,
		["Colour"] = Color3.fromRGB(46, 126, 236),
		["Edge"] = DuelMark.OUTLINE
	},
	{
		["Mirror"] = 40,
		["ImageRectOffset"] = "TitleMark40",
		["Scale"] = "鬼神",
		["dressStreak"] = nil,
		["ofBody"] = nil,
		["shown"] = true,
		["Colour"] = Color3.fromRGB(24, 168, 112),
		["Edge"] = DuelMark.OUTLINE
	},
	{
		["Mirror"] = 50,
		["ImageRectOffset"] = "TitleMark50",
		["Scale"] = "死神",
		["dressStreak"] = nil,
		["ofBody"] = nil,
		["shown"] = true,
		["Colour"] = Color3.fromRGB(8, 6, 6),
		["Edge"] = color_3
	}
}

for index, collection_2 in collection do
	local Picture = collection_2.Picture
	local vector2_3 = Vector2.new(JapaneseText.TEXTS[Picture].Width, JapaneseText.TEXTS[Picture].Height)
	local X_3 = DuelMark.visible(vector2_3)
	local v_1 = vector2_3.X * X_3.X / (vector2_3.Y * X_3.Y)
	collection_2.Share = X_3
	collection_2.Aspect = v_1
end

local collectionTable = {
	{
		["BeginnerMark"] = 1.05,
		["dressStreak"] = nil,
		["Size"] = 1.5,
		["Flames"] = 2.1,
		["LayoutOrder"] = true,
		["Colour"] = Color3.fromRGB(8, 6, 6)
	},
	{
		["BeginnerMark"] = 0.35,
		["dressStreak"] = nil,
		["Size"] = 1.15,
		["Flames"] = 1.6,
		["LayoutOrder"] = false,
		["Colour"] = Color3.new(1, 1, 1)
	}
}
local vector2_4 = Vector2.new(JapaneseText.TEXTS.HolderMark.Width, JapaneseText.TEXTS.HolderMark.Height)
local X_4 = DuelMark.visible(vector2_4)
local value_2 = vector2_4.X * X_4.X / (vector2_4.Y * X_4.Y)
local collectionState = {
	{
		["dressStreak"] = nil,
		["Size"] = 1.42,
		["Flames"] = 2.06,
		["Colour"] = DuelMark.RED
	},
	{
		["dressStreak"] = nil,
		["Size"] = 1.28,
		["Flames"] = 1.86,
		["Colour"] = Color3.fromRGB(8, 6, 6)
	}
}
local localPlayer = Players.LocalPlayer
local v_2 = {}
local collectionData = {}
local raycastParams = RaycastParams.new()
raycastParams.FilterType = Enum.RaycastFilterType.Exclude
raycastParams.RespectCanCollide = true

local function isBeginner(param_2: userdata) --[[ Line: 233 ]]
	--[[
	Upvalues:
		[1] = Players
		[2] = BeginnerMark
	--]]
	local flag = Players:GetPlayerFromCharacter(param_2)

	if flag then
		return BeginnerMark.isBeginner((flag:GetAttribute("Level")))
	else
		return param_2:GetAttribute("Home") == "Beginners"
	end
end

local function streakOf(flag_2: userdata) --[[ Line: 244 ]]
	--[[
	Upvalues:
		[1] = Players
		[2] = RunService
		[3] = Leveling
	--]]
	local v_3

	if Players:GetPlayerFromCharacter(flag_2) then
		v_3 = flag_2:GetAttribute("Streak")
	elseif RunService:IsStudio() then
		v_3 = flag_2:GetAttribute("StudioStreak")
	else
		v_3 = nil
	end

	if type(v_3) == "number" and Leveling.Bounty.From <= v_3 then
		return math.floor(v_3)
	else
		return nil
	end
end

local function streakLook(flag_3: number) --[[ Line: 252 ]]
	--[[
	Upvalues:
		[1] = collection
	--]]
	for index_2, collection_3 in collection do
		if collection_3.At > flag_3 then
			continue
		end

		local collection_4 = collection_3
	end

	return collection[1]
end

local liveFire = nil
local flag_4 = false

local function flameFire() --[[ Line: 267 ]]
	--[[
	Upvalues:
		[1] = flag_4
		[2] = collectionTable
		[3] = liveFire
		[4] = LiveFire
	--]]
	if not flag_4 then
		flag_4 = true
		local v_4 = {}

		for index_3, collection_5 in collectionTable do
			v_4[index_3] = collection_5.Behind
		end

		liveFire = LiveFire.new(v_4)
	end

	return liveFire
end

local function dressStreak(StreakFlames, Picture_2) --[[ Line: 281 ]]
	--[[
	Upvalues:
		[1] = JapaneseText
		[2] = flag_4
		[3] = collectionTable
		[4] = liveFire
		[5] = LiveFire
	--]]
	StreakFlames.StreakLook = Picture_2
	StreakFlames.Count.TextColor3 = Picture_2.Colour
	StreakFlames.Count.TextStrokeColor3 = Picture_2.Edge
	local Streak_2, ContentsTable

	if StreakFlames.StreakInk[1] == nil then
		Streak_2 = StreakFlames.Streak
		Streak_2.Text = Picture_2.Text
		Streak_2.TextColor3 = Picture_2.Colour
		Streak_2.TextStrokeColor3 = Picture_2.Edge
	else
		Streak_2 = JapaneseText.build(Picture_2.Picture .. "Edge", Picture_2.Edge)
		local flag_5 = JapaneseText.build(Picture_2.Picture, Picture_2.Colour)

		if Streak_2 and flag_5 then
			for index_4, entry in { Streak_2, flag_5 } do
				ContentsTable = StreakFlames.StreakInk[index_4]
				ContentsTable.ImageContent = Content.fromObject(entry)
				ContentsTable.Size = UDim2.fromScale(1 / Picture_2.Share.X, 1 / Picture_2.Share.Y)
			end
		end
	end

	if Picture_2.Flames and StreakFlames.StreakInk[1] ~= nil then
		if not flag_4 then
			flag_4 = true
			ContentsTable = {}

			for index_5, collection_6 in collectionTable do
				ContentsTable[index_5] = collection_6.Behind
			end

			liveFire = LiveFire.new(ContentsTable)
		end

		ContentsTable = liveFire
	else
		ContentsTable = nil
	end

	for index_6, entry_2 in StreakFlames.StreakFlames do
		entry_2.Visible = ContentsTable ~= nil

		if not ContentsTable then
			continue
		end

		entry_2.ImageContent = ContentsTable.Contents[index_6]

		if collectionTable[index_6].Mirror then
			entry_2.ImageRectOffset = Vector2.new(ContentsTable.Size.X, 0)
			entry_2.ImageRectSize = Vector2.new(-ContentsTable.Size.X, ContentsTable.Size.Y)
		end
	end

	StreakFlames.Scale = 0
	StreakFlames.Shown = nil
end

local function refreshPing(param_3: userdata, Ping_3) --[[ Line: 318 ]]
	--[[
	Upvalues:
		[1] = Ping
		[2] = t
	--]]
	local flag_6 = Ping.ofBody(param_3)
	local flag_7

	if flag_6 == nil then
		flag_7 = false
	else
		flag_7 = Ping.shown()
	end

	if flag_7 then
		Ping_3.Ping.Text = t("{ping} ms", {
			["Width"] = nil,
			["ping"] = flag_6
		})
		Ping_3.Ping.TextColor3 = Ping.colourOf(flag_6)
	end

	if flag_7 ~= Ping_3.Ping.Visible then
		Ping_3.Ping.Visible = flag_7
		Ping_3.Shown = nil
	end
end

local function refresh(Name_2: userdata, HeldFlames) --[[ Line: 333 ]]
	--[[
	Upvalues:
		[1] = Names
		[2] = t
		[3] = Players
		[4] = NameStyle
		[5] = BeginnerMark
		[6] = DuelMark
		[7] = Outposts
		[8] = flag_4
		[9] = collectionTable
		[10] = liveFire
		[11] = LiveFire
		[12] = streakOf
		[13] = collection
		[14] = dressStreak
		[15] = refreshPing
	--]]
	local v_5 = Name_2:GetAttribute("Family")
	local v_6 = Name_2:GetAttribute("Given")

	if type(v_5) ~= "string" then
		v_5 = nil
	end

	local flag_8 = Names.shown(Name_2)

	if flag_8 then
		local v_12 = t(flag_8)
	else
		if type(v_6) ~= "string" then
			v_6 = nil
		end

		local v_12 = Names.full(v_5, v_6)
	end

	if v_12 == "" then
		flag_8 = Players:GetPlayerFromCharacter(Name_2)
		v_6 = Name_2:FindFirstChildOfClass("Humanoid")

		if flag_8 then
			local v_12 = NameStyle.of(flag_8)
		elseif v_6 and v_6.DisplayName ~= "" then
			local v_12 = v_6.DisplayName
		else
			local v_12 = Name_2.Name
		end
	end

	HeldFlames.Label.Text = v_12
	HeldFlames.Label.TextColor3 = Names.colourOf(v_5)
	v_5 = HeldFlames.Mark
	local v_12 = Players:GetPlayerFromCharacter(Name_2)

	if v_12 then
		v_6 = BeginnerMark.isBeginner((v_12:GetAttribute("Level")))
	else
		v_6 = Name_2:GetAttribute("Home") == "Beginners"
	end

	v_5.Visible = v_6
	HeldFlames.Duel.Visible = DuelMark.fights(Name_2)
	v_6 = HeldFlames.Held
	v_5 = Outposts.on()

	if v_5 then
		local v_13 = type(Name_2:GetAttribute(Outposts.HELD)) == "string"
	end

	v_6.Visible = v_5

	if HeldFlames.Held.Visible and HeldFlames.HeldFlames[1] then
		if not flag_4 then
			flag_4 = true
			local v_14 = {}

			for index_7, collection_7 in collectionTable do
				v_14[index_7] = collection_7.Behind
			end

			liveFire = LiveFire.new(v_14)
		end

		v_6 = liveFire

		for index_8, entry_3 in HeldFlames.HeldFlames do
			entry_3.Visible = v_6 ~= nil

			if not v_6 then
				continue
			end

			entry_3.ImageContent = v_6.Contents[2]
		end
	end

	if HeldFlames.Duel.Visible then
		v_6 = nil
	else
		v_6 = streakOf(Name_2)
	end

	HeldFlames.Streak.Visible = v_6 ~= nil
	HeldFlames.Count.Visible = v_6 ~= nil
	HeldFlames.Count.Text = not v_6 and "" or tostring(v_6)

	if v_6 then
		v_5 = collection[1]

		for index_9, collection_8 in collection do
			if collection_8.At > v_6 then
				continue
			end

			v_5 = collection_8
		end

		if v_5 ~= HeldFlames.StreakLook then
			for index_10, collection_9 in collection do
				if collection_9.At > v_6 then
					continue
				end

				local collection_10 = collection_9
			end

			dressStreak(HeldFlames, collection[1])
		end
	end

	HeldFlames.Shown = nil
	v_12 = Players:GetPlayerFromCharacter(Name_2)

	if v_12 then
		v_12 = v_12:GetAttribute("Level")
	end

	HeldFlames.Level.Visible = type(v_12) == "number"
	HeldFlames.Level.Text = type(v_12) ~= "number" and "" or t("LV {level}", {
		["fromScale"] = nil,
		["level"] = v_12
	})
	refreshPing(Name_2, HeldFlames)
end

local function newMark(value_3: number, param_4, param_5: string?, param_6: number?) --[[ Line: 379 ]]
	--[[
	Upvalues:
		[1] = BeginnerMark
	--]]
	local OUTLINE = param_4 or BeginnerMark
	local frame = Instance.new("Frame")
	frame.Name = param_5 or "BeginnerMark"
	frame.BackgroundTransparency = 1
	local v_15 = value_3 / OUTLINE.ASPECT + 0.5
	frame.Size = UDim2.fromOffset(math.floor(v_15), value_3)
	frame.LayoutOrder = param_6 or 1

	for index_11, Outline in {
		{
			["StudioStreak"] = 0.16,
			["number"] = true
		},
		{
			["StudioStreak"] = 0,
			["number"] = false
		}
	} do
		for index_12, Height in OUTLINE.strips(8) do
			local frame_2 = Instance.new("Frame")
			frame_2.BorderSizePixel = 0

			if Outline.Outline then
				local v_17 = OUTLINE.OUTLINE
			else
				local v_17 = Height.Color
			end

			frame_2.BackgroundColor3 = v_17
			frame_2.Position = UDim2.fromScale((Height.X - 0.5) * (1 + Outline.Grow) + 0.5, (Height.Y - 0.5) * (1 + Outline.Grow) + 0.5)
			frame_2.Size = UDim2.fromScale(Height.Width * (1 + Outline.Grow) + 0.01, Height.Height * (1 + Outline.Grow))
			frame_2.ZIndex = Outline.Outline and 1 or 2
			frame_2.Parent = frame
		end
	end

	return frame
end

local function newKanjiMark(param_7: string, param_8: string, text: string, X_5: userdata, value_4: number, param_9: number) --[[ Line: 407 ]]
	--[[
	Upvalues:
		[1] = JapaneseText
		[2] = DuelMark
		[3] = font
	--]]
	local flag_9 = JapaneseText.build(param_8, DuelMark.RED)
	local flag_10 = JapaneseText.build(param_8 .. "Edge", DuelMark.OUTLINE)

	if flag_9 ~= nil and flag_10 ~= nil then
		local frame_3 = Instance.new("Frame")
		frame_3.Name = param_7
		frame_3.BackgroundTransparency = 1
		local label = value_4 * 15 + 0.5
		frame_3.Size = UDim2.fromOffset(math.floor(label), 15)
		frame_3.LayoutOrder = param_9
		local v_18 = {}

		for index_13, entry_4 in { flag_10, flag_9 } do
			local ilabel = Instance.new("ImageLabel")
			ilabel.Name = index_13 == 1 and "Edge" or "Glyph"
			ilabel.BackgroundTransparency = 1
			ilabel.AnchorPoint = Vector2.new(0.5, 0.5)
			ilabel.Position = UDim2.fromScale(0.5, 0.5)
			ilabel.Size = UDim2.fromScale(1 / X_5.X, 1 / X_5.Y)
			ilabel.ImageContent = Content.fromObject(entry_4)
			ilabel.ZIndex = index_13
			ilabel.Parent = frame_3
			table.insert(v_18, ilabel)
		end

		return frame_3, v_18
	end

	local label = Instance.new("TextLabel")
	label.Name = param_7
	label.BackgroundTransparency = 1
	label.Size = UDim2.fromScale(0, 1)
	label.AutomaticSize = Enum.AutomaticSize.X
	label.LayoutOrder = param_9
	label.FontFace = font
	label.TextSize = 15
	label.Text = text
	label.TextColor3 = DuelMark.RED
	label.TextStrokeColor3 = DuelMark.OUTLINE
	label.TextStrokeTransparency = 0
	return label, {}
end

local function hideRobloxName(param_10: userdata) --[[ Line: 447 ]]
	local humanoid = param_10:FindFirstChildOfClass("Humanoid") or param_10:WaitForChild("Humanoid", 10)

	if humanoid and humanoid:IsA("Humanoid") then
		humanoid.DisplayDistanceType = Enum.HumanoidDisplayDistanceType.None
	end
end

local function untrack(param_11: userdata) --[[ Line: 454 ]]
	--[[
	Upvalues:
		[1] = collectionData
	--]]
	local Connections = collectionData[param_11]

	if Connections ~= nil then
		collectionData[param_11] = nil

		for index_14, entry_5 in Connections.Connections do
			entry_5:Disconnect()
		end

		Connections.Gui:Destroy()
	end
end

local function track(AncestryChanged: userdata) --[[ Line: 466 ]]
	--[[
	Upvalues:
		[1] = collectionData
		[2] = localPlayer
		[3] = font
		[4] = color_2
		[5] = newMark
		[6] = color
		[7] = PeaceMark
		[8] = newKanjiMark
		[9] = DuelMark
		[10] = X_2
		[11] = value
		[12] = Outposts
		[13] = X_4
		[14] = value_2
		[15] = collectionState
		[16] = collection
		[17] = collectionTable
		[18] = refresh
		[19] = Players
		[20] = refreshPing
		[21] = RunService
		[22] = hideRobloxName
	--]]
	if AncestryChanged:IsA("Model") and (not collectionData[AncestryChanged] and AncestryChanged ~= localPlayer.Character) then
		local NameTag = Instance.new("BillboardGui")
		NameTag.Name = "NameTag"
		NameTag.ResetOnSpawn = false
		NameTag.AlwaysOnTop = true
		NameTag.LightInfluence = 0
		NameTag.MaxDistance = 100
		NameTag.StudsOffsetWorldSpace = Vector3.new(0, 2.1, 0)
		NameTag.Size = UDim2.fromOffset(260, 22)
		NameTag.Enabled = false
		local uiStyle = Instance.new("UIListLayout")
		uiStyle.FillDirection = Enum.FillDirection.Horizontal
		uiStyle.HorizontalAlignment = Enum.HorizontalAlignment.Center
		uiStyle.VerticalAlignment = Enum.VerticalAlignment.Center
		uiStyle.SortOrder = Enum.SortOrder.LayoutOrder
		uiStyle.Padding = UDim.new(0, 4)
		uiStyle.Parent = NameTag
		local Ping_2 = Instance.new("TextLabel")
		Ping_2.Name = "Ping"
		Ping_2.BackgroundTransparency = 1
		Ping_2.Size = UDim2.fromScale(0, 1)
		Ping_2.AutomaticSize = Enum.AutomaticSize.X
		Ping_2.LayoutOrder = 0
		Ping_2.FontFace = font
		Ping_2.TextSize = 11
		Ping_2.TextStrokeColor3 = color_2
		Ping_2.TextStrokeTransparency = 0.25
		Ping_2.Visible = false
		Ping_2.Parent = NameTag
		local gui = newMark(15)
		gui.Visible = false
		gui.Parent = NameTag
		local Level = Instance.new("TextLabel")
		Level.Name = "Level"
		Level.BackgroundTransparency = 1
		Level.Size = UDim2.fromScale(0, 1)
		Level.AutomaticSize = Enum.AutomaticSize.X
		Level.LayoutOrder = 2
		Level.FontFace = font
		Level.TextSize = 11
		Level.TextColor3 = color
		Level.TextStrokeColor3 = color_2
		Level.TextStrokeTransparency = 0.25
		Level.Visible = false
		Level.Parent = NameTag
		local Name = Instance.new("TextLabel")
		Name.Name = "Name"
		Name.BackgroundTransparency = 1
		Name.Size = UDim2.fromScale(0, 1)
		Name.AutomaticSize = Enum.AutomaticSize.X
		Name.LayoutOrder = 3
		Name.FontFace = font
		Name.TextSize = 15
		Name.TextStrokeColor3 = color_2
		Name.TextStrokeTransparency = 0.25
		Name.Parent = NameTag
		local gui_2 = newMark(15, PeaceMark, "PeaceMark", 4)
		gui_2.Visible = false
		gui_2.Parent = NameTag
		local gui_3, v_19 = newKanjiMark("DuelMark", DuelMark.PICTURE, DuelMark.TEXT, X_2, value, 5)
		gui_3.Visible = false
		gui_3.Parent = NameTag
		local HolderMark, collection_11

		if Outposts.on() then
			HolderMark, collection_11 = newKanjiMark("HolderMark", "HolderMark", "砦主", X_4, value_2, 5)
		else
			HolderMark = Instance.new("TextLabel")
			HolderMark.Name = "HolderMark"
			HolderMark.BackgroundTransparency = 1
			HolderMark.Text = ""
			HolderMark.LayoutOrder = 5
			collection_11 = {}
		end

		HolderMark.Visible = false
		local v_20 = {}

		if collection_11[1] then
			for index_15, collection_12 in collectionState do
				local Flame = Instance.new("ImageLabel")
				Flame.Name = "Flame"
				Flame.BackgroundTransparency = 1
				Flame.AnchorPoint = Vector2.new(0.5, 1)
				Flame.Position = UDim2.fromScale(0.5, 1.15)
				Flame.Size = UDim2.fromScale(collection_12.Width, collection_12.Height)
				Flame.ImageColor3 = collection_12.Colour
				Flame.ZIndex = index_15
				Flame.Visible = false
				Flame.Parent = HolderMark
				v_20[index_15] = Flame
			end

			for index_16, collection_13 in collection_11 do
				collection_13.ZIndex = #collectionState + index_16
			end
		end

		HolderMark.Parent = NameTag
		local Picture_3 = collection[1]
		local gui_4, entry_21 = newKanjiMark("StreakMark", Picture_3.Picture, Picture_3.Text, Picture_3.Share, Picture_3.Aspect, 6)
		gui_4.Visible = false
		local v_22 = {}

		if entry_21[1] then
			for index_17, collection_14 in collectionTable do
				local Flame_2 = Instance.new("ImageLabel")
				Flame_2.Name = "Flame"
				Flame_2.BackgroundTransparency = 1
				Flame_2.AnchorPoint = Vector2.new(0.5, 1)
				Flame_2.Position = UDim2.fromScale(0.5, 1.15)
				Flame_2.Size = UDim2.fromScale(collection_14.Width, collection_14.Height)
				Flame_2.ImageColor3 = collection_14.Colour
				Flame_2.ZIndex = index_17
				Flame_2.Visible = false
				Flame_2.Parent = gui_4
				v_22[index_17] = Flame_2
			end

			for index_18, collection_15 in entry_21 do
				collection_15.ZIndex = #collectionTable + index_18
			end

			Name.ZIndex = #collectionTable + 3
		end

		gui_4.Parent = NameTag
		local Streak = Instance.new("TextLabel")
		Streak.Name = "Streak"
		Streak.BackgroundTransparency = 1
		Streak.Size = UDim2.fromScale(0, 1)
		Streak.AutomaticSize = Enum.AutomaticSize.X
		Streak.LayoutOrder = 7
		Streak.FontFace = font
		Streak.TextSize = 13
		Streak.TextColor3 = DuelMark.RED
		Streak.TextStrokeColor3 = color_2
		Streak.TextStrokeTransparency = 0.25
		Streak.ZIndex = #collectionTable + 3
		Streak.Visible = false
		Streak.Parent = NameTag
		local config = {
			["tostring"] = nil,
			["LV {level}"] = nil,
			["Mirror"] = nil,
			["build"] = nil,
			["level"] = nil,
			["refresh"] = nil,
			["Instance"] = nil,
			["Frame"] = nil,
			["BeginnerMark"] = nil,
			["HELD"] = nil,
			["BackgroundTransparency"] = nil,
			["fromOffset"] = nil,
			["ASPECT"] = nil,
			["Grow"] = nil,
			["Outline"] = nil,
			["strips"] = nil,
			["BorderSizePixel"] = nil,
			["OUTLINE"] = nil,
			["Color"] = 1,
			["Position"] = 0,
			["Parent"] = false,
			["RED"] = (-1 / 0),
			["Enum"] = nil,
			["AutomaticSize"] = nil,
			["Gui"] = NameTag,
			["Label"] = Name,
			["Level"] = Level,
			["Ping"] = Ping_2,
			["Row"] = uiStyle,
			["Mark"] = gui,
			["Peace"] = gui_2,
			["Duel"] = gui_3,
			["DuelInk"] = v_19,
			["Streak"] = gui_4,
			["StreakInk"] = entry_21,
			["StreakFlames"] = v_22,
			["Held"] = HolderMark,
			["HeldInk"] = collection_11,
			["HeldFlames"] = v_20,
			["Count"] = Streak,
			["Connections"] = {}
		}
		collectionData[AncestryChanged] = config
		refresh(AncestryChanged, config)

		for index_19, entry_6 in {
			"Family",
			"Given",
			"Duel",
			"Streak",
			"StudioStreak",
			Outposts.HELD
		} do
			local v_23 = AncestryChanged:GetAttributeChangedSignal(entry_6)

			local function v_24() --[[ Line: 639 ]]
				--[[
				Upvalues:
					[1] = refresh
					[2] = AncestryChanged
					[3] = config
				--]]
				refresh(AncestryChanged, config)
			end

			table.insert(config.Connections, v_23:Connect(v_24))
		end

		local flag_11 = Players:GetPlayerFromCharacter(AncestryChanged)

		if flag_11 then
			local Level_2 = flag_11:GetAttributeChangedSignal("Level")

			local function LevelCallback() --[[ Line: 645 ]]
				--[[
				Upvalues:
					[1] = refresh
					[2] = AncestryChanged
					[3] = config
				--]]
				refresh(AncestryChanged, config)
			end

			table.insert(config.Connections, Level_2:Connect(LevelCallback))
			local Ping_4 = flag_11:GetAttributeChangedSignal("Ping")

			local function PingCallback() --[[ Line: 648 ]]
				--[[
				Upvalues:
					[1] = refreshPing
					[2] = AncestryChanged
					[3] = config
				--]]
				refreshPing(AncestryChanged, config)
			end

			table.insert(config.Connections, Ping_4:Connect(PingCallback))
		elseif RunService:IsStudio() then
			local Ping_5 = AncestryChanged:GetAttributeChangedSignal("Ping")

			local function PingCallback_2() --[[ Line: 652 ]]
				--[[
				Upvalues:
					[1] = refreshPing
					[2] = AncestryChanged
					[3] = config
				--]]
				refreshPing(AncestryChanged, config)
			end

			table.insert(config.Connections, Ping_5:Connect(PingCallback_2))
		end

		local function AncestryChangedCallback() --[[ Line: 656 ]]
			--[[
			Upvalues:
				[1] = AncestryChanged
				[2] = collectionData
			--]]
			if not AncestryChanged:IsDescendantOf(workspace) then
				local Connections_2 = collectionData[AncestryChanged]

				if Connections_2 == nil then
					return
				end

				collectionData[v_7] = nil

				for index_20, entry_7 in Connections_2.Connections do
					entry_7:Disconnect()
				end

				Connections_2.Gui:Destroy()
			end
		end

		table.insert(config.Connections, AncestryChanged.AncestryChanged:Connect(AncestryChangedCallback))
		NameTag.Parent = localPlayer:WaitForChild("PlayerGui")
		task.spawn(hideRobloxName, AncestryChanged)
	end
end

local function nameBlocked(value_5: vector, value_6: vector, param_12) --[[ Line: 666 ]]
	--[[
	Upvalues:
		[1] = raycastParams
	--]]
	local v_25 = table.clone(param_12)

	for index_21 = 1, 4 do
		raycastParams.FilterDescendantsInstances = v_25
		local Instance = workspace:Raycast(value_5, value_6 - value_5, raycastParams)

		if Instance == nil then
			return false
		end

		if Instance.Instance.Transparency < 0.5 then
			return true
		end

		table.insert(v_25, Instance.Instance)
	end

	return false
end

local function hiddenByForge(param_13: userdata) --[[ Line: 683 ]]
	local Head = param_13:FindFirstChild("Head")
	local flag_12 = Head ~= nil and Head:IsA("BasePart")

	if flag_12 then
		local v_26 = Head.LocalTransparencyModifier >= 0.99
	end

	return flag_12
end

local function alive(flag_13: userdata) --[[ Line: 688 ]]
	local humanoid_2 = flag_13:FindFirstChildOfClass("Humanoid")

	if humanoid_2 == nil or (humanoid_2.Health <= 0 or flag_13:GetAttribute("Fading") ~= nil) then
		humanoid_2 = false
	else
		local Head_2 = flag_13:FindFirstChild("Head")
		local flag_14 = Head_2 ~= nil and Head_2:IsA("BasePart")

		if flag_14 then
			local v_27 = Head_2.LocalTransparencyModifier >= 0.99
		end

		humanoid_2 = not flag_14
	end

	return humanoid_2
end

local function update(param_14: number) --[[ Line: 694 ]]
	--[[
	Upvalues:
		[1] = localPlayer
		[2] = UIState
		[3] = ScreenScale
		[4] = ArenaLayout
		[5] = collectionData
		[6] = TempleExit
		[7] = CollectionService
		[8] = nameBlocked
		[9] = PeaceMark
		[10] = BeginnerMark
		[11] = value
		[12] = value_2
		[13] = collection
		[14] = liveFire
	--]]
	local camera = workspace.CurrentCamera
	local character = localPlayer.Character

	if character then
		local v_30 = character:FindFirstChildOfClass("Humanoid")
	else
		local v_30 = character
	end

	local flag_15 = camera ~= nil and UIState.Playing

	if flag_15 then
		if UIState.Spectating == nil then
			if v_30 == nil then
				flag_15 = false
			else
				flag_15 = v_30.Health > 0
			end
		else
			flag_15 = true
		end
	end

	local v_30 = not camera and Vector3.new(0, 0, 0) or camera.CFrame.Position
	camera = os.clock()
	local value_7 = ScreenScale.get()
	local Fighter = nil
	local Built

	if ArenaLayout.Boss.OuterWall == nil then
		Built = false
	else
		Built = ArenaLayout.Boss.Built
	end

	local v_31 = UIState.Spectating or character

	if v_31 then
		local HumanoidRootPart = v_31:FindFirstChild("HumanoidRootPart")
	end

	local flag_16, v_32

	if Built then
		if v_31 and v_31:IsA("BasePart") then
			v_32 = v_31.Position
		else
			v_32 = v_30
		end

		v_31 = ArenaLayout.inBossZone(v_32)
	else
		v_31 = Built
	end

	for index_22, collection_16 in collectionData do
		v_32 = index_22:FindFirstChild("Head")
		flag_16 = flag_15 and (index_22 ~= character and index_22 ~= UIState.Spectating and (v_32 ~= nil and v_32:IsA("BasePart")))
		local v_33

		if flag_16 then
			v_33 = index_22:FindFirstChildOfClass("Humanoid")

			if v_33 == nil or (v_33.Health <= 0 or index_22:GetAttribute("Fading") ~= nil) then
				flag_16 = false
			else
				v_33 = index_22:FindFirstChild("Head")
				local Magnitude = v_33 ~= nil and v_33:IsA("BasePart")

				if Magnitude then
					local v_34 = v_33.LocalTransparencyModifier >= 0.99
				end

				flag_16 = not Magnitude
			end

			if flag_16 then
				flag_16 = not TempleExit.hides(index_22)
			end
		end

		local Magnitude = not flag_16 and (1 / 0) or (v_32.Position - v_30).Magnitude

		if Magnitude >= 100 then
			flag_16 = false
		end

		if flag_16 and (Built and ArenaLayout.inBossZone(v_32.Position) ~= v_31) then
			flag_16 = false
		end

		if flag_16 then
			if collection_16.Head ~= v_32 then
				collection_16.Head = v_32
				collection_16.Gui.Adornee = v_32
			end

			if camera - collection_16.CheckedAt >= 0.25 then
				collection_16.CheckedAt = camera

				if Fighter == nil then
					Fighter = CollectionService:GetTagged("Fighter")
					v_33 = workspace:FindFirstChild("KatanaFX")

					if v_33 then
						table.insert(Fighter, v_33)
					end
				end

				collection_16.Blocked = nameBlocked(v_30, v_32.Position + Vector3.new(0, 2.1, 0), Fighter)
				v_32 = PeaceMark.protects(index_22)

				if v_32 ~= collection_16.Peace.Visible then
					collection_16.Peace.Visible = v_32
					collection_16.Shown = nil
				end
			end

			flag_16 = not collection_16.Blocked
		end

		if flag_16 then
			v_32 = (Magnitude - 12) / 58
			v_33 = (1 - math.clamp(v_32, 0, 1) * 0.25) * 20 + 0.5
			v_32 = math.floor(v_33) / 20

			if v_32 ~= collection_16.Shrink or value_7 ~= collection_16.Scale then
				collection_16.Shrink = v_32
				collection_16.Scale = value_7
				v_33 = v_32 * value_7
				collection_16.Gui.Size = UDim2.fromOffset(260 * v_33, 22 * v_33)
				collection_16.Label.TextSize = 15 * v_33
				collection_16.Level.TextSize = 11 * v_33
				collection_16.Ping.TextSize = 11 * v_33
				local Row = collection_16.Row
				local v_35 = 4 * v_33 + 0.5
				Row.Padding = UDim.new(0, (math.floor(v_35)))
				local v_36 = collection_16.Mark
				local v_37 = 15 * v_33 / BeginnerMark.ASPECT + 0.5
				local v_38 = math.floor(v_37)
				v_37 = 15 * v_33 + 0.5
				v_36.Size = UDim2.fromOffset(v_38, (math.floor(v_37)))
				local v_39 = collection_16.Peace
				local v_40 = 15 * v_33 / PeaceMark.ASPECT + 0.5
				v_37 = math.floor(v_40)
				v_40 = 15 * v_33 + 0.5
				v_39.Size = UDim2.fromOffset(v_37, (math.floor(v_40)))

				if collection_16.DuelInk[1] then
					v_39 = collection_16.Duel
					v_40 = 15 * v_33 * value + 0.5
					v_37 = math.floor(v_40)
					v_40 = 15 * v_33 + 0.5
					v_39.Size = UDim2.fromOffset(v_37, (math.floor(v_40)))
				else
					collection_16.Duel.TextSize = 15 * v_33
				end

				if collection_16.HeldInk[1] then
					v_39 = collection_16.Held
					v_40 = 15 * v_33 * value_2 + 0.5
					v_37 = math.floor(v_40)
					v_40 = 15 * v_33 + 0.5
					v_39.Size = UDim2.fromOffset(v_37, (math.floor(v_40)))
				else
					collection_16.Held.TextSize = 15 * v_33
				end

				if collection_16.StreakInk[1] then
					local Aspect = collection_16.StreakLook or collection[1]
					v_36 = collection_16.Streak
					v_37 = 15 * v_33 * Aspect.Aspect + 0.5
					local v_41 = math.floor(v_37)
					v_37 = 15 * v_33 + 0.5
					v_36.Size = UDim2.fromOffset(v_41, (math.floor(v_37)))
				else
					collection_16.Streak.TextSize = 15 * v_33
				end

				collection_16.Count.TextSize = 13 * v_33
			end

			v_33 = (100 - Magnitude) / 25
			local value_8 = math.clamp(v_33, 0, 1)

			if value_8 ~= collection_16.Shown then
				collection_16.Shown = value_8
				collection_16.Label.TextTransparency = 1 - value_8
				collection_16.Label.TextStrokeTransparency = 1 - value_8 * 0.75
				collection_16.Level.TextTransparency = 1 - value_8
				collection_16.Level.TextStrokeTransparency = 1 - value_8 * 0.75
				collection_16.Ping.TextTransparency = 1 - value_8
				collection_16.Ping.TextStrokeTransparency = 1 - value_8 * 0.75

				for index_23, Visible in { collection_16.Mark, collection_16.Peace } do
					if not Visible.Visible then
						continue
					end

					for index_24, entry_8 in Visible:GetChildren() do
						entry_8.BackgroundTransparency = 1 - value_8
					end
				end

				for index_25, Mark in {
					{
						["Name"] = nil,
						["ASPECT"] = nil,
						["Mark"] = collection_16.Duel,
						["Ink"] = collection_16.DuelInk
					},
					{
						["Name"] = nil,
						["ASPECT"] = nil,
						["Mark"] = collection_16.Streak,
						["Ink"] = collection_16.StreakInk
					},
					{
						["Name"] = nil,
						["ASPECT"] = nil,
						["Mark"] = collection_16.Held,
						["Ink"] = collection_16.HeldInk
					}
				} do
					if not Mark.Mark.Visible then
						continue
					end

					for index_26, entry_9 in Mark.Ink do
						entry_9.ImageTransparency = 1 - value_8
					end

					if Mark.Ink[1] == nil then
						local Mark_2 = Mark.Mark
						Mark_2.TextTransparency = 1 - value_8
						Mark_2.TextStrokeTransparency = 1 - value_8
					end
				end

				collection_16.Count.TextTransparency = 1 - value_8
				collection_16.Count.TextStrokeTransparency = 1 - value_8 * 0.75

				for index_27, entry_10 in collection_16.StreakFlames do
					entry_10.ImageTransparency = 1 - value_8
				end

				for index_28, entry_11 in collection_16.HeldFlames do
					entry_11.ImageTransparency = 1 - value_8
				end
			end
		end

		Magnitude = flag_16 and not UIState.ImpactFrame

		if Magnitude then
			Magnitude = not UIState.HideUI
		end

		collection_16.Gui.Enabled = Magnitude
		local flag_17 = Magnitude and (collection_16.Streak.Visible and (collection_16.StreakFlames[1] and collection_16.StreakFlames[1].Visible)) and true or flag_17

		if not (Magnitude and (collection_16.Held.Visible and (collection_16.HeldFlames[1] and collection_16.HeldFlames[1].Visible))) then
			continue
		end

		flag_17 = true
	end

	if false and liveFire then
		liveFire:step(param_14)
	end
end

local function start() --[[ Line: 833 ]]
	--[[
	Upvalues:
		[1] = CollectionService
		[2] = track
		[3] = collectionData
		[4] = localPlayer
		[5] = Language
		[6] = refresh
		[7] = NameStyle
		[8] = Ping
		[9] = refreshPing
		[10] = RunService
		[11] = update
	--]]
	for index_29, entry_12 in CollectionService:GetTagged("Fighter") do
		track(entry_12)
	end

	CollectionService:GetInstanceAddedSignal("Fighter"):Connect(track)
	CollectionService:GetInstanceRemovedSignal("Fighter"):Connect(function(flag_18) --[[ Line: 838 ]]
		--[[
		Upvalues:
			[1] = collectionData
		--]]
		if flag_18:IsA("Model") then
			local Connections_3 = collectionData[flag_18]

			if Connections_3 == nil then
				return
			end

			collectionData[flag_18] = nil

			for index_30, entry_13 in Connections_3.Connections do
				entry_13:Disconnect()
			end

			Connections_3.Gui:Destroy()
		end
	end)
	localPlayer.CharacterAdded:Connect(function(character_2) --[[ Line: 844 ]]
		--[[
		Upvalues:
			[1] = collectionData
		--]]
		local Connections_4 = collectionData[character_2]

		if Connections_4 ~= nil then
			collectionData[character_2] = nil

			for index_31, entry_14 in Connections_4.Connections do
				entry_14:Disconnect()
			end

			Connections_4.Gui:Destroy()
		end
	end)
	Language.changed(function() --[[ Line: 847 ]]
		--[[
		Upvalues:
			[1] = collectionData
			[2] = refresh
		--]]
		for index_32, collection_17 in collectionData do
			refresh(index_32, collection_17)
		end
	end)
	NameStyle.changed(function() --[[ Line: 852 ]]
		--[[
		Upvalues:
			[1] = collectionData
			[2] = refresh
		--]]
		for index_33, collection_18 in collectionData do
			refresh(index_33, collection_18)
		end
	end)
	Ping.changed(function() --[[ Line: 857 ]]
		--[[
		Upvalues:
			[1] = collectionData
			[2] = refreshPing
		--]]
		for index_34, collection_19 in collectionData do
			refreshPing(index_34, collection_19)
		end
	end)
	RunService.RenderStepped:Connect(update)
end
v_2.start = start

return v_2
