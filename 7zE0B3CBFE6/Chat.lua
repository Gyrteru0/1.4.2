-- [[ game.StarterPlayer.StarterPlayerScripts.Client.Chat ]]
-- Decompiled with x2125.xyz
local GuiService = game:GetService("GuiService")
local Players = game:GetService("Players")
local ReplicatedStorage = game:GetService("ReplicatedStorage")
local RunService = game:GetService("RunService")
local StarterGui = game:GetService("StarterGui")
local TextChatService = game:GetService("TextChatService")
local UserInputService = game:GetService("UserInputService")
local Shared = ReplicatedStorage:WaitForChild("Shared")
local Lang = require(Shared.Lang)
local Names = require(Shared.Names)
local EmojiList = require(script.Parent.EmojiList)
local InputMode = require(script.Parent.InputMode)
local Language = require(script.Parent.Language)
local NameStyle = require(script.Parent.NameStyle)
local NewDots = require(script.Parent.NewDots)
local ScreenScale = require(script.Parent.ScreenScale)
local UIState = require(script.Parent.UIState)
local mark = Lang.mark
local t = Language.t
local localPlayer = Players.LocalPlayer
local color = Color3.fromRGB(24, 22, 20)
local color_2 = Color3.fromRGB(240, 236, 226)
local color_3 = Color3.fromRGB(176, 170, 160)
local color_4 = Color3.fromRGB(226, 120, 120)
local font = Font.new("rbxasset://fonts/families/GothamSSm.json", Enum.FontWeight.Medium)
local font_2 = Font.new("rbxasset://fonts/families/GothamSSm.json", Enum.FontWeight.Bold)
local state_table = {
	["pcall"] = false,
	["sub"] = 16,
	["TextChannels"] = 12,
	["RBXGeneral"] = 360,
	["IsA"] = 15,
	["channelNamed"] = 20,
	["RBXWhisper:"] = 6,
	["%d+"] = 20,
	["UserId"] = 13,
	["Team"] = 26,
	["TeamColor"] = 13,
	["Color"] = 4
}
local stateTableState = {
	["pcall"] = true,
	["sub"] = 4,
	["ChatNameColours"] = 4,
	["RBXGeneral"] = 330,
	["IsA"] = 13,
	["channelNamed"] = 18,
	["RBXWhisper:"] = 6,
	["%d+"] = 22,
	["UserId"] = 12,
	["Team"] = 28,
	["TeamColor"] = 12,
	["Color"] = 3
}
local color_5 = Color3.fromRGB(30, 28, 26)
local toggleTable = {}
local Chat = nil
local v_u_1 = nil
local Window = nil
local Panel = nil
local Tabs = nil
local List = nil
local Hide = nil
local Lines = nil
local Input = nil
local v_u_2 = nil
local Hint = nil
local collection = {}
local Unread = nil
local Channel = nil
local flag = nil
local flag_2 = nil
local collectionTable = {}
local v_u_3 = nil
local text = "Local"
local param = nil
local People = nil
local Nobody = nil
local Back = nil
local collectionState = {}
local Remotes = nil
local stateTableData = nil
local amount = 0
local flag_3 = false
local flag_4 = false
local amount_2 = (-1 / 0)
local value = -1
local flag_5 = true
local uiStyle = nil
local amount_3 = 0
local entry = {}
local param_2 = true
local Touch = nil
local flag_6 = false
local flag_7 = false
local entryTable = {}
local flag_8 = false
local Emoji = nil
local collectionData = {}
local flagTable = {}
local index = 1
local flag_9 = nil
local flag_74 = nil
local flag_75 = nil

local function touchLayout() --[[ Line: 347 ]]
	--[[
	Upvalues:
		[1] = flag_4
		[2] = flag_6
		[3] = InputMode
	--]]
	if flag_4 then
		return flag_6
	else
		return InputMode.isTouch()
	end
end

local stateTableTable = nil
local entryState = {}

local function sizes() --[[ Line: 360 ]]
	--[[
	Upvalues:
		[1] = flag_4
		[2] = flag_6
		[3] = InputMode
		[4] = stateTableState
		[5] = state_table
		[6] = UIState
		[7] = stateTableTable
		[8] = entryState
	--]]
	local v_4

	if flag_4 then
		v_4 = flag_6
	else
		v_4 = InputMode.isTouch()
	end

	if v_4 then
		v_4 = stateTableState
	else
		v_4 = state_table
	end

	local value_2 = tonumber(UIState.Settings.ChatSize) or 1
	local value_3 = tonumber(UIState.Settings.ChatTextSize) or 1

	if stateTableTable == nil or (entryState[1] ~= v_4 or (entryState[2] ~= value_2 or entryState[3] ~= value_3)) then
		local value_4 = v_4.Text * value_3
		local value_5 = math.round(value_4)
		value_4 = math.max(8, value_5)
		value_5 = value_4 * 1.2
		local value_6 = math.round(value_5) + 2
		local state_table_2 = {
			["Width"] = nil,
			["Line"] = nil,
			["Lines"] = nil,
			["Tabs"] = nil,
			["TabText"] = nil,
			["Text"] = nil,
			["Input"] = nil,
			["Hint"] = nil,
			["Gap"] = nil,
			["floor"] = nil,
			["sizes"] = nil,
			["put"] = nil,
			["string"] = nil,
			["Touch"] = v_4.Touch,
			["Left"] = v_4.Left,
			["Bottom"] = v_4.Bottom,
			["Top"] = v_4.Top
		}
		local v_5 = v_4.Width * value_2
		state_table_2.Width = math.round(v_5)
		state_table_2.Text = value_4
		state_table_2.Line = value_6
		value_4 = v_4.Line * v_4.Lines * value_2 / value_6 + 0.001
		value_6 = math.floor(value_4)
		state_table_2.Lines = math.max(2, value_6)
		value_6 = v_4.Tabs * value_3
		state_table_2.Tabs = math.round(value_6)
		value_6 = v_4.TabText * value_3
		value_4 = math.round(value_6)
		state_table_2.TabText = math.max(8, value_4)
		value_4 = v_4.Input * value_3
		state_table_2.Input = math.round(value_4)
		value_4 = v_4.Hint * value_3
		value_6 = math.round(value_4)
		state_table_2.Hint = math.max(8, value_6)
		state_table_2.Gap = v_4.Gap
		stateTableTable = state_table_2
		entryState = { v_4, value_2, value_3 }
	end

	return stateTableTable
end

local function put(param_3: userdata, flag_10: string, flag_11) --[[ Line: 388 ]]
	--[[
	Upvalues:
		[1] = entryTable
	--]]
	local entryData = entryTable[param_3]

	if entryData == nil then
		local v_6 = {}
		entryTable[param_3] = v_6
	end

	if entryData[flag_10] ~= flag_11 then
		entryData[flag_10] = flag_11
		param_3[flag_10] = flag_11
	end
end

local function escape(param_4: string) --[[ Line: 400 ]]
	return string.gsub(string.gsub(string.gsub(param_4, "&", "&amp;"), "<", "&lt;"), ">", "&gt;")
end

local function plain(param_5: string) --[[ Line: 406 ]]
	local v_7 = string.gsub(param_5, "&lt;", "<")
	local v_8 = string.gsub(v_7, "&gt;", ">")
	v_7 = string.gsub(v_8, "&quot;", "\"")
	v_8 = string.gsub(v_7, "&apos;", "\'")
	v_7 = string.gsub(v_8, "&amp;", "&")
	return string.gsub(string.gsub(string.gsub(v_7, "&", "&amp;"), "<", "&lt;"), ">", "&gt;")
end

local function fitted(flag_12: string) --[[ Line: 417 ]]
	if #flag_12 <= 200 then
		return flag_12
	end

	local function flag_13() --[[ Line: 422 ]]
		--[[
		Upvalues:
			[1] = flag_12
			[2] = entry_3
		--]]
		for index_2, entry_2 in utf8.graphemes(flag_12) do
			if entry_2 > 200 then
				break
			end

			entry_3 = entry_2
		end
	end

	if not pcall(flag_13) then
		local entry_3 = 200
		local v_9 = entry_3 + 1
		local v_10 = string.byte(flag_12, v_9)

		while entry_3 > 0 and (v_10 and (v_10 >= 128 and v_10 < 192)) do
			entry_3 = entry_3 - 1
			local v_11 = entry_3 + 1
			v_10 = string.byte(flag_12, v_11)
		end
	end

	return string.sub(flag_12, 1, 0)
end

local function general() --[[ Line: 442 ]]
	--[[
	Upvalues:
		[1] = TextChatService
	--]]
	local v_12 = TextChatService:FindFirstChild("TextChannels")

	if v_12 then
		v_12 = v_12:FindFirstChild("RBXGeneral")
	end

	if v_12 and v_12:IsA("TextChannel") then
		return v_12
	else
		return nil
	end
end

local function channelNamed(param_6: string) --[[ Line: 448 ]]
	--[[
	Upvalues:
		[1] = TextChatService
	--]]
	local TextChannels = TextChatService:FindFirstChild("TextChannels")

	if TextChannels then
		TextChannels = TextChannels:FindFirstChild(param_6)
	end

	if TextChannels and TextChannels:IsA("TextChannel") then
		return TextChannels
	else
		return nil
	end
end

local function otherIn(param_7: string) --[[ Line: 457 ]]
	--[[
	Upvalues:
		[1] = localPlayer
	--]]
	local flag_14 = string.sub(param_7, 1, 10) == "AkayukiDM:" and "AkayukiDM:" or (string.sub(param_7, 1, 11) == "RBXWhisper:" and "RBXWhisper:" or nil)

	if flag_14 == nil then
		return nil
	else
		local gmatch = string.gmatch
		local v_13 = #flag_14 + 1
		local flag_15 = nil

		for index_3 in gmatch(string.sub(param_7, v_13), "%d+") do
			local flag_16 = tonumber(index_3)

			if flag_16 == localPlayer.UserId then
				flag_14 = true
			elseif flag_16 then
				flag_15 = flag_16
			end
		end

		if false then
			return flag_15
		else
			return nil
		end
	end
end

local entry_4 = {
	Color3.new(0.9921568627450981, 0.1607843137254902, 0.2627450980392157),
	Color3.new(0.00392156862745098, 0.6352941176470588, 1),
	Color3.new(0.00784313725490196, 0.7215686274509804, 0.3411764705882353),
	BrickColor.new("Bright violet").Color,
	BrickColor.new("Bright orange").Color,
	BrickColor.new("Bright yellow").Color,
	BrickColor.new("Light reddish violet").Color,
	BrickColor.new("Brick yellow").Color
}

local function robloxColour(TeamColor: userdata) --[[ Line: 489 ]]
	--[[
	Upvalues:
		[1] = entry_4
	--]]
	if TeamColor.Team and not TeamColor.Neutral then
		return TeamColor.TeamColor.Color
	end

	local Name_2 = TeamColor.Name

	for index_4 = 1, #Name_2 do
		local value_7 = string.byte(Name_2, index_4)
		local value_8 = #Name_2 - index_4 + 1

		if #Name_2 % 2 == 1 then
			value_8 = value_8 - 1
		end

		if value_8 % 4 >= 2 then
			value_7 = -value_7
		end

		local value_9 = value_9 + value_7
	end

	return entry_4[0 % #entry_4 + 1]
end

local function nameOf(param_8: number, param_9: string?) --[[ Line: 512 ]]
	--[[
	Upvalues:
		[1] = Players
		[2] = UIState
		[3] = NameStyle
		[4] = robloxColour
		[5] = Names
	--]]
	local flag_17 = Players:GetPlayerByUserId(param_8)

	if not flag_17 then
		return param_9 or "?", Names.PLAIN
	end

	if UIState.Settings.ChatNameColours == "Roblox" then
		return NameStyle.of(flag_17), robloxColour(flag_17)
	end

	local Family = flag_17:GetAttribute("Family")
	local v_14 = NameStyle.of(flag_17)

	if type(Family) ~= "string" or Family == "" then
		Family = nil
	end

	return v_14, Names.colourOf(Family)
end

local function lineText(param_10: number, param_11: string) --[[ Line: 525 ]]
	--[[
	Upvalues:
		[1] = nameOf
	--]]
	local v_15, v_16 = nameOf(param_10, nil)
	return string.format("<b><font color=\"#%s\">%s</font></b>:  %s", v_16:ToHex(), string.gsub(string.gsub(string.gsub(v_15, "&", "&amp;"), "<", "&lt;"), ">", "&gt;"), param_11)
end

local function tabTitle(Key) --[[ Line: 530 ]]
	--[[
	Upvalues:
		[1] = t
	--]]
	if Key.Key == "Local" then
		return t("LOCAL")
	elseif Key.Key == "DM" then
		return t("DM")
	else
		return t("GLOBAL")
	end
end

local function dmUnread() --[[ Line: 540 ]]
	--[[
	Upvalues:
		[1] = collectionTable
		[2] = v_u_3
	--]]
	for index_5, collection_2 in collectionTable do
		if not collection_2.Unread or collection_2 == v_u_3 then
			continue
		end

		return true
	end

	return false
end

local function drawTabs() --[[ Line: 549 ]]
	--[[
	Upvalues:
		[1] = collection
		[2] = text
		[3] = t
		[4] = color_2
		[5] = color_3
		[6] = flag
		[7] = collectionTable
		[8] = v_u_3
		[9] = param
		[10] = Back
		[11] = nameOf
		[12] = collectionState
		[13] = Hide
		[14] = UIState
	--]]
	local v_17, v_18, v_19
	local v_17, v_18, v_19 = collection, nil, nil
	local v_20, v_21
	v_19, v_20 = v_17(v_18, v_21)
if v_19 ~= nil then
	v_21 = v_19
end
end

local function anyUnread() --[[ Line: 577 ]]
	--[[
	Upvalues:
		[1] = Unread
		[2] = Channel
		[3] = collectionTable
	--]]
	if Unread.Unread or Channel.Unread then
		return true
	end

	for index_6, collection_3 in collectionTable do
		if not collection_3.Unread then
			continue
		end

		return true
	end

	return false
end

local function scrollToEnd() --[[ Line: 593 ]]
	--[[
	Upvalues:
		[1] = flag_5
		[2] = Lines
	--]]
	flag_5 = true
	Lines.CanvasPosition = Vector2.new(0, 1000000)
end

local function keyboardTop() --[[ Line: 600 ]]
	--[[
	Upvalues:
		[1] = UserInputService
	--]]
	local function v_22() --[[ Line: 601 ]]
		--[[
		Upvalues:
			[1] = UserInputService
		--]]
		if UserInputService.OnScreenKeyboardVisible then
			return UserInputService.OnScreenKeyboardPosition.Y
		else
			return nil
		end
	end

	local flag_18, flag_111 = pcall(v_22)

	if flag_18 and type(flag_111) == "number" then
		return flag_111
	else
		return nil
	end
end

local function showFeed(Channel_2) --[[ Line: 611 ]]
	--[[
	Upvalues:
		[1] = v_u_3
		[2] = Lines
		[3] = value
		[4] = TextChatService
		[5] = drawTabs
		[6] = flag_5
	--]]
	if v_u_3 ~= Channel_2 then
		for index_7, entry_5 in v_u_3.Lines do
			entry_5.Parent = nil
		end

		v_u_3 = Channel_2

		for index_8, entry_6 in Channel_2.Lines do
			entry_6.Parent = Lines
		end

		value = -1
	end

	Channel_2.Unread = false
	Channel_2.Touched = os.clock()
	local ChatInputBarConfiguration = TextChatService:FindFirstChildOfClass("ChatInputBarConfiguration")
	local v_24 = Channel_2.Channel

	if not v_24 then
		v_24 = TextChatService:FindFirstChild("TextChannels")

		if v_24 then
			v_24 = v_24:FindFirstChild("RBXGeneral")
		end

		if not (v_24 and v_24:IsA("TextChannel")) then
			v_24 = nil
		end
	end

	if ChatInputBarConfiguration and (v_24 and v_24.Parent) then
		ChatInputBarConfiguration.TargetTextChannel = v_24
	end

	drawTabs()
	flag_5 = true
	Lines.CanvasPosition = Vector2.new(0, 1000000)
end

local function showTab(Key_2) --[[ Line: 635 ]]
	--[[
	Upvalues:
		[1] = text
		[2] = flag
		[3] = param
		[4] = collectionTable
		[5] = showFeed
		[6] = flag_2
	--]]
	local Key_3 = Key_2.Key

	if Key_2 == flag then
		local v_25

		if param then
			v_25 = collectionTable[param]
		else
			v_25 = nil
		end

		showFeed(v_25 or flag_2)
	else
		showFeed(Key_2)
	end
end

local function makeTab(param_12: string, param_13: userdata?, param_14: number?) --[[ Line: 645 ]]
	--[[
	Upvalues:
		[1] = font_2
		[2] = sizes
		[3] = color_3
		[4] = color
		[5] = collection
		[6] = color_2
		[7] = NewDots
		[8] = text
		[9] = flag
		[10] = param
		[11] = collectionTable
		[12] = showFeed
		[13] = flag_2
		[14] = flag_4
		[15] = v_u_2
		[16] = flag_6
		[17] = v_u_3
		[18] = List
	--]]
	local Tab = Instance.new("TextButton")
	Tab.Name = "Tab"
	Tab.AutomaticSize = Enum.AutomaticSize.X
	Tab.Size = UDim2.new(0, 0, 1, 0)
	Tab.BackgroundTransparency = 1
	Tab.FontFace = font_2
	Tab.TextSize = sizes().TabText
	Tab.TextColor3 = color_3
	Tab.TextStrokeColor3 = color
	Tab.TextStrokeTransparency = 0.5
	Tab.TextTruncate = Enum.TextTruncate.AtEnd
	Tab.AutoButtonColor = false
	Tab.LayoutOrder = #collection
	local Picked = Instance.new("Frame")
	Picked.Name = "Picked"
	Picked.AnchorPoint = Vector2.new(0, 1)
	Picked.Position = UDim2.fromScale(0, 1)
	Picked.Size = UDim2.new(1, 0, 0, 2)
	Picked.BackgroundColor3 = color_2
	Picked.BorderSizePixel = 0
	Picked.Visible = false
	Picked.Parent = Tab
	local config = {
		["plain"] = nil,
		["utf8"] = nil,
		["graphemes"] = nil,
		["pcall"] = nil,
		["sub"] = nil,
		["fitted"] = nil,
		["TextChannels"] = nil,
		["FindFirstChild"] = nil,
		["RBXGeneral"] = false,
		["IsA"] = nil,
		["Key"] = param_12,
		["Channel"] = param_13,
		["Other"] = param_14,
		["Button"] = Tab,
		["Mark"] = Picked,
		["Dot"] = NewDots.corner(Tab),
		["Lines"] = {},
		["Touched"] = os.clock()
	}
	Tab.Activated:Connect(function() --[[ Line: 681 ]]
		--[[
		Upvalues:
			[1] = config
			[2] = text
			[3] = flag
			[4] = param
			[5] = collectionTable
			[6] = showFeed
			[7] = flag_2
			[8] = flag_4
			[9] = v_u_2
			[10] = flag_6
			[11] = v_u_3
		--]]
		local KeyTable = config
		local Key_4 = KeyTable.Key

		if KeyTable == flag then
			local v_26

			if param then
				v_26 = collectionTable[param]
			else
				v_26 = nil
			end

			showFeed(v_26 or flag_2)
		else
			showFeed(KeyTable)
		end

		if flag_4 and (not v_u_2:IsFocused() and (not flag_6 and v_u_3 ~= flag_2)) then
			v_u_2:CaptureFocus()
		end
	end)
	Tab.Parent = List
	table.insert(collection, config)
	return config
end

local function makeFeed(param_15: string, param_16: userdata?, param_17: number?) --[[ Line: 693 ]]
	return {
		nil,
		["isTouch"] = nil,
		["touchLayout"] = nil,
		["Settings"] = nil,
		["tonumber"] = nil,
		["ChatTextSize"] = nil,
		["Text"] = nil,
		["math"] = nil,
		["round"] = false,
		["Touch"] = nil,
		["Key"] = param_15,
		["Channel"] = param_16,
		["Other"] = param_17,
		["Lines"] = {},
		["Touched"] = os.clock()
	}
end

local function conversationFor(param_18: number, Name_3: userdata?) --[[ Line: 710 ]]
	--[[
	Upvalues:
		[1] = collectionTable
		[2] = makeFeed
	--]]
	local flag_19 = collectionTable[param_18]

	if flag_19 ~= nil then
		if Name_3 then
			flag_19.Channel = Name_3
			flag_19.Key = Name_3.Name
		end

		return flag_19
	end

	local Name_4

	if Name_3 then
		Name_4 = Name_3.Name
	else
		Name_4 = "DM:" .. param_18
	end

	local v_27 = makeFeed(Name_4, Name_3, param_18)
	collectionTable[param_18] = v_27
	return v_27
end

local function feedFor(Name_5: userdata?) --[[ Line: 723 ]]
	--[[
	Upvalues:
		[1] = Unread
		[2] = Channel
		[3] = otherIn
		[4] = collectionTable
		[5] = makeFeed
	--]]
	if Name_5 == nil or Name_5.Name == "RBXGeneral" then
		return Unread
	end

	if Name_5.Name == "AkayukiLocal" then
		return Channel
	end

	local flag_20 = otherIn(Name_5.Name)
	local Unread_2

	if flag_20 then
		Unread_2 = collectionTable[flag_20]

		if Unread_2 == nil then
			local Name_6

			if Name_5 then
				Name_6 = Name_5.Name
			else
				Name_6 = "DM:" .. flag_20
			end

			local v_28 = makeFeed(Name_6, Name_5, flag_20)
			collectionTable[flag_20] = v_28
			return v_28
		end

		if Name_5 then
			Unread_2.Channel = Name_5
			Unread_2.Key = Name_5.Name
			return Unread_2
		end
	else
		Unread_2 = Unread
	end

	return Unread_2
end

local function sized(param_19: userdata) --[[ Line: 733 ]]
	--[[
	Upvalues:
		[1] = sizes
	--]]
	param_19.TextSize = sizes().Text
end

local function addLine(Lines_2, text_2: string, param_20: userdata?) --[[ Line: 739 ]]
	--[[
	Upvalues:
		[1] = amount
		[2] = font
		[3] = color_2
		[4] = color
		[5] = sizes
		[6] = v_u_3
		[7] = Lines
		[8] = value
		[9] = flag_4
		[10] = flag_5
	--]]
	amount = amount + 1
	local Line = Instance.new("TextLabel")
	Line.Name = "Line"
	Line.BackgroundTransparency = 1
	Line.Size = UDim2.new(1, -8, 0, 0)
	Line.AutomaticSize = Enum.AutomaticSize.Y
	Line.FontFace = font
	Line.RichText = true
	Line.TextWrapped = true
	Line.TextXAlignment = Enum.TextXAlignment.Left
	Line.TextYAlignment = Enum.TextYAlignment.Top
	Line.TextColor3 = param_20 or color_2
	Line.TextStrokeColor3 = color
	Line.TextStrokeTransparency = 0.5
	Line.LayoutOrder = amount
	Line.Text = text_2
	Line.TextSize = sizes().Text
	table.insert(Lines_2.Lines, Line)

	while #Lines_2.Lines > 50 do
		table.remove(Lines_2.Lines, 1):Destroy()
	end

	if Lines_2 == v_u_3 then
		Line.Parent = Lines
		value = -1

		if not flag_4 then
			flag_5 = true
			Lines.CanvasPosition = Vector2.new(0, 1000000)
		end
	end

	Lines_2.Touched = os.clock()
	return Line
end

local function redrawNames() --[[ Line: 775 ]]
	--[[
	Upvalues:
		[1] = Unread
		[2] = Channel
		[3] = collectionTable
		[4] = nameOf
	--]]
	local collection_4 = { Unread, Channel }

	for index_9, collection_5 in collectionTable do
		table.insert(collection_4, collection_5)
	end

	for index_10, collection_6 in collection_4 do
		for index_11, entry_7 in collection_6.Lines do
			local SpeakerId = entry_7:GetAttribute("SpeakerId")
			local Body = entry_7:GetAttribute("Body")

			if type(SpeakerId) ~= "number" or type(Body) ~= "string" then
				continue
			end

			local v_29, v_30 = nameOf(SpeakerId, nil)
			entry_7.Text = string.format("<b><font color=\"#%s\">%s</font></b>:  %s", v_30:ToHex(), string.gsub(string.gsub(string.gsub(v_29, "&", "&amp;"), "<", "&lt;"), ">", "&gt;"), Body)
		end
	end
end

local function noteUnread(flag_21) --[[ Line: 792 ]]
	--[[
	Upvalues:
		[1] = v_u_3
		[2] = InputMode
		[3] = flag_4
	--]]
	if flag_21 ~= v_u_3 or InputMode.isTouch() and not flag_4 then
		flag_21.Unread = true
	end
end

local function addSystem(param_21: string, param_22: userdata?) --[[ Line: 799 ]]
	--[[
	Upvalues:
		[1] = addLine
		[2] = Unread
		[3] = color_3
		[4] = Channel
		[5] = v_u_3
		[6] = amount_2
	--]]
	addLine(Unread, param_21, param_22 or color_3)
	addLine(Channel, param_21, param_22 or color_3)

	if v_u_3.Other then
		addLine(v_u_3, param_21, param_22 or color_3)
	end

	amount_2 = os.clock()
end

local function onMessage(TextChannel: userdata) --[[ Line: 810 ]]
	--[[
	Upvalues:
		[1] = TextChatService
		[2] = addLine
		[3] = Unread
		[4] = color_3
		[5] = Channel
		[6] = v_u_3
		[7] = amount_2
		[8] = entry
		[9] = otherIn
		[10] = collectionTable
		[11] = makeFeed
		[12] = plain
		[13] = lineText
		[14] = stateTableData
		[15] = robloxColour
		[16] = Players
		[17] = localPlayer
		[18] = InputMode
		[19] = flag_4
		[20] = drawTabs
	--]]
	local TextChannel_2 = TextChannel.TextChannel
	local TextSource = TextChannel.TextSource

	if TextChannel.Status == Enum.TextChatMessageStatus.Success then
		local text_3 = TextChannel.Text
		local Translation, text_4 = pcall(function() --[[ Line: 817 ]]
			--[[
			Upvalues:
				[1] = TextChannel
			--]]
			return TextChannel.Translation
		end)

		if Translation and (type(text_4) == "string" and text_4 ~= "") then
			if not TextChatService.ChatTranslationEnabled then
				text_4 = text_3
			end
		else
			text_4 = text_3
		end

		if text_4 == nil or text_4 == "" then
			return
		elseif TextSource == nil then
			addLine(Unread, text_4, color_3)
			addLine(Channel, text_4, color_3)

			if v_u_3.Other then
				addLine(v_u_3, text_4, color_3)
			end

			amount_2 = os.clock()
			return
		elseif not entry[TextSource.UserId] then
			local Unread_3

			if TextChannel_2 == nil or TextChannel_2.Name == "RBXGeneral" then
				Unread_3 = Unread
			elseif TextChannel_2.Name == "AkayukiLocal" then
				Unread_3 = Channel
			else
				local flag_22 = otherIn(TextChannel_2.Name)

				if flag_22 then
					Unread_3 = collectionTable[flag_22]

					if Unread_3 == nil then
						local Name_7

						if TextChannel_2 then
							Name_7 = TextChannel_2.Name
						else
							Name_7 = "DM:" .. flag_22
						end

						Unread_3 = makeFeed(Name_7, TextChannel_2, flag_22)
						collectionTable[flag_22] = Unread_3
					elseif TextChannel_2 then
						Unread_3.Channel = TextChannel_2
						Unread_3.Key = TextChannel_2.Name
					end
				else
					Unread_3 = Unread
				end
			end

			local v_31 = plain(text_4)
			local v_32 = addLine(Unread_3, lineText(TextSource.UserId, v_31))
			v_32:SetAttribute("SpeakerId", TextSource.UserId)
			v_32:SetAttribute("Body", v_31)
			local flag_23 = string.match(TextChannel.PrefixText or "", "<font color=\"#(%x%x%x%x%x%x)\"")

			if flag_23 then
				stateTableData = {
					["&gt;"] = nil,
					["escape"] = nil,
					["Prefix"] = flag_23,
					["Ours"] = robloxColour(Players:GetPlayerByUserId(TextSource.UserId) or localPlayer):ToHex()
				}
			end

			if TextSource.UserId ~= localPlayer.UserId and (Unread_3 ~= v_u_3 or InputMode.isTouch() and not flag_4) then
				Unread_3.Unread = true
			end

			amount_2 = os.clock()
			drawTabs()
		end
	else
		return
	end
end

local function failure(flag_24) --[[ Line: 850 ]]
	--[[
	Upvalues:
		[1] = t
	--]]
	if flag_24 == nil or (flag_24 == Enum.TextChatMessageStatus.Success or flag_24 == Enum.TextChatMessageStatus.Sending) then
		return nil
	elseif flag_24 == Enum.TextChatMessageStatus.Floodchecked then
		return t("Sending too fast. Wait a moment.")
	else
		return t("Message not sent.")
	end
end

local function whisperTarget(param_23: string) --[[ Line: 860 ]]
	--[[
	Upvalues:
		[1] = Players
	--]]
	local flag_25 = string.match(param_23, "^/w%s+(%S+)") or string.match(param_23, "^/whisper%s+(%S+)")

	if flag_25 == nil then
		return nil
	end

	local flag_26 = string.lower(string.gsub(flag_25, "^@", ""))

	for index_12, DisplayName in Players:GetPlayers() do
		if string.lower(DisplayName.Name) ~= flag_26 and string.lower(DisplayName.DisplayName) ~= flag_26 then
			continue
		end

		return DisplayName.UserId
	end

	return nil
end

local function muteCommand(param_24: string) --[[ Line: 876 ]]
	--[[
	Upvalues:
		[1] = Players
		[2] = localPlayer
		[3] = entry
	--]]
	local flag_27, v_33 = string.match(param_24, "^/(%a+)%s+(%S+)")

	if flag_27 == "mute" or flag_27 == "unmute" then
		local flag_28 = string.lower(string.gsub(v_33, "^@", ""))

		for index_13, DisplayName_2 in Players:GetPlayers() do
			if DisplayName_2 == localPlayer or string.lower(DisplayName_2.Name) ~= flag_28 and string.lower(DisplayName_2.DisplayName) ~= flag_28 then
				continue
			end

			entry[DisplayName_2.UserId] = flag_27 == "mute" and true or nil
		end
	end
end

local function requestDM(Other) --[[ Line: 892 ]]
	--[[
	Upvalues:
		[1] = Remotes
		[2] = TextChatService
		[3] = collectionTable
		[4] = makeFeed
		[5] = addLine
		[6] = t
		[7] = color_4
	--]]
	local Other_2 = Other.Other

	if Remotes and Other_2 then
		for index_14 = 1, 2 do
			local flag_29, v_34 = pcall(function() --[[ Line: 897 ]]
				--[[
				Upvalues:
					[1] = v_1
					[2] = Other_2
				--]]
				return v_1:InvokeServer("DM", Other_2)
			end)

			if not flag_29 or (type(v_34) ~= "table" or not v_34.Busy) then
				if flag_29 and (type(v_34) == "table" and v_34.Ok == true) then
					local Channel_3 = v_34.Channel

					if type(Channel_3) == "string" then
						local TextChannels_2 = TextChatService:FindFirstChild("TextChannels")

						if TextChannels_2 then
							TextChannels_2 = TextChannels_2:WaitForChild(v_34.Channel, 5)
						end

						if TextChannels_2 and TextChannels_2:IsA("TextChannel") then
							local flag_30 = collectionTable[Other_2]

							if flag_30 == nil then
								local Name_8

								if TextChannels_2 then
									Name_8 = TextChannels_2.Name
								else
									Name_8 = "DM:" .. Other_2
								end

								collectionTable[Other_2] = makeFeed(Name_8, TextChannels_2, Other_2)
							elseif TextChannels_2 then
								flag_30.Channel = TextChannels_2
								flag_30.Key = TextChannels_2.Name
							end

							return true
						end
					end
				end

				break
			end

			task.wait(0.6)
		end
	end

	addLine(Other, t("Can\'t message this player."), color_4)
	return false
end

local function openConversation(param_25: number) --[[ Line: 920 ]]
	--[[
	Upvalues:
		[1] = text
		[2] = param
		[3] = collectionTable
		[4] = makeFeed
		[5] = showFeed
		[6] = flag_4
		[7] = flag_6
		[8] = v_u_2
		[9] = requestDM
	--]]
	text = "DM"
	param = param_25
	local Channel_4 = collectionTable[param_25]

	if Channel_4 == nil then
		Channel_4 = makeFeed("DM:" .. param_25, nil, param_25)
		collectionTable[param_25] = Channel_4
	end

	showFeed(Channel_4)

	if flag_4 and not (flag_6 or v_u_2:IsFocused()) then
		v_u_2:CaptureFocus()
	end

	if Channel_4.Channel == nil or Channel_4.Channel.Parent == nil then
		task.spawn(requestDM, Channel_4)
	end
end

local function sendTo(param_26: userdata, param_27: string, param_28, flag_31: boolean) --[[ Line: 934 ]]
	--[[
	Upvalues:
		[1] = t
		[2] = addLine
		[3] = color_4
		[4] = amount_2
	--]]
	task.spawn(function() --[[ Line: 935 ]]
		--[[
		Upvalues:
			[1] = param_26
			[2] = param_27
			[3] = t
			[4] = flag_31
			[5] = addLine
			[6] = param_28
			[7] = color_4
			[8] = amount_2
		--]]
		local function v_35() --[[ Line: 936 ]]
			--[[
			Upvalues:
				[1] = param_26
				[2] = param_27
			--]]
			return param_26:SendAsync(param_27)
		end

		local flag_32, Status_6 = pcall(v_35)
		local flag_33

		if flag_32 then
			local Status

			if Status_6 then
				Status = Status_6.Status
			else
				Status = nil
			end

			if Status == nil or (Status == Enum.TextChatMessageStatus.Success or Status == Enum.TextChatMessageStatus.Sending) then
				flag_33 = nil
			elseif Status == Enum.TextChatMessageStatus.Floodchecked then
				flag_33 = t("Sending too fast. Wait a moment.")
			else
				flag_33 = t("Message not sent.")
			end
		else
			flag_33 = t("Message not sent.")
		end

		if flag_33 and not flag_31 then
			addLine(param_28, flag_33, color_4)
			amount_2 = os.clock()
		end
	end)
end

local function send(param_29: string) --[[ Line: 947 ]]
	--[[
	Upvalues:
		[1] = v_u_3
		[2] = whisperTarget
		[3] = openConversation
		[4] = addLine
		[5] = t
		[6] = color_4
		[7] = muteCommand
		[8] = TextChatService
		[9] = amount_2
		[10] = flag_2
		[11] = requestDM
		[12] = Unread
	--]]
	local flag_34 = string.gsub(string.gsub(param_29, "^%s+", ""), "%s+$", "")

	if flag_34 == "" then
		return
	else
		local Channel_5 = v_u_3

		if string.sub(flag_34, 1, 1) == "/" then
			if string.match(flag_34, "^/w%s") or string.match(flag_34, "^/whisper%s") then
				local flag_35 = whisperTarget(flag_34)

				if flag_35 then
					openConversation(flag_35)
				else
					addLine(Channel_5, t("Can\'t message this player."), color_4)
				end
			else
				muteCommand(flag_34)

				if string.lower(flag_34) == "/clear" or string.lower(flag_34) == "/cls" then
					for index_15, entry_8 in Channel_5.Lines do
						entry_8:Destroy()
					end

					table.clear(Channel_5.Lines)
				end

				local v_u_37 = TextChatService:FindFirstChild("TextChannels")

				if v_u_37 then
					v_u_37 = v_u_37:FindFirstChild("RBXGeneral")
				end

				if not (v_u_37 and v_u_37:IsA("TextChannel")) then
					v_u_37 = nil
				end

				if v_u_37 then
					local flag_36 = flag_34
					local flag_37 = true
					task.spawn(function() --[[ Line: 935 ]]
						--[[
						Upvalues:
							[1] = v_u_37
							[2] = flag_36
							[3] = t
							[4] = flag_37
							[5] = addLine
							[6] = Channel_5
							[7] = color_4
							[8] = amount_2
						--]]
						local function v_38() --[[ Line: 936 ]]
							--[[
							Upvalues:
								[1] = v_u_37
								[2] = flag_36
							--]]
							return v_u_37:SendAsync(flag_36)
						end

						local flag_38, v_39 = pcall(v_38)
						local flag_39

						if flag_38 then
							local Status_2

							if v_39 then
								Status_2 = v_39.Status
							else
								Status_2 = nil
							end

							if Status_2 == nil or (Status_2 == Enum.TextChatMessageStatus.Success or Status_2 == Enum.TextChatMessageStatus.Sending) then
								flag_39 = nil
							elseif Status_2 == Enum.TextChatMessageStatus.Floodchecked then
								flag_39 = t("Sending too fast. Wait a moment.")
							else
								flag_39 = t("Message not sent.")
							end
						else
							flag_39 = t("Message not sent.")
						end

						if flag_39 and not flag_37 then
							addLine(Channel_5, flag_39, color_4)
							amount_2 = os.clock()
						end
					end)
				end
			end
		elseif Channel_5 == flag_2 then
			return
		elseif Channel_5.Other then
			if Channel_5.Channel and Channel_5.Channel.Parent then
				local Channel_6 = Channel_5.Channel
				local flag_40 = flag_34
				local flag_41 = false
				task.spawn(function() --[[ Line: 935 ]]
					--[[
					Upvalues:
						[1] = Channel_6
						[2] = flag_40
						[3] = t
						[4] = flag_41
						[5] = addLine
						[6] = Channel_5
						[7] = color_4
						[8] = amount_2
					--]]
					local function v_40() --[[ Line: 936 ]]
						--[[
						Upvalues:
							[1] = Channel_6
							[2] = flag_40
						--]]
						return Channel_6:SendAsync(flag_40)
					end

					local flag_42, v_41 = pcall(v_40)
					local flag_43

					if flag_42 then
						local Status_3

						if v_41 then
							Status_3 = v_41.Status
						else
							Status_3 = nil
						end

						if Status_3 == nil or (Status_3 == Enum.TextChatMessageStatus.Success or Status_3 == Enum.TextChatMessageStatus.Sending) then
							flag_43 = nil
						elseif Status_3 == Enum.TextChatMessageStatus.Floodchecked then
							flag_43 = t("Sending too fast. Wait a moment.")
						else
							flag_43 = t("Message not sent.")
						end
					else
						flag_43 = t("Message not sent.")
					end

					if flag_43 and not flag_41 then
						addLine(Channel_5, flag_43, color_4)
						amount_2 = os.clock()
					end
				end)
			else
				task.spawn(function() --[[ Line: 986 ]]
					--[[
					Upvalues:
						[1] = requestDM
						[2] = Channel_5
						[3] = flag_34
						[4] = t
						[5] = addLine
						[6] = color_4
						[7] = amount_2
					--]]
					if requestDM(Channel_5) and Channel_5.Channel then
						local Channel_7 = Channel_5.Channel
						local flag_44 = flag_34
						local Channel_8 = Channel_5
						local flag_45 = false
						task.spawn(function() --[[ Line: 935 ]]
							--[[
							Upvalues:
								[1] = Channel_7
								[2] = flag_44
								[3] = t
								[4] = flag_45
								[5] = addLine
								[6] = Channel_8
								[7] = color_4
								[8] = amount_2
							--]]
							local function v_42() --[[ Line: 936 ]]
								--[[
								Upvalues:
									[1] = Channel_7
									[2] = flag_44
								--]]
								return Channel_7:SendAsync(flag_44)
							end

							local flag_46, v_43 = pcall(v_42)
							local flag_47

							if flag_46 then
								local Status_4

								if v_43 then
									Status_4 = v_43.Status
								else
									Status_4 = nil
								end

								if Status_4 == nil or (Status_4 == Enum.TextChatMessageStatus.Success or Status_4 == Enum.TextChatMessageStatus.Sending) then
									flag_47 = nil
								elseif Status_4 == Enum.TextChatMessageStatus.Floodchecked then
									flag_47 = t("Sending too fast. Wait a moment.")
								else
									flag_47 = t("Message not sent.")
								end
							else
								flag_47 = t("Message not sent.")
							end

							if flag_47 and not flag_45 then
								addLine(Channel_8, flag_47, color_4)
								amount_2 = os.clock()
							end
						end)
					end
				end)
			end

			return
		else
			local v_u_44 = Channel_5.Channel

			if not v_u_44 then
				if Channel_5 == Unread then
					v_u_44 = TextChatService:FindFirstChild("TextChannels")

					if v_u_44 then
						v_u_44 = v_u_44:FindFirstChild("RBXGeneral")
					end

					if not (v_u_44 and v_u_44:IsA("TextChannel")) then
						v_u_44 = nil
					end
				else
					v_u_44 = nil
				end
			end

			if v_u_44 == nil or v_u_44.Parent == nil then
				addLine(Channel_5, t("Message not sent."), color_4)
			else
				local flag_48 = flag_34
				local flag_49 = false
				task.spawn(function() --[[ Line: 935 ]]
					--[[
					Upvalues:
						[1] = v_u_44
						[2] = flag_48
						[3] = t
						[4] = flag_49
						[5] = addLine
						[6] = Channel_5
						[7] = color_4
						[8] = amount_2
					--]]
					local function v_45() --[[ Line: 936 ]]
						--[[
						Upvalues:
							[1] = v_u_44
							[2] = flag_48
						--]]
						return v_u_44:SendAsync(flag_48)
					end

					local flag_50, v_46 = pcall(v_45)
					local flag_51

					if flag_50 then
						local Status_5

						if v_46 then
							Status_5 = v_46.Status
						else
							Status_5 = nil
						end

						if Status_5 == nil or (Status_5 == Enum.TextChatMessageStatus.Success or Status_5 == Enum.TextChatMessageStatus.Sending) then
							flag_51 = nil
						elseif Status_5 == Enum.TextChatMessageStatus.Floodchecked then
							flag_51 = t("Sending too fast. Wait a moment.")
						else
							flag_51 = t("Message not sent.")
						end
					else
						flag_51 = t("Message not sent.")
					end

					if flag_51 and not flag_49 then
						addLine(Channel_5, flag_51, color_4)
						amount_2 = os.clock()
					end
				end)
			end
		end
	end
end

local function drawList() --[[ Line: 1005 ]]
	--[[
	Upvalues:
		[1] = sizes
		[2] = Players
		[3] = localPlayer
		[4] = NameStyle
		[5] = collectionState
		[6] = font_2
		[7] = color_2
		[8] = color
		[9] = openConversation
		[10] = People
		[11] = NewDots
		[12] = nameOf
		[13] = Nobody
		[14] = drawTabs
	--]]
	local Line_2 = sizes()
	local collection_7 = {}

	for index_16, entry_9 in Players:GetPlayers() do
		if entry_9 == localPlayer then
			continue
		end

		table.insert(collection_7, entry_9)
	end

	table.sort(collection_7, function(param_30: userdata, param_31: userdata) --[[ Line: 1013 ]]
		--[[
		Upvalues:
			[1] = NameStyle
		--]]
		return string.lower(NameStyle.of(param_30)) < string.lower(NameStyle.of(param_31))
	end)

	for index_17, collection_8 in collectionState do
		if Players:GetPlayerByUserId(index_17) ~= nil then
			continue
		end

		collection_8.Button:Destroy()
		collectionState[index_17] = nil
	end

	for index_18, collection_9 in collection_7 do
		local UserId = collection_9.UserId
		local Button = collectionState[UserId]

		if Button == nil then
			local Person = Instance.new("TextButton")
			Person.Name = "Person"
			Person.AutomaticSize = Enum.AutomaticSize.X
			Person.BackgroundTransparency = 1
			Person.FontFace = font_2
			Person.RichText = true
			Person.TextColor3 = color_2
			Person.TextStrokeColor3 = color
			Person.TextStrokeTransparency = 0.5
			Person.TextXAlignment = Enum.TextXAlignment.Left
			Person.AutoButtonColor = false
			Person.Activated:Connect(function() --[[ Line: 1037 ]]
				--[[
				Upvalues:
					[1] = openConversation
					[2] = UserId
				--]]
				openConversation(UserId)
			end)
			Person.Parent = People
			local state_table_3 = {
				["math"] = nil,
				["&quot;"] = nil,
				["Button"] = Person,
				["Dot"] = NewDots.corner(Person)
			}
			collectionState[UserId] = state_table_3
		end

		local v_47, v_48 = nameOf(UserId, nil)
		Button.Button.Text = string.format("<font color=\"#%s\">%s</font>", v_48:ToHex(), (string.gsub(string.gsub(string.gsub(v_47, "&", "&amp;"), "<", "&lt;"), ">", "&gt;")))
		Button.Button.LayoutOrder = index_18
		Button.Button.TextSize = Line_2.Text
		Button.Button.Size = UDim2.fromOffset(0, Line_2.Line)
	end

	Nobody.Visible = #collection_7 == 0
	drawTabs()
end

local function resizeLines() --[[ Line: 1055 ]]
	--[[
	Upvalues:
		[1] = sizes
		[2] = collection
		[3] = Back
		[4] = Unread
		[5] = Channel
		[6] = collectionTable
		[7] = Nobody
		[8] = drawList
	--]]
	local TabText = sizes()

	for index_19, collection_10 in collection do
		collection_10.Button.TextSize = TabText.TabText
	end

	Back.TextSize = TabText.TabText

	for index_20, Lines_3 in { Unread, Channel } do
		for index_21, entry_10 in Lines_3.Lines do
			entry_10.TextSize = sizes().Text
		end
	end

	for index_22, collection_11 in collectionTable do
		for index_23, entry_11 in collection_11.Lines do
			entry_11.TextSize = sizes().Text
		end
	end

	Nobody.TextSize = TabText.Text
	drawList()
end

local function layout() --[[ Line: 1077 ]]
	--[[
	Upvalues:
		[1] = sizes
		[2] = Chat
		[3] = ScreenScale
		[4] = v_u_1
		[5] = Touch
		[6] = resizeLines
		[7] = GuiService
		[8] = UserInputService
		[9] = Window
		[10] = entryTable
		[11] = Tabs
		[12] = Hide
		[13] = List
		[14] = uiStyle
		[15] = Lines
		[16] = People
		[17] = Nobody
		[18] = Input
		[19] = v_u_2
		[20] = Hint
	--]]
	local TabText_2 = sizes()
	local value_10

	if TabText_2.Touch then
		local v_49 = Chat.AbsoluteSize.Y / 390
		value_10 = math.clamp(v_49, 0.9, 1.4)
	else
		value_10 = ScreenScale.get()
	end

	local flag_52 = v_u_1.Scale - value_10

	if math.abs(flag_52) > 0.0001 then
		v_u_1.Scale = value_10
	end

	if Touch ~= TabText_2 then
		Touch = TabText_2
		resizeLines()
	end

	local Lines_4 = TabText_2.Lines
	local value_11 = TabText_2.Tabs + TabText_2.Gap + TabText_2.Line * Lines_4 + TabText_2.Gap + TabText_2.Input

	if TabText_2.Touch then
		local Y = GuiService:GetGuiInset().Y
		local value_12 = math.max(Y, GuiService.TopbarInset.Max.Y) / value_10 + TabText_2.Top

		local function v_50() --[[ Line: 601 ]]
			--[[
			Upvalues:
				[1] = UserInputService
			--]]
			if UserInputService.OnScreenKeyboardVisible then
				return UserInputService.OnScreenKeyboardPosition.Y
			else
				return nil
			end
		end

		local flag_53, value_13 = pcall(v_50)

		if not flag_53 or type(value_13) ~= "number" then
			value_13 = nil
		end

		if value_13 and (value_13 > 0 and value_13 < Chat.AbsoluteSize.Y) then
			local v_51 = (value_13 / value_10 - value_12 - 4 - (value_11 - TabText_2.Line * Lines_4)) / TabText_2.Line
			local v_52 = math.floor(v_51)
			local value_14 = math.clamp(v_52, 2, TabText_2.Lines)
			value_11 = TabText_2.Tabs + TabText_2.Gap + TabText_2.Line * value_14 + TabText_2.Gap + TabText_2.Input
		end

		local zero = Vector2.zero
		local AnchorPoint = entryTable[Window]

		if AnchorPoint == nil then
			local v_53 = {}
			entryTable[v_2] = v_53
		end

		if AnchorPoint.AnchorPoint ~= zero then
			AnchorPoint.AnchorPoint = zero
			v_2.AnchorPoint = zero
		end

		local flag_54 = UDim2.fromOffset(TabText_2.Left, (math.round(value_12)))
		local position = entryTable[Window]

		if position == nil then
			local v_54 = {}
			entryTable[v_3] = v_54
		end

		if position.Position ~= flag_54 then
			position.Position = flag_54
			v_3.Position = flag_54
		end
	else
		local vector2 = Vector2.new(0, 1)
		local AnchorPoint_2 = entryTable[Window]

		if AnchorPoint_2 == nil then
			local v_55 = {}
			entryTable[v_23] = v_55
		end

		if AnchorPoint_2.AnchorPoint ~= vector2 then
			AnchorPoint_2.AnchorPoint = vector2
			v_23.AnchorPoint = vector2
		end

		local uDim2 = UDim2.new(0, TabText_2.Left, 1, -TabText_2.Bottom)
		local position_2 = entryTable[Window]

		if position_2 == nil then
			local v_56 = {}
			entryTable[v_36] = v_56
		end

		if position_2.Position ~= uDim2 then
			position_2.Position = uDim2
			v_36.Position = uDim2
		end
	end

	if not TabText_2.Touch then
		local v_57 = Chat.AbsoluteSize.X / value_10 / 2 - 220 - 12 - TabText_2.Left
		local v_58 = math.min(240, TabText_2.Width)
		local v_59 = math.clamp(v_57, v_58, TabText_2.Width)
		local v_60 = math.floor(v_59)
	end

	local flag_55 = UDim2.fromOffset(TabText_2.Width, value_11)
	local size = entryTable[Window]

	if size == nil then
		local v_61 = {}
		entryTable[v_37] = v_61
	end

	if size.Size ~= flag_55 then
		size.Size = flag_55
		v_37.Size = flag_55
	end

	local uDim2_2 = UDim2.new(1, 0, 0, TabText_2.Tabs)
	local size_2 = entryTable[Tabs]

	if size_2 == nil then
		local v_62 = {}
		entryTable[v_44] = v_62
	end

	if size_2.Size ~= uDim2_2 then
		size_2.Size = uDim2_2
		v_44.Size = uDim2_2
	end

	local TabText_3 = TabText_2.TabText
	local TextSize = entryTable[Hide]

	if TextSize == nil then
		local v_63 = {}
		entryTable[v_95] = v_63
	end

	if TextSize.TextSize ~= TabText_3 then
		TextSize.TextSize = TabText_3
		v_95.TextSize = TabText_3
	end

	local flag_56 = not TabText_2.Touch
	local Visible = entryTable[Hide]

	if Visible == nil then
		local v_64 = {}
		entryTable[v_118] = v_64
	end

	if Visible.Visible ~= flag_56 then
		Visible.Visible = flag_56
		v_118.Visible = flag_56
	end

	local uDim2_3 = UDim2.new(1, TabText_2.Touch and 0 or -60, 1, 0)
	local size_3 = entryTable[List]

	if size_3 == nil then
		local v_65 = {}
		entryTable[v_119] = v_65
	end

	if size_3.Size ~= uDim2_3 then
		size_3.Size = uDim2_3
		v_119.Size = uDim2_3
	end

	local value_15 = TabText_2.Line * Lines_4
	local v_66 = uiStyle.AbsoluteContentSize.Y / math.max(value_10, 0.01)
	local v_67 = math.ceil(v_66)
	local vector2_2 = Vector2.new(0, 1)
	local AnchorPoint_3 = entryTable[Lines]

	if AnchorPoint_3 == nil then
		local v_68 = {}
		entryTable[v_122] = v_68
	end

	if AnchorPoint_3.AnchorPoint ~= vector2_2 then
		AnchorPoint_3.AnchorPoint = vector2_2
		v_122.AnchorPoint = vector2_2
	end

	local flag_57 = UDim2.fromOffset(0, TabText_2.Tabs + TabText_2.Gap + value_15)
	local position_3 = entryTable[Lines]

	if position_3 == nil then
		local v_69 = {}
		entryTable[v_123] = v_69
	end

	if position_3.Position ~= flag_57 then
		position_3.Position = flag_57
		v_123.Position = flag_57
	end

	local uDim2_4 = UDim2.new(1, 0, 0, (math.min(v_67, value_15)))
	local size_4 = entryTable[Lines]

	if size_4 == nil then
		local v_70 = {}
		entryTable[v_138] = v_70
	end

	if size_4.Size ~= uDim2_4 then
		size_4.Size = uDim2_4
		v_138.Size = uDim2_4
	end

	local flag_58 = UDim2.fromOffset(0, TabText_2.Tabs + TabText_2.Gap)
	local position_4 = entryTable[People]

	if position_4 == nil then
		local v_71 = {}
		entryTable[v_139] = v_71
	end

	if position_4.Position ~= flag_58 then
		position_4.Position = flag_58
		v_139.Position = flag_58
	end

	local uDim2_5 = UDim2.new(1, 0, 0, value_15 + TabText_2.Gap + TabText_2.Input)
	local size_5 = entryTable[People]

	if size_5 == nil then
		local v_72 = {}
		entryTable[v_140] = v_72
	end

	if size_5.Size ~= uDim2_5 then
		size_5.Size = uDim2_5
		v_140.Size = uDim2_5
	end

	local uDim2_6 = UDim2.new(1, 0, 0, TabText_2.Line)
	local size_6 = entryTable[Nobody]

	if size_6 == nil then
		local v_73 = {}
		entryTable[v_141] = v_73
	end

	if size_6.Size ~= uDim2_6 then
		size_6.Size = uDim2_6
		v_141.Size = uDim2_6
	end

	local uDim2_7 = UDim2.new(1, 0, 0, TabText_2.Input)
	local size_7 = entryTable[Input]

	if size_7 == nil then
		local v_74 = {}
		entryTable[v_142] = v_74
	end

	if size_7.Size ~= uDim2_7 then
		size_7.Size = uDim2_7
		v_142.Size = uDim2_7
	end

	local text_5 = TabText_2.Text
	local TextSize_2 = entryTable[v_u_2]

	if TextSize_2 == nil then
		local v_75 = {}
		entryTable[v_143] = v_75
	end

	if TextSize_2.TextSize ~= text_5 then
		TextSize_2.TextSize = text_5
		v_143.TextSize = text_5
	end

	local Hint_2 = TabText_2.Hint
	local TextSize_3 = entryTable[Hint]

	if TextSize_3 == nil then
		local v_76 = {}
		entryTable[v_144] = v_76
	end

	if TextSize_3.TextSize ~= Hint_2 then
		TextSize_3.TextSize = Hint_2
		v_144.TextSize = Hint_2
	end

	local uDim2_8 = UDim2.new(1, 0, 0, TabText_2.Input)
	local size_8 = entryTable[Hint]

	if size_8 == nil then
		local v_77 = {}
		entryTable[v_145] = v_77
	end

	if size_8.Size ~= uDim2_8 then
		size_8.Size = uDim2_8
		v_145.Size = uDim2_8
	end
end

local function linesClear() --[[ Line: 1147 ]]
	--[[
	Upvalues:
		[1] = flag_4
		[2] = InputMode
		[3] = UIState
		[4] = amount_2
	--]]
	if flag_4 then
		return 0
	end

	if InputMode.isTouch() or UIState.Settings.ChatHidden then
		return 1
	end

	local v_78 = (os.clock() - amount_2 - 30) / 1
	return math.clamp(v_78, 0, 1)
end

local function drawClear(value_16: number) --[[ Line: 1158 ]]
	--[[
	Upvalues:
		[1] = value
		[2] = v_u_3
		[3] = collection
		[4] = Back
	--]]
	if value_16 ~= value then
		local flag_59 = value_16 - value

		if math.abs(flag_59) >= 0.01 or (value_16 <= 0 or value_16 >= 1) then
			value = value_16

			for index_24, entry_12 in v_u_3.Lines do
				entry_12.TextTransparency = value_16
				entry_12.TextStrokeTransparency = value_16 * 0.5 + 0.5
			end

			for index_25, collection_12 in collection do
				local Button_2 = collection_12.Button
				Button_2.TextTransparency = value_16
				Button_2.TextStrokeTransparency = value_16 * 0.5 + 0.5
			end

			Back.TextTransparency = value_16
			Back.TextStrokeTransparency = value_16 * 0.5 + 0.5
			return
		end
	end
end

local function typedEmoji() --[[ Line: 1180 ]]
	--[[
	Upvalues:
		[1] = v_u_2
	--]]
	local text_6 = v_u_2.Text
	local CursorPosition = v_u_2.CursorPosition

	if not v_u_2:IsFocused() or (CursorPosition < 1 or #text_6 + 1 < CursorPosition) then
		local v_79 = #text_6 + 1
	end

	local value_17 = CursorPosition - 1
	local flag_60 = string.sub(text_6, 1, value_17)
	value_17, text_6 = string.match(flag_60, "():([%w%+%-_]+)$")

	if value_17 == nil or (text_6 == nil or #text_6 < 2) then
		return nil, nil, nil
	end

	if value_17 > 1 then
		local match = string.match
		local flag_61 = value_17 - 1
		local flag_62 = value_17 - 1

		if not match(string.sub(flag_60, flag_61, flag_62), "%s") then
			return nil, nil, nil
		end
	end

	return value_17, string.lower(text_6), CursorPosition - 1
end

local function matchesFor(flag_63: string) --[[ Line: 1199 ]]
	--[[
	Upvalues:
		[1] = EmojiList
	--]]
	local flagState = {}
	local flag_64, flag_65

	for index_26, EmojiListTable in EmojiList do
		flag_64 = EmojiListTable[1]
		flag_65 = #flag_63

		if string.sub(flag_64, 1, flag_65) ~= flag_63 then
			continue
		end

		table.insert(flagState, EmojiListTable)

		if #flagState >= 5 then
			return flagState
		end
	end

	for index_27, EmojiListState in EmojiList do
		flag_65 = EmojiListState[1]
		flag_64 = #flag_63

		if string.sub(flag_65, 1, flag_64) == flag_63 or not string.find(EmojiListState[1], flag_63, 1, true) then
			continue
		end

		table.insert(flagState, EmojiListState)

		if #flagState >= 5 then
			break
		end
	end

	return flagState
end

local state_table_4 = {
	["os"] = true,
	["clock"] = true,
	["Touched"] = true,
	["ChatInputBarConfiguration"] = true,
	["FindFirstChildOfClass"] = true,
	["Channel"] = true
}
local state_table_5 = {
	["showFeed"] = true,
	["showTab"] = true
}

local function typedPlayer() --[[ Line: 1229 ]]
	--[[
	Upvalues:
		[1] = v_u_2
		[2] = state_table_4
		[3] = state_table_5
	--]]
	local text_7 = v_u_2.Text
	local CursorPosition_2 = v_u_2.CursorPosition

	if not v_u_2:IsFocused() or (CursorPosition_2 < 1 or #text_7 + 1 < CursorPosition_2) then
		local v_80 = #text_7 + 1
	end

	local flag_66 = CursorPosition_2 - 1
	local flag_67 = string.sub(text_7, 1, flag_66)
	local v_81
	flag_66, text_7, v_81 = string.match(flag_67, "^/(%a+)%s+()(%S*)$")

	if flag_66 == nil or not state_table_4[string.lower(flag_66)] then
		local flag_68
		flag_68, flag_66, text_7, v_81 = string.match(flag_67, "^/(%a+)%s+(%a+)%s+()(%S*)$")

		if flag_66 then
			flag_67 = string.lower(flag_66)
		else
			flag_67 = nil
		end

		if flag_68 == nil or (not state_table_5[string.lower(flag_68)] or flag_67 ~= "add" and flag_67 ~= "remove") then
			return nil, nil, nil
		end
	end

	return text_7, string.lower(v_81), CursorPosition_2 - 1
end

local function playersFor(param_32: string) --[[ Line: 1250 ]]
	--[[
	Upvalues:
		[1] = Players
		[2] = RunService
	--]]
	local v_82 = string.sub(param_32, 1, 1) == "@"

	if v_82 then
		param_32 = string.sub(param_32, 2)
	end

	local v_83, v_84
	local v_82, v_83, v_84 = Players:GetPlayers()
	v_84 = {}
	v_84 = {}
end

local function drawSuggestions() --[[ Line: 1284 ]]
	--[[
	Upvalues:
		[1] = sizes
		[2] = Window
		[3] = flagTable
		[4] = index
		[5] = collectionData
		[6] = color_2
		[7] = color_3
		[8] = Emoji
	--]]
	local Input_2 = sizes()
	local value_18 = Input_2.Line + 2
	local amount_4 = (Window.Size.Y.Offset - Input_2.Input - Input_2.Gap - Input_2.Tabs - 8) / value_18
	local v_85 = math.floor(amount_4)
	amount_4 = math.max(1, v_85)

	while amount_4 < #flagTable do
		table.remove(flagTable)
	end

	amount_4 = index
	v_85 = #flagTable
	local v_86 = math.max(1, v_85)
	index = math.clamp(amount_4, 1, v_86)

	for index_28, collection_13 in collectionData do
		local entry_13 = flagTable[index_28]
		collection_13.Button.Visible = entry_13 ~= nil

		if not entry_13 then
			continue
		end

		local color_6 = index_28 == index
		collection_13.Button.Size = UDim2.new(1, 0, 0, value_18)
		collection_13.Band.BackgroundTransparency = color_6 and 0.85 or 1
		collection_13.Bar.Visible = color_6
		collection_13.Emoji.Text = entry_13[2]
		collection_13.Emoji.TextSize = Input_2.Text + 2
		collection_13.Emoji.Size = UDim2.new(0, Input_2.Text + 7, 1, 0)
		local flag_69 = entry_13[3] == "player"
		local Name_9 = collection_13.Name

		if flag_69 then
			local Name_10 = entry_13[4] .. "  @" .. entry_13[1]
		else
			local Name_10 = ":" .. entry_13[1] .. ":"
		end

		Name_9.Text = Name_10
		collection_13.Name.TextSize = Input_2.Text - 1
		local Name_10 = collection_13.Name

		if color_6 then
			color_6 = color_2
		else
			color_6 = color_3
		end

		Name_10.TextColor3 = color_6
		collection_13.Name.Position = UDim2.fromOffset(flag_69 and 10 or Input_2.Text + 25, 0)
		collection_13.Name.Size = UDim2.new(1, -(flag_69 and 18 or Input_2.Text + 33), 1, 0)
	end

	Emoji.Position = UDim2.new(0, 0, 1, -(Input_2.Input + Input_2.Gap))
	Emoji.Size = UDim2.new(1, 0, 0, #flagTable * value_18 + 8)
	Emoji.Visible = #flagTable > 0
end

local function hideSuggestions() --[[ Line: 1318 ]]
	--[[
	Upvalues:
		[1] = flagTable
		[2] = flag_9
		[3] = flag_74
		[4] = flag_75
		[5] = Emoji
	--]]
	flagTable = {}
	flag_9 = nil
	flag_74 = nil
	flag_75 = nil

	if Emoji and Emoji.Visible then
		Emoji.Visible = false
	end
end

local function refreshSuggestions() --[[ Line: 1327 ]]
	--[[
	Upvalues:
		[1] = flag_4
		[2] = v_u_3
		[3] = flag_2
		[4] = typedEmoji
		[5] = typedPlayer
		[6] = flagTable
		[7] = flag_9
		[8] = flag_74
		[9] = flag_75
		[10] = Emoji
		[11] = playersFor
		[12] = matchesFor
		[13] = index
		[14] = drawSuggestions
	--]]
	local flag_70, flag_71, flag_72

	if flag_4 and v_u_3 ~= flag_2 then
		flag_70, flag_71, flag_72 = typedEmoji()
	else
		flag_71 = nil
		flag_70 = nil
		flag_72 = nil
	end

	local flag_73

	if flag_71 == nil and (flag_4 and v_u_3 ~= flag_2) then
		flag_70, flag_71, flag_72 = typedPlayer()

		if flag_71 == nil then
			flag_73 = false
		else
			flag_73 = true
		end
	else
		flag_73 = false
	end

	if flag_71 == nil then
		flagTable = {}
		flag_9 = nil
		flag_74 = nil
		flag_75 = nil

		if Emoji and Emoji.Visible then
			Emoji.Visible = false
		end
	else
		flag_74 = flag_70
		flag_75 = flag_72

		if flag_73 then
			flag_72 = "/" .. flag_71
		else
			flag_72 = flag_71
		end

		if flag_72 ~= flag_9 or flag_73 then
			flag_70 = flag_72 == flag_9
			flag_9 = flag_72

			if flag_73 then
				flag_73 = playersFor(flag_71)
			else
				flag_73 = matchesFor(flag_71)
			end

			flagTable = flag_73

			if not flag_70 then
				index = 1
			end
		end

		drawSuggestions()
	end
end

local function moveSuggestion(value_19: number) --[[ Line: 1354 ]]
	--[[
	Upvalues:
		[1] = flagTable
		[2] = index
		[3] = drawSuggestions
	--]]
	if #flagTable > 0 then
		local v_87 = index + value_19
		local v_88 = #flagTable
		index = math.clamp(v_87, 1, v_88)
		drawSuggestions()
	end
end

local function pickSuggestion(param_33: number) --[[ Line: 1363 ]]
	--[[
	Upvalues:
		[1] = flagTable
		[2] = flag_74
		[3] = flag_75
		[4] = flag_9
		[5] = Emoji
		[6] = v_u_2
		[7] = fitted
		[8] = flag_4
	--]]
	local entry_14 = flagTable[param_33]
	local flag_76 = flag_74
	local flag_77 = flag_75
	flagTable = {}
	flag_9 = nil
	flag_74 = nil
	flag_75 = nil

	if Emoji and Emoji.Visible then
		Emoji.Visible = false
	end

	local text_8 = v_u_2.Text
	local flag_78

	if entry_14 == nil then
		flag_78 = false
	else
		flag_78 = entry_14[3] == "player"
	end

	if entry_14 == nil or (flag_76 == nil or (flag_77 == nil or (#text_8 < flag_77 or not flag_78 and string.sub(text_8, flag_76, flag_76) ~= ":"))) then
		return
	else
		local v_89 = flag_76 - 1
		local v_90 = string.sub(text_8, 1, v_89)
		local v_91

		if flag_78 then
			v_91 = "@" .. entry_14[1] .. " "
		else
			v_91 = entry_14[2]
		end

		local v_92 = v_90 .. v_91
		local v_93 = flag_77 + 1
		local v_94 = fitted(v_92 .. string.sub(text_8, v_93))
		v_u_2.Text = v_94
		local value_20 = #v_92
		local value_21 = #v_94
		local capturedVar_u_95 = math.min(value_20, value_21) + 1

		if v_u_2:IsFocused() then
			v_u_2.CursorPosition = capturedVar_u_95
		elseif flag_4 then
			task.defer(function() --[[ Line: 1380 ]]
				--[[
				Upvalues:
					[1] = flag_4
					[2] = v_u_2
					[3] = capturedVar_u_95
				--]]
				if flag_4 and not v_u_2:IsFocused() then
					v_u_2:CaptureFocus()
					local CursorPosition_3 = v_u_2
					local v_96 = #v_u_2.Text + 1
					CursorPosition_3.CursorPosition = math.min(capturedVar_u_95, v_96)
				end
			end)
		end
	end
end

local function refreshChatting() --[[ Line: 1393 ]]
	--[[
	Upvalues:
		[1] = flag_4
		[2] = flag_6
		[3] = flag_7
		[4] = v_u_2
		[5] = UIState
	--]]
	local flag_79 = flag_4 and not (flag_6 or flag_7) or v_u_2:IsFocused()

	if UIState.Chatting ~= flag_79 then
		UIState.Chatting = flag_79
	end
end

local function open(flag_80: boolean) --[[ Line: 1400 ]]
	--[[
	Upvalues:
		[1] = flag_3
		[2] = flag_6
		[3] = InputMode
		[4] = flag_7
		[5] = flag_4
		[6] = UIState
		[7] = v_u_3
		[8] = drawTabs
		[9] = Touch
		[10] = layout
		[11] = flag_2
		[12] = Window
		[13] = entryTable
		[14] = Panel
		[15] = Input
		[16] = People
		[17] = Hint
		[18] = Tabs
		[19] = Lines
		[20] = value
		[21] = collection
		[22] = Back
		[23] = flag_5
		[24] = drawList
		[25] = v_u_2
	--]]
	if flag_3 then
		flag_6 = InputMode.isTouch()
		flag_7 = InputMode.isGamepad()
		UIState.ChatOpen = true
		v_u_3.Unread = false
		UIState.ChatUnread = false
		drawTabs()
		Touch = nil
		layout()
		local flag_81 = v_u_3 == flag_2
		local Visible_2 = entryTable[Window]

		if Visible_2 == nil then
			local v_97 = {}
			entryTable[v_146] = v_97
		end

		if Visible_2.Visible ~= true then
			Visible_2.Visible = true
			v_146.Visible = true
		end

		local Visible_3 = entryTable[Panel]

		if Visible_3 == nil then
			local v_98 = {}
			entryTable[v_147] = v_98
		end

		if Visible_3.Visible ~= true then
			Visible_3.Visible = true
			v_147.Visible = true
		end

		local flag_82 = not flag_81
		local Visible_4 = entryTable[Input]

		if Visible_4 == nil then
			local v_99 = {}
			entryTable[v_148] = v_99
		end

		if Visible_4.Visible ~= flag_82 then
			Visible_4.Visible = flag_82
			v_148.Visible = flag_82
		end

		local Visible_5 = entryTable[People]

		if Visible_5 == nil then
			local v_100 = {}
			entryTable[v_149] = v_100
		end

		if Visible_5.Visible ~= flag_81 then
			Visible_5.Visible = flag_81
			v_149.Visible = flag_81
		end

		local Visible_6 = entryTable[Hint]

		if Visible_6 == nil then
			local v_101 = {}
			entryTable[v_150] = v_101
		end

		if Visible_6.Visible ~= false then
			Visible_6.Visible = false
			v_150.Visible = false
		end

		local Visible_7 = entryTable[Tabs]

		if Visible_7 == nil then
			local v_102 = {}
			entryTable[v_151] = v_102
		end

		if Visible_7.Visible ~= true then
			Visible_7.Visible = true
			v_151.Visible = true
		end

		local flag_83 = not flag_81
		local Visible_8 = entryTable[Lines]

		if Visible_8 == nil then
			local v_103 = {}
			entryTable[v_152] = v_103
		end

		if Visible_8.Visible ~= flag_83 then
			Visible_8.Visible = flag_83
			v_152.Visible = flag_83
		end

		if -1 ~= 0 then
			local v_104 = 0 - value
			local v_105 = math.abs(v_104) < 0.01
			value = 0

			for index_29, entry_15 in v_u_3.Lines do
				entry_15.TextTransparency = 0
				entry_15.TextStrokeTransparency = 0.5
			end

			for index_30, collection_14 in collection do
				local Button_3 = collection_14.Button
				Button_3.TextTransparency = 0
				Button_3.TextStrokeTransparency = 0.5
			end

			Back.TextTransparency = 0
			Back.TextStrokeTransparency = 0.5
		end

		flag_5 = true
		Lines.CanvasPosition = Vector2.new(0, 1000000)

		if flag_81 then
			drawList()
		end

		local flag_84 = true and not (flag_6 or flag_7) or v_u_2:IsFocused()

		if UIState.Chatting ~= flag_84 then
			UIState.Chatting = flag_84
		end

		if flag_80 and not flag_81 then
			task.defer(function() --[[ Line: 1430 ]]
				--[[
				Upvalues:
					[1] = flag_4
					[2] = v_u_2
				--]]
				if flag_4 and not v_u_2:IsFocused() then
					v_u_2:CaptureFocus()
				end
			end)
		end
	end
end

local function close() --[[ Line: 1438 ]]
	--[[
	Upvalues:
		[1] = flag_4
		[2] = UIState
		[3] = flagTable
		[4] = flag_9
		[5] = flag_74
		[6] = flag_75
		[7] = Emoji
		[8] = amount_2
		[9] = flag_5
		[10] = Lines
		[11] = v_u_2
		[12] = flag_6
		[13] = flag_7
	--]]
	if flag_4 then
		UIState.ChatOpen = false
		flagTable = {}
		flag_9 = nil
		flag_74 = nil
		flag_75 = nil

		if Emoji and Emoji.Visible then
			Emoji.Visible = false
		end

		amount_2 = os.clock()
		flag_5 = true
		Lines.CanvasPosition = Vector2.new(0, 1000000)

		if v_u_2:IsFocused() then
			v_u_2:ReleaseFocus()
		end

		local flag_85 = false and not (flag_6 or flag_7) or v_u_2:IsFocused()

		if UIState.Chatting ~= flag_85 then
			UIState.Chatting = flag_85
		end
	end
end

local function toggle() --[[ Line: 1454 ]]
	--[[
	Upvalues:
		[1] = flag_4
		[2] = UIState
		[3] = flagTable
		[4] = flag_9
		[5] = flag_74
		[6] = flag_75
		[7] = Emoji
		[8] = amount_2
		[9] = flag_5
		[10] = Lines
		[11] = v_u_2
		[12] = flag_6
		[13] = flag_7
		[14] = open
	--]]
	if flag_4 then
		if not flag_4 then
			return
		end

		UIState.ChatOpen = false
		flagTable = {}
		flag_9 = nil
		flag_74 = nil
		flag_75 = nil

		if Emoji and Emoji.Visible then
			Emoji.Visible = false
		end

		amount_2 = os.clock()
		flag_5 = true
		Lines.CanvasPosition = Vector2.new(0, 1000000)

		if v_u_2:IsFocused() then
			v_u_2:ReleaseFocus()
		end

		local flag_86 = false and not (flag_6 or flag_7) or v_u_2:IsFocused()

		if UIState.Chatting ~= flag_86 then
			UIState.Chatting = flag_86
			return
		end
	else
		open(true)
	end
end
toggleTable.toggle = toggle

local function isOpen() --[[ Line: 1462 ]]
	--[[
	Upvalues:
		[1] = flag_4
	--]]
	return flag_4
end
toggleTable.isOpen = isOpen

local function pointerOver() --[[ Line: 1469 ]]
	--[[
	Upvalues:
		[1] = UserInputService
		[2] = GuiService
		[3] = Panel
	--]]
	local X = UserInputService:GetMouseLocation() - GuiService:GetGuiInset()
	local AbsolutePosition = Panel.AbsolutePosition
	local AbsoluteSize = Panel.AbsoluteSize
	local flag_87

	if X.X >= AbsolutePosition.X and (X.X <= AbsolutePosition.X + AbsoluteSize.X and X.Y >= AbsolutePosition.Y) then
		flag_87 = X.Y <= AbsolutePosition.Y + AbsoluteSize.Y
	else
		flag_87 = false
	end

	return flag_87
end

local function coreChatOff() --[[ Line: 1477 ]]
	--[[
	Upvalues:
		[1] = StarterGui
	--]]
	if StarterGui:GetCoreGuiEnabled(Enum.CoreGuiType.Chat) then
		pcall(StarterGui.SetCoreGuiEnabled, StarterGui, Enum.CoreGuiType.Chat, false)
	end
end

local function update(self: number, param_34: boolean) --[[ Line: 1486 ]]
	--[[
	Upvalues:
		[1] = StarterGui
		[2] = UIState
		[3] = flag_3
		[4] = flag_8
		[5] = Chat
		[6] = value
		[7] = GuiService
		[8] = flag_4
		[9] = flagTable
		[10] = flag_9
		[11] = flag_74
		[12] = flag_75
		[13] = Emoji
		[14] = amount_2
		[15] = flag_5
		[16] = Lines
		[17] = v_u_2
		[18] = flag_6
		[19] = flag_7
		[20] = param_2
		[21] = layout
		[22] = InputMode
		[23] = v_u_3
		[24] = flag_2
		[25] = Window
		[26] = entryTable
		[27] = Panel
		[28] = Input
		[29] = People
		[30] = Hint
		[31] = Tabs
		[32] = collectionTable
		[33] = drawClear
		[34] = Unread
		[35] = Channel
	--]]
	local flag_88

	if StarterGui:GetCoreGuiEnabled(Enum.CoreGuiType.Chat) then
		pcall(StarterGui.SetCoreGuiEnabled, StarterGui, Enum.CoreGuiType.Chat, false)
	end

	if UIState.ChatPreview == true then
		flag_88 = flag_3
	else
		flag_88 = false
	end

	if flag_88 ~= flag_8 then
		flag_8 = flag_88
		Chat.DisplayOrder = flag_88 and 11 or 6
		value = -1
	end

	local v_106 = flag_88 and true or false or (param_34 or (not UIState.Playing or UIState.MenuOpen or (UIState.Forging or UIState.Reading))) or (UIState.Talking or UIState.Frozen or (UIState.DevMenu or UIState.EditingButtons) or (UIState.Shamisen or UIState.HideUI or (UIState.ImpactFrame or GuiService.MenuIsOpen)))

	if v_106 and (flag_4 and flag_4) then
		UIState.ChatOpen = false
		flagTable = {}
		flag_9 = nil
		flag_74 = nil
		flag_75 = nil

		if Emoji and Emoji.Visible then
			Emoji.Visible = false
		end

		amount_2 = os.clock()
		flag_5 = true
		Lines.CanvasPosition = Vector2.new(0, 1000000)

		if v_u_2:IsFocused() then
			v_u_2:ReleaseFocus()
		end

		local gui = false and not (flag_6 or flag_7) or v_u_2:IsFocused()

		if UIState.Chatting ~= gui then
			UIState.Chatting = gui
		end
	end

	local gui = flag_3

	if gui then
		gui = not v_106
	end

	if Chat.Enabled ~= gui then
		Chat.Enabled = gui
	end

	if v_106 ~= param_2 then
		param_2 = v_106

		if not v_106 then
			v_106 = amount_2
			local flag_89 = os.clock() - 30
			amount_2 = math.max(v_106, flag_89)
		end
	end

	if not gui then
		return
	end

	layout()

	if flag_4 then
		gui = flag_6
	else
		gui = InputMode.isTouch()
	end

	local flag_89 = flag_4 or flag_88

	if flag_88 or flag_4 then
		flag_88 = 0
	elseif InputMode.isTouch() or UIState.Settings.ChatHidden then
		flag_88 = 1
	else
		local v_107 = (os.clock() - amount_2 - 30) / 1
		flag_88 = math.clamp(v_107, 0, 1)
	end

	v_106 = v_u_3 == flag_2
	local v_108 = Window
	local flag_90 = flag_89 or not gui
	local gui_2 = entryTable[v_108]

	if gui_2 == nil then
		local v_109 = {}
		entryTable[v_108] = v_109
	end

	if gui_2.Visible ~= flag_90 then
		gui_2.Visible = flag_90
		v_108.Visible = flag_90
	end

	v_108 = entryTable[Panel]

	if v_108 == nil then
		local v_110 = {}
		entryTable[flag_90] = v_110
	end

	if v_108.Visible ~= flag_89 then
		v_108.Visible = flag_89
		flag_90.Visible = flag_89
	end

	if flag_89 then
		local v_111 = not v_106
	else
		v_108 = flag_89
	end

	gui_2 = entryTable[Input]

	if gui_2 == nil then
		local v_112 = {}
		entryTable[flag_90] = v_112
	end

	if gui_2.Visible ~= v_108 then
		gui_2.Visible = v_108
		flag_90.Visible = v_108
	end

	local flag_91 = flag_89 and v_106
	gui_2 = entryTable[People]

	if gui_2 == nil then
		local v_113 = {}
		entryTable[flag_90] = v_113
	end

	if gui_2.Visible ~= flag_91 then
		gui_2.Visible = flag_91
		flag_90.Visible = flag_91
	end

	flag_91 = not flag_89

	if flag_91 then
		flag_91 = not gui
	end

	gui = entryTable[Hint]

	if gui == nil then
		local v_114 = {}
		entryTable[flag_90] = v_114
	end

	if gui.Visible ~= flag_91 then
		gui.Visible = flag_91
		flag_90.Visible = flag_91
	end

	if flag_88 < 1 then
		flag_91 = not v_106
	else
		flag_91 = false
	end

	gui = entryTable[Lines]

	if gui == nil then
		local v_115 = {}
		entryTable[flag_90] = v_115
	end

	if gui.Visible ~= flag_91 then
		gui.Visible = flag_91
		flag_90.Visible = flag_91
	end

	flag_91 = flag_4
	gui = entryTable[Lines]

	if gui == nil then
		local v_116 = {}
		entryTable[flag_90] = v_116
	end

	if gui.ScrollingEnabled ~= flag_91 then
		gui.ScrollingEnabled = flag_91
		flag_90.ScrollingEnabled = flag_91
	end

	flag_91 = flag_4 and 0.5 or 1
	gui = entryTable[Lines]

	if gui == nil then
		local v_117 = {}
		entryTable[flag_90] = v_117
	end

	if gui.ScrollBarImageTransparency ~= flag_91 then
		gui.ScrollBarImageTransparency = flag_91
		flag_90.ScrollBarImageTransparency = flag_91
	end

	if not flag_89 then
		if flag_88 < 1 then
			for index_31, collection_15 in collectionTable do
				if not collection_15.Unread or collection_15 == v_u_3 then
					continue
				end

				local Visible_9 = entryTable[flag_90]

				if Visible_9 == nil then
					local v_120 = {}
					entryTable[flag_90] = v_120
				end

				if Visible_9.Visible ~= true then
					Visible_9.Visible = flag_89
					flag_90.Visible = flag_89
				end

				drawClear(flag_88)

				if Emoji.Visible and (not flag_4 or v_106) then
					flagTable = {}
					flag_9 = nil
					flag_74 = nil
					flag_75 = nil

					if Emoji and Emoji.Visible then
						Emoji.Visible = false
					end
				end

				local flag_92 = not flag_4

				if flag_92 then
					if not (Unread.Unread or Channel.Unread) then
						for index_32, collection_16 in collectionTable do
							if not collection_16.Unread then
								continue
							end

							if UIState.ChatUnread ~= true then
								UIState.ChatUnread = flag_92
							end

							return
						end

						if UIState.ChatUnread ~= false then
							UIState.ChatUnread = flag_92
						end

						return
					end

					local flag_92 = true
				end

				if UIState.ChatUnread ~= flag_92 then
					UIState.ChatUnread = flag_92
				end

				return
			end

			local Visible_10 = entryTable[flag_90]

			if Visible_10 == nil then
				local v_120 = {}
				entryTable[flag_90] = v_120
			end

			if Visible_10.Visible ~= false then
				Visible_9.Visible = flag_89
				flag_90.Visible = flag_89
			end

			drawClear(flag_88)

			if Emoji.Visible and (not flag_4 or v_106) then
				flagTable = {}
				flag_9 = nil
				flag_74 = nil
				flag_75 = nil

				if Emoji and Emoji.Visible then
					Emoji.Visible = false
				end
			end

			local flag_93 = not flag_4

			if flag_93 then
				if not (Unread.Unread or Channel.Unread) then
					for index_32, collection_16 in collectionTable do
						if not collection_16.Unread then
							continue
						end

						if UIState.ChatUnread ~= true then
							UIState.ChatUnread = flag_92
						end

						return
					end

					if UIState.ChatUnread ~= false then
						UIState.ChatUnread = flag_92
					end

					return
				end

				local flag_92 = true
			end

			if UIState.ChatUnread ~= flag_93 then
				UIState.ChatUnread = flag_92
			end

			return
		end

		flag_89 = false
	end

	local Visible_11 = entryTable[Tabs]

	if Visible_11 == nil then
		local v_120 = {}
		entryTable[flag_90] = v_120
	end

	if Visible_11.Visible ~= flag_89 then
		Visible_9.Visible = flag_89
		flag_90.Visible = flag_89
	end

	drawClear(flag_88)

	if Emoji.Visible and (not flag_4 or v_106) then
		flagTable = {}
		flag_9 = nil
		flag_74 = nil
		flag_75 = nil

		if Emoji and Emoji.Visible then
			Emoji.Visible = false
		end
	end

	local flag_94 = not flag_4

	if flag_94 then
		if not (Unread.Unread or Channel.Unread) then
			for index_32, collection_16 in collectionTable do
				if not collection_16.Unread then
					continue
				end

				if UIState.ChatUnread ~= true then
					UIState.ChatUnread = flag_92
				end

				return
			end

			if UIState.ChatUnread ~= false then
				UIState.ChatUnread = flag_92
			end

			return
		end

		local flag_92 = true
	end

	if UIState.ChatUnread ~= flag_94 then
		UIState.ChatUnread = flag_92
	end
end
toggleTable.update = update

local function state() --[[ Line: 1550 ]]
	--[[
	Upvalues:
		[1] = v_u_3
		[2] = collection
		[3] = collectionTable
		[4] = collectionState
		[5] = flag_4
		[6] = UIState
		[7] = v_u_2
		[8] = flag_3
		[9] = Chat
		[10] = text
		[11] = param
		[12] = flag_2
		[13] = stateTableData
		[14] = Channel
		[15] = Window
		[16] = v_u_1
		[17] = sizes
		[18] = flag_8
		[19] = flagTable
		[20] = Emoji
		[21] = flag_9
		[22] = index
		[23] = flag_74
		[24] = flag_75
	--]]
	local guiTable = {}

	for index_33, text_9 in v_u_3.Lines do
		table.insert(guiTable, text_9.Text)
	end

	local v_121 = {}

	for index_34, collection_17 in collection do
		local state_table_6 = {
			["tonumber"] = nil,
			["ChatTextSize"] = nil,
			["Text"] = nil,
			["math"] = nil,
			["Key"] = collection_17.Key,
			["Title"] = collection_17.Button.Text,
			["Unread"] = collection_17.Unread,
			["Dot"] = collection_17.Dot.Visible
		}
		table.insert(v_121, state_table_6)
	end

	local state_table_6 = {}

	for index_35, collection_18 in collectionTable do
		local state_table_7 = {
			["Left"] = nil,
			["Bottom"] = nil,
			["Top"] = nil,
			["Text"] = nil,
			nil,
			["Other"] = index_35,
			["Name"] = collection_18.OtherName
		}
		local v_124 = collection_18.Channel

		if v_124 then
			v_124 = collection_18.Channel.Name
		end

		state_table_7.Channel = v_124
		state_table_7.Unread = collection_18.Unread
		state_table_7.Lines = #collection_18.Lines
		table.insert(state_table_6, state_table_7)
	end

	local state_table_7 = {}

	for index_36, collection_19 in collectionState do
		local v_124 = {
			["Lines"] = nil,
			["isTouch"] = nil,
			["math"] = nil,
			["UserId"] = index_36,
			["Text"] = collection_19.Button.Text,
			["Dot"] = collection_19.Dot.Visible
		}
		table.insert(state_table_7, v_124)
	end

	local v_124 = {
		["TabText"] = nil,
		["Input"] = nil,
		["Hint"] = nil,
		["Gap"] = nil,
		["floor"] = nil,
		["sizes"] = nil,
		["put"] = nil,
		["string"] = nil,
		["gsub"] = nil,
		["&"] = nil,
		["&amp;"] = nil,
		["<"] = nil,
		["&lt;"] = nil,
		[">"] = nil,
		["&gt;"] = nil,
		["escape"] = nil,
		nil,
		["Text"] = nil,
		["&quot;"] = nil,
		["\""] = nil,
		["&apos;"] = nil,
		["\'"] = nil,
		["plain"] = nil,
		["utf8"] = nil,
		["graphemes"] = nil,
		["pcall"] = nil,
		["Open"] = flag_4,
		["Typing"] = UIState.Chatting,
		["Focused"] = v_u_2:IsFocused(),
		["Allowed"] = flag_3,
		["Hidden"] = UIState.Settings.ChatHidden,
		["Shown"] = Chat.Enabled,
		["Tab"] = v_u_3.Key,
		["Picked"] = text,
		["DmWith"] = param,
		["Listing"] = v_u_3 == flag_2,
		["NameColours"] = UIState.Settings.ChatNameColours,
		["RobloxColour"] = stateTableData,
		["Conversations"] = state_table_6,
		["List"] = state_table_7
	}
	local Channel_9 = Channel.Channel

	if Channel_9 then
		Channel_9 = Channel.Channel:GetFullName()
	end

	v_124.LocalChannel = Channel_9
	v_124.Tabs = v_121
	v_124.Lines = guiTable
	v_124.Unread = UIState.ChatUnread
	v_124.Box = v_u_2.Text
	v_124.WindowPosition = Window.AbsolutePosition
	v_124.WindowSize = Window.AbsoluteSize
	v_124.Scale = v_u_1.Scale
	guiTable = sizes()
	v_124.Sizes = {
		["&quot;"] = nil,
		["isTouch"] = nil,
		["RBXWhisper:"] = nil,
		["gmatch"] = nil,
		nil,
		["%d+"] = nil,
		["UserId"] = nil,
		["Box"] = UIState.Settings.ChatSize,
		["Text"] = UIState.Settings.ChatTextSize,
		["TextSize"] = guiTable.Text,
		["Line"] = guiTable.Line,
		["Lines"] = guiTable.Lines,
		["Width"] = guiTable.Width,
		["Input"] = guiTable.Input
	}
	v_124.Preview = flag_8
	v_124.DisplayOrder = Chat.DisplayOrder
	guiTable = {}

	for index_37, flagData in flagTable do
		table.insert(guiTable, flagData[1])
	end

	v_124.Suggest = {
		["sizes"] = nil,
		["TeamColor"] = nil,
		["Color"] = nil,
		["Name"] = nil,
		["robloxColour"] = nil,
		["GetPlayerByUserId"] = nil,
		["Shown"] = Emoji.Visible,
		["Query"] = flag_9,
		["Pick"] = index,
		["Names"] = guiTable,
		["From"] = flag_74,
		["To"] = flag_75
	}
	return v_124
end

local function studioHook() --[[ Line: 1606 ]]
	--[[
	Upvalues:
		[1] = open
		[2] = flag_4
		[3] = UIState
		[4] = flagTable
		[5] = flag_9
		[6] = flag_74
		[7] = flag_75
		[8] = Emoji
		[9] = amount_2
		[10] = flag_5
		[11] = Lines
		[12] = v_u_2
		[13] = flag_6
		[14] = flag_7
		[15] = toggleTable
		[16] = send
		[17] = openConversation
		[18] = collection
		[19] = text
		[20] = flag
		[21] = param
		[22] = collectionTable
		[23] = showFeed
		[24] = flag_2
		[25] = drawList
		[26] = Names
		[27] = Channel
		[28] = makeFeed
		[29] = Unread
		[30] = addLine
		[31] = plain
		[32] = v_u_3
		[33] = InputMode
		[34] = drawTabs
		[35] = index
		[36] = drawSuggestions
		[37] = pickSuggestion
		[38] = t
		[39] = color_4
		[40] = color_3
		[41] = state
		[42] = ReplicatedStorage
	--]]
	local StudioChatInput = Instance.new("BindableFunction")
	StudioChatInput.Name = "StudioChatInput"

	local function getColourOf(self_2: string, flag_95, flag_96, param_35, flag_97) --[[ Line: 1609 ]]
		--[[
		Upvalues:
			[1] = open
			[2] = flag_4
			[3] = UIState
			[4] = flagTable
			[5] = flag_9
			[6] = flag_74
			[7] = flag_75
			[8] = Emoji
			[9] = amount_2
			[10] = flag_5
			[11] = Lines
			[12] = v_u_2
			[13] = flag_6
			[14] = flag_7
			[15] = toggleTable
			[16] = send
			[17] = openConversation
			[18] = collection
			[19] = text
			[20] = flag
			[21] = param
			[22] = collectionTable
			[23] = showFeed
			[24] = flag_2
			[25] = drawList
			[26] = Names
			[27] = Channel
			[28] = makeFeed
			[29] = Unread
			[30] = addLine
			[31] = plain
			[32] = v_u_3
			[33] = InputMode
			[34] = drawTabs
			[35] = index
			[36] = drawSuggestions
			[37] = pickSuggestion
			[38] = t
			[39] = color_4
			[40] = color_3
			[41] = state
		--]]
		if self_2 == "Open" then
			open(flag_95 ~= false)
		else
			local v_125

			if self_2 == "Close" then
				if flag_4 then
					UIState.ChatOpen = false
					flagTable = {}
					flag_9 = nil
					flag_74 = nil
					flag_75 = nil

					if Emoji and Emoji.Visible then
						Emoji.Visible = false
					end

					amount_2 = os.clock()
					flag_5 = true
					Lines.CanvasPosition = Vector2.new(0, 1000000)

					if v_u_2:IsFocused() then
						v_u_2:ReleaseFocus()
					end

					v_125 = false and not (flag_6 or flag_7) or v_u_2:IsFocused()

					if UIState.Chatting ~= v_125 then
						UIState.Chatting = v_125
					end
				end
			elseif self_2 == "Toggle" then
				toggleTable.toggle()
			elseif self_2 == "Send" then
				send((tostring(flag_95)))
			elseif self_2 == "Tab" then
				if flag_95 == "DM" and type(flag_96) == "number" then
					openConversation(flag_96)
				else
					for index_38, collection_20 in collection do
						if collection_20.Key ~= flag_95 then
							continue
						end

						local Key_5 = collection_20.Key

						if collection_20 == flag then
							if param then
								v_125 = collectionTable[param]
							else
								v_125 = nil
							end

							showFeed(v_125 or flag_2)
						else
							showFeed(collection_20)
						end
					end

					if flag_95 == "DM" then
						drawList()
					end
				end
			elseif self_2 == "Back" then
				param = nil
				showFeed(flag_2)
				drawList()
			elseif self_2 == "Hide" then
				UIState.set("ChatHidden", flag_95 == true)
			else
				local v_126

				if self_2 == "Fake" then
					v_125 = Names.colourOf

					if type(flag_96) ~= "string" or flag_96 == "" then
						flag_96 = nil
					end

					local v_127 = v_125(flag_96)

					if flag_97 == "Local" then
						v_125 = Channel
					elseif type(flag_97) == "number" then
						v_125 = collectionTable[flag_97]

						if v_125 == nil then
							v_125 = makeFeed("DM:" .. flag_97, nil, flag_97)
							collectionTable[flag_97] = v_125
						end
					else
						v_125 = Unread
					end

					if type(flag_97) == "number" and v_125.OtherName == nil then
						v_125.OtherName = tostring(flag_95)
					end

					v_126 = v_127:ToHex()
					v_127 = tostring(flag_95)
					addLine(v_125, string.format("<b><font color=\"#%s\">%s</font></b>:  %s", v_126, string.gsub(string.gsub(string.gsub(v_127, "&", "&amp;"), "<", "&lt;"), ">", "&gt;"), (plain((tostring(param_35))))))

					if v_125 ~= v_u_3 or InputMode.isTouch() and not flag_4 then
						v_125.Unread = true
					end

					amount_2 = os.clock()
					drawTabs()
				elseif self_2 == "SuggestKey" then
					if flag_95 == "Up" then
						if #flagTable > 0 then
							v_125 = index + -1
							v_126 = #flagTable
							index = math.clamp(v_125, 1, v_126)
							drawSuggestions()
						end
					elseif flag_95 == "Down" then
						if #flagTable > 0 then
							v_126 = index + 1
							v_125 = #flagTable
							index = math.clamp(v_126, 1, v_125)
							drawSuggestions()
						end
					elseif flag_95 == "Tab" or flag_95 == "Enter" then
						pickSuggestion(index)
					elseif flag_95 == "Esc" then
						flagTable = {}
						flag_9 = nil
						flag_74 = nil
						flag_75 = nil

						if Emoji and Emoji.Visible then
							Emoji.Visible = false
						end
					end
				elseif self_2 == "SuggestPick" then
					pickSuggestion(tonumber(flag_95) or 1)
				elseif self_2 == "Status" then
					v_126 = Enum.TextChatMessageStatus[flag_95]

					if v_126 == nil or (v_126 == Enum.TextChatMessageStatus.Success or v_126 == Enum.TextChatMessageStatus.Sending) then
						v_125 = nil
					elseif v_126 == Enum.TextChatMessageStatus.Floodchecked then
						v_125 = t("Sending too fast. Wait a moment.")
					else
						v_125 = t("Message not sent.")
					end

					if v_125 then
						v_126 = color_4
						addLine(Unread, v_125, v_126 or color_3)
						addLine(Channel, v_125, v_126 or color_3)

						if v_u_3.Other then
							addLine(v_u_3, v_125, v_126 or color_3)
						end

						amount_2 = os.clock()
					end

					return v_125
				end
			end
		end

		return state()
	end
	StudioChatInput.OnInvoke = getColourOf

	StudioChatInput.Parent = ReplicatedStorage
end

local function robloxOff() --[[ Line: 1680 ]]
	--[[
	Upvalues:
		[1] = StarterGui
		[2] = TextChatService
	--]]
	if StarterGui:GetCoreGuiEnabled(Enum.CoreGuiType.Chat) then
		pcall(StarterGui.SetCoreGuiEnabled, StarterGui, Enum.CoreGuiType.Chat, false)
	end

	local v_128 = TextChatService:FindFirstChildOfClass("ChatWindowConfiguration")

	if v_128 and v_128.Enabled then
		v_128.Enabled = false
	end

	v_128 = TextChatService:FindFirstChildOfClass("ChatInputBarConfiguration")

	if v_128 and v_128.Enabled then
		v_128.Enabled = false
	end
end

local function build() --[[ Line: 1692 ]]
	--[[
	Upvalues:
		[1] = Chat
		[2] = v_u_1
		[3] = Window
		[4] = Panel
		[5] = color
		[6] = Tabs
		[7] = List
		[8] = Hide
		[9] = font_2
		[10] = color_3
		[11] = UIState
		[12] = flag_4
		[13] = v_u_2
		[14] = flag_6
		[15] = Lines
		[16] = color_2
		[17] = uiStyle
		[18] = flag_5
		[19] = Input
		[20] = font
		[21] = t
		[22] = Emoji
		[23] = color_5
		[24] = index
		[25] = flagTable
		[26] = drawSuggestions
		[27] = pickSuggestion
		[28] = collectionData
		[29] = Hint
		[30] = Language
		[31] = mark
		[32] = Unread
		[33] = makeTab
		[34] = Channel
		[35] = flag
		[36] = flag_2
		[37] = makeFeed
		[38] = v_u_3
		[39] = Back
		[40] = param
		[41] = showFeed
		[42] = drawList
		[43] = People
		[44] = Nobody
		[45] = drawTabs
		[46] = localPlayer
	--]]
	Chat = Instance.new("ScreenGui")
	Chat.Name = "Chat"
	Chat.ResetOnSpawn = false
	Chat.IgnoreGuiInset = true
	Chat.ScreenInsets = Enum.ScreenInsets.DeviceSafeInsets
	Chat.DisplayOrder = 6
	Chat.Enabled = false
	v_u_1 = Instance.new("UIScale")
	v_u_1.Name = "Fit"
	v_u_1.Parent = Chat
	Window = Instance.new("Frame")
	Window.Name = "Window"
	Window.BackgroundTransparency = 1
	Window.Parent = Chat
	Panel = Instance.new("Frame")
	Panel.Name = "Panel"
	Panel.Position = UDim2.fromOffset(-8, -6)
	Panel.Size = UDim2.new(1, 48, 1, 12)
	Panel.BackgroundColor3 = color
	Panel.BackgroundTransparency = 0.45
	Panel.BorderSizePixel = 0
	Panel.ZIndex = 0
	Panel.Visible = false
	local uiStyle_2 = Instance.new("UIGradient")
	uiStyle_2.Transparency = NumberSequence.new({ NumberSequenceKeypoint.new(0, 0), NumberSequenceKeypoint.new(0.7, 0), NumberSequenceKeypoint.new(1, 1) })
	uiStyle_2.Parent = Panel
	Panel.Parent = Window
	Tabs = Instance.new("Frame")
	Tabs.Name = "Tabs"
	Tabs.BackgroundTransparency = 1
	Tabs.Parent = Window
	List = Instance.new("Frame")
	List.Name = "List"
	List.BackgroundTransparency = 1
	List.ClipsDescendants = false
	List.Parent = Tabs
	local uiStyle_3 = Instance.new("UIListLayout")
	uiStyle_3.FillDirection = Enum.FillDirection.Horizontal
	uiStyle_3.SortOrder = Enum.SortOrder.LayoutOrder
	uiStyle_3.Padding = UDim.new(0, 14)
	uiStyle_3.Parent = List
	Hide = Instance.new("TextButton")
	Hide.Name = "Hide"
	Hide.AnchorPoint = Vector2.new(1, 0)
	Hide.Position = UDim2.fromScale(1, 0)
	Hide.AutomaticSize = Enum.AutomaticSize.X
	Hide.Size = UDim2.new(0, 0, 1, 0)
	Hide.BackgroundTransparency = 1
	Hide.FontFace = font_2
	Hide.TextColor3 = color_3
	Hide.TextStrokeColor3 = color
	Hide.TextStrokeTransparency = 0.5
	Hide.AutoButtonColor = false
	Hide.Activated:Connect(function() --[[ Line: 1754 ]]
		--[[
		Upvalues:
			[1] = UIState
			[2] = flag_4
			[3] = v_u_2
			[4] = flag_6
		--]]
		UIState.set("ChatHidden", not UIState.Settings.ChatHidden)

		if flag_4 and not (v_u_2:IsFocused() or flag_6) then
			v_u_2:CaptureFocus()
		end
	end)
	Hide.Parent = Tabs
	Lines = Instance.new("ScrollingFrame")
	Lines.Name = "Lines"
	Lines.BackgroundTransparency = 1
	Lines.BorderSizePixel = 0
	Lines.AutomaticCanvasSize = Enum.AutomaticSize.Y
	Lines.CanvasSize = UDim2.new()
	Lines.ScrollBarThickness = 4
	Lines.ScrollBarImageColor3 = color_2
	Lines.ScrollingDirection = Enum.ScrollingDirection.Y
	Lines.ElasticBehavior = Enum.ElasticBehavior.Never
	Lines.Selectable = false
	Lines.Parent = Window
	uiStyle = Instance.new("UIListLayout")
	uiStyle.SortOrder = Enum.SortOrder.LayoutOrder
	uiStyle.VerticalAlignment = Enum.VerticalAlignment.Top
	uiStyle.Padding = UDim.new(0, 2)
	uiStyle.Parent = Lines

	local function keepPinned() --[[ Line: 1781 ]]
		--[[
		Upvalues:
			[1] = flag_5
			[2] = Lines
		--]]
		if flag_5 then
			Lines.CanvasPosition = Vector2.new(0, 1000000)
		end
	end

	Lines:GetPropertyChangedSignal("AbsoluteCanvasSize"):Connect(keepPinned)
	Lines:GetPropertyChangedSignal("AbsoluteWindowSize"):Connect(keepPinned)
	Lines:GetPropertyChangedSignal("CanvasPosition"):Connect(function() --[[ Line: 1788 ]]
		--[[
		Upvalues:
			[1] = Lines
			[2] = flag_5
		--]]
		local value_22 = Lines.AbsoluteCanvasSize.Y - Lines.AbsoluteWindowSize.Y
		flag_5 = Lines.CanvasPosition.Y >= value_22 - 4
	end)
	Input = Instance.new("Frame")
	Input.Name = "Input"
	Input.AnchorPoint = Vector2.new(0, 1)
	Input.Position = UDim2.fromScale(0, 1)
	Input.BackgroundColor3 = color
	Input.BackgroundTransparency = 0.25
	Input.BorderSizePixel = 0
	Input.ClipsDescendants = true
	Input.Visible = false
	Input.Parent = Window
	local frame = Instance.new("Frame")
	frame.AnchorPoint = Vector2.new(0, 1)
	frame.Position = UDim2.fromScale(0, 1)
	frame.Size = UDim2.new(1, 0, 0, 2)
	frame.BackgroundColor3 = color_2
	frame.BackgroundTransparency = 0.4
	frame.BorderSizePixel = 0
	frame.Parent = Input
	v_u_2 = Instance.new("TextBox")
	v_u_2.Name = "Box"
	v_u_2.BackgroundTransparency = 1
	v_u_2.Position = UDim2.fromOffset(8, 0)
	v_u_2.Size = UDim2.new(1, -16, 1, 0)
	v_u_2.FontFace = font
	v_u_2.TextColor3 = color_2
	v_u_2.PlaceholderColor3 = color_3
	v_u_2.TextXAlignment = Enum.TextXAlignment.Left
	v_u_2.ClearTextOnFocus = false
	v_u_2.Text = ""
	v_u_2.Parent = Input

	local function placeholder() --[[ Line: 1823 ]]
		--[[
		Upvalues:
			[1] = v_u_2
			[2] = t
		--]]
		v_u_2.PlaceholderText = t("Type a message")
	end

	v_u_2.PlaceholderText = t("Type a message")
	Emoji = Instance.new("Frame")
	Emoji.Name = "Emoji"
	Emoji.AnchorPoint = Vector2.new(0, 1)
	Emoji.BackgroundColor3 = color_5
	Emoji.BorderSizePixel = 0
	Emoji.ZIndex = 5
	Emoji.Visible = false
	local uiStyle_4 = Instance.new("UIPadding")
	uiStyle_4.PaddingTop = UDim.new(0, 4)
	uiStyle_4.PaddingBottom = UDim.new(0, 4)
	uiStyle_4.Parent = Emoji
	local uiStyle_5 = Instance.new("UIListLayout")
	uiStyle_5.SortOrder = Enum.SortOrder.LayoutOrder
	uiStyle_5.Parent = Emoji

	for index_39 = 1, 5 do
		local button = Instance.new("TextButton")
		button.Name = "Row" .. index_39
		button.Text = ""
		button.AutoButtonColor = false
		button.BackgroundTransparency = 1
		button.LayoutOrder = index_39
		button.ZIndex = 6
		button.Visible = false
		local Band = Instance.new("Frame")
		Band.Name = "Band"
		Band.Size = UDim2.fromScale(1, 1)
		Band.BackgroundColor3 = color_2
		Band.BackgroundTransparency = 1
		Band.BorderSizePixel = 0
		Band.ZIndex = 6
		Band.Parent = button
		local Bar = Instance.new("Frame")
		Bar.Name = "Bar"
		Bar.Size = UDim2.new(0, 2, 1, 0)
		Bar.BackgroundColor3 = color_2
		Bar.BorderSizePixel = 0
		Bar.ZIndex = 7
		Bar.Visible = false
		Bar.Parent = button
		local Emoji_2 = Instance.new("TextLabel")
		Emoji_2.Name = "Emoji"
		Emoji_2.BackgroundTransparency = 1
		Emoji_2.Position = UDim2.fromOffset(10, 0)
		Emoji_2.FontFace = font
		Emoji_2.ZIndex = 7
		Emoji_2.Parent = button
		local Name = Instance.new("TextLabel")
		Name.Name = "Name"
		Name.BackgroundTransparency = 1
		Name.FontFace = font
		Name.TextXAlignment = Enum.TextXAlignment.Left
		Name.TextTruncate = Enum.TextTruncate.AtEnd
		Name.TextStrokeColor3 = color
		Name.TextStrokeTransparency = 0.6
		Name.ZIndex = 7
		Name.Parent = button
		button.MouseEnter:Connect(function() --[[ Line: 1888 ]]
			--[[
			Upvalues:
				[1] = index
				[2] = index_39
				[3] = flagTable
				[4] = drawSuggestions
			--]]
			if index ~= index_39 and flagTable[index_39] then
				index = index_39
				drawSuggestions()
			end
		end)
		button.Activated:Connect(function() --[[ Line: 1894 ]]
			--[[
			Upvalues:
				[1] = pickSuggestion
				[2] = index_39
			--]]
			pickSuggestion(index_39)
		end)
		button.Parent = Emoji
		collectionData[index_39] = {
			["showFeed"] = nil,
			["Parent"] = nil,
			["os"] = nil,
			["OnScreenKeyboardVisible"] = nil,
			["tonumber"] = nil,
			["Button"] = button,
			["Band"] = Band,
			["Bar"] = Bar,
			["Emoji"] = Emoji_2,
			["Name"] = Name
		}
	end

	Emoji.Parent = Window
	Hint = Instance.new("TextLabel")
	Hint.Name = "Hint"
	Hint.AnchorPoint = Vector2.new(0, 1)
	Hint.Position = UDim2.fromScale(0, 1)
	Hint.BackgroundTransparency = 1
	Hint.FontFace = font
	Hint.TextColor3 = color_2
	Hint.TextTransparency = 0.35
	Hint.TextStrokeColor3 = color
	Hint.TextStrokeTransparency = 0.6
	Hint.TextXAlignment = Enum.TextXAlignment.Left
	Hint.TextYAlignment = Enum.TextYAlignment.Bottom
	Language.bind(Hint, mark("{key}   chat"), {
		["UDim2"] = "/"
	})
	Hint.Parent = Window
	Unread = makeTab("Global", nil, nil)
	Channel = makeTab("Local", nil, nil)
	flag = makeTab("DM", nil, nil)
	flag_2 = makeFeed("DMList", nil, nil)
	v_u_3 = Channel
	Back = Instance.new("TextButton")
	Back.Name = "Back"
	Back.AutomaticSize = Enum.AutomaticSize.X
	Back.Size = UDim2.new(0, 0, 1, 0)
	Back.BackgroundTransparency = 1
	Back.FontFace = font_2
	Back.RichText = true
	Back.TextColor3 = color_2
	Back.TextStrokeColor3 = color
	Back.TextStrokeTransparency = 0.5
	Back.TextTruncate = Enum.TextTruncate.AtEnd
	Back.AutoButtonColor = false
	Back.LayoutOrder = 10
	Back.Visible = false
	local UISizeConstraint = Instance.new("UISizeConstraint")
	UISizeConstraint.MaxSize = Vector2.new(120, (1 / 0))
	UISizeConstraint.Parent = Back
	Back.Activated:Connect(function() --[[ Line: 1941 ]]
		--[[
		Upvalues:
			[1] = param
			[2] = showFeed
			[3] = flag_2
			[4] = drawList
			[5] = v_u_2
		--]]
		param = nil
		showFeed(flag_2)
		drawList()

		if v_u_2:IsFocused() then
			v_u_2:ReleaseFocus()
		end
	end)
	Back.Parent = List
	People = Instance.new("ScrollingFrame")
	People.Name = "People"
	People.BackgroundTransparency = 1
	People.BorderSizePixel = 0
	People.AutomaticCanvasSize = Enum.AutomaticSize.Y
	People.CanvasSize = UDim2.new()
	People.ScrollBarThickness = 4
	People.ScrollBarImageColor3 = color_2
	People.ScrollBarImageTransparency = 0.5
	People.ScrollingDirection = Enum.ScrollingDirection.Y
	People.ElasticBehavior = Enum.ElasticBehavior.Never
	People.Selectable = false
	People.Visible = false
	People.Parent = Window
	local uiStyle_6 = Instance.new("UIListLayout")
	uiStyle_6.SortOrder = Enum.SortOrder.LayoutOrder
	uiStyle_6.Padding = UDim.new(0, 2)
	uiStyle_6.Parent = People
	Nobody = Instance.new("TextLabel")
	Nobody.Name = "Nobody"
	Nobody.BackgroundTransparency = 1
	Nobody.FontFace = font
	Nobody.TextColor3 = color_3
	Nobody.TextStrokeColor3 = color
	Nobody.TextStrokeTransparency = 0.5
	Nobody.TextXAlignment = Enum.TextXAlignment.Left
	Nobody.TextWrapped = true
	Nobody.LayoutOrder = 0
	Nobody.Visible = false
	Language.bind(Nobody, mark("No other players in this server."))
	Nobody.Parent = People
	Language.changed(function() --[[ Line: 1983 ]]
		--[[
		Upvalues:
			[1] = v_u_2
			[2] = t
			[3] = drawTabs
		--]]
		v_u_2.PlaceholderText = t("Type a message")
		drawTabs()
	end)
	Chat.Parent = localPlayer:WaitForChild("PlayerGui")
end

local function start() --[[ Line: 1990 ]]
	--[[
	Upvalues:
		[1] = build
		[2] = StarterGui
		[3] = TextChatService
		[4] = robloxOff
		[5] = flag_3
		[6] = localPlayer
		[7] = UIState
		[8] = flag_4
		[9] = flagTable
		[10] = flag_9
		[11] = flag_74
		[12] = flag_75
		[13] = Emoji
		[14] = amount_2
		[15] = flag_5
		[16] = Lines
		[17] = v_u_2
		[18] = flag_6
		[19] = flag_7
		[20] = onMessage
		[21] = Channel
		[22] = ReplicatedStorage
		[23] = Remotes
		[24] = Players
		[25] = drawList
		[26] = collectionTable
		[27] = v_u_3
		[28] = param
		[29] = showFeed
		[30] = flag_2
		[31] = open
		[32] = pickSuggestion
		[33] = index
		[34] = send
		[35] = UserInputService
		[36] = pointerOver
		[37] = amount_3
		[38] = fitted
		[39] = refreshSuggestions
		[40] = drawSuggestions
		[41] = Chat
		[42] = redrawNames
		[43] = drawTabs
		[44] = value
		[45] = NameStyle
		[46] = InputMode
		[47] = Touch
		[48] = RunService
		[49] = toggleTable
		[50] = openConversation
		[51] = collection
		[52] = text
		[53] = flag
		[54] = Names
		[55] = makeFeed
		[56] = Unread
		[57] = addLine
		[58] = plain
		[59] = t
		[60] = color_4
		[61] = color_3
		[62] = state
	--]]
	build()

	if StarterGui:GetCoreGuiEnabled(Enum.CoreGuiType.Chat) then
		pcall(StarterGui.SetCoreGuiEnabled, StarterGui, Enum.CoreGuiType.Chat, false)
	end

	local ChatWindowConfiguration = TextChatService:FindFirstChildOfClass("ChatWindowConfiguration")

	if ChatWindowConfiguration and ChatWindowConfiguration.Enabled then
		ChatWindowConfiguration.Enabled = false
	end

	local ChatInputBarConfiguration_2 = TextChatService:FindFirstChildOfClass("ChatInputBarConfiguration")

	if ChatInputBarConfiguration_2 and ChatInputBarConfiguration_2.Enabled then
		ChatInputBarConfiguration_2.Enabled = false
	end

	TextChatService.ChildAdded:Connect(robloxOff)

	local function readAllowed() --[[ Line: 1996 ]]
		--[[
		Upvalues:
			[1] = flag_3
			[2] = localPlayer
			[3] = UIState
			[4] = flag_4
			[5] = flagTable
			[6] = flag_9
			[7] = flag_74
			[8] = flag_75
			[9] = Emoji
			[10] = amount_2
			[11] = flag_5
			[12] = Lines
			[13] = v_u_2
			[14] = flag_6
			[15] = flag_7
		--]]
		flag_3 = localPlayer:GetAttribute("CanChat") == true
		UIState.ChatAllowed = flag_3

		if not flag_3 then
			if not flag_4 then
				return
			end

			UIState.ChatOpen = false
			flagTable = {}
			flag_9 = nil
			flag_74 = nil
			flag_75 = nil

			if Emoji and Emoji.Visible then
				Emoji.Visible = false
			end

			amount_2 = os.clock()
			flag_5 = true
			Lines.CanvasPosition = Vector2.new(0, 1000000)

			if v_u_2:IsFocused() then
				v_u_2:ReleaseFocus()
			end

			local flag_98 = false and not (flag_6 or flag_7) or v_u_2:IsFocused()

			if UIState.Chatting ~= flag_98 then
				UIState.Chatting = flag_98
			end
		end
	end

	localPlayer:GetAttributeChangedSignal("CanChat"):Connect(readAllowed)
	flag_3 = localPlayer:GetAttribute("CanChat") == true
	UIState.ChatAllowed = flag_3

	if not flag_3 and flag_4 then
		UIState.ChatOpen = false
		flagTable = {}
		flag_9 = nil
		flag_74 = nil
		flag_75 = nil

		if Emoji and Emoji.Visible then
			Emoji.Visible = false
		end

		amount_2 = os.clock()
		flag_5 = true
		Lines.CanvasPosition = Vector2.new(0, 1000000)

		if v_u_2:IsFocused() then
			v_u_2:ReleaseFocus()
		end

		local flag_99 = false and not (flag_6 or flag_7) or v_u_2:IsFocused()

		if UIState.Chatting ~= flag_99 then
			UIState.Chatting = flag_99
		end
	end

	TextChatService.MessageReceived:Connect(onMessage)
	task.spawn(function() --[[ Line: 2009 ]]
		--[[
		Upvalues:
			[1] = TextChatService
			[2] = Channel
		--]]
		local v_129 = TextChatService:WaitForChild("TextChannels", 30)

		if v_129 then
			v_129 = v_129:WaitForChild("AkayukiLocal", 30)
		end

		if v_129 and v_129:IsA("TextChannel") then
			Channel.Channel = v_129
		end
	end)
	task.spawn(function() --[[ Line: 2016 ]]
		--[[
		Upvalues:
			[1] = ReplicatedStorage
			[2] = Remotes
		--]]
		local v_130 = ReplicatedStorage:WaitForChild("Remotes", 30)

		if v_130 then
			v_130 = v_130:WaitForChild("Chat", 30)
		end

		if v_130 and v_130:IsA("RemoteFunction") then
			Remotes = v_130
		end
	end)
	Players.PlayerAdded:Connect(function() --[[ Line: 2024 ]]
		--[[
		Upvalues:
			[1] = drawList
		--]]
		task.defer(drawList)
	end)
	Players.PlayerRemoving:Connect(function(player: userdata) --[[ Line: 2027 ]]
		--[[
		Upvalues:
			[1] = collectionTable
			[2] = v_u_3
			[3] = param
			[4] = showFeed
			[5] = flag_2
			[6] = drawList
		--]]
		local Lines_5 = collectionTable[player.UserId]

		if Lines_5 then
			collectionTable[player.UserId] = nil

			if v_u_3 == Lines_5 then
				param = nil
				showFeed(flag_2)
			end

			for index_40, entry_16 in Lines_5.Lines do
				entry_16:Destroy()
			end
		end

		task.defer(drawList)
	end)
	drawList()
	v_u_2.Focused:Connect(function() --[[ Line: 2044 ]]
		--[[
		Upvalues:
			[1] = flag_4
			[2] = open
			[3] = flag_6
			[4] = flag_7
			[5] = v_u_2
			[6] = UIState
		--]]
		if not flag_4 then
			open(false)
		end

		local flag_100 = flag_4 and not (flag_6 or flag_7) or v_u_2:IsFocused()

		if UIState.Chatting ~= flag_100 then
			UIState.Chatting = flag_100
		end
	end)
	v_u_2.FocusLost:Connect(function(enterPressed: boolean, inputThatCausedFocusLoss: userdata?) --[[ Line: 2050 ]]
		--[[
		Upvalues:
			[1] = flag_4
			[2] = flag_6
			[3] = flag_7
			[4] = v_u_2
			[5] = UIState
			[6] = Emoji
			[7] = pickSuggestion
			[8] = index
			[9] = flagTable
			[10] = flag_9
			[11] = flag_74
			[12] = flag_75
			[13] = send
			[14] = amount_2
			[15] = flag_5
			[16] = Lines
		--]]
		local flag_101 = flag_4 and not (flag_6 or flag_7) or v_u_2:IsFocused()

		if UIState.Chatting ~= flag_101 then
			UIState.Chatting = flag_101
		end

		if enterPressed and Emoji.Visible then
			pickSuggestion(index)
			return
		elseif enterPressed or (not Emoji.Visible or (not inputThatCausedFocusLoss or inputThatCausedFocusLoss.KeyCode ~= Enum.KeyCode.Escape)) then
			if enterPressed then
				v_u_2.Text = ""
				send(v_u_2.Text)

				if not flag_6 then
					if not flag_4 then
						return
					end

					UIState.ChatOpen = false
					flagTable = {}
					flag_9 = nil
					flag_74 = nil
					flag_75 = nil

					if Emoji and Emoji.Visible then
						Emoji.Visible = false
					end

					amount_2 = os.clock()
					flag_5 = true
					Lines.CanvasPosition = Vector2.new(0, 1000000)

					if v_u_2:IsFocused() then
						v_u_2:ReleaseFocus()
					end

					local flag_102 = false and not (flag_6 or flag_7) or v_u_2:IsFocused()

					if UIState.Chatting ~= flag_102 then
						UIState.Chatting = flag_102
					end
				end

				return
			elseif flag_7 then
				if flag_4 then
					UIState.ChatOpen = false
					flagTable = {}
					flag_9 = nil
					flag_74 = nil
					flag_75 = nil

					if Emoji and Emoji.Visible then
						Emoji.Visible = false
					end

					amount_2 = os.clock()
					flag_5 = true
					Lines.CanvasPosition = Vector2.new(0, 1000000)

					if v_u_2:IsFocused() then
						v_u_2:ReleaseFocus()
					end

					local flag_103 = false and not (flag_6 or flag_7) or v_u_2:IsFocused()

					if UIState.Chatting ~= flag_103 then
						UIState.Chatting = flag_103
					end
				end
			else
				if not flag_6 and (inputThatCausedFocusLoss and inputThatCausedFocusLoss.KeyCode == Enum.KeyCode.Escape) then
					if not flag_4 then
						return
					end

					UIState.ChatOpen = false
					flagTable = {}
					flag_9 = nil
					flag_74 = nil
					flag_75 = nil

					if Emoji and Emoji.Visible then
						Emoji.Visible = false
					end

					amount_2 = os.clock()
					flag_5 = true
					Lines.CanvasPosition = Vector2.new(0, 1000000)

					if v_u_2:IsFocused() then
						v_u_2:ReleaseFocus()
					end

					local flag_104 = false and not (flag_6 or flag_7) or v_u_2:IsFocused()

					if UIState.Chatting ~= flag_104 then
						UIState.Chatting = flag_104
					end
				end

				return
			end
		else
			flagTable = {}
			flag_9 = nil
			flag_74 = nil
			flag_75 = nil

			if Emoji and Emoji.Visible then
				Emoji.Visible = false
			end

			task.defer(function() --[[ Line: 2060 ]]
				--[[
				Upvalues:
					[1] = flag_4
					[2] = v_u_2
				--]]
				if flag_4 and not v_u_2:IsFocused() then
					v_u_2:CaptureFocus()
				end
			end)
			return
		end
	end)
	UserInputService.InputBegan:Connect(function(input: userdata) --[[ Line: 2092 ]]
		--[[
		Upvalues:
			[1] = flag_4
			[2] = flag_6
			[3] = pointerOver
			[4] = UIState
			[5] = flagTable
			[6] = flag_9
			[7] = flag_74
			[8] = flag_75
			[9] = Emoji
			[10] = amount_2
			[11] = flag_5
			[12] = Lines
			[13] = v_u_2
			[14] = flag_7
		--]]
		if flag_4 and (not flag_6 and (input.UserInputType == Enum.UserInputType.MouseButton1 and not pointerOver())) then
			if not flag_4 then
				return
			end

			UIState.ChatOpen = false
			flagTable = {}
			flag_9 = nil
			flag_74 = nil
			flag_75 = nil

			if Emoji and Emoji.Visible then
				Emoji.Visible = false
			end

			amount_2 = os.clock()
			flag_5 = true
			Lines.CanvasPosition = Vector2.new(0, 1000000)

			if v_u_2:IsFocused() then
				v_u_2:ReleaseFocus()
			end

			local flag_105 = false and not (flag_6 or flag_7) or v_u_2:IsFocused()

			if UIState.Chatting ~= flag_105 then
				UIState.Chatting = flag_105
			end
		end
	end)
	v_u_2:GetPropertyChangedSignal("Text"):Connect(function() --[[ Line: 2097 ]]
		--[[
		Upvalues:
			[1] = v_u_2
			[2] = amount_3
			[3] = fitted
			[4] = refreshSuggestions
		--]]
		local v_131 = v_u_2.Text

		if v_131 == "/" and os.clock() < amount_3 then
			amount_3 = 0
			v_u_2.Text = ""
			return
		elseif string.find(v_131, "\t", 1, true) then
			v_u_2.Text = string.gsub(v_131, "\t", "")
			return
		elseif #v_131 > 200 then
			v_u_2.Text = fitted(v_131)
		else
			v_131 = v_u_2
			local textXalignment

			if v_u_2.TextBounds.X > v_u_2.AbsoluteSize.X then
				textXalignment = Enum.TextXAlignment.Right
			else
				textXalignment = Enum.TextXAlignment.Left
			end

			v_131.TextXAlignment = textXalignment
			refreshSuggestions()
		end
	end)
	UserInputService.InputBegan:Connect(function(input_2: userdata) --[[ Line: 2117 ]]
		--[[
		Upvalues:
			[1] = Emoji
			[2] = v_u_2
			[3] = flagTable
			[4] = index
			[5] = drawSuggestions
			[6] = pickSuggestion
			[7] = flag_9
			[8] = flag_74
			[9] = flag_75
		--]]
		if Emoji.Visible and v_u_2:IsFocused() then
			local KeyCode = input_2.KeyCode

			if KeyCode == Enum.KeyCode.Up or KeyCode == Enum.KeyCode.Down then
				local CursorPosition_4 = v_u_2.CursorPosition
				local value_23 = KeyCode == Enum.KeyCode.Up and -1 or 1

				if #flagTable > 0 then
					local v_132 = index + value_23
					local v_133 = #flagTable
					index = math.clamp(v_132, 1, v_133)
					drawSuggestions()
				end

				task.defer(function() --[[ Line: 2125 ]]
					--[[
					Upvalues:
						[1] = v_u_2
						[2] = CursorPosition_4
					--]]
					if v_u_2:IsFocused() and CursorPosition_4 > 0 then
						local Box = v_u_2
						local v_134 = #v_u_2.Text + 1
						Box.CursorPosition = math.min(CursorPosition_4, v_134)
					end
				end)
				return
			elseif KeyCode == Enum.KeyCode.Tab then
				task.defer(pickSuggestion, index)
			elseif KeyCode == Enum.KeyCode.Left or (KeyCode == Enum.KeyCode.Right or (KeyCode == Enum.KeyCode.Home or KeyCode == Enum.KeyCode.End)) then
				flagTable = {}
				flag_9 = nil
				flag_74 = nil
				flag_75 = nil

				if Emoji and Emoji.Visible then
					Emoji.Visible = false
				end
			end
		else
			return
		end
	end)
	UserInputService.InputBegan:Connect(function(input_3: userdata, flag_106: boolean) --[[ Line: 2136 ]]
		--[[
		Upvalues:
			[1] = flag_3
			[2] = Chat
			[3] = flag_4
			[4] = amount_3
			[5] = open
			[6] = v_u_2
			[7] = v_u_3
			[8] = flag_2
		--]]
		if flag_106 or input_3.KeyCode ~= Enum.KeyCode.Slash then
			return
		elseif flag_3 and (Chat.Enabled and not flag_4) then
			amount_3 = os.clock() + 0.3
			open(true)
		elseif flag_4 and (not v_u_2:IsFocused() and v_u_3 ~= flag_2) then
			amount_3 = os.clock() + 0.3
			v_u_2:CaptureFocus()
		end
	end)
	UIState.changed(function(flag_107: string) --[[ Line: 2149 ]]
		--[[
		Upvalues:
			[1] = redrawNames
			[2] = drawList
			[3] = drawTabs
			[4] = value
			[5] = Emoji
			[6] = drawSuggestions
		--]]
		if flag_107 == "ChatNameColours" then
			redrawNames()
			drawList()
		end

		if flag_107 == "ChatHidden" then
			drawTabs()
			value = -1
		end

		if (flag_107 == "ChatSize" or flag_107 == "ChatTextSize") and Emoji.Visible then
			drawSuggestions()
		end
	end)
	NameStyle.changed(function() --[[ Line: 2162 ]]
		--[[
		Upvalues:
			[1] = redrawNames
			[2] = drawList
		--]]
		redrawNames()
		drawList()
	end)
	InputMode.changed(function() --[[ Line: 2166 ]]
		--[[
		Upvalues:
			[1] = Touch
		--]]
		Touch = nil
	end)

	if RunService:IsStudio() and RunService:IsRunning() then
		local StudioChatInput_2 = Instance.new("BindableFunction")
		StudioChatInput_2.Name = "StudioChatInput"

		local function getColourOf_2(self_3: string, flag_108, flag_109, param_36, flag_110) --[[ Line: 1609 ]]
			--[[
			Upvalues:
				[1] = open
				[2] = flag_4
				[3] = UIState
				[4] = flagTable
				[5] = flag_9
				[6] = flag_74
				[7] = flag_75
				[8] = Emoji
				[9] = amount_2
				[10] = flag_5
				[11] = Lines
				[12] = v_u_2
				[13] = flag_6
				[14] = flag_7
				[15] = toggleTable
				[16] = send
				[17] = openConversation
				[18] = collection
				[19] = text
				[20] = flag
				[21] = param
				[22] = collectionTable
				[23] = showFeed
				[24] = flag_2
				[25] = drawList
				[26] = Names
				[27] = Channel
				[28] = makeFeed
				[29] = Unread
				[30] = addLine
				[31] = plain
				[32] = v_u_3
				[33] = InputMode
				[34] = drawTabs
				[35] = index
				[36] = drawSuggestions
				[37] = pickSuggestion
				[38] = t
				[39] = color_4
				[40] = color_3
				[41] = state
			--]]
			if self_3 == "Open" then
				open(flag_108 ~= false)
			else
				local v_135

				if self_3 == "Close" then
					if flag_4 then
						UIState.ChatOpen = false
						flagTable = {}
						flag_9 = nil
						flag_74 = nil
						flag_75 = nil

						if Emoji and Emoji.Visible then
							Emoji.Visible = false
						end

						amount_2 = os.clock()
						flag_5 = true
						Lines.CanvasPosition = Vector2.new(0, 1000000)

						if v_u_2:IsFocused() then
							v_u_2:ReleaseFocus()
						end

						v_135 = false and not (flag_6 or flag_7) or v_u_2:IsFocused()

						if UIState.Chatting ~= v_135 then
							UIState.Chatting = v_135
						end
					end
				elseif self_3 == "Toggle" then
					toggleTable.toggle()
				elseif self_3 == "Send" then
					send((tostring(flag_108)))
				elseif self_3 == "Tab" then
					if flag_108 == "DM" and type(flag_109) == "number" then
						openConversation(flag_109)
					else
						for index_41, collection_21 in collection do
							if collection_21.Key ~= flag_108 then
								continue
							end

							local Key_6 = collection_21.Key

							if collection_21 == flag then
								if param then
									v_135 = collectionTable[param]
								else
									v_135 = nil
								end

								showFeed(v_135 or flag_2)
							else
								showFeed(collection_21)
							end
						end

						if flag_108 == "DM" then
							drawList()
						end
					end
				elseif self_3 == "Back" then
					param = nil
					showFeed(flag_2)
					drawList()
				elseif self_3 == "Hide" then
					UIState.set("ChatHidden", flag_108 == true)
				else
					local v_136

					if self_3 == "Fake" then
						v_135 = Names.colourOf

						if type(flag_109) ~= "string" or flag_109 == "" then
							flag_109 = nil
						end

						local v_137 = v_135(flag_109)

						if flag_110 == "Local" then
							v_135 = Channel
						elseif type(flag_110) == "number" then
							v_135 = collectionTable[flag_110]

							if v_135 == nil then
								v_135 = makeFeed("DM:" .. flag_110, nil, flag_110)
								collectionTable[flag_110] = v_135
							end
						else
							v_135 = Unread
						end

						if type(flag_110) == "number" and v_135.OtherName == nil then
							v_135.OtherName = tostring(flag_108)
						end

						v_136 = v_137:ToHex()
						v_137 = tostring(flag_108)
						addLine(v_135, string.format("<b><font color=\"#%s\">%s</font></b>:  %s", v_136, string.gsub(string.gsub(string.gsub(v_137, "&", "&amp;"), "<", "&lt;"), ">", "&gt;"), (plain((tostring(param_36))))))

						if v_135 ~= v_u_3 or InputMode.isTouch() and not flag_4 then
							v_135.Unread = true
						end

						amount_2 = os.clock()
						drawTabs()
					elseif self_3 == "SuggestKey" then
						if flag_108 == "Up" then
							if #flagTable > 0 then
								v_135 = index + -1
								v_136 = #flagTable
								index = math.clamp(v_135, 1, v_136)
								drawSuggestions()
							end
						elseif flag_108 == "Down" then
							if #flagTable > 0 then
								v_136 = index + 1
								v_135 = #flagTable
								index = math.clamp(v_136, 1, v_135)
								drawSuggestions()
							end
						elseif flag_108 == "Tab" or flag_108 == "Enter" then
							pickSuggestion(index)
						elseif flag_108 == "Esc" then
							flagTable = {}
							flag_9 = nil
							flag_74 = nil
							flag_75 = nil

							if Emoji and Emoji.Visible then
								Emoji.Visible = false
							end
						end
					elseif self_3 == "SuggestPick" then
						pickSuggestion(tonumber(flag_108) or 1)
					elseif self_3 == "Status" then
						v_136 = Enum.TextChatMessageStatus[flag_108]

						if v_136 == nil or (v_136 == Enum.TextChatMessageStatus.Success or v_136 == Enum.TextChatMessageStatus.Sending) then
							v_135 = nil
						elseif v_136 == Enum.TextChatMessageStatus.Floodchecked then
							v_135 = t("Sending too fast. Wait a moment.")
						else
							v_135 = t("Message not sent.")
						end

						if v_135 then
							v_136 = color_4
							addLine(Unread, v_135, v_136 or color_3)
							addLine(Channel, v_135, v_136 or color_3)

							if v_u_3.Other then
								addLine(v_u_3, v_135, v_136 or color_3)
							end

							amount_2 = os.clock()
						end

						return v_135
					end
				end
			end

			return state()
		end
		StudioChatInput_2.OnInvoke = getColourOf_2

		StudioChatInput_2.Parent = ReplicatedStorage
	end
end
toggleTable.start = start

return toggleTable
