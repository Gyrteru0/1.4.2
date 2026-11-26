-- [[ game.StarterPlayer.StarterPlayerScripts.Client.TouchLook ]]
-- Decompiled with x2125.xyz
local ReplicatedStorage = game:GetService("ReplicatedStorage")
local TextService = game:GetService("TextService")
local Shared = ReplicatedStorage:WaitForChild("Shared")
local Lang = require(Shared.Lang)
local Language = require(script.Parent.Language)
local mark = Lang.mark
local t = Language.t
local state_table = {
	["INK"] = Color3.fromRGB(16, 14, 14),
	["PAPER"] = Color3.fromRGB(245, 242, 235),
	["RED"] = Color3.fromRGB(188, 34, 40),
	["FONT"] = Font.new("rbxasset://fonts/families/GothamSSm.json", Enum.FontWeight.Bold),
	["FILL_CLEAR"] = 0.4,
	["EDGE_CLEAR"] = 0.35,
	["EDGE"] = 1.5,
	["SMALL"] = 8
}
local uDim = UDim.new(0.5, 0)
local config = {
	["PAPER"] = nil,
	["Color"] = nil,
	["EDGE_CLEAR"] = nil,
	["Transparency"] = nil,
	["EDGE"] = nil,
	["Thickness"] = nil,
	["dress"] = nil,
	["FindFirstChild"] = nil,
	["Visible"] = nil,
	["Position"] = nil,
	["UDim2"] = nil,
	["DASH"] = {
		["TextBounds"] = nil,
		["fromOffset"] = 15,
		["placeSmall"] = nil,
		["Size"] = Vector2.new(64, 64),
		["Radius"] = uDim
	},
	["SHEATH"] = {
		["TextBounds"] = nil,
		["fromOffset"] = 10,
		["placeSmall"] = nil,
		["Size"] = Vector2.new(56, 56),
		["Radius"] = uDim
	},
	["SECOND"] = {
		["TextBounds"] = nil,
		["fromOffset"] = 11,
		["placeSmall"] = nil,
		["Size"] = Vector2.new(56, 56),
		["Radius"] = uDim
	},
	["KICK"] = {
		["TextBounds"] = nil,
		["fromOffset"] = 12,
		["placeSmall"] = nil,
		["Size"] = Vector2.new(56, 56),
		["Radius"] = uDim
	},
	["WIPE"] = {
		["TextBounds"] = nil,
		["fromOffset"] = 12,
		["placeSmall"] = nil,
		["Size"] = Vector2.new(56, 56),
		["Radius"] = uDim
	},
	["DUEL"] = {
		["TextBounds"] = nil,
		["fromOffset"] = 12,
		["placeSmall"] = nil,
		["Size"] = Vector2.new(56, 56),
		["Radius"] = uDim
	},
	["SWAP"] = {
		["TextBounds"] = nil,
		["fromOffset"] = 11,
		["placeSmall"] = nil,
		["Size"] = Vector2.new(56, 56),
		["Radius"] = uDim
	},
	["LOCK"] = {
		["TextBounds"] = nil,
		["fromOffset"] = 12,
		["placeSmall"] = nil,
		["Size"] = Vector2.new(112, 40),
		["Radius"] = UDim.new(0, 10)
	},
	["MENU"] = {
		["TextBounds"] = nil,
		["fromOffset"] = 12,
		["placeSmall"] = nil,
		["Size"] = Vector2.new(66, 30),
		["Radius"] = UDim.new(0, 8)
	},
	["BOARD"] = {
		["TextBounds"] = nil,
		["fromOffset"] = 12,
		["placeSmall"] = nil,
		["Size"] = Vector2.new(66, 30),
		["Radius"] = UDim.new(0, 8)
	},
	["CHAT"] = {
		["TextBounds"] = nil,
		["fromOffset"] = 12,
		["placeSmall"] = nil,
		["Size"] = Vector2.new(66, 30),
		["Radius"] = UDim.new(0, 8)
	}
}
state_table.BUTTONS = config
local v_1 = {
	[mark("SHEATHE")] = {
		["TextTransparency"] = "SHEATH",
		["ZIndex"] = nil,
		["Small"] = mark("hold: unequip")
	},
	[mark("UNEQUIP")] = {
		["TextTransparency"] = "SHEATH",
		["ZIndex"] = nil,
		["Small"] = mark("hold")
	},
	[mark("EQUIP")] = {
		["TextTransparency"] = "SHEATH"
	},
	[mark("DASH")] = {
		["TextTransparency"] = "DASH"
	},
	[mark("KICK")] = {
		["TextTransparency"] = "KICK"
	},
	[mark("CALM DRAW")] = {
		["TextTransparency"] = "SECOND",
		["smallSize"] = nil,
		["Words"] = mark("CALM\nDRAW")
	},
	[mark("WIPE")] = {
		["TextTransparency"] = "WIPE"
	},
	[mark("BOW")] = {
		["TextTransparency"] = "DUEL"
	},
	[mark("HIP SWAP")] = {
		["TextTransparency"] = "SWAP",
		["smallSize"] = nil,
		["Words"] = mark("HIP\nSWAP")
	},
	[mark("LOCK ON")] = {
		["TextTransparency"] = "LOCK",
		["ZIndex"] = nil,
		["Small"] = mark("tap to turn on")
	},
	[mark("LOCKED ON")] = {
		["TextTransparency"] = "LOCK",
		["ZIndex"] = nil,
		["Small"] = mark("tap: next · hold: off")
	},
	[mark("MENU")] = {
		["TextTransparency"] = "MENU"
	},
	[mark("BOARD")] = {
		["TextTransparency"] = "BOARD"
	},
	[mark("CHAT")] = {
		["TextTransparency"] = "CHAT"
	}
}
state_table.WORDS = v_1

local function small(self: string, param: number?) --[[ Line: 91 ]]
	--[[
	Upvalues:
		[1] = state_table
	--]]
	local param_2 = param or state_table.SMALL
	return "<br/><font size=\"" .. math.floor(param_2) .. "\">" .. self .. "</font>"
end
state_table.small = small

local function text(Words: string, param_3: number?) --[[ Line: 97 ]]
	--[[
	Upvalues:
		[1] = state_table
		[2] = t
	--]]
	local Small_2 = state_table.WORDS[Words]

	if Small_2 and Small_2.Words then
		Words = Small_2.Words
	end

	local v_2 = t(Words)

	if Small_2 and Small_2.Small then
		return v_2 .. state_table.small(t(Small_2.Small), param_3)
	else
		return v_2
	end
end
state_table.text = text

local function specOf(self_2: string) --[[ Line: 107 ]]
	--[[
	Upvalues:
		[1] = state_table
	--]]
	local Button_2 = state_table.WORDS[self_2]

	if Button_2 then
		return state_table.BUTTONS[Button_2.Button]
	else
		return nil
	end
end
state_table.specOf = specOf

local function sized(self_3: string, value: number) --[[ Line: 119 ]]
	--[[
	Upvalues:
		[1] = state_table
	--]]
	local Radius = state_table.BUTTONS[self_3]

	local function grown(value_2: number) --[[ Line: 121 ]]
		--[[
		Upvalues:
			[1] = value
		--]]
		local v_3 = value_2 * value + 0.5
		return math.floor(v_3)
	end

	local v_4 = Radius.Size.X * value + 0.5
	local v_5 = math.floor(v_4)
	local v_6 = Radius.Size.Y * value + 0.5
	local vector2 = Vector2.new(v_5, (math.floor(v_6)))
	local v_7

	if Radius.Radius.Scale > 0 then
		v_7 = Radius.Radius
	else
		local v_8 = Radius.Radius.Offset * value + 0.5
		v_7 = UDim.new(0, (math.floor(v_8)))
	end

	local v_9 = Radius.Text * value + 0.5
	local v_10 = math.floor(v_9)
	local v_11 = math.max(7, v_10)
	local v_12 = state_table.SMALL * value + 0.5
	local v_13 = math.floor(v_12)
	return vector2, v_11, v_7, math.max(6, v_13)
end
state_table.sized = sized

local function dress(self_4: userdata, param_4: userdata, value_3: number?) --[[ Line: 131 ]]
	--[[
	Upvalues:
		[1] = state_table
	--]]
	self_4.BackgroundColor3 = state_table.INK
	self_4.BackgroundTransparency = state_table.FILL_CLEAR
	self_4.BorderSizePixel = 0
	local uiStyle = Instance.new("UICorner")
	uiStyle.CornerRadius = param_4
	uiStyle.Parent = self_4
	uiStyle = Instance.new("UIStroke")
	uiStyle.ApplyStrokeMode = Enum.ApplyStrokeMode.Border
	uiStyle.Color = state_table.PAPER
	uiStyle.Transparency = state_table.EDGE_CLEAR
	uiStyle.Thickness = state_table.EDGE * (value_3 or 1)
	uiStyle.Parent = self_4
	return uiStyle
end
state_table.dress = dress

local function placeSmall(delta: userdata) --[[ Line: 150 ]]
	local Small_3 = delta:FindFirstChild("Small")

	if Small_3 == nil or not Small_3.Visible then
		if delta.Position ~= UDim2.new() then
			delta.Position = UDim2.new()
		end
	else
		local Y = delta.AbsoluteSize.Y
		local value_4 = Y <= 0 and 0.2 or delta.TextBounds.Y / 2 / Y
		local v_14 = Small_3.TextSize / 2 + 0.5
		delta.Position = UDim2.fromOffset(0, -math.floor(v_14))
		Small_3.Position = UDim2.new(0, 0, 0.5 + value_4, 0)
		Small_3.Size = UDim2.new(1, 0, 0, Small_3.TextSize + 2)
	end
end

local function label(self_5: number) --[[ Line: 167 ]]
	--[[
	Upvalues:
		[1] = state_table
		[2] = placeSmall
	--]]
	local labelTable = Instance.new("TextLabel")
	labelTable.BackgroundTransparency = 1
	labelTable.Size = UDim2.fromScale(1, 1)
	labelTable.FontFace = state_table.FONT
	labelTable.TextSize = self_5
	labelTable.TextColor3 = state_table.PAPER
	labelTable.TextWrapped = true
	labelTable.RichText = true
	local Small = Instance.new("TextLabel")
	Small.Name = "Small"
	Small.BackgroundTransparency = 1
	Small.FontFace = state_table.FONT
	Small.TextSize = state_table.SMALL
	Small.TextColor3 = labelTable.TextColor3
	Small.TextYAlignment = Enum.TextYAlignment.Top
	Small.Text = ""
	Small.Visible = false
	Small.Parent = labelTable

	for index, entry in { "TextColor3", "TextTransparency", "ZIndex" } do
		labelTable:GetPropertyChangedSignal(entry):Connect(function() --[[ Line: 189 ]]
			--[[
			Upvalues:
				[1] = Small
				[2] = entry
				[3] = labelTable
			--]]
			Small[entry] = labelTable[entry]
		end)
	end

	labelTable:GetPropertyChangedSignal("TextBounds"):Connect(function() --[[ Line: 193 ]]
		--[[
		Upvalues:
			[1] = placeSmall
			[2] = labelTable
		--]]
		placeSmall(labelTable)
	end)
	labelTable:GetPropertyChangedSignal("AbsoluteSize"):Connect(function() --[[ Line: 196 ]]
		--[[
		Upvalues:
			[1] = placeSmall
			[2] = labelTable
		--]]
		placeSmall(labelTable)
	end)
	return labelTable
end
state_table.label = label

local function show(self_6: userdata, param_5: string) --[[ Line: 204 ]]
	--[[
	Upvalues:
		[1] = state_table
		[2] = placeSmall
	--]]
	local Small_4, flag_4 = string.match(param_5, "^(.-)<br/>(.*)$")
	local flag, flag_2

	if flag_4 then
		local v_16
		flag, v_16 = string.match(flag_4, "^<font size=\"(%d+)\">(.*)</font>$")
		flag_2 = tonumber(flag)
		flag = v_16 or flag_4
	else
		flag = nil
		flag_2 = nil
	end

	self_6.Text = Small_4 or param_5
	Small_4 = self_6:FindFirstChild("Small")

	if Small_4 then
		Small_4.Text = flag or ""
		Small_4.TextSize = flag_2 or state_table.SMALL

		if flag == nil then
			flag_2 = false
		else
			flag_2 = flag ~= ""
		end

		Small_4.Visible = flag_2
	end

	placeSmall(self_6)
end
state_table.show = show

local function smallSize(self_7: userdata, flag_3: number) --[[ Line: 223 ]]
	--[[
	Upvalues:
		[1] = placeSmall
	--]]
	local Small_5 = self_7:FindFirstChild("Small")

	if Small_5 and Small_5.TextSize ~= flag_3 then
		Small_5.TextSize = flag_3
		placeSmall(self_7)
	end
end
state_table.smallSize = smallSize

local function shown(self_8: userdata) --[[ Line: 233 ]]
	local Small_6 = self_8:FindFirstChild("Small")

	if Small_6 and Small_6.Visible then
		return self_8.Text .. "\n" .. Small_6.Text
	else
		return self_8.Text
	end
end
state_table.shown = shown

local function fit(self_9: userdata, value_5: number, value_6: number) --[[ Line: 246 ]]
	--[[
	Upvalues:
		[1] = TextService
	--]]
	local value_7 = value_6 - 4
	local v_17 = string.split(self_9.Text, "<br/>")[1]
	local X

	for index_2 in string.gmatch(v_17, "%S+") do
		X = TextService:GetTextSize(index_2, value_5, Enum.Font.GothamBold, Vector2.new(10000, 10000)).X
		local value_8 = math.max(value_8, X)
	end

	if value_7 > 0 and value_7 < 0 then
		X = value_5 * value_7 / value_8
		local value_8 = math.floor(X)
		value_5 = math.max(7, value_8)
	end

	if self_9.TextSize ~= value_5 then
		self_9.TextSize = value_5
	end
end
state_table.fit = fit

local function draw(self_10: string, value_9: number) --[[ Line: 265 ]]
	--[[
	Upvalues:
		[1] = state_table
	--]]
	local Radius_2 = state_table.specOf(self_10) or state_table.BUTTONS.WIPE
	local Button = Instance.new("Frame")
	Button.Name = "Button"
	local v_18 = Radius_2.Size.X * value_9
	local v_19 = math.floor(v_18)
	v_18 = Radius_2.Size.Y * value_9
	Button.Size = UDim2.fromOffset(v_19, (math.floor(v_18)))
	state_table.dress(Button, Radius_2.Radius, value_9)
	v_19 = state_table.label(Radius_2.Text * value_9)
	state_table.show(v_19, state_table.text(self_10, state_table.SMALL * value_9))
	v_19.Parent = Button
	state_table.fit(v_19, Radius_2.Text * value_9, Radius_2.Size.X * value_9)
	return Button, v_19
end
state_table.draw = draw

return state_table
