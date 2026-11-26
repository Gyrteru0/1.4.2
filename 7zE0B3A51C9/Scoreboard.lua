-- [[ game.StarterPlayer.StarterPlayerScripts.Client.Scoreboard ]]
-- Decompiled with x2125.xyz
local GuiService = game:GetService("GuiService")
local Players = game:GetService("Players")
local ReplicatedStorage = game:GetService("ReplicatedStorage")
local RunService = game:GetService("RunService")
local StarterGui = game:GetService("StarterGui")
local UserInputService = game:GetService("UserInputService")
local Shared = ReplicatedStorage:WaitForChild("Shared")
local BeginnerMark = require(Shared.BeginnerMark)
local DuelMark = require(Shared.DuelMark)
local Lang = require(Shared.Lang)
local Names = require(Shared.Names)
local PeaceMark = require(Shared.PeaceMark)
local ForgeStyle = require(script.Parent.ForgeStyle)
local InputMode = require(script.Parent.InputMode)
local JapaneseText = require(script.Parent.JapaneseText)
local Keybinds = require(script.Parent.Keybinds)
local Language = require(script.Parent.Language)
local NameStyle = require(script.Parent.NameStyle)
local Ping = require(script.Parent.Ping)
local ScreenScale = require(script.Parent.ScreenScale)
local Invisible = require(script.Parent.Invisible)
local UIState = require(script.Parent.UIState)
local mark = Lang.mark
local t = Language.t
local collection = {
	{ mark("NAME"), 28, 330 },
	{ mark("LEVEL"), 370, 70 },
	{ mark("KILLS"), 450, 70 },
	{ mark("BOTS"), 530, 80 },
	{ mark("DEATHS"), 620, 70 },
	{ mark("STREAK"), 690, 60 },
	{ mark("PING"), 760, 60 }
}
local vector2 = Vector2.new(JapaneseText.TEXTS[DuelMark.PICTURE].Width, JapaneseText.TEXTS[DuelMark.PICTURE].Height)
local X = DuelMark.visible(vector2)
local v_1 = 16 * vector2.X * X.X / (vector2.Y * X.Y) + 0.5
local value = math.floor(v_1)
local localPlayer = Players.LocalPlayer
local v_2 = {}
local Scoreboard = nil
local Board = nil
local Rows = nil
local param = false
local entry = {}
local amount = 0
local amount_2 = 0
local index = nil
local state_table = {
	["Dueling"] = 80,
	["Level"] = 0,
	["SessionDummyKills"] = 0
}
local amount_3 = 0

local function cell(param_2: userdata, param_3: number, param_4: number, param_5: number, param_6: userdata, textColor: userdata) --[[ Line: 157 ]]
	local label = Instance.new("TextLabel")
	label.BackgroundTransparency = 1
	label.Position = UDim2.fromOffset(param_3, 0)
	label.Size = UDim2.new(0, param_4, 1, 0)
	label.FontFace = param_6
	label.TextSize = param_5
	label.TextColor3 = textColor
	label.TextXAlignment = Enum.TextXAlignment.Left
	label.TextTruncate = Enum.TextTruncate.AtEnd
	label.RichText = true
	label.Text = ""
	label.Parent = param_2
	return label
end

local function escape(param_7: string) --[[ Line: 174 ]]
	return param_7:gsub("&", "&amp;"):gsub("<", "&lt;"):gsub(">", "&gt;")
end

local function number(param_8: userdata, param_9: string) --[[ Line: 178 ]]
	local v_3 = param_8:GetAttribute(param_9)
	return type(v_3) ~= "number" and 0 or v_3
end

local function entries() --[[ Line: 186 ]]
	--[[
	Upvalues:
		[1] = Names
		[2] = t
		[3] = Players
		[4] = Invisible
		[5] = NameStyle
		[6] = Ping
		[7] = localPlayer
		[8] = BeginnerMark
		[9] = PeaceMark
		[10] = DuelMark
		[11] = ReplicatedStorage
		[12] = amount_3
	--]]
	local function nameOf(param_10: userdata, param_11: string) --[[ Line: 189 ]]
		--[[
		Upvalues:
			[1] = Names
			[2] = t
		--]]
		local Family = param_10:GetAttribute("Family")
		local Given = param_10:GetAttribute("Given")

		if type(Family) ~= "string" then
			Family = nil
		end

		local flag = Names.shown(param_10)
		local param_12

		if flag then
			param_12 = t(flag)
		else
			if type(Given) ~= "string" then
				Given = nil
			end

			param_12 = Names.full(Family, Given)
		end

		if param_12 == "" then
			param_12 = param_11
		end

		return param_12, Names.colourOf(Family)
	end

	local v_4 = {}

	for index_2, entry_2 in Players:GetPlayers() do
		if Invisible.isPlayer(entry_2) then
			continue
		end

		local flag_2, v_5 = nameOf(entry_2, "")
		local v_6 = NameStyle.of(entry_2):gsub("&", "&amp;"):gsub("<", "&lt;"):gsub(">", "&gt;")
		local stateTableState = {
			["Enum"] = nil,
			["TextXAlignment"] = nil,
			["Left"] = nil,
			["TextTruncate"] = nil,
			["AtEnd"] = nil,
			["RichText"] = nil,
			[""] = nil,
			["Text"] = nil,
			["Parent"] = nil,
			["cell"] = nil,
			["&"] = nil,
			["&amp;"] = nil,
			["gsub"] = nil
		}
		local flag_3

		if flag_2 == "" then
			flag_3 = v_6
		else
			flag_3 = flag_2
		end

		stateTableState.Name = flag_3
		stateTableState.Colour = v_5
		stateTableState.Tag = flag_2 == "" and "" or v_6
		local Level = entry_2:GetAttribute("Level")
		local Level_2 = type(Level) ~= "number" and 0 or Level
		stateTableState.Level = tostring(Level_2)
		local SessionKills = entry_2:GetAttribute("SessionKills")
		stateTableState.Kills = type(SessionKills) ~= "number" and 0 or SessionKills
		local SessionDummyKills = entry_2:GetAttribute("SessionDummyKills")
		stateTableState.Dummies = type(SessionDummyKills) ~= "number" and 0 or SessionDummyKills
		local SessionDeaths = entry_2:GetAttribute("SessionDeaths")
		stateTableState.Deaths = type(SessionDeaths) ~= "number" and 0 or SessionDeaths
		local Streak = entry_2:GetAttribute("Streak")
		stateTableState.Streak = type(Streak) ~= "number" and 0 or Streak
		stateTableState.Ping = Ping.of(entry_2)
		stateTableState.Mine = entry_2 == localPlayer
		stateTableState.Beginner = BeginnerMark.isBeginner((entry_2:GetAttribute("Level")))
		stateTableState.Peaceful = PeaceMark.isPeaceful(entry_2)
		stateTableState.Dueling = DuelMark.isDueling(entry_2)
		table.insert(v_4, stateTableState)
	end

	local SessionBots = ReplicatedStorage:FindFirstChild("SessionBots")

	if SessionBots then
		for index_3, entry_3 in SessionBots:GetChildren() do
			local v_7, v_8 = nameOf(entry_3, t("Bot"))
			local stateTableData = {
				["Enum"] = nil,
				["TextXAlignment"] = nil,
				["Left"] = nil,
				["TextTruncate"] = nil,
				["AtEnd"] = nil,
				["RichText"] = nil,
				[""] = nil,
				["Text"] = nil,
				["Parent"] = nil,
				["cell"] = false,
				["&"] = false,
				["&amp;"] = false,
				["gsub"] = false,
				["Name"] = v_7,
				["Colour"] = v_8,
				["Tag"] = t("bot"),
				["Level"] = t("-")
			}
			local Kills = entry_3:GetAttribute("Kills")
			stateTableData.Kills = type(Kills) ~= "number" and 0 or Kills
			local DummyKills = entry_3:GetAttribute("DummyKills")
			stateTableData.Dummies = type(DummyKills) ~= "number" and 0 or DummyKills
			local Deaths = entry_3:GetAttribute("Deaths")
			stateTableData.Deaths = type(Deaths) ~= "number" and 0 or Deaths
			local Streak_2 = entry_3:GetAttribute("Streak")
			stateTableData.Streak = type(Streak_2) ~= "number" and 0 or Streak_2
			table.insert(v_4, stateTableData)
		end
	end

	for index_4 = 1, amount_3 do
		local stateTableTable = {
			["Enum"] = nil,
			["TextXAlignment"] = nil,
			["Left"] = "made-up",
			["TextTruncate"] = nil,
			["AtEnd"] = nil,
			["RichText"] = nil,
			[""] = nil,
			["Text"] = 0,
			["Parent"] = nil,
			["cell"] = false,
			["&"] = false,
			["&amp;"] = false,
			["gsub"] = false,
			["Name"] = "Test Player " .. index_4,
			["Colour"] = Names.colourOf(nil)
		}
		local v_9 = index_4 * 7 % 50 + 1
		stateTableTable.Level = tostring(v_9)
		stateTableTable.Kills = index_4 * 5 % 9
		stateTableTable.Dummies = index_4 * 3 % 7
		stateTableTable.Deaths = index_4 % 4
		stateTableTable.Ping = index_4 * 47 % 330 + 20
		table.insert(v_4, stateTableTable)
	end

	return v_4
end

local function rowFor(value_2: number) --[[ Line: 260 ]]
	--[[
	Upvalues:
		[1] = entry
		[2] = Rows
		[3] = ForgeStyle
		[4] = collection
		[5] = cell
		[6] = ScreenScale
		[7] = BeginnerMark
		[8] = PeaceMark
		[9] = JapaneseText
		[10] = DuelMark
		[11] = value
		[12] = X
	--]]
	local flag_4 = entry[value_2]

	if flag_4 then
		return flag_4
	end

	local frame = Instance.new("Frame")
	frame.BackgroundTransparency = 1
	frame.Position = UDim2.fromOffset(0, (value_2 - 1) * 30)
	frame.Size = UDim2.new(1, 0, 0, 30)
	frame.Parent = Rows
	local frame_2 = Instance.new("Frame")
	frame_2.BorderSizePixel = 0
	frame_2.BackgroundColor3 = ForgeStyle.BUTTON
	frame_2.Position = UDim2.fromOffset(12, 6)
	frame_2.Size = UDim2.fromOffset(4, 18)
	frame_2.Parent = frame
	local entryTable = {}
	local v_10

	for index_5, collectionTable in collection do
		local PeaceMark_2 = index_5 == 1 and 18 or 16

		if index_5 == 1 then
			local v_14 = ForgeStyle.TITLE
		else
			local v_14 = ForgeStyle.NUMBERS
		end

		entryTable[index_5] = cell(frame, collectionTable[2], collectionTable[3], PeaceMark_2, v_14, ForgeStyle.TEXT)

		if index_5 ~= 1 then
			continue
		end

		local v_14 = cell(entryTable[index_5], 0, 0, 13, ForgeStyle.TITLE, ForgeStyle.DIM)
		v_14.Name = "Username"
		v_14.Position = UDim2.fromOffset(0, 1)
		v_14.RichText = true
		ScreenScale.follow(entryTable[index_5], v_14, 8, true)
	end

	local v_14 = Instance.new("Frame")
	v_14.Name = "BeginnerMark"
	v_14.BackgroundTransparency = 1
	v_14.AnchorPoint = Vector2.new(0, 0.5)
	v_14.Position = UDim2.new(0, collection[2][2] - 18, 0.5, 0)
	v_14.Size = UDim2.fromOffset(12, 16)
	v_14.Visible = false

	for index_6, Height in BeginnerMark.strips(6) do
		local PeaceMark_2 = Instance.new("Frame")
		PeaceMark_2.BorderSizePixel = 0
		PeaceMark_2.BackgroundColor3 = Height.Color
		PeaceMark_2.Position = UDim2.fromScale(Height.X, Height.Y)
		PeaceMark_2.Size = UDim2.fromScale(Height.Width + 0.01, Height.Height)
		PeaceMark_2.Parent = v_14
	end

	v_14.Parent = frame
	local PeaceMark_2 = Instance.new("Frame")
	PeaceMark_2.Name = "PeaceMark"
	PeaceMark_2.BackgroundTransparency = 1
	PeaceMark_2.AnchorPoint = Vector2.new(0, 0.5)
	PeaceMark_2.Size = UDim2.fromOffset(13, 16)
	PeaceMark_2.Visible = false

	for index_7, Height_2 in PeaceMark.strips(6) do
		local frame_3 = Instance.new("Frame")
		frame_3.BorderSizePixel = 0
		frame_3.BackgroundColor3 = Height_2.Color
		frame_3.Position = UDim2.fromScale(Height_2.X, Height_2.Y)
		frame_3.Size = UDim2.fromScale(Height_2.Width + 0.01, Height_2.Height)
		frame_3.Parent = PeaceMark_2
	end

	PeaceMark_2.Parent = frame
	local frame_3 = JapaneseText.build(DuelMark.PICTURE, DuelMark.RED)

	if frame_3 then
		v_10 = Instance.new("Frame")
		v_10.BackgroundTransparency = 1
		v_10.Size = UDim2.fromOffset(value, 16)
		local v_16 = Instance.new("ImageLabel")
		v_16.Name = "Glyph"
		v_16.BackgroundTransparency = 1
		v_16.AnchorPoint = Vector2.new(0.5, 0.5)
		v_16.Position = UDim2.fromScale(0.5, 0.5)
		v_16.Size = UDim2.fromScale(1 / X.X, 1 / X.Y)
		v_16.ImageContent = Content.fromObject(frame_3)
		v_16.Parent = v_10
	else
		v_10 = Instance.new("TextLabel")
		v_10.BackgroundTransparency = 1
		v_10.Size = UDim2.fromOffset(value, 16)
		v_10.FontFace = ForgeStyle.NUMBERS
		v_10.TextSize = 16
		v_10.Text = DuelMark.TEXT
		v_10.TextColor3 = DuelMark.RED
	end

	v_10.Name = "DuelMark"
	v_10.AnchorPoint = Vector2.new(0, 0.5)
	v_10.Visible = false
	v_10.Parent = frame
	local v_16 = {
		["TextLabel"] = nil,
		["SessionKills"] = nil,
		["SessionDummyKills"] = nil,
		["SessionDeaths"] = nil,
		["isBeginner"] = nil,
		["isPeaceful"] = nil,
		["Frame"] = frame,
		["Cells"] = entryTable,
		["Mark"] = frame_2,
		["Beginner"] = v_14,
		["Peace"] = PeaceMark_2,
		["Duel"] = v_10
	}
	entry[value_2] = v_16
	return v_16
end

local function room() --[[ Line: 371 ]]
	--[[
	Upvalues:
		[1] = ScreenScale
		[2] = Scoreboard
		[3] = GuiService
		[4] = localPlayer
		[5] = InputMode
	--]]
	local value_3 = ScreenScale.get()
	local Y = Scoreboard.AbsolutePosition.Y
	local value_4 = Scoreboard.AbsoluteSize.Y / value_3
	local value_5 = GuiService:GetGuiInset().Y / value_3 + 12
	local value_6 = math.max(80, value_5)
	value_5 = value_4 - 24
	local TouchControls = localPlayer.PlayerGui:FindFirstChild("TouchControls")

	if InputMode.isTouch() and (TouchControls and (TouchControls:IsA("ScreenGui") and TouchControls.Enabled)) then
		local value_7 = Scoreboard.AbsolutePosition.X + Scoreboard.AbsoluteSize.X / 2
		local flag_5 = value_7 - 840 * value_3 / 2
		local flag_6 = value_7 + 840 * value_3 / 2

		for index_8, AbsolutePosition in TouchControls:GetChildren() do
			if not AbsolutePosition:IsA("GuiButton") or (not AbsolutePosition.Visible or AbsolutePosition.AbsoluteSize.X <= 0) then
				continue
			end

			local X_2 = AbsolutePosition.AbsolutePosition.X
			local value_8 = (AbsolutePosition.AbsolutePosition.Y - Y) / value_3
			local value_9 = value_8 + AbsolutePosition.AbsoluteSize.Y / value_3

			if X_2 < flag_6 and (flag_5 < X_2 + AbsolutePosition.AbsoluteSize.X and value_4 < value_8 + value_9) then
				value_9 = value_8 - 10
				value_7 = math.min(value_7, value_9)
			end
		end

		if value_5 - value_6 < 206 then
			value_7 = value_5
		end
	else
		local value_7 = value_5
	end

	value_5 = (value_7 - value_6 - 86 - 30) / 30
	local value_7 = math.floor(value_5)
	return value_6, math.max(1, value_7)
end

local function scrollToPixel(param_13: number) --[[ Line: 401 ]]
	--[[
	Upvalues:
		[1] = amount
		[2] = amount_2
		[3] = ScreenScale
		[4] = Rows
	--]]
	local value_10 = amount - amount_2
	local v_17 = math.max(0, value_10) * 30 * ScreenScale.get()
	Rows.CanvasPosition = Vector2.new(0, (math.clamp(param_13, 0, v_17)))
end

local function scrollTo(value_11: number) --[[ Line: 407 ]]
	--[[
	Upvalues:
		[1] = ScreenScale
		[2] = amount
		[3] = amount_2
		[4] = Rows
	--]]
	local v_18 = value_11 * 30 * ScreenScale.get()
	local value_12 = amount - amount_2
	local v_19 = math.max(0, value_12) * 30 * ScreenScale.get()
	Rows.CanvasPosition = Vector2.new(0, (math.clamp(v_18, 0, v_19)))
end

local function firstShown() --[[ Line: 412 ]]
	--[[
	Upvalues:
		[1] = Rows
		[2] = ScreenScale
	--]]
	return Rows.CanvasPosition.Y / (30 * ScreenScale.get())
end

local function scrollBy(value_13: number) --[[ Line: 417 ]]
	--[[
	Upvalues:
		[1] = Rows
		[2] = ScreenScale
		[3] = amount
		[4] = amount_2
	--]]
	local value_14 = Rows.CanvasPosition.Y / (30 * ScreenScale.get()) + 0.5
	local v_20 = (math.floor(value_14) + value_13) * 30 * ScreenScale.get()
	value_14 = amount - amount_2
	local v_21 = math.max(0, value_14) * 30 * ScreenScale.get()
	Rows.CanvasPosition = Vector2.new(0, (math.clamp(v_20, 0, v_21)))
end

local function showMine() --[[ Line: 423 ]]
	--[[
	Upvalues:
		[1] = index
		[2] = amount_2
		[3] = ScreenScale
		[4] = amount
		[5] = Rows
	--]]
	if index and amount_2 < index then
		local value_15 = amount_2 / 2
		local amount_4 = index - math.ceil(value_15)
	else
		local amount_4 = 0
	end

	local value_15 = amount_4 * 30 * ScreenScale.get()
	local amount_4 = amount - amount_2
	local v_22 = math.max(0, amount_4) * 30 * ScreenScale.get()
	Rows.CanvasPosition = Vector2.new(0, (math.clamp(value_15, 0, v_22)))
end

local function update() --[[ Line: 431 ]]
	--[[
	Upvalues:
		[1] = entries
		[2] = index
		[3] = rowFor
		[4] = collection
		[5] = value
		[6] = t
		[7] = Ping
		[8] = ForgeStyle
		[9] = entry
		[10] = room
		[11] = amount
		[12] = amount_2
		[13] = state_table
		[14] = Board
		[15] = Rows
		[16] = InputMode
		[17] = ScreenScale
	--]]
	local amount_5 = entries()
	table.sort(amount_5, function(Dummies, Dummies_2) --[[ Line: 433 ]]
		if Dummies.Kills == Dummies_2.Kills then
			if Dummies.Dummies == Dummies_2.Dummies then
				if Dummies.Deaths == Dummies_2.Deaths then
					return Dummies.Name < Dummies_2.Name
				else
					return Dummies.Deaths < Dummies_2.Deaths
				end
			else
				return Dummies.Dummies > Dummies_2.Dummies
			end
		else
			return Dummies.Kills > Dummies_2.Kills
		end
	end)
	index = nil

	for index_9, collection_2 in amount_5 do
		if collection_2.Mine then
			index = index_9
		end

		local v_28 = rowFor(index_9)
		v_28.Frame.Visible = true
		v_28.Mark.Visible = collection_2.Mine
		v_28.Beginner.Visible = collection_2.Beginner
		v_28.Peace.Visible = collection_2.Peaceful
		v_28.Peace.Position = UDim2.new(0, collection[2][2] - (collection_2.Beginner and 35 or 19), 0.5, 0)
		local value_16 = collection[2][2] - (collection_2.Beginner and 22 or 6) - value
		v_28.Duel.Visible = collection_2.Dueling
		v_28.Duel.Position = UDim2.new(0, value_16, 0.5, 0)
		local v_24 = v_28.Cells[1]

		if collection_2.Dueling then
			local label_2 = value_16 - 4 - collection[1][2]
		else
			local label_2 = collection[1][3]
		end

		v_24.Size = UDim2.new(0, label_2, 1, 0)
		local label_2 = v_28.Cells[1]
		label_2.Text = collection_2.Name
		label_2.Username.Text = collection_2.Tag
		v_28.Cells[1].TextColor3 = collection_2.Colour
		v_28.Cells[2].Text = collection_2.Level
		label_2 = v_28.Cells[3]
		label_2.Text = tostring(collection_2.Kills)
		label_2 = v_28.Cells[4]
		label_2.Text = tostring(collection_2.Dummies)
		label_2 = v_28.Cells[5]
		label_2.Text = tostring(collection_2.Deaths)
		label_2 = v_28.Cells[6]
		local v_25 = collection_2.Streak
		label_2.Text = tostring(v_25)
		label_2 = v_28.Cells[7]
		v_28 = collection_2.Ping

		if v_28 then
			local v_26 = tostring(v_28)
		else
			v_25 = t("-")
		end

		label_2.Text = v_25

		if v_28 then
			v_25 = Ping.colourOf(v_28)
		else
			v_25 = ForgeStyle.TEXT
		end

		label_2.TextColor3 = v_25
	end

	for index_10 = #amount_5 + 1, #entry do
		entry[index_10].Frame.Visible = false
	end

	local label_2, v_27 = room()
	amount = #amount_5
	amount_5 = amount
	amount_2 = math.min(amount_5, v_27)
	amount_5 = amount_2 * 30 + 86 + 30

	if state_table.Top ~= label_2 or state_table.Height ~= amount_5 then
		Board.Position = UDim2.new(0.5, 0, 0, label_2)
		Board.Size = UDim2.fromOffset(840, amount_5)
		Rows.Size = UDim2.new(1, 0, 0, amount_2 * 30)
	end

	local v_28 = state_table
	local state_table_2 = state_table
	state_table.Top = label_2
	v_28.Height = amount_5
	state_table_2.Fits = v_27
	Rows.CanvasSize = UDim2.new(1, 0, 0, amount * 30)
	v_27 = InputMode.isTouch()
	Board.Active = v_27
	Rows.Active = v_27
	Rows.ScrollingEnabled = v_27

	if Rows.CanvasPosition.Y / (30 * ScreenScale.get()) > amount - amount_2 then
		v_27 = (amount - amount_2) * 30 * ScreenScale.get()
		state_table_2 = amount - amount_2
		v_28 = math.max(0, state_table_2) * 30 * ScreenScale.get()
		Rows.CanvasPosition = Vector2.new(0, (math.clamp(v_27, 0, v_28)))
	end
end

local function setShown(flag_7: boolean) --[[ Line: 504 ]]
	--[[
	Upvalues:
		[1] = param
		[2] = UIState
		[3] = Scoreboard
		[4] = update
		[5] = index
		[6] = amount_2
		[7] = ScreenScale
		[8] = amount
		[9] = Rows
	--]]
	param = flag_7
	UIState.BoardShown = flag_7
	Scoreboard.Enabled = flag_7

	if flag_7 then
		update()

		if index and amount_2 < index then
			local value_17 = amount_2 / 2
			local amount_6 = index - math.ceil(value_17)
		else
			local amount_6 = 0
		end

		local value_17 = amount_6 * 30 * ScreenScale.get()
		local amount_6 = amount - amount_2
		local v_29 = math.max(0, amount_6) * 30 * ScreenScale.get()
		Rows.CanvasPosition = Vector2.new(0, (math.clamp(value_17, 0, v_29)))
	end
end

local function state() --[[ Line: 515 ]]
	--[[
	Upvalues:
		[1] = param
		[2] = amount
		[3] = amount_2
		[4] = Rows
		[5] = ScreenScale
		[6] = index
		[7] = state_table
		[8] = InputMode
		[9] = Board
	--]]
	local state_table_3 = {
		nil,
		["Instance"] = nil,
		["new"] = nil,
		["TextLabel"] = nil,
		["BackgroundTransparency"] = nil,
		["UDim2"] = nil,
		["fromOffset"] = nil,
		["Position"] = nil,
		["Size"] = nil,
		["FontFace"] = nil,
		["TextSize"] = nil,
		["Shown"] = param,
		["Rows"] = amount,
		["Showing"] = amount_2
	}
	local value_18 = Rows.CanvasPosition.Y / (30 * ScreenScale.get()) + 0.5
	state_table_3.First = math.floor(value_18) + 1
	state_table_3.Mine = index
	state_table_3.Top = state_table.Top
	state_table_3.Height = state_table.Height
	state_table_3.Fits = state_table.Fits
	state_table_3.Touch = InputMode.isTouch()
	state_table_3.Takes = Board.Active
	state_table_3.Canvas = Rows.CanvasPosition.Y
	return state_table_3
end

local function toggle() --[[ Line: 532 ]]
	--[[
	Upvalues:
		[1] = param
		[2] = UIState
		[3] = Scoreboard
		[4] = update
		[5] = index
		[6] = amount_2
		[7] = ScreenScale
		[8] = amount
		[9] = Rows
	--]]
	local flag_8 = not param
	param = flag_8
	UIState.BoardShown = flag_8
	Scoreboard.Enabled = flag_8

	if flag_8 then
		update()

		if index and amount_2 < index then
			local value_19 = amount_2 / 2
			local amount_7 = index - math.ceil(value_19)
		else
			local amount_7 = 0
		end

		local value_19 = amount_7 * 30 * ScreenScale.get()
		local amount_7 = amount - amount_2
		local v_30 = math.max(0, amount_7) * 30 * ScreenScale.get()
		Rows.CanvasPosition = Vector2.new(0, (math.clamp(value_19, 0, v_30)))
	end
end
v_2.toggle = toggle

local function start() --[[ Line: 536 ]]
	--[[
	Upvalues:
		[1] = StarterGui
		[2] = Scoreboard
		[3] = ScreenScale
		[4] = Board
		[5] = ForgeStyle
		[6] = Language
		[7] = t
		[8] = collection
		[9] = cell
		[10] = Rows
		[11] = localPlayer
		[12] = UserInputService
		[13] = Keybinds
		[14] = param
		[15] = UIState
		[16] = update
		[17] = index
		[18] = amount_2
		[19] = amount
		[20] = InputMode
		[21] = RunService
		[22] = state
		[23] = amount_3
		[24] = ReplicatedStorage
	--]]
	task.spawn(function() --[[ Line: 537 ]]
		--[[
		Upvalues:
			[1] = StarterGui
		--]]
		for index_11 = 1, 20 do
			local SetCoreGuiEnabled = StarterGui.SetCoreGuiEnabled
			local coreGuiType = Enum.CoreGuiType.PlayerList

			if pcall(SetCoreGuiEnabled, StarterGui, coreGuiType, false) then
				break
			end

			task.wait(0.5)
		end
	end)
	Scoreboard = Instance.new("ScreenGui")
	Scoreboard.Name = "Scoreboard"
	Scoreboard.ResetOnSpawn = false
	Scoreboard.IgnoreGuiInset = true
	Scoreboard.DisplayOrder = 15
	Scoreboard.Enabled = false
	ScreenScale.apply(Scoreboard)
	Board = Instance.new("Frame")
	Board.Name = "Board"
	Board.AnchorPoint = Vector2.new(0.5, 0)
	Board.Position = UDim2.new(0.5, 0, 0, 80)
	Board.Size = UDim2.fromOffset(840, 200)
	Board.BackgroundColor3 = ForgeStyle.PANEL
	Board.BackgroundTransparency = 0.12
	Board.BorderSizePixel = 0
	Board.Parent = Scoreboard
	local label_3 = Instance.new("TextLabel")
	label_3.BackgroundTransparency = 1
	label_3.Position = UDim2.fromOffset(28, 16)
	label_3.Size = UDim2.fromOffset(784, 30)
	label_3.FontFace = ForgeStyle.LABEL
	label_3.TextSize = 18
	label_3.TextColor3 = ForgeStyle.TEXT
	label_3.TextXAlignment = Enum.TextXAlignment.Left
	label_3.Parent = Board

	local function titleWords() --[[ Line: 574 ]]
		--[[
		Upvalues:
			[1] = label_3
			[2] = Language
			[3] = t
		--]]
		label_3.Text = Language.spaced(t("THIS BATTLEFIELD"))
	end

	label_3.Text = Language.spaced(t("THIS BATTLEFIELD"))
	Language.changed(titleWords)
	local frame_4 = Instance.new("Frame")
	frame_4.BackgroundTransparency = 1
	frame_4.Position = UDim2.fromOffset(0, 56)
	frame_4.Size = UDim2.new(1, 0, 0, 26)
	frame_4.Parent = Board

	for index_12, collectionState in collection do
		Language.bind(cell(frame_4, collectionState[2], collectionState[3], 12, ForgeStyle.LABEL, ForgeStyle.DIM), collectionState[1])
	end

	Rows = Instance.new("ScrollingFrame")
	Rows.Name = "Rows"
	Rows.BackgroundTransparency = 1
	Rows.BorderSizePixel = 0
	Rows.Position = UDim2.fromOffset(0, 86)
	Rows.Size = UDim2.new(1, 0, 0, 0)
	Rows.CanvasSize = UDim2.fromOffset(0, 0)
	Rows.ScrollingDirection = Enum.ScrollingDirection.Y
	Rows.ScrollBarThickness = 6
	Rows.ScrollBarImageColor3 = ForgeStyle.DIM
	Rows.ScrollBarImageTransparency = 0.3
	Rows.VerticalScrollBarInset = Enum.ScrollBarInset.None
	Rows.Selectable = false
	Rows.Parent = Board
	Scoreboard.Parent = localPlayer:WaitForChild("PlayerGui")
	UserInputService.InputBegan:Connect(function(input, flag_9) --[[ Line: 603 ]]
		--[[
		Upvalues:
			[1] = Keybinds
			[2] = param
			[3] = UIState
			[4] = Scoreboard
			[5] = update
			[6] = index
			[7] = amount_2
			[8] = ScreenScale
			[9] = amount
			[10] = Rows
		--]]
		if not Keybinds.handled(input, flag_9) then
			local value_20, value_21, amount_8

			if Keybinds.is(input, "Board") then
				value_20 = not param
				param = value_20
				UIState.BoardShown = value_20
				Scoreboard.Enabled = value_20

				if value_20 then
					update()

					if index and amount_2 < index then
						value_21 = amount_2 / 2
						amount_8 = index - math.ceil(value_21)
					else
						amount_8 = 0
					end

					value_21 = amount_8 * 30 * ScreenScale.get()
					amount_8 = amount - amount_2
					local v_31 = math.max(0, amount_8) * 30 * ScreenScale.get()
					Rows.CanvasPosition = Vector2.new(0, (math.clamp(value_21, 0, v_31)))
					return
				end
			elseif param and (input.KeyCode == Enum.KeyCode.DPadRight or input.KeyCode == Enum.KeyCode.DPadLeft) and (not UIState.MenuOpen and (not UIState.Reading and UIState.Spectating == nil)) then
				value_21 = input.KeyCode == Enum.KeyCode.DPadRight and 1 or -1
				value_20 = amount_2 - 1
				amount_8 = value_21 * math.max(1, value_20)
				local value_22 = Rows.CanvasPosition.Y / (30 * ScreenScale.get()) + 0.5
				value_20 = (math.floor(value_22) + amount_8) * 30 * ScreenScale.get()
				amount_8 = amount - amount_2
				value_22 = math.max(0, amount_8) * 30 * ScreenScale.get()
				Rows.CanvasPosition = Vector2.new(0, (math.clamp(value_20, 0, value_22)))
			end
		end
	end)
	UserInputService.InputChanged:Connect(function(delta, flag_10) --[[ Line: 618 ]]
		--[[
		Upvalues:
			[1] = param
			[2] = UIState
			[3] = Rows
			[4] = ScreenScale
			[5] = amount
			[6] = amount_2
		--]]
		if param and (not flag_10 and (delta.UserInputType == Enum.UserInputType.MouseWheel and not UIState.Forging)) then
			local v_32 = Rows.CanvasPosition.Y - delta.Position.Z * 3 * 30 * ScreenScale.get()
			local value_23 = amount - amount_2
			local v_33 = math.max(0, value_23) * 30 * ScreenScale.get()
			Rows.CanvasPosition = Vector2.new(0, (math.clamp(v_32, 0, v_33)))
		end
	end)
	InputMode.changed(function() --[[ Line: 625 ]]
		--[[
		Upvalues:
			[1] = param
			[2] = update
		--]]
		if param then
			update()
		end
	end)
	ScreenScale.changed(function() --[[ Line: 630 ]]
		--[[
		Upvalues:
			[1] = param
			[2] = update
		--]]
		if param then
			update()
		end
	end)
	local amount_9 = 0
	RunService.RenderStepped:Connect(function(deltaTime) --[[ Line: 636 ]]
		--[[
		Upvalues:
			[1] = param
			[2] = amount_9
			[3] = update
		--]]
		if param then
			amount_9 = amount_9 + deltaTime

			if amount_9 > 0.5 then
				amount_9 = 0
				update()
			end
		end
	end)

	if RunService:IsStudio() then
		local StudioScoreboardInput = Instance.new("BindableFunction")
		StudioScoreboardInput.Name = "StudioScoreboardInput"

		local function getValue(self, value_24) --[[ Line: 648 ]]
			--[[
			Upvalues:
				[1] = state
				[2] = amount_3
				[3] = param
				[4] = update
				[5] = Rows
				[6] = ScreenScale
				[7] = amount
				[8] = amount_2
				[9] = UIState
				[10] = Scoreboard
				[11] = index
			--]]
			if self == "State" then
				return state()
			end

			if self == "Extra" then
				local amount_10 = tonumber(value_24) or 0
				local value_25 = math.floor(amount_10)
				amount_3 = math.max(0, value_25)

				if param then
					update()
				end

				return state()
			end

			if self == "Scroll" then
				local value_25 = Rows.CanvasPosition.Y + (tonumber(value_24) or 0) * 30 * ScreenScale.get()
				local amount_10 = amount - amount_2
				local value_26 = math.max(0, amount_10) * 30 * ScreenScale.get()
				Rows.CanvasPosition = Vector2.new(0, (math.clamp(value_25, 0, value_26)))
				return state()
			end

			if self ~= "Page" then
				if self == nil then
					local value_26 = not param
				else
					local value_26 = self == true
				end

				UIState.BoardShown = value_26
				Scoreboard.Enabled = value_26

				if value_26 then
					update()

					if index and amount_2 < index then
						local value_25 = amount_2 / 2
						local amount_10 = index - math.ceil(value_25)
					else
						local amount_10 = 0
					end

					local value_26 = amount_10 * 30 * ScreenScale.get()
					local amount_10 = amount - amount_2
					local value_25 = math.max(0, amount_10) * 30 * ScreenScale.get()
					Rows.CanvasPosition = Vector2.new(0, (math.clamp(value_26, 0, value_25)))
				end

				return value_26
			end

			local value_26 = value_24 == "Up" and -1 or 1
			local value_25 = amount_2 - 1
			local amount_10 = value_26 * math.max(1, value_25)
			local value_27 = Rows.CanvasPosition.Y / (30 * ScreenScale.get()) + 0.5
			value_25 = (math.floor(value_27) + amount_10) * 30 * ScreenScale.get()
			value_27 = amount - amount_2
			amount_10 = math.max(0, value_27) * 30 * ScreenScale.get()
			Rows.CanvasPosition = Vector2.new(0, (math.clamp(value_25, 0, amount_10)))
			return state()
		end
		StudioScoreboardInput.OnInvoke = getValue

		StudioScoreboardInput.Parent = ReplicatedStorage
	end
end
v_2.start = start

return v_2
