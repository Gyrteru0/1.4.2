-- [[ game.StarterPlayer.StarterPlayerScripts.Client.DailyReward ]]
-- Decompiled with x2125.xyz
local Players = game:GetService("Players")
local ReplicatedStorage = game:GetService("ReplicatedStorage")
local TweenService = game:GetService("TweenService")
local Shared = ReplicatedStorage:WaitForChild("Shared")
local Economy = require(Shared.Economy)
local Leveling = require(Shared.Leveling)
local Outfits = require(Shared.Outfits)
local SwordConfig = require(Shared.SwordConfig)
local Language = require(script.Parent.Language)
local Loading = require(script.Parent.Loading)
local ScreenScale = require(script.Parent.ScreenScale)
local Sounds = require(script.Parent.Sounds)
local t = Language.t
local color = Color3.fromRGB(26, 24, 22)
local color_2 = Color3.fromRGB(96, 92, 86)
local color_3 = Color3.fromRGB(245, 242, 235)
local color_4 = Color3.fromRGB(188, 34, 40)
local font = Font.new("rbxasset://fonts/families/JosefinSans.json", Enum.FontWeight.Light)
local font_2 = Font.new("rbxasset://fonts/families/JosefinSans.json", Enum.FontWeight.Regular)
local font_3 = Font.new("rbxasset://fonts/families/JosefinSans.json", Enum.FontWeight.SemiBold)
local localPlayer = Players.LocalPlayer
local christmasTable = {}
local Card = nil
local collection = {}
local entry = {}
local Kind = nil
local flag = false

local function line(text: string, value: number, param: userdata, textColor: userdata, param_2: number) --[[ Line: 85 ]]
	--[[
	Upvalues:
		[1] = Card
		[2] = collection
	--]]
	local label = Instance.new("TextLabel")
	label.BackgroundTransparency = 1
	label.AnchorPoint = Vector2.new(0.5, 0)
	label.Position = UDim2.new(0.5, 0, 0, param_2)
	label.Size = UDim2.new(1, -24, 0, value + 6)
	label.FontFace = param
	label.TextSize = value
	label.TextColor3 = textColor
	label.Text = text
	label.TextWrapped = true
	label.Parent = Card
	table.insert(collection, label)
	return label
end

local function setShown(param_3: boolean, param_4: number) --[[ Line: 101 ]]
	--[[
	Upvalues:
		[1] = TweenService
		[2] = Card
		[3] = collection
	--]]
	local tweenInfo = TweenInfo.new(param_4)
	TweenService:Create(Card, tweenInfo, {
		["TextLabel"] = nil,
		["BackgroundTransparency"] = param_3 and 0.04 or 1
	}):Play()

	for index, collection_2 in collection do
		TweenService:Create(collection_2, tweenInfo, {
			["Position"] = nil,
			["TextTransparency"] = param_3 and 0 or 1
		}):Play()
	end
end

local function grouped(value_2: number) --[[ Line: 110 ]]
	local v_1 = value_2 + 0.5
	local v_2 = math.floor(v_1)
	v_1 = string.reverse((tostring(v_2)))
	v_2 = string.reverse((string.gsub(v_1, "(%d%d%d)", "%1,")))
	return string.gsub(v_2, "^,", "")
end

local function fit(param_5: boolean) --[[ Line: 121 ]]
	--[[
	Upvalues:
		[1] = collection
	--]]
	collection[2].TextScaled = param_5
	collection[2].TextWrapped = true
	collection[3].TextScaled = param_5
	collection[3].TextWrapped = true
end

local function run() --[[ Line: 129 ]]
	--[[
	Upvalues:
		[1] = flag
		[2] = entry
		[3] = Loading
		[4] = Language
		[5] = Kind
		[6] = Card
		[7] = setShown
		[8] = Sounds
		[9] = SwordConfig
	--]]
	if not flag then
		flag = true
		task.spawn(function() --[[ Line: 134 ]]
			--[[
			Upvalues:
				[1] = entry
				[2] = Loading
				[3] = Language
				[4] = Kind
				[5] = Card
				[6] = setShown
				[7] = Sounds
				[8] = SwordConfig
				[9] = flag
			--]]
			while true do
				if #entry <= 0 then
					Kind = nil
					flag = false
					return
				end

				if Loading.isUp() or Language.screenUp() then
					break
				end

				local Write = table.remove(entry, 1)
				Write.Write()
				Card.Visible = true
				setShown(true, 0.5)
				Sounds.flat(SwordConfig.Sounds.UIClick, SwordConfig.Sounds.UIVolume, 0.04)
				local value_3 = os.clock()

				while Write == Write and os.clock() - value_3 < 7 do
					task.wait(0.1)
				end

				setShown(false, 0.5)
				task.wait(0.5)
				Card.Visible = false
			end

			task.wait(0.25)
			continue
		end)
	end
end

local function add(flag_2: string, param_6: (...any) -> ...any) --[[ Line: 160 ]]
	--[[
	Upvalues:
		[1] = entry
		[2] = Kind
		[3] = flag
		[4] = Loading
		[5] = Language
		[6] = Card
		[7] = setShown
		[8] = Sounds
		[9] = SwordConfig
	--]]
	for index_2 = #entry, 1, -1 do
		if entry[index_2].Kind ~= flag_2 then
			continue
		end

		table.remove(entry, index_2)
	end

	table.insert(entry, {
		nil,
		["BackgroundTransparency"] = nil,
		["Kind"] = flag_2,
		["Write"] = param_6
	})

	if Kind and Kind.Kind == flag_2 then
		Kind = nil
	end

	if not flag then
		flag = true
		task.spawn(function() --[[ Line: 134 ]]
			--[[
			Upvalues:
				[1] = entry
				[2] = Loading
				[3] = Language
				[4] = Kind
				[5] = Card
				[6] = setShown
				[7] = Sounds
				[8] = SwordConfig
				[9] = flag
			--]]
			while true do
				if #entry <= 0 then
					Kind = nil
					flag = false
					return
				end

				if Loading.isUp() or Language.screenUp() then
					break
				end

				local Write_2 = table.remove(entry, 1)
				Write_2.Write()
				Card.Visible = true
				setShown(true, 0.5)
				Sounds.flat(SwordConfig.Sounds.UIClick, SwordConfig.Sounds.UIVolume, 0.04)
				local value_4 = os.clock()

				while Write_2 == Write_2 and os.clock() - value_4 < 7 do
					task.wait(0.1)
				end

				setShown(false, 0.5)
				task.wait(0.5)
				Card.Visible = false
			end

			task.wait(0.25)
			continue
		end)
	end
end

local function show(self: number, flag_3: number) --[[ Line: 174 ]]
	--[[
	Upvalues:
		[1] = add
		[2] = Leveling
		[3] = collection
		[4] = color_2
		[5] = Language
		[6] = t
	--]]
	add("Daily", function() --[[ Line: 175 ]]
		--[[
		Upvalues:
			[1] = Leveling
			[2] = collection
			[3] = color_2
			[4] = Language
			[5] = t
			[6] = self
			[7] = flag_3
		--]]
		local Daily = Leveling.Daily
		collection[2].TextScaled = false
		collection[2].TextWrapped = true
		collection[3].TextScaled = false
		collection[3].TextWrapped = true
		collection[1].TextColor3 = color_2
		collection[1].Text = Language.spaced(t("DAILY REWARD"))

		if self == 1 then
			local v_5 = t("+1 free rename spin")
		else
			local v_5 = t("+{count} free rename spins", {
				["FontFace"] = nil,
				["count"] = self
			})
		end

		v_7.Text = v_5
		local v_5 = collection[3]

		if flag_3 >= Daily.StreakFrom then
			local v_7 = t("Day {day} in a row: {spins} spins a day.", {
				["TextWrapped"] = nil,
				["Parent"] = nil,
				["day"] = flag_3,
				["spins"] = Daily.StreakSpins
			})
		else
			local v_7 = t("Day {day} in a row. From day {from} you get {spins} a day.", {
				["TextWrapped"] = nil,
				["TweenInfo"] = nil,
				["Parent"] = nil,
				["day"] = flag_3,
				["from"] = Daily.StreakFrom,
				["spins"] = Daily.StreakSpins
			})
		end

		v_5.Text = collection[2]
	end)
end
christmasTable.show = show

local function christmas(self_2: number) --[[ Line: 188 ]]
	--[[
	Upvalues:
		[1] = add
		[2] = collection
		[3] = color_4
		[4] = Language
		[5] = t
		[6] = grouped
	--]]
	add("Christmas", function() --[[ Line: 189 ]]
		--[[
		Upvalues:
			[1] = collection
			[2] = color_4
			[3] = Language
			[4] = t
			[5] = self_2
			[6] = grouped
		--]]
		collection[2].TextScaled = true
		collection[2].TextWrapped = true
		collection[3].TextScaled = true
		collection[3].TextWrapped = true
		collection[1].TextColor3 = color_4
		collection[1].Text = Language.spaced(t("MERRY CHRISTMAS"))
		local v_8 = collection[2]
		local v_9

		if self_2 == 1 then
			v_9 = t("+1 free rename spin")
		else
			v_9 = t("+{count} free rename spins", {
				["Size"] = nil,
				["count"] = grouped(self_2)
			})
		end

		v_8.Text = v_9
		collection[3].Text = t("A gift for playing on Christmas Day.")
	end)
end
christmasTable.christmas = christmas

local function bonus(self_3: number, param_7: number, param_8: number) --[[ Line: 200 ]]
	--[[
	Upvalues:
		[1] = add
		[2] = collection
		[3] = color_2
		[4] = Language
		[5] = t
		[6] = grouped
		[7] = Economy
	--]]
	add("Bonus", function() --[[ Line: 201 ]]
		--[[
		Upvalues:
			[1] = collection
			[2] = color_2
			[3] = Language
			[4] = t
			[5] = self_3
			[6] = grouped
			[7] = Economy
			[8] = param_7
			[9] = param_8
		--]]
		collection[2].TextScaled = true
		collection[2].TextWrapped = true
		collection[3].TextScaled = true
		collection[3].TextWrapped = true
		collection[1].TextColor3 = color_2
		collection[1].Text = Language.spaced(t("DAILY BONUS"))
		local v_10 = collection[2]
		local v_11

		if self_3 == 1 then
			v_11 = t("+1 free rename spin")
		else
			v_11 = t("+{count} free rename spins", {
				["Size"] = nil,
				["count"] = grouped(self_3)
			})
		end

		v_10.Text = v_11
		collection[3].Text = "+" .. Economy.format(param_7) .. "  ·  " .. t("+{xp} XP", {
			["Parent"] = nil,
			["xp"] = grouped(param_8)
		}) .. "  ·  " .. t("All daily quests done")
	end)
end
christmasTable.bonus = bonus

local function advent(self_4: number, Boost) --[[ Line: 212 ]]
	--[[
	Upvalues:
		[1] = add
		[2] = collection
		[3] = color_4
		[4] = Language
		[5] = t
		[6] = Outfits
		[7] = Economy
		[8] = grouped
	--]]
	add("Advent" .. self_4, function() --[[ Line: 213 ]]
		--[[
		Upvalues:
			[1] = collection
			[2] = color_4
			[3] = Language
			[4] = t
			[5] = Boost
			[6] = Outfits
			[7] = Economy
			[8] = grouped
			[9] = self_4
		--]]
		collection[2].TextScaled = true
		collection[2].TextWrapped = true
		collection[3].TextScaled = true
		collection[3].TextWrapped = true
		collection[1].TextColor3 = color_4
		collection[1].Text = Language.spaced(t("ADVENT CALENDAR"))
		local state_table = {}
		local Look = Boost.Look

		if type(Look) == "string" then
			Look = Outfits.byKey(Boost.Look)

			if Look then
				local v_14 = t(Look.Name)
			else
				local v_14 = Boost.Look
			end

			table.insert(state_table, v_14)
		end

		local v_14 = Boost.Ryo

		if type(v_14) == "number" then
			v_14 = "+" .. Economy.format(Boost.Ryo)
			table.insert(state_table, v_14)
		end

		v_14 = Boost.Spins

		if type(v_14) == "number" then
			if Boost.Spins == 1 then
				v_14 = t("+1 free rename spin")
			else
				v_14 = t("+{count} free rename spins", {
					["setShown"] = nil,
					["count"] = grouped(Boost.Spins)
				})
			end

			table.insert(state_table, v_14)
		end

		v_14 = Boost.XP

		if type(v_14) == "number" then
			local stateTableState = {
				["floor"] = nil,
				["xp"] = grouped(Boost.XP)
			}
			table.insert(state_table, t("+{xp} XP", stateTableState))
		end

		v_14 = Boost.Boost

		if type(v_14) == "number" then
			local stateTableData = {
				["%1,"] = nil,
				["^,"] = nil,
				["scale"] = Economy.Boost.Scale,
				["minutes"] = Boost.Boost
			}
			table.insert(state_table, t("{scale}x XP for {minutes} minutes", stateTableData))
		end

		collection[2].Text = table.concat(state_table, "  ·  ")
		state_table = {
			["task"] = nil,
			["day"] = self_4
		}
		collection[3].Text = t("Day {day} of 25", state_table)
	end)
end
christmasTable.advent = advent

local function start() --[[ Line: 239 ]]
	--[[
	Upvalues:
		[1] = ScreenScale
		[2] = Card
		[3] = color_3
		[4] = color_4
		[5] = line
		[6] = font_3
		[7] = color_2
		[8] = font
		[9] = color
		[10] = font_2
		[11] = collection
		[12] = localPlayer
		[13] = ReplicatedStorage
		[14] = christmasTable
		[15] = Kind
		[16] = entry
		[17] = Shared
	--]]
	local DailyReward = Instance.new("ScreenGui")
	DailyReward.Name = "DailyReward"
	DailyReward.ResetOnSpawn = false
	DailyReward.DisplayOrder = 50
	ScreenScale.apply(DailyReward)
	Card = Instance.new("Frame")
	Card.Name = "Card"
	Card.AnchorPoint = Vector2.new(0.5, 0)
	Card.Position = UDim2.new(0.5, 0, 0, 24)
	Card.Size = UDim2.fromOffset(360, 104)
	Card.BackgroundColor3 = color_3
	Card.BackgroundTransparency = 1
	Card.BorderSizePixel = 0
	Card.Visible = false
	Card.Parent = DailyReward
	local frame = Instance.new("Frame")
	frame.BackgroundColor3 = color_4
	frame.BorderSizePixel = 0
	frame.Size = UDim2.new(1, 0, 0, 3)
	frame.Parent = Card
	line("", 13, font_3, color_2, 12)
	line("", 26, font, color, 34)
	line("", 14, font_2, color_2, 72)
	local UITextSizeConstraint = Instance.new("UITextSizeConstraint")
	UITextSizeConstraint.MaxTextSize = collection[2].TextSize
	UITextSizeConstraint.MinTextSize = 8
	UITextSizeConstraint.Parent = collection[2]
	local UITextSizeConstraint_2 = Instance.new("UITextSizeConstraint")
	UITextSizeConstraint_2.MaxTextSize = collection[3].TextSize
	UITextSizeConstraint_2.MinTextSize = 8
	UITextSizeConstraint_2.Parent = collection[3]
	DailyReward.Parent = localPlayer:WaitForChild("PlayerGui")
	task.spawn(function() --[[ Line: 270 ]]
		--[[
		Upvalues:
			[1] = ReplicatedStorage
			[2] = christmasTable
		--]]
		ReplicatedStorage:WaitForChild("Remotes"):WaitForChild("Progress").OnClientEvent:Connect(function(arguments, flag_4, flag_5, flag_6) --[[ Line: 272 ]]
			--[[
			Upvalues:
				[1] = christmasTable
			--]]
			if arguments == "Daily" and (type(flag_4) == "number" and type(flag_5) == "number") then
				christmasTable.show(flag_4, flag_5)
				return
			elseif arguments == "Spins" and (type(flag_4) == "number" and flag_5 == "christmas") then
				christmasTable.christmas(flag_4)
				return
			elseif arguments == "DailyBonus" and (type(flag_4) == "number" and (type(flag_5) == "number" and type(flag_6) == "number")) then
				christmasTable.bonus(flag_4, flag_5, flag_6)
			elseif arguments == "Advent" and (type(flag_4) == "number" and type(flag_5) == "table") then
				christmasTable.advent(flag_4, flag_5)
			end
		end)
	end)

	if game:GetService("RunService"):IsStudio() then
		local StudioDailyInput = Instance.new("BindableFunction")
		StudioDailyInput.Name = "StudioDailyInput"

		local function getStateTable(self_5, Spins, Ryo, XP) --[[ Line: 291 ]]
			--[[
			Upvalues:
				[1] = collection
				[2] = Card
				[3] = Kind
				[4] = entry
				[5] = christmasTable
				[6] = Shared
			--]]
			if self_5 == "State" then
				local v_15 = {}

				for index_3, collection_3 in collection do
					table.insert(v_15, collection_3.Text)
				end

				local v_18 = {
					["Vector2"] = nil,
					["AnchorPoint"] = nil,
					["UDim2"] = nil,
					["Position"] = nil,
					["Shown"] = Card.Visible
				}
				local Kind_2

				if Kind then
					Kind_2 = Kind.Kind
				else
					Kind_2 = nil
				end

				v_18.Kind = Kind_2
				v_18.Lines = v_15
				v_18.Waiting = #entry
				return v_18
			end

			if self_5 == "Christmas" then
				christmasTable.christmas(type(Spins) ~= "number" and 1000 or Spins)
				return true
			end

			if self_5 ~= "Bonus" then
				if self_5 ~= "Advent" then
					christmasTable.show(type(self_5) ~= "number" and 1 or self_5, type(Spins) ~= "number" and 1 or Spins)
					return true
				end

				local v_18 = type(Spins) ~= "number" and 1 or Spins
				christmasTable.advent(v_18, require(Shared.Christmas).Doors[v_18] or {})
				return true
			end

			local v_18 = require(Shared.Quests).BONUS

			if type(Spins) ~= "number" then
				Spins = v_18.Spins
			end

			if type(Ryo) ~= "number" then
				Ryo = v_18.Ryo
			end

			if type(XP) ~= "number" then
				XP = v_18.XP
			end

			christmasTable.bonus(Spins, Ryo, XP)
			return true
		end
		StudioDailyInput.OnInvoke = getStateTable

		StudioDailyInput.Parent = ReplicatedStorage
	end
end
christmasTable.start = start

return christmasTable
