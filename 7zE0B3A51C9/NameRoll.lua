-- [[ game.StarterPlayer.StarterPlayerScripts.Client.NameRoll ]]
-- Decompiled with x2125.xyz
local ReplicatedStorage = game:GetService("ReplicatedStorage")
local TweenService = game:GetService("TweenService")
local Shared = ReplicatedStorage:WaitForChild("Shared")
local Lang = require(Shared.Lang)
local Names = require(Shared.Names)
local SwordConfig = require(Shared.SwordConfig)
local FirstNamePicker = require(script.Parent.FirstNamePicker)
local ForgeStyle = require(script.Parent.ForgeStyle)
local Language = require(script.Parent.Language)
local UIState = require(script.Parent.UIState)
local Sounds = require(script.Parent.Sounds)
local t = Language.t
local v_1 = {}
local random = Random.new()
local state_table = nil

local function text_2(param: userdata, text: string, value: number, param_2: userdata, textColor: userdata, param_3: number) --[[ Line: 68 ]]
	local label = Instance.new("TextLabel")
	label.BackgroundTransparency = 1
	label.Position = UDim2.fromOffset(210, param_3)
	label.Size = UDim2.fromOffset(470, value + 10)
	label.FontFace = param_2
	label.TextSize = value
	label.TextColor3 = textColor
	label.TextXAlignment = Enum.TextXAlignment.Left
	label.Text = text
	label.Parent = param
	return label
end

local function line(param_4: userdata, param_5: number, param_6: number) --[[ Line: 82 ]]
	--[[
	Upvalues:
		[1] = ForgeStyle
	--]]
	local frame = Instance.new("Frame")
	frame.BorderSizePixel = 0
	frame.BackgroundColor3 = ForgeStyle.TEXT
	frame.BackgroundTransparency = 0.7
	frame.Position = UDim2.fromOffset(210, param_6)
	frame.Size = UDim2.fromOffset(param_5, 1)
	frame.Parent = param_4
	return frame
end

local function boostLines(param_7: string) --[[ Line: 94 ]]
	--[[
	Upvalues:
		[1] = Names
		[2] = t
	--]]
	local Boosts = Names.get(param_7)
	local entry = Names.boosts(param_7)
	local flag = {}

	if Boosts then
		for index, entry_2 in Boosts.Boosts do
			local stateTableState = {
				["BackgroundTransparency"] = nil,
				["UDim2"] = nil
			}
			local v_2 = (entry[entry_2] or 0) * 100 + 0.5
			stateTableState.amount = math.floor(v_2)
			stateTableState.stat = t(Names.STATS[entry_2].Label)
			table.insert(flag, t("+{amount}% {stat}", stateTableState))
		end
	end

	if #flag > 0 then
		return table.concat(flag, "     ")
	else
		return t("No boost: a plain name")
	end
end

local function tick() --[[ Line: 108 ]]
	--[[
	Upvalues:
		[1] = Sounds
		[2] = SwordConfig
	--]]
	Sounds.flat(SwordConfig.Sounds.UIHover, SwordConfig.Sounds.UIVolume * 0.5, 0.08)
end

local function shuffle(param_8: userdata, param_9: number, param_10: (...any) -> ...any) --[[ Line: 113 ]]
	--[[
	Upvalues:
		[1] = UIState
		[2] = Sounds
		[3] = SwordConfig
	--]]
	local value_2 = os.clock()
	param_8.TextTransparency = 0.45
	local amount = 0.05

	while not UIState.Settings.SkipNameRoll and os.clock() - value_2 < param_9 do
		param_8.Text = param_10()
		Sounds.flat(SwordConfig.Sounds.UIHover, SwordConfig.Sounds.UIVolume * 0.5, 0.08)
		task.wait(amount)
		amount = amount * 1.18
	end
end

local function land(param_11: userdata, param_12: userdata, text_3: string) --[[ Line: 126 ]]
	--[[
	Upvalues:
		[1] = TweenService
		[2] = Sounds
		[3] = SwordConfig
	--]]
	param_11.Text = text_3
	param_11.TextTransparency = 0
	param_12.Scale = 1.2
	TweenService:Create(param_12, TweenInfo.new(0.45, Enum.EasingStyle.Back), {
		["TextLabel"] = 1
	}):Play()
	Sounds.flat(SwordConfig.Sounds.UIClick, SwordConfig.Sounds.UIVolume, 0.05)
end

local function run(self: userdata, param_13: string, flag_2: string, param_14: (...any) -> ...any, flag_3: string?) --[[ Line: 134 ]]
	--[[
	Upvalues:
		[1] = ForgeStyle
		[2] = TweenService
		[3] = text_2
		[4] = Language
		[5] = t
		[6] = Names
		[7] = shuffle
		[8] = random
		[9] = land
		[10] = Lang
		[11] = boostLines
		[12] = FirstNamePicker
		[13] = UIState
		[14] = state_table
	--]]
	local Destroy, v_3 = ForgeStyle.panel(self, "NameRoll", 680)
	TweenService:Create(Destroy, TweenInfo.new(0.6), {
		["fromOffset"] = 0.06
	}):Play()
	TweenService:Create(v_3, TweenInfo.new(0.6), {
		["TextColor3"] = 0
	}):Play()
	text_2(v_3, Language.spaced(t("THE FORGE NAMES YOU")), 13, ForgeStyle.LABEL, ForgeStyle.DIM, 84)
	local v_4 = text_2(v_3, "", 62, ForgeStyle.TITLE, ForgeStyle.TEXT, 114)
	v_4.Size = UDim2.fromOffset(470, 84)
	local UIScale = Instance.new("UIScale")
	UIScale.Parent = v_4
	local frame_2 = Instance.new("Frame")
	frame_2.BorderSizePixel = 0
	frame_2.BackgroundColor3 = ForgeStyle.TEXT
	frame_2.BackgroundTransparency = 0.7
	frame_2.Position = UDim2.fromOffset(210, 208)
	frame_2.Size = UDim2.fromOffset(140, 1)
	frame_2.Parent = v_3
	local v_5 = text_2(v_3, "", 15, ForgeStyle.LABEL, ForgeStyle.TEXT, 222)
	local v_6 = text_2(v_3, "", 15, ForgeStyle.BODY, ForgeStyle.DIM, 248)
	local v_7 = text_2(v_3, "", 16, ForgeStyle.BODY, ForgeStyle.TEXT, 278)
	local About = text_2(v_3, t("Family names give passive boosts. Higher rarity names give stronger boosts."), 14, ForgeStyle.BODY, ForgeStyle.DIM, 312)
	About.Name = "About"
	About.Size = UDim2.fromOffset(470, 40)
	About.TextWrapped = true
	About.TextYAlignment = Enum.TextYAlignment.Top

	for index_2, entry_3 in {
		v_5,
		v_6,
		v_7,
		About
	} do
		entry_3.TextTransparency = 1
	end

	local Odds = text_2(v_3, Names.oddsRich(nil, Language.current()), 15, ForgeStyle.BODY, ForgeStyle.DIM, 668)
	Odds.Name = "Odds"
	Odds.RichText = true
	Odds.Size = UDim2.fromOffset(470, 40)
	Odds.TextWrapped = true
	Odds.TextYAlignment = Enum.TextYAlignment.Top

	if flag_3 then
		local Later = text_2(v_3, t(flag_3), 14, ForgeStyle.BODY, ForgeStyle.TEXT, 620)
		Later.Name = "Later"
		Later.Size = UDim2.fromOffset(470, 40)
		Later.TextWrapped = true
		Later.TextYAlignment = Enum.TextYAlignment.Top
	end

	shuffle(v_4, 2.4, function() --[[ Line: 175 ]]
		--[[
		Upvalues:
			[1] = Names
			[2] = random
		--]]
		return Names.roll(random).Name
	end)
	local Famous = Names.get(param_13)
	local Name

	if Famous then
		Name = Names.rarity(Famous.Rarity)
	else
		Name = Famous
	end

	land(v_4, UIScale, param_13)
	local TEXT

	if Famous then
		TEXT = Names.colourOf(param_13)
	else
		TEXT = ForgeStyle.TEXT
	end

	v_4.TextColor3 = TEXT
	local v_8

	if Name then
		v_8 = t(Name.Name)
	else
		v_8 = t("Common")
	end

	v_5.Text = Lang.upper(v_8)
	v_6.Text = not (Famous and Famous.Famous) and "" or t("the name of {famous}", {
		["Name"] = nil,
		["famous"] = Famous.Famous
	})
	v_7.Text = boostLines(param_13)
	local v_9, v_10 = Names.describe(param_13, Language.current())

	for index_3, entry_4 in { v_5, v_6, v_7 } do
		entry_4.TextColor3 = v_10
	end

	for index_4, entry_5 in {
		v_5,
		v_6,
		v_7,
		About
	} do
		task.delay(0.15 * index_4, function() --[[ Line: 197 ]]
			--[[
			Upvalues:
				[1] = TweenService
				[2] = entry_5
			--]]
			TweenService:Create(entry_5, TweenInfo.new(0.5), {
				["BackgroundTransparency"] = 0
			}):Play()
		end)
	end

	task.wait(0.9)
	text_2(v_3, Language.spaced(t("FIRST NAME")), 13, ForgeStyle.LABEL, ForgeStyle.DIM, 364)
	local flag_4

	if Names.isGiven(flag_2) then
		flag_4 = flag_2
	else
		flag_4 = Names.GIVEN[random:NextInteger(1, #Names.GIVEN)]
	end

	local capturedVar_u_11 = text_2(v_3, Names.full(param_13, flag_4), 17, ForgeStyle.BODY, ForgeStyle.DIM, 448)
	local capturedVar_u_12 = text_2(v_3, "", 14, ForgeStyle.BODY, ForgeStyle.WARNING, 568)
	local firstNamePicker = FirstNamePicker.new(v_3, {
		["No boost: a plain name"] = "FirstName",
		["table"] = nil,
		["TITLE"] = 44,
		["BODY"] = nil,
		["Family names give passive boosts. Higher rarity names give stronger boosts."] = nil,
		["About"] = nil,
		["TextWrapped"] = nil,
		["TextYAlignment"] = true,
		["oddsRich"] = nil,
		["current"] = nil,
		["Position"] = UDim2.fromOffset(210 - FirstNamePicker.insetFor(44), 388),
		["Colour"] = ForgeStyle.TEXT,
		["Start"] = flag_4,
		["Saved"] = flag_2,
		["Save"] = param_14,
		["Changed"] = function(param_15: string) --[[ Line: 219 ]]
			--[[
			Upvalues:
				[1] = capturedVar_u_11
				[2] = Names
				[3] = param_13
			--]]
			capturedVar_u_11.Text = Names.full(param_13, param_15)
		end,
		["Problem"] = function(text_4: string) --[[ Line: 222 ]]
			--[[
			Upvalues:
				[1] = capturedVar_u_12
			--]]
			capturedVar_u_12.Text = text_4
		end
	})
	ForgeStyle.tickBox(v_3, "SkipRoll", t("SKIP ANIMATION"), UDim2.fromOffset(210, 538), UIState.Settings.SkipNameRoll, function(param_16: boolean) --[[ Line: 227 ]]
		--[[
		Upvalues:
			[1] = UIState
		--]]
		UIState.set("SkipNameRoll", param_16)
	end)
	local Activated = ForgeStyle.button(v_3, "Confirm", Language.spaced(t("CONFIRM")), "Fill", UDim2.fromOffset(210, 482), UDim2.fromOffset(200, 44))
	local flag_5 = false
	local bindableEvent = Instance.new("BindableEvent")

	local function accept() --[[ Line: 233 ]]
		--[[
		Upvalues:
			[1] = flag_5
			[2] = firstNamePicker
			[3] = capturedVar_u_12
			[4] = t
			[5] = bindableEvent
		--]]
		if flag_5 then
			return
		else
			flag_5 = true
			local flag_6, v_13 = firstNamePicker.flush()
			flag_5 = false

			if flag_6 then
				bindableEvent:Fire()
			else
				capturedVar_u_12.Text = v_13 or t("Couldn\'t save. Try again.")
			end
		end
	end

	Activated.Activated:Connect(accept)
	state_table = {
		["famous"] = nil,
		["Confirm"] = accept
	}
	bindableEvent.Event:Wait()
	bindableEvent:Destroy()
	state_table = nil
	TweenService:Create(v_3, TweenInfo.new(0.5), {
		["TextColor3"] = 1
	}):Play()
	TweenService:Create(Destroy, TweenInfo.new(0.5), {
		["fromOffset"] = 1
	}):Play()
	task.delay(0.6, Destroy.Destroy, Destroy)
end
v_1.run = run

local function studioPress(self_2: string) --[[ Line: 259 ]]
	--[[
	Upvalues:
		[1] = state_table
	--]]
	if state_table and self_2 == "Confirm" then
		state_table.Confirm()
	end
end
v_1.studioPress = studioPress

return v_1
