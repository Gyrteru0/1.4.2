-- [[ game.StarterPlayer.StarterPlayerScripts.Client.Advent ]]
-- Decompiled with x2125.xyz
local Players = game:GetService("Players")
local ReplicatedStorage = game:GetService("ReplicatedStorage")
local RunService = game:GetService("RunService")
local HttpService = game:GetService("HttpService")
local Shared = ReplicatedStorage:WaitForChild("Shared")
local Christmas = require(Shared.Christmas)
local Economy = require(Shared.Economy)
local Lang = require(Shared.Lang)
local Outfits = require(Shared.Outfits)
local Language = require(script.Parent.Language)
local mark = Lang.mark
local t = Language.t
local vector2 = Vector2.new(70, 74)
local color = Color3.fromRGB(236, 231, 221)
local localPlayer = Players.LocalPlayer
local rewardTextTable = {}
local collection = {}
local Visible = nil
local param = nil
local entry = {}

local function grouped(value: number) --[[ Line: 75 ]]
	local v_1 = value + 0.5
	local v_2 = math.floor(v_1)
	v_1 = string.reverse((tostring(v_2)))
	v_2 = string.reverse((string.gsub(v_1, "(%d%d%d)", "%1,")))
	return string.gsub(v_2, "^,", "")
end

local function now() --[[ Line: 82 ]]
	--[[
	Upvalues:
		[1] = RunService
		[2] = ReplicatedStorage
		[3] = HttpService
	--]]
	local ChristmasPretend

	if RunService:IsStudio() then
		ChristmasPretend = ReplicatedStorage:GetAttribute("ChristmasPretend")
	else
		ChristmasPretend = nil
	end

	if type(ChristmasPretend) == "string" then
		local v_3, v_4 = pcall(HttpService.JSONDecode, HttpService, ChristmasPretend)

		if v_3 and type(v_4) == "table" then
			v_3 = v_4.At

			if type(v_3) == "number" then
				v_3 = v_4.Since

				if type(v_3) == "number" then
					return v_4.At + (workspace:GetServerTimeNow() - v_4.Since)
				end
			end
		end
	end

	return workspace:GetServerTimeNow()
end
rewardTextTable.now = now

local function shown() --[[ Line: 95 ]]
	--[[
	Upvalues:
		[1] = rewardTextTable
		[2] = Christmas
		[3] = localPlayer
	--]]
	local flag = rewardTextTable.now()

	if Christmas.releasedFor(localPlayer, flag) then
		return Christmas.calendarYear(flag)
	else
		return nil
	end
end
rewardTextTable.shown = shown

local function saved() --[[ Line: 104 ]]
	--[[
	Upvalues:
		[1] = localPlayer
		[2] = HttpService
	--]]
	local Advent = localPlayer:GetAttribute("Advent")

	if type(Advent) == "string" then
		local JSONDecode, v_5 = pcall(HttpService.JSONDecode, HttpService, Advent)

		if JSONDecode and type(v_5) == "table" then
			JSONDecode = {}
			local Opened = v_5.Opened

			for index, entry_2 in type(Opened) ~= "table" and {} or v_5.Opened do
				if type(entry_2) ~= "number" then
					continue
				end

				table.insert(JSONDecode, entry_2)
			end

			return type(v_5.Year) ~= "number" and 0 or v_5.Year, JSONDecode
		end
	end

	return 0, {}
end

local function rewardText(self: number) --[[ Line: 123 ]]
	--[[
	Upvalues:
		[1] = Christmas
		[2] = Outfits
		[3] = t
		[4] = Economy
		[5] = grouped
	--]]
	local Boost = Christmas.Doors[self]

	if Boost == nil then
		return ""
	end

	local v_6 = {}
	local state_table, v_7

	if Boost.Look then
		state_table = Outfits.byKey(Boost.Look)

		if state_table then
			v_7 = t(state_table.Name)
		else
			v_7 = Boost.Look
		end

		table.insert(v_6, v_7)
	end

	if Boost.Ryo then
		table.insert(v_6, Economy.format(Boost.Ryo))
	end

	if Boost.Spins then
		if Boost.Spins == 1 then
			v_7 = t("1 free rename spin")
		else
			v_7 = t("{count} free rename spins", {
				["GetAttribute"] = nil,
				["count"] = grouped(Boost.Spins)
			})
		end

		table.insert(v_6, v_7)
	end

	if Boost.XP then
		state_table = {
			["table"] = nil,
			["xp"] = grouped(Boost.XP)
		}
		table.insert(v_6, t("{xp} XP", state_table))
	end

	if Boost.Boost then
		state_table = {
			["workspace"] = nil,
			["GetServerTimeNow"] = nil,
			["scale"] = Economy.Boost.Scale,
			["minutes"] = Boost.Boost
		}
		table.insert(v_6, t("{scale}x XP for {minutes} minutes", state_table))
	end

	if Boost.Gift then
		v_7 = {
			["GetAttribute"] = nil,
			["count"] = grouped(Christmas.Spins)
		}
		table.insert(v_6, t("{count} free rename spins", v_7))
	end

	return table.concat(v_6, "\n")
end
rewardTextTable.rewardText = rewardText

local function tileLabel(param_2: userdata, param_3: number, param_4: userdata, textColor: UDim2, position: userdata, param_5: number) --[[ Line: 152 ]]
	local label = Instance.new("TextLabel")
	label.BackgroundTransparency = 1
	label.Text = ""
	label.TextSize = param_3
	label.FontFace = param_4
	label.TextColor3 = textColor
	label.TextXAlignment = Enum.TextXAlignment.Left
	label.TextYAlignment = Enum.TextYAlignment.Top
	label.TextWrapped = true
	label.Position = position
	label.Size = UDim2.new(1, -10, 0, param_5)
	label.Parent = param_2
	return label
end

local function fitReward(AbsoluteSize: userdata) --[[ Line: 171 ]]
	--[[
	Upvalues:
		[1] = vector2
	--]]
	AbsoluteSize.TextScaled = true
	AbsoluteSize.TextWrapped = true
	local UITextSizeConstraint = Instance.new("UITextSizeConstraint")
	UITextSizeConstraint.MaxTextSize = 12
	UITextSizeConstraint.MinTextSize = 6
	UITextSizeConstraint.Parent = AbsoluteSize

	local function rescale() --[[ Line: 178 ]]
		--[[
		Upvalues:
			[1] = AbsoluteSize
			[2] = vector2
			[3] = UITextSizeConstraint
		--]]
		local X = AbsoluteSize.AbsoluteSize.X
		local UITextSizeConstraint_2 = UITextSizeConstraint
		local v_8 = 12 * (X <= 0 and 1 or X / (vector2.X - 10))
		local v_9 = math.floor(v_8)
		UITextSizeConstraint_2.MaxTextSize = math.max(6, v_9)
	end

	AbsoluteSize:GetPropertyChangedSignal("AbsoluteSize"):Connect(rescale)
	local X_2 = AbsoluteSize.AbsoluteSize.X
	local v_10 = 12 * (X_2 <= 0 and 1 or X_2 / (vector2.X - 10))
	local v_11 = math.floor(v_10)
	UITextSizeConstraint.MaxTextSize = math.max(6, v_11)
end

local function redraw() --[[ Line: 188 ]]
	--[[
	Upvalues:
		[1] = param
		[2] = collection
		[3] = rewardTextTable
		[4] = Christmas
		[5] = saved
		[6] = entry
		[7] = t
	--]]
	if param ~= nil and #collection ~= 0 then
		local v_12 = rewardTextTable.now()
		local Year = Christmas.calendarYear(v_12) or DateTime.fromUnixTimestamp((math.floor(v_12))):ToUniversalTime().Year
		local v_13, flag_3 = saved()
		local flag_2 = v_13 ~= Year and {} or flag_3

		for index_2, collection_2 in collection do
			flag_3 = Christmas.doorState(Year, index_2, v_12, flag_2)
			entry[index_2] = flag_3
			collection_2.Day.Text = tostring(index_2)
			collection_2.Reward.Text = rewardTextTable.rewardText(index_2)
			v_13 = collection_2.Edge

			if flag_3 == "Open" then
				local v_16 = v_14.Red
			else
				local v_16 = v_14.Ink
			end

			v_13.Color = v_16
			collection_2.Edge.Thickness = flag_3 == "Open" and 2 or 1
			collection_2.Edge.Transparency = flag_3 == "Open" and 0 or 0.6
			local v_16 = collection_2.State

			if flag_3 == "Opened" then
				v_13 = t("OPENED")
			else
				local v_17 = flag_3 ~= "Missed" and "" or t("MISSED")
			end

			v_16.Text = v_13
			v_16 = collection_2.State

			if flag_3 == "Missed" then
				v_13 = v_14.Red
			else
				v_13 = v_14.Soft
			end

			v_16.TextColor3 = v_13
			local v_18 = flag_3 == "Missed" and true or flag_3 == "Opened"
			collection_2.Frame.BackgroundTransparency = v_18 and 0.45 or 0
			collection_2.Day.TextTransparency = flag_3 == "Missed" and 0.5 or 0
			collection_2.Reward.TextTransparency = v_18 and 0.45 or 0
		end
	end
end

local function fill(self_2: userdata, param_6: userdata, Regular) --[[ Line: 216 ]]
	--[[
	Upvalues:
		[1] = Visible
		[2] = param
		[3] = Language
		[4] = mark
		[5] = Christmas
		[6] = vector2
		[7] = color
		[8] = tileLabel
		[9] = fitReward
		[10] = collection
		[11] = localPlayer
		[12] = redraw
		[13] = ReplicatedStorage
		[14] = RunService
		[15] = entry
		[16] = saved
		[17] = rewardTextTable
	--]]
	Visible = self_2
	param = Regular
	local Hint = Instance.new("TextLabel")
	Hint.Name = "Hint"
	Hint.BackgroundTransparency = 1
	Hint.TextSize = 15
	Hint.FontFace = Regular.Regular
	Hint.TextColor3 = Regular.Soft
	Hint.TextXAlignment = Enum.TextXAlignment.Left
	Hint.TextWrapped = true
	Hint.AutomaticSize = Enum.AutomaticSize.Y
	Hint.Size = UDim2.fromOffset(360, 0)
	Hint.LayoutOrder = 1
	Language.bind(Hint, mark("A door opens each day from 1 to 25 December while playing. Missed doors stay shut."))
	Hint.Parent = param_6
	local Doors = Instance.new("Frame")
	Doors.Name = "Doors"
	Doors.BackgroundTransparency = 1
	local value_2 = #Christmas.Doors
	local v_19 = value_2 / 5
	local value_3 = math.ceil(v_19)
	Doors.Size = UDim2.fromOffset(5 * vector2.X + 24, value_3 * vector2.Y + (value_3 - 1) * 6)
	Doors.LayoutOrder = 2
	Doors.Parent = param_6

	for index_3 = 1, value_2 do
		local value_4 = (index_3 - 1) % 5
		local value_5 = (index_3 - 1) // 5
		local frame = Instance.new("Frame")
		frame.Name = "Door_" .. index_3
		frame.BackgroundColor3 = color
		frame.BorderSizePixel = 0
		frame.Position = UDim2.fromOffset(value_4 * (vector2.X + 6), value_5 * (vector2.Y + 6))
		frame.Size = UDim2.fromOffset(vector2.X, vector2.Y)
		frame.Parent = Doors
		local uiStyle = Instance.new("UIStroke")
		uiStyle.ApplyStrokeMode = Enum.ApplyStrokeMode.Border
		uiStyle.Color = Regular.Ink
		uiStyle.Transparency = 0.6
		uiStyle.Parent = frame
		local v_20 = tileLabel(frame, 16, Regular.Bold, Regular.Ink, UDim2.fromOffset(5, 3), 18)
		local v_21 = tileLabel(frame, 12, Regular.Regular, Regular.Ink, UDim2.fromOffset(5, 21), vector2.Y - 40)
		fitReward(v_21)
		local v_22 = tileLabel(frame, 10, Regular.Bold, Regular.Soft, UDim2.fromOffset(5, vector2.Y - 14), 12)
		v_22.TextWrapped = false
		collection[index_3] = {
			["Advent"] = nil,
			["\n"] = nil,
			["rewardText"] = nil,
			["Instance"] = nil,
			["new"] = nil,
			["Frame"] = frame,
			["Edge"] = uiStyle,
			["Day"] = v_20,
			["Reward"] = v_21,
			["State"] = v_22
		}
	end

	Regular.Item(param_6, mark("BACK"), 99, function() --[[ Line: 261 ]]
		--[[
		Upvalues:
			[1] = Regular
		--]]
		Regular.Back()
	end)
	localPlayer:GetAttributeChangedSignal("Advent"):Connect(redraw)
	ReplicatedStorage:GetAttributeChangedSignal("ChristmasPretend"):Connect(redraw)
	Language.changed(redraw)
	self_2:GetPropertyChangedSignal("Visible"):Connect(function() --[[ Line: 267 ]]
		--[[
		Upvalues:
			[1] = self_2
			[2] = redraw
		--]]
		if self_2.Visible then
			redraw()
		end
	end)
	task.spawn(function() --[[ Line: 272 ]]
		--[[
		Upvalues:
			[1] = self_2
			[2] = redraw
		--]]
		while true do
			repeat
				task.wait(10)
			until self_2.Visible

			redraw()
		end
	end)
	redraw()

	if RunService:IsStudio() then
		local StudioAdventInput = Instance.new("BindableFunction")
		StudioAdventInput.Name = "StudioAdventInput"

		local function getStateTable() --[[ Line: 285 ]]
			--[[
			Upvalues:
				[1] = redraw
				[2] = collection
				[3] = entry
				[4] = saved
				[5] = rewardTextTable
				[6] = Visible
			--]]
			redraw()
			local v_23 = {}

			for index_4, collection_3 in collection do
				v_23[index_4] = {
					nil,
					["string"] = nil,
					["reverse"] = nil,
					["State"] = entry[index_4],
					["Reward"] = collection_3.Reward.Text,
					["Words"] = collection_3.State.Text
				}
			end

			local v_24, v_25 = saved()
			local stateTableState = {
				["tostring"] = nil,
				["gsub"] = nil,
				["(%d%d%d)"] = nil,
				["%1,"] = nil,
				["^,"] = nil,
				[""] = nil,
				["Shown"] = rewardTextTable.shown() ~= nil,
				["Year"] = rewardTextTable.shown()
			}
			local v_26 = rewardTextTable.now()
			stateTableState.Now = os.date("!%Y-%m-%d %H:%M:%S UTC", (math.floor(v_26)))
			stateTableState.Saved = {
				["gsub"] = nil,
				["Since"] = nil,
				["Year"] = v_24,
				["Opened"] = v_25
			}
			stateTableState.Doors = v_23

			if Visible == nil then
				local flag_4 = false
			else
				local Visible_2 = Visible.Visible
			end

			stateTableState.PageShown = v_23
			return stateTableState
		end
		StudioAdventInput.OnInvoke = getStateTable

		StudioAdventInput.Parent = ReplicatedStorage
	end
end
rewardTextTable.fill = fill

return rewardTextTable
