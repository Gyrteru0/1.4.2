-- [[ game.StarterPlayer.StarterPlayerScripts.Client.Quests ]]
-- Decompiled with x2125.xyz
local GuiService = game:GetService("GuiService")
local HttpService = game:GetService("HttpService")
local Players = game:GetService("Players")
local ReplicatedStorage = game:GetService("ReplicatedStorage")
local RunService = game:GetService("RunService")
local TextService = game:GetService("TextService")
local TweenService = game:GetService("TweenService")
local Shared = ReplicatedStorage:WaitForChild("Shared")
local Economy = require(Shared.Economy)
local Outfits = require(Shared.Outfits)
local ItemIcon = require(script.Parent.ItemIcon)
local MenuScroll = require(script.Parent.MenuScroll)
local PathPage = require(script.Parent.PathPage)
local QuestTracking = require(script.Parent.QuestTracking)
local ScreenScale = require(script.Parent.ScreenScale)
local Quests = require(Shared.Quests)
local Story = require(Shared.Story)
local Bosses = require(Shared.Bosses)
local Lang = require(Shared.Lang)
local Language = require(script.Parent.Language)
local UIState = require(script.Parent.UIState)
local mark = Lang.mark
local t = Language.t
local vector2 = Vector2.new(64, 60)
local localPlayer = Players.LocalPlayer
local newsTable = {}
local color = Color3.fromRGB(196, 30, 34)

local function label_2(param: userdata, text: string, value: number, param_2: userdata, textColor: userdata, param_3: number, param_4: number, param_5: number?, param_6: number?) --[[ Line: 192 ]]
	local label = Instance.new("TextLabel")
	label.BackgroundTransparency = 1
	label.Position = UDim2.fromOffset(param_3, param_4)
	label.Size = UDim2.fromOffset(param_5 or 320, param_6 or value + 6)
	label.FontFace = param_2
	label.TextSize = value
	label.TextColor3 = textColor
	label.TextXAlignment = Enum.TextXAlignment.Left
	label.TextYAlignment = Enum.TextYAlignment.Top
	label.TextWrapped = param_6 ~= nil
	label.Text = text
	label.Parent = param
	return label
end

local entry = {}

local function textWidth(value_2: string, Family: userdata, value_3: number) --[[ Line: 213 ]]
	--[[
	Upvalues:
		[1] = entry
		[2] = TextService
	--]]
	if value_2 == "" then
		return 0
	end

	local v_1 = value_2 .. "|" .. value_3 .. "|" .. Family.Family .. "|" .. Family.Weight.Name
	local flag = entry[v_1]

	if flag then
		return flag
	end

	local GetTextBoundsParams = Instance.new("GetTextBoundsParams")
	GetTextBoundsParams.Text = value_2
	GetTextBoundsParams.Font = Family
	GetTextBoundsParams.Size = value_3
	GetTextBoundsParams.Width = 100000
	local v_2, X = pcall(TextService.GetTextBoundsAsync, TextService, GetTextBoundsParams)

	if not v_2 then
		return (utf8.len(value_2) or #value_2) * value_3 * 0.8
	end

	v_2 = X.X
	X = math.ceil(v_2)
	entry[v_1] = X
	return X
end

local function drawnWidth(AbsoluteSize: userdata) --[[ Line: 240 ]]
	--[[
	Upvalues:
		[1] = ScreenScale
	--]]
	local value_4 = AbsoluteSize.AbsoluteSize.X / math.max(AbsoluteSize.Size.X.Offset, 1)

	if value_4 <= 0 then
		value_4 = ScreenScale.get()
	end

	return AbsoluteSize.TextBounds.X / math.max(value_4, 0.01)
end

local function stateOf() --[[ Line: 249 ]]
	--[[
	Upvalues:
		[1] = localPlayer
		[2] = HttpService
	--]]
	local Quests_3 = localPlayer:GetAttribute("Quests")

	if type(Quests_3) == "string" then
		local JSONDecode, v_3 = pcall(HttpService.JSONDecode, HttpService, Quests_3)

		if JSONDecode and type(v_3) == "table" then
			return v_3
		else
			return nil
		end
	else
		return nil
	end
end

local function seenOf() --[[ Line: 260 ]]
	--[[
	Upvalues:
		[1] = localPlayer
		[2] = HttpService
	--]]
	local QuestsSeen = localPlayer:GetAttribute("QuestsSeen")

	if type(QuestsSeen) ~= "string" then
		return {}
	end

	local JSONDecode_2, v_4 = pcall(HttpService.JSONDecode, HttpService, QuestsSeen)
	return (not JSONDecode_2 or type(v_4) ~= "table") and {} or v_4
end

local function news() --[[ Line: 272 ]]
	--[[
	Upvalues:
		[1] = localPlayer
		[2] = HttpService
		[3] = seenOf
	--]]
	local v_5 = localPlayer:GetAttribute("Quests")
	local LongTiers

	if type(v_5) == "string" then
		local JSONDecode_3
		JSONDecode_3, LongTiers = pcall(HttpService.JSONDecode, HttpService, v_5)

		if not JSONDecode_3 or type(LongTiers) ~= "table" then
			LongTiers = nil
		end
	else
		LongTiers = nil
	end

	if LongTiers == nil then
		return {}
	end

	local JSONDecode_3 = seenOf()

	for index, entry_2 in LongTiers.LongTiers or {} do
		local value_5 = value_5 + (type(entry_2) ~= "number" and 0 or entry_2)
	end

	local state_table = {
		["TextColor3"] = nil,
		["Enum"] = nil,
		["TextXAlignment"] = nil
	}

	if LongTiers.Day == nil then
		v_5 = false
	else
		v_5 = LongTiers.Day ~= JSONDecode_3.Day
	end

	state_table.Daily = v_5
	v_5 = LongTiers.Event

	if type(v_5) == "table" then
		local v_6 = LongTiers.Event.Key ~= JSONDecode_3.Event
	else
		local flag_2 = false
	end

	state_table.Event = v_5
	state_table.Long = (tonumber(JSONDecode_3.Tiers) or 0) < 0
	return state_table
end
newsTable.news = news

local function hasNews() --[[ Line: 290 ]]
	--[[
	Upvalues:
		[1] = newsTable
	--]]
	for index_2, entry_3 in newsTable.news() do
		if not entry_3 then
			continue
		end

		return true
	end

	return false
end
newsTable.hasNews = hasNews

local function trackedQuest(param_7: string?) --[[ Line: 300 ]]
	--[[
	Upvalues:
		[1] = Bosses
		[2] = Quests
	--]]
	local Quest = Bosses.forEvent(param_7)
	local Quests_4 = Quests.seasonal(param_7)

	if Quest == nil or Quests_4 == nil then
		return nil
	end

	for index_3, Event in Quests_4.Quests do
		if Event.Event ~= Quest.Quest then
			continue
		end

		return Event.Key
	end

	return nil
end

local function grouped(param_8: number) --[[ Line: 315 ]]
	--[[
	Upvalues:
		[1] = Economy
	--]]
	return string.gsub(Economy.format(param_8), "^" .. Economy.SYMBOL .. " ", "")
end

local function timeLeft(param_9: number) --[[ Line: 320 ]]
	local value_6 = math.max(0, param_9)

	if value_6 >= 86400 then
		local v_12 = value_6 / 86400
		local v_8 = math.floor(v_12)
		v_12 = value_6 % 86400 / 3600
		return string.format("%dd %dh", v_8, (math.floor(v_12)))
	end

	if value_6 < 3600 then
		local v_12 = value_6 / 60
		local v_11 = math.floor(v_12)
		return string.format("%dm", (math.max(1, v_11)))
	end

	local v_11 = value_6 / 3600
	local v_12 = math.floor(v_11)
	v_11 = value_6 % 3600 / 60
	return string.format("%dh %02dm", v_12, (math.floor(v_11)))
end

local stateTableState = {
	["seenOf"] = nil,
	["LongTiers"] = nil,
	["number"] = nil,
	["Daily"] = nil,
	["Event"] = nil,
	["Long"] = nil,
	["Day"] = nil,
	["Outfit"] = mark("{name} outfit"),
	["Hair"] = mark("{name} hair"),
	["Accessory"] = mark("{name} accessory"),
	["Face"] = mark("{name} face"),
	["Blood"] = mark("{name} skin"),
	["Sword"] = mark("{name} weapon skin"),
	["Effect"] = mark("{name} weapon effect")
}
local capturedVar_u_13 = mark("{name} hair colour")
local capturedVar_u_14 = mark("Finish {goal} daily quests")

local function lookText(flag_3: string?) --[[ Line: 345 ]]
	--[[
	Upvalues:
		[1] = Outfits
		[2] = Lang
		[3] = t
		[4] = stateTableState
		[5] = capturedVar_u_13
	--]]
	local Kind

	if flag_3 then
		Kind = Outfits.byKey(flag_3)
	else
		Kind = nil
	end

	if Kind == nil then
		return ""
	end

	local v_15 = Lang.upper(t(Kind.Name or ""))
	return "  ·  " .. t(stateTableState[Kind.Kind or ""] or capturedVar_u_13, {
		["fromOffset"] = nil,
		["name"] = v_15
	})
end

local function rewardText(param_10: number, param_11: number, param_12: string?, flag_4: number?) --[[ Line: 358 ]]
	--[[
	Upvalues:
		[1] = Economy
		[2] = t
		[3] = lookText
	--]]
	local v_16 = Economy.format(param_10) .. "  ·  " .. t("{xp} XP", {
		["TextLabel"] = nil,
		["xp"] = string.gsub(Economy.format(param_11), "^" .. Economy.SYMBOL .. " ", "")
	})

	if type(flag_4) == "number" and flag_4 > 0 then
		local v_17

		if flag_4 == 1 then
			v_17 = t("1 free rename spin")
		else
			v_17 = t("{count} free rename spins", {
				["Text"] = nil,
				["count"] = string.gsub(Economy.format(flag_4), "^" .. Economy.SYMBOL .. " ", "")
			})
		end

		v_16 = v_17 .. "  ·  " .. v_16
	end

	return v_16 .. lookText(param_12)
end

local function setIcon(IconKey, flag_5: string?) --[[ Line: 371 ]]
	--[[
	Upvalues:
		[1] = Outfits
		[2] = ItemIcon
		[3] = vector2
	--]]
	local flag_6

	if flag_5 then
		flag_6 = Outfits.byKey(flag_5)
	else
		flag_6 = nil
	end

	if not flag_6 then
		flag_5 = nil
	end

	if IconKey.IconKey ~= flag_5 then
		IconKey.IconKey = flag_5
		IconKey.Holder:ClearAllChildren()

		if flag_6 then
			local Button = ItemIcon.tile(flag_6, vector2, {
				["UDim2"] = "Short"
			})
			Button.Name.Visible = false
			Button.Icon.Frame.Size = UDim2.fromOffset(vector2.X, vector2.Y)
			Button.Button.Active = false
			Button.Button:SetAttribute("Quiet", true)
			Button.Button.Parent = IconKey.Holder
		end
	end

	IconKey.Holder.Visible = flag_5 ~= nil
end

local function linesOf(TextBounds: userdata, TextBounds_2: userdata) --[[ Line: 392 ]]
	local v_18 = TextBounds.TextBounds.Y / math.max(TextBounds_2.TextBounds.Y, 1) + 0.5
	local v_19 = math.floor(v_18)
	return math.max(1, v_19)
end

local function shapeRow(Button_2, param_13: number, TextBounds_3: userdata, AbsoluteSize_2: userdata) --[[ Line: 399 ]]
	--[[
	Upvalues:
		[1] = vector2
		[2] = ScreenScale
	--]]
	local Visible = Button_2.Holder.Visible
	local value_7 = not Visible and 0 or vector2.X + 10
	Button_2.Button.Position = UDim2.fromOffset(0, param_13)
	local value_8 = 230 - value_7
	Button_2.What.Position = UDim2.fromOffset(value_7, 2)
	Button_2.What.Size = UDim2.fromOffset(value_8, 120)
	local value_9 = Button_2.What.TextBounds.Y / math.max(TextBounds_3.TextBounds.Y, 1) + 0.5
	local v_20 = math.floor(value_9)
	value_9 = math.max(1, v_20)
	Button_2.What.Size = UDim2.fromOffset(value_8, value_9 * 20)
	value_8 = value_9 * 20 + 4
	local value_10 = AbsoluteSize_2.AbsoluteSize.X / math.max(AbsoluteSize_2.Size.X.Offset, 1)

	if value_10 <= 0 then
		value_10 = ScreenScale.get()
	end

	local value_11 = Button_2.Count.TextBounds.X / math.max(value_10, 0.01)
	value_10 = math.ceil(value_11)
	value_11 = math.max(70, value_10)
	Button_2.Count.Size = UDim2.fromOffset(value_11, Button_2.Count.Size.Y.Offset)
	value_10 = 320 - value_11 - 6 - value_7
	Button_2.Reward.Position = UDim2.fromOffset(value_7, value_8)
	Button_2.Reward.Size = UDim2.fromOffset(value_10, 136)
	local value_12 = Button_2.Reward.TextBounds.Y / math.max(AbsoluteSize_2.TextBounds.Y, 1) + 0.5
	local v_21 = math.floor(value_12)
	value_12 = math.max(1, v_21)
	Button_2.Reward.Size = UDim2.fromOffset(value_10, value_12 * 17)
	Button_2.Count.Position = UDim2.fromOffset(320 - value_11, value_8)
	value_11 = value_8 + value_12 * 17 + 8
	local v_22 = not Visible and 0 or vector2.Y + 12
	local value_13 = math.max(value_11, v_22)
	Button_2.Button.Size = UDim2.fromOffset(320, value_13)
	Button_2.Track.Position = UDim2.fromOffset(0, value_13 - 4)
	Button_2.Fill.Position = UDim2.fromOffset(0, value_13 - 4)
	return value_13 + 4
end

local function makeRow(Regular, param_14: userdata) --[[ Line: 435 ]]
	--[[
	Upvalues:
		[1] = label_2
		[2] = vector2
	--]]
	local button = Instance.new("TextButton")
	button.BackgroundTransparency = 1
	button.AutoButtonColor = false
	button.Text = ""
	button.Size = UDim2.fromOffset(320, 48)
	local v_23 = label_2(button, "", 15, Regular.Regular, Regular.Ink, 0, 2, 230, 20)
	local v_24 = label_2(button, "", 13, Regular.Bold, Regular.Ink, 230, 4, 90)
	v_24.TextXAlignment = Enum.TextXAlignment.Right
	local v_25 = label_2(button, "", 13, Regular.Regular, Regular.Soft, 0, 24, 244, 17)
	local v_26 = label_2(button, "", 13, Regular.Regular, Regular.Soft, 250, 24, 70)
	v_26.TextXAlignment = Enum.TextXAlignment.Right
	local gui = Regular.Line(button, 320, UDim2.fromOffset(0, 44))
	gui.BackgroundColor3 = Regular.Soft
	gui.BackgroundTransparency = 0.7
	local v_27 = Regular.Line(button, 0, UDim2.fromOffset(0, 44))
	button.Parent = param_14
	local Reward = Instance.new("Frame")
	Reward.Name = "Reward"
	Reward.BackgroundTransparency = 1
	Reward.Position = UDim2.fromOffset(0, 4)
	Reward.Size = UDim2.fromOffset(vector2.X, vector2.Y)
	Reward.Visible = false
	Reward.Parent = button
	return {
		["utf8"] = nil,
		["len"] = nil,
		["X"] = nil,
		["Name"] = nil,
		["math"] = nil,
		["ceil"] = nil,
		["textWidth"] = nil,
		["AbsoluteSize"] = nil,
		["Button"] = button,
		["What"] = v_23,
		["State"] = v_24,
		["Reward"] = v_25,
		["Count"] = v_26,
		["Track"] = gui,
		["Fill"] = v_27,
		["Holder"] = Reward
	}
end

local function build(self: userdata, param_15: number, Regular_2) --[[ Line: 463 ]]
	--[[
	Upvalues:
		[1] = label_2
		[2] = Language
		[3] = t
		[4] = textWidth
		[5] = MenuScroll
		[6] = newsTable
		[7] = ReplicatedStorage
		[8] = ScreenScale
		[9] = mark
		[10] = color
		[11] = Lang
		[12] = makeRow
		[13] = Quests
		[14] = PathPage
		[15] = Story
		[16] = localPlayer
		[17] = Economy
		[18] = QuestTracking
		[19] = shapeRow
		[20] = HttpService
		[21] = capturedVar_u_14
		[22] = rewardText
		[23] = setIcon
		[24] = timeLeft
		[25] = trackedQuest
		[26] = UIState
		[27] = vector2
		[28] = TweenService
		[29] = GuiService
		[30] = RunService
	--]]
	local Quests_2 = Instance.new("Frame")
	Quests_2.Name = "Quests"
	Quests_2.BackgroundTransparency = 1
	Quests_2.Position = UDim2.fromOffset(param_15, 64)
	Quests_2.Size = UDim2.fromOffset(340, 600)
	Quests_2.Visible = false
	local Heading = label_2(Quests_2, Language.spaced(t("QUESTS")), 40, Regular_2.Light, Regular_2.Ink, -2, 0)
	Heading.Name = "Heading"
	Regular_2.Line(Quests_2, 140, UDim2.fromOffset(0, 54))
	local Ryo = label_2(Quests_2, "", 17, Regular_2.Bold, Regular_2.Ink, 0, 18, 320)
	Ryo.Name = "Ryo"
	Ryo.TextXAlignment = Enum.TextXAlignment.Right
	local stateTableData = {
		["GetTextBoundsParams"] = "",
		[""] = ""
	}
	local amount = 0

	local function fitHeading() --[[ Line: 483 ]]
		--[[
		Upvalues:
			[1] = Heading
			[2] = Ryo
			[3] = stateTableData
			[4] = amount
			[5] = textWidth
			[6] = Regular_2
		--]]
		local text_2 = Heading.Text
		local text_3 = Ryo.Text

		if text_2 ~= stateTableData.Words or text_3 ~= stateTableData.Ryo then
			local stateTableTable = stateTableData
			stateTableData.Words = text_2
			stateTableTable.Ryo = text_3
			amount = amount + 1
			local amount_2 = amount
			task.spawn(function() --[[ Line: 491 ]]
				--[[
				Upvalues:
					[1] = textWidth
					[2] = text_3
					[3] = Regular_2
					[4] = text_2
					[5] = amount_2
					[6] = amount
					[7] = Heading
				--]]
				local Heading_2 = 314 - textWidth(text_3, Regular_2.Bold, 17)
				local amount_3 = 40

				while amount_3 > 24 and Heading_2 < textWidth(text_2, Regular_2.Light, amount_3) do
					amount_3 = amount_3 - 1
				end

				if amount_2 == amount then
					Heading.TextSize = amount_3
					Heading_2 = Heading
					local v_28 = (40 - amount_3) * 0.75 + 0.5
					Heading_2.Position = UDim2.fromOffset(-2, (math.floor(v_28)))
				end
			end)
		end
	end

	Language.changed(function() --[[ Line: 503 ]]
		--[[
		Upvalues:
			[1] = Heading
			[2] = Language
			[3] = t
			[4] = Ryo
			[5] = stateTableData
			[6] = amount
			[7] = textWidth
			[8] = Regular_2
		--]]
		Heading.Text = Language.spaced(t("QUESTS"))
		local text_4 = Heading.Text
		local text_5 = Ryo.Text

		if text_4 ~= stateTableData.Words or text_5 ~= stateTableData.Ryo then
			local state_table_2 = stateTableData
			stateTableData.Words = text_4
			state_table_2.Ryo = text_5
			amount = amount + 1
			local amount_4 = amount
			task.spawn(function() --[[ Line: 491 ]]
				--[[
				Upvalues:
					[1] = textWidth
					[2] = text_5
					[3] = Regular_2
					[4] = text_4
					[5] = amount_4
					[6] = amount
					[7] = Heading
				--]]
				local Heading_3 = 314 - textWidth(text_5, Regular_2.Bold, 17)
				local amount_5 = 40

				while amount_5 > 24 and Heading_3 < textWidth(text_4, Regular_2.Light, amount_5) do
					amount_5 = amount_5 - 1
				end

				if amount_4 == amount then
					Heading.TextSize = amount_5
					Heading_3 = Heading
					local v_29 = (40 - amount_5) * 0.75 + 0.5
					Heading_3.Position = UDim2.fromOffset(-2, (math.floor(v_29)))
				end
			end)
		end
	end)
	local Status = label_2(Quests_2, "", 14, Regular_2.Regular, Regular_2.Soft, 0, 490, 320, 36)
	Status.Name = "Status"
	local MeasureWhat = label_2(Quests_2, "Ag", 15, Regular_2.Regular, Regular_2.Ink, 0, 0, 200)
	MeasureWhat.Name = "MeasureWhat"
	MeasureWhat.TextTransparency = 1
	local MeasureReward = label_2(Quests_2, "Ag", 13, Regular_2.Regular, Regular_2.Soft, 0, 0, 200)
	MeasureReward.Name = "MeasureReward"
	MeasureReward.TextTransparency = 1
	local param_16 = "Path"
	local collection = {}
	local collectionTable = {}

	local function scroller(param_17: string) --[[ Line: 525 ]]
		--[[
		Upvalues:
			[1] = Quests_2
			[2] = MenuScroll
		--]]
		local frame = Instance.new("ScrollingFrame")
		frame.Name = param_17
		frame.BackgroundTransparency = 1
		frame.BorderSizePixel = 0
		frame.Position = UDim2.fromOffset(0, 104)
		frame.Size = UDim2.fromOffset(334, 382)
		frame.CanvasSize = UDim2.new()
		frame.Visible = false
		frame.Parent = Quests_2
		MenuScroll.attach(frame)
		return frame
	end

	local capturedVar_u_30 = scroller("Path")
	local gui_2 = scroller("Daily")
	local capturedVar_u_31 = scroller("Event")
	local capturedVar_u_32 = scroller("Long")
	local capturedVar_u_33 = scroller("Story")
	local entryTable = {}

	local function refreshDots() --[[ Line: 544 ]]
		--[[
		Upvalues:
			[1] = newsTable
			[2] = collection
			[3] = entryTable
		--]]
		local entryState = newsTable.news()

		for index_4, collection_2 in collection do
			collection_2.Dot.Visible = entryState[index_4] == true

			if entryState[index_4] then
				continue
			end

			entryTable[index_4] = nil
		end
	end

	local function markSeen(flag_7: string) --[[ Line: 553 ]]
		--[[
		Upvalues:
			[1] = Quests_2
			[2] = entryTable
			[3] = newsTable
			[4] = ReplicatedStorage
		--]]
		if Quests_2.Visible and (not entryTable[flag_7] and newsTable.news()[flag_7]) then
			entryTable[flag_7] = true
			task.spawn(function() --[[ Line: 558 ]]
				--[[
				Upvalues:
					[1] = ReplicatedStorage
					[2] = flag_7
					[3] = entryTable
				--]]
				local Quests_5 = ReplicatedStorage:WaitForChild("Remotes"):WaitForChild("Quests")
				local InvokeServer = Quests_5.InvokeServer

				if not pcall(InvokeServer, Quests_5, "Seen", flag_7) then
					entryTable[flag_7] = nil
				end
			end)
		end
	end

	local function showTab(flag_8: string) --[[ Line: 566 ]]
		--[[
		Upvalues:
			[1] = param_16
			[2] = capturedVar_u_30
			[3] = gui_2
			[4] = capturedVar_u_32
			[5] = capturedVar_u_31
			[6] = capturedVar_u_33
			[7] = MenuScroll
			[8] = collection
			[9] = Regular_2
			[10] = Status
			[11] = markSeen
		--]]
		param_16 = flag_8
		capturedVar_u_30.Visible = flag_8 == "Path"
		gui_2.Visible = flag_8 == "Daily"
		capturedVar_u_32.Visible = flag_8 == "Long"
		capturedVar_u_31.Visible = flag_8 == "Event"
		capturedVar_u_33.Visible = flag_8 == "Story"

		for index_5, Visible_2 in {
			capturedVar_u_30,
			gui_2,
			capturedVar_u_32,
			capturedVar_u_31,
			capturedVar_u_33
		} do
			if not Visible_2.Visible then
				continue
			end

			MenuScroll.top(Visible_2)
		end

		for index_6, collection_3 in collection do
			local Caption = collection_3.Caption
			local v_34

			if index_6 == flag_8 then
				v_34 = Regular_2.Ink
			else
				v_34 = Regular_2.Soft
			end

			Caption.TextColor3 = v_34
			collection_3.Rule.Visible = index_6 == flag_8
		end

		Status.Text = ""
		markSeen(flag_8)
	end

	local function hug(Measured) --[[ Line: 591 ]]
		--[[
		Upvalues:
			[1] = ScreenScale
		--]]
		local Caption_2 = Measured.Caption
		local value_14 = Caption_2.AbsoluteSize.X / math.max(Caption_2.Size.X.Offset, 1)

		if value_14 <= 0 then
			value_14 = ScreenScale.get()
		end

		local v_35 = Caption_2.TextBounds.X / math.max(value_14, 0.01)
		local value_15 = v_35 < 1 and (Measured.Measured or 0) or v_35

		if value_15 >= 1 then
			v_35 = value_15 + 0.5
			local value_16 = math.floor(v_35)

			if Measured.Measured ~= nil then
				Measured.Rule.Size = UDim2.fromOffset(value_16, 1)
			end

			Measured.Dot.Position = UDim2.fromOffset(value_16 + 3, Measured.Dot.Position.Y.Offset)
		end
	end

	for index_7, entryData in {
		{
			"Path",
			mark("PATH"),
			0,
			56,
			40
		},
		{
			"Daily",
			mark("DAILY"),
			64,
			64,
			46
		},
		{
			"Long",
			mark("PERMANENT"),
			136,
			112,
			96
		},
		{
			"Event",
			mark("EVENT"),
			256,
			64,
			50
		},
		{
			"Story",
			mark("STORY"),
			328,
			64,
			50
		}
	} do
		local button_2 = Instance.new("TextButton")
		button_2.Name = "Tab" .. entryData[1]
		button_2.BackgroundTransparency = 1
		button_2.AutoButtonColor = false
		button_2.Text = ""
		button_2.Position = UDim2.fromOffset(entryData[3], 70)
		button_2.Size = UDim2.fromOffset(entryData[4], 26)
		local v_36 = label_2(button_2, "", 15, Regular_2.Bold, Regular_2.Ink, 0, 4, entryData[4])
		Language.bind(v_36, entryData[2])
		local v_37 = Regular_2.Line(button_2, entryData[5], UDim2.fromOffset(0, 24))
		local NewDot = Instance.new("Frame")
		NewDot.Name = "NewDot"
		NewDot.Position = UDim2.fromOffset(entryData[5] + 4, 6)
		NewDot.Size = UDim2.fromOffset(7, 7)
		NewDot.BackgroundColor3 = color
		NewDot.BorderSizePixel = 0
		NewDot.Visible = false
		local uiStyle = Instance.new("UICorner")
		uiStyle.CornerRadius = UDim.new(1, 0)
		uiStyle.Parent = NewDot
		NewDot.Parent = button_2
		button_2.Activated:Connect(function() --[[ Line: 631 ]]
			--[[
			Upvalues:
				[1] = showTab
				[2] = entryData
			--]]
			showTab(entryData[1])
		end)
		button_2.Parent = Quests_2
		local config = {
			["forEvent"] = nil,
			["seasonal"] = nil,
			["Quest"] = nil,
			["trackedQuest"] = nil,
			["gsub"] = nil,
			["format"] = nil,
			["Button"] = button_2,
			["Caption"] = v_36,
			["Rule"] = v_37,
			["Dot"] = NewDot,
			["Word"] = entryData[2],
			["English"] = { entryData[3], entryData[4], entryData[5] }
		}
		v_36:GetPropertyChangedSignal("TextBounds"):Connect(function() --[[ Line: 636 ]]
			--[[
			Upvalues:
				[1] = hug
				[2] = config
			--]]
			hug(config)
		end)
		v_36:GetPropertyChangedSignal("AbsoluteSize"):Connect(function() --[[ Line: 639 ]]
			--[[
			Upvalues:
				[1] = hug
				[2] = config
			--]]
			hug(config)
		end)
		collection[entryData[1]] = config
		table.insert(collectionTable, entryData[1])
	end

	local function hugSoon() --[[ Line: 649 ]]
		--[[
		Upvalues:
			[1] = collectionTable
			[2] = hug
			[3] = collection
		--]]
		task.spawn(function() --[[ Line: 650 ]]
			--[[
			Upvalues:
				[1] = collectionTable
				[2] = hug
				[3] = collection
			--]]
			for index_8 = 1, 2 do
				task.wait()

				for index_9, collection_4 in collectionTable do
					hug(collection[collection_4])
				end
			end
		end)
	end

	Quests_2:GetPropertyChangedSignal("Visible"):Connect(function() --[[ Line: 659 ]]
		--[[
		Upvalues:
			[1] = Quests_2
			[2] = collectionTable
			[3] = hug
			[4] = collection
		--]]
		if Quests_2.Visible then
			task.spawn(function() --[[ Line: 650 ]]
				--[[
				Upvalues:
					[1] = collectionTable
					[2] = hug
					[3] = collection
				--]]
				for index_10 = 1, 2 do
					task.wait()

					for index_11, collection_5 in collectionTable do
						hug(collection[collection_5])
					end
				end
			end)
		end
	end)

	local function placeTab(Caption_3, param_18: number, param_19: number, value_17: number, param_20: number, param_21: number, param_22: number?) --[[ Line: 668 ]]
		--[[
		Upvalues:
			[1] = hug
		--]]
		Caption_3.Button.Position = UDim2.fromOffset(param_18, 70)
		Caption_3.Button.Size = UDim2.fromOffset(param_19, 26)
		Caption_3.Caption.TextSize = value_17
		Caption_3.Caption.Size = UDim2.fromOffset(param_19, value_17 + 6)
		local Caption_4 = Caption_3.Caption
		local value_18 = (15 - value_17) * 0.75 + 0.5
		Caption_4.Position = UDim2.fromOffset(0, math.floor(value_18) + 4)
		Caption_3.Rule.Size = UDim2.fromOffset(param_20, 1)
		local Dot = Caption_3.Dot
		local v_38 = (15 - value_17 / 2) * 0.75 + 4 - 3.5 + 0.5
		Dot.Position = UDim2.fromOffset(param_21, (math.floor(v_38)))
		Caption_3.Measured = param_22
		hug(Caption_3)
	end

	local amount_6 = 0

	local function layTabs() --[[ Line: 687 ]]
		--[[
		Upvalues:
			[1] = amount_6
			[2] = Language
			[3] = Lang
			[4] = collectionTable
			[5] = collection
			[6] = placeTab
			[7] = hug
			[8] = t
			[9] = textWidth
			[10] = Regular_2
		--]]
		amount_6 = amount_6 + 1
		local amount_7 = amount_6

		if Language.current() == Lang.ENGLISH and #collectionTable <= 4 then
			for index_12, collection_6 in collectionTable do
				local English = collection[collection_6]
				local EnglishTable = English.English
				placeTab(English, EnglishTable[1], EnglishTable[2], 15, EnglishTable[3], EnglishTable[3] + 4, nil)
			end

			task.spawn(function() --[[ Line: 650 ]]
				--[[
				Upvalues:
					[1] = collectionTable
					[2] = hug
					[3] = collection
				--]]
				for index_13 = 1, 2 do
					task.wait()

					for index_14, collection_7 in collectionTable do
						hug(collection[collection_7])
					end
				end
			end)
		else
			task.spawn(function() --[[ Line: 699 ]]
				--[[
				Upvalues:
					[1] = collectionTable
					[2] = t
					[3] = collection
					[4] = textWidth
					[5] = Regular_2
					[6] = amount_7
					[7] = amount_6
					[8] = placeTab
					[9] = hug
				--]]
				local collectionState = {}

				for index_15, collection_8 in collectionTable do
					collectionState[index_15] = t(collection[collection_8].Word)
				end

				local value_19 = #collectionState - 1

				for index_16 = 15, 10, -1 do
					local entry_4 = {}

					for index_17, collection_9 in collectionState do
						entry_4[index_17] = textWidth(collection_9, Regular_2.Bold, index_16)
						local value_20 = value_20 + entry_4[index_17]
					end

					local value_21 = 320 - 0 - 3 - 7

					if value_19 * 14 > value_21 and index_16 ~= 10 then
						continue
					end

					if amount_7 == amount_6 then
						local v_39 = value_21 / value_19
						local v_40 = math.floor(v_39)
						local value_22 = math.min(24, v_40)
						local amount_8 = 0

						for index_18, collection_10 in collectionTable do
							placeTab(collection[collection_10], amount_8, entry_4[index_18] + 3 + 7, index_16, entry_4[index_18], entry_4[index_18] + 3, entry_4[index_18])
							amount_8 = amount_8 + (entry_4[index_18] + value_22)
						end

						task.spawn(function() --[[ Line: 650 ]]
							--[[
							Upvalues:
								[1] = collectionTable
								[2] = hug
								[3] = collection
							--]]
							for index_19 = 1, 2 do
								task.wait()

								for index_20, collection_11 in collectionTable do
									hug(collection[collection_11])
								end
							end
						end)
					end
				end
			end)
		end
	end

	Language.changed(layTabs)
	layTabs()
	local Hint_2 = label_2(gui_2, "", 14, Regular_2.Regular, Regular_2.Soft, 0, 0, 320)
	Hint_2.Name = "Hint"
	local Button_3 = makeRow(Regular_2, gui_2)
	Button_3.Button.Name = "Bonus"
	Button_3.Button.Visible = false
	Button_3.Button.Active = false
	Button_3.Button:SetAttribute("Quiet", true)
	local collectionData = {}

	for index_21 = 1, Quests.OFFERED do
		collectionData[index_21] = makeRow(Regular_2, gui_2)
		collectionData[index_21].Button.Name = "Daily" .. index_21
	end

	local capturedVar_u_41 = table.clone(collectionData)
	table.insert(capturedVar_u_41, 1, Button_3)
	local Hint = label_2(capturedVar_u_31, "", 14, Regular_2.Regular, Regular_2.Soft, 0, 0, 320)
	Hint.Name = "Hint"

	for index_22, Quests_6 in Quests.SEASONAL do
		local v_42 = #Quests_6.Quests
		local v_43 = math.max(v_43, v_42)
	end

	local collection_12 = {}

	for index_23 = 1, 0 do
		collection_12[index_23] = makeRow(Regular_2, capturedVar_u_31)
		collection_12[index_23].Button.Name = "Event" .. index_23
		collection_12[index_23].Button.Active = false
	end

	local function callback() --[[ Line: 761 ]] end

	local refresh = PathPage.build(capturedVar_u_30, Regular_2, 320, function() --[[ Line: 762 ]]
		--[[
		Upvalues:
			[1] = callback
		--]]
		callback()
	end)
	local entry_5 = {}
	local collection_13 = {}

	for index_24, Steps in Story.LINES do
		local v_44 = label_2(capturedVar_u_33, "", 14, Regular_2.Bold, Regular_2.Ink, 0, 0, 320)
		v_44.Name = "Hint" .. Steps.Key
		entry_5[index_24] = v_44
		collection_13[index_24] = {}

		for index_25 in Steps.Steps do
			local Button_4 = makeRow(Regular_2, capturedVar_u_33)
			Button_4.Button.Name = Steps.Key .. index_25
			Button_4.Key = Steps.Key
			Button_4.Button.AutoButtonColor = false
			Button_4.Button.Active = false
			collection_13[index_24][index_25] = Button_4
		end
	end

	local collection_14 = {}

	for index_26, Key in Quests.LONG do
		collection_14[index_26] = makeRow(Regular_2, capturedVar_u_32)
		collection_14[index_26].Button.Name = Key.Key
		collection_14[index_26].Key = Key.Key
		collection_14[index_26].Button.AutoButtonColor = false
		collection_14[index_26].Button.Active = false
	end

	local flag_9 = false

	local function ask(param_23: string, param_24: string, capCallback: ((...any) -> ...any)?) --[[ Line: 794 ]]
		--[[
		Upvalues:
			[1] = flag_9
			[2] = ReplicatedStorage
			[3] = Status
			[4] = t
		--]]
		if not flag_9 then
			flag_9 = true
			task.spawn(function() --[[ Line: 799 ]]
				--[[
				Upvalues:
					[1] = ReplicatedStorage
					[2] = param_23
					[3] = param_24
					[4] = flag_9
					[5] = Status
					[6] = t
					[7] = capCallback
				--]]
				local Quests_7 = ReplicatedStorage:WaitForChild("Remotes"):WaitForChild("Quests")
				local v_45, v_46 = pcall(Quests_7.InvokeServer, Quests_7, param_23, param_24)
				flag_9 = false

				if v_45 and type(v_46) == "table" then
					v_45 = v_46.Error

					if type(v_45) == "string" then
						Status.Text = t(v_46.Error)
					else
						Status.Text = ""

						if capCallback then
							capCallback()
						end
					end
				else
					Status.Text = t("No answer from the server. Try again.")
					return
				end
			end)
		end
	end

	local function refresh_2() --[[ Line: 816 ]]
		--[[
		Upvalues:
			[1] = localPlayer
			[2] = Ryo
			[3] = Economy
			[4] = Heading
			[5] = stateTableData
			[6] = amount
			[7] = textWidth
			[8] = Regular_2
			[9] = refresh
			[10] = Story
			[11] = QuestTracking
			[12] = entry_5
			[13] = t
			[14] = collection_13
			[15] = color
			[16] = shapeRow
			[17] = MeasureWhat
			[18] = MeasureReward
			[19] = capturedVar_u_33
			[20] = HttpService
			[21] = Hint_2
			[22] = Language
			[23] = collectionData
			[24] = Quests
			[25] = Button_3
			[26] = capturedVar_u_14
			[27] = collection_14
			[28] = rewardText
			[29] = setIcon
			[30] = Hint
			[31] = timeLeft
			[32] = collection_12
			[33] = trackedQuest
			[34] = UIState
			[35] = gui_2
			[36] = capturedVar_u_41
			[37] = capturedVar_u_32
			[38] = capturedVar_u_31
		--]]
		local Ryo_2 = localPlayer:GetAttribute("Ryo")
		Ryo.Text = Economy.format(type(Ryo_2) ~= "number" and 0 or Ryo_2)
		local text_6 = Heading.Text
		local text_7 = Ryo.Text

		if text_6 ~= stateTableData.Words or text_7 ~= stateTableData.Ryo then
			local state_table_3 = stateTableData
			stateTableData.Words = text_6
			state_table_3.Ryo = text_7
			amount = amount + 1
			local amount_9 = amount
			task.spawn(function() --[[ Line: 491 ]]
				--[[
				Upvalues:
					[1] = textWidth
					[2] = text_7
					[3] = Regular_2
					[4] = text_6
					[5] = amount_9
					[6] = amount
					[7] = Heading
				--]]
				local Heading_4 = 314 - textWidth(text_7, Regular_2.Bold, 17)
				local amount_10 = 40

				while amount_10 > 24 and Heading_4 < textWidth(text_6, Regular_2.Light, amount_10) do
					amount_10 = amount_10 - 1
				end

				if amount_9 == amount then
					Heading.TextSize = amount_10
					Heading_4 = Heading
					local v_47 = (40 - amount_10) * 0.75 + 0.5
					Heading_4.Position = UDim2.fromOffset(-2, (math.floor(v_47)))
				end
			end)
		end

		refresh.refresh()

		for index_27, Level in Story.LINES do
			local flag_10 = not Story.unlocked(Level, localPlayer:GetAttribute("Level"))
			local v_48 = flag_10 and 0 or (QuestTracking.storyStep(Level.Key) or 1)
			local flag_11 = not flag_10

			if flag_11 then
				flag_11 = #Level.Steps < v_48
			end

			local label_3 = entry_5[index_27]
			label_3.Position = UDim2.fromOffset(0, value_24)
			local state_table_4 = {
				["Weight"] = nil,
				["Name"] = nil,
				["name"] = t(Level.Name)
			}
			local v_49

			if flag_10 then
				v_49 = t("LV {level}", {
					["GetTextBoundsAsync"] = nil,
					["level"] = Level.Level
				})
			elseif flag_11 then
				v_49 = t("DONE")
			else
				v_49 = t("{count} / {goal}", {
					["X"] = nil,
					["math"] = nil,
					["count"] = v_48,
					["goal"] = #Level.Steps
				})
			end

			state_table_4.progress = v_49
			label_3.Text = t("{name}  ·  {progress}", state_table_4)
			local v_50

			if flag_10 then
				v_50 = Regular_2.Soft
			else
				v_50 = Regular_2.Ink
			end

			label_3.TextColor3 = v_50
			local value_23 = value_24 + 26
			local Key_2 = QuestTracking.story()
			local flag_12 = not (flag_11 or flag_10)

			if flag_12 then
				if Key_2 == nil then
					flag_12 = false
				else
					flag_12 = Key_2.Key == Level.Key
				end
			end

			local flag_13

			if flag_12 then
				flag_13 = QuestTracking.storyHidden()
			else
				flag_13 = flag_12
			end

			for index_28, Ryo_3 in Level.Steps do
				local Button_5 = collection_13[index_27][index_28]
				local flag_14 = not flag_10

				if flag_14 then
					flag_14 = index_28 < v_48
				end

				local flag_15 = not flag_10

				if flag_15 then
					flag_15 = index_28 == v_48
				end

				Button_5.Button.Visible = true
				Button_5.Button.Active = flag_15
				Button_5.What.Text = t(Ryo_3.Text)
				local What = Button_5.What
				local v_51

				if flag_15 then
					v_51 = Regular_2.Ink
				else
					v_51 = Regular_2.Soft
				end

				What.TextColor3 = v_51
				Button_5.What.TextTransparency = (flag_14 or flag_15) and 0 or 0.3
				Button_5.Reward.Text = Economy.format(Ryo_3.Ryo)
				Button_5.Count.Text = ""
				local State = Button_5.State
				local v_52

				if flag_14 then
					v_52 = t("DONE")
				elseif flag_15 and flag_13 then
					v_52 = t("SHOW")
				else
					v_52 = not (flag_15 and flag_12) and "" or t("TRACKED")
				end

				State.Text = v_52
				local State_2 = Button_5.State
				local v_53

				if flag_15 and flag_13 then
					v_53 = color
				else
					v_53 = Regular_2.Ink
				end

				State_2.TextColor3 = v_53
				Button_5.Fill.Size = UDim2.fromOffset(flag_14 and 320 or 0, 1)
				Button_5.Fill.BackgroundColor3 = Regular_2.Soft
				value_23 = value_23 + shapeRow(Button_5, value_23, MeasureWhat, MeasureReward)
			end

			local value_24 = value_23 + 12
		end

		capturedVar_u_33.CanvasSize = UDim2.fromOffset(0, 0)
		local Quests_8 = localPlayer:GetAttribute("Quests")
		local BonusPaid

		if type(Quests_8) == "string" then
			local JSONDecode_4
			JSONDecode_4, BonusPaid = pcall(HttpService.JSONDecode, HttpService, Quests_8)

			if not JSONDecode_4 or type(BonusPaid) ~= "table" then
				BonusPaid = nil
			end
		else
			BonusPaid = nil
		end

		if BonusPaid == nil then
			Hint_2.Text = t("Your quests haven\'t loaded yet.")
			return
		end

		local v_54 = Language.current()
		local Active = BonusPaid.Active or {}
		local Done = BonusPaid.Done or {}
		local Progress = BonusPaid.Progress or {}
		local v_55 = ((BonusPaid.Day or 0) + 1) * 86400 - workspace:GetServerTimeNow()
		local value_25 = math.max(0, v_55)
		local Hint_3 = Hint_2
		local v_56 = {
			["upper"] = nil
		}
		local v_57 = value_25 / 3600
		local v_58 = math.floor(v_57)
		local v_59 = value_25 % 3600 / 60
		v_56.time = string.format("%dh %02dm", v_58, (math.floor(v_59)))
		Hint_3.Text = t("Refreshes: {time}", v_56)

		for index_29, collection_15 in collectionData do
			local Offered = BonusPaid.Offered

			if Offered then
				Offered = BonusPaid.Offered[index_29]
			end

			local Goal = Quests.daily(Offered)
			collection_15.Button.Visible = Goal ~= nil
			collection_15.Key = Offered

			if not Goal then
				continue
			end

			local v_60 = Progress[Offered] or 0
			local value_26 = math.min(v_60, Goal.Goal)
			local value_27 = Done[Offered] == true
			local flag_16 = table.find(Active, Offered) ~= nil
			local flag_17 = flag_16 and not value_27

			if flag_17 then
				flag_17 = QuestTracking.isTracked(QuestTracking.dailyId(Offered))
			end

			local flag_18

			if flag_17 then
				flag_18 = QuestTracking.hidden()
			else
				flag_18 = flag_17
			end

			collection_15.What.Text = Quests.describe(Goal.Text, Goal.Goal, v_54)
			local What_2 = collection_15.What
			local v_61

			if value_27 then
				v_61 = Regular_2.Soft
			else
				v_61 = Regular_2.Ink
			end

			What_2.TextColor3 = v_61
			local Reward_2 = collection_15.Reward
			Reward_2.Text = (Economy.format(Goal.Ryo) .. "  ·  " .. t("{xp} XP", {
				["Active"] = nil,
				["xp"] = string.gsub(Economy.format(Goal.XP), "^" .. Economy.SYMBOL .. " ", "")
			})) .. ""
			collection_15.Count.Text = value_27 and "" or t("{count} / {goal}", {
				["X"] = nil,
				["math"] = nil,
				["count"] = value_26,
				["goal"] = Goal.Goal
			})
			local State_3 = collection_15.State
			local v_62

			if value_27 then
				v_62 = t("DONE")
			elseif flag_18 then
				v_62 = t("SHOW")
			elseif flag_17 then
				v_62 = t("TRACKED")
			elseif flag_16 then
				v_62 = t("ACTIVE")
			else
				v_62 = t("PICK")
			end

			State_3.Text = v_62
			local State_4 = collection_15.State
			local v_63

			if flag_18 then
				v_63 = color
			elseif flag_16 then
				v_63 = Regular_2.Ink
			else
				v_63 = Regular_2.Soft
			end

			State_4.TextColor3 = v_63
			local Fill = collection_15.Fill
			local v_64 = 320 * (value_27 and 1 or value_26 / Goal.Goal) + 0.5
			Fill.Size = UDim2.fromOffset(math.floor(v_64), 1)
			local Fill_2 = collection_15.Fill
			local v_65

			if value_27 then
				v_65 = Regular_2.Soft
			else
				v_65 = Regular_2.Ink
			end

			Fill_2.BackgroundColor3 = v_65
		end

		local BONUS = Quests.BONUS
		local value_28, value_44 = Quests.bonusProgress(BonusPaid)
		local value_29 = BonusPaid.BonusPaid == true
		Button_3.Button.Visible = value_44 > 0
		Button_3.What.Text = t("DAILY BONUS")
		local What_3 = Button_3.What
		local v_67

		if value_29 then
			v_67 = Regular_2.Soft
		else
			v_67 = Regular_2.Ink
		end

		What_3.TextColor3 = v_67
		local v_68

		if BONUS.Spins == 1 then
			v_68 = t("1 free rename spin")
		else
			v_68 = t("{count} free rename spins", {
				["X"] = nil,
				["count"] = BONUS.Spins
			})
		end

		local Reward_3 = Button_3.Reward
		local v_69 = Quests.describe(capturedVar_u_14, value_44, v_54)
		Reward_3.Text = v_69 .. "  ·  " .. v_68 .. "  ·  " .. (Economy.format(BONUS.Ryo) .. "  ·  " .. t("{xp} XP", {
			["Active"] = nil,
			["xp"] = string.gsub(Economy.format(BONUS.XP), "^" .. Economy.SYMBOL .. " ", "")
		})) .. ""
		Button_3.Count.Text = value_29 and "" or t("{count} / {goal}", {
			["X"] = nil,
			["math"] = nil,
			["count"] = value_28,
			["goal"] = value_44
		})
		Button_3.State.Text = not value_29 and "" or t("DONE")
		Button_3.State.TextColor3 = Regular_2.Ink
		local Fill_3 = Button_3.Fill
		local v_70 = 320 * (value_29 and 1 or value_28 / math.max(value_44, 1)) + 0.5
		Fill_3.Size = UDim2.fromOffset(math.floor(v_70), 1)
		local Fill_4 = Button_3.Fill
		local v_71

		if value_29 then
			v_71 = Regular_2.Soft
		else
			v_71 = Regular_2.Ink
		end

		Fill_4.BackgroundColor3 = v_71
		local Lifetime = BonusPaid.Lifetime or {}
		local LongTiersTable = BonusPaid.LongTiers or {}

		for index_30, Event_2 in Quests.LONG do
			local value_30 = LongTiersTable[Event_2.Key] or 0
			local value_31 = Lifetime[Event_2.Event] or 0
			local Unlock = Event_2.Tiers[value_30 + 1]

			if Unlock then
				local flag_19 = QuestTracking.isTracked(QuestTracking.longId(Event_2.Key, value_30 + 1))
				local flag_20

				if flag_19 then
					flag_20 = QuestTracking.hidden()
				else
					flag_20 = flag_19
				end

				v_7.Button.Active = true
				v_7.What.Text = Quests.tierName(Event_2, value_30 + 1, v_54)
				v_7.Reward.Text = Quests.describe(Event_2.Text, Unlock.Goal, v_54) .. "  ·  " .. rewardText(Unlock.Ryo, Unlock.XP, Unlock.Unlock, Unlock.Spins)
				local Count = v_7.Count
				local state_table_5 = {
					["X"] = nil,
					["math"] = nil
				}
				state_table_5.count = Quests.number((math.min(value_31, Unlock.Goal)))
				state_table_5.goal = Quests.number(Unlock.Goal)
				Count.Text = t("{count} / {goal}", state_table_5)
				local State_5 = v_7.State
				local v_72

				if flag_20 then
					v_72 = t("SHOW")
				else
					v_72 = not flag_19 and "" or t("TRACKED")
				end

				State_5.Text = v_72
				local State_6 = v_7.State
				local v_73

				if flag_20 then
					v_73 = color
				else
					v_73 = Regular_2.Ink
				end

				State_6.TextColor3 = v_73
				local Fill_5 = v_7.Fill
				local value_32 = value_31 / Unlock.Goal
				local v_74 = math.clamp(value_32, 0, 1) * 320 + 0.5
				Fill_5.Size = UDim2.fromOffset(math.floor(v_74), 1)
				v_7.Fill.BackgroundColor3 = Regular_2.Ink
			else
				v_7.Button.Active = false
				v_7.What.Text = Quests.tierName(Event_2, #Event_2.Tiers, v_54)
				v_7.Reward.Text = t("All {count} tiers done.", {
					["X"] = nil,
					["count"] = #Event_2.Tiers
				})
				v_7.Count.Text = ""
				v_7.State.Text = t("DONE")
				v_7.State.TextColor3 = Regular_2.Ink
				v_7.Fill.Size = UDim2.fromOffset(320, 1)
				v_7.Fill.BackgroundColor3 = Regular_2.Soft
			end

			local Unlock_2

			if Unlock then
				Unlock_2 = Unlock.Unlock
			else
				Unlock_2 = nil
			end

			setIcon(collection_14[index_30], Unlock_2)
		end

		local Event_3 = BonusPaid.Event
		local Quests_9

		if type(Event_3) == "table" then
			Quests_9 = Quests.seasonal(BonusPaid.Event.Key)
		else
			Quests_9 = nil
		end

		local entry_6 = Quests_9 and (BonusPaid.Event.Progress or {}) or {}
		local entry_7 = Quests_9 and (BonusPaid.Event.Done or {}) or {}

		if Quests_9 then
			Hint.Text = t("{event}  ·  ends in {time}", {
				["CanvasSize"] = nil,
				["upper"] = nil,
				["event"] = t(Quests_9.Name),
				["time"] = timeLeft((BonusPaid.Event.Ends or 0) - workspace:GetServerTimeNow())
			})

			for index_31, collection_16 in collection_12 do
				local Unlock_3

				if Quests_9 then
					Unlock_3 = Quests_9.Quests[index_31]
				else
					Unlock_3 = Quests_9
				end

				collection_16.Button.Visible = Unlock_3 ~= nil
				local Key_3

				if Unlock_3 then
					Key_3 = Unlock_3.Key
				else
					Key_3 = nil
				end

				collection_16.Key = Key_3

				if not Unlock_3 then
					continue
				end

				local v_75 = entry_6[Unlock_3.Key] or 0
				local value_33 = math.min(v_75, Unlock_3.Goal)
				local value_34 = entry_7[Unlock_3.Key] == true
				local Level_2 = localPlayer:GetAttribute("Level")
				local flag_21 = Unlock_3.Level ~= nil and not value_34

				if flag_21 then
					flag_21 = type(Level_2) ~= "number" and true or Level_2 < Unlock_3.Level
				end

				collection_16.What.Text = Quests.describe(Unlock_3.Text, Unlock_3.Goal, v_54)
				local What_4 = collection_16.What
				local v_76

				if value_34 or flag_21 then
					v_76 = Regular_2.Soft
				else
					v_76 = Regular_2.Ink
				end

				What_4.TextColor3 = v_76
				collection_16.Reward.Text = rewardText(Unlock_3.Ryo, Unlock_3.XP, Unlock_3.Unlock, Unlock_3.Spins)
				setIcon(collection_16, Unlock_3.Unlock)
				collection_16.Count.Text = (value_34 or flag_21) and "" or t("{count} / {goal}", {
					["X"] = nil,
					["math"] = nil,
					["count"] = value_33,
					["goal"] = Unlock_3.Goal
				})
				local flag_22 = not (value_34 or flag_21)

				if flag_22 then
					if Quests_9 == nil then
						flag_22 = false
					else
						flag_22 = Unlock_3.Key == trackedQuest(Quests_9.Key)
					end
				end

				local flag_23 = not (flag_22 or (value_34 or flag_21))

				if flag_23 then
					if Quests_9 == nil then
						flag_23 = false
					else
						flag_23 = QuestTracking.isTracked(QuestTracking.eventId(Quests_9.Key, Unlock_3.Key))
					end
				end

				local flag_24 = flag_22 and UIState.QuestTrackerHidden

				if not flag_24 then
					if flag_23 then
						flag_24 = QuestTracking.hidden()
					else
						flag_24 = flag_23
					end
				end

				local Button_6 = collection_16.Button
				local flag_25 = not value_34

				if flag_25 then
					flag_25 = not flag_21
				end

				Button_6.Active = flag_25
				local State_7 = collection_16.State
				local v_77

				if value_34 then
					v_77 = t("DONE")
				elseif flag_21 then
					v_77 = t("LV {level}", {
						["GetTextBoundsAsync"] = nil,
						["level"] = Unlock_3.Level
					})
				elseif flag_24 then
					v_77 = t("SHOW")
				else
					v_77 = not flag_23 and "" or t("TRACKED")
				end

				State_7.Text = v_77
				local State_8 = collection_16.State
				local v_78

				if flag_24 then
					v_78 = color
				else
					v_78 = Regular_2.Ink
				end

				State_8.TextColor3 = v_78
				local Fill_6 = collection_16.Fill
				local v_79 = 320 * (value_34 and 1 or value_33 / Unlock_3.Goal) + 0.5
				Fill_6.Size = UDim2.fromOffset(math.floor(v_79), 1)
				local Fill_7 = collection_16.Fill
				local v_80

				if value_34 then
					v_80 = Regular_2.Soft
				else
					v_80 = Regular_2.Ink
				end

				Fill_7.BackgroundColor3 = v_80
			end

			local function stack(param_25: userdata, collection_17, value_35: number) --[[ Line: 971 ]]
				--[[
				Upvalues:
					[1] = shapeRow
					[2] = MeasureWhat
					[3] = MeasureReward
				--]]
				for index_32, collection_18 in collection_17 do
					if not collection_18.Button.Visible then
						continue
					end

					value_35 = value_35 + shapeRow(collection_18, value_35, MeasureWhat, MeasureReward)
				end

				param_25.CanvasSize = UDim2.fromOffset(0, value_35)
			end

			stack(gui_2, capturedVar_u_41, 26)
			stack(capturedVar_u_32, collection_14, 0)
			stack(capturedVar_u_31, collection_12, 26)
		else
			local Next = BonusPaid.Next

			if type(Next) == "table" then
				local Starts = BonusPaid.Next.Starts

				if type(Starts) == "number" then
					local Hint_4 = Hint
					local state_table_6 = {
						["CanvasSize"] = nil,
						["upper"] = nil
					}
					state_table_6.event = t((tostring(BonusPaid.Next.Name)))
					state_table_6.time = timeLeft(BonusPaid.Next.Starts - workspace:GetServerTimeNow())
					Hint_4.Text = t("No event on now. {event} starts in {time}.", state_table_6)
					return
				end
			end

			Hint.Text = t("No event on now.")
		end

		return
	end

	local function trackOrShow(flag_26: string?) --[[ Line: 991 ]]
		--[[
		Upvalues:
			[1] = QuestTracking
			[2] = Status
			[3] = t
			[4] = refresh_2
		--]]
		if QuestTracking.isTracked(flag_26) and QuestTracking.hidden() then
			QuestTracking.show()
			Status.Text = t("Tracking it on your screen again.")
		else
			QuestTracking.track(flag_26)
			Status.Text = t("Tracking it on your screen.")
		end

		refresh_2()
	end

	callback = function() --[[ Line: 1001 ]]
		--[[
		Upvalues:
			[1] = trackOrShow
		--]]
		trackOrShow("Path")
	end

	local function slideOnHover(Button_7) --[[ Line: 1008 ]]
		--[[
		Upvalues:
			[1] = vector2
			[2] = TweenService
			[3] = Regular_2
		--]]
		local function indent() --[[ Line: 1009 ]]
			--[[
			Upvalues:
				[1] = Button_7
				[2] = vector2
			--]]
			return not Button_7.Holder.Visible and 0 or vector2.X + 10
		end

		local flag_27 = false

		local function leave() --[[ Line: 1013 ]]
			--[[
			Upvalues:
				[1] = flag_27
				[2] = TweenService
				[3] = Button_7
				[4] = vector2
			--]]
			if flag_27 then
				flag_27 = false
				TweenService:Create(Button_7.What, TweenInfo.new(0.15), {
					["UDim2"] = nil,
					["Position"] = UDim2.fromOffset(not Button_7.Holder.Visible and 0 or vector2.X + 10, 2)
				}):Play()
			end
		end

		Button_7.Button.MouseEnter:Connect(function() --[[ Line: 1020 ]]
			--[[
			Upvalues:
				[1] = Button_7
				[2] = flag_27
				[3] = TweenService
				[4] = vector2
			--]]
			if Button_7.Button.Active then
				flag_27 = true
				TweenService:Create(Button_7.What, TweenInfo.new(0.15), {
					["Position"] = nil,
					["Position"] = UDim2.fromOffset((not Button_7.Holder.Visible and 0 or vector2.X + 10) + 6, 2)
				}):Play()
			end
		end)
		Button_7.Button.MouseLeave:Connect(leave)

		if Regular_2.Hover then
			Regular_2.Hover(Button_7.Button, leave)
		end
	end

	local function clicked(Click_4) --[[ Line: 1032 ]]
		--[[
		Upvalues:
			[1] = MenuScroll
		--]]
		return function() --[[ Line: 1033 ]]
			--[[
			Upvalues:
				[1] = MenuScroll
				[2] = Click_4
			--]]
			if not MenuScroll.dragged() then
				Click_4.Click()
			end
		end
	end

	for index_33, collection_19 in collectionData do
		local function Click() --[[ Line: 1045 ]]
			--[[
			Upvalues:
				[1] = localPlayer
				[2] = HttpService
				[3] = collection_19
				[4] = QuestTracking
				[5] = Status
				[6] = t
				[7] = refresh_2
				[8] = flag_9
				[9] = ReplicatedStorage
				[10] = trackOrShow
			--]]
			local Quests_10 = localPlayer:GetAttribute("Quests")
			local Active_2

			if type(Quests_10) == "string" then
				local JSONDecode_5
				JSONDecode_5, Active_2 = pcall(HttpService.JSONDecode, HttpService, Quests_10)

				if not JSONDecode_5 or type(Active_2) ~= "table" then
					Active_2 = nil
				end
			else
				Active_2 = nil
			end

			local Key_4 = collection_19.Key

			if Active_2 == nil or (Key_4 == nil or Active_2.Done and Active_2.Done[Key_4]) then
				return
			else
				local flag_28 = QuestTracking.dailyId(Key_4)

				if table.find(Active_2.Active or {}, Key_4) == nil then
					local function flag_29() --[[ Line: 1053 ]]
						--[[
						Upvalues:
							[1] = localPlayer
							[2] = HttpService
							[3] = Key_4
							[4] = QuestTracking
							[5] = flag_28
							[6] = Status
							[7] = t
							[8] = refresh_2
						--]]
						while 0 < 2 do
							local Quests_11 = localPlayer:GetAttribute("Quests")
							local Active_3

							if type(Quests_11) == "string" then
								local JSONDecode_6
								JSONDecode_6, Active_3 = pcall(HttpService.JSONDecode, HttpService, Quests_11)

								if not JSONDecode_6 or type(Active_3) ~= "table" then
									Active_3 = nil
								end
							else
								Active_3 = nil
							end

							if Active_3 and table.find(Active_3.Active or {}, Key_4) then
								break
							end

							local value_36 = value_36 + task.wait()
						end

						QuestTracking.track(flag_28)
						Status.Text = t("Tracking it on your screen. Click it again to drop it.")
						refresh_2()
					end

					if not flag_9 then
						flag_9 = true
						local text_8 = "Pick"
						task.spawn(function() --[[ Line: 799 ]]
							--[[
							Upvalues:
								[1] = ReplicatedStorage
								[2] = text_8
								[3] = Key_4
								[4] = flag_9
								[5] = Status
								[6] = t
								[7] = flag_29
							--]]
							local Quests_12 = ReplicatedStorage:WaitForChild("Remotes"):WaitForChild("Quests")
							local v_81, v_82 = pcall(Quests_12.InvokeServer, Quests_12, text_8, Key_4)
							flag_9 = false

							if v_81 and type(v_82) == "table" then
								v_81 = v_82.Error

								if type(v_81) == "string" then
									Status.Text = t(v_82.Error)
								else
									Status.Text = ""

									if flag_29 then
										flag_29()
									end
								end
							else
								Status.Text = t("No answer from the server. Try again.")
								return
							end
						end)
					end
				elseif QuestTracking.isTracked(flag_28) then
					if QuestTracking.hidden() then
						trackOrShow(flag_28)
						return
					else
						local function flag_30() --[[ Line: 1074 ]]
							--[[
							Upvalues:
								[1] = QuestTracking
								[2] = refresh_2
							--]]
							QuestTracking.track(nil)
							refresh_2()
						end

						if not flag_9 then
							flag_9 = true
							local text_9 = "Drop"
							task.spawn(function() --[[ Line: 799 ]]
								--[[
								Upvalues:
									[1] = ReplicatedStorage
									[2] = text_9
									[3] = Key_4
									[4] = flag_9
									[5] = Status
									[6] = t
									[7] = flag_30
								--]]
								local Quests_13 = ReplicatedStorage:WaitForChild("Remotes"):WaitForChild("Quests")
								local v_83, v_84 = pcall(Quests_13.InvokeServer, Quests_13, text_9, Key_4)
								flag_9 = false

								if v_83 and type(v_84) == "table" then
									v_83 = v_84.Error

									if type(v_83) == "string" then
										Status.Text = t(v_84.Error)
									else
										Status.Text = ""

										if flag_30 then
											flag_30()
										end
									end
								else
									Status.Text = t("No answer from the server. Try again.")
									return
								end
							end)
						end
					end
				else
					QuestTracking.track(flag_28)
					Status.Text = t("Tracking it on your screen. Click it again to drop it.")
					refresh_2()
					return
				end
			end
		end
		collection_19.Click = Click

		collection_19.Button.Activated:Connect(function() --[[ Line: 1033 ]]
			--[[
			Upvalues:
				[1] = MenuScroll
				[2] = collection_19
			--]]
			if not MenuScroll.dragged() then
				collection_19.Click()
			end
		end)
		slideOnHover(collection_19)
	end

	for index_34, collection_20 in collection_13 do
		for index_35, collection_21 in collection_20 do
			local function click() --[[ Line: 1088 ]]
				--[[
				Upvalues:
					[1] = QuestTracking
					[2] = Status
					[3] = t
					[4] = refresh_2
				--]]
				if QuestTracking.storyHidden() then
					QuestTracking.showStory()
					Status.Text = t("Tracking it on your screen again.")
					refresh_2()
				end
			end
			collection_21.Click = click

			collection_21.Button.Activated:Connect(function() --[[ Line: 1033 ]]
				--[[
				Upvalues:
					[1] = MenuScroll
					[2] = collection_21
				--]]
				if not MenuScroll.dragged() then
					collection_21.Click()
				end
			end)
			slideOnHover(collection_21)
		end
	end

	for index_36, collection_22 in collection_14 do
		local function Click_2() --[[ Line: 1102 ]]
			--[[
			Upvalues:
				[1] = localPlayer
				[2] = HttpService
				[3] = Quests
				[4] = collection_22
				[5] = trackOrShow
				[6] = QuestTracking
			--]]
			local Quests_14 = localPlayer:GetAttribute("Quests")
			local value_37, LongTiers_2

			if type(Quests_14) == "string" then
				local JSONDecode_7
				JSONDecode_7, LongTiers_2 = pcall(HttpService.JSONDecode, HttpService, Quests_14)

				if not JSONDecode_7 or type(LongTiers_2) ~= "table" then
					LongTiers_2 = nil
				end
			else
				LongTiers_2 = nil
			end

			local JSONDecode_7 = Quests.long(collection_22.Key)

			if LongTiers_2 ~= nil and JSONDecode_7 ~= nil then
				value_37 = (LongTiers_2.LongTiers or {})[JSONDecode_7.Key] or 0

				if JSONDecode_7.Tiers[value_37 + 1] then
					trackOrShow(QuestTracking.longId(JSONDecode_7.Key, value_37 + 1))
				end
			end
		end
		collection_22.Click = Click_2

		collection_22.Button.Activated:Connect(function() --[[ Line: 1033 ]]
			--[[
			Upvalues:
				[1] = MenuScroll
				[2] = collection_22
			--]]
			if not MenuScroll.dragged() then
				collection_22.Click()
			end
		end)
		slideOnHover(collection_22)
	end

	for index_37, collection_23 in collection_12 do
		local function Click_3() --[[ Line: 1120 ]]
			--[[
			Upvalues:
				[1] = localPlayer
				[2] = HttpService
				[3] = collection_23
				[4] = trackedQuest
				[5] = UIState
				[6] = Status
				[7] = t
				[8] = refresh_2
				[9] = Quests
				[10] = trackOrShow
				[11] = QuestTracking
			--]]
			local Quests_15 = localPlayer:GetAttribute("Quests")
			local Level_3, Quests_16, v_85

			if type(Quests_15) == "string" then
				local Key_5
				v_85, Key_5 = pcall(HttpService.JSONDecode, HttpService, Quests_15)

				if not v_85 or type(Key_5) ~= "table" then
					Key_5 = nil
				end
			else
				local Key_5 = nil
			end

			if Key_5 then
				v_85 = Key_5.Event

				if type(v_85) == "table" then
					v_85 = Key_5.Event
				else
					v_85 = nil
				end
			else
				v_85 = nil
			end

			local Key_5 = collection_23.Key

			if v_85 == nil or Key_5 == nil then
				return
			elseif Key_5 == trackedQuest(v_85.Key) then
				if UIState.QuestTrackerHidden then
					UIState.QuestTrackerHidden = false
					Status.Text = t("Tracking it on your screen again.")
					refresh_2()
				end
			else
				Quests_16 = Quests.seasonal(v_85.Key)
				Level_3 = localPlayer:GetAttribute("Level")

				for index_38, Level_4 in not Quests_16 and {} or Quests_16.Quests do
					if Level_4.Level == nil then
						Quests_15 = false
					else
						Quests_15 = type(Level_3) ~= "number" and true or Level_3 < Level_4.Level
					end

					if Level_4.Key ~= Key_5 or v_85.Done and v_85.Done[Key_5] or Quests_15 then
						continue
					end

					trackOrShow(QuestTracking.eventId(v_85.Key, Key_5))
				end
			end
		end
		collection_23.Click = Click_3

		collection_23.Button.Activated:Connect(function() --[[ Line: 1033 ]]
			--[[
			Upvalues:
				[1] = MenuScroll
				[2] = collection_23
			--]]
			if not MenuScroll.dragged() then
				collection_23.Click()
			end
		end)
		slideOnHover(collection_23)
	end

	local position = Regular_2.Item(Quests_2, mark("BACK"), 99, Regular_2.Back)
	position.Position = UDim2.fromOffset(0, 532)

	local function layout() --[[ Line: 1171 ]]
		--[[
		Upvalues:
			[1] = ScreenScale
			[2] = Quests_2
			[3] = GuiService
			[4] = capturedVar_u_30
			[5] = gui_2
			[6] = capturedVar_u_32
			[7] = capturedVar_u_31
			[8] = capturedVar_u_33
			[9] = Status
			[10] = position
		--]]
		local camera = workspace.CurrentCamera

		if camera ~= nil then
			local value_38 = ScreenScale.get()
			local value_39 = math.max(value_38, 0.01)
			value_38 = Quests_2.AbsolutePosition.Y + GuiService:GetGuiInset().Y
			local value_40 = (camera.ViewportSize.Y - value_38) / value_39 - 16 - 36 - 6 - 36 - 4 - 104 + 0.01
			value_39 = math.floor(value_40)
			value_40 = math.max(200, value_39)

			for index_39, entry_8 in {
				capturedVar_u_30,
				gui_2,
				capturedVar_u_32,
				capturedVar_u_31,
				capturedVar_u_33
			} do
				entry_8.Size = UDim2.fromOffset(334, value_40)
			end

			Status.Position = UDim2.fromOffset(0, value_40 + 104 + 4)
			value_39 = value_40 + 104 + 4 + 36 + 6
			position.Position = UDim2.fromOffset(0, value_39)
			Quests_2.Size = UDim2.fromOffset(340, value_39 + 36)
		end
	end

	local function layoutSoon() --[[ Line: 1191 ]]
		--[[
		Upvalues:
			[1] = layout
		--]]
		task.defer(layout)
	end

	ScreenScale.changed(layoutSoon)
	ScreenScale.changed(function() --[[ Line: 1195 ]]
		--[[
		Upvalues:
			[1] = refresh_2
		--]]
		task.defer(refresh_2)
	end)
	workspace.CurrentCamera:GetPropertyChangedSignal("ViewportSize"):Connect(layoutSoon)
	local uiStyle_2 = self:FindFirstChildOfClass("UIPadding")

	if uiStyle_2 then
		uiStyle_2:GetPropertyChangedSignal("PaddingTop"):Connect(layoutSoon)
	end

	GuiService:GetPropertyChangedSignal("TopbarInset"):Connect(layoutSoon)
	localPlayer:GetAttributeChangedSignal("Quests"):Connect(refresh_2)
	localPlayer:GetAttributeChangedSignal("Quests"):Connect(refreshDots)
	localPlayer:GetAttributeChangedSignal("QuestsSeen"):Connect(refreshDots)
	localPlayer:GetAttributeChangedSignal("Ryo"):Connect(refresh_2)
	localPlayer:GetAttributeChangedSignal("Story"):Connect(refresh_2)
	localPlayer:GetAttributeChangedSignal("Level"):Connect(refresh_2)
	Quests_2:GetPropertyChangedSignal("Visible"):Connect(function() --[[ Line: 1211 ]]
		--[[
		Upvalues:
			[1] = Quests_2
			[2] = layout
			[3] = showTab
			[4] = param_16
			[5] = refresh
			[6] = refresh_2
		--]]
		if Quests_2.Visible then
			layout()
			showTab(param_16)
			refresh.view(nil)
			refresh_2()
			task.delay(0.05, refresh.refresh)
		end
	end)
	refreshDots()
	task.spawn(function() --[[ Line: 1222 ]]
		--[[
		Upvalues:
			[1] = Quests_2
			[2] = refresh_2
		--]]
		while true do
			repeat
				task.wait(20)
			until Quests_2.Visible

			refresh_2()
		end
	end)
	showTab("Path")
	refresh_2()
	Quests_2.Parent = self
	task.defer(layout)
	local gui_3 = Quests_2:FindFirstAncestorOfClass("ScreenGui")

	if gui_3 then
		gui_3:GetPropertyChangedSignal("Enabled"):Connect(function() --[[ Line: 1238 ]]
			--[[
			Upvalues:
				[1] = gui_3
				[2] = Quests_2
				[3] = layout
			--]]
			if gui_3.Enabled and Quests_2.Visible then
				task.defer(layout)
			end
		end)
	end

	if RunService:IsStudio() then
		local StudioQuestsInput = Instance.new("BindableFunction")
		StudioQuestsInput.Name = "StudioQuestsInput"

		local function OnInvoke(self_2: string, flag_31, flag_32) --[[ Line: 1248 ]]
			--[[
			Upvalues:
				[1] = showTab
				[2] = flag_9
				[3] = ReplicatedStorage
				[4] = Status
				[5] = t
				[6] = refresh
				[7] = callback
				[8] = collection_13
				[9] = collectionData
				[10] = collection_14
				[11] = collection_12
				[12] = entry_5
				[13] = Button_3
				[14] = collectionTable
				[15] = collection
				[16] = ScreenScale
				[17] = Heading
				[18] = Ryo
				[19] = Quests_2
				[20] = param_16
				[21] = Hint_2
				[22] = gui_2
				[23] = position
				[24] = Hint
				[25] = UIState
			--]]
			if self_2 == "Tab" then
				showTab(flag_31 ~= "Long" and (flag_31 ~= "Event" and (flag_31 ~= "Path" and flag_31 ~= "Story")) and "Daily" or flag_31)
			elseif self_2 == "Pick" or self_2 == "Drop" then
				if not flag_9 then
					flag_9 = true
					local flag_33 = nil
					task.spawn(function() --[[ Line: 799 ]]
						--[[
						Upvalues:
							[1] = ReplicatedStorage
							[2] = self_2
							[3] = flag_31
							[4] = flag_9
							[5] = Status
							[6] = t
							[7] = flag_33
						--]]
						local Quests_17 = ReplicatedStorage:WaitForChild("Remotes"):WaitForChild("Quests")
						local v_86, v_87 = pcall(Quests_17.InvokeServer, Quests_17, self_2, flag_31)
						flag_9 = false

						if v_86 and type(v_87) == "table" then
							v_86 = v_87.Error

							if type(v_86) == "string" then
								Status.Text = t(v_87.Error)
							else
								Status.Text = ""

								if flag_33 then
									flag_33()
								end
							end
						else
							Status.Text = t("No answer from the server. Try again.")
							return
						end
					end)
				end
			elseif self_2 == "PathChapter" then
				showTab("Path")
				refresh.view((tonumber(flag_31)))
			elseif self_2 == "Click" then
				if flag_31 == "Path" then
					callback()
				end

				if flag_31 == "Story" then
					for index_40, collection_24 in collection_13 do
						for index_41, collection_25 in collection_24 do
							if not (collection_25.Button.Active and collection_25.Click) then
								continue
							end

							collection_25.Click()
							break
						end
					end
				end

				local collection_26

				if flag_31 == "Daily" then
					collection_26 = collectionData
				elseif flag_31 == "Long" then
					collection_26 = collection_14
				else
					collection_26 = flag_31 ~= "Event" and {} or collection_12
				end

				for index_42, collection_27 in collection_26 do
					if collection_27.Key ~= flag_32 or not collection_27.Click then
						continue
					end

					collection_27.Click()
				end
			end

			local v_88 = {}

			for index_43, collection_28 in collectionData do
				if not collection_28.Button.Visible then
					continue
				end

				local state_table_7 = {
					["Text"] = nil,
					["label"] = nil,
					[""] = nil,
					["|"] = nil,
					["Family"] = nil,
					["Key"] = collection_28.Key,
					["What"] = collection_28.What.Text,
					["State"] = collection_28.State.Text,
					["Count"] = collection_28.Count.Text,
					["Reward"] = collection_28.Reward.Text
				}
				table.insert(v_88, state_table_7)
			end

			local v_89 = {}

			for index_44, collection_29 in collection_14 do
				local state_table_8 = {
					["Text"] = nil,
					["label"] = nil,
					["|"] = nil,
					["Family"] = nil,
					[""] = nil,
					["Key"] = collection_29.Key,
					["What"] = collection_29.What.Text,
					["Count"] = collection_29.Count.Text,
					["Reward"] = collection_29.Reward.Text,
					["State"] = collection_29.State.Text
				}
				table.insert(v_89, state_table_8)
			end

			local v_90 = {}

			for index_45, collection_30 in collection_12 do
				if not collection_30.Button.Visible then
					continue
				end

				local state_table_9 = {
					["Text"] = nil,
					["label"] = nil,
					["|"] = nil,
					["Family"] = nil,
					[""] = nil,
					["Key"] = collection_30.Key,
					["What"] = collection_30.What.Text,
					["Count"] = collection_30.Count.Text,
					["Reward"] = collection_30.Reward.Text,
					["State"] = collection_30.State.Text
				}
				table.insert(v_90, state_table_9)
			end

			local v_91 = {}

			for index_46, collection_31 in collection_13 do
				local v_92 = {}

				for index_47, collection_32 in collection_31 do
					local state_table_10 = {
						["label"] = nil,
						["Family"] = nil,
						[""] = nil,
						["TextWrapped"] = nil,
						["What"] = collection_32.What.Text,
						["Reward"] = collection_32.Reward.Text,
						["State"] = collection_32.State.Text,
						["Active"] = collection_32.Button.Active
					}
					table.insert(v_92, state_table_10)
				end

				v_91[index_46] = {
					["utf8"] = nil,
					["len"] = nil,
					["Hint"] = entry_5[index_46].Text,
					["Steps"] = v_92
				}
			end

			local state_table_11 = {
				["math"] = nil,
				["label"] = nil,
				[""] = nil,
				["|"] = nil,
				["Family"] = nil,
				["Shown"] = Button_3.Button.Visible,
				["What"] = Button_3.What.Text,
				["State"] = Button_3.State.Text,
				["Count"] = Button_3.Count.Text,
				["Reward"] = Button_3.Reward.Text
			}
			local v_93 = {}

			for index_48, collection_33 in collectionTable do
				local Measured_2 = collection[collection_33]
				local state_table_12 = {
					["Name"] = nil,
					["textWidth"] = nil,
					["AbsoluteSize"] = nil,
					["Offset"] = nil,
					["max"] = nil,
					["get"] = nil,
					["TextBounds"] = nil,
					["drawnWidth"] = nil,
					["Quests"] = nil,
					["GetAttribute"] = nil,
					["Text"] = Measured_2.Caption.Text,
					["X"] = Measured_2.Button.Position.X.Offset,
					["Width"] = Measured_2.Button.Size.X.Offset,
					["Size"] = Measured_2.Caption.TextSize
				}
				local Caption_5 = Measured_2.Caption
				local value_41 = Caption_5.AbsoluteSize.X / math.max(Caption_5.Size.X.Offset, 1)

				if value_41 <= 0 then
					value_41 = ScreenScale.get()
				end

				state_table_12.Drawn = Caption_5.TextBounds.X / math.max(value_41, 0.01)
				state_table_12.Rule = Measured_2.Rule.Size.X.Offset
				state_table_12.Dot = Measured_2.Dot.Position.X.Offset
				state_table_12.DotY = Measured_2.Dot.Position.Y.Offset
				state_table_12.CaptionY = Measured_2.Caption.Position.Y.Offset
				state_table_12.Measured = Measured_2.Measured
				v_93[collection_33] = state_table_12
			end

			local state_table_13 = {
				["Tiers"] = nil,
				["tonumber"] = nil,
				["news"] = nil,
				["hasNews"] = nil
			}
			local state_table_14 = {
				["Name"] = nil,
				["Offset"] = nil,
				["Key"] = nil,
				["max"] = nil,
				["Text"] = Heading.Text,
				["Size"] = Heading.TextSize,
				["Y"] = Heading.Position.Y.Offset
			}
			local AbsoluteSize_3 = Heading
			local value_42 = AbsoluteSize_3.AbsoluteSize.X / math.max(AbsoluteSize_3.Size.X.Offset, 1)

			if value_42 <= 0 then
				value_42 = ScreenScale.get()
			end

			state_table_14.Drawn = AbsoluteSize_3.TextBounds.X / math.max(value_42, 0.01)
			state_table_13.Heading = state_table_14
			local AbsoluteSize_4 = Ryo
			local value_43 = AbsoluteSize_4.AbsoluteSize.X / math.max(AbsoluteSize_4.Size.X.Offset, 1)

			if value_43 <= 0 then
				value_43 = ScreenScale.get()
			end

			state_table_13.RyoDrawn = AbsoluteSize_4.TextBounds.X / math.max(value_43, 0.01)
			state_table_13.Tabs = v_93
			state_table_13.Order = collectionTable
			return {
				["math"] = nil,
				nil,
				["Quest"] = nil,
				["utf8"] = nil,
				["trackedQuest"] = nil,
				["gsub"] = nil,
				["format"] = nil,
				["^"] = nil,
				["UDim2"] = nil,
				["Instance"] = nil,
				["SYMBOL"] = nil,
				["new"] = nil,
				["TextLabel"] = nil,
				["BackgroundTransparency"] = nil,
				[" "] = nil,
				["grouped"] = nil,
				["%dd %dh"] = nil,
				["floor"] = nil,
				["Shown"] = Quests_2.Visible,
				["Tab"] = param_16,
				["Ryo"] = Ryo.Text,
				["Hint"] = Hint_2.Text,
				["Bonus"] = state_table_11,
				["ListHeight"] = gui_2.Size.Y.Offset,
				["DailyContent"] = gui_2.CanvasSize.Y.Offset,
				["BackTop"] = position.Position.Y.Offset,
				["Daily"] = v_88,
				["Long"] = v_89,
				["EventHint"] = Hint.Text,
				["Event"] = v_90,
				["Path"] = refresh.state(),
				["Story"] = v_91,
				["Status"] = Status.Text,
				["Tracking"] = UIState.Tracking,
				["TrackerHidden"] = UIState.TrackerHidden,
				["Fit"] = state_table_13
			}
		end
		StudioQuestsInput.OnInvoke = OnInvoke

		StudioQuestsInput.Parent = ReplicatedStorage
	end

	return Quests_2
end
newsTable.build = build

return newsTable
