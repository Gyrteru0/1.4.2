-- [[ game.StarterPlayer.StarterPlayerScripts.Client.Objectives ]]
-- Decompiled with x2125.xyz
local GuiService = game:GetService("GuiService")
local Players = game:GetService("Players")
local ReplicatedStorage = game:GetService("ReplicatedStorage")
local RunService = game:GetService("RunService")
local UserInputService = game:GetService("UserInputService")
local Shared = ReplicatedStorage:WaitForChild("Shared")
local Economy = require(Shared.Economy)
local Lang = require(Shared.Lang)
local Path = require(Shared.Path)
local Quests = require(Shared.Quests)
local SwordConfig = require(Shared.SwordConfig)
local Hud = require(script.Parent.Hud)
local InputMode = require(script.Parent.InputMode)
local Language = require(script.Parent.Language)
local QuestTracker = require(script.Parent.QuestTracker)
local QuestTracking = require(script.Parent.QuestTracking)
local ForgeStyle = require(script.Parent.ForgeStyle)
local ScreenScale = require(script.Parent.ScreenScale)
local Shop = require(script.Parent.Shop)
local Sounds = require(script.Parent.Sounds)
local UIState = require(script.Parent.UIState)
local t = Language.t
local BODY = ForgeStyle.BODY
local LABEL = ForgeStyle.LABEL
local NUMBERS = ForgeStyle.NUMBERS
local TEXT = ForgeStyle.TEXT
local DIM = ForgeStyle.DIM
local WARNING = ForgeStyle.WARNING
local BUTTON = ForgeStyle.BUTTON
local numberSequence = NumberSequence.new({ NumberSequenceKeypoint.new(0, 0.08), NumberSequenceKeypoint.new(0.72, 0.18), NumberSequenceKeypoint.new(1, 1) })
local vector2 = Vector2.new(0.25, 2)
local numberSequence_2 = NumberSequence.new({
	NumberSequenceKeypoint.new(0, 0),
	NumberSequenceKeypoint.new(0.499, 0),
	NumberSequenceKeypoint.new(0.501, 1),
	NumberSequenceKeypoint.new(1, 1)
})
local localPlayer = Players.LocalPlayer
local v_1 = {}
local Objectives = nil
local List = nil
local Visible = nil
local text = nil
local text_2 = nil
local Fill = nil
local text_3 = nil
local capturedVar_u_2 = nil
local capturedVar_u_3 = nil
local capturedVar_u_4 = nil
local capturedVar_u_5 = nil
local Divider = nil
local Visible_2 = nil
local text_4 = nil
local text_5 = nil
local text_6 = nil
local Fill_2 = nil
local text_7 = nil
local state_table = nil
local Id = nil
local amount = 0
local Id_2 = nil
local stateTableState = nil
local Id_3 = nil
local amount_2 = 0
local Id_4 = nil
local TrackedTable = {}
local stateTableData = nil
local v_u_6 = nil
local flag = 0
local flag_2 = nil
local capturedVar_u_7 = nil
local entry = {}

local function put(param: userdata, flag_3: string, flag_4) --[[ Line: 214 ]]
	--[[
	Upvalues:
		[1] = entry
	--]]
	local entryTable = entry[param]

	if entryTable == nil then
		local v_8 = {}
		entry[param] = v_8
	end

	if entryTable[flag_3] ~= flag_4 then
		entryTable[flag_3] = flag_4
		param[flag_3] = flag_4
	end
end

local function text_8(param_2: userdata, param_3: string, param_4: number, param_5: number, textColor: userdata, param_6: userdata) --[[ Line: 227 ]]
	local label = Instance.new("TextLabel")
	label.Name = param_3
	label.LayoutOrder = param_4
	label.BackgroundTransparency = 1
	label.Size = UDim2.new(1, 0, 0, 0)
	label.AutomaticSize = Enum.AutomaticSize.Y
	label.FontFace = param_6
	label.TextSize = param_5
	label.TextColor3 = textColor
	label.TextWrapped = true
	label.RichText = true
	label.TextXAlignment = Enum.TextXAlignment.Left
	label.Parent = param_2
	return label
end

local function entry_2(param_7: number, param_8: string) --[[ Line: 244 ]]
	--[[
	Upvalues:
		[1] = List
	--]]
	local frame = Instance.new("Frame")
	frame.Name = param_8
	frame.LayoutOrder = param_7
	frame.BackgroundTransparency = 1
	frame.Size = UDim2.fromScale(1, 0)
	frame.AutomaticSize = Enum.AutomaticSize.Y
	local uiStyle = Instance.new("UIListLayout")
	uiStyle.Padding = UDim.new(0, 2)
	uiStyle.SortOrder = Enum.SortOrder.LayoutOrder
	uiStyle.Parent = frame
	frame.Parent = List
	return frame
end

local function hideQuest(flag_5: string) --[[ Line: 262 ]]
	--[[
	Upvalues:
		[1] = TrackedTable
		[2] = QuestTracking
		[3] = Hud
		[4] = t
		[5] = UIState
	--]]
	local Light = TrackedTable[flag_5]

	if Light then
		Light.Light(false)
	end

	if flag_5 == "Tracked" then
		Light = QuestTracking.current()

		if Light == nil then
			return
		else
			QuestTracking.hide()

			if Light.Kind == "Path" then
				Hud.notice(t("Path hidden until your next step: click it on the QUESTS page to show it again."), 4)
			else
				Hud.notice(t("Quest hidden until it\'s done: click it on the QUESTS page to show it again."), 4)
			end
		end
	elseif flag_5 == "Story" then
		QuestTracking.hideStory()
		Hud.notice(t("Quest hidden until the next step: click it on the QUESTS page to show it again."), 4)
	else
		UIState.QuestTrackerHidden = true
		Hud.notice(t("Quest hidden: click it on the QUESTS page\'s EVENT tab to show it again."), 4)
	end
end

local function makeRing(param_9: userdata) --[[ Line: 293 ]]
	--[[
	Upvalues:
		[1] = vector2
		[2] = WARNING
		[3] = numberSequence_2
	--]]
	local Ring = Instance.new("Frame")
	Ring.Name = "Ring"
	Ring.AnchorPoint = Vector2.new(0.5, 0.5)
	Ring.Position = UDim2.new(0.5, vector2.X, 0.5, vector2.Y)
	Ring.BackgroundTransparency = 1
	Ring.Size = UDim2.fromOffset(11, 11)
	Ring.Visible = false
	Ring.Parent = param_9
	local config = {
		["text"] = nil,
		["Frame"] = nil,
		["Right"] = {},
		["Left"] = {}
	}

	for index, Middle in {
		{
			["Name"] = "Right",
			["UIListLayout"] = nil,
			["UDim"] = nil,
			["At"] = UDim2.fromScale(0.5, 0),
			["Middle"] = UDim2.fromScale(0, 0.5)
		},
		{
			["Name"] = "Left",
			["UIListLayout"] = nil,
			["UDim"] = nil,
			["At"] = UDim2.fromScale(0, 0),
			["Middle"] = UDim2.fromScale(1, 0.5)
		}
	} do
		local frame_2 = Instance.new("Frame")
		frame_2.Name = Middle.Name
		frame_2.BackgroundTransparency = 1
		frame_2.ClipsDescendants = true
		frame_2.Position = Middle.At
		frame_2.Size = UDim2.fromScale(0.5, 1)
		frame_2.Parent = Ring
		local Circle = Instance.new("Frame")
		Circle.Name = "Circle"
		Circle.AnchorPoint = Vector2.new(0.5, 0.5)
		Circle.Position = Middle.Middle
		Circle.Size = UDim2.fromOffset(8, 8)
		Circle.BackgroundTransparency = 1
		local uiStyle_2 = Instance.new("UICorner")
		uiStyle_2.CornerRadius = UDim.new(0.5, 0)
		uiStyle_2.Parent = Circle
		uiStyle_2 = Instance.new("UIStroke")
		uiStyle_2.Color = WARNING
		uiStyle_2.Thickness = 1.5
		uiStyle_2.ApplyStrokeMode = Enum.ApplyStrokeMode.Border
		uiStyle_2.Parent = Circle
		local uiStyle_3 = Instance.new("UIGradient")
		uiStyle_3.Transparency = numberSequence_2
		uiStyle_3.Parent = uiStyle_2
		table.insert(config[Middle.Name], uiStyle_3)
		Circle.Parent = frame_2
	end

	return Ring, config
end

local function makeX(param_10: userdata, param_11: string) --[[ Line: 346 ]]
	--[[
	Upvalues:
		[1] = LABEL
		[2] = DIM
		[3] = makeRing
		[4] = TEXT
		[5] = InputMode
		[6] = hideQuest
		[7] = TrackedTable
	--]]
	local Close = Instance.new("TextButton")
	Close.Name = "Close"
	Close.AnchorPoint = Vector2.new(1, 0)
	Close.Position = UDim2.new(1, 4, 0, -4)
	Close.Size = UDim2.fromOffset(22, 22)
	Close.BackgroundTransparency = 1
	Close.AutoButtonColor = false
	Close.Text = "×"
	Close.FontFace = LABEL
	Close.TextSize = 18
	Close.TextColor3 = DIM
	local v_9, v_10 = makeRing(Close)
	local stateTableTable = {
		["Frame"] = nil,
		["fromScale"] = false,
		["UDim"] = nil,
		["Padding"] = nil,
		["SortOrder"] = nil,
		["Button"] = Close,
		["Light"] = function(param_12: boolean) --[[ Line: 359 ]] end,
		["Ring"] = v_9,
		["Cuts"] = v_10,
		["Light"] = function(flag_6: boolean) --[[ Line: 360 ]]
			--[[
			Upvalues:
				[1] = Close
				[2] = TEXT
				[3] = DIM
			--]]
			local Close_2 = Close
			local v_11

			if flag_6 then
				v_11 = TEXT
			else
				v_11 = DIM
			end

			Close_2.TextColor3 = v_11
		end
	}
	Close.Activated:Connect(function() --[[ Line: 363 ]]
		--[[
		Upvalues:
			[1] = InputMode
			[2] = hideQuest
			[3] = param_11
		--]]
		if not InputMode.isTouch() then
			hideQuest(param_11)
		end
	end)
	Close.MouseEnter:Connect(function() --[[ Line: 368 ]]
		--[[
		Upvalues:
			[1] = stateTableTable
			[2] = InputMode
		--]]
		stateTableTable.Light(not InputMode.isTouch())
	end)
	Close.MouseLeave:Connect(function() --[[ Line: 371 ]]
		--[[
		Upvalues:
			[1] = stateTableTable
		--]]
		stateTableTable.Light(false)
	end)
	Close.Parent = param_10
	TrackedTable[param_11] = stateTableTable
end

local function build() --[[ Line: 378 ]]
	--[[
	Upvalues:
		[1] = Objectives
		[2] = ScreenScale
		[3] = List
		[4] = ForgeStyle
		[5] = numberSequence
		[6] = Visible
		[7] = entry_2
		[8] = text
		[9] = text_8
		[10] = DIM
		[11] = LABEL
		[12] = makeX
		[13] = text_2
		[14] = TEXT
		[15] = BODY
		[16] = Fill
		[17] = BUTTON
		[18] = text_3
		[19] = NUMBERS
		[20] = capturedVar_u_2
		[21] = capturedVar_u_3
		[22] = capturedVar_u_4
		[23] = capturedVar_u_5
		[24] = Divider
		[25] = Visible_2
		[26] = text_4
		[27] = text_5
		[28] = text_6
		[29] = Fill_2
		[30] = text_7
		[31] = localPlayer
	--]]
	Objectives = Instance.new("ScreenGui")
	Objectives.Name = "Objectives"
	Objectives.ResetOnSpawn = false
	Objectives.IgnoreGuiInset = true
	Objectives.DisplayOrder = 2
	ScreenScale.apply(Objectives)
	List = Instance.new("Frame")
	List.Name = "List"
	List.BackgroundColor3 = ForgeStyle.PANEL
	List.BorderSizePixel = 0
	List.Size = UDim2.fromOffset(250, 0)
	List.AutomaticSize = Enum.AutomaticSize.Y
	List.Visible = false
	List.Parent = Objectives
	local v_12 = Instance.new("UIGradient")
	v_12.Transparency = numberSequence
	v_12.Parent = List
	v_12 = Instance.new("UIPadding")
	v_12.PaddingLeft = UDim.new(0, 14)
	v_12.PaddingRight = UDim.new(0, 40)
	v_12.PaddingTop = UDim.new(0, 10)
	v_12.PaddingBottom = UDim.new(0, 12)
	v_12.Parent = List
	v_12 = Instance.new("UIListLayout")
	v_12.Padding = UDim.new(0, 10)
	v_12.SortOrder = Enum.SortOrder.LayoutOrder
	v_12.Parent = List
	Visible = entry_2(1, "Tracked")
	v_12 = Instance.new("Frame")
	v_12.Name = "Head"
	v_12.LayoutOrder = 1
	v_12.BackgroundTransparency = 1
	v_12.Size = UDim2.fromScale(1, 0)
	v_12.AutomaticSize = Enum.AutomaticSize.Y
	v_12.Parent = Visible
	text = text_8(v_12, "Kicker", 1, 13, DIM, LABEL)
	text.Size = UDim2.new(1, -22, 0, 0)
	makeX(v_12, "Tracked")
	text_2 = text_8(Visible, "Quest", 2, 20, TEXT, BODY)
	v_12 = Instance.new("Frame")
	v_12.Name = "Bar"
	v_12.LayoutOrder = 3
	v_12.BackgroundTransparency = 1
	v_12.Size = UDim2.new(1, 0, 0, 7)
	v_12.Parent = Visible
	local v_13 = Instance.new("Frame")
	v_13.Name = "Track"
	v_13.Position = UDim2.fromOffset(0, 3)
	v_13.Size = UDim2.new(1, 0, 0, 2)
	v_13.BackgroundColor3 = ForgeStyle.OUTLINE
	v_13.BackgroundTransparency = 0.5
	v_13.BorderSizePixel = 0
	v_13.Parent = v_12
	Fill = Instance.new("Frame")
	Fill.Name = "Fill"
	Fill.Size = UDim2.fromScale(0, 1)
	Fill.BackgroundColor3 = BUTTON
	Fill.BorderSizePixel = 0
	Fill.Parent = v_13
	text_3 = text_8(Visible, "Foot", 4, 13, DIM, NUMBERS)
	capturedVar_u_2 = entry_2(2, "Event")
	v_13 = Instance.new("Frame")
	v_13.Name = "Head"
	v_13.LayoutOrder = 1
	v_13.BackgroundTransparency = 1
	v_13.Size = UDim2.fromScale(1, 0)
	v_13.AutomaticSize = Enum.AutomaticSize.Y
	v_13.Parent = capturedVar_u_2
	capturedVar_u_3 = text_8(v_13, "Kicker", 1, 13, DIM, LABEL)
	capturedVar_u_3.Size = UDim2.new(1, -22, 0, 0)
	makeX(v_13, "Event")
	capturedVar_u_4 = text_8(capturedVar_u_2, "Quest", 2, 20, TEXT, BODY)
	capturedVar_u_5 = text_8(capturedVar_u_2, "Where", 3, 13, TEXT, NUMBERS)
	Divider = Instance.new("Frame")
	Divider.Name = "Divider"
	Divider.LayoutOrder = 3
	Divider.Size = UDim2.new(1, 0, 0, 1)
	Divider.BackgroundColor3 = ForgeStyle.OUTLINE
	Divider.BackgroundTransparency = 0.3
	Divider.BorderSizePixel = 0
	Divider.Visible = false
	Divider.Parent = List
	Visible_2 = entry_2(4, "Story")
	v_13 = Instance.new("Frame")
	v_13.Name = "Head"
	v_13.LayoutOrder = 1
	v_13.BackgroundTransparency = 1
	v_13.Size = UDim2.fromScale(1, 0)
	v_13.AutomaticSize = Enum.AutomaticSize.Y
	v_13.Parent = Visible_2
	text_4 = text_8(v_13, "Kicker", 1, 13, TEXT, LABEL)
	text_4.Size = UDim2.new(1, -22, 0, 0)
	makeX(v_13, "Story")
	text_5 = text_8(Visible_2, "Line", 2, 13, DIM, LABEL)
	text_6 = text_8(Visible_2, "Quest", 3, 20, TEXT, BODY)
	v_13 = Instance.new("Frame")
	v_13.Name = "Bar"
	v_13.LayoutOrder = 4
	v_13.BackgroundTransparency = 1
	v_13.Size = UDim2.new(1, 0, 0, 7)
	v_13.Parent = Visible_2
	v_12 = Instance.new("Frame")
	v_12.Name = "Track"
	v_12.Position = UDim2.fromOffset(0, 3)
	v_12.Size = UDim2.new(1, 0, 0, 2)
	v_12.BackgroundColor3 = ForgeStyle.OUTLINE
	v_12.BackgroundTransparency = 0.5
	v_12.BorderSizePixel = 0
	v_12.Parent = v_13
	Fill_2 = Instance.new("Frame")
	Fill_2.Name = "Fill"
	Fill_2.Size = UDim2.fromScale(0, 1)
	Fill_2.BackgroundColor3 = BUTTON
	Fill_2.BorderSizePixel = 0
	Fill_2.Parent = v_12
	text_7 = text_8(Visible_2, "Foot", 5, 13, DIM, NUMBERS)
	Objectives.Parent = localPlayer:WaitForChild("PlayerGui")
end

local function playing() --[[ Line: 506 ]]
	--[[
	Upvalues:
		[1] = UIState
		[2] = Shop
		[3] = localPlayer
	--]]
	if not UIState.Playing or (UIState.Forging or (UIState.InDojo or UIState.Reading)) then
		return false
	end

	if UIState.Spectating or (UIState.ImpactFrame or (UIState.DevMenu or (UIState.EditingButtons or Shop.isOpen()))) then
		return false
	end

	if localPlayer:GetAttribute("Duel") ~= nil then
		return false
	end

	local v_14 = localPlayer.Character

	if v_14 then
		v_14 = v_14:FindFirstChildOfClass("Humanoid")
	end

	local flag_7

	if v_14 == nil then
		flag_7 = false
	else
		flag_7 = v_14.Health > 0
	end

	return flag_7
end

local function topEdge() --[[ Line: 526 ]]
	--[[
	Upvalues:
		[1] = GuiService
	--]]
	return GuiService.TopbarInset.Max.Y
end

local function drawTracked() --[[ Line: 532 ]]
	--[[
	Upvalues:
		[1] = QuestTracking
		[2] = stateTableState
		[3] = Id_4
		[4] = amount_2
		[5] = Id_3
		[6] = text
		[7] = t
		[8] = entry
		[9] = WARNING
		[10] = text_2
		[11] = Fill
		[12] = text_3
		[13] = Language
		[14] = DIM
		[15] = Path
		[16] = Quests
		[17] = Lang
		[18] = TEXT
		[19] = Economy
	--]]
	local Count = QuestTracking.current()
	local Pays = stateTableState

	if Pays and (Count == nil or Count.Id ~= Pays.Id) and (Id_4 ~= Pays.Id and QuestTracking.isDone(Pays.Id)) then
		Id_4 = Pays.Id
		amount_2 = os.clock() + 1.6
		Id_3 = Pays
	end

	local label_2 = Id_3
	local label_4

	if os.clock() < amount_2 and label_2 then
		local v_21 = text

		if label_2.Kind == "Path" then
			local label_3 = t("STEP DONE")
		else
			local label_3 = t("QUEST DONE")
		end

		label_4 = entry[v_21]

		if label_4 == nil then
			local v_16 = {}
			entry[v_21] = v_16
		end

		if label_4.Text ~= label_3 then
			label_4.Text = label_3
			v_21.Text = label_3
		end

		v_21 = WARNING
		label_4 = entry[text]

		if label_4 == nil then
			local v_17 = {}
			entry[label_3] = v_17
		end

		if label_4.TextColor3 ~= v_21 then
			label_4.TextColor3 = v_21
			label_3.TextColor3 = v_21
		end

		v_21 = label_2.Text
		label_4 = entry[text_2]

		if label_4 == nil then
			local v_18 = {}
			entry[label_3] = v_18
		end

		if label_4.Text ~= v_21 then
			label_4.Text = v_21
			label_3.Text = v_21
		end

		local flag_8 = UDim2.fromScale(1, 1)
		label_4 = entry[Fill]

		if label_4 == nil then
			local v_19 = {}
			entry[label_3] = v_19
		end

		if label_4.Size ~= flag_8 then
			label_4.Size = flag_8
			label_3.Size = flag_8
		end

		local Pays_2 = label_2.Pays
		label_2 = entry[text_3]

		if label_2 == nil then
			local v_20 = {}
			entry[label_3] = v_20
		end

		if label_2.Text ~= Pays_2 then
			label_2.Text = Pays_2
			label_3.Text = Pays_2
		end

		return true
	end

	if Count == nil then
		stateTableState = nil
		return false
	end

	local label_3 = Language.current()
	local v_21 = DIM
	local flag_9

	if Count.Kind == "Path" then
		label_2 = t("PATH OF THE SWORD  ·  {progress}", {
			["Tracked"] = nil,
			["progress"] = string.format("<font face=\"Merriweather\">%s</font>", t("{count} / {goal}", {
				["fromScale"] = nil,
				["UIListLayout"] = nil,
				["count"] = Count.Quest.Number,
				["goal"] = Path.TOTAL
			}))
		})
		label_4 = Path.describe(Count.Quest, label_3)
		local text_9, size = Path.progressText(Count.Quest, Count.Count, nil, label_3)
	else
		if Count.Kind == "Daily" then
			label_2 = t("DAILY QUEST")
		elseif Count.Kind == "Long" then
			label_2 = Quests.tierName(Count.Quest, Count.Tier or 1, label_3)
		else
			label_2 = t("{event} EVENT", {
				["Quest hidden: click it on the QUESTS page\'s EVENT tab to show it again."] = nil,
				["event"] = Lang.upper(t(Count.Event.Name))
			})

			if Count.Event.Colour then
				v_21 = Count.Event.Colour:Lerp(Color3.new(1, 1, 1), 0.35)
			end
		end

		label_4 = Quests.describe(Count.Quest.Text, Count.Goal, label_3)
		local text_9 = t("{count} / {goal}", {
			["fromScale"] = nil,
			["UIListLayout"] = nil,
			["count"] = Quests.number(Count.Count),
			["goal"] = Quests.number(Count.Goal)
		})
		flag_9 = Count.Count / math.max(Count.Goal, 1)
		local size = math.clamp(flag_9, 0, 1)
	end

	if Count.XP > 0 then
		flag_9 = string.format("<font color=\"#%s\">%s  ·  %s</font>", TEXT:ToHex(), Economy.format(Count.Ryo), t("{xp} XP", {
			["table"] = nil,
			["xp"] = Quests.number(Count.XP)
		}))
	else
		flag_9 = string.format("<font color=\"#%s\">%s</font>", TEXT:ToHex(), Economy.format(Count.Ryo))
	end

	label_3 = entry[text]

	if label_3 == nil then
		local v_22 = {}
		entry[v_2] = v_22
	end

	if label_3.Text ~= label_2 then
		label_3.Text = label_2
		v_2.Text = label_2
	end

	label_2 = entry[text]

	if label_2 == nil then
		local v_23 = {}
		entry[v_2] = v_23
	end

	if label_2.TextColor3 ~= v_21 then
		label_2.TextColor3 = v_21
		v_2.TextColor3 = v_21
	end

	v_21 = entry[text_2]

	if v_21 == nil then
		local v_24 = {}
		entry[v_2] = v_24
	end

	if v_21.Text ~= label_4 then
		v_21.Text = label_4
		v_2.Text = label_4
	end

	local flag_10 = UDim2.fromScale(size, 1)
	local size = entry[Fill]

	if size == nil then
		local v_25 = {}
		entry[v_2] = v_25
	end

	if size.Size ~= flag_10 then
		size.Size = flag_10
		v_2.Size = flag_10
	end

	if text_9 == "" then
		flag_10 = flag_9
	else
		flag_10 = text_9 .. "     " .. flag_9
	end

	local text_9 = entry[text_3]

	if text_9 == nil then
		local v_26 = {}
		entry[v_2] = v_26
	end

	if text_9.Text ~= flag_10 then
		text_9.Text = flag_10
		v_2.Text = flag_10
	end

	if Pays == nil or (Pays.Id ~= Count.Id or (Pays.Text ~= label_4 or Pays.Pays ~= flag_9)) then
		if Pays == nil or Pays.Id ~= Count.Id then
			Id_4 = nil
		end

		stateTableState = {
			["put"] = nil,
			["BackgroundTransparency"] = nil,
			["AutomaticSize"] = nil,
			["RichText"] = nil,
			["Id"] = Count.Id,
			["Kind"] = Count.Kind,
			["Text"] = label_4,
			["Pays"] = flag_9
		}
	end

	return true
end

local function drawEvent() --[[ Line: 599 ]]
	--[[
	Upvalues:
		[1] = capturedVar_u_7
		[2] = QuestTracker
		[3] = UIState
		[4] = capturedVar_u_3
		[5] = entry
		[6] = capturedVar_u_4
		[7] = capturedVar_u_5
	--]]
	local Colour = capturedVar_u_7 or QuestTracker.entry()

	if Colour == nil or UIState.QuestTrackerHidden then
		return false
	end

	local flag_11 = Colour.Colour:Lerp(Color3.new(1, 1, 1), 0.35)
	local v_27 = capturedVar_u_3
	local Header = Colour.Header
	local gui = entry[v_27]

	if gui == nil then
		local v_28 = {}
		entry[v_27] = v_28
	end

	if gui.Text ~= Header then
		gui.Text = Header
		v_27.Text = Header
	end

	v_27 = entry[capturedVar_u_3]

	if v_27 == nil then
		local v_29 = {}
		entry[Header] = v_29
	end

	if v_27.TextColor3 ~= flag_11 then
		v_27.TextColor3 = flag_11
		Header.TextColor3 = flag_11
	end

	v_27 = Colour.Quest
	gui = entry[capturedVar_u_4]

	if gui == nil then
		local v_30 = {}
		entry[Header] = v_30
	end

	if gui.Text ~= v_27 then
		gui.Text = v_27
		Header.Text = v_27
	end

	v_27 = Colour.Where
	local text_10 = entry[capturedVar_u_5]

	if text_10 == nil then
		local v_31 = {}
		entry[Header] = v_31
	end

	if text_10.Text ~= v_27 then
		text_10.Text = v_27
		Header.Text = v_27
	end

	v_27 = entry[capturedVar_u_5]

	if v_27 == nil then
		local v_32 = {}
		entry[Header] = v_32
	end

	if v_27.TextColor3 ~= flag_11 then
		v_27.TextColor3 = flag_11
		Header.TextColor3 = flag_11
	end

	return true
end

local function drawStory() --[[ Line: 614 ]]
	--[[
	Upvalues:
		[1] = QuestTracking
		[2] = state_table
		[3] = Id_2
		[4] = amount
		[5] = Id
		[6] = text_4
		[7] = t
		[8] = entry
		[9] = WARNING
		[10] = text_6
		[11] = Fill_2
		[12] = text_7
		[13] = TEXT
		[14] = Economy
		[15] = text_5
	--]]
	local Count_2 = QuestTracking.story()
	local Id_5 = state_table

	if Id_5 and (Count_2 == nil or Count_2.Id ~= Id_5.Id) and (Id_2 ~= Id_5.Id and QuestTracking.isDone(Id_5.Id)) then
		Id_2 = Id_5.Id
		amount = os.clock() + 1.6
		Id = Id_5
	end

	local gui_2 = Id

	if os.clock() < amount and gui_2 then
		local v_39 = text_4
		local label_5 = t("STEP DONE")
		local label_6 = entry[v_39]

		if label_6 == nil then
			local v_34 = {}
			entry[v_39] = v_34
		end

		if label_6.Text ~= label_5 then
			label_6.Text = label_5
			v_39.Text = label_5
		end

		v_39 = WARNING
		label_6 = entry[text_4]

		if label_6 == nil then
			local v_35 = {}
			entry[label_5] = v_35
		end

		if label_6.TextColor3 ~= v_39 then
			label_6.TextColor3 = v_39
			label_5.TextColor3 = v_39
		end

		v_39 = gui_2.Text
		label_6 = entry[text_6]

		if label_6 == nil then
			local v_36 = {}
			entry[label_5] = v_36
		end

		if label_6.Text ~= v_39 then
			label_6.Text = v_39
			label_5.Text = v_39
		end

		local flag_12 = UDim2.fromScale(1, 1)
		label_6 = entry[Fill_2]

		if label_6 == nil then
			local v_37 = {}
			entry[label_5] = v_37
		end

		if label_6.Size ~= flag_12 then
			label_6.Size = flag_12
			label_5.Size = flag_12
		end

		local Pays_3 = gui_2.Pays
		gui_2 = entry[text_7]

		if gui_2 == nil then
			local v_38 = {}
			entry[label_5] = v_38
		end

		if gui_2.Text ~= Pays_3 then
			gui_2.Text = Pays_3
			label_5.Text = Pays_3
		end

		return true
	end

	if Count_2 == nil then
		state_table = nil
		return false
	end

	local label_5 = string.format("<font face=\"Merriweather\">%s</font>", t("{count} / {goal}", {
		["Parent"] = nil,
		["text"] = nil,
		["count"] = Count_2.Tier or 1,
		["goal"] = Count_2.Goal
	}))
	local v_39 = t(Count_2.Quest.Text)
	gui_2 = string.format("<font color=\"#%s\">%s</font>", TEXT:ToHex(), Economy.format(Count_2.Ryo))
	local label_6 = text_4
	local label_7 = t("STORY QUEST")
	local label_8 = entry[label_6]

	if label_8 == nil then
		local v_40 = {}
		entry[label_6] = v_40
	end

	if label_8.Text ~= label_7 then
		label_8.Text = label_7
		label_6.Text = label_7
	end

	label_7 = text_4
	label_6 = TEXT
	label_8 = entry[label_7]

	if label_8 == nil then
		local v_41 = {}
		entry[label_7] = v_41
	end

	if label_8.TextColor3 ~= label_6 then
		label_8.TextColor3 = label_6
		label_7.TextColor3 = label_6
	end

	label_7 = text_5
	label_6 = t("{name}  ·  {progress}", {
		["hide"] = nil,
		["Kind"] = nil,
		["name"] = t(Count_2.Event.Name),
		["progress"] = label_5
	})
	label_5 = entry[label_7]

	if label_5 == nil then
		local v_42 = {}
		entry[label_7] = v_42
	end

	if label_5.Text ~= label_6 then
		label_5.Text = label_6
		label_7.Text = label_6
	end

	label_7 = text_6
	label_6 = entry[label_7]

	if label_6 == nil then
		local v_43 = {}
		entry[label_7] = v_43
	end

	if label_6.Text ~= v_39 then
		label_6.Text = v_39
		label_7.Text = v_39
	end

	label_7 = Fill_2
	local v_44 = Count_2.Count / math.max(Count_2.Goal, 1)
	local flag_13 = UDim2.fromScale(math.clamp(v_44, 0, 1), 1)
	local size_2 = entry[label_7]

	if size_2 == nil then
		local v_45 = {}
		entry[label_7] = v_45
	end

	if size_2.Size ~= flag_13 then
		size_2.Size = flag_13
		label_7.Size = flag_13
	end

	label_7 = entry[text_7]

	if label_7 == nil then
		local v_46 = {}
		entry[flag_13] = v_46
	end

	if label_7.Text ~= gui_2 then
		label_7.Text = gui_2
		flag_13.Text = gui_2
	end

	if Id_5 == nil or (Id_5.Id ~= Count_2.Id or Id_5.Text ~= v_39) then
		if Id_5 == nil or Id_5.Id ~= Count_2.Id then
			Id_2 = nil
		end

		state_table = {
			["put"] = nil,
			["hideQuest"] = "Story",
			["UDim2"] = nil,
			["TextSize"] = nil,
			["Id"] = Count_2.Id,
			["Text"] = v_39,
			["Pays"] = gui_2
		}
	end

	return true
end

local function middleOf(Button) --[[ Line: 654 ]]
	return Button.Button.AbsolutePosition + Button.Button.AbsoluteSize / 2
end

local function onTouchStarted(position) --[[ Line: 663 ]]
	--[[
	Upvalues:
		[1] = stateTableData
		[2] = InputMode
		[3] = List
		[4] = TrackedTable
		[5] = localPlayer
		[6] = v_u_6
		[7] = flag
	--]]
	if stateTableData or not (InputMode.isTouch() and List.Visible) then
		return
	end

	local vector2_2 = Vector2.new(position.Position.X, position.Position.Y)

	if vector2_2.Y < 0 then
		return
	end

	local Magnitude = 22
	local index_2 = nil

	for index_3, collection in TrackedTable do
		local Magnitude_2 = (vector2_2 - (collection.Button.AbsolutePosition + collection.Button.AbsoluteSize / 2)).Magnitude

		if not collection.Shown or Magnitude_2 > Magnitude then
			continue
		end

		index_2 = index_3
		Magnitude = Magnitude_2
	end

	if index_2 == nil then
		return
	end

	local gui_3 = localPlayer:FindFirstChildOfClass("PlayerGui")
	local flag_14, collection_5 = pcall(function() --[[ Line: 683 ]]
		--[[
		Upvalues:
			[1] = gui_3
			[2] = vector2_2
		--]]
		return gui_3:GetGuiObjectsAtPosition(vector2_2.X, vector2_2.Y)
	end)

	if flag_14 and type(collection_5) == "table" then
		for index_4, collection_2 in collection_5 do
			if not collection_2:IsA("GuiButton") then
				continue
			end

			if collection_2 ~= TrackedTable[index_2].Button then
				return
			end

			break
		end
	end

	if v_u_6 ~= index_2 then
		flag = 0
	end

	stateTableData = {
		["fromScale"] = nil,
		["UIListLayout"] = nil,
		["Which"] = index_2,
		["Input"] = position
	}
	v_u_6 = index_2
	TrackedTable[index_2].Light(true)
end

local function drawRing() --[[ Line: 706 ]]
	--[[
	Upvalues:
		[1] = TrackedTable
		[2] = v_u_6
		[3] = flag
		[4] = entry
	--]]
	for index_5, collection_3 in TrackedTable do
		local v_48

		if index_5 == v_u_6 and flag > 0 then
			v_48 = collection_3.Shown
		else
			v_48 = false
		end

		local Visible_3 = entry[collection_3.Ring]

		if Visible_3 == nil then
			local v_49 = {}
			entry[gui_4] = v_49
		end

		if Visible_3.Visible ~= v_48 then
			Visible_3.Visible = v_48
			gui_4.Visible = v_48
		end

		if not v_48 then
			continue
		end

		for index_6, entry_3 in collection_3.Cuts.Right do
			v_48 = flag
			local flag_15 = math.min(v_48, 0.5) * 360
			v_48 = entry[entry_3]

			if v_48 == nil then
				local v_50 = {}
				entry[entry_3] = v_50
			end

			if v_48.Rotation == flag_15 then
				continue
			end

			v_48.Rotation = flag_15
			entry_3.Rotation = flag_15
		end

		for index_7, entry_4 in collection_3.Cuts.Left do
			local gui_4 = flag
			v_48 = math.max(gui_4, 0.5) * 360
			gui_4 = entry[entry_4]

			if gui_4 == nil then
				local v_51 = {}
				entry[entry_4] = v_51
			end

			if gui_4.Rotation == v_48 then
				continue
			end

			gui_4.Rotation = v_48
			entry_4.Rotation = v_48
		end
	end
end

local function stepHold(value: number) --[[ Line: 723 ]]
	--[[
	Upvalues:
		[1] = flag_2
		[2] = v_u_6
		[3] = flag
		[4] = stateTableData
		[5] = TrackedTable
		[6] = InputMode
		[7] = Sounds
		[8] = SwordConfig
		[9] = hideQuest
		[10] = drawRing
	--]]
	local v_52

	if flag_2 and v_u_6 then
		flag = flag_2
	elseif stateTableData then
		local Button_2 = TrackedTable[stateTableData.Which]
		local Input = stateTableData.Input
		local UserInputState = Input.UserInputState
		local Magnitude_3 = (Vector2.new(Input.Position.X, Input.Position.Y) - (Button_2.Button.AbsolutePosition + Button_2.Button.AbsoluteSize / 2)).Magnitude

		if UserInputState == Enum.UserInputState.End or (UserInputState == Enum.UserInputState.Cancel or (Magnitude_3 > 34 or not (Button_2.Shown and InputMode.isTouch()))) then
			stateTableData = nil
			Button_2.Light(false)
		else
			local v_53 = flag + value / 0.6
			flag = math.min(v_53, 1)

			if flag >= 1 then
				stateTableData = nil
				v_u_6 = nil
				flag = 0
				Sounds.flat(SwordConfig.Sounds.UIClick, SwordConfig.Sounds.UIVolume, 0.05)
				hideQuest(v_52)
			end
		end
	end

	if stateTableData == nil and (v_u_6 and not flag_2) then
		v_52 = flag - value / 0.2
		flag = math.max(v_52, 0)

		if flag <= 0 then
			v_u_6 = nil
		end
	end

	drawRing()
end

local function letGo() --[[ Line: 754 ]]
	--[[
	Upvalues:
		[1] = stateTableData
		[2] = TrackedTable
		[3] = v_u_6
		[4] = flag
		[5] = entry
	--]]
	if stateTableData then
		TrackedTable[stateTableData.Which].Light(false)
	end

	stateTableData = nil
	v_u_6 = nil
	flag = 0

	for index_8, collection_4 in TrackedTable do
		local Visible_4 = entry[collection_4.Ring]

		if Visible_4 == nil then
			local v_54 = {}
			entry[v_3] = v_54
		end

		if Visible_4.Visible == false then
			continue
		end

		Visible_4.Visible = false
		v_3.Visible = false
	end
end

local function update(param_13: number) --[[ Line: 764 ]]
	--[[
	Upvalues:
		[1] = UIState
		[2] = Shop
		[3] = InputMode
		[4] = playing
		[5] = List
		[6] = entry
		[7] = letGo
		[8] = drawTracked
		[9] = QuestTracking
		[10] = drawEvent
		[11] = drawStory
		[12] = Visible
		[13] = capturedVar_u_2
		[14] = Visible_2
		[15] = Divider
		[16] = TrackedTable
		[17] = ScreenScale
		[18] = GuiService
		[19] = stepHold
	--]]
	local flag_16 = UIState.Playing and (UIState.MenuOpen and not Shop.isOpen())

	if flag_16 then
		flag_16 = not InputMode.isTouch()
	end

	local ChatOpen = UIState.ChatOpen

	if ChatOpen then
		ChatOpen = InputMode.isTouch()
	end

	local vector2_3

	if flag_16 or not UIState.MenuOpen and (playing() and not ChatOpen) then
		ChatOpen = drawTracked()

		if ChatOpen then
			local v_55 = not QuestTracking.hidden()
		end

		vector2_3 = drawEvent()
		local gui_5 = drawStory()

		if gui_5 then
			gui_5 = not QuestTracking.storyHidden()
		end

		local v_56 = Visible
		local gui_6 = entry[v_56]

		if gui_6 == nil then
			local v_57 = {}
			entry[v_56] = v_57
		end

		if gui_6.Visible ~= ChatOpen then
			gui_6.Visible = ChatOpen
			v_56.Visible = ChatOpen
		end

		v_56 = capturedVar_u_2
		gui_6 = entry[v_56]

		if gui_6 == nil then
			local v_58 = {}
			entry[v_56] = v_58
		end

		if gui_6.Visible ~= vector2_3 then
			gui_6.Visible = vector2_3
			v_56.Visible = vector2_3
		end

		v_56 = Visible_2
		gui_6 = entry[v_56]

		if gui_6 == nil then
			local v_59 = {}
			entry[v_56] = v_59
		end

		if gui_6.Visible ~= gui_5 then
			gui_6.Visible = gui_5
			v_56.Visible = gui_5
		end

		v_56 = Divider

		if gui_5 then
			local ChatOpen_2 = ChatOpen or vector2_3
		else
			gui_6 = gui_5
		end

		local gui_7 = entry[v_56]

		if gui_7 == nil then
			local v_60 = {}
			entry[v_56] = v_60
		end

		if gui_7.Visible ~= gui_6 then
			gui_7.Visible = gui_6
			v_56.Visible = gui_6
		end

		v_56 = ChatOpen or (vector2_3 or gui_5)
		gui_7 = entry[List]

		if gui_7 == nil then
			local v_61 = {}
			entry[gui_6] = v_61
		end

		if gui_7.Visible ~= v_56 then
			gui_7.Visible = v_56
			gui_6.Visible = v_56
		end

		TrackedTable.Tracked.Shown = ChatOpen
		TrackedTable.Event.Shown = vector2_3
		TrackedTable.Story.Shown = gui_5
		gui_5 = InputMode.isTouch()
		local flag_17 = UDim2.fromOffset(gui_5 and 220 or 250, 0)
		gui_5 = entry[List]

		if gui_5 == nil then
			local v_62 = {}
			entry[vector2_3] = v_62
		end

		if gui_5.Size ~= flag_17 then
			gui_5.Size = flag_17
			vector2_3.Size = flag_17
		end

		if flag_16 then
			vector2_3 = Vector2.new(1, 0)
			local gui_8 = entry[List]

			if gui_8 == nil then
				local v_63 = {}
				entry[flag_16] = v_63
			end

			if gui_8.AnchorPoint ~= vector2_3 then
				gui_8.AnchorPoint = vector2_3
				flag_16.AnchorPoint = vector2_3
			end

			local uDim2 = UDim2.new(1, -236, 0, 74)
			gui_8 = entry[List]

			if gui_8 == nil then
				local v_64 = {}
				entry[vector2_3] = v_64
			end

			if gui_8.Position ~= uDim2 then
				gui_8.Position = uDim2
				vector2_3.Position = uDim2
			end
		else
			vector2_3 = ScreenScale.get()
			local value_2 = math.max(vector2_3, 0.01)
			local zero = Vector2.zero
			gui_5 = entry[List]

			if gui_5 == nil then
				local v_65 = {}
				entry[vector2_3] = v_65
			end

			if gui_5.AnchorPoint ~= zero then
				gui_5.AnchorPoint = zero
				vector2_3.AnchorPoint = zero
			end

			local v_66 = GuiService.TopbarInset.Max.Y / value_2 + 6
			local flag_18 = UDim2.fromOffset(8, (math.round(v_66)))
			local position_2 = entry[List]

			if position_2 == nil then
				local v_67 = {}
				entry[vector2_3] = v_67
			end

			if position_2.Position ~= flag_18 then
				position_2.Position = flag_18
				vector2_3.Position = flag_18
			end
		end

		stepHold(param_13)
	else
		local Visible_5 = entry[List]

		if Visible_5 == nil then
			local v_68 = {}
			entry[vector2_3] = v_68
		end

		if Visible_5.Visible ~= false then
			Visible_5.Visible = false
			vector2_3.Visible = false
		end

		letGo()
	end
end

local function studioState() --[[ Line: 798 ]]
	--[[
	Upvalues:
		[1] = TrackedTable
		[2] = List
		[3] = QuestTracking
		[4] = InputMode
		[5] = Visible
		[6] = text
		[7] = text_2
		[8] = text_3
		[9] = UIState
		[10] = Visible_2
		[11] = Divider
		[12] = text_4
		[13] = text_5
		[14] = text_6
		[15] = text_7
		[16] = stateTableData
		[17] = v_u_6
		[18] = flag
		[19] = flag_2
	--]]
	local function xState(param_14: string) --[[ Line: 799 ]]
		--[[
		Upvalues:
			[1] = TrackedTable
			[2] = List
		--]]
		local Button_3 = TrackedTable[param_14]
		local X = Button_3.Button.AbsolutePosition + Button_3.Button.AbsoluteSize / 2
		local state_table_2 = {
			["TextLabel"] = nil,
			["Name"] = nil,
			["LayoutOrder"] = nil,
			["BackgroundTransparency"] = nil,
			["UDim2"] = nil
		}
		local v_69 = Button_3.Shown

		if v_69 then
			v_69 = List.Visible
		end

		state_table_2.Shown = v_69
		state_table_2.X = X.X
		state_table_2.Y = X.Y
		state_table_2.Size = Button_3.Button.AbsoluteSize.X
		state_table_2.Quiet = Button_3.Button:GetAttribute("Quiet") == true
		return state_table_2
	end

	local Kind = QuestTracking.current()
	local state_table_3 = {
		["put"] = nil,
		["Instance"] = nil,
		["new"] = nil,
		["TextLabel"] = nil,
		["Name"] = nil,
		["LayoutOrder"] = nil,
		["BackgroundTransparency"] = nil,
		["UDim2"] = nil,
		["Size"] = nil,
		["Enum"] = nil,
		["AutomaticSize"] = nil,
		["Shown"] = List.Visible,
		["Touch"] = InputMode.isTouch()
	}
	local state_table_4 = {
		["TextColor3"] = nil,
		["TextWrapped"] = nil,
		["RichText"] = nil,
		["put"] = nil,
		["TextXAlignment"] = nil,
		["Left"] = nil,
		["Parent"] = nil
	}
	local Id_6

	if Kind then
		Id_6 = Kind.Id
	else
		Id_6 = nil
	end

	state_table_4.Id = Id_6
	local Kind_2

	if Kind then
		Kind_2 = Kind.Kind
	else
		Kind_2 = nil
	end

	state_table_4.Kind = Kind_2
	state_table_4.Hidden = QuestTracking.hidden()
	local Visible_6 = Visible.Visible

	if Visible_6 then
		Visible_6 = List.Visible
	end

	state_table_4.Shown = Visible_6
	state_table_4.Kicker = text.Text
	state_table_4.Text = text_2.Text
	state_table_4.Foot = text_3.Text
	state_table_3.Tracked = state_table_4
	state_table_3.EventHidden = UIState.QuestTrackerHidden
	local state_table_5 = {
		["TextColor3"] = nil,
		["RichText"] = nil,
		["put"] = nil,
		["UIListLayout"] = nil,
		["TextXAlignment"] = nil,
		["UDim"] = nil,
		["Left"] = nil,
		["Parent"] = nil
	}
	local Id_7 = QuestTracking.story()
	local Id_8

	if Id_7 then
		Id_8 = Id_7.Id
	else
		Id_8 = nil
	end

	state_table_5.Id = Id_8
	state_table_5.Hidden = QuestTracking.storyHidden()
	local Visible_7 = Visible_2.Visible

	if Visible_7 then
		Visible_7 = List.Visible
	end

	state_table_5.Shown = Visible_7
	local Visible_8 = Divider.Visible

	if Visible_8 then
		Visible_8 = List.Visible
	end

	state_table_5.Divider = Visible_8
	state_table_5.Kicker = text_4.Text
	state_table_5.Line = text_5.Text
	state_table_5.Text = text_6.Text
	state_table_5.Foot = text_7.Text
	state_table_3.Story = state_table_5
	state_table_3.Xs = {
		["new"] = nil,
		["Light"] = nil,
		["Name"] = nil,
		["Tracked"] = xState("Tracked"),
		["Event"] = xState("Event"),
		["Story"] = xState("Story")
	}
	local Which

	if stateTableData then
		Which = stateTableData.Which
	else
		Which = nil
	end

	state_table_3.Holding = Which
	state_table_3.Ring = v_u_6
	state_table_3.Fill = flag
	state_table_3.RingShown = TrackedTable.Tracked.Ring.Visible or (TrackedTable.Event.Ring.Visible or TrackedTable.Story.Ring.Visible)
	state_table_3.Pinned = flag_2
	return state_table_3
end

local function start() --[[ Line: 840 ]]
	--[[
	Upvalues:
		[1] = build
		[2] = UserInputService
		[3] = onTouchStarted
		[4] = InputMode
		[5] = TrackedTable
		[6] = RunService
		[7] = update
		[8] = hideQuest
		[9] = QuestTracking
		[10] = UIState
		[11] = flag_2
		[12] = v_u_6
		[13] = capturedVar_u_7
		[14] = studioState
		[15] = ReplicatedStorage
	--]]
	build()
	UserInputService.TouchStarted:Connect(onTouchStarted)
	InputMode.changed(function(param_15: boolean) --[[ Line: 843 ]]
		--[[
		Upvalues:
			[1] = TrackedTable
		--]]
		for index_9, Tracked in TrackedTable do
			Tracked.Button:SetAttribute("Quiet", param_15)
			Tracked.Light(false)
		end
	end)
	RunService.RenderStepped:Connect(update)

	if RunService:IsStudio() then
		local StudioObjectivesInput = Instance.new("BindableFunction")
		StudioObjectivesInput.Name = "StudioObjectivesInput"
		local position_3 = nil

		local function OnInvoke(self: string?, flag_19, flag_20, param_16) --[[ Line: 855 ]]
			--[[
			Upvalues:
				[1] = TrackedTable
				[2] = position_3
				[3] = onTouchStarted
				[4] = InputMode
				[5] = hideQuest
				[6] = QuestTracking
				[7] = UIState
				[8] = flag_2
				[9] = v_u_6
				[10] = capturedVar_u_7
				[11] = studioState
			--]]
			local param_17

			if self == "Touch" then
				local v_70, param_18

				if flag_19 == "Began" or (flag_19 == "Tracked" or (flag_19 == "Event" or flag_19 == "Story")) then
					local vector2_4 = Vector2.new(flag_20 or 0, param_16 or 0)

					if flag_19 == "Tracked" or (flag_19 == "Event" or flag_19 == "Story") then
						v_70 = TrackedTable[flag_19]
						local v_71 = v_70.Button.AbsolutePosition + v_70.Button.AbsoluteSize / 2
					end

					v_70 = {
						["FontFace"] = nil,
						["TextSize"] = nil
					}
					v_70.Position = Vector3.new(vector2_4.X, vector2_4.Y, 0)
					v_70.UserInputState = Enum.UserInputState.Begin
					onTouchStarted(v_70)
				elseif position_3 then
					v_70 = position_3
					param_17 = flag_20 or position_3.Position.X
					param_18 = param_16 or position_3.Position.Y
					v_70.Position = Vector3.new(param_17, param_18, 0)

					if flag_19 == "Ended" then
						position_3.UserInputState = Enum.UserInputState.End
						position_3 = nil
					else
						position_3.UserInputState = Enum.UserInputState.Change
					end
				end
			elseif self == "Click" and (flag_19 == "Tracked" or (flag_19 == "Event" or flag_19 == "Story")) then
				if not InputMode.isTouch() then
					hideQuest(flag_19)
				end
			elseif self == "Show" then
				QuestTracking.show()
				QuestTracking.showStory()
				UIState.QuestTrackerHidden = false
			elseif self == "Pin" then
				if type(flag_19) == "number" then
					param_17 = math.clamp(flag_19, 0, 1)
				else
					param_17 = nil
				end

				if param_17 and (flag_20 == "Tracked" or (flag_20 == "Event" or flag_20 == "Story")) then
					v_u_6 = flag_20
				end
			elseif self == "FakeEvent" then
				capturedVar_u_7 = flag_19 and {
					["Quest hidden: click it on the QUESTS page\'s EVENT tab to show it again."] = "HALLOWEEN EVENT",
					["Ring"] = "Defeat the pumpkin samurai",
					["AnchorPoint"] = "Through the mist  ·  85 m",
					["Position"] = nil,
					["Colour"] = Color3.fromRGB(150, 70, 235)
				} or nil
			end

			return studioState()
		end
		StudioObjectivesInput.OnInvoke = OnInvoke

		StudioObjectivesInput.Parent = ReplicatedStorage
	end
end
v_1.start = start

return v_1
