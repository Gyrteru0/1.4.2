-- [[ game.StarterPlayer.StarterPlayerScripts.Client.Customise ]]
-- Decompiled with x2125.xyz
local HttpService = game:GetService("HttpService")
local MarketplaceService = game:GetService("MarketplaceService")
local Players = game:GetService("Players")
local ReplicatedStorage = game:GetService("ReplicatedStorage")
local TextService = game:GetService("TextService")
local TweenService = game:GetService("TweenService")
local Shared = ReplicatedStorage:WaitForChild("Shared")
local Appearance = require(Shared.Appearance)
local Bosses = require(Shared.Bosses)
local Christmas = require(Shared.Christmas)
local DrawStyles = require(Shared.DrawStyles)
local Ghost = require(Shared.Ghost)
local Weapons = require(Shared.Weapons)
local Shop = require(Shared.Shop)
local Shamisen = require(Shared.Shamisen)
local Names = require(Shared.Names)
local Leveling = require(Shared.Leveling)
local Outfits = require(Shared.Outfits)
local Economy = require(Shared.Economy)
local Quests = require(Shared.Quests)
local Path = require(Shared.Path)
local SwordConfig = require(Shared.SwordConfig)
local Lang = require(Shared.Lang)
local ForgeStyle = require(script.Parent.ForgeStyle)
local UIState = require(script.Parent.UIState)
local ConfirmBox = require(script.Parent.ConfirmBox)
local SpinWarnings = require(script.Parent.SpinWarnings)
local FirstNamePicker = require(script.Parent.FirstNamePicker)
local ItemIcon = require(script.Parent.ItemIcon)
local Language = require(script.Parent.Language)
local MenuScroll = require(script.Parent.MenuScroll)
local NewDots = require(script.Parent.NewDots)
local Sounds = require(script.Parent.Sounds)
local mark = Lang.mark
local t = Language.t
local state_table = {
	["Name"] = nil,
	["GetAttribute"] = nil,
	["TextTransparency"] = nil,
	["FitMeasureWrap"] = nil,
	["X"] = nil,
	["Home"] = mark("CHARACTER"),
	["Appearance"] = mark("APPEARANCE"),
	["Style"] = mark("HAIR AND OUTFIT"),
	["Name"] = mark("NAME"),
	["Loadout"] = mark("LOADOUT")
}
local vector2 = Vector2.new(84, 96)
local stateTableState = {
	["utf8"] = nil,
	["len"] = nil,
	["Katana"] = mark("KATANA"),
	["Tachi"] = mark("TACHI")
}
local collection = { "Katana", "Tachi" }
local capturedVar_u_1 = 5 * (vector2.X + 7) - 7
local stateTableData = {
	["get"] = 46,
	["TEXT"] = 67,
	["showCurrent"] = 99,
	["Changed"] = 48,
	["Spin"] = 64,
	["PickGiven"] = 60,
	["count"] = 62,
	["pcall"] = 130
}

local function grouped(value: number) --[[ Line: 244 ]]
	local v_2 = value + 0.5
	local v_3 = math.floor(v_2)
	v_2 = string.reverse((tostring(v_3)))
	v_3 = string.reverse((string.gsub(v_2, "(%d%d%d)", "%1,")))
	return string.gsub(v_3, "^,", "")
end

local ownedTable = {}
local localPlayer = Players.LocalPlayer
local press = nil
local leave = nil
local flag = nil
local open = nil
local flag_2 = nil
local entry = {}
local flag_3 = ""
local random = Random.new()

local function owned() --[[ Line: 290 ]]
	--[[
	Upvalues:
		[1] = localPlayer
		[2] = HttpService
		[3] = Outfits
	--]]
	local Owned = localPlayer:GetAttribute("Owned")

	if type(Owned) == "string" then
		local JSONDecode, v_4 = pcall(HttpService.JSONDecode, HttpService, Owned)

		if JSONDecode and type(v_4) == "table" then
			return Outfits.withPasses(v_4, localPlayer)
		end
	end

	return Outfits.withPasses({}, localPlayer)
end
ownedTable.owned = owned

local function text_2(param: userdata, text: string, value_2: number, param_2: userdata, textColor: userdata, param_3: number, param_4: number) --[[ Line: 301 ]]
	local label = Instance.new("TextLabel")
	label.BackgroundTransparency = 1
	label.Position = UDim2.fromOffset(param_3, param_4)
	label.Size = UDim2.fromOffset(470, value_2 + 10)
	label.FontFace = param_2
	label.TextSize = value_2
	label.TextColor3 = textColor
	label.TextXAlignment = Enum.TextXAlignment.Left
	label.Text = text
	label.Parent = param
	return label
end

local function lineFitter(param_5: userdata, gui: userdata) --[[ Line: 324 ]]
	--[[
	Upvalues:
		[1] = text_2
		[2] = ForgeStyle
	--]]
	local FitMeasure = text_2(param_5, "Ag", 15, gui.FontFace, ForgeStyle.DIM, 0, 0)
	FitMeasure.Name = "FitMeasure"
	FitMeasure.TextTransparency = 1
	local FitMeasureWrap = text_2(param_5, "", 15, gui.FontFace, ForgeStyle.DIM, 0, 0)
	FitMeasureWrap.Name = "FitMeasureWrap"
	FitMeasureWrap.Size = UDim2.fromOffset(gui.Size.X.Offset, 1000)
	FitMeasureWrap.TextWrapped = true
	FitMeasureWrap.TextTransparency = 1
	return function(collectionTable) --[[ Line: 333 ]]
		--[[
		Upvalues:
			[1] = FitMeasure
			[2] = FitMeasureWrap
			[3] = gui
		--]]
		for index, collectionState in collectionTable do
			local v_5 = collectionState[1]
			local flag_4 = collectionState[2]
			local FitMeasure_2 = FitMeasure
			local FitMeasureWrap_2 = FitMeasureWrap
			local FitMeasureWrap_3 = FitMeasureWrap
			local FitMeasureWrap_4 = FitMeasureWrap
			FitMeasure_2.TextSize = v_5
			FitMeasureWrap_2.TextSize = v_5
			FitMeasureWrap_3.RichText = gui.RichText
			FitMeasureWrap_4.Text = gui.Text
			local Y = FitMeasure.TextBounds.Y

			if Y <= 0 then
				local v_7 = v_5
				break
			end

			FitMeasureWrap_4 = FitMeasureWrap.TextBounds.Y / Y + 0.5

			if math.floor(FitMeasureWrap_4) > flag_4 then
				continue
			end

			local v_7 = v_5
			break
		end

		gui.TextWrapped = true
		gui.TextSize = collectionTable[#collectionTable][1]
	end
end

local entryTable = {}

local function textWidth(value_3: string, Family_2: userdata, value_4: number) --[[ Line: 355 ]]
	--[[
	Upvalues:
		[1] = entryTable
		[2] = TextService
	--]]
	if value_3 == "" then
		return 0
	end

	local v_8 = value_3 .. "|" .. value_4 .. "|" .. Family_2.Family .. "|" .. Family_2.Weight.Name
	local flag_5 = entryTable[v_8]

	if flag_5 then
		return flag_5
	end

	local GetTextBoundsParams = Instance.new("GetTextBoundsParams")
	GetTextBoundsParams.Text = value_3
	GetTextBoundsParams.Font = Family_2
	GetTextBoundsParams.Size = value_4
	GetTextBoundsParams.Width = 100000
	local v_9, X = pcall(TextService.GetTextBoundsAsync, TextService, GetTextBoundsParams)

	if not v_9 then
		return (utf8.len(value_3) or #value_3) * value_4 * 0.8
	end

	v_9 = X.X
	X = math.ceil(v_9)
	entryTable[v_8] = X
	return X
end

local function run(self: userdata, PickGiven) --[[ Line: 378 ]]
	--[[
	Upvalues:
		[1] = Outfits
		[2] = ForgeStyle
		[3] = TweenService
		[4] = text_2
		[5] = Names
		[6] = lineFitter
		[7] = Language
		[8] = FirstNamePicker
		[9] = t
		[10] = flag_3
		[11] = state_table
		[12] = NewDots
		[13] = UIState
		[14] = localPlayer
		[15] = Leveling
		[16] = SpinWarnings
		[17] = random
		[18] = Sounds
		[19] = SwordConfig
		[20] = MenuScroll
		[21] = Lang
		[22] = grouped
		[23] = ConfirmBox
		[24] = flag
		[25] = Appearance
		[26] = ownedTable
		[27] = ReplicatedStorage
		[28] = DrawStyles
		[29] = Weapons
		[30] = Christmas
		[31] = Shamisen
		[32] = Economy
		[33] = capturedVar_u_1
		[34] = stateTableState
		[35] = collection
		[36] = vector2
		[37] = ItemIcon
		[38] = entry
		[39] = textWidth
		[40] = stateTableData
		[41] = flag_2
		[42] = Bosses
		[43] = Ghost
		[44] = Quests
		[45] = Path
		[46] = MarketplaceService
		[47] = Shop
		[48] = press
		[49] = leave
		[50] = open
	--]]
	local TorsoTable = table.clone(PickGiven.Colours)
	local AccessoryColourTable = table.clone(PickGiven.Look or Outfits.DEFAULT)
	local Destroy, v_10 = ForgeStyle.panel(self, "Customise", 680)
	TweenService:Create(Destroy, TweenInfo.new(0.6), {
		["Owned"] = 0.06
	}):Play()
	TweenService:Create(v_10, TweenInfo.new(0.6), {
		["table"] = 0
	}):Play()
	local capturedVar_u_11 = text_2(v_10, "", 15, ForgeStyle.LABEL, ForgeStyle.DIM, 210, 90)
	local label_2 = text_2(v_10, Names.full(PickGiven.Family, PickGiven.Given), 42, ForgeStyle.TITLE, ForgeStyle.TEXT, 210, 114)
	local NameRow_2 = nil
	local label_3 = nil
	local setColour = nil
	local CurrentName = text_2(v_10, "", 14, ForgeStyle.BODY, ForgeStyle.DIM, 210, 160)
	CurrentName.Name = "CurrentName"
	CurrentName.Size = UDim2.fromOffset(470, 36)
	CurrentName.TextWrapped = true
	CurrentName.TextYAlignment = Enum.TextYAlignment.Top
	local callback = lineFitter(v_10, CurrentName)

	local function fitCurrentLine() --[[ Line: 406 ]]
		--[[
		Upvalues:
			[1] = callback
		--]]
		callback({
			{ 14, 1 },
			{ 13, 2 },
			{ 12, 2 },
			{ 11, 2 }
		})
	end

	CurrentName:GetPropertyChangedSignal("AbsoluteSize"):Connect(fitCurrentLine)

	local function showCurrent() --[[ Line: 410 ]]
		--[[
		Upvalues:
			[1] = Names
			[2] = flag_65
			[3] = Language
			[4] = CurrentName
			[5] = fitCurrentLine
			[6] = label_2
			[7] = ForgeStyle
			[8] = label_3
			[9] = setColour
		--]]
		local TEXT, label_4 = Names.describe(flag_65, Language.current())
		CurrentName.Text = TEXT
		CurrentName.TextColor3 = label_4
		fitCurrentLine()
		label_4 = label_2

		if Names.get(flag_65 or "") then
			TEXT = Names.colourOf(flag_65)
		else
			TEXT = ForgeStyle.TEXT
		end

		label_4.TextColor3 = TEXT

		if label_3 and setColour then
			label_3.Text = flag_65
			label_3.TextColor3 = label_2.TextColor3
			setColour.setColour(label_2.TextColor3)
		end
	end

	showCurrent()
	local capturedVar_u_12 = text_2(v_10, "", 15, ForgeStyle.BODY, ForgeStyle.WARNING, 210, 562)

	if PickGiven.PickGiven then
		local NameRow = Instance.new("Frame")
		NameRow.Name = "NameRow"
		NameRow.BackgroundTransparency = 1
		NameRow.Position = UDim2.fromOffset(210, 114)
		NameRow.Size = UDim2.fromOffset(470, 52)
		NameRow.Visible = false
		local uiStyle = Instance.new("UIListLayout")
		uiStyle.FillDirection = Enum.FillDirection.Horizontal
		uiStyle.VerticalAlignment = Enum.VerticalAlignment.Center
		uiStyle.SortOrder = Enum.SortOrder.LayoutOrder
		uiStyle.Parent = NameRow
		local Family = text_2(NameRow, flag_65, 42, ForgeStyle.TITLE, ForgeStyle.TEXT, 0, 0)
		Family.Name = "Family"
		Family.AutomaticSize = Enum.AutomaticSize.X
		Family.Size = UDim2.fromOffset(0, 52)
		Family.LayoutOrder = 1
		local firstNamePicker = FirstNamePicker.new(NameRow, {
			["TextColor3"] = "FirstName",
			["lineFitter"] = nil,
			["TEXT"] = 42,
			["showCurrent"] = nil,
			["full"] = nil,
			["Changed"] = nil,
			["Problem"] = nil,
			["Spin"] = nil,
			["Count"] = nil,
			["Position"] = UDim2.new(),
			["Colour"] = ForgeStyle.TEXT,
			["Start"] = v_1,
			["Saved"] = v_1,
			["Save"] = PickGiven.PickGiven,
			["Changed"] = function(param_6: string) --[[ Line: 454 ]]
				--[[
				Upvalues:
					[1] = v_1
					[2] = label_2
					[3] = Names
					[4] = flag_65
				--]]
				label_2.Text = Names.full(flag_65, param_6)
			end,
			["Problem"] = function(text_3: string) --[[ Line: 458 ]]
				--[[
				Upvalues:
					[1] = capturedVar_u_12
				--]]
				capturedVar_u_12.Text = text_3
			end
		})
		firstNamePicker.Frame.LayoutOrder = 2
		NameRow.Parent = v_10
		NameRow_2 = NameRow
		label_3 = Family
		setColour = firstNamePicker
		showCurrent()
	end

	local flag_6 = false
	local flag_7 = false

	local function callback_2() --[[ Line: 469 ]] end

	local function callback_3(param_7: userdata) --[[ Line: 470 ]] end

	local collectionData = {}
	local flag_8 = false
	local flag_9 = PickGiven.PickGiven ~= nil and true or PickGiven.Spin ~= nil
	local AppearanceTable = {}

	for index_2, entry_2 in flag_9 and {
		"Home",
		"Appearance",
		"Style",
		"Name",
		"Loadout"
	} or { "Appearance", "Style" } do
		local frame = Instance.new("Frame")
		frame.Name = entry_2
		frame.BackgroundTransparency = 1
		frame.Size = UDim2.fromScale(1, 1)
		frame.Visible = false
		frame.Parent = v_10
		AppearanceTable[entry_2] = frame
	end

	local capturedVar_u_13 = flag_9 and "Home" or "Style"
	local flag_10 = nil
	local flag_11 = nil

	local function hint() --[[ Line: 493 ]]
		--[[
		Upvalues:
			[1] = flag_11
			[2] = PickGiven
			[3] = t
		--]]
		if flag_11 == nil then
			return
		else
			local flag_12 = not PickGiven.Spin and 0 or PickGiven.Spin.Count()
			local flag_13, flag_14

			if PickGiven.PickGiven and PickGiven.Spin then
				flag_13 = flag_11

				if flag_12 == 1 then
					flag_14 = t("Pick a first name or spin a new family name ({count} spin).", {
						["tostring"] = nil,
						["count"] = flag_12
					})
				else
					flag_14 = t("Pick a first name or spin a new family name ({count} spins).", {
						["tostring"] = nil,
						["count"] = flag_12
					})
				end

				flag_13.Text = flag_14
				return
			elseif PickGiven.Spin then
				flag_14 = flag_11

				if flag_12 == 1 then
					flag_13 = t("Spin a new family name ({count} spin).", {
						["tostring"] = nil,
						["count"] = flag_12
					})
				else
					flag_13 = t("Spin a new family name ({count} spins).", {
						["tostring"] = nil,
						["count"] = flag_12
					})
				end

				flag_14.Text = flag_13
			else
				flag_11.Text = ""
			end
		end
	end

	local function open_2(flag_15: string) --[[ Line: 510 ]]
		--[[
		Upvalues:
			[1] = AppearanceTable
			[2] = flag_3
			[3] = callback_2
			[4] = callback_3
			[5] = NameRow_2
			[6] = label_2
			[7] = capturedVar_u_11
			[8] = Language
			[9] = t
			[10] = state_table
			[11] = capturedVar_u_12
			[12] = hint
			[13] = flag_10
			[14] = capturedVar_u_13
			[15] = PickGiven
		--]]
		if AppearanceTable[flag_15] ~= nil then
			flag_3 = flag_15
			callback_2()

			if flag_15 == "Style" or flag_15 == "Loadout" then
				callback_3(AppearanceTable[flag_15])
			end

			for index_3, collection_2 in AppearanceTable do
				collection_2.Visible = index_3 == flag_15
			end

			if NameRow_2 then
				NameRow_2.Visible = flag_15 == "Name"
				label_2.Visible = flag_15 ~= "Name"
			end

			capturedVar_u_11.Text = Language.spaced(t(state_table[flag_15]))
			capturedVar_u_12.Text = ""
			hint()

			if flag_10 then
				flag_10.Visible = flag_15 ~= capturedVar_u_13 and true or PickGiven.Back == true
			end
		end
	end

	local Home = AppearanceTable.Home

	if Home then
		local Activated = ForgeStyle.button(Home, "ToAppearance", Language.spaced(t("CUSTOMISE APPEARANCE")), "Outline", UDim2.fromOffset(210, 194), UDim2.fromOffset(380, 50))
		text_2(Home, t("Hair, outfit, accessory, face, skins, effects and colours."), 15, ForgeStyle.BODY, ForgeStyle.DIM, 210, 250)
		local Activated_2 = ForgeStyle.button(Home, "ToName", Language.spaced(t("CUSTOMISE NAME")), "Outline", UDim2.fromOffset(210, 284), UDim2.fromOffset(380, 50))
		flag_11 = text_2(Home, "", 15, ForgeStyle.BODY, ForgeStyle.DIM, 210, 340)
		local Activated_3 = ForgeStyle.button(Home, "ToLoadout", Language.spaced(t("LOADOUT")), "Outline", UDim2.fromOffset(210, 374), UDim2.fromOffset(380, 50))
		text_2(Home, t("Select draw style or change weapon."), 15, ForgeStyle.BODY, ForgeStyle.DIM, 210, 430)

		for index_4, entry_3 in { Activated, Activated_2, Activated_3 } do
			entry_3.TextSize = 16
		end

		NewDots.place(NewDots.corner(Activated), "Character.Appearance")
		NewDots.place(NewDots.corner(Activated_2), "Character.Name")
		NewDots.place(NewDots.corner(Activated_3), "Character.Loadout")
		Activated.Activated:Connect(function() --[[ Line: 554 ]]
			--[[
			Upvalues:
				[1] = open_2
			--]]
			open_2("Style")
		end)
		Activated_2.Activated:Connect(function() --[[ Line: 557 ]]
			--[[
			Upvalues:
				[1] = open_2
			--]]
			open_2("Name")
		end)
		Activated_3.Activated:Connect(function() --[[ Line: 560 ]]
			--[[
			Upvalues:
				[1] = open_2
			--]]
			open_2("Loadout")
		end)
	end

	local Name = AppearanceTable.Name
	local amount = 194

	if Name then
		ForgeStyle.tickBox(Name, "SkipRoll", t("SKIP ANIMATION"), UDim2.fromOffset(210, amount), UIState.Settings.SkipNameRoll, function(param_8: boolean) --[[ Line: 573 ]]
			--[[
			Upvalues:
				[1] = UIState
			--]]
			UIState.set("SkipNameRoll", param_8)
		end)
		amount = amount + 34
	end

	local text_6

	if Name and PickGiven.Spin then
		local Spin = PickGiven.Spin
		local Activated_4 = ForgeStyle.button(Name, "Spin", "", "Outline", UDim2.fromOffset(210, amount), UDim2.fromOffset(300, 36))
		Activated_4.TextSize = 15
		local param_9 = nil
		local param_10 = nil
		local text_4 = nil

		local function callback_4() --[[ Line: 588 ]] end

		local Activated_5 = ForgeStyle.button(Name, "SpinAll", Language.spaced(t("ROLL ALL")), "Outline", UDim2.fromOffset(522, amount - 34), UDim2.fromOffset(150, 30))
		Activated_5.TextSize = 15

		local function caption() --[[ Line: 593 ]]
			--[[
			Upvalues:
				[1] = Activated_4
				[2] = flag_8
				[3] = param_9
				[4] = Language
				[5] = t
				[6] = Spin
			--]]
			local Activated_6 = Activated_4
			local v_14

			if flag_8 and param_9 == nil then
				v_14 = Language.spaced(t("SPIN AGAIN · {count}"), {
					["reverse"] = nil,
					["count"] = Spin.Count()
				})
			else
				v_14 = Language.spaced(t("SPIN FAMILY NAME · {count}"), {
					["reverse"] = nil,
					["count"] = Spin.Count()
				})
			end

			Activated_6.Text = v_14
		end

		caption()
		local Odds = text_2(Name, Names.oddsRich(nil, Language.current()), 15, ForgeStyle.BODY, ForgeStyle.DIM, 210, amount + 42)
		Odds.Name = "Odds"
		Odds.RichText = true
		Odds.Size = UDim2.fromOffset(470, 32)
		Odds.TextWrapped = true
		Odds.TextYAlignment = Enum.TextYAlignment.Top
		local callback_5 = lineFitter(Name, Odds)

		local function fitOddsLine() --[[ Line: 610 ]]
			--[[
			Upvalues:
				[1] = callback_5
			--]]
			callback_5({
				{ 15, 1 },
				{ 13, 2 },
				{ 12, 2 },
				{ 11, 2 }
			})
		end

		fitOddsLine()
		Odds:GetPropertyChangedSignal("AbsoluteSize"):Connect(fitOddsLine)
		Odds:GetPropertyChangedSignal("Text"):Connect(fitOddsLine)
		local SpinResult = Instance.new("Frame")
		SpinResult.Name = "SpinResult"
		SpinResult.Active = true
		SpinResult.BackgroundColor3 = ForgeStyle.PANEL
		SpinResult.BorderSizePixel = 0
		SpinResult.Position = UDim2.fromOffset(198, amount + 76)
		SpinResult.Size = UDim2.fromOffset(484, 204)
		SpinResult.ZIndex = 10
		SpinResult.Visible = false
		SpinResult.Parent = Name

		local function boxText(param_11: string, value_5: number, param_12: userdata, param_13: userdata, param_14: number, param_15: number?) --[[ Line: 627 ]]
			--[[
			Upvalues:
				[1] = text_2
				[2] = SpinResult
			--]]
			local gui_2 = text_2(SpinResult, param_11, value_5, param_12, param_13, 12, param_14)
			gui_2.Size = UDim2.fromOffset(460, param_15 or value_5 + 10)
			gui_2.TextWrapped = param_15 ~= nil
			gui_2.TextYAlignment = Enum.TextYAlignment.Top
			gui_2.ZIndex = 11
			return gui_2
		end

		local gui_3 = text_2(SpinResult, Language.spaced(t("NEW FAMILY NAME")), 15, ForgeStyle.LABEL, ForgeStyle.DIM, 12, 14)
		gui_3.Size = UDim2.fromOffset(460, 25)
		gui_3.TextWrapped = false
		gui_3.TextYAlignment = Enum.TextYAlignment.Top
		gui_3.ZIndex = 11
		local gui_4 = text_2(SpinResult, "", 44, ForgeStyle.TITLE, ForgeStyle.TEXT, 12, 38)
		gui_4.Size = UDim2.fromOffset(460, 54)
		gui_4.TextWrapped = false
		gui_4.TextYAlignment = Enum.TextYAlignment.Top
		gui_4.ZIndex = 11
		local UIScale = Instance.new("UIScale")
		UIScale.Parent = gui_4
		local gui_5 = text_2(SpinResult, "", 15, ForgeStyle.BODY, ForgeStyle.DIM, 12, 96)
		gui_5.Size = UDim2.fromOffset(460, 44)
		gui_5.TextWrapped = true
		gui_5.TextYAlignment = Enum.TextYAlignment.Top
		gui_5.ZIndex = 11
		local callback_6 = lineFitter(SpinResult, gui_5)
		local button = ForgeStyle.button(SpinResult, "KeepNew", "", "Fill", UDim2.fromOffset(12, 148), UDim2.fromOffset(222, 44))
		local Activated_7 = ForgeStyle.button(SpinResult, "KeepOld", "", "Outline", UDim2.fromOffset(246, 148), UDim2.fromOffset(222, 44))

		for index_5, entry_4 in { button, Activated_7 } do
			entry_4.TextSize = 15
			entry_4.ZIndex = 12
		end

		local function showSpin(text_5: string) --[[ Line: 647 ]]
			--[[
			Upvalues:
				[1] = gui_4
				[2] = gui_5
				[3] = Names
				[4] = Language
				[5] = button
				[6] = t
				[7] = Activated_7
				[8] = flag_65
				[9] = SpinResult
				[10] = callback_6
				[11] = flag_8
				[12] = text_4
				[13] = caption
			--]]
			gui_4.Text = text_5
			gui_4.TextTransparency = 0
			local gui_6 = gui_5
			local gui_7 = gui_5
			local v_15, Activated_8 = Names.describe(text_5, Language.current())
			gui_6.Text = v_15
			gui_7.TextColor3 = Activated_8
			button.Text = Language.spaced(t("KEEP {name}"), {
				["(%d%d%d)"] = nil,
				["name"] = string.upper(text_5)
			})
			Activated_7.Text = Language.spaced(t("KEEP {name}"), {
				["(%d%d%d)"] = nil,
				["name"] = string.upper(flag_65)
			})
			Activated_8 = Activated_7
			button.Visible = true
			Activated_8.Visible = true
			SpinResult.Visible = true
			callback_6({
				{ 15, 2 },
				{ 14, 2 },
				{ 13, 2 },
				{ 12, 2 },
				{ 11, 2 }
			})
			flag_8 = true
			text_4 = text_5
			caption()
		end

		local function roll() --[[ Line: 660 ]]
			--[[
			Upvalues:
				[1] = flag_7
				[2] = flag_6
				[3] = Spin
				[4] = capturedVar_u_12
				[5] = localPlayer
				[6] = t
				[7] = Leveling
				[8] = param_9
				[9] = flag_8
				[10] = text_4
				[11] = SpinWarnings
				[12] = flag_65
				[13] = callback_4
				[14] = SpinResult
				[15] = button
				[16] = Activated_7
				[17] = gui_5
				[18] = gui_4
				[19] = UIState
				[20] = Names
				[21] = random
				[22] = Sounds
				[23] = SwordConfig
				[24] = showSpin
				[25] = UIScale
				[26] = TweenService
				[27] = caption
			--]]
			if flag_7 or flag_6 then
				return
			else
				local flag_16, flag_17

				if Spin.Count() < 1 then
					flag_16 = capturedVar_u_12

					if localPlayer:GetAttribute("PaidRandomRestricted") == false then
						flag_17 = t("No rename spins left: {count} each level up, and more in the SHOP.", {
							["floor"] = nil,
							["count"] = Leveling.SpinsPerLevel
						})
					else
						flag_17 = t("No rename spins left: {count} each level up.", {
							["floor"] = nil,
							["count"] = Leveling.SpinsPerLevel
						})
					end

					flag_16.Text = flag_17
					return
				else
					flag_6 = true
					capturedVar_u_12.Text = ""

					if param_9 then
						flag_17 = param_9
					else
						flag_17 = flag_8 and text_4 and { text_4 } or nil
					end

					if flag_17 and not SpinWarnings.ask(t("Spin again?"), flag_17, flag_65) then
						flag_6 = false
						return
					else
						flag_16, flag_17 = Spin.Roll(flag_8)

						if flag_16 == nil then
							flag_6 = false
							capturedVar_u_12.Text = flag_17 or t("Couldn\'t spin. Try again.")
						else
							callback_4()
							SpinResult.Visible = true
							flag_17 = Activated_7
							button.Visible = false
							flag_17.Visible = false
							gui_5.Text = ""
							gui_4.TextTransparency = 0.45
							flag_17 = os.clock()
							local amount_2 = 0.05

							while not UIState.Settings.SkipNameRoll and os.clock() - flag_17 < 1.4 do
								gui_4.Text = Names.roll(random).Name
								Sounds.flat(SwordConfig.Sounds.UIHover, SwordConfig.Sounds.UIVolume * 0.5, 0.08)
								task.wait(amount_2)
								amount_2 = amount_2 * 1.17
							end

							showSpin(flag_16)
							UIScale.Scale = 1.2
							TweenService:Create(UIScale, TweenInfo.new(0.45, Enum.EasingStyle.Back), {
								["RichText"] = 1
							}):Play()
							Sounds.flat(SwordConfig.Sounds.UIClick, SwordConfig.Sounds.UIVolume, 0.05)
							flag_6 = false
							caption()
						end
					end
				end
			end
		end

		local function keep(flag_18: string) --[[ Line: 706 ]]
			--[[
			Upvalues:
				[1] = flag_8
				[2] = flag_6
				[3] = text_4
				[4] = flag_65
				[5] = SpinWarnings
				[6] = t
				[7] = Spin
				[8] = label_2
				[9] = Names
				[10] = v_1
				[11] = showCurrent
				[12] = SpinResult
				[13] = capturedVar_u_12
				[14] = caption
			--]]
			if flag_8 and not flag_6 then
				flag_6 = true
				local v_16 = text_4

				if v_16 then
					if flag_18 == "New" then
						local v_19 = v_16
					else
						local v_19 = flag_65
					end

					if flag_18 == "New" then
						v_16 = flag_65
					end

					if not SpinWarnings.ask(t("Keep {name}?", {
						["math"] = nil,
						["name"] = string.upper(v_19)
					}), { v_16 }, v_19) then
						flag_6 = false
						return
					end
				end

				local v_19
				v_19, v_16 = Spin.Keep(flag_18)
				flag_6 = false

				if v_19 then
					label_2.Text = Names.full(v_19, v_1)
					showCurrent()
					SpinResult.Visible = false
					flag_8 = false
					text_4 = nil
					capturedVar_u_12.Text = ""
				else
					capturedVar_u_12.Text = v_16 or t("Couldn\'t choose. Try again.")
				end

				caption()
			end
		end

		Activated_4.Activated:Connect(roll)
		button.Activated:Connect(function() --[[ Line: 738 ]]
			--[[
			Upvalues:
				[1] = keep
			--]]
			keep("New")
		end)
		Activated_7.Activated:Connect(function() --[[ Line: 741 ]]
			--[[
			Upvalues:
				[1] = keep
			--]]
			keep("Old")
		end)
		local Activated_9 = ForgeStyle.button(Name, "SpinTen", Language.spaced(t("SPIN x{count}", {
			["format"] = 10
		})), "Outline", UDim2.fromOffset(522, amount), UDim2.fromOffset(150, 36))
		Activated_9.TextSize = 15
		local SpinTenResult = Instance.new("Frame")
		SpinTenResult.Name = "SpinTenResult"
		SpinTenResult.Active = true
		SpinTenResult.BackgroundColor3 = ForgeStyle.PANEL
		SpinTenResult.BorderSizePixel = 0
		SpinTenResult.Position = UDim2.fromOffset(198, amount + 76)
		SpinTenResult.Size = UDim2.fromOffset(484, 222)
		SpinTenResult.ZIndex = 10
		SpinTenResult.Visible = false
		SpinTenResult.Parent = Name
		local capturedVar_u_20 = text_2(SpinTenResult, Language.spaced(t("TEN NEW FAMILY NAMES")), 15, ForgeStyle.LABEL, ForgeStyle.DIM, 12, 4)
		capturedVar_u_20.ZIndex = 11
		local Names_2 = Instance.new("ScrollingFrame")
		Names_2.Name = "Names"
		Names_2.Active = true
		Names_2.BackgroundTransparency = 1
		Names_2.BorderSizePixel = 0
		Names_2.Position = UDim2.fromOffset(12, 30)
		Names_2.Size = UDim2.fromOffset(472, 128)
		Names_2.CanvasSize = UDim2.fromOffset(0, 128)
		Names_2.ScrollingDirection = Enum.ScrollingDirection.Y
		Names_2.ScrollBarThickness = 4
		Names_2.ScrollBarImageColor3 = ForgeStyle.DIM
		Names_2.ZIndex = 11
		Names_2.Parent = SpinTenResult
		MenuScroll.watch(Names_2)
		local entryState = {}
		local collection_3 = {}
		local gui_8 = text_2(SpinTenResult, "", 15, ForgeStyle.BODY, ForgeStyle.DIM, 12, 158)
		gui_8.Size = UDim2.fromOffset(460, 32)
		gui_8.TextYAlignment = Enum.TextYAlignment.Top
		gui_8.ZIndex = 11
		local callback_7 = lineFitter(SpinTenResult, gui_8)
		local button_2 = ForgeStyle.button(SpinTenResult, "KeepPicked", "", "Fill", UDim2.fromOffset(12, 190), UDim2.fromOffset(222, 28))
		local button_3 = ForgeStyle.button(SpinTenResult, "KeepOwn", "", "Outline", UDim2.fromOffset(246, 190), UDim2.fromOffset(222, 28))

		for index_6, entry_5 in { button_2, button_3 } do
			entry_5.TextSize = 15
			entry_5.ZIndex = 12
		end

		local flag_19 = 0
		local entryData = {}

		local function cellText(param_16: string) --[[ Line: 803 ]]
			--[[
			Upvalues:
				[1] = Names
			--]]
			return string.format("<font color=\"#%s\">%s</font>", Names.colourOf(param_16):ToHex(), param_16)
		end

		local function placeRarity(param_17: number) --[[ Line: 806 ]]
			--[[
			Upvalues:
				[1] = entryState
				[2] = entryData
			--]]
			local AbsoluteSize = entryState[param_17]
			local flag_20 = entryData[param_17]

			if AbsoluteSize ~= nil and flag_20 ~= nil then
				local value_6 = AbsoluteSize.Size.X.Offset <= 0 and 1 or AbsoluteSize.AbsoluteSize.X / AbsoluteSize.Size.X.Offset
				local value_7 = value_6 <= 0 and 0 or AbsoluteSize.TextBounds.X / value_6
				flag_20.Position = UDim2.fromOffset(math.ceil(value_7) + 8, 2)
			end
		end

		local function showRarity(param_18: number, flag_21: string?) --[[ Line: 816 ]]
			--[[
			Upvalues:
				[1] = entryData
				[2] = Names
				[3] = Lang
				[4] = t
				[5] = placeRarity
			--]]
			local flag_22 = entryData[param_18]

			if flag_22 ~= nil then
				local Rarity_2

				if flag_21 then
					Rarity_2 = Names.get(flag_21)
				else
					Rarity_2 = nil
				end

				flag_22.Text = not Rarity_2 and "" or Lang.upper(t(Rarity_2.Rarity))
				placeRarity(param_18)
			end
		end

		local function pick(flag_23: number) --[[ Line: 825 ]]
			--[[
			Upvalues:
				[1] = param_9
				[2] = flag_6
				[3] = flag_19
				[4] = collection_3
				[5] = gui_8
				[6] = Names
				[7] = Language
				[8] = callback_7
				[9] = button_2
				[10] = t
			--]]
			local paramTable = param_9

			if paramTable ~= nil and (paramTable[flag_23] ~= nil and not flag_6) then
				flag_19 = flag_23

				for index_7, collection_4 in collection_3 do
					collection_4.Enabled = index_7 == flag_23
				end

				local gui_9 = gui_8
				local gui_10 = gui_8
				local v_21, v_22 = Names.describe(paramTable[flag_23], Language.current())
				gui_9.Text = v_21
				gui_10.TextColor3 = v_22
				callback_7({
					{ 15, 1 },
					{ 13, 2 },
					{ 12, 2 },
					{ 11, 2 }
				})
				button_2.Text = Language.spaced(t("KEEP {name}"), {
					["(%d%d%d)"] = nil,
					["name"] = string.upper(paramTable[flag_23])
				})
				button_2.Visible = true
			end
		end

		local function cellAt(value_8: number) --[[ Line: 841 ]]
			--[[
			Upvalues:
				[1] = entryState
				[2] = ForgeStyle
				[3] = MenuScroll
				[4] = pick
				[5] = Names_2
				[6] = collection_3
				[7] = entryData
				[8] = placeRarity
			--]]
			local flag_24 = entryState[value_8]

			if flag_24 then
				return flag_24
			end

			local button_4 = Instance.new("TextButton")
			button_4.Name = "Name" .. value_8
			button_4.AutoButtonColor = false
			button_4.BackgroundColor3 = ForgeStyle.PANEL
			button_4.BorderSizePixel = 0
			local v_23 = (value_8 - 1) % 2 * 236
			local value_9 = (value_8 - 1) / 2
			button_4.Position = UDim2.fromOffset(v_23, math.floor(value_9) * 26)
			button_4.Size = UDim2.fromOffset(224, 24)
			button_4.FontFace = ForgeStyle.TITLE
			button_4.TextSize = 18
			button_4.TextXAlignment = Enum.TextXAlignment.Left
			button_4.RichText = true
			button_4.Text = ""
			button_4.ZIndex = 12
			local uiStyle_2 = Instance.new("UIPadding")
			uiStyle_2.PaddingLeft = UDim.new(0, 8)
			uiStyle_2.Parent = button_4
			local uiStyle_3 = Instance.new("UIStroke")
			uiStyle_3.ApplyStrokeMode = Enum.ApplyStrokeMode.Border
			uiStyle_3.Color = ForgeStyle.TEXT
			uiStyle_3.Thickness = 1
			uiStyle_3.Enabled = false
			uiStyle_3.Parent = button_4
			local Rarity = Instance.new("TextLabel")
			Rarity.Name = "Rarity"
			Rarity.BackgroundTransparency = 1
			Rarity.Size = UDim2.fromOffset(120, 24)
			Rarity.FontFace = ForgeStyle.TITLE
			Rarity.TextSize = 12
			Rarity.TextColor3 = ForgeStyle.DIM
			Rarity.TextXAlignment = Enum.TextXAlignment.Left
			Rarity.Text = ""
			Rarity.ZIndex = 13
			Rarity.Parent = button_4
			button_4.Activated:Connect(function() --[[ Line: 879 ]]
				--[[
				Upvalues:
					[1] = MenuScroll
					[2] = pick
					[3] = value_8
				--]]
				if not MenuScroll.dragged() then
					pick(value_8)
				end
			end)
			button_4.Parent = Names_2
			local collection_5 = collection_3
			local entry_6 = entryData
			entryState[value_8] = button_4
			collection_5[value_8] = uiStyle_3
			entry_6[value_8] = Rarity
			button_4:GetPropertyChangedSignal("TextBounds"):Connect(function() --[[ Line: 886 ]]
				--[[
				Upvalues:
					[1] = placeRarity
					[2] = value_8
				--]]
				placeRarity(value_8)
			end)
			button_4:GetPropertyChangedSignal("AbsoluteSize"):Connect(function() --[[ Line: 889 ]]
				--[[
				Upvalues:
					[1] = placeRarity
					[2] = value_8
				--]]
				placeRarity(value_8)
			end)
			return button_4
		end

		local function prepare(value_10: number) --[[ Line: 896 ]]
			--[[
			Upvalues:
				[1] = entryState
				[2] = cellAt
				[3] = collection_3
				[4] = Names_2
			--]]
			local value_11 = #entryState

			for index_8 = 1, math.max(value_10, value_11) do
				if index_8 <= value_10 then
					cellAt(index_8).Visible = true
				elseif entryState[index_8] then
					entryState[index_8].Visible = false
					collection_3[index_8].Enabled = false
				end
			end

			value_11 = value_10 / 2
			local v_24 = math.ceil(value_11)
			value_11 = math.max(v_24, 1)
			Names_2.CanvasSize = UDim2.fromOffset(0, (value_11 - 1) * 26 + 24)
			Names_2.CanvasPosition = Vector2.zero
		end

		local function fill(collection_6) --[[ Line: 909 ]]
			--[[
			Upvalues:
				[1] = prepare
				[2] = entryState
				[3] = ForgeStyle
				[4] = Names
				[5] = entryData
				[6] = Lang
				[7] = t
				[8] = placeRarity
			--]]
			prepare(#collection_6)

			for index_9, collection_7 in collection_6 do
				entryState[index_9].TextColor3 = ForgeStyle.TEXT
				entryState[index_9].Text = string.format("<font color=\"#%s\">%s</font>", Names.colourOf(collection_7):ToHex(), collection_7)
				local flag_25 = entryData[index_9]

				if flag_25 == nil then
					continue
				end

				local Rarity_3

				if collection_7 then
					Rarity_3 = Names.get(collection_7)
				else
					Rarity_3 = nil
				end

				flag_25.Text = not Rarity_3 and "" or Lang.upper(t(Rarity_3.Rarity))
				placeRarity(index_9)
			end
		end

		local function showTen(collection_8) --[[ Line: 917 ]]
			--[[
			Upvalues:
				[1] = param_9
				[2] = param_10
				[3] = capturedVar_u_20
				[4] = Language
				[5] = t
				[6] = fill
				[7] = SpinResult
				[8] = text_4
				[9] = SpinTenResult
				[10] = button_3
				[11] = flag_65
				[12] = flag_8
				[13] = Names
				[14] = pick
				[15] = caption
			--]]
			param_9 = collection_8
			param_10 = nil
			capturedVar_u_20.Text = Language.spaced(t("TEN NEW FAMILY NAMES"))
			fill(collection_8)
			SpinResult.Visible = false
			text_4 = nil
			SpinTenResult.Visible = true
			button_3.Text = Language.spaced(t("KEEP {name}"), {
				["tostring"] = nil,
				["name"] = string.upper(flag_65)
			})
			button_3.Visible = true
			flag_8 = true
			local amount_3 = (1 / 0)

			for index_10, collection_9 in collection_8 do
				local Chance = Names.get(collection_9)

				if Chance then
					Chance = Names.rarity(Chance.Rarity)
				end

				if not Chance or Chance.Chance >= amount_3 then
					continue
				end

				local Chance_2 = Chance.Chance
				local index_11 = index_10
			end

			pick(1)
			caption()
		end

		local function rollTen() --[[ Line: 940 ]]
			--[[
			Upvalues:
				[1] = flag_7
				[2] = flag_6
				[3] = Spin
				[4] = capturedVar_u_12
				[5] = t
				[6] = param_9
				[7] = flag_8
				[8] = text_4
				[9] = SpinWarnings
				[10] = flag_65
				[11] = SpinResult
				[12] = SpinTenResult
				[13] = button_2
				[14] = button_3
				[15] = gui_8
				[16] = capturedVar_u_20
				[17] = Language
				[18] = collection_3
				[19] = prepare
				[20] = UIState
				[21] = entryState
				[22] = Names
				[23] = random
				[24] = ForgeStyle
				[25] = entryData
				[26] = placeRarity
				[27] = Sounds
				[28] = SwordConfig
				[29] = Lang
				[30] = showTen
			--]]
			if flag_7 or flag_6 then
				return
			elseif Spin.Count() < 10 then
				capturedVar_u_12.Text = t("SPIN x10 needs {need} rename spins. Spins: {have}.", {
					["reverse"] = 10,
					["floor"] = nil,
					["have"] = Spin.Count()
				})
				return
			else
				flag_6 = true
				capturedVar_u_12.Text = ""
				local param_19

				if param_9 then
					param_19 = param_9
				else
					param_19 = flag_8 and text_4 and { text_4 } or nil
				end

				if param_19 and not SpinWarnings.ask(t("Spin x{count}?", {
					[""] = 10
				}), param_19, flag_65) then
					flag_6 = false
					return
				else
					local entry_7
					entry_7, param_19 = Spin.RollTen(param_9 ~= nil)

					if entry_7 == nil then
						flag_6 = false
						capturedVar_u_12.Text = param_19 or t("Couldn\'t spin. Try again.")
					else
						SpinResult.Visible = false
						SpinTenResult.Visible = true
						param_19 = button_3
						button_2.Visible = false
						param_19.Visible = false
						gui_8.Text = ""
						capturedVar_u_20.Text = Language.spaced(t("TEN NEW FAMILY NAMES"))

						for index_12, collection_10 in collection_3 do
							collection_10.Enabled = false
						end

						prepare(#entry_7)
						param_19 = os.clock()
						local amount_4 = 0.05
						local Rarity_4

						while not UIState.Settings.SkipNameRoll and os.clock() - param_19 < 1.4 do
							for index_13 = 1, #entry_7 do
								entryState[index_13].Text = Names.roll(random).Name
								entryState[index_13].TextColor3 = ForgeStyle.DIM
								Rarity_4 = entryData[index_13]

								if Rarity_4 == nil then
									continue
								end

								Rarity_4.Text = ""
								placeRarity(index_13)
							end

							Sounds.flat(SwordConfig.Sounds.UIHover, SwordConfig.Sounds.UIVolume * 0.5, 0.08)
							task.wait(amount_4)
							amount_4 = amount_4 * 1.17
						end

						for index_14 = 1, #entry_7 do
							entryState[index_14].TextColor3 = ForgeStyle.TEXT
							local flag_26 = entryState[index_14]
							param_19 = entry_7[index_14]
							flag_26.Text = string.format("<font color=\"#%s\">%s</font>", Names.colourOf(param_19):ToHex(), param_19)
							flag_26 = entry_7[index_14]
							param_19 = entryData[index_14]

							if param_19 ~= nil then
								if flag_26 then
									Rarity_4 = Names.get(flag_26)
								else
									Rarity_4 = nil
								end

								param_19.Text = not Rarity_4 and "" or Lang.upper(t(Rarity_4.Rarity))
								placeRarity(index_14)
							end

							Sounds.flat(SwordConfig.Sounds.UIClick, SwordConfig.Sounds.UIVolume * 0.6, 0.05)
							task.wait(0.06)
						end

						flag_6 = false
						showTen(entry_7)
					end
				end
			end
		end

		local function showList(param_20, param_21: number) --[[ Line: 995 ]]
			--[[
			Upvalues:
				[1] = param_9
				[2] = param_10
				[3] = capturedVar_u_20
				[4] = Language
				[5] = t
				[6] = grouped
				[7] = fill
				[8] = SpinResult
				[9] = text_4
				[10] = SpinTenResult
				[11] = button_3
				[12] = flag_65
				[13] = flag_8
				[14] = pick
				[15] = caption
			--]]
			param_9 = param_20
			param_10 = param_21
			capturedVar_u_20.Text = Language.spaced(t("BEST OF {count} ROLLS"), {
				["reverse"] = nil,
				["count"] = grouped(param_21)
			})
			fill(param_20)
			SpinResult.Visible = false
			text_4 = nil
			SpinTenResult.Visible = true
			button_3.Text = Language.spaced(t("KEEP {name}"), {
				["(%d%d%d)"] = nil,
				["name"] = string.upper(flag_65)
			})
			button_3.Visible = true
			flag_8 = true
			pick(1)
			caption()
		end

		local function rollAll() --[[ Line: 1012 ]]
			--[[
			Upvalues:
				[1] = flag_7
				[2] = flag_6
				[3] = Spin
				[4] = capturedVar_u_12
				[5] = localPlayer
				[6] = t
				[7] = Leveling
				[8] = grouped
				[9] = param_9
				[10] = flag_8
				[11] = text_4
				[12] = SpinWarnings
				[13] = flag_65
				[14] = ConfirmBox
				[15] = param_10
				[16] = SpinResult
				[17] = SpinTenResult
				[18] = button_2
				[19] = button_3
				[20] = gui_8
				[21] = capturedVar_u_20
				[22] = Language
				[23] = collection_3
				[24] = prepare
				[25] = UIState
				[26] = entryState
				[27] = Names
				[28] = random
				[29] = ForgeStyle
				[30] = entryData
				[31] = placeRarity
				[32] = Sounds
				[33] = SwordConfig
				[34] = showList
			--]]
			if flag_7 or flag_6 then
				return
			else
				local flag_27 = Spin.Count()
				local param_22, amount_5

				if flag_27 < 1 then
					param_22 = capturedVar_u_12

					if localPlayer:GetAttribute("PaidRandomRestricted") == false then
						amount_5 = t("No rename spins left: {count} each level up, and more in the SHOP.", {
							["floor"] = nil,
							["count"] = Leveling.SpinsPerLevel
						})
					else
						amount_5 = t("No rename spins left: {count} each level up.", {
							["floor"] = nil,
							["count"] = Leveling.SpinsPerLevel
						})
					end

					param_22.Text = amount_5
					return
				else
					flag_6 = true
					capturedVar_u_12.Text = ""
					amount_5 = t("Use all {count} spins?", {
						["floor"] = nil,
						["count"] = grouped(flag_27)
					})

					if param_9 then
						param_22 = param_9
					else
						param_22 = flag_8 and text_4 and { text_4 } or nil
					end

					local flag_28

					if param_22 == nil then
						flag_28 = false
					else
						flag_28 = #SpinWarnings.worth(param_22, flag_65) > 0
					end

					if flag_28 then
						flag_28 = SpinWarnings.ask(amount_5, param_22, flag_65)
					else
						flag_28 = ConfirmBox.ask(amount_5, t("Every name rolled is listed once, best first."))
					end

					if flag_28 then
						if param_9 == nil then
							amount_5 = false
						else
							amount_5 = param_10 ~= nil
						end

						local flag_29, v_25
						flag_29, v_25, param_22 = Spin.RollAll(amount_5, flag_27)

						if flag_29 == nil or v_25 == nil then
							flag_6 = false
							capturedVar_u_12.Text = param_22 or t("Couldn\'t spin. Try again.")
						else
							SpinResult.Visible = false
							text_4 = nil
							SpinTenResult.Visible = true
							param_22 = button_3
							button_2.Visible = false
							param_22.Visible = false
							gui_8.Text = ""
							capturedVar_u_20.Text = Language.spaced(t("BEST OF {count} ROLLS"), {
								["floor"] = nil,
								["count"] = grouped(v_25)
							})

							for index_15, collection_11 in collection_3 do
								collection_11.Enabled = false
							end

							param_22 = #flag_29
							local v_26 = math.min(param_22, 10)
							prepare(v_26)
							param_22 = os.clock()
							amount_5 = 0.05

							while not UIState.Settings.SkipNameRoll and os.clock() - param_22 < 1.4 do
								for index_16 = 1, v_26 do
									entryState[index_16].Text = Names.roll(random).Name
									entryState[index_16].TextColor3 = ForgeStyle.DIM
									flag_27 = entryData[index_16]

									if flag_27 == nil then
										continue
									end

									flag_27.Text = ""
									placeRarity(index_16)
								end

								Sounds.flat(SwordConfig.Sounds.UIHover, SwordConfig.Sounds.UIVolume * 0.5, 0.08)
								task.wait(amount_5)
								amount_5 = amount_5 * 1.17
							end

							Sounds.flat(SwordConfig.Sounds.UIClick, SwordConfig.Sounds.UIVolume * 0.6, 0.05)
							flag_6 = false
							showList(flag_29, v_25)
						end
					else
						flag_6 = false
						return
					end
				end
			end
		end

		local function keepTen(flag_30) --[[ Line: 1065 ]]
			--[[
			Upvalues:
				[1] = param_9
				[2] = flag_6
				[3] = flag_65
				[4] = SpinWarnings
				[5] = t
				[6] = Spin
				[7] = label_2
				[8] = Names
				[9] = v_1
				[10] = showCurrent
				[11] = SpinTenResult
				[12] = param_10
				[13] = flag_8
				[14] = capturedVar_u_12
				[15] = caption
			--]]
			if param_9 ~= nil and not flag_6 then
				flag_6 = true
				local paramState = param_9

				if type(flag_30) == "number" then
					local flag_31 = paramState[flag_30]
				else
					local flag_31 = flag_65
				end

				if flag_31 then
					local flag_32 = type(flag_30) == "number" and { flag_65 } or {}

					for index_17, param_23 in paramState do
						if index_17 == flag_30 then
							continue
						end

						table.insert(flag_32, param_23)
					end

					if not SpinWarnings.ask(t("Keep {name}?", {
						["%1,"] = nil,
						["name"] = string.upper(flag_31)
					}), flag_32, flag_31) then
						flag_6 = false
						return
					end
				end

				local flag_32, flag_31 = Spin.Keep(flag_30)
				flag_6 = false

				if flag_32 then
					label_2.Text = Names.full(flag_32, v_1)
					showCurrent()
					SpinTenResult.Visible = false
					param_9 = nil
					param_10 = nil
					flag_8 = false
					capturedVar_u_12.Text = ""
				else
					capturedVar_u_12.Text = flag_31 or t("Couldn\'t choose. Try again.")
				end

				caption()
			end
		end

		Activated_9.Activated:Connect(rollTen)
		Activated_5.Activated:Connect(rollAll)
		button_2.Activated:Connect(function() --[[ Line: 1104 ]]
			--[[
			Upvalues:
				[1] = keepTen
				[2] = flag_19
			--]]
			keepTen(flag_19)
		end)
		button_3.Activated:Connect(function() --[[ Line: 1107 ]]
			--[[
			Upvalues:
				[1] = keepTen
			--]]
			keepTen("Old")
		end)

		callback_4 = function() --[[ Line: 1115 ]]
			--[[
			Upvalues:
				[1] = param_9
				[2] = param_10
				[3] = SpinTenResult
			--]]
			if param_9 then
				param_9 = nil
				param_10 = nil
				SpinTenResult.Visible = false
			end
		end

		flag = function(flag_33: string) --[[ Line: 1123 ]]
			--[[
			Upvalues:
				[1] = open_2
				[2] = roll
				[3] = rollTen
				[4] = rollAll
				[5] = pick
				[6] = keepTen
				[7] = param_9
				[8] = keep
			--]]
			open_2("Name")

			if flag_33 == "Spin" then
				task.spawn(roll)
				return
			elseif flag_33 == "Ten" then
				task.spawn(rollTen)
				return
			elseif flag_33 == "All" then
				task.spawn(rollAll)
				return
			elseif string.sub(flag_33, 1, 4) == "Pick" then
				local v_27 = string.sub(flag_33, 5)
				local v_28 = tonumber(v_27) or 1
				pick(v_28)
				keepTen(v_28)
				return
			elseif param_9 and flag_33 == "Old" then
				keepTen("Old")
			else
				keep(flag_33)
			end
		end

		local flag_34 = Spin.PendingTen()
		local flag_35 = Spin.PendingRolled()
		local flag_36 = Spin.Pending()

		if flag_34 and flag_35 then
			showList(flag_34, flag_35)
			text_6 = "Name"
		elseif flag_34 then
			showTen(flag_34)
			text_6 = "Name"
		elseif flag_36 then
			showSpin(flag_36)
			text_6 = "Name"
		else
			text_6 = capturedVar_u_13
		end
	else
		text_6 = capturedVar_u_13
	end

	local Appearance_2 = AppearanceTable.Appearance
	local TorsoState = {}
	local collection_12 = {}

	local function mark_2(param_24: string) --[[ Line: 1161 ]]
		--[[
		Upvalues:
			[1] = TorsoState
			[2] = TorsoTable
		--]]
		for index_18, entry_8 in TorsoState[param_24] do
			entry_8.Enabled = index_18 == TorsoTable[param_24]
		end
	end

	local function applyCover() --[[ Line: 1171 ]]
		--[[
		Upvalues:
			[1] = AccessoryColourTable
			[2] = collection_12
			[3] = Appearance
			[4] = TorsoTable
			[5] = TorsoState
			[6] = PickGiven
		--]]
		local Outfit

		if AccessoryColourTable then
			Outfit = AccessoryColourTable.Outfit
		else
			Outfit = nil
		end

		for index_19, collection_13 in collection_12 do
			collection_13.BackgroundTransparency = Appearance.blocked(TorsoTable, Outfit, index_19) and 0.75 or 0
			collection_13.AutoButtonColor = false
		end

		if Appearance.blocked(TorsoTable, Outfit, TorsoTable.Torso) then
			TorsoTable.Torso = Appearance.COVER

			for index_20, entry_9 in TorsoState.Torso do
				entry_9.Enabled = index_20 == TorsoTable.Torso
			end

			PickGiven.Preview(TorsoTable, AccessoryColourTable)
		end
	end

	local amount_6 = 194

	for index_21, Label in Appearance.PARTS do
		text_2(Appearance_2, t(Label.Label), 14, ForgeStyle.LABEL, ForgeStyle.DIM, 210, amount_6)
		TorsoState[Label.Part] = {}

		for index_22, Colour in Appearance.PALETTE do
			local button_5 = Instance.new("TextButton")
			button_5.Name = Label.Part .. "_" .. Colour.Name
			button_5.AutoButtonColor = false
			button_5.Text = ""
			button_5.BackgroundColor3 = Colour.Colour
			button_5.BorderSizePixel = 0
			button_5.Position = UDim2.fromOffset(210 + (index_22 - 1) * 22, amount_6 + 21)
			button_5.Size = UDim2.fromOffset(19, 19)
			local uiStyle_4 = Instance.new("UIStroke")
			uiStyle_4.Color = ForgeStyle.TEXT
			uiStyle_4.Thickness = 2
			uiStyle_4.ApplyStrokeMode = Enum.ApplyStrokeMode.Border
			uiStyle_4.Parent = button_5
			TorsoState[Label.Part][Colour.Name] = uiStyle_4

			if Label.Part == "Torso" then
				collection_12[Colour.Name] = button_5
			end

			button_5.Activated:Connect(function() --[[ Line: 1205 ]]
				--[[
				Upvalues:
					[1] = Label
					[2] = Appearance
					[3] = TorsoTable
					[4] = AccessoryColourTable
					[5] = Colour
					[6] = TorsoState
					[7] = PickGiven
					[8] = applyCover
				--]]
				if Label.Part == "Torso" then
					local blocked = Appearance.blocked

					if AccessoryColourTable then
						local v_31 = AccessoryColourTable.Outfit
					else
						local v_31 = nil
					end

					if blocked(TorsoTable, v_31, Colour.Name) then
						return
					end
				end

				TorsoTable[Label.Part] = Colour.Name
				local v_31 = Label.Part

				for index_23, entry_10 in TorsoState[v_31] do
					entry_10.Enabled = index_23 == TorsoTable[v_31]
				end

				PickGiven.Preview(TorsoTable, AccessoryColourTable)
				applyCover()
			end)
			button_5.Parent = Appearance_2
		end

		local part = Label.Part

		for index_24, entry_11 in TorsoState[part] do
			entry_11.Enabled = index_24 == TorsoTable[part]
		end

		amount_6 = amount_6 + 50
	end

	applyCover()
	local Style = AppearanceTable.Style
	local Level = PickGiven.Level or 1
	local flag_37 = ownedTable.owned()
	local config = {
		["need"] = nil,
		["have"] = nil,
		["Spin x{count}?"] = nil,
		["RollTen"] = nil,
		["rollTen"] = nil,
		["BEST OF {count} ROLLS"] = nil,
		["showList"] = nil,
		["Use all {count} spins?"] = nil,
		["worth"] = nil,
		["Every name rolled is listed once, best first."] = nil,
		["Hair"] = {},
		["HairColour"] = {},
		["Outfit"] = {},
		["Accessory"] = {},
		["AccessoryColour"] = {},
		["Face"] = {},
		["Sword"] = {},
		["TachiSkin"] = {},
		["Blood"] = {},
		["Effect"] = {}
	}
	local entry_12 = "Right"

	local function dualInUse() --[[ Line: 1246 ]]
		--[[
		Upvalues:
			[1] = ReplicatedStorage
			[2] = DrawStyles
			[3] = localPlayer
		--]]
		return ReplicatedStorage:GetAttribute("EveryoneDual") == true and true or DrawStyles.clean(localPlayer:GetAttribute("DrawStyle"), localPlayer) == "Dual"
	end

	local function swordSlot() --[[ Line: 1252 ]]
		--[[
		Upvalues:
			[1] = entry_12
			[2] = ReplicatedStorage
			[3] = DrawStyles
			[4] = localPlayer
		--]]
		return entry_12 == "Left" and (ReplicatedStorage:GetAttribute("EveryoneDual") == true or DrawStyles.clean(localPlayer:GetAttribute("DrawStyle"), localPlayer) == "Dual") and "Sword2" or "Sword"
	end

	local function wearable(param_25) --[[ Line: 1257 ]]
		--[[
		Upvalues:
			[1] = Outfits
			[2] = Level
			[3] = flag_37
		--]]
		return Outfits.unlocked(param_25, Level, flag_37)
	end

	local collection_14 = {}
	local collection_15 = {}

	local function markStyle() --[[ Line: 1262 ]]
		--[[
		Upvalues:
			[1] = applyCover
			[2] = config
			[3] = AccessoryColourTable
			[4] = entry_12
			[5] = ReplicatedStorage
			[6] = DrawStyles
			[7] = localPlayer
			[8] = Outfits
		--]]
		applyCover()

		for index_25, config_2 in config do
			for index_26, config_3 in config_2 do
				local Key

				if index_25 == "Accessory" then
					local Mask = AccessoryColourTable.Mask or "None"
					local Eyes = AccessoryColourTable.Eyes or "None"
					local Back = AccessoryColourTable.Back or "None"
					local Hat = AccessoryColourTable.Hat or "None"

					if index_26 == "None" then
						if AccessoryColourTable.Accessory == "None" and Mask == "None" then
							Key = Eyes == "None"
						else
							Key = false
						end
					else
						Key = (index_26 == AccessoryColourTable.Accessory or (index_26 == Mask or (index_26 == Eyes or index_26 == Back))) and true or index_26 == Hat
					end

					config_3.Enabled = Key
				elseif index_25 == "Sword" and (entry_12 == "Left" and ((ReplicatedStorage:GetAttribute("EveryoneDual") == true and true or DrawStyles.clean(localPlayer:GetAttribute("DrawStyle"), localPlayer) == "Dual") and "Sword2" or "Sword") or "Sword") == "Sword2" then
					config_3.Enabled = index_26 == Outfits.secondSword(AccessoryColourTable)
				elseif index_25 == "TachiSkin" then
					Key = Outfits.skinFor(AccessoryColourTable, "Tachi")
					config_3.Enabled = index_26 == (not Key and "TachiForged" or Key.Key)
				else
					config_3.Enabled = index_26 == AccessoryColourTable[index_25]
				end
			end
		end
	end

	local function choose(flag_38: string, param_26: string) --[[ Line: 1285 ]]
		--[[
		Upvalues:
			[1] = AccessoryColourTable
			[2] = markStyle
			[3] = PickGiven
			[4] = TorsoTable
			[5] = collection_15
		--]]
		AccessoryColourTable[flag_38] = param_26
		markStyle()
		PickGiven.Preview(TorsoTable, AccessoryColourTable)

		if flag_38 == "HairColour" or flag_38 == "AccessoryColour" then
			for index_27, collection_16 in collection_15 do
				collection_16()
			end
		end
	end

	local function chooseAccessory(Slot) --[[ Line: 1303 ]]
		--[[
		Upvalues:
			[1] = AccessoryColourTable
			[2] = Outfits
			[3] = markStyle
			[4] = PickGiven
			[5] = TorsoTable
		--]]
		local flag_39 = Slot.Slot == "Face" and "Mask" or (Slot.Slot == "Eyes" and "Eyes" or (Slot.Slot == "Back" and "Back" or (Slot.Slot == "Hat" and "Hat" or "Accessory")))

		if Slot.Key == "None" or (AccessoryColourTable[flag_39] or "None") ~= Slot.Key then
			local Accessory = Outfits.wear(AccessoryColourTable, Slot)
			local AccessoryColour = AccessoryColourTable
			local AccessoryColour_2 = AccessoryColourTable
			local AccessoryColour_3 = AccessoryColourTable
			local AccessoryColour_4 = AccessoryColourTable
			local AccessoryColour_5 = AccessoryColourTable
			AccessoryColour.Accessory = Accessory.Accessory
			AccessoryColour_2.Mask = Accessory.Mask
			AccessoryColour_3.Eyes = Accessory.Eyes
			AccessoryColour_4.Back = Accessory.Back
			AccessoryColour_5.Hat = Accessory.Hat
		else
			AccessoryColourTable[flag_39] = "None"
		end

		markStyle()
		PickGiven.Preview(TorsoTable, AccessoryColourTable)
	end

	local function shown(Weapon) --[[ Line: 1326 ]]
		--[[
		Upvalues:
			[1] = Weapons
			[2] = localPlayer
			[3] = Christmas
			[4] = Shamisen
			[5] = Outfits
			[6] = Level
			[7] = flag_37
		--]]
		local flag_40 = (Weapon.Weapon == nil or Weapons.releasedFor(Weapon.Weapon, localPlayer)) and (not Christmas.hides(Weapon, localPlayer) and (Weapon.Pass ~= Shamisen.PASS or Shamisen.shownTo(localPlayer)))

		if flag_40 then
			flag_40 = Weapon.Only ~= "Secret" and true or Outfits.unlocked(Weapon, Level, flag_37)
		end

		return flag_40
	end

	local function lockWord(Limited) --[[ Line: 1332 ]]
		--[[
		Upvalues:
			[1] = t
			[2] = Outfits
			[3] = Level
			[4] = Economy
		--]]
		if Limited.Event then
			return t("EVENT")
		elseif Limited.Limited then
			return t("LIMITED")
		elseif Limited.Only == "Robux" then
			return t("ROBUX")
		elseif Limited.Only == "Quest" then
			return t("QUEST")
		elseif Limited.Only == "Path" then
			return t("PATH")
		elseif Limited.Only == "Drop" then
			if Outfits.DROPS_ON then
				return t("DROP")
			else
				return t("SOON")
			end
		elseif Limited.Only == "Boss" then
			return t("DROP")
		elseif Limited.Only == "Climb" then
			return ""
		elseif Limited.Only == "Code" then
			return t("CODE")
		elseif Limited.Only == "Advent" then
			return t("ADVENT")
		elseif Limited.Only == "Pass" then
			return t("ROBUX")
		elseif Outfits.forSaleAt(Limited, Level) then
			return Economy.format(Limited.Ryo)
		else
			return t("LV {level}", {
				["Size"] = nil,
				["level"] = Limited.Level or 0
			})
		end
	end

	local function callback_8() --[[ Line: 1361 ]] end

	local function groupHeading(param_27: userdata, param_28: string) --[[ Line: 1364 ]]
		--[[
		Upvalues:
			[1] = capturedVar_u_1
			[2] = ForgeStyle
			[3] = stateTableState
			[4] = Language
			[5] = t
		--]]
		local label_5 = Instance.new("TextLabel")
		label_5.Name = "Group" .. param_28
		label_5.BackgroundTransparency = 1
		label_5.Size = UDim2.fromOffset(capturedVar_u_1, 22)
		label_5.FontFace = ForgeStyle.LABEL
		label_5.TextSize = 15
		label_5.TextXAlignment = Enum.TextXAlignment.Left
		label_5.TextYAlignment = Enum.TextYAlignment.Top
		label_5.TextColor3 = ForgeStyle.TEXT
		local flag_41 = stateTableState[param_28]

		if flag_41 then
			param_28 = t(flag_41)
		end

		label_5.Text = Language.spaced(param_28)
		local Rule = Instance.new("Frame")
		Rule.Name = "Rule"
		Rule.BorderSizePixel = 0
		Rule.BackgroundColor3 = ForgeStyle.BUTTON
		Rule.Position = UDim2.new(0, 0, 1, -2)
		Rule.Size = UDim2.fromOffset(capturedVar_u_1, 2)
		Rule.Parent = label_5
		label_5.Parent = param_27
		return label_5
	end

	local function groupFor(param_29: userdata, collection_17, flag_42: string) --[[ Line: 1387 ]]
		--[[
		Upvalues:
			[1] = collection
			[2] = groupHeading
		--]]
		for index_28, collection_18 in collection_17 do
			if collection_18.Key ~= flag_42 then
				continue
			end

			return collection_18
		end

		local index_29 = #collection + #collection_17 + 1

		for index_30, collection_19 in collection do
			if collection_19 ~= flag_42 then
				continue
			end

			index_29 = index_30
		end

		local configTable = {
			nil,
			["reverse"] = nil,
			["math"] = nil,
			["floor"] = nil,
			["Key"] = flag_42,
			["Rank"] = index_29,
			["Heading"] = groupHeading(param_29, flag_42),
			["Tiles"] = {}
		}
		table.insert(collection_17, configTable)
		table.sort(collection_17, function(Rank, Rank_2) --[[ Line: 1401 ]]
			return Rank.Rank < Rank_2.Rank
		end)
		return configTable
	end

	local function layGroups(param_30: userdata, collection_20) --[[ Line: 1410 ]]
		--[[
		Upvalues:
			[1] = vector2
		--]]
		local flag_43 = false

		for index_31, collection_21 in collection_20 do
			local collection_22 = {}

			for index_32, Visible in collection_21.Tiles do
				if not Visible.Visible then
					continue
				end

				table.insert(collection_22, Visible)
			end

			collection_21.Heading.Visible = #collection_22 > 0

			if #collection_22 <= 0 then
				continue
			end

			if flag_43 then
				local value_12 = value_12 + 10
			end

			flag_43 = true
			collection_21.Heading.Position = UDim2.fromOffset(2, value_12)
			local value_13 = value_12 + 26

			for index_33, collection_23 in collection_22 do
				local v_32 = (index_33 - 1) % 5 * (vector2.X + 7) + 2
				local value_14 = (index_33 - 1) / 5
				collection_23.Position = UDim2.fromOffset(v_32, value_13 + math.floor(value_14) * (vector2.Y + 7))
			end

			local value_14 = #collection_22 / 5
			local value_12 = value_13 + math.ceil(value_14) * (vector2.Y + 7)
		end

		param_30.CanvasSize = UDim2.fromOffset(0, 2 + 4)
	end

	local function itemGrid(flag_44: string, collection_24, param_31: number, flag_45: boolean?) --[[ Line: 1438 ]]
		--[[
		Upvalues:
			[1] = vector2
			[2] = ForgeStyle
			[3] = Style
			[4] = MenuScroll
			[5] = shown
			[6] = ItemIcon
			[7] = AccessoryColourTable
			[8] = groupFor
			[9] = Weapons
			[10] = config
			[11] = t
			[12] = Outfits
			[13] = Level
			[14] = flag_37
			[15] = lockWord
			[16] = collection_14
			[17] = collection_15
			[18] = NewDots
			[19] = capturedVar_u_12
			[20] = callback_2
			[21] = chooseAccessory
			[22] = markStyle
			[23] = PickGiven
			[24] = TorsoTable
			[25] = entry_12
			[26] = ReplicatedStorage
			[27] = DrawStyles
			[28] = localPlayer
			[29] = callback_8
			[30] = entry
			[31] = layGroups
		--]]
		local frame_2 = Instance.new("ScrollingFrame")
		frame_2.Name = flag_44 .. "Grid"
		frame_2.BackgroundTransparency = 1
		frame_2.BorderSizePixel = 0
		frame_2.Position = UDim2.fromOffset(210, param_31)
		frame_2.Size = UDim2.fromOffset(5 * (vector2.X + 7) + 8, 250)
		frame_2.ScrollBarThickness = 6
		frame_2.ScrollBarImageColor3 = ForgeStyle.DIM
		frame_2.Parent = Style
		MenuScroll.watch(frame_2)
		local v_33 = {}

		for index_34, collection_25 in collection_24 do
			if not shown(collection_25) then
				continue
			end

			local value_15 = value_15 + 1
			local Button = ItemIcon.tile(collection_25, vector2, {
				["BackgroundTransparency"] = nil,
				["UDim2"] = nil,
				["HairColour"] = AccessoryColourTable.HairColour,
				["AccessoryColour"] = AccessoryColourTable.AccessoryColour
			})
			local Button_2 = Button.Button
			Button_2.Name = flag_44 .. "_" .. collection_25.Key

			if flag_45 then
				local Tiles = groupFor(frame_2, v_33, collection_25.Weapon or Weapons.DEFAULT).Tiles
				table.insert(Tiles, Button_2)
			else
				local v_34 = (value_15 - 1) % 5 * (vector2.X + 7) + 2
				local value_16 = (value_15 - 1) / 5
				Button_2.Position = UDim2.fromOffset(v_34, math.floor(value_16) * (vector2.Y + 7) + 2)
			end

			local param_32 = collection_25.Weapon and "TachiSkin" or flag_44
			config[param_32][collection_25.Key] = Button.Chosen
			local Icon = Button.Icon
			local Name_2 = Button.Name
			local Word = Button.Word
			Name_2.Text = t(collection_25.Name)

			local function redraw() --[[ Line: 1471 ]]
				--[[
				Upvalues:
					[1] = collection_25
					[2] = Outfits
					[3] = Level
					[4] = flag_37
					[5] = Icon
					[6] = Name_2
					[7] = ForgeStyle
					[8] = Word
					[9] = lockWord
					[10] = t
				--]]
				local v_35 = collection_25
				local flag_46 = Outfits.unlocked(v_35, Level, flag_37)
				Icon.setLocked(not flag_46)
				v_35 = Name_2

				if flag_46 then
					local v_38 = ForgeStyle.TEXT
				else
					local v_38 = ForgeStyle.DIM
				end

				v_35.TextColor3 = v_38
				local v_38 = Word

				if flag_46 then
					if collection_25.Event then
						flag_46 = t("EVENT")
					else
						flag_46 = collection_25.Only ~= "Secret" and "" or t("SECRET")
					end
				else
					flag_46 = lockWord(collection_25)
				end

				v_38.Text = flag_46
			end

			redraw()
			table.insert(collection_14, redraw)

			if flag_44 == "Hair" or flag_44 == "Accessory" then
				local function v_39() --[[ Line: 1483 ]]
					--[[
					Upvalues:
						[1] = Icon
						[2] = AccessoryColourTable
					--]]
					Icon.setColours({
						["string"] = nil,
						["reverse"] = nil,
						["HairColour"] = AccessoryColourTable.HairColour,
						["AccessoryColour"] = AccessoryColourTable.AccessoryColour
					})
				end

				table.insert(collection_15, v_39)
			end

			local capturedVar_u_40 = Outfits.keyOf(collection_25)
			local capturedVar_u_41 = "Character." .. flag_44
			NewDots.item(NewDots.corner(Button_2), capturedVar_u_40, capturedVar_u_41)

			local function click() --[[ Line: 1490 ]]
				--[[
				Upvalues:
					[1] = NewDots
					[2] = capturedVar_u_40
					[3] = capturedVar_u_41
					[4] = capturedVar_u_12
					[5] = collection_25
					[6] = Outfits
					[7] = Level
					[8] = flag_37
					[9] = callback_2
					[10] = flag_44
					[11] = chooseAccessory
					[12] = param_32
					[13] = AccessoryColourTable
					[14] = markStyle
					[15] = PickGiven
					[16] = TorsoTable
					[17] = collection_15
					[18] = entry_12
					[19] = ReplicatedStorage
					[20] = DrawStyles
					[21] = localPlayer
					[22] = callback_8
				--]]
				NewDots.seen(capturedVar_u_40, capturedVar_u_41)
				capturedVar_u_12.Text = ""

				if Outfits.unlocked(collection_25, Level, flag_37) then
					callback_2()

					if flag_44 == "Accessory" then
						chooseAccessory(collection_25)
					elseif param_32 == flag_44 then
						if flag_44 == "Sword" then
							local param_33 = entry_12 == "Left" and ((ReplicatedStorage:GetAttribute("EveryoneDual") == true and true or DrawStyles.clean(localPlayer:GetAttribute("DrawStyle"), localPlayer) == "Dual") and "Sword2" or "Sword") or "Sword"
							AccessoryColourTable[param_33] = collection_25.Key
							markStyle()
							PickGiven.Preview(TorsoTable, AccessoryColourTable)

							if param_33 == "HairColour" or param_33 == "AccessoryColour" then
								for index_35, collection_26 in collection_15 do
									collection_26()
								end
							end
						else
							local param_33 = flag_44
							AccessoryColourTable[param_33] = collection_25.Key
							markStyle()
							PickGiven.Preview(TorsoTable, AccessoryColourTable)

							if param_33 == "HairColour" or param_33 == "AccessoryColour" then
								for index_36, collection_27 in collection_15 do
									collection_27()
								end
							end
						end
					else
						local param_33 = param_32
						AccessoryColourTable[param_33] = collection_25.Key
						markStyle()
						PickGiven.Preview(TorsoTable, AccessoryColourTable)

						if param_33 == "HairColour" or param_33 == "AccessoryColour" then
							for index_37, collection_28 in collection_15 do
								collection_28()
							end
						end
					end

					if flag_44 == "Sword" and param_32 == flag_44 then
						local param_33 = entry_12 == "Left" and ((ReplicatedStorage:GetAttribute("EveryoneDual") == true and true or DrawStyles.clean(localPlayer:GetAttribute("DrawStyle"), localPlayer) == "Dual") and "Sword2" or "Sword") or "Sword"
					else
						local param_33 = param_32
					end

					local flag_47

					if flag_44 == "Accessory" then
						flag_47 = (AccessoryColourTable.Accessory == collection_25.Key or (AccessoryColourTable.Mask == collection_25.Key or AccessoryColourTable.Eyes == collection_25.Key)) and true or AccessoryColourTable.Back == collection_25.Key
					else
						flag_47 = AccessoryColourTable[param_33] == collection_25.Key
					end

					if Outfits.perkOf(collection_25) and flag_47 then
						callback_8(flag_44, collection_25.Key, collection_25, true)
						return
					end
				else
					callback_8(flag_44, collection_25.Key, collection_25)
				end
			end

			Button_2.Activated:Connect(function() --[[ Line: 1521 ]]
				--[[
				Upvalues:
					[1] = MenuScroll
					[2] = click
				--]]
				if not MenuScroll.dragged() then
					click()
				end
			end)
			entry[Button_2.Name] = click
			Button_2.Parent = frame_2
		end

		if flag_45 then
			layGroups(frame_2, v_33)
			return frame_2
		end

		local value_17 = 0 / 5
		frame_2.CanvasSize = UDim2.fromOffset(0, math.ceil(value_17) * (vector2.Y + 7) + 4)
		return frame_2
	end

	local function colourRow(param_34: string, collection_29, value_18: number) --[[ Line: 1536 ]]
		--[[
		Upvalues:
			[1] = Style
			[2] = Outfits
			[3] = Level
			[4] = flag_37
			[5] = collection_14
			[6] = ForgeStyle
			[7] = config
			[8] = NewDots
			[9] = callback_8
			[10] = callback_2
			[11] = AccessoryColourTable
			[12] = markStyle
			[13] = PickGiven
			[14] = TorsoTable
			[15] = collection_15
		--]]
		local frame_3 = Instance.new("Frame")
		frame_3.Name = param_34 .. "Row"
		frame_3.BackgroundTransparency = 1
		frame_3.Size = UDim2.fromScale(1, 1)
		frame_3.Parent = Style
		local value_19

		if #collection_29 > 21 then
			local v_42 = #collection_29 / 2
			value_19 = math.ceil(v_42)
		else
			value_19 = #collection_29
		end

		for index_38, collection_30 in collection_29 do
			local value_20 = (index_38 - 1) // value_19
			local value_21 = (index_38 - 1) % value_19
			local button_6 = Instance.new("TextButton")
			button_6.Name = param_34 .. "_" .. collection_30.Name
			button_6.AutoButtonColor = false
			button_6.Text = ""
			button_6.BackgroundColor3 = collection_30.Colour
			button_6.BorderSizePixel = 0
			button_6.Position = UDim2.fromOffset(value_21 * 22 + 210, value_18 + value_20 * 22)
			button_6.Size = UDim2.fromOffset(19, 19)
			local flag_48 = collection_30.Kind ~= nil

			if flag_48 then
				local function redraw_2() --[[ Line: 1556 ]]
					--[[
					Upvalues:
						[1] = button_6
						[2] = Outfits
						[3] = collection_30
						[4] = Level
						[5] = flag_37
					--]]
					button_6.BackgroundTransparency = Outfits.unlocked(collection_30, Level, flag_37) and 0 or 0.6
				end

				button_6.BackgroundTransparency = Outfits.unlocked(collection_30, Level, flag_37) and 0 or 0.6
				table.insert(collection_14, redraw_2)
			end

			local uiStyle_5 = Instance.new("UIStroke")
			uiStyle_5.Color = ForgeStyle.TEXT
			uiStyle_5.Thickness = 2
			uiStyle_5.ApplyStrokeMode = Enum.ApplyStrokeMode.Border
			uiStyle_5.Parent = button_6
			config[param_34][collection_30.Name] = uiStyle_5
			local flag_49

			if flag_48 then
				flag_49 = Outfits.keyOf(collection_30)
			else
				flag_49 = nil
			end

			if flag_49 then
				NewDots.item(NewDots.corner(button_6), flag_49, "Character.Hair")
			end

			button_6.Activated:Connect(function() --[[ Line: 1573 ]]
				--[[
				Upvalues:
					[1] = flag_49
					[2] = NewDots
					[3] = flag_48
					[4] = Outfits
					[5] = collection_30
					[6] = Level
					[7] = flag_37
					[8] = callback_8
					[9] = param_34
					[10] = callback_2
					[11] = AccessoryColourTable
					[12] = markStyle
					[13] = PickGiven
					[14] = TorsoTable
					[15] = collection_15
				--]]
				if flag_49 then
					NewDots.seen(flag_49, "Character.Hair")
				end

				if flag_48 and not Outfits.unlocked(collection_30, Level, flag_37) then
					callback_8(param_34, collection_30.Name, collection_30)
				else
					callback_2()
					local param_35 = param_34
					AccessoryColourTable[param_35] = collection_30.Name
					markStyle()
					PickGiven.Preview(TorsoTable, AccessoryColourTable)

					if param_35 == "HairColour" or param_35 == "AccessoryColour" then
						for index_39, collection_31 in collection_15 do
							collection_31()
						end
					end
				end
			end)
			button_6.Parent = frame_3
		end

		return frame_3
	end

	if Style then
		local collection_32 = {}
		local collection_33 = {}

		local function callback_9() --[[ Line: 1602 ]] end

		local function markDraw() --[[ Line: 1603 ]]
			--[[
			Upvalues:
				[1] = DrawStyles
				[2] = localPlayer
				[3] = collection_32
			--]]
			local v_43 = DrawStyles.clean(localPlayer:GetAttribute("DrawStyle"), localPlayer)

			for index_40, collection_34 in collection_32 do
				collection_34.Enabled = index_40 == v_43
			end
		end

		local function pickDraw(Key_2) --[[ Line: 1609 ]]
			--[[
			Upvalues:
				[1] = capturedVar_u_12
				[2] = ReplicatedStorage
				[3] = t
			--]]
			capturedVar_u_12.Text = ""
			task.spawn(function() --[[ Line: 1611 ]]
				--[[
				Upvalues:
					[1] = ReplicatedStorage
					[2] = Key_2
					[3] = capturedVar_u_12
					[4] = t
				--]]
				local DrawStyle = ReplicatedStorage:WaitForChild("Remotes"):WaitForChild("DrawStyle")
				local v_44, v_45 = pcall(DrawStyle.InvokeServer, DrawStyle, "Set", Key_2.Key)

				if v_44 and type(v_45) == "table" then
					v_44 = v_45.Error

					if type(v_44) == "string" then
						capturedVar_u_12.Text = v_45.Error
					end
				else
					capturedVar_u_12.Text = t("No answer from the server. Try again.")
				end
			end)
		end

		local function drawItem(Swords) --[[ Line: 1622 ]]
			return {
				"DrawStyle",
				["reverse"] = nil,
				["math"] = nil,
				["floor"] = nil,
				["tostring"] = nil,
				["gsub"] = nil,
				["Key"] = Swords.Key,
				["Name"] = Swords.Name,
				["Swords"] = Swords.Swords,
				["Ryo"] = Swords.Ryo,
				["Weapon"] = Swords.Weapon
			}
		end

		local function drawGrid(param_36: userdata, param_37: number) --[[ Line: 1625 ]]
			--[[
			Upvalues:
				[1] = vector2
				[2] = ForgeStyle
				[3] = MenuScroll
				[4] = DrawStyles
				[5] = ItemIcon
				[6] = groupFor
				[7] = Weapons
				[8] = collection_32
				[9] = t
				[10] = localPlayer
				[11] = Economy
				[12] = collection_33
				[13] = NewDots
				[14] = capturedVar_u_12
				[15] = callback_2
				[16] = ReplicatedStorage
				[17] = callback_9
				[18] = layGroups
			--]]
			local DrawGrid = Instance.new("ScrollingFrame")
			DrawGrid.Name = "DrawGrid"
			DrawGrid.BackgroundTransparency = 1
			DrawGrid.BorderSizePixel = 0
			DrawGrid.Position = UDim2.fromOffset(210, param_37)
			DrawGrid.Size = UDim2.fromOffset(5 * (vector2.X + 7) + 8, 280)
			DrawGrid.ScrollBarThickness = 6
			DrawGrid.ScrollBarImageColor3 = ForgeStyle.DIM
			DrawGrid.Parent = param_36
			MenuScroll.watch(DrawGrid)
			local capturedVar_u_46 = {}

			for index_41, Swords_2 in DrawStyles.STYLES do
				local Button_3 = ItemIcon.tile({
					["BackgroundTransparency"] = "DrawStyle",
					["fromOffset"] = nil,
					["tostring"] = nil,
					["Position"] = nil,
					["Size"] = nil,
					["FontFace"] = nil,
					["Key"] = Swords_2.Key,
					["Name"] = Swords_2.Name,
					["Swords"] = Swords_2.Swords,
					["Ryo"] = Swords_2.Ryo,
					["Weapon"] = Swords_2.Weapon
				}, vector2)
				local Button_4 = Button_3.Button
				Button_4.Name = "Draw_" .. Swords_2.Key
				local Tiles_2 = groupFor(DrawGrid, capturedVar_u_46, Swords_2.Weapon or Weapons.DEFAULT).Tiles
				table.insert(Tiles_2, Button_4)
				collection_32[Swords_2.Key] = Button_3.Chosen
				Button_3.Name.Text = t(Swords_2.Name)

				local function redraw_3() --[[ Line: 1645 ]]
					--[[
					Upvalues:
						[1] = DrawStyles
						[2] = Swords_2
						[3] = localPlayer
						[4] = Button_4
						[5] = Button_3
						[6] = ForgeStyle
						[7] = Economy
						[8] = t
					--]]
					local text_7 = DrawStyles.usable(Swords_2.Key, localPlayer)
					Button_4.Visible = DrawStyles.shown(Swords_2, localPlayer)
					Button_3.Icon.setLocked(not text_7)
					local Name_3 = Button_3.Name

					if text_7 then
						local v_49 = ForgeStyle.TEXT
					else
						local v_49 = ForgeStyle.DIM
					end

					Name_3.TextColor3 = v_49
					local v_49 = Button_3.Word

					if text_7 or Swords_2.Found then
						text_7 = ""
					elseif Swords_2.Ryo then
						text_7 = Economy.format(Swords_2.Ryo)
					else
						text_7 = t("ROBUX")
					end

					v_49.Text = text_7
				end

				redraw_3()
				table.insert(collection_33, redraw_3)
				local capturedVar_u_50 = DrawStyles.ownedKey(Swords_2.Key)
				NewDots.item(NewDots.corner(Button_4), capturedVar_u_50, "Character.Loadout")
				Button_4.Activated:Connect(function() --[[ Line: 1658 ]]
					--[[
					Upvalues:
						[1] = MenuScroll
						[2] = NewDots
						[3] = capturedVar_u_50
						[4] = capturedVar_u_12
						[5] = callback_2
						[6] = DrawStyles
						[7] = Swords_2
						[8] = localPlayer
						[9] = ReplicatedStorage
						[10] = t
						[11] = callback_9
					--]]
					if MenuScroll.dragged() then
						return
					else
						NewDots.seen(capturedVar_u_50, "Character.Loadout")
						capturedVar_u_12.Text = ""
						callback_2()

						if DrawStyles.usable(Swords_2.Key, localPlayer) then
							local Key_3 = Swords_2
							capturedVar_u_12.Text = ""
							task.spawn(function() --[[ Line: 1611 ]]
								--[[
								Upvalues:
									[1] = ReplicatedStorage
									[2] = Key_3
									[3] = capturedVar_u_12
									[4] = t
								--]]
								local DrawStyle_2 = ReplicatedStorage:WaitForChild("Remotes"):WaitForChild("DrawStyle")
								local v_51, v_52 = pcall(DrawStyle_2.InvokeServer, DrawStyle_2, "Set", Key_3.Key)

								if v_51 and type(v_52) == "table" then
									v_51 = v_52.Error

									if type(v_51) == "string" then
										capturedVar_u_12.Text = v_52.Error
									end
								else
									capturedVar_u_12.Text = t("No answer from the server. Try again.")
								end
							end)
							callback_9(Swords_2, true)
						else
							callback_9(Swords_2, false)
						end
					end
				end)
				Button_4.Parent = DrawGrid
			end

			layGroups(DrawGrid, capturedVar_u_46)

			local function v_53() --[[ Line: 1677 ]]
				--[[
				Upvalues:
					[1] = layGroups
					[2] = DrawGrid
					[3] = capturedVar_u_46
				--]]
				layGroups(DrawGrid, capturedVar_u_46)
			end

			table.insert(collection_33, v_53)
			return DrawGrid
		end

		local value_22 = #Outfits.HAIR_COLOURS > 21 and 22 or 0
		local collection_35 = {
			{
				["Pick"] = "Hair",
				["tonumber"] = nil,
				["mark"] = nil,
				["ApplyStrokeMode"] = nil,
				["Outfit"] = nil,
				["blocked"] = nil,
				["Word"] = Language.spaced(t("HAIR")),
				["Grid"] = itemGrid("Hair", Outfits.HAIR, 224),
				["Label"] = t("HAIR COLOUR"),
				["Row"] = colourRow("HairColour", Outfits.HAIR_COLOURS, 503 - value_22),
				["Lift"] = value_22
			},
			{
				["Pick"] = "Outfit",
				["tonumber"] = nil,
				["mark"] = nil,
				["Word"] = Language.spaced(t("OUTFIT")),
				["Grid"] = itemGrid("Outfit", Outfits.OUTFITS, 224)
			},
			{
				["Pick"] = "Accessory",
				["tonumber"] = nil,
				["mark"] = nil,
				["ApplyStrokeMode"] = nil,
				["Outfit"] = nil,
				["Word"] = Language.spaced(t("ACCESSORY")),
				["Grid"] = itemGrid("Accessory", Outfits.ACCESSORIES, 224),
				["Label"] = t("ACCESSORY COLOUR"),
				["Row"] = colourRow("AccessoryColour", Appearance.PALETTE, 503)
			},
			{
				["Pick"] = "Face",
				["tonumber"] = nil,
				["mark"] = nil,
				["Word"] = Language.spaced(t("FACE")),
				["Grid"] = itemGrid("Face", Outfits.FACES, 224)
			},
			{
				["Pick"] = "Sword",
				["tonumber"] = nil,
				["mark"] = nil,
				["Word"] = Language.spaced(t("SWORD")),
				["Grid"] = itemGrid("Sword", Outfits.SWORDS, 224, true)
			},
			{
				["Pick"] = "Blood",
				["tonumber"] = nil,
				["mark"] = nil,
				["Word"] = Language.spaced(t("BLOOD")),
				["Grid"] = itemGrid("Blood", Outfits.BLOODS, 224)
			},
			{
				["Pick"] = "Effect",
				["tonumber"] = nil,
				["mark"] = nil,
				["Word"] = Language.spaced(t("EFFECT")),
				["Grid"] = itemGrid("Effect", Outfits.EFFECTS, 224)
			}
		}
		local Loadout = AppearanceTable.Loadout

		if Loadout then
			local capturedVar_u_54 = Language.spaced(t("WEAPONS AND DRAW STYLES"))
			local TabDrawStyles = Instance.new("TextLabel")
			TabDrawStyles.Name = "TabDrawStyles"
			TabDrawStyles.BackgroundTransparency = 1
			TabDrawStyles.Position = UDim2.fromOffset(210, 194)
			TabDrawStyles.Size = UDim2.fromOffset(460, 24)
			TabDrawStyles.FontFace = ForgeStyle.LABEL
			TabDrawStyles.TextSize = 15
			TabDrawStyles.TextXAlignment = Enum.TextXAlignment.Left
			TabDrawStyles.TextColor3 = ForgeStyle.TEXT
			TabDrawStyles.Text = capturedVar_u_54
			local Rule_2 = Instance.new("Frame")
			Rule_2.Name = "Rule"
			Rule_2.BorderSizePixel = 0
			Rule_2.BackgroundColor3 = ForgeStyle.BUTTON
			Rule_2.Position = UDim2.new(0, 0, 1, -2)
			Rule_2.Size = UDim2.fromOffset(329, 2)
			Rule_2.Parent = TabDrawStyles
			TabDrawStyles.Parent = Loadout
			task.spawn(function() --[[ Line: 1726 ]]
				--[[
				Upvalues:
					[1] = textWidth
					[2] = capturedVar_u_54
					[3] = ForgeStyle
					[4] = TabDrawStyles
					[5] = Rule_2
				--]]
				for index_42 = 15, 10, -1 do
					local Rule_4 = textWidth(capturedVar_u_54, ForgeStyle.LABEL, index_42)

					if Rule_4 > 460 and index_42 ~= 10 then
						continue
					end

					local value_23 = math.min(Rule_4, 460)
					TabDrawStyles.TextSize = index_42
					TabDrawStyles.Size = UDim2.fromOffset(value_23, 24)
					Rule_4 = Rule_2
					local v_55 = (value_23 + 10) * 0.7
					Rule_4.Size = UDim2.fromOffset(math.floor(v_55), 2)
					return
				end
			end)
			NewDots.place(NewDots.afterWord(TabDrawStyles, 7), "Character.Loadout")
			drawGrid(Loadout, 224)
			local v_56 = text_2(Loadout, t("Select draw style or change weapon."), 14, ForgeStyle.BODY, ForgeStyle.DIM, 210, 512)
			v_56.Size = UDim2.fromOffset(470, 40)
			v_56.TextWrapped = true
			v_56.TextYAlignment = Enum.TextYAlignment.Top
		end

		local capturedVar_u_57 = text_2(Style, "", 14, ForgeStyle.LABEL, ForgeStyle.DIM, 210, 482)
		local BladeSwitch = Instance.new("Frame")
		BladeSwitch.Name = "BladeSwitch"
		BladeSwitch.BackgroundTransparency = 1
		BladeSwitch.Position = UDim2.fromOffset(210, 503)
		BladeSwitch.Size = UDim2.fromOffset(460, 24)
		BladeSwitch.Visible = false
		BladeSwitch.Parent = Style
		local collection_36 = {}
		local param_38 = "Hair"

		local function markBlades() --[[ Line: 1761 ]]
			--[[
			Upvalues:
				[1] = collection_36
				[2] = entry_12
				[3] = ForgeStyle
			--]]
			for index_43, collection_37 in collection_36 do
				local flag_50 = index_43 == entry_12
				collection_37.BackgroundColor3 = ForgeStyle.BUTTON
				collection_37.BackgroundTransparency = flag_50 and 0 or 1

				if flag_50 then
					local TEXT_2 = ForgeStyle.TEXT
				else
					local DIM = ForgeStyle.DIM
				end

				collection_37.TextColor3 = flag_50
			end
		end

		local function setBlade(param_39: string) --[[ Line: 1769 ]]
			--[[
			Upvalues:
				[1] = callback_2
				[2] = entry_12
				[3] = markBlades
				[4] = markStyle
			--]]
			callback_2()
			entry_12 = param_39
			markBlades()
			markStyle()
		end

		for index_44, entry_13 in { "Right", "Left" } do
			local v_58

			if entry_13 == "Right" then
				v_58 = t("RIGHT KATANA")
			else
				v_58 = t("LEFT KATANA")
			end

			local flag_51 = Language.spaced(v_58)
			local Activated_10 = ForgeStyle.button(BladeSwitch, "Blade_" .. entry_13, flag_51, "Outline", UDim2.fromOffset((index_44 - 1) * 234, 0), UDim2.fromOffset(226, 24))
			Activated_10.TextSize = 13
			collection_36[entry_13] = Activated_10
			Activated_10.Activated:Connect(function() --[[ Line: 1780 ]]
				--[[
				Upvalues:
					[1] = entry_13
					[2] = callback_2
					[3] = entry_12
					[4] = markBlades
					[5] = markStyle
				--]]
				callback_2()
				entry_12 = entry_13
				markBlades()
				markStyle()
			end)

			entry[Activated_10.Name] = function() --[[ Line: 1783 ]]
				--[[
				Upvalues:
					[1] = entry_13
					[2] = callback_2
					[3] = entry_12
					[4] = markBlades
					[5] = markStyle
				--]]
				callback_2()
				entry_12 = entry_13
				markBlades()
				markStyle()
			end

			if Language.current() == Lang.ENGLISH then
				continue
			end

			task.spawn(function() --[[ Line: 1788 ]]
				--[[
				Upvalues:
					[1] = textWidth
					[2] = flag_51
					[3] = ForgeStyle
					[4] = Activated_10
				--]]
				for index_45 = 13, 10, -1 do
					if textWidth(flag_51, ForgeStyle.LABEL, index_45) > 214 and index_45 ~= 10 then
						continue
					end

					Activated_10.TextSize = index_45
					return
				end
			end)
		end

		markBlades()

		local function showBlades() --[[ Line: 1799 ]]
			--[[
			Upvalues:
				[1] = param_38
				[2] = ReplicatedStorage
				[3] = DrawStyles
				[4] = localPlayer
				[5] = BladeSwitch
				[6] = capturedVar_u_57
				[7] = t
				[8] = markStyle
			--]]
			local flag_52

			if param_38 == "Sword" then
				flag_52 = ReplicatedStorage:GetAttribute("EveryoneDual") == true and true or DrawStyles.clean(localPlayer:GetAttribute("DrawStyle"), localPlayer) == "Dual"
			else
				flag_52 = false
			end

			BladeSwitch.Visible = flag_52

			if param_38 == "Sword" then
				local v_59 = capturedVar_u_57

				if flag_52 then
					flag_52 = t("KATANA: DUAL")
				else
					flag_52 = t("BODY COLOURS: BELOW")
				end

				v_59.Text = flag_52
			end

			markStyle()
		end

		local entry_14 = {}

		for index_46, collection_38 in collection_35 do
			if (collection_38.Lift or 0) <= 0 then
				continue
			end

			collection_38.Grid.Size = UDim2.fromOffset(collection_38.Grid.Size.X.Offset, 250 - collection_38.Lift)
		end

		local function showTab(param_40: string) --[[ Line: 1813 ]]
			--[[
			Upvalues:
				[1] = param_38
				[2] = collection_35
				[3] = MenuScroll
				[4] = capturedVar_u_57
				[5] = t
				[6] = entry_14
				[7] = ForgeStyle
				[8] = ReplicatedStorage
				[9] = DrawStyles
				[10] = localPlayer
				[11] = BladeSwitch
				[12] = markStyle
			--]]
			param_38 = param_40
			local flag_53, flag_54

			for index_47, collection_39 in collection_35 do
				flag_53 = collection_39.Key == param_40
				collection_39.Grid.Visible = flag_53

				if flag_53 then
					MenuScroll.top(collection_39.Grid)
				end

				if collection_39.Row then
					collection_39.Row.Visible = flag_53
				end

				if flag_53 then
					capturedVar_u_57.Text = collection_39.Label or t("BODY COLOURS: BELOW")
					capturedVar_u_57.Position = UDim2.fromOffset(210, 482 - (collection_39.Lift or 0))
				end

				flag_54 = entry_14[collection_39.Key]
				local v_60

				if flag_53 then
					v_60 = ForgeStyle.TEXT
				else
					v_60 = ForgeStyle.DIM
				end

				flag_54.TextColor3 = v_60
				flag_54:FindFirstChild("Rule").Visible = flag_53
			end

			if param_38 == "Sword" then
				flag_54 = ReplicatedStorage:GetAttribute("EveryoneDual") == true and true or DrawStyles.clean(localPlayer:GetAttribute("DrawStyle"), localPlayer) == "Dual"
			else
				flag_54 = false
			end

			BladeSwitch.Visible = flag_54

			if param_38 == "Sword" then
				flag_53 = capturedVar_u_57

				if flag_54 then
					flag_54 = t("KATANA: DUAL")
				else
					flag_54 = t("BODY COLOURS: BELOW")
				end

				flag_53.Text = flag_54
			end

			markStyle()
		end

		local amount_7 = 210

		for index_48, collection_40 in collection_35 do
			local button_7 = Instance.new("TextButton")
			button_7.Name = "Tab" .. collection_40.Key
			button_7.AutoButtonColor = false
			button_7.BackgroundTransparency = 1
			button_7.Position = UDim2.fromOffset(amount_7, 194)
			button_7.Size = UDim2.fromOffset(stateTableData[collection_40.Key], 24)
			button_7.FontFace = ForgeStyle.LABEL
			button_7.TextSize = 14
			button_7.TextXAlignment = Enum.TextXAlignment.Left
			button_7.Text = collection_40.Word
			local Rule_3 = Instance.new("Frame")
			Rule_3.Name = "Rule"
			Rule_3.BorderSizePixel = 0
			Rule_3.BackgroundColor3 = ForgeStyle.BUTTON
			Rule_3.Position = UDim2.new(0, 0, 1, -2)
			local v_61 = (stateTableData[collection_40.Key] + 10) * 0.7
			Rule_3.Size = UDim2.fromOffset(math.floor(v_61), 2)
			Rule_3.Parent = button_7
			button_7.Activated:Connect(function() --[[ Line: 1854 ]]
				--[[
				Upvalues:
					[1] = callback_2
					[2] = showTab
					[3] = collection_40
				--]]
				callback_2()
				showTab(collection_40.Key)
			end)
			button_7.Parent = Style
			entry_14[collection_40.Key] = button_7
			NewDots.place(NewDots.afterWord(button_7, 7), "Character." .. collection_40.Key)
			amount_7 = amount_7 + (button_7.Size.X.Offset + 4)
		end

		flag_2 = function(param_41: string) --[[ Line: 1863 ]]
			--[[
			Upvalues:
				[1] = callback_2
				[2] = showTab
			--]]
			callback_2()
			showTab(param_41)
		end

		if Language.current() ~= Lang.ENGLISH then
			task.spawn(function() --[[ Line: 1877 ]]
				--[[
				Upvalues:
					[1] = collection_35
					[2] = textWidth
					[3] = ForgeStyle
					[4] = entry_14
				--]]
				local value_24 = #collection_35 - 1

				for index_49 = 14, 10, -1 do
					local entry_15 = {}
					local amount_8 = 0

					for index_50, collection_41 in collection_35 do
						entry_15[index_50] = textWidth(collection_41.Word, ForgeStyle.LABEL, index_49)
						amount_8 = amount_8 + entry_15[index_50]
					end

					local value_25 = (460 - amount_8) / value_24
					amount_8 = math.floor(value_25)

					if amount_8 < 14 and index_49 ~= 10 then
						continue
					end

					value_25 = math.min(amount_8, 18)
					amount_8 = 210

					for index_51, collection_42 in collection_35 do
						local gui_11 = entry_14[collection_42.Key]

						if gui_11.Parent == nil then
							return
						end

						local Rule_5 = gui_11:FindFirstChild("Rule")
						gui_11.Position = UDim2.fromOffset(amount_8, 194)
						gui_11.Size = UDim2.fromOffset(entry_15[index_51] + 10, 24)
						gui_11.TextSize = index_49
						Rule_5.Size = UDim2.fromOffset(entry_15[index_51], 2)
						amount_8 = amount_8 + (entry_15[index_51] + value_25)
					end

					return
				end
			end)
		end

		showTab("Hair")
		markStyle()
		local v_62 = DrawStyles.clean(localPlayer:GetAttribute("DrawStyle"), localPlayer)

		for index_52, collection_43 in collection_32 do
			collection_43.Enabled = index_52 == v_62
		end

		local Activated_11 = ForgeStyle.button(Style, "ToColours", Language.spaced(t("BODY COLOURS")), "Outline", UDim2.fromOffset(210, 532), UDim2.fromOffset(240, 26))
		Activated_11.TextSize = 13
		Activated_11.Activated:Connect(function() --[[ Line: 1914 ]]
			--[[
			Upvalues:
				[1] = open_2
			--]]
			open_2("Appearance")
		end)
		local Activated_12 = ForgeStyle.button(Appearance_2, "ToStyleLink", Language.spaced(t("HAIR AND OUTFIT")), "Outline", UDim2.fromOffset(210, 532), UDim2.fromOffset(240, 26))
		Activated_12.TextSize = 13
		Activated_12.Activated:Connect(function() --[[ Line: 1919 ]]
			--[[
			Upvalues:
				[1] = open_2
			--]]
			open_2("Style")
		end)
		local Offer = Instance.new("Frame")
		Offer.Name = "Offer"
		Offer.Active = true
		Offer.BackgroundColor3 = ForgeStyle.PANEL
		Offer.BorderSizePixel = 0
		Offer.Position = UDim2.fromOffset(198, 468)
		Offer.Size = UDim2.fromOffset(484, 118)
		Offer.ZIndex = 20
		Offer.Visible = false
		Offer.Parent = Style

		callback_3 = function(param_42: userdata) --[[ Line: 1935 ]]
			--[[
			Upvalues:
				[1] = Offer
			--]]
			Offer.Parent = param_42
		end

		local uiStyle_6 = Instance.new("UIStroke")
		uiStyle_6.Color = ForgeStyle.OUTLINE
		uiStyle_6.Thickness = 1
		uiStyle_6.Parent = Offer
		local Picture = Instance.new("Frame")
		Picture.Name = "Picture"
		Picture.BackgroundTransparency = 1
		Picture.Position = UDim2.fromOffset(8, 8)
		Picture.Size = UDim2.fromOffset(102, 102)
		Picture.ZIndex = 21
		Picture.Parent = Offer
		local gui_12 = text_2(Offer, "", 16, ForgeStyle.LABEL, ForgeStyle.TEXT, 118, 8)
		gui_12.Size = UDim2.fromOffset(356, 26)
		gui_12.ZIndex = 21
		local Line = text_2(Offer, "", 14, ForgeStyle.BODY, ForgeStyle.DIM, 118, 34)
		Line.Name = "Line"
		Line.Size = UDim2.fromOffset(356, 32)
		Line.TextWrapped = true
		Line.ZIndex = 21
		local Measure = text_2(Offer, "Ag", 14, ForgeStyle.BODY, ForgeStyle.DIM, 118, 34)
		Measure.Name = "Measure"
		Measure.Size = UDim2.fromOffset(356, 14)
		Measure.TextTransparency = 1
		local MeasureWrap = text_2(Offer, "", 14, ForgeStyle.BODY, ForgeStyle.DIM, 118, 34)
		MeasureWrap.Name = "MeasureWrap"
		MeasureWrap.Size = UDim2.fromOffset(356, 1000)
		MeasureWrap.TextWrapped = true
		MeasureWrap.TextTransparency = 1
		local Perk = text_2(Offer, "", 15, ForgeStyle.LABEL, ForgeStyle.WARNING, 118, 34)
		Perk.Name = "Perk"
		Perk.Size = UDim2.fromOffset(356, 22)
		Perk.ZIndex = 21
		Perk.Visible = false
		local button_8 = ForgeStyle.button(Offer, "BuyRyo", "", "Outline", UDim2.fromOffset(118, 68), UDim2.fromOffset(140, 38))
		button_8.BackgroundColor3 = Color3.fromRGB(8, 8, 9)
		button_8.BackgroundTransparency = 0
		local button_9 = ForgeStyle.button(Offer, "BuyRobux", "", "Fill", UDim2.fromOffset(264, 68), UDim2.fromOffset(120, 38))
		local button_10 = ForgeStyle.button(Offer, "CloseOffer", Language.spaced(t("CLOSE")), "Outline", UDim2.fromOffset(390, 68), UDim2.fromOffset(84, 38))

		for index_53, entry_16 in { button_8, button_9, button_10 } do
			entry_16.TextSize = 14
			entry_16.ZIndex = 22
		end

		local param_43 = nil

		local function fitOffer(param_44: string?, param_45: number?) --[[ Line: 1993 ]]
			--[[
			Upvalues:
				[1] = param_43
				[2] = Perk
				[3] = Offer
				[4] = Line
				[5] = button_8
				[6] = button_9
				[7] = button_10
			--]]
			param_43 = param_44
			local value_26 = param_44 and 22 or 0
			local param_46 = param_45 or 0
			Perk.Text = param_44 or ""
			Perk.Visible = param_44 ~= nil
			Offer.Position = UDim2.fromOffset(198, 468 - value_26 - param_46)
			Offer.Size = UDim2.fromOffset(484, value_26 + 118 + param_46)
			Line.Position = UDim2.fromOffset(118, value_26 + 34)
			Line.Size = UDim2.fromOffset(356, 32 + param_46)
			button_8.Position = UDim2.fromOffset(118, value_26 + 68 + param_46)
			button_9.Position = UDim2.fromOffset(button_9.Position.X.Offset, value_26 + 68 + param_46)
			button_10.Position = UDim2.fromOffset(390, value_26 + 68 + param_46)
			return value_26 + param_46
		end

		local collection_44 = {}

		local function fitLine() --[[ Line: 2017 ]]
			--[[
			Upvalues:
				[1] = MeasureWrap
				[2] = Measure
				[3] = fitOffer
				[4] = param_43
			--]]
			local value_27 = MeasureWrap.TextBounds.Y / math.max(Measure.TextBounds.Y, 1) + 0.5
			local v_63 = math.floor(value_27)
			value_27 = math.max(1, v_63)
			local value_28 = value_27 - 2
			fitOffer(param_43, math.clamp(value_28, 0, 8) * 14)
		end

		local function stopLine() --[[ Line: 2021 ]]
			--[[
			Upvalues:
				[1] = collection_44
			--]]
			for index_54, collection_45 in collection_44 do
				collection_45:Disconnect()
			end

			table.clear(collection_44)
		end

		local function showLine(text_8: string) --[[ Line: 2027 ]]
			--[[
			Upvalues:
				[1] = collection_44
				[2] = Line
				[3] = MeasureWrap
				[4] = Measure
				[5] = fitOffer
				[6] = param_43
				[7] = fitLine
			--]]
			for index_55, collection_46 in collection_44 do
				collection_46:Disconnect()
			end

			table.clear(collection_44)
			Line.Text = text_8
			MeasureWrap.Text = text_8
			local value_29 = MeasureWrap.TextBounds.Y / math.max(Measure.TextBounds.Y, 1) + 0.5
			local TextBounds = math.floor(value_29)
			value_29 = math.max(1, TextBounds)
			local value_30 = value_29 - 2
			fitOffer(param_43, math.clamp(value_30, 0, 8) * 14)

			for index_56, entry_17 in { MeasureWrap, Measure } do
				TextBounds = entry_17:GetPropertyChangedSignal("TextBounds")
				table.insert(collection_44, TextBounds:Connect(fitLine))
			end
		end

		local v_u_64 = nil
		local amount_9 = 0

		callback_2 = function() --[[ Line: 2038 ]]
			--[[
			Upvalues:
				[1] = collection_44
				[2] = v_u_64
				[3] = Offer
				[4] = PickGiven
				[5] = TorsoTable
				[6] = AccessoryColourTable
			--]]
			for index_57, collection_47 in collection_44 do
				collection_47:Disconnect()
			end

			table.clear(collection_44)

			if v_u_64 then
				v_u_64 = nil
				Offer.Visible = false
				PickGiven.Preview(TorsoTable, AccessoryColourTable)
			end
		end

		callback_8 = function(flag_55: string, param_47: string, AdventDay, flag_56: boolean?) --[[ Line: 2046 ]]
			--[[
			Upvalues:
				[1] = collection_44
				[2] = entry_12
				[3] = ReplicatedStorage
				[4] = DrawStyles
				[5] = localPlayer
				[6] = v_u_64
				[7] = Outfits
				[8] = AccessoryColourTable
				[9] = PickGiven
				[10] = TorsoTable
				[11] = Picture
				[12] = ItemIcon
				[13] = t
				[14] = gui_12
				[15] = Lang
				[16] = Language
				[17] = fitOffer
				[18] = Bosses
				[19] = Ghost
				[20] = button_8
				[21] = button_9
				[22] = showLine
				[23] = Offer
				[24] = Quests
				[25] = Path
				[26] = Level
				[27] = Economy
				[28] = amount_9
				[29] = MarketplaceService
			--]]
			for index_58, collection_48 in collection_44 do
				collection_48:Disconnect()
			end

			table.clear(collection_44)
			local param_48 = AdventDay.Weapon and flag_55 == "Sword" and "TachiSkin" or (flag_55 == "Sword" and (entry_12 == "Left" and ((ReplicatedStorage:GetAttribute("EveryoneDual") == true and true or DrawStyles.clean(localPlayer:GetAttribute("DrawStyle"), localPlayer) == "Dual") and "Sword2" or "Sword") or "Sword") or flag_55)
			v_u_64 = {
				["type"] = nil,
				["JSONDecode"] = nil,
				["pcall"] = nil,
				["table"] = nil,
				["withPasses"] = nil,
				["Key"] = flag_55,
				["Value"] = param_47,
				["Item"] = AdventDay,
				["Mine"] = flag_56,
				["Slot"] = param_48
			}
			local v_65

			if flag_55 == "Accessory" then
				v_65 = Outfits.wear(AccessoryColourTable, AdventDay)
			else
				v_65 = table.clone(AccessoryColourTable)
			end

			if flag_55 ~= "Accessory" then
				v_65[param_48] = param_47
			end

			PickGiven.Preview(TorsoTable, v_65)
			Picture:ClearAllChildren()
			ItemIcon.new(AdventDay, Picture, UDim2.fromScale(1, 1), nil, {
				["TextColor3"] = nil,
				["Enum"] = nil,
				["HairColour"] = AccessoryColourTable.HairColour,
				["AccessoryColour"] = AccessoryColourTable.AccessoryColour
			}).Frame.ZIndex = 21
			local v_66

			if flag_55 == "Hair" then
				v_66 = t("HAIR")
			elseif flag_55 == "Outfit" then
				v_66 = t("OUTFIT")
			elseif flag_55 == "Accessory" then
				v_66 = t("ACCESSORY")
			elseif flag_55 == "Face" then
				v_66 = t("FACE")
			elseif flag_55 == "Sword" then
				v_66 = t("WEAPON SKIN")
			elseif flag_55 == "Blood" then
				v_66 = t("BLOOD SKIN")
			elseif flag_55 == "Effect" then
				v_66 = t("WEAPON EFFECT")
			else
				v_66 = t("HAIR COLOUR")
			end

			gui_12.Text = t("{item}   ·   {kind}", {
				["lineFitter"] = nil,
				["|"] = nil,
				["item"] = Lang.upper(t(AdventDay.Name)),
				["kind"] = v_66
			})
			local v_67 = Language.current()
			local value_31 = fitOffer(Outfits.perkOf(AdventDay, v_67))
			local Name_4, v_68 = Bosses.dropOf(Outfits.keyOf(AdventDay))

			if Name_4 == nil then
				Name_4, v_68 = Ghost.dropOf(Outfits.keyOf(AdventDay))
			end

			if flag_56 then
				button_8.Visible = false
				button_9.Visible = false
				showLine(t("Owned and equipped."))
				Offer.Visible = true
				return
			end

			local v_69, flag_58, v_70, Price

			if Name_4 and v_68 then
				local stateTableTable = {
					["current"] = nil,
					["get"] = nil
				}
				local v_71 = v_68 * 100 + 0.5
				stateTableTable.chance = math.floor(v_71)
				stateTableTable.boss = t(Name_4.Name)
				v_69 = t("{chance}% chance to drop from the {boss}.", stateTableTable)
			else
				if AdventDay.Only == "Climb" and AdventDay.Riddle then
					button_8.Visible = false
					button_9.Visible = false
					Offer.Visible = true
					showLine(t(AdventDay.Riddle))
					return
				end

				if AdventDay.Only == "Code" then
					if AdventDay.CodeLine then
						v_69 = t(AdventDay.CodeLine)
					else
						v_69 = t("Only from a code (CODES, in the menu).")
					end
				elseif AdventDay.Only == "Advent" then
					v_69 = t("Only from the advent calendar, day {day}.", {
						["Spin a new family name ({count} spins)."] = nil,
						["day"] = AdventDay.AdventDay or 0
					})
				elseif AdventDay.Only == "Pass" then
					v_69 = t("Needs the Shamisen pass.")
				elseif AdventDay.Only == "Quest" then
					local flag_57 = Quests.unlockedBy(Outfits.keyOf(AdventDay), v_67)

					if flag_57 then
						v_69 = t("Only from the {quest} (QUESTS, in the menu).", {
							["SkipNameRoll"] = nil,
							["quest"] = flag_57
						})
					else
						v_69 = t("Only from the quests (QUESTS, in the menu).")
					end
				else
					if AdventDay.Only ~= "Drop" or Outfits.DROPS_ON then
						if AdventDay.Only == "Drop" then
							local Drop = AdventDay.Drop

							if type(Drop) == "table" then
								local value_32 = AdventDay.Drop.Chance * 100
								local state_table_2 = {
									["current"] = nil,
									["name"] = nil
								}
								local v_72

								if value_32 >= 10 then
									local v_73 = value_32 + 0.5
									v_72 = string.format("%d", (math.floor(v_73)))
								else
									v_72 = string.format("%g", value_32)
								end

								state_table_2.chance = v_72
								state_table_2.rarity = t(AdventDay.Drop.From)
								v_69 = t("{chance}% chance to drop from {rarity} and higher rarity bots.", state_table_2)
								button_8.Visible = Outfits.forSaleAt(AdventDay, Level)
								button_8.Text = Language.spaced(t("BUY {price}"), {
									["<font color=\"#%s\">%s</font>"] = nil,
									["price"] = Economy.format(AdventDay.Ryo or 0)
								})
								local position = button_9

								if AdventDay.Product == nil then
									flag_58 = false
								else
									flag_58 = Outfits.inShop(AdventDay)
								end

								position.Visible = flag_58
								button_9.Position = UDim2.fromOffset(button_8.Visible and 264 or 118, 68 + value_31)
								local Product = AdventDay.Product or 0
								local position_2 = button_9

								if Product == 0 then
									v_70 = t("NOT ON SALE")
								else
									Price = AdventDay.Price or 0
									v_70 = tostring(Price) .. " R$"
								end

								position_2.Text = v_70
								amount_9 = amount_9 + 1
								local amount_10 = amount_9

								if Product ~= 0 then
									task.spawn(function() --[[ Line: 2132 ]]
										--[[
										Upvalues:
											[1] = MarketplaceService
											[2] = Product
											[3] = amount_10
											[4] = amount_9
											[5] = button_9
										--]]
										local v_79, v_80 = pcall(MarketplaceService.GetProductInfo, MarketplaceService, Product, Enum.InfoType.Product)

										if amount_10 == amount_9 and (v_79 and type(v_80) == "table") then
											v_79 = v_80.PriceInRobux

											if type(v_79) == "number" then
												v_79 = button_9
												v_79.Text = tostring(v_80.PriceInRobux) .. " R$"
											end
										end
									end)
								end

								showLine(v_69)
								Offer.Visible = true
								return
							end
						end

						if AdventDay.Only == "Path" then
							local flag_59, v_76 = Path.unlockedBy(Outfits.keyOf(AdventDay))

							if flag_59 and v_76 then
								v_69 = t("Finish chapter {chapter} of the Path of the Sword, {name} (QUESTS, in the menu).", {
									["Couldn\'t spin. Try again."] = nil,
									["os"] = nil,
									["chapter"] = flag_59,
									["name"] = t(v_76)
								})
							else
								v_69 = t("Only from the Path of the Sword (QUESTS, in the menu).")
							end
						elseif AdventDay.Limited then
							local flag_60 = Outfits.shopUntilText(AdventDay, v_67)

							if Outfits.inShop(AdventDay) then
								if flag_60 then
									v_69 = t("Limited: only in the shop until {date}.", {
										["task"] = nil,
										["date"] = flag_60
									})
								else
									v_69 = t("Limited: only in the shop for a while.")
								end
							else
								v_69 = t("Limited: no longer in the shop.")
							end
						elseif AdventDay.Only == "Robux" then
							v_69 = t("Only sold for Robux.")
						elseif Outfits.forSaleAt(AdventDay, Level) then
							v_69 = t("Available to buy.")
						elseif AdventDay.Product == nil then
							v_69 = t("Available to buy from level {level}.", {
								["Keep {name}?"] = nil,
								["level"] = AdventDay.Level or 0
							})
						else
							v_69 = t("Available to buy with ryō from level {level}, or with Robux now.", {
								["Keep {name}?"] = nil,
								["level"] = AdventDay.Level or 0
							})
						end

						button_8.Visible = Outfits.forSaleAt(AdventDay, Level)
						button_8.Text = Language.spaced(t("BUY {price}"), {
							["<font color=\"#%s\">%s</font>"] = nil,
							["price"] = Economy.format(AdventDay.Ryo or 0)
						})
						local position = button_9

						if AdventDay.Product == nil then
							flag_58 = false
						else
							flag_58 = Outfits.inShop(AdventDay)
						end

						position.Visible = flag_58
						button_9.Position = UDim2.fromOffset(button_8.Visible and 264 or 118, 68 + value_31)
						local Product = AdventDay.Product or 0
						local position_2 = button_9

						if Product == 0 then
							v_70 = t("NOT ON SALE")
						else
							Price = AdventDay.Price or 0
							v_70 = tostring(Price) .. " R$"
						end

						position_2.Text = v_70
						amount_9 = amount_9 + 1
						local amount_10 = amount_9

						if Product ~= 0 then
							task.spawn(function() --[[ Line: 2132 ]]
								--[[
								Upvalues:
									[1] = MarketplaceService
									[2] = Product
									[3] = amount_10
									[4] = amount_9
									[5] = button_9
								--]]
								local v_79, v_80 = pcall(MarketplaceService.GetProductInfo, MarketplaceService, Product, Enum.InfoType.Product)

								if amount_10 == amount_9 and (v_79 and type(v_80) == "table") then
									v_79 = v_80.PriceInRobux

									if type(v_79) == "number" then
										v_79 = button_9
										v_79.Text = tostring(v_80.PriceInRobux) .. " R$"
									end
								end
							end)
						end

						showLine(v_69)
						Offer.Visible = true
						return
					end

					v_69 = t("Not obtainable yet.")
				end
			end

			button_8.Visible = Outfits.forSaleAt(AdventDay, Level)
			button_8.Text = Language.spaced(t("BUY {price}"), {
				["<font color=\"#%s\">%s</font>"] = nil,
				["price"] = Economy.format(AdventDay.Ryo or 0)
			})
			local position = button_9

			if AdventDay.Product == nil then
				flag_58 = false
			else
				flag_58 = Outfits.inShop(AdventDay)
			end

			position.Visible = flag_58
			button_9.Position = UDim2.fromOffset(button_8.Visible and 264 or 118, 68 + value_31)
			local Product = AdventDay.Product or 0
			local position_2 = button_9

			if Product == 0 then
				v_70 = t("NOT ON SALE")
			else
				Price = AdventDay.Price or 0
				v_70 = tostring(Price) .. " R$"
			end

			position_2.Text = v_70
			amount_9 = amount_9 + 1
			local amount_10 = amount_9

			if Product ~= 0 then
				task.spawn(function() --[[ Line: 2132 ]]
					--[[
					Upvalues:
						[1] = MarketplaceService
						[2] = Product
						[3] = amount_10
						[4] = amount_9
						[5] = button_9
					--]]
					local v_79, v_80 = pcall(MarketplaceService.GetProductInfo, MarketplaceService, Product, Enum.InfoType.Product)

					if amount_10 == amount_9 and (v_79 and type(v_80) == "table") then
						v_79 = v_80.PriceInRobux

						if type(v_79) == "number" then
							v_79 = button_9
							v_79.Text = tostring(v_80.PriceInRobux) .. " R$"
						end
					end
				end)
			end

			showLine(v_69)
			Offer.Visible = true
		end

		callback_9 = function(Riddle, flag_61: boolean) --[[ Line: 2144 ]]
			--[[
			Upvalues:
				[1] = collection_44
				[2] = Shop
				[3] = v_u_64
				[4] = Picture
				[5] = ItemIcon
				[6] = gui_12
				[7] = t
				[8] = DrawStyles
				[9] = fitOffer
				[10] = button_8
				[11] = button_9
				[12] = Offer
				[13] = showLine
				[14] = Language
				[15] = Economy
				[16] = amount_9
				[17] = MarketplaceService
			--]]
			for index_59, collection_49 in collection_44 do
				collection_49:Disconnect()
			end

			table.clear(collection_44)
			local Price_2

			if Riddle.Pass then
				Price_2 = Shop.pass(Riddle.Pass)
			else
				Price_2 = nil
			end

			v_u_64 = {
				["gsub"] = "Draw",
				["%1,"] = nil,
				["^,"] = nil,
				[""] = nil,
				["floor"] = nil,
				["Value"] = Riddle.Key,
				["Item"] = {
					["Owned"] = "DrawStyle",
					["gsub"] = nil,
					["type"] = nil,
					["JSONDecode"] = nil,
					["pcall"] = nil,
					["table"] = nil,
					["Key"] = Riddle.Key,
					["Name"] = Riddle.Name,
					["Swords"] = Riddle.Swords,
					["Ryo"] = Riddle.Ryo,
					["Weapon"] = Riddle.Weapon
				},
				["Mine"] = flag_61,
				["Pass"] = Price_2
			}
			Picture:ClearAllChildren()
			ItemIcon.new({
				["Owned"] = "DrawStyle",
				["gsub"] = nil,
				["type"] = nil,
				["JSONDecode"] = nil,
				["pcall"] = nil,
				["table"] = nil,
				["Key"] = Riddle.Key,
				["Name"] = Riddle.Name,
				["Swords"] = Riddle.Swords,
				["Ryo"] = Riddle.Ryo,
				["Weapon"] = Riddle.Weapon
			}, Picture, UDim2.fromScale(1, 1)).Frame.ZIndex = 21
			local gui_13 = gui_12
			local state_table_3 = {
				["Size"] = nil,
				["FontFace"] = nil,
				["item"] = t(Riddle.Name)
			}
			local v_81

			if DrawStyles.isWeapon(Riddle.Key) then
				v_81 = t("WEAPON")
			else
				v_81 = t("DRAW STYLE")
			end

			state_table_3.kind = v_81
			gui_13.Text = t("{item}   ·   {kind}", state_table_3)
			local value_33 = fitOffer(nil)
			button_8.Visible = false

			if Riddle.Found and not flag_61 then
				button_9.Visible = false
				Offer.Visible = true
				showLine(t(Riddle.Riddle or Riddle.Short))
				return
			else
				if flag_61 or Price_2 == nil then
					button_9.Visible = false
					showLine(t("{short} Owned: equipped from the next spawn.", {
						["Y"] = nil,
						["short"] = t(Riddle.Short)
					}))
				else
					local v_82

					if Riddle.Ryo then
						v_82 = t("{short} Permanent unlock.", {
							["Y"] = nil,
							["short"] = t(Riddle.Short)
						})
					else
						v_82 = t("{short} Only sold for Robux. Permanent unlock.", {
							["Y"] = nil,
							["short"] = t(Riddle.Short)
						})
					end

					if Riddle.Ryo then
						button_8.Visible = true
						button_8.Position = UDim2.fromOffset(118, 68 + value_33)
						button_8.Text = Language.spaced(t("BUY {price}"), {
							["Offset"] = nil,
							["price"] = Economy.format(Riddle.Ryo)
						})
					end

					button_9.Visible = true
					button_9.Position = UDim2.fromOffset(button_8.Visible and 264 or 118, 68 + value_33)
					local position_3 = button_9
					local v_83

					if Price_2.Id == 0 then
						v_83 = t("NOT ON SALE")
					else
						local Price_3 = Price_2.Price or 0
						v_83 = tostring(Price_3) .. " R$"
					end

					position_3.Text = v_83
					amount_9 = amount_9 + 1
					local amount_11 = amount_9

					if Price_2.Id ~= 0 then
						local state_table_4 = v_u_64
						task.spawn(function() --[[ Line: 2187 ]]
							--[[
							Upvalues:
								[1] = MarketplaceService
								[2] = Price_2
								[3] = amount_11
								[4] = amount_9
								[5] = button_9
								[6] = t
								[7] = state_table_4
							--]]
							local v_84, v_85 = pcall(MarketplaceService.GetProductInfo, MarketplaceService, Price_2.Id, Enum.InfoType.GamePass)

							if amount_11 == amount_9 and (v_84 and type(v_85) == "table") then
								if v_85.IsForSale == false then
									button_9.Text = t("NOT ON SALE")

									if state_table_4 then
										state_table_4.PassOnSale = false
										return
									end
								else
									v_84 = v_85.PriceInRobux

									if type(v_84) == "number" then
										v_84 = button_9
										v_84.Text = tostring(v_85.PriceInRobux) .. " R$"
									end
								end
							end
						end)
					end

					showLine(v_82)
				end

				Offer.Visible = true
			end
		end

		button_10.Activated:Connect(function() --[[ Line: 2206 ]]
			--[[
			Upvalues:
				[1] = callback_2
			--]]
			callback_2()
		end)
		button_8.Activated:Connect(function() --[[ Line: 2209 ]]
			--[[
			Upvalues:
				[1] = v_u_64
				[2] = flag_7
				[3] = localPlayer
				[4] = showLine
				[5] = t
				[6] = Economy
				[7] = ConfirmBox
				[8] = Lang
				[9] = ReplicatedStorage
				[10] = Outfits
			--]]
			if v_u_64 == nil or flag_7 then
				return
			else
				local Ryo = v_6.Item.Ryo or 0
				local Value

				if v_6.Key == "Draw" then
					Value = v_6.Value
				else
					Value = nil
				end

				local Ryo_2 = localPlayer:GetAttribute("Ryo")
				local Ryo_3 = type(Ryo_2) ~= "number" and 0 or Ryo_2

				if Ryo_3 < Ryo then
					showLine(t("Not enough ryō: {amount} more to go.", {
						["grouped"] = nil,
						["amount"] = Economy.format(Ryo - Ryo_3)
					}))
					return
				else
					flag_7 = true

					if ConfirmBox.ask(t("Buy {name}?", {
						["pcall"] = nil,
						["name"] = Lang.upper(t(v_6.Item.Name))
					}), t("Price: {price}. Balance: {have}.", {
						["new"] = nil,
						["TextLabel"] = nil,
						["price"] = Economy.format(Ryo),
						["have"] = Economy.format(Ryo_3)
					})) and v_u_64 == v_6 then
						showLine(t("Buying..."))
						task.spawn(function() --[[ Line: 2230 ]]
							--[[
							Upvalues:
								[1] = ReplicatedStorage
								[2] = Value
								[3] = Outfits
								[4] = v_6
								[5] = flag_7
								[6] = v_u_64
								[7] = showLine
								[8] = t
							--]]
							local Store = ReplicatedStorage:WaitForChild("Remotes"):WaitForChild("Store")
							local _, _, v_86, v_87

							if Value then
								v_86, v_87 = pcall(Store.InvokeServer, Store, "DrawStyle", Value)
							else
								v_86, v_87 = pcall(Store.InvokeServer, Store, "Unlock", Outfits.keyOf(v_6.Item))
							end

							flag_7 = false

							if v_u_64 == v_6 then
								if v_86 and type(v_87) == "table" then
									v_86 = v_87.Error

									if type(v_86) == "string" then
										showLine(v_87.Error)
									end
								else
									showLine(t("No answer from the server. Try again."))
								end
							else
								return
							end
						end)
					else
						flag_7 = false
					end
				end
			end
		end)
		button_9.Activated:Connect(function() --[[ Line: 2250 ]]
			--[[
			Upvalues:
				[1] = v_u_64
				[2] = localPlayer
				[3] = MarketplaceService
				[4] = Outfits
			--]]
			local PassOnSaleTable = v_u_64

			if PassOnSaleTable and PassOnSaleTable.Pass then
				if PassOnSaleTable.Pass.Id ~= 0 and (PassOnSaleTable.PassOnSale ~= false and localPlayer:GetAttribute(PassOnSaleTable.Pass.Key) ~= true) then
					MarketplaceService:PromptGamePassPurchase(localPlayer, PassOnSaleTable.Pass.Id)
				end
			elseif PassOnSaleTable and ((PassOnSaleTable.Item.Product or 0) ~= 0 and Outfits.inShop(PassOnSaleTable.Item)) then
				MarketplaceService:PromptProductPurchase(localPlayer, PassOnSaleTable.Item.Product)
			end
		end)

		for index_60, Pass in DrawStyles.STYLES do
			if not Pass.Pass then
				continue
			end

			local v_88 = localPlayer:GetAttributeChangedSignal(Pass.Pass)

			local function v_92() --[[ Line: 2267 ]]
				--[[
				Upvalues:
					[1] = collection_33
					[2] = DrawStyles
					[3] = localPlayer
					[4] = collection_32
					[5] = v_u_64
					[6] = Pass
					[7] = capturedVar_u_12
					[8] = ReplicatedStorage
					[9] = t
					[10] = callback_9
				--]]
				for index_61, collection_50 in collection_33 do
					collection_50()
				end

				local v_89 = DrawStyles.clean(localPlayer:GetAttribute("DrawStyle"), localPlayer)

				for index_62, collection_51 in collection_32 do
					collection_51.Enabled = index_62 == v_89
				end

				local PassTable = v_u_64

				if PassTable and (PassTable.Pass and (PassTable.Pass.Key == Pass.Pass and DrawStyles.usable(Pass.Key, localPlayer))) then
					local Key_4 = Pass
					capturedVar_u_12.Text = ""
					task.spawn(function() --[[ Line: 1611 ]]
						--[[
						Upvalues:
							[1] = ReplicatedStorage
							[2] = Key_4
							[3] = capturedVar_u_12
							[4] = t
						--]]
						local DrawStyle_3 = ReplicatedStorage:WaitForChild("Remotes"):WaitForChild("DrawStyle")
						local v_90, v_91 = pcall(DrawStyle_3.InvokeServer, DrawStyle_3, "Set", Key_4.Key)

						if v_90 and type(v_91) == "table" then
							v_90 = v_91.Error

							if type(v_90) == "string" then
								capturedVar_u_12.Text = v_91.Error
							end
						else
							capturedVar_u_12.Text = t("No answer from the server. Try again.")
						end
					end)
					callback_9(Pass, true)
				end
			end

			table.insert(collectionData, v_88:Connect(v_92))
		end

		local DrawStyle_4 = localPlayer:GetAttributeChangedSignal("DrawStyle")
		table.insert(collectionData, DrawStyle_4:Connect(markDraw))
		local DrawStyle_5 = localPlayer:GetAttributeChangedSignal("DrawStyle")
		table.insert(collectionData, DrawStyle_5:Connect(showBlades))
		local EveryoneDual = ReplicatedStorage:GetAttributeChangedSignal("EveryoneDual")
		table.insert(collectionData, EveryoneDual:Connect(showBlades))
		local v_93 = localPlayer:GetAttributeChangedSignal(Shamisen.PASS)

		local function v_94() --[[ Line: 2285 ]]
			--[[
			Upvalues:
				[1] = flag_37
				[2] = ownedTable
				[3] = collection_14
			--]]
			flag_37 = ownedTable.owned()

			for index_63, collection_52 in collection_14 do
				collection_52()
			end
		end

		table.insert(collectionData, v_93:Connect(v_94))
		local Owned_2 = localPlayer:GetAttributeChangedSignal("Owned")

		local function OwnedCallback() --[[ Line: 2292 ]]
			--[[
			Upvalues:
				[1] = flag_37
				[2] = ownedTable
				[3] = collection_14
				[4] = collection_33
				[5] = v_u_64
				[6] = DrawStyles
				[7] = localPlayer
				[8] = capturedVar_u_12
				[9] = ReplicatedStorage
				[10] = t
				[11] = callback_9
				[12] = Outfits
				[13] = Level
				[14] = Offer
				[15] = AccessoryColourTable
				[16] = markStyle
				[17] = PickGiven
				[18] = TorsoTable
				[19] = collection_15
			--]]
			flag_37 = ownedTable.owned()

			for index_64, collection_53 in collection_14 do
				collection_53()
			end

			for index_65, collection_54 in collection_33 do
				collection_54()
			end

			local ValueTable = v_u_64

			if ValueTable and ValueTable.Key == "Draw" then
				for index_66, collection_55 in collection_33 do
					collection_55()
				end

				local Key_5 = DrawStyles.get(ValueTable.Value)

				if Key_5 and (not ValueTable.Mine and DrawStyles.usable(Key_5.Key, localPlayer)) then
					capturedVar_u_12.Text = ""
					task.spawn(function() --[[ Line: 1611 ]]
						--[[
						Upvalues:
							[1] = ReplicatedStorage
							[2] = Key_5
							[3] = capturedVar_u_12
							[4] = t
						--]]
						local DrawStyle_6 = ReplicatedStorage:WaitForChild("Remotes"):WaitForChild("DrawStyle")
						local v_95, v_96 = pcall(DrawStyle_6.InvokeServer, DrawStyle_6, "Set", Key_5.Key)

						if v_95 and type(v_96) == "table" then
							v_95 = v_96.Error

							if type(v_95) == "string" then
								capturedVar_u_12.Text = v_96.Error
							end
						else
							capturedVar_u_12.Text = t("No answer from the server. Try again.")
						end
					end)
					callback_9(Key_5, true)
					return
				end
			elseif ValueTable and not ValueTable.Mine then
				local Item = ValueTable.Item

				if Outfits.unlocked(Item, Level, flag_37) then
					v_u_64 = nil
					Offer.Visible = false

					if ValueTable.Key == "Accessory" then
						local Accessory_2 = Outfits.wear(AccessoryColourTable, ValueTable.Item)
						local AccessoryColour_6 = AccessoryColourTable
						local AccessoryColour_7 = AccessoryColourTable
						local AccessoryColour_8 = AccessoryColourTable
						AccessoryColour_6.Accessory = Accessory_2.Accessory
						AccessoryColour_7.Mask = Accessory_2.Mask
						AccessoryColour_8.Eyes = Accessory_2.Eyes
						markStyle()
						PickGiven.Preview(TorsoTable, AccessoryColourTable)
						return
					end

					if ValueTable.Item.Weapon then
						AccessoryColourTable.TachiSkin = ValueTable.Value
						markStyle()
						PickGiven.Preview(TorsoTable, AccessoryColourTable)
						return
					end

					local Slot_2 = ValueTable.Slot or ValueTable.Key
					AccessoryColourTable[Slot_2] = ValueTable.Value
					markStyle()
					PickGiven.Preview(TorsoTable, AccessoryColourTable)

					if Slot_2 == "HairColour" or Slot_2 == "AccessoryColour" then
						for index_67, collection_56 in collection_15 do
							collection_56()
						end
					end
				end
			end
		end

		table.insert(collectionData, Owned_2:Connect(OwnedCallback))
	end

	local bindableEvent = Instance.new("BindableEvent")
	local Activated_13 = ForgeStyle.button(v_10, "Done", Language.spaced(t("DONE")), "Fill", UDim2.fromOffset(210, 592), UDim2.fromOffset(200, 44))

	local function waitingSpin() --[[ Line: 2331 ]]
		--[[
		Upvalues:
			[1] = flag_8
			[2] = open_2
			[3] = capturedVar_u_12
			[4] = t
		--]]
		if flag_8 then
			open_2("Name")
			capturedVar_u_12.Text = t("Keep one of the names first.")
		end

		return flag_8
	end

	local function press_2() --[[ Line: 2338 ]]
		--[[
		Upvalues:
			[1] = flag_7
			[2] = flag_6
			[3] = flag_8
			[4] = open_2
			[5] = capturedVar_u_12
			[6] = t
			[7] = callback_2
			[8] = Activated_13
			[9] = Language
			[10] = setColour
			[11] = PickGiven
			[12] = TorsoTable
			[13] = AccessoryColourTable
			[14] = bindableEvent
		--]]
		if not (flag_7 or flag_6) then
			if flag_8 then
				open_2("Name")
				capturedVar_u_12.Text = t("Keep one of the names first.")
			end

			if not flag_8 then
				callback_2()
				flag_7 = true
				Activated_13.Text = Language.spaced(t("SAVING"))
				local flag_62, v_97

				if setColour then
					flag_62, v_97 = setColour.flush()
				else
					flag_62 = true
					v_97 = nil
				end

				if flag_62 then
					flag_62, v_97 = PickGiven.Save(TorsoTable, AccessoryColourTable)
				end

				flag_7 = false
				Activated_13.Text = Language.spaced(t("DONE"))

				if flag_62 then
					bindableEvent:Fire()
				else
					capturedVar_u_12.Text = v_97 or t("Couldn\'t save. Try again.")
				end
			end
		end
	end

	Activated_13.Activated:Connect(press_2)
	press = press_2

	if PickGiven.Note then
		local Later = text_2(v_10, t(PickGiven.Note), 15, ForgeStyle.BODY, ForgeStyle.TEXT, 210, 650)
		Later.Name = "Later"
		Later.Size = UDim2.fromOffset(470, 40)
		Later.TextWrapped = true
		Later.TextYAlignment = Enum.TextYAlignment.Top
	end

	if PickGiven.Back or flag_9 then
		local Activated_14 = ForgeStyle.button(v_10, "Back", Language.spaced(t("BACK")), "Outline", UDim2.fromOffset(426, 592), UDim2.fromOffset(150, 44))
		flag_10 = Activated_14

		local function leave_2() --[[ Line: 2372 ]]
			--[[
			Upvalues:
				[1] = flag_7
				[2] = flag_6
				[3] = flag_3
				[4] = AppearanceTable
				[5] = open_2
				[6] = PickGiven
				[7] = flag_8
				[8] = capturedVar_u_12
				[9] = t
				[10] = setColour
				[11] = Outfits
				[12] = bindableEvent
			--]]
			if flag_7 or flag_6 then
				return
			elseif flag_3 == "Home" or not AppearanceTable.Home then
				if PickGiven.Back then
					if flag_8 then
						open_2("Name")
						capturedVar_u_12.Text = t("Keep one of the names first.")
					end

					if not flag_8 then
						if setColour then
							flag_7 = true
							local flag_63, v_98 = setColour.flush()
							flag_7 = false

							if not flag_63 then
								capturedVar_u_12.Text = v_98 or t("Couldn\'t save. Try again.")
								return
							end
						end

						PickGiven.Preview(PickGiven.Colours, PickGiven.Look or Outfits.DEFAULT)
						bindableEvent:Fire()
						return
					end
				end
			else
				open_2("Home")
			end
		end

		Activated_14.Activated:Connect(leave_2)
		leave = leave_2
	end

	open = open_2
	open_2(text_6)
	PickGiven.Preview(TorsoTable, AccessoryColourTable)
	bindableEvent.Event:Wait()
	bindableEvent:Destroy()

	for index_68, collection_57 in collectionData do
		collection_57:Disconnect()
	end

	press = nil
	leave = nil
	flag = nil
	open = nil
	flag_2 = nil
	table.clear(entry)
	flag_3 = ""
	TweenService:Create(v_10, TweenInfo.new(0.5), {
		["table"] = 1
	}):Play()
	TweenService:Create(Destroy, TweenInfo.new(0.5), {
		["Owned"] = 1
	}):Play()
	task.delay(0.6, Destroy.Destroy, Destroy)
end
ownedTable.run = run

local function studioDone() --[[ Line: 2420 ]]
	--[[
	Upvalues:
		[1] = press
	--]]
	if press then
		press()
	end
end
ownedTable.studioDone = studioDone

local function studioBack() --[[ Line: 2427 ]]
	--[[
	Upvalues:
		[1] = leave
	--]]
	if leave then
		leave()
	end
end
ownedTable.studioBack = studioBack

local function studioSpin(self_2: string) --[[ Line: 2434 ]]
	--[[
	Upvalues:
		[1] = flag
	--]]
	if flag then
		flag(self_2)
	end
end
ownedTable.studioSpin = studioSpin

local function studioPage(self_3: string) --[[ Line: 2441 ]]
	--[[
	Upvalues:
		[1] = open
	--]]
	if open then
		open(self_3)
	end
end
ownedTable.studioPage = studioPage

local function studioTab(self_4: string) --[[ Line: 2448 ]]
	--[[
	Upvalues:
		[1] = flag_2
	--]]
	if flag_2 then
		flag_2(self_4)
	end
end
ownedTable.studioTab = studioTab

local function studioTile(self_5: string) --[[ Line: 2455 ]]
	--[[
	Upvalues:
		[1] = entry
	--]]
	local flag_64 = entry[self_5]

	if flag_64 then
		flag_64()
	end
end
ownedTable.studioTile = studioTile

local function page() --[[ Line: 2463 ]]
	--[[
	Upvalues:
		[1] = flag_3
	--]]
	return flag_3
end
ownedTable.page = page

return ownedTable
