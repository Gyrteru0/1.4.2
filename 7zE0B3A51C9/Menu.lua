-- [[ game.StarterPlayer.StarterPlayerScripts.Client.Menu ]]
-- Decompiled with x2125.xyz
local GroupService = game:GetService("GroupService")
local GuiService = game:GetService("GuiService")
local Players = game:GetService("Players")
local ReplicatedStorage = game:GetService("ReplicatedStorage")
local RunService = game:GetService("RunService")
local SoundService = game:GetService("SoundService")
local TextService = game:GetService("TextService")
local TweenService = game:GetService("TweenService")
local UserInputService = game:GetService("UserInputService")
local Shared = ReplicatedStorage:WaitForChild("Shared")
local Names = require(Shared.Names)
local Version = require(Shared.Version)
local SwordConfig = require(Shared.SwordConfig)
local DuelRules = require(Shared.DuelRules)
local Community = require(Shared.Community)
local Economy = require(Shared.Economy)
local Id = Community.Id
local InputMode = require(script.Parent.InputMode)
local Controls = require(Shared.Controls)
local Shamisen = require(Shared.Shamisen)
local HipSwap = require(Shared.HipSwap)
local Lang = require(Shared.Lang)
local JapaneseText = require(script.Parent.JapaneseText)
local Keybinds = require(script.Parent.Keybinds)
local Language = require(script.Parent.Language)
local ScreenScale = require(script.Parent.ScreenScale)
local Quests = require(script.Parent.Quests)
local CameraViews = require(script.Parent.CameraViews)
local CameraSeats = require(Shared.CameraSeats)
local HideUI = require(script.Parent.HideUI)
local Hud = require(script.Parent.Hud)
local NameStyle = require(script.Parent.NameStyle)
local PlayerNames = require(Shared.PlayerNames)
local GraphicsLevels = require(Shared.GraphicsLevels)
local SavedSettings = require(Shared.SavedSettings)
local SettingsSave = require(script.Parent.SettingsSave)
local ConfirmBox = require(script.Parent.ConfirmBox)
local Codes = require(script.Parent.Codes)
local Advent = require(script.Parent.Advent)
local Items = require(script.Parent.Items)
local AimDotPage = require(script.Parent.AimDotPage)
local Map = require(script.Parent.Map)
local MenuScroll = require(script.Parent.MenuScroll)
local PadCursor = require(script.Parent.PadCursor)
local NewDots = require(script.Parent.NewDots)
local ShamisenPage = require(script.Parent.ShamisenPage)
local Shop = require(script.Parent.Shop)
local UIState = require(script.Parent.UIState)
local Sounds = SwordConfig.Sounds
local color = Color3.fromRGB(26, 24, 22)
local color_2 = Color3.fromRGB(96, 92, 86)
local color_3 = Color3.fromRGB(245, 242, 235)
local font = Font.new("rbxasset://fonts/families/JosefinSans.json", Enum.FontWeight.Light)
local font_2 = Font.new("rbxasset://fonts/families/JosefinSans.json", Enum.FontWeight.Regular)
local font_3 = Font.new("rbxasset://fonts/families/JosefinSans.json", Enum.FontWeight.SemiBold)
local mark = Lang.mark
local t = Language.t
local collection = {
	{ mark("MOUSE"), mark("Steer the blade.") },
	{ "W A S D", mark("Move and circle your opponent.") },
	{ mark("SPACE"), mark("Jump.") }
}
local color_4 = Color3.fromRGB(188, 34, 40)
local collectionTable = {
	{ mark("STICK"), mark("Move: the left thumb.") },
	{ mark("DRAG"), mark("Steer: the right side of the screen.") },
	{ mark("FLICK"), mark("Draw: flick right or down.") },
	{ mark("TAP"), mark("Stab, with the blade out.") },
	{ mark("EQUIP"), mark("Tap: equip or sheathe. Hold: unequip.") },
	{ mark("LOCK"), mark("Tap: on, or the next one. Hold: off.") },
	{ mark("CALM DRAW"), mark("Draw with no poise cost.") },
	{ mark("WIPE"), mark("Wipe the blood off your blade.") },
	{ mark("HIP SWAP"), mark("Draw from the other hip.") },
	{ mark("DASH"), mark("Dash the way you\'re moving.") },
	{ mark("KICK"), mark("Knock back, send limbs flying.") },
	{ mark("BOARD"), mark("Leaderboard.") },
	{ mark("MENU"), mark("This menu.") }
}
local localPlayer = Players.LocalPlayer
local spawnInArenaTable = {}
local KatanaMenu = nil
local Panel = nil
local Bleed = nil
local ShamisenTable = {}
local capturedVar_u_1 = nil
local MenuMusic = nil
local amount = 0
local Play = nil
local Stats = nil
local entry = table.clone(UIState.Settings)
local flag = "Main"
local param = false
local amount_2 = 0
local param_2 = nil
local param_3 = nil
local flag_2 = nil
local flag_3 = nil
local flag_4 = nil
local param_4 = nil
local flag_5 = nil
local text = nil
local flag_6 = nil
local flag_7 = nil
local param_5 = nil
local param_6 = nil
local flag_8 = nil
local flag_9 = nil
local SHAMISEN = nil
local flag_10 = nil
local flag_11 = nil
local flag_12 = nil
local flag_13 = nil
local IsInGroup = false
local color_5 = Color3.fromRGB(196, 30, 34)
local Title = nil
local state_table = nil
local collectionState = {}
local collectionData = {}
local entryTable = {}
local flag_14 = nil
local collection_2 = {}
local PaddingTop = nil

local function text_3(param_7: userdata, text_2: string, param_8: number, param_9: userdata, textColor: userdata) --[[ Line: 432 ]]
	local label = Instance.new("TextLabel")
	label.BackgroundTransparency = 1
	label.Text = text_2
	label.TextSize = param_8
	label.FontFace = param_9
	label.TextColor3 = textColor
	label.TextXAlignment = Enum.TextXAlignment.Left
	label.AutomaticSize = Enum.AutomaticSize.XY
	label.Parent = param_7
	return label
end

local function line(param_10: userdata, param_11: number, position: userdata) --[[ Line: 445 ]]
	--[[
	Upvalues:
		[1] = color
	--]]
	local frame = Instance.new("Frame")
	frame.BackgroundColor3 = color
	frame.BorderSizePixel = 0
	frame.Size = UDim2.fromOffset(param_11, 1)
	frame.Position = position
	frame.Parent = param_10
	return frame
end

local function item(param_12: userdata, flag_15: string, param_13: number, capCallback: (...any) -> ...any) --[[ Line: 456 ]]
	--[[
	Upvalues:
		[1] = font_2
		[2] = color
		[3] = Language
		[4] = TweenService
		[5] = collectionState
		[6] = collectionData
		[7] = MenuScroll
	--]]
	local button = Instance.new("TextButton")
	button.Name = flag_15
	button.BackgroundTransparency = 1
	button.AutoButtonColor = false
	button.Size = UDim2.fromOffset(260, 36)
	button.Text = ""
	button.LayoutOrder = param_13
	local Caption = Instance.new("TextLabel")
	Caption.BackgroundTransparency = 1
	Caption.Text = ""
	Caption.TextSize = 24
	Caption.FontFace = font_2
	Caption.TextColor3 = color
	Caption.TextXAlignment = Enum.TextXAlignment.Left
	Caption.AutomaticSize = Enum.AutomaticSize.XY
	Caption.Parent = button
	Language.bind(Caption, flag_15)
	Caption.Name = "Caption"
	Caption.Position = UDim2.fromOffset(0, 6)
	local v_2 = UDim2.fromOffset(0, 32)
	local frame_2 = Instance.new("Frame")
	frame_2.BackgroundColor3 = color
	frame_2.BorderSizePixel = 0
	frame_2.Size = UDim2.fromOffset(0, 1)
	frame_2.Position = v_2
	frame_2.Parent = button
	local flag_16 = false

	local function leave() --[[ Line: 470 ]]
		--[[
		Upvalues:
			[1] = flag_16
			[2] = TweenService
			[3] = Caption
			[4] = frame_2
		--]]
		if flag_16 then
			flag_16 = false
			TweenService:Create(Caption, TweenInfo.new(0.15), {
				["BackgroundTransparency"] = nil,
				["Position"] = UDim2.fromOffset(0, 6)
			}):Play()
			TweenService:Create(frame_2, TweenInfo.new(0.2), {
				["AutomaticSize"] = nil,
				["Size"] = UDim2.fromOffset(0, 1)
			}):Play()
		end
	end

	local function enter() --[[ Line: 478 ]]
		--[[
		Upvalues:
			[1] = button
			[2] = flag_16
			[3] = TweenService
			[4] = Caption
			[5] = frame_2
		--]]
		if not button:GetAttribute("Off") then
			flag_16 = true
			TweenService:Create(Caption, TweenInfo.new(0.15), {
				["TextSize"] = nil,
				["Position"] = UDim2.fromOffset(10, 6)
			}):Play()
			TweenService:Create(frame_2, TweenInfo.new(0.2), {
				["Parent"] = nil,
				["Size"] = UDim2.fromOffset(42, 1)
			}):Play()
		end
	end

	button.MouseEnter:Connect(enter)
	button.MouseLeave:Connect(leave)
	button.SelectionGained:Connect(enter)
	button.SelectionLost:Connect(leave)
	table.insert(collectionState, {
		["bind"] = nil,
		["Caption"] = nil,
		["Button"] = button,
		["Leave"] = leave
	})

	if flag_15 == "BACK" then
		collectionData[param_12] = capCallback
	end

	button.Activated:Connect(function() --[[ Line: 494 ]]
		--[[
		Upvalues:
			[1] = MenuScroll
			[2] = capCallback
		--]]
		if not MenuScroll.dragged() then
			capCallback()
		end
	end)
	button.Parent = param_12
	return button
end

local function settleHovers(flag_17: boolean?) --[[ Line: 513 ]]
	--[[
	Upvalues:
		[1] = InputMode
		[2] = GuiService
		[3] = localPlayer
		[4] = collectionState
	--]]
	local entryState = {}

	if not flag_17 then
		local X = InputMode.pointer()
		local X_2 = GuiService:GetGuiInset()

		for index, entry_2 in localPlayer:WaitForChild("PlayerGui"):GetGuiObjectsAtPosition(X.X - X_2.X, X.Y - X_2.Y) do
			entryState[entry_2] = true
		end
	end

	for index_2, collection_3 in collectionState do
		if not flag_17 and entryState[collection_3.Button] then
			continue
		end

		collection_3.Leave()
	end
end

local function list(param_14: userdata, param_15: string, param_16: string, param_17: number, value: number, value_2: number, param_18: number) --[[ Line: 534 ]]
	--[[
	Upvalues:
		[1] = MenuScroll
		[2] = collection_2
	--]]
	local v_3 = MenuScroll.list(param_14, param_16, param_17, value, param_18)
	local stateTableState = {
		["Instance"] = nil,
		["new"] = nil,
		["TextLabel"] = nil,
		["List"] = v_3,
		["Page"] = param_15,
		["Top"] = value_2 + value
	}
	table.insert(collection_2, stateTableState)
	return v_3
end

local function fitLists() --[[ Line: 544 ]]
	--[[
	Upvalues:
		[1] = Panel
		[2] = ScreenScale
		[3] = PaddingTop
		[4] = collection_2
		[5] = MenuScroll
	--]]
	if Panel ~= nil and Panel.AbsoluteSize.Y >= 1 then
		local value_3 = ScreenScale.get()
		local value_4 = Panel.AbsoluteSize.Y / math.max(value_3, 0.01) - (not PaddingTop and 0 or PaddingTop.PaddingTop.Offset)

		for index_3, collection_4 in collection_2 do
			MenuScroll.fit(collection_4.List, value_4 - collection_4.Top)
		end
	end
end

local function subpage(param_19: string, param_20: string, param_21: number, param_22: number?) --[[ Line: 558 ]]
	--[[
	Upvalues:
		[1] = Language
		[2] = t
		[3] = font
		[4] = color
		[5] = MenuScroll
		[6] = collection_2
		[7] = Panel
	--]]
	local frame_3 = Instance.new("Frame")
	frame_3.Name = param_19
	frame_3.BackgroundTransparency = 1
	frame_3.Position = UDim2.fromOffset(72, 64)
	frame_3.Size = UDim2.fromOffset(380, 630)
	local v_4 = Language.spaced(t(param_20))
	local label_2 = Instance.new("TextLabel")
	label_2.BackgroundTransparency = 1
	label_2.Text = v_4
	label_2.TextSize = 40
	label_2.FontFace = font
	label_2.TextColor3 = color
	label_2.TextXAlignment = Enum.TextXAlignment.Left
	label_2.AutomaticSize = Enum.AutomaticSize.XY
	label_2.Parent = frame_3
	label_2.Position = UDim2.fromOffset(-2, 0)
	Language.changed(function() --[[ Line: 566 ]]
		--[[
		Upvalues:
			[1] = label_2
			[2] = Language
			[3] = t
			[4] = param_20
		--]]
		label_2.Text = Language.spaced(t(param_20))
	end)
	local v_5 = UDim2.fromOffset(0, 54)
	local frame_4 = Instance.new("Frame")
	frame_4.BackgroundColor3 = color
	frame_4.BorderSizePixel = 0
	frame_4.Size = UDim2.fromOffset(140, 1)
	frame_4.Position = v_5
	frame_4.Parent = frame_3
	local param_23 = param_22 or 72
	local v_6 = MenuScroll.list(frame_3, "List", 0, param_23, param_21)
	local stateTableData = {
		["enter"] = nil,
		["dragged"] = nil,
		["TextButton"] = nil,
		["List"] = v_6,
		["Page"] = param_19,
		["Top"] = param_23 + 64
	}
	table.insert(collection_2, stateTableData)
	frame_3.Parent = Panel
	return frame_3, v_6
end

local function japanese(param_24: userdata, param_25: string, text_4: string, param_26: number, textColor_2: userdata, X_3: userdata, position_2: userdata) --[[ Line: 577 ]]
	--[[
	Upvalues:
		[1] = JapaneseText
	--]]
	local textXalignment = JapaneseText.build(param_25, textColor_2)
	local v_7

	if textXalignment then
		v_7 = Instance.new("ImageLabel")
		v_7.ImageContent = Content.fromObject(textXalignment)
		textXalignment = JapaneseText.sizeOf(param_25)
		v_7.Size = UDim2.fromOffset(textXalignment.X, textXalignment.Y)
	else
		v_7 = Instance.new("TextLabel")
		v_7.Size = UDim2.fromScale(1, 1)
		v_7.Text = text_4
		v_7.TextSize = param_26
		v_7.TextColor3 = textColor_2

		if X_3.X == 0 then
			textXalignment = Enum.TextXAlignment.Left
		else
			textXalignment = Enum.TextXAlignment.Center
		end

		v_7.TextXAlignment = textXalignment
	end

	v_7.BackgroundTransparency = 1
	v_7.AnchorPoint = X_3
	v_7.Position = position_2
	v_7.Parent = param_24
end

local function reportSettings() --[[ Line: 604 ]]
	--[[
	Upvalues:
		[1] = UIState
		[2] = entry
		[3] = Stats
	--]]
	local v_8 = {}

	for index_4, entry_3 in UIState.Settings do
		if entry[index_4] == entry_3 then
			continue
		end

		local entry_4 = entry
		v_8[index_4] = entry_3
		entry_4[index_4] = entry_3
		local flag_18 = true
	end

	if false and Stats then
		Stats:FireServer("Settings", v_8)
	end
end

local function show(flag_19: string) --[[ Line: 618 ]]
	--[[
	Upvalues:
		[1] = collectionState
		[2] = flag
		[3] = reportSettings
		[4] = SettingsSave
		[5] = CameraViews
		[6] = ShamisenTable
		[7] = entryTable
		[8] = fitLists
		[9] = collection_2
		[10] = MenuScroll
		[11] = Title
		[12] = Panel
	--]]
	for index_5, collection_5 in collectionState do
		collection_5.Leave()
	end

	local stateTableTable = {
		["Instance"] = true,
		["TextLabel"] = true,
		["BackgroundTransparency"] = true,
		["Text"] = true,
		["TextSize"] = true,
		["FontFace"] = true,
		["TextColor3"] = true,
		["Enum"] = true,
		["TextXAlignment"] = true,
		["Left"] = true,
		["AutomaticSize"] = true
	}

	if stateTableTable[flag] and not stateTableTable[flag_19] then
		reportSettings()
		SettingsSave.flush()
	end

	if flag == "Camera" and flag_19 ~= "Camera" then
		CameraViews.save()
	end

	flag = flag_19

	for index_6, collection_6 in ShamisenTable do
		collection_6.Visible = index_6 == flag_19
	end

	for index_7, entry_5 in entryTable[flag_19] or {} do
		entry_5()
	end

	fitLists()

	for index_8, collection_7 in collection_2 do
		if collection_7.Page ~= flag_19 then
			continue
		end

		MenuScroll.top(collection_7.List)
	end

	if Title then
		Title.Visible = flag_19 == "Main"
	end

	if Panel then
		Panel.Visible = flag_19 ~= "Map"
	end
end

local function rowDot(param_27: userdata, param_28: string, flag_20: string?) --[[ Line: 658 ]]
	--[[
	Upvalues:
		[1] = NewDots
	--]]
	local capturedVar_u_9 = "Setting." .. param_28
	NewDots.bind(NewDots.afterCaption(param_27), function() --[[ Line: 660 ]]
		--[[
		Upvalues:
			[1] = NewDots
			[2] = capturedVar_u_9
			[3] = flag_20
		--]]
		local flag_21 = NewDots.isNew(capturedVar_u_9)

		if not flag_21 then
			if flag_20 == nil then
				flag_21 = false
			else
				flag_21 = NewDots.has(flag_20)
			end
		end

		return flag_21
	end)
	return capturedVar_u_9
end

local function slider(param_29: userdata, param_30: string, param_31: number, value_5: number, value_6: number, value_7: number, param_32: (...any) -> ...any, capCallback_2: (...any) -> ...any, capCallback_3: ((...any) -> ...any)?) --[[ Line: 671 ]]
	--[[
	Upvalues:
		[1] = font_3
		[2] = color
		[3] = Language
		[4] = NewDots
		[5] = font_2
		[6] = color_2
		[7] = MenuScroll
		[8] = PadCursor
		[9] = UserInputService
		[10] = ScreenScale
	--]]
	local frame_5 = Instance.new("Frame")
	frame_5.Name = param_30
	frame_5.BackgroundTransparency = 1
	frame_5.Size = UDim2.fromOffset(380, 44)
	frame_5.LayoutOrder = param_31
	local label_3 = Instance.new("TextLabel")
	label_3.BackgroundTransparency = 1
	label_3.Text = ""
	label_3.TextSize = 15
	label_3.FontFace = font_3
	label_3.TextColor3 = color
	label_3.TextXAlignment = Enum.TextXAlignment.Left
	label_3.AutomaticSize = Enum.AutomaticSize.XY
	label_3.Parent = frame_5
	label_3.Position = UDim2.fromOffset(0, 0)
	Language.bind(label_3, param_30)
	local capturedVar_u_10 = "Setting." .. param_30
	local flag_22 = nil
	NewDots.bind(NewDots.afterCaption(label_3), function() --[[ Line: 660 ]]
		--[[
		Upvalues:
			[1] = NewDots
			[2] = capturedVar_u_10
			[3] = flag_22
		--]]
		local flag_23 = NewDots.isNew(capturedVar_u_10)

		if not flag_23 then
			if flag_22 == nil then
				flag_23 = false
			else
				flag_23 = NewDots.has(flag_22)
			end
		end

		return flag_23
	end)
	local v_11 = param_32(value_7)
	local label_4 = Instance.new("TextLabel")
	label_4.BackgroundTransparency = 1
	label_4.Text = v_11
	label_4.TextSize = 15
	label_4.FontFace = font_2
	label_4.TextColor3 = color_2
	label_4.TextXAlignment = Enum.TextXAlignment.Left
	label_4.AutomaticSize = Enum.AutomaticSize.XY
	label_4.Parent = frame_5
	label_4.Position = UDim2.fromOffset(250, 24)
	local button_2 = Instance.new("TextButton")
	button_2.Text = ""
	button_2.AutoButtonColor = false
	button_2.BackgroundTransparency = 1
	button_2.Size = UDim2.fromOffset(230, 20)
	button_2.Position = UDim2.fromOffset(0, 22)
	button_2.Parent = frame_5
	local v_12 = UDim2.fromOffset(0, 10)
	local frame_6 = Instance.new("Frame")
	frame_6.BackgroundColor3 = color
	frame_6.BorderSizePixel = 0
	frame_6.Size = UDim2.fromOffset(230, 1)
	frame_6.Position = v_12
	frame_6.Parent = button_2
	frame_6.BackgroundColor3 = color_2
	local frame_7 = Instance.new("Frame")
	frame_7.BackgroundColor3 = color
	frame_7.BorderSizePixel = 0
	frame_7.AnchorPoint = Vector2.new(0.5, 0.5)
	frame_7.Size = UDim2.fromOffset(10, 10)
	frame_7.Parent = button_2
	local v_u_13 = value_7

	local function place(value_8: number) --[[ Line: 699 ]]
		--[[
		Upvalues:
			[1] = v_u_13
			[2] = frame_7
			[3] = value_5
			[4] = value_6
			[5] = label_4
			[6] = param_32
		--]]
		v_u_13 = value_8
		frame_7.Position = UDim2.new((value_8 - value_5) / (value_6 - value_5), 0, 0, 10)
		label_4.Text = param_32(value_8)
	end

	v_u_13 = value_7
	frame_7.Position = UDim2.new((value_7 - value_5) / (value_6 - value_5), 0, 0, 10)
	label_4.Text = param_32(value_7)
	local flag_24 = false
	local param_33 = false
	local UserInputType = nil
	local zero = Vector2.zero

	local function fromMouse(value_9: number) --[[ Line: 713 ]]
		--[[
		Upvalues:
			[1] = button_2
			[2] = value_5
			[3] = value_6
			[4] = v_u_13
			[5] = frame_7
			[6] = label_4
			[7] = param_32
			[8] = capCallback_2
		--]]
		local value_10 = (value_9 - button_2.AbsolutePosition.X) / button_2.AbsoluteSize.X
		local value_11 = math.clamp(value_10, 0, 1)
		value_10 = value_5 + (value_6 - value_5) * value_11
		v_u_13 = value_10
		frame_7.Position = UDim2.new((value_10 - value_5) / (value_6 - value_5), 0, 0, 10)
		label_4.Text = param_32(value_10)
		capCallback_2(value_10)
	end

	local function grab(value_12: number) --[[ Line: 719 ]]
		--[[
		Upvalues:
			[1] = flag_24
			[2] = NewDots
			[3] = capturedVar_u_10
			[4] = MenuScroll
			[5] = button_2
			[6] = capCallback_3
			[7] = value_5
			[8] = value_6
			[9] = v_u_13
			[10] = frame_7
			[11] = label_4
			[12] = param_32
			[13] = capCallback_2
		--]]
		flag_24 = true
		NewDots.seen(capturedVar_u_10)
		MenuScroll.holding(button_2, true)

		if capCallback_3 then
			capCallback_3(true)
		end

		local value_13 = (value_12 - button_2.AbsolutePosition.X) / button_2.AbsoluteSize.X
		local value_14 = math.clamp(value_13, 0, 1)
		value_13 = value_5 + (value_6 - value_5) * value_14
		v_u_13 = value_13
		frame_7.Position = UDim2.new((value_13 - value_5) / (value_6 - value_5), 0, 0, 10)
		label_4.Text = param_32(value_13)
		capCallback_2(value_13)
	end

	button_2:SetAttribute("PadSpan", true)
	PadCursor.adjuster(button_2, function(X_4: userdata, value_15: number, value_16: boolean) --[[ Line: 736 ]]
		--[[
		Upvalues:
			[1] = param_33
			[2] = v_u_13
			[3] = value_6
			[4] = value_5
			[5] = frame_7
			[6] = label_4
			[7] = param_32
			[8] = capCallback_2
		--]]
		if not param_33 then
			local v_14 = v_u_13 + (value_6 - value_5) * X_4.X * (value_16 and 0.02 or value_15 * 0.6)
			local value_17 = math.clamp(v_14, value_5, value_6)

			if value_17 ~= v_u_13 then
				v_u_13 = value_17
				frame_7.Position = UDim2.new((value_17 - value_5) / (value_6 - value_5), 0, 0, 10)
				label_4.Text = param_32(value_17)
				capCallback_2(value_17)
			end
		end
	end, function(flag_25: boolean) --[[ Line: 745 ]]
		--[[
		Upvalues:
			[1] = NewDots
			[2] = capturedVar_u_10
			[3] = capCallback_3
			[4] = param_33
		--]]
		if flag_25 then
			NewDots.seen(capturedVar_u_10)
		end

		if capCallback_3 and not param_33 then
			capCallback_3(flag_25)
		end
	end)
	button_2.InputBegan:Connect(function(delta) --[[ Line: 753 ]]
		--[[
		Upvalues:
			[1] = param_33
			[2] = MenuScroll
			[3] = button_2
			[4] = UserInputType
			[5] = zero
			[6] = flag_24
			[7] = NewDots
			[8] = capturedVar_u_10
			[9] = capCallback_3
			[10] = value_5
			[11] = value_6
			[12] = v_u_13
			[13] = frame_7
			[14] = label_4
			[15] = param_32
			[16] = capCallback_2
		--]]
		if param_33 then
			return
		elseif delta.UserInputType == Enum.UserInputType.Touch and MenuScroll.scrolls(button_2) then
			UserInputType = delta
			local vector2 = Vector2.new(delta.Position.X, delta.Position.Y)
		elseif delta.UserInputType == Enum.UserInputType.MouseButton1 or delta.UserInputType == Enum.UserInputType.Touch then
			flag_24 = true
			NewDots.seen(capturedVar_u_10)
			MenuScroll.holding(button_2, true)

			if capCallback_3 then
				capCallback_3(true)
			end

			local value_18 = (delta.Position.X - button_2.AbsolutePosition.X) / button_2.AbsoluteSize.X
			local value_19 = math.clamp(value_18, 0, 1)
			value_18 = value_5 + (value_6 - value_5) * value_19
			v_u_13 = value_18
			frame_7.Position = UDim2.new((value_18 - value_5) / (value_6 - value_5), 0, 0, 10)
			label_4.Text = param_32(value_18)
			capCallback_2(value_18)
		end
	end)
	UserInputService.InputChanged:Connect(function(delta_2) --[[ Line: 764 ]]
		--[[
		Upvalues:
			[1] = UserInputType
			[2] = flag_24
			[3] = zero
			[4] = MenuScroll
			[5] = ScreenScale
			[6] = NewDots
			[7] = capturedVar_u_10
			[8] = button_2
			[9] = capCallback_3
			[10] = value_5
			[11] = value_6
			[12] = v_u_13
			[13] = frame_7
			[14] = label_4
			[15] = param_32
			[16] = capCallback_2
		--]]
		local value_20, value_21

		if UserInputType and (delta_2 == UserInputType and not flag_24) then
			value_20 = delta_2.Position.X - zero.X
			value_21 = math.abs(value_20)

			if MenuScroll.dragged() then
				UserInputType = nil
			elseif 8 * ScreenScale.get() < value_21 then
				value_20 = delta_2.Position.Y - zero.Y

				if math.abs(value_20) < value_21 then
					UserInputType = nil
					flag_24 = true
					NewDots.seen(capturedVar_u_10)
					MenuScroll.holding(button_2, true)

					if capCallback_3 then
						capCallback_3(true)
					end

					value_20 = (delta_2.Position.X - button_2.AbsolutePosition.X) / button_2.AbsoluteSize.X
					local value_22 = math.clamp(value_20, 0, 1)
					value_20 = value_5 + (value_6 - value_5) * value_22
					v_u_13 = value_20
					frame_7.Position = UDim2.new((value_20 - value_5) / (value_6 - value_5), 0, 0, 10)
					label_4.Text = param_32(value_20)
					capCallback_2(value_20)
				end
			end
		else
			if flag_24 and (delta_2.UserInputType == Enum.UserInputType.MouseMovement or delta_2.UserInputType == Enum.UserInputType.Touch) then
				value_20 = (delta_2.Position.X - button_2.AbsolutePosition.X) / button_2.AbsoluteSize.X
				value_21 = math.clamp(value_20, 0, 1)
				value_20 = value_5 + (value_6 - value_5) * value_21
				v_u_13 = value_20
				frame_7.Position = UDim2.new((value_20 - value_5) / (value_6 - value_5), 0, 0, 10)
				label_4.Text = param_32(value_20)
				capCallback_2(value_20)
			end

			return
		end
	end)
	UserInputService.InputEnded:Connect(function(input) --[[ Line: 779 ]]
		--[[
		Upvalues:
			[1] = UserInputType
			[2] = flag_24
			[3] = param_33
			[4] = MenuScroll
			[5] = NewDots
			[6] = capturedVar_u_10
			[7] = zero
			[8] = button_2
			[9] = value_5
			[10] = value_6
			[11] = v_u_13
			[12] = frame_7
			[13] = label_4
			[14] = param_32
			[15] = capCallback_2
			[16] = capCallback_3
		--]]
		if input == UserInputType then
			UserInputType = nil

			if not (flag_24 or (param_33 or MenuScroll.dragged())) then
				NewDots.seen(capturedVar_u_10)
				local value_23 = (zero.X - button_2.AbsolutePosition.X) / button_2.AbsoluteSize.X
				local value_24 = math.clamp(value_23, 0, 1)
				value_23 = value_5 + (value_6 - value_5) * value_24
				v_u_13 = value_23
				frame_7.Position = UDim2.new((value_23 - value_5) / (value_6 - value_5), 0, 0, 10)
				label_4.Text = param_32(value_23)
				capCallback_2(value_23)
			end
		end

		if input.UserInputType == Enum.UserInputType.MouseButton1 or input.UserInputType == Enum.UserInputType.Touch then
			if flag_24 then
				MenuScroll.holding(button_2, false)

				if capCallback_3 then
					capCallback_3(false)
				end
			end

			flag_24 = false
		end
	end)
	frame_5.Parent = param_29
	return {
		["insert"] = nil,
		["BACK"] = nil,
		["Set"] = place,
		["Off"] = function(flag_26: boolean) --[[ Line: 800 ]]
			--[[
			Upvalues:
				[1] = param_33
				[2] = flag_24
				[3] = MenuScroll
				[4] = button_2
				[5] = capCallback_3
				[6] = UserInputType
				[7] = frame_7
				[8] = color_2
				[9] = color
				[10] = label_3
			--]]
			param_33 = flag_26

			if flag_24 and flag_26 then
				MenuScroll.holding(button_2, false)

				if capCallback_3 then
					capCallback_3(false)
				end
			end

			if flag_24 then
				local v_22 = not flag_26
			end

			flag_24 = v_22

			if flag_26 then
				local v_22 = nil
			else
				local v_22 = UserInputType
			end

			UserInputType = v_22

			if flag_26 then
				local v_20 = color_2
			else
				local v_20 = color
			end

			v_22.BackgroundColor3 = v_20
			local v_20 = label_3

			if flag_26 then
				local v_22 = color_2
			else
				local v_22 = color
			end

			v_20.TextColor3 = frame_7
		end
	}
end

local function choice(param_34: userdata, param_35: string, param_36: number, stateMap, stateMapTable, param_37: string, capCallback_4: (...any) -> ...any, capCallback_5: ((...any) -> ...any)?, flag_27: boolean?) --[[ Line: 822 ]]
	--[[
	Upvalues:
		[1] = font_3
		[2] = color
		[3] = Language
		[4] = NewDots
		[5] = font_2
		[6] = t
		[7] = MenuScroll
	--]]
	local frame_8 = Instance.new("Frame")
	frame_8.Name = param_35
	frame_8.BackgroundTransparency = 1
	frame_8.Size = UDim2.fromOffset(480, 30)
	frame_8.LayoutOrder = param_36
	local label_5 = Instance.new("TextLabel")
	label_5.BackgroundTransparency = 1
	label_5.Text = ""
	label_5.TextSize = 15
	label_5.FontFace = font_3
	label_5.TextColor3 = color
	label_5.TextXAlignment = Enum.TextXAlignment.Left
	label_5.AutomaticSize = Enum.AutomaticSize.XY
	label_5.Parent = frame_8
	label_5.Position = UDim2.fromOffset(0, 6)
	Language.bind(label_5, param_35)
	local capturedVar_u_23 = "Setting." .. param_35
	local flag_28 = nil
	NewDots.bind(NewDots.afterCaption(label_5), function() --[[ Line: 660 ]]
		--[[
		Upvalues:
			[1] = NewDots
			[2] = capturedVar_u_23
			[3] = flag_28
		--]]
		local flag_29 = NewDots.isNew(capturedVar_u_23)

		if not flag_29 then
			if flag_28 == nil then
				flag_29 = false
			else
				flag_29 = NewDots.has(flag_28)
			end
		end

		return flag_29
	end)
	local Choice = Instance.new("TextButton")
	Choice.BackgroundTransparency = 1
	Choice.AutoButtonColor = false
	Choice.Size = UDim2.fromOffset(270, 30)
	Choice.Position = UDim2.fromOffset(250, 0)
	Choice.FontFace = font_2
	Choice.TextSize = 15
	Choice.TextXAlignment = Enum.TextXAlignment.Left
	Choice.TextColor3 = color
	local v_24 = table.find(stateMap, param_37) or 1
	local value_25 = math.max(v_24, 1)

	local function draw() --[[ Line: 842 ]]
		--[[
		Upvalues:
			[1] = capCallback_5
			[2] = value_25
			[3] = stateMap
			[4] = Choice
			[5] = t
			[6] = stateMapTable
		--]]
		if capCallback_5 then
			local value_26 = table.find(stateMap, capCallback_5()) or value_25
		end

		Choice.Text = t(stateMapTable[stateMap[value_25]] or stateMap[value_25])
	end

	if capCallback_5 then
		local value_27 = table.find(stateMap, capCallback_5()) or value_25
	end

	Choice.Text = t(stateMapTable[stateMap[value_25]] or stateMap[value_25])
	Language.changed(draw)

	local function step(value_28: number) --[[ Line: 850 ]]
		--[[
		Upvalues:
			[1] = MenuScroll
			[2] = NewDots
			[3] = capturedVar_u_23
			[4] = value_25
			[5] = stateMap
			[6] = capCallback_4
			[7] = capCallback_5
			[8] = Choice
			[9] = t
			[10] = stateMapTable
		--]]
		if not MenuScroll.dragged() then
			NewDots.seen(capturedVar_u_23)
			value_25 = (value_25 - 1 + value_28) % #stateMap + 1
			capCallback_4(stateMap[value_25])

			if capCallback_5 then
				local value_29 = table.find(stateMap, capCallback_5()) or value_25
			end

			Choice.Text = t(stateMapTable[stateMap[value_25]] or stateMap[value_25])
		end
	end

	Choice.Activated:Connect(function() --[[ Line: 859 ]]
		--[[
		Upvalues:
			[1] = MenuScroll
			[2] = NewDots
			[3] = capturedVar_u_23
			[4] = value_25
			[5] = stateMap
			[6] = capCallback_4
			[7] = capCallback_5
			[8] = Choice
			[9] = t
			[10] = stateMapTable
		--]]
		if not MenuScroll.dragged() then
			NewDots.seen(capturedVar_u_23)
			value_25 = (value_25 - 1 + 1) % #stateMap + 1
			capCallback_4(stateMap[value_25])

			if capCallback_5 then
				local value_30 = table.find(stateMap, capCallback_5()) or value_25
			end

			Choice.Text = t(stateMapTable[stateMap[value_25]] or stateMap[value_25])
		end
	end)

	if flag_27 then
		local Pick = Instance.new("Frame")
		Pick.Name = "Pick"
		Pick.BackgroundTransparency = 1
		Pick.Position = UDim2.fromOffset(250, 0)
		Pick.Size = UDim2.fromOffset(270, 30)
		local uiStyle = Instance.new("UIListLayout")
		uiStyle.FillDirection = Enum.FillDirection.Horizontal
		uiStyle.VerticalAlignment = Enum.VerticalAlignment.Center
		uiStyle.SortOrder = Enum.SortOrder.LayoutOrder
		uiStyle.Padding = UDim.new(0, 8)
		uiStyle.Parent = Pick

		local function arrow(param_38: string, text_5: string, param_39: number, param_40: number) --[[ Line: 875 ]]
			--[[
			Upvalues:
				[1] = font_3
				[2] = color
				[3] = MenuScroll
				[4] = NewDots
				[5] = capturedVar_u_23
				[6] = value_25
				[7] = stateMap
				[8] = capCallback_4
				[9] = capCallback_5
				[10] = Choice
				[11] = t
				[12] = stateMapTable
				[13] = Pick
			--]]
			local button_3 = Instance.new("TextButton")
			button_3.Name = param_38
			button_3.BackgroundTransparency = 1
			button_3.AutoButtonColor = false
			button_3.Size = UDim2.fromOffset(18, 30)
			button_3.FontFace = font_3
			button_3.TextSize = 20
			button_3.TextColor3 = color
			button_3.Text = text_5
			button_3.LayoutOrder = param_39
			button_3.Activated:Connect(function() --[[ Line: 886 ]]
				--[[
				Upvalues:
					[1] = param_40
					[2] = MenuScroll
					[3] = NewDots
					[4] = capturedVar_u_23
					[5] = value_25
					[6] = stateMap
					[7] = capCallback_4
					[8] = capCallback_5
					[9] = Choice
					[10] = t
					[11] = stateMapTable
				--]]
				local param_41 = param_40

				if not MenuScroll.dragged() then
					NewDots.seen(capturedVar_u_23)
					value_25 = (value_25 - 1 + param_41) % #stateMap + 1
					capCallback_4(stateMap[value_25])

					if capCallback_5 then
						local value_31 = table.find(stateMap, capCallback_5()) or value_25
					end

					Choice.Text = t(stateMapTable[stateMap[value_25]] or stateMap[value_25])
				end
			end)
			button_3.Parent = Pick
		end

		arrow("Back", "‹", 1, -1)
		arrow("Next", "›", 3, 1)
		Choice.Name = "Choice"
		Choice.LayoutOrder = 2
		Choice.AutomaticSize = Enum.AutomaticSize.X
		Choice.Size = UDim2.fromOffset(0, 30)
		Choice.Parent = Pick
		Pick.Parent = frame_8
	else
		Choice:SetAttribute("PadSpan", true)
		Choice.Parent = frame_8
	end

	frame_8.Parent = param_34
	return draw
end

local function toggle(param_42: userdata, param_43: string, param_44: number, param_45: boolean, capCallback_6: (...any) -> ...any) --[[ Line: 909 ]]
	--[[
	Upvalues:
		[1] = font_3
		[2] = color
		[3] = Language
		[4] = NewDots
		[5] = font_2
		[6] = t
		[7] = color_2
		[8] = MenuScroll
	--]]
	local frame_9 = Instance.new("Frame")
	frame_9.Name = param_43
	frame_9.BackgroundTransparency = 1
	frame_9.Size = UDim2.fromOffset(380, 30)
	frame_9.LayoutOrder = param_44
	local label_6 = Instance.new("TextLabel")
	label_6.BackgroundTransparency = 1
	label_6.Text = ""
	label_6.TextSize = 15
	label_6.FontFace = font_3
	label_6.TextColor3 = color
	label_6.TextXAlignment = Enum.TextXAlignment.Left
	label_6.AutomaticSize = Enum.AutomaticSize.XY
	label_6.Parent = frame_9
	label_6.Position = UDim2.fromOffset(0, 6)
	Language.bind(label_6, param_43)
	local capturedVar_u_25 = "Setting." .. param_43
	local flag_30 = nil
	NewDots.bind(NewDots.afterCaption(label_6), function() --[[ Line: 660 ]]
		--[[
		Upvalues:
			[1] = NewDots
			[2] = capturedVar_u_25
			[3] = flag_30
		--]]
		local flag_31 = NewDots.isNew(capturedVar_u_25)

		if not flag_31 then
			if flag_30 == nil then
				flag_31 = false
			else
				flag_31 = NewDots.has(flag_30)
			end
		end

		return flag_31
	end)
	local button_4 = Instance.new("TextButton")
	button_4.BackgroundTransparency = 1
	button_4.AutoButtonColor = false
	button_4.Size = UDim2.fromOffset(80, 30)
	button_4.Position = UDim2.fromOffset(250, 0)
	button_4.FontFace = font_2
	button_4.TextSize = 15
	button_4.TextXAlignment = Enum.TextXAlignment.Left
	local param_46 = param_45

	local function draw_2() --[[ Line: 928 ]]
		--[[
		Upvalues:
			[1] = button_4
			[2] = param_46
			[3] = t
			[4] = color
			[5] = color_2
		--]]
		if param_46 then
			local button_5 = t("ON")
		else
			local button_5 = t("OFF")
		end

		color_6.Text = button_5
		local button_5 = button_4

		if param_46 then
			local color_6 = color
		else
			local color_6 = color_2
		end

		button_5.TextColor3 = button_4
	end

	local v_26

	if param_46 then
		v_26 = t("ON")
	else
		v_26 = t("OFF")
	end

	button_4.Text = v_26
	local color_7

	if param_46 then
		color_7 = color
	else
		color_7 = color_2
	end

	button_4.TextColor3 = color_7
	Language.changed(draw_2)
	button_4.Activated:Connect(function() --[[ Line: 934 ]]
		--[[
		Upvalues:
			[1] = MenuScroll
			[2] = NewDots
			[3] = capturedVar_u_25
			[4] = param_46
			[5] = button_4
			[6] = t
			[7] = color
			[8] = color_2
			[9] = capCallback_6
		--]]
		if not MenuScroll.dragged() then
			NewDots.seen(capturedVar_u_25)
			param_46 = not param_46

			if param_46 then
				local button_6 = t("ON")
			else
				local button_6 = t("OFF")
			end

			color_8.Text = button_6
			local button_6 = button_4

			if param_46 then
				local color_8 = color
			else
				local color_8 = color_2
			end

			button_6.TextColor3 = button_4
			capCallback_6(param_46)
		end
	end)
	button_4:SetAttribute("PadSpan", true)
	button_4.Parent = frame_9
	frame_9.Parent = param_42
	return function(param_47: boolean) --[[ Line: 946 ]]
		--[[
		Upvalues:
			[1] = param_46
			[2] = button_4
			[3] = t
			[4] = color
			[5] = color_2
		--]]
		param_46 = param_47

		if param_46 then
			local button_7 = t("ON")
		else
			local button_7 = t("OFF")
		end

		color_9.Text = button_7
		local button_7 = button_4

		if param_46 then
			local color_9 = color
		else
			local color_9 = color_2
		end

		button_7.TextColor3 = button_4
	end
end

local function link(param_48: userdata, param_49: string, param_50: number, param_51: string, param_52: (...any) -> ...any, capCallback_7: (...any) -> ...any, flag_32: string?, flag_33: boolean?) --[[ Line: 960 ]]
	--[[
	Upvalues:
		[1] = font_3
		[2] = color
		[3] = Language
		[4] = NewDots
		[5] = font_2
		[6] = entryTable
		[7] = MenuScroll
	--]]
	local frame_10 = Instance.new("Frame")
	frame_10.Name = param_49
	frame_10.BackgroundTransparency = 1
	frame_10.Size = UDim2.fromOffset(480, 30)
	frame_10.LayoutOrder = param_50
	local label_7 = Instance.new("TextLabel")
	label_7.BackgroundTransparency = 1
	label_7.Text = ""
	label_7.TextSize = 15
	label_7.FontFace = font_3
	label_7.TextColor3 = color
	label_7.TextXAlignment = Enum.TextXAlignment.Left
	label_7.AutomaticSize = Enum.AutomaticSize.XY
	label_7.Parent = frame_10
	label_7.Position = UDim2.fromOffset(0, 6)
	Language.bind(label_7, param_49)
	local flag_34 = nil

	if flag_33 then
		if flag_32 then
			NewDots.bind(NewDots.afterCaption(label_7), function() --[[ Line: 974 ]]
				--[[
				Upvalues:
					[1] = NewDots
					[2] = flag_32
				--]]
				return NewDots.has(flag_32)
			end)
		end
	else
		flag_34 = "Setting." .. param_49
		NewDots.bind(NewDots.afterCaption(label_7), function() --[[ Line: 660 ]]
			--[[
			Upvalues:
				[1] = NewDots
				[2] = flag_34
				[3] = flag_32
			--]]
			local flag_35 = NewDots.isNew(flag_34)

			if not flag_35 then
				if flag_32 == nil then
					flag_35 = false
				else
					flag_35 = NewDots.has(flag_32)
				end
			end

			return flag_35
		end)
	end

	local button_8 = Instance.new("TextButton")
	button_8.BackgroundTransparency = 1
	button_8.AutoButtonColor = false
	button_8.Size = UDim2.fromOffset(270, 30)
	button_8.Position = UDim2.fromOffset(250, 0)
	button_8.FontFace = font_2
	button_8.TextSize = 15
	button_8.TextXAlignment = Enum.TextXAlignment.Left
	button_8.TextColor3 = color

	local function draw_3() --[[ Line: 987 ]]
		--[[
		Upvalues:
			[1] = button_8
			[2] = param_52
		--]]
		button_8.Text = param_52() .. "  ›"
	end

	button_8.Text = param_52() .. "  ›"
	Language.changed(draw_3)
	entryTable[param_51] = entryTable[param_51] or {}
	table.insert(entryTable[param_51], draw_3)
	button_8.Activated:Connect(function() --[[ Line: 994 ]]
		--[[
		Upvalues:
			[1] = MenuScroll
			[2] = flag_34
			[3] = NewDots
			[4] = capCallback_7
		--]]
		if not MenuScroll.dragged() then
			if flag_34 then
				NewDots.seen(flag_34)
			end

			capCallback_7()
		end
	end)
	button_8:SetAttribute("PadSpan", true)
	button_8.Parent = frame_10
	frame_10.Parent = param_48
	return draw_3
end

local function onPaper(param_53: userdata) --[[ Line: 1011 ]]
	--[[
	Upvalues:
		[1] = color
	--]]
	return param_53:Lerp(color, 0.4)
end

local function buildYou(param_54: userdata) --[[ Line: 1017 ]]
	--[[
	Upvalues:
		[1] = color
		[2] = font_2
		[3] = font_3
		[4] = ScreenScale
		[5] = color_2
		[6] = state_table
	--]]
	local You = Instance.new("Frame")
	You.Name = "You"
	You.BackgroundTransparency = 1
	You.AutomaticSize = Enum.AutomaticSize.Y
	You.Size = UDim2.fromOffset(300, 0)
	You.LayoutOrder = 13
	You.Visible = false
	local uiStyle_2 = Instance.new("UIPadding")
	uiStyle_2.PaddingTop = UDim.new(0, 12)
	uiStyle_2.Parent = You
	local uiStyle_3 = Instance.new("UIListLayout")
	uiStyle_3.Padding = UDim.new(0, 8)
	uiStyle_3.SortOrder = Enum.SortOrder.LayoutOrder
	uiStyle_3.Parent = You
	local uDim2 = UDim2.new()
	local frame_11 = Instance.new("Frame")
	frame_11.BackgroundColor3 = color
	frame_11.BorderSizePixel = 0
	frame_11.Size = UDim2.fromOffset(140, 1)
	frame_11.Position = uDim2
	frame_11.Parent = You
	frame_11.LayoutOrder = 1

	local function wrapped(param_55: number, param_56: userdata, textColor_3: userdata, param_57: number) --[[ Line: 1033 ]]
		--[[
		Upvalues:
			[1] = You
		--]]
		local label_8 = Instance.new("TextLabel")
		label_8.BackgroundTransparency = 1
		label_8.Text = ""
		label_8.TextSize = param_55
		label_8.FontFace = param_56
		label_8.TextColor3 = textColor_3
		label_8.TextXAlignment = Enum.TextXAlignment.Left
		label_8.AutomaticSize = Enum.AutomaticSize.XY
		label_8.Parent = You
		label_8.AutomaticSize = Enum.AutomaticSize.Y
		label_8.Size = UDim2.fromOffset(300, 0)
		label_8.TextWrapped = true
		label_8.LayoutOrder = param_57
		return label_8
	end

	local label_9 = Instance.new("TextLabel")
	label_9.BackgroundTransparency = 1
	label_9.Text = ""
	label_9.TextSize = 22
	label_9.FontFace = font_2
	label_9.TextColor3 = color
	label_9.TextXAlignment = Enum.TextXAlignment.Left
	label_9.AutomaticSize = Enum.AutomaticSize.XY
	label_9.Parent = You
	label_9.AutomaticSize = Enum.AutomaticSize.Y
	label_9.Size = UDim2.fromOffset(300, 0)
	label_9.TextWrapped = true
	label_9.LayoutOrder = 2
	local Rarity = Instance.new("TextLabel")
	Rarity.BackgroundTransparency = 1
	Rarity.Text = ""
	Rarity.TextSize = 14
	Rarity.FontFace = font_3
	Rarity.TextColor3 = color
	Rarity.TextXAlignment = Enum.TextXAlignment.Left
	Rarity.AutomaticSize = Enum.AutomaticSize.XY
	Rarity.Parent = label_9
	Rarity.Name = "Rarity"
	Rarity.AutomaticSize = Enum.AutomaticSize.None
	Rarity.AnchorPoint = Vector2.new(0, 1)
	Rarity.Position = UDim2.new(0, 0, 1, -2)
	Rarity.Size = UDim2.fromOffset(160, 20)
	Rarity.TextXAlignment = Enum.TextXAlignment.Left
	Rarity.TextYAlignment = Enum.TextYAlignment.Bottom
	label_9:GetPropertyChangedSignal("TextColor3"):Connect(function() --[[ Line: 1053 ]]
		--[[
		Upvalues:
			[1] = Rarity
			[2] = label_9
		--]]
		Rarity.TextColor3 = label_9.TextColor3
	end)
	ScreenScale.follow(label_9, Rarity, 10)
	local label_10 = Instance.new("TextLabel")
	label_10.BackgroundTransparency = 1
	label_10.Text = ""
	label_10.TextSize = 14
	label_10.FontFace = font_2
	label_10.TextColor3 = color_2
	label_10.TextXAlignment = Enum.TextXAlignment.Left
	label_10.AutomaticSize = Enum.AutomaticSize.XY
	label_10.Parent = You
	label_10.AutomaticSize = Enum.AutomaticSize.Y
	label_10.Size = UDim2.fromOffset(300, 0)
	label_10.TextWrapped = true
	label_10.LayoutOrder = 3
	You.Parent = param_54
	state_table = {
		["WaitForChild"] = nil,
		["Text"] = nil,
		["SelectionGained"] = nil,
		["X"] = nil,
		["Block"] = You,
		["Name"] = label_9,
		["Rarity"] = Rarity,
		["Boosts"] = label_10
	}
end

local function refreshYou() --[[ Line: 1064 ]]
	--[[
	Upvalues:
		[1] = state_table
		[2] = localPlayer
		[3] = Names
		[4] = UIState
		[5] = color
		[6] = Lang
		[7] = t
	--]]
	if state_table == nil then
		return
	else
		local Family = localPlayer:GetAttribute("Family")
		local v_27 = localPlayer:GetAttribute("Given")
		local Boosts

		if type(Family) == "string" then
			Boosts = Names.get(Family)
		else
			Boosts = nil
		end

		local Block = Boosts_2.Block
		local v_28 = UIState.Playing

		if v_28 then
			local v_29 = Boosts ~= nil
		end

		Block.Visible = v_28

		if Boosts ~= nil then
			Boosts_2.Name.TextColor3 = Names.colourOf(Family):Lerp(color, 0.4)
			v_28 = Boosts_2.Name

			if type(v_27) ~= "string" then
				v_27 = nil
			end

			v_28.Text = Names.full(Family, v_27)
			Boosts_2.Rarity.Text = "·  " .. Lang.upper(t(Boosts.Rarity))
			v_28 = Names.boosts(Family)
			Family = {}

			for index_9, entry_6 in Boosts.Boosts do
				v_27 = {
					["line"] = nil,
					["TweenInfo"] = nil
				}
				local v_30 = (v_28[entry_6] or 0) * 100 + 0.5
				v_27.amount = math.floor(v_30)
				v_27.stat = t(Names.STATS[entry_6].Label)
				table.insert(Family, t("+{amount}% {stat}", v_27))
			end

			v_28 = Boosts_2.Boosts

			if #Family > 0 then
				local Boosts_2 = table.concat(Family, "  ·  ")
			else
				local Boosts_2 = t("No boosts: a common name.")
			end

			v_28.Text = Boosts_2
		end
	end
end

local function hasCharacter() --[[ Line: 1094 ]]
	--[[
	Upvalues:
		[1] = localPlayer
	--]]
	local Family_2 = localPlayer:GetAttribute("Family")
	local flag_36

	if type(Family_2) == "string" then
		flag_36 = Family_2 ~= ""
	else
		flag_36 = false
	end

	return flag_36
end

local function openShop() --[[ Line: 1099 ]]
	--[[
	Upvalues:
		[1] = Shop
		[2] = localPlayer
		[3] = UIState
		[4] = KatanaMenu
		[5] = show
	--]]
	if not Shop.isOpen() then
		local Family_3 = localPlayer:GetAttribute("Family")
		local flag_37

		if type(Family_3) == "string" then
			flag_37 = Family_3 ~= ""
		else
			flag_37 = false
		end

		if flag_37 then
			task.spawn(function() --[[ Line: 1103 ]]
				--[[
				Upvalues:
					[1] = Shop
					[2] = UIState
					[3] = KatanaMenu
					[4] = show
				--]]
				Shop.open(function() --[[ Line: 1104 ]]
					--[[
					Upvalues:
						[1] = UIState
						[2] = KatanaMenu
						[3] = show
					--]]
					if UIState.MenuOpen then
						KatanaMenu.Enabled = true
						show("Main")
					end
				end, function() --[[ Line: 1109 ]]
					--[[
					Upvalues:
						[1] = KatanaMenu
					--]]
					KatanaMenu.Enabled = false
				end)
			end)
			return
		end
	end
end

local function refreshShopButton() --[[ Line: 1119 ]]
	--[[
	Upvalues:
		[1] = flag_12
		[2] = localPlayer
		[3] = NewDots
		[4] = color
		[5] = color_2
	--]]
	if flag_12 ~= nil then
		local v_31 = localPlayer:GetAttribute("Family")
		local flag_38

		if type(v_31) == "string" then
			flag_38 = v_31 ~= ""
		else
			flag_38 = false
		end

		NewDots.refresh()
		color_10:SetAttribute("Off", not flag_38 and true or nil)
		color_10:SetAttribute("Quiet", not flag_38 and true or nil)
		v_31 = color_10:FindFirstChild("Caption")

		if v_31 then
			if flag_38 then
				local color_10 = color
			else
				local color_10 = color_2
			end

			v_31.TextColor3 = color_10
			v_31.TextTransparency = flag_38 and 0 or 0.5
		end
	end
end

local function peaceClock(param_58: number) --[[ Line: 1141 ]]
	local v_32 = math.ceil(param_58)
	local value_32 = math.max(0, v_32)
	return string.format("%d:%02d", value_32 // 60, value_32 % 60)
end

local function refreshPeace() --[[ Line: 1146 ]]
	--[[
	Upvalues:
		[1] = flag_5
		[2] = text
		[3] = UIState
		[4] = localPlayer
		[5] = t
		[6] = mark
		[7] = flag_6
		[8] = Language
		[9] = flag_7
		[10] = color_2
		[11] = color
	--]]
	if flag_5 ~= nil and text ~= nil then
		color_11.Visible = UIState.Playing
		local value_33 = workspace:GetServerTimeNow()
		local flag_39 = localPlayer:GetAttribute("Peaceful") == true
		local PvPAt = localPlayer:GetAttribute("PvPAt")
		local PeaceOnAt = localPlayer:GetAttribute("PeaceOnAt")
		local text_6 = ""
		local v_33, v_34, value_34

		if flag_39 and type(PvPAt) == "number" then
			v_34 = {
				["Parent"] = nil
			}
			value_34 = PvPAt - value_33
			PvPAt = math.ceil(value_34)
			value_34 = math.max(0, PvPAt)
			v_34.time = string.format("%d:%02d", value_34 // 60, value_34 % 60)
			text_6 = t("PVP IN {time}", v_34)
		elseif not flag_39 and (type(PeaceOnAt) == "number" and value_33 < PeaceOnAt) then
			v_33 = {
				["Parent"] = nil
			}
			value_34 = PeaceOnAt - value_33
			PeaceOnAt = math.ceil(value_34)
			value_34 = math.max(0, PeaceOnAt)
			v_33.time = string.format("%d:%02d", value_34 // 60, value_34 % 60)
			text_6 = t("PEACEFUL IN {time}", v_33)
		end

		if Caption_2.Text ~= text_6 then
			Caption_2.Text = text_6
		end

		local Caption_2 = color_11:FindFirstChild("Caption")

		if flag_39 then
			flag_39 = mark("PEACEFUL")
		else
			flag_39 = mark("PVP: ON")
		end

		if Caption_2 and flag_39 ~= flag_6 then
			flag_6 = flag_39
			Language.bind(Caption_2, flag_39)
		end

		flag_39 = text_6 ~= ""

		if Caption_2 and flag_39 ~= flag_7 then
			flag_7 = flag_39
			color_11:SetAttribute("Off", flag_39 and true or nil)
			color_11:SetAttribute("Quiet", flag_39 and true or nil)

			if flag_39 then
				local color_11 = color_2
			else
				local color_11 = color
			end

			Caption_2.TextColor3 = color_11
			Caption_2.TextTransparency = flag_39 and 0.5 or 0
		end
	end
end

local function pressPeace() --[[ Line: 1182 ]]
	--[[
	Upvalues:
		[1] = flag_5
		[2] = UIState
		[3] = ReplicatedStorage
		[4] = localPlayer
	--]]
	local v_35 = flag_5

	if v_35 ~= nil and (UIState.Playing and not v_35:GetAttribute("Off")) then
		v_35 = ReplicatedStorage:FindFirstChild("Remotes")

		if v_35 then
			v_35 = v_35:FindFirstChild("Peace")
		end

		if v_35 and v_35:IsA("RemoteEvent") then
			v_35:FireServer(localPlayer:GetAttribute("Peaceful") ~= true)
		end
	end
end

local function refreshCommunity() --[[ Line: 1195 ]]
	--[[
	Upvalues:
		[1] = flag_13
		[2] = Id
		[3] = IsInGroup
	--]]
	if flag_13 then
		local flag_40 = flag_13
		local flag_41

		if Id == 0 then
			flag_41 = false
		else
			flag_41 = not IsInGroup
		end

		flag_40.Visible = flag_41
	end
end

local function checkMember() --[[ Line: 1202 ]]
	--[[
	Upvalues:
		[1] = Id
		[2] = localPlayer
		[3] = IsInGroup
		[4] = flag_13
	--]]
	if Id ~= 0 then
		local function v_36() --[[ Line: 1206 ]]
			--[[
			Upvalues:
				[1] = localPlayer
				[2] = Id
			--]]
			return localPlayer:IsInGroupAsync(Id)
		end

		local IsInGroup_2, v_37 = pcall(v_36)

		if not IsInGroup_2 then
			IsInGroup_2, v_37 = pcall(localPlayer.IsInGroup, localPlayer, Id)
		end

		if IsInGroup_2 then
			IsInGroup_2 = v_37 == true
		end

		IsInGroup = IsInGroup_2

		if flag_13 then
			local flag_42 = flag_13
			local flag_43

			if Id == 0 then
				flag_43 = false
			else
				flag_43 = not IsInGroup
			end

			flag_42.Visible = flag_43
		end
	end
end

local function promptJoin() --[[ Line: 1217 ]]
	--[[
	Upvalues:
		[1] = Id
		[2] = GroupService
		[3] = IsInGroup
		[4] = flag_13
		[5] = ReplicatedStorage
	--]]
	if Id ~= 0 then
		task.spawn(function() --[[ Line: 1221 ]]
			--[[
			Upvalues:
				[1] = GroupService
				[2] = Id
				[3] = IsInGroup
				[4] = flag_13
				[5] = ReplicatedStorage
			--]]
			local PromptJoinAsync, v_38 = pcall(GroupService.PromptJoinAsync, GroupService, Id)

			if PromptJoinAsync and (v_38 == Enum.GroupMembershipStatus.Joined or v_38 == Enum.GroupMembershipStatus.AlreadyMember) then
				IsInGroup = true

				if flag_13 then
					local v_40 = flag_13

					if Id == 0 then
						local flag_44 = false
					else
						local flag_44 = not IsInGroup
					end

					v_40.Visible = flag_44
				end

				local v_40 = ReplicatedStorage:FindFirstChild("Remotes")

				if v_40 then
					v_40 = ReplicatedStorage.Remotes:FindFirstChild("Community")
				end

				if v_40 and v_40:IsA("RemoteEvent") then
					v_40:FireServer("Joined")
					return
				end
			elseif not PromptJoinAsync then
				warn("Menu: the community\'s join prompt failed: " .. tostring(v_38))
			end
		end)
	end
end

local function setOpen_2(flag_45: boolean) --[[ Line: 1237 ]]
	--[[
	Upvalues:
		[1] = collectionState
		[2] = UIState
		[3] = KatanaMenu
		[4] = Shop
		[5] = reportSettings
		[6] = SettingsSave
		[7] = CameraViews
		[8] = flag_2
		[9] = flag_3
		[10] = flag_9
		[11] = SHAMISEN
		[12] = ShamisenPage
		[13] = flag_10
		[14] = flag_11
		[15] = Advent
		[16] = flag_4
		[17] = localPlayer
		[18] = param_4
		[19] = DuelRules
		[20] = Language
		[21] = mark
		[22] = refreshYou
		[23] = refreshShopButton
		[24] = flag_13
		[25] = Id
		[26] = IsInGroup
		[27] = refreshPeace
		[28] = flag_12
		[29] = show
		[30] = Bleed
		[31] = TweenService
	--]]
	for index_10, collection_8 in collectionState do
		collection_8.Leave()
	end

	UIState.MenuOpen = flag_45
	KatanaMenu.Enabled = flag_45

	if not flag_45 and Shop.isOpen() then
		task.spawn(Shop.close, true)
	end

	if not flag_45 then
		reportSettings()
		SettingsSave.flush()
		CameraViews.save()
	end

	if flag_45 then
		if flag_2 then
			flag_2.Visible = not UIState.Playing
		end

		if flag_3 then
			flag_3.Visible = UIState.Playing
		end

		if flag_9 then
			flag_9.Visible = UIState.Playing
		end

		local SHAMISEN_2

		if SHAMISEN then
			SHAMISEN_2 = SHAMISEN
			local Playing = UIState.Playing

			if Playing then
				Playing = ShamisenPage.owned()
			end

			SHAMISEN_2.Visible = Playing
			ShamisenPage.refresh()
		end

		if flag_10 then
			flag_10.Visible = not UIState.Playing
		end

		if flag_11 then
			flag_11.Visible = Advent.shown() ~= nil
		end

		local v_41

		if flag_4 then
			SHAMISEN_2 = localPlayer:GetAttribute("Duel") ~= nil and true or localPlayer:GetAttribute("DuelQueued") == true
			v_41 = UIState.Playing

			if v_41 then
				if param_4 == nil then
					local flag_46 = false
				else
					local QueueOpen = DuelRules.QueueOpen or SHAMISEN_2
				end
			end

			Playing.Visible = v_41
			v_41 = Playing:FindFirstChild("Caption")

			if v_41 then
				if localPlayer:GetAttribute("Duel") == nil then
					if localPlayer:GetAttribute("DuelQueued") == true then
						SHAMISEN_2 = mark("LEAVE 1V1 QUEUE")
					else
						SHAMISEN_2 = mark("1V1 QUEUE")
					end
				else
					SHAMISEN_2 = mark("FORFEIT 1V1")
				end

				Language.bind(v_41, SHAMISEN_2)
			end
		end

		refreshYou()
		refreshShopButton()

		if flag_13 then
			v_41 = flag_13

			if Id == 0 then
				local Playing = false
			else
				local Playing = not IsInGroup
			end

			v_41.Visible = Playing
		end

		refreshPeace()

		if flag_12 then
			flag_12.Visible = not UIState.Playing
		end

		show("Main")
		Bleed.BackgroundTransparency = 1
		TweenService:Create(Bleed, TweenInfo.new(0.25), {
			["leave"] = 0.06
		}):Play()
	end
end

local function onBeforePlay(self: (...any) -> ...any) --[[ Line: 1300 ]]
	--[[
	Upvalues:
		[1] = param_2
	--]]
	param_2 = self
end
spawnInArenaTable.onBeforePlay = onBeforePlay

local function onDojo(self_2: (...any) -> ...any) --[[ Line: 1305 ]]
	--[[
	Upvalues:
		[1] = param_3
	--]]
	param_3 = self_2
end
spawnInArenaTable.onDojo = onDojo

local function onMoveButtons(self_3: (...any) -> ...any) --[[ Line: 1311 ]]
	--[[
	Upvalues:
		[1] = param_6
	--]]
	param_6 = self_3
end
spawnInArenaTable.onMoveButtons = onMoveButtons

local function onDuel(self_4: (...any) -> ...any) --[[ Line: 1317 ]]
	--[[
	Upvalues:
		[1] = param_4
	--]]
	param_4 = self_4
end
spawnInArenaTable.onDuel = onDuel

local function onCharacter(self_5: (...any) -> ...any) --[[ Line: 1322 ]]
	--[[
	Upvalues:
		[1] = param_5
		[2] = flag_8
	--]]
	param_5 = self_5

	if flag_8 then
		flag_8.Visible = true
	end
end
spawnInArenaTable.onCharacter = onCharacter

local function stopMusic(self_6: number) --[[ Line: 1330 ]]
	--[[
	Upvalues:
		[1] = MenuMusic
		[2] = TweenService
	--]]
	if MenuMusic then
		MenuMusic = nil
		local Completed = TweenService:Create(v_1, TweenInfo.new(self_6), {
			["TextLabel"] = 0
		})
		Completed.Completed:Once(function() --[[ Line: 1335 ]]
			--[[
			Upvalues:
				[1] = v_1
			--]]
			v_1:Destroy()
		end)
		Completed:Play()
	end
end
spawnInArenaTable.stopMusic = stopMusic

local function setOpen(self_7: boolean) --[[ Line: 1343 ]]
	--[[
	Upvalues:
		[1] = setOpen_2
	--]]
	setOpen_2(self_7)
end
spawnInArenaTable.setOpen = setOpen

local function pressPlay(flag_47: boolean?) --[[ Line: 1347 ]]
	--[[
	Upvalues:
		[1] = UIState
		[2] = param_2
		[3] = collectionState
		[4] = KatanaMenu
		[5] = Shop
		[6] = reportSettings
		[7] = SettingsSave
		[8] = CameraViews
		[9] = spawnInArenaTable
	--]]
	if UIState.Playing or not param_2 or not param_2(flag_47 == true) then
		spawnInArenaTable.play(flag_47)
	else
		for index_11, collection_9 in collectionState do
			collection_9.Leave()
		end

		UIState.MenuOpen = false
		KatanaMenu.Enabled = false

		if Shop.isOpen() then
			task.spawn(Shop.close, true)
		end

		reportSettings()
		SettingsSave.flush()
		CameraViews.save()
	end
end

local function pressDojo() --[[ Line: 1356 ]]
	--[[
	Upvalues:
		[1] = UIState
		[2] = param_2
		[3] = collectionState
		[4] = KatanaMenu
		[5] = Shop
		[6] = reportSettings
		[7] = SettingsSave
		[8] = CameraViews
		[9] = spawnInArenaTable
	--]]
	if not UIState.Playing then
		if not UIState.Playing and (param_2 and param_2(true)) then
			for index_12, collection_10 in collectionState do
				collection_10.Leave()
			end

			UIState.MenuOpen = false
			KatanaMenu.Enabled = false

			if Shop.isOpen() then
				task.spawn(Shop.close, true)
			end

			reportSettings()
			SettingsSave.flush()
			CameraViews.save()
			return
		end

		spawnInArenaTable.play(true)
	end
end

local function startMusic() --[[ Line: 1363 ]]
	--[[
	Upvalues:
		[1] = Sounds
		[2] = MenuMusic
		[3] = UIState
		[4] = SoundService
	--]]
	if Sounds.MenuMusic ~= 0 and MenuMusic == nil then
		local MenuMusic_2 = Instance.new("Sound")
		MenuMusic_2.Name = "MenuMusic"
		MenuMusic_2.SoundId = "rbxassetid://" .. Sounds.MenuMusic
		MenuMusic_2.Looped = true
		MenuMusic_2.Volume = Sounds.MenuMusicVolume
		MenuMusic_2.SoundGroup = UIState.musicGroup()
		MenuMusic_2.Parent = SoundService
		MenuMusic_2:Play()
		MenuMusic = MenuMusic_2
	end
end

local function toTitle() --[[ Line: 1381 ]]
	--[[
	Upvalues:
		[1] = UIState
		[2] = Play
		[3] = ReplicatedStorage
		[4] = Language
		[5] = capturedVar_u_1
		[6] = flag_8
		[7] = param_5
		[8] = startMusic
		[9] = setOpen_2
	--]]
	if UIState.Playing then
		UIState.Playing = false
		task.spawn(function() --[[ Line: 1386 ]]
			--[[
			Upvalues:
				[1] = Play
				[2] = ReplicatedStorage
			--]]
			(Play or ReplicatedStorage:WaitForChild("Remotes"):WaitForChild("Play")):FireServer("Title")
		end)
		Language.bind(capturedVar_u_1:FindFirstChild("Caption"), "PLAY")

		if flag_8 then
			flag_8.Visible = param_5 ~= nil
		end

		startMusic()
		setOpen_2(true)
	end
end
spawnInArenaTable.toTitle = toTitle

local function refreshMainMenu() --[[ Line: 1403 ]]
	--[[
	Upvalues:
		[1] = flag_3
		[2] = localPlayer
		[3] = color
		[4] = font_2
		[5] = color_2
		[6] = t
	--]]
	local flag_48 = flag_3
	local v_42

	if flag_48 then
		v_42 = flag_48:FindFirstChild("Caption")
	else
		v_42 = flag_48
	end

	if flag_48 == nil or v_42 == nil then
		return
	else
		local v_43 = localPlayer:GetAttribute("MainMenuCooldownUntil")
		local flag_49 = (type(v_43) ~= "number" or localPlayer:GetAttribute("InDojo") == true) and 0 or v_43 - workspace:GetServerTimeNow()
		v_43 = v_42:FindFirstChild("TimeLeft")

		if flag_49 <= 0 then
			if flag_48:GetAttribute("Off") then
				flag_48:SetAttribute("Off", nil)
				flag_48:SetAttribute("Quiet", nil)
				v_42.TextColor3 = color
				v_42.TextTransparency = 0

				if v_43 then
					v_43.Text = ""
				end
			end
		else
			if v_43 == nil then
				v_43 = Instance.new("TextLabel")
				v_43.BackgroundTransparency = 1
				v_43.Text = ""
				v_43.TextSize = 14
				v_43.FontFace = font_2
				v_43.TextColor3 = color_2
				v_43.TextXAlignment = Enum.TextXAlignment.Left
				v_43.AutomaticSize = Enum.AutomaticSize.XY
				v_43.Parent = v_42
				v_43.Name = "TimeLeft"
				v_43.AnchorPoint = Vector2.new(0, 0.5)
				v_43.Position = UDim2.new(1, 10, 0.5, 0)
			end

			local v_44 = {
				["SelectionLost"] = nil
			}
			local v_45 = math.ceil(flag_49)
			local value_35 = math.max(0, v_45)
			v_44.time = string.format("%d:%02d", value_35 // 60, value_35 % 60)
			value_35 = t("COOLDOWN {time}", v_44)

			if v_43.Text ~= value_35 then
				v_43.Text = value_35
			end

			if not flag_48:GetAttribute("Off") then
				flag_48:SetAttribute("Off", true)
				flag_48:SetAttribute("Quiet", true)
				v_42.TextColor3 = color_2
				v_42.TextTransparency = 0.5
			end
		end
	end
end

local function pressMainMenu() --[[ Line: 1443 ]]
	--[[
	Upvalues:
		[1] = refreshMainMenu
		[2] = UIState
		[3] = flag_3
		[4] = spawnInArenaTable
	--]]
	refreshMainMenu()

	if UIState.Playing and not (flag_3 and flag_3:GetAttribute("Off")) then
		spawnInArenaTable.toTitle()
	end
end

local function play(self_8: boolean?) --[[ Line: 1453 ]]
	--[[
	Upvalues:
		[1] = UIState
		[2] = spawnInArenaTable
		[3] = flag_8
		[4] = param_3
		[5] = Language
		[6] = capturedVar_u_1
		[7] = mark
		[8] = collectionState
		[9] = KatanaMenu
		[10] = Shop
		[11] = reportSettings
		[12] = SettingsSave
		[13] = CameraViews
	--]]
	if not UIState.Playing then
		UIState.Playing = true
		spawnInArenaTable.stopMusic(2)

		if flag_8 then
			flag_8.Visible = false
		end

		if self_8 and param_3 then
			param_3("Start")
		else
			spawnInArenaTable.spawnInArena()
		end

		Language.bind(capturedVar_u_1:FindFirstChild("Caption"), mark("RESUME"))
	end

	for index_13, collection_11 in collectionState do
		collection_11.Leave()
	end

	UIState.MenuOpen = false
	KatanaMenu.Enabled = false

	if Shop.isOpen() then
		task.spawn(Shop.close, true)
	end

	reportSettings()
	SettingsSave.flush()
	CameraViews.save()
end
spawnInArenaTable.play = play

local function spawnInArena() --[[ Line: 1472 ]]
	--[[
	Upvalues:
		[1] = Play
		[2] = ReplicatedStorage
	--]]
	task.spawn(function() --[[ Line: 1473 ]]
		--[[
		Upvalues:
			[1] = Play
			[2] = ReplicatedStorage
		--]]
		(Play or ReplicatedStorage:WaitForChild("Remotes"):WaitForChild("Play")):FireServer()
	end)
end
spawnInArenaTable.spawnInArena = spawnInArena

local function isOpen() --[[ Line: 1479 ]]
	--[[
	Upvalues:
		[1] = UIState
	--]]
	return UIState.MenuOpen
end
spawnInArenaTable.isOpen = isOpen

local function back() --[[ Line: 1486 ]]
	--[[
	Upvalues:
		[1] = Keybinds
		[2] = UIState
		[3] = ShamisenTable
		[4] = flag
		[5] = collectionData
		[6] = spawnInArenaTable
	--]]
	if Keybinds.isCapturing() then
		return false
	end

	if UIState.Playing and not UIState.MenuOpen then
		return false
	end

	local Visible = ShamisenTable[flag]

	if Visible and Visible.Visible then
		for index_14, collection_12 in collectionData do
			if index_14 ~= Visible and not index_14:IsDescendantOf(Visible) then
				continue
			end

			collection_12()
			return true
		end
	end

	if not UIState.MenuOpen or (not UIState.Playing or flag ~= "Main") then
		return false
	end

	spawnInArenaTable.setOpen(false)
	return true
end
spawnInArenaTable.back = back

local function update(self_9: number) --[[ Line: 1511 ]]
	--[[
	Upvalues:
		[1] = UIState
		[2] = param
		[3] = amount_2
		[4] = Panel
		[5] = flag
		[6] = UserInputService
		[7] = refreshPeace
		[8] = refreshMainMenu
		[9] = Shop
		[10] = amount
	--]]
	local param_59 = not UIState.MenuOpen or param or os.clock() < amount_2
	local v_46, camera

	if param_59 ~= UIState.ChatPreview then
		UIState.ChatPreview = param_59

		if Panel then
			v_46 = Panel
			camera = not param_59

			if camera then
				camera = flag ~= "Map"
			end

			v_46.Visible = camera
		end
	end

	if UIState.MenuOpen then
		UserInputService.MouseBehavior = Enum.MouseBehavior.Default
		UIState.ShowCursor = true
		refreshPeace()
		refreshMainMenu()

		if not (UIState.Playing or Shop.isOpen()) then
			amount = amount + self_9 * 0.035
			camera = workspace.CurrentCamera
			camera.CameraType = Enum.CameraType.Scriptable
			v_46 = amount
			local v_47 = math.cos(v_46) * 92
			v_46 = amount
			local v_48 = math.sin(v_46) * 92
			v_46 = Vector3.new(v_47, 17, v_48)
			camera.CFrame = CFrame.lookAt(v_46, Vector3.new(0, 5, 0))
		end
	else
		param = false
	end
end
spawnInArenaTable.update = update

local function ownsCamera() --[[ Line: 1541 ]]
	--[[
	Upvalues:
		[1] = UIState
		[2] = Shop
	--]]
	local flag_50 = UIState.MenuOpen and not UIState.Playing

	if flag_50 then
		flag_50 = not Shop.isOpen()
	end

	return flag_50
end
spawnInArenaTable.ownsCamera = ownsCamera

local function start() --[[ Line: 1545 ]]
	--[[
	Upvalues:
		[1] = KatanaMenu
		[2] = ScreenScale
		[3] = Panel
		[4] = Bleed
		[5] = color_3
		[6] = PaddingTop
		[7] = GuiService
		[8] = fitLists
		[9] = Title
		[10] = japanese
		[11] = color
		[12] = color_2
		[13] = font
		[14] = font_2
		[15] = Version
		[16] = MenuScroll
		[17] = collection_2
		[18] = capturedVar_u_1
		[19] = item
		[20] = mark
		[21] = UIState
		[22] = param_2
		[23] = collectionState
		[24] = Shop
		[25] = reportSettings
		[26] = SettingsSave
		[27] = CameraViews
		[28] = spawnInArenaTable
		[29] = flag_5
		[30] = pressPeace
		[31] = text
		[32] = refreshPeace
		[33] = flag_2
		[34] = pressDojo
		[35] = flag_3
		[36] = pressMainMenu
		[37] = flag_4
		[38] = param_4
		[39] = flag_8
		[40] = param_5
		[41] = flag_9
		[42] = show
		[43] = NewDots
		[44] = hasCharacter
		[45] = color_5
		[46] = Quests
		[47] = localPlayer
		[48] = flag_11
		[49] = Advent
		[50] = Shamisen
		[51] = SHAMISEN
		[52] = ShamisenPage
		[53] = ShamisenTable
		[54] = flag_12
		[55] = refreshShopButton
		[56] = flag_13
		[57] = promptJoin
		[58] = Language
		[59] = Economy
		[60] = Community
		[61] = Id
		[62] = IsInGroup
		[63] = checkMember
		[64] = flag_10
		[65] = buildYou
		[66] = refreshYou
		[67] = font_3
		[68] = line
		[69] = Map
		[70] = subpage
		[71] = Codes
		[72] = color_4
		[73] = Items
		[74] = choice
		[75] = toggle
		[76] = text_3
		[77] = TextService
		[78] = InputMode
		[79] = t
		[80] = Lang
		[81] = Keybinds
		[82] = Controls
		[83] = HipSwap
		[84] = TweenService
		[85] = collection
		[86] = collectionTable
		[87] = param_6
		[88] = setOpen_2
		[89] = UserInputService
		[90] = SavedSettings
		[91] = SwordConfig
		[92] = link
		[93] = GraphicsLevels
		[94] = ReplicatedStorage
		[95] = ConfirmBox
		[96] = NameStyle
		[97] = flag_14
		[98] = slider
		[99] = HideUI
		[100] = param
		[101] = amount_2
		[102] = PlayerNames
		[103] = AimDotPage
		[104] = rowDot
		[105] = CameraSeats
		[106] = entryTable
		[107] = entry
		[108] = startMusic
		[109] = Play
		[110] = Stats
		[111] = settleHovers
		[112] = RunService
		[113] = refreshMainMenu
	--]]
	KatanaMenu = Instance.new("ScreenGui")
	KatanaMenu.Name = "KatanaMenu"
	KatanaMenu.ResetOnSpawn = false
	KatanaMenu.IgnoreGuiInset = true
	KatanaMenu.ClipToDeviceSafeArea = false
	KatanaMenu.DisplayOrder = 10
	KatanaMenu.ZIndexBehavior = Enum.ZIndexBehavior.Sibling
	ScreenScale.apply(KatanaMenu)
	Panel = Instance.new("Frame")
	Panel.Name = "Panel"
	Panel.BackgroundTransparency = 1
	Panel.BorderSizePixel = 0
	Panel.Size = UDim2.new(0, 620, 1, 0)
	Bleed = Instance.new("Frame")
	Bleed.Name = "Bleed"
	Bleed.BackgroundColor3 = color_3
	Bleed.BackgroundTransparency = 0.06
	Bleed.BorderSizePixel = 0
	Bleed.ZIndex = 0
	Bleed.Position = UDim2.fromOffset(-300, -300)
	Bleed.Size = UDim2.new(1, 300, 1, 600)
	local uiStyle_4 = Instance.new("UIGradient")
	uiStyle_4.Transparency = NumberSequence.new({
		NumberSequenceKeypoint.new(0, 0),
		NumberSequenceKeypoint.new(0.32608695652173914, 0),
		NumberSequenceKeypoint.new(0.7439130434782608, 0.15),
		NumberSequenceKeypoint.new(1, 1)
	})
	uiStyle_4.Parent = Bleed
	Bleed.Parent = Panel
	local uiStyle_5 = Instance.new("UIPadding")
	uiStyle_5.Parent = Panel
	PaddingTop = uiStyle_5

	local function clearTopBar() --[[ Line: 1590 ]]
		--[[
		Upvalues:
			[1] = GuiService
			[2] = uiStyle_5
			[3] = ScreenScale
			[4] = fitLists
		--]]
		local Y = GuiService:GetGuiInset().Y
		local value_36 = math.max(Y, GuiService.TopbarInset.Max.Y)
		local uiStyle_6 = uiStyle_5
		local v_49 = (value_36 + 6) / ScreenScale.get() - 64
		value_36 = math.ceil(v_49)
		uiStyle_6.PaddingTop = UDim.new(0, (math.max(0, value_36)))
		fitLists()
	end

	ScreenScale.changed(clearTopBar)
	GuiService:GetPropertyChangedSignal("TopbarInset"):Connect(clearTopBar)
	Panel:GetPropertyChangedSignal("AbsoluteSize"):Connect(fitLists)
	Panel.Parent = KatanaMenu
	local Title_2 = Instance.new("Frame")
	Title_2.Name = "Title"
	Title_2.BackgroundTransparency = 1
	Title_2.Size = UDim2.fromScale(1, 1)
	Title_2.Parent = Panel
	Title = Title_2
	local frame_12 = Instance.new("Frame")
	frame_12.BackgroundTransparency = 1
	frame_12.Size = UDim2.fromOffset(64, 40)
	frame_12.Position = UDim2.fromOffset(72, 92)
	japanese(frame_12, "Mark", "赤雪", 24, color, Vector2.new(0.5, 0.5), UDim2.fromScale(0.5, 0.5))
	local uiStyle_7 = Instance.new("UIStroke")
	uiStyle_7.Color = color
	uiStyle_7.Thickness = 1
	uiStyle_7.ApplyStrokeMode = Enum.ApplyStrokeMode.Border
	uiStyle_7.Parent = frame_12
	frame_12.Parent = Title_2
	local frame_13 = Instance.new("Frame")
	frame_13.BackgroundTransparency = 1
	frame_13.Size = UDim2.fromOffset(300, 40)
	frame_13.Position = UDim2.fromOffset(150, 92)
	japanese(frame_13, "Motto", "鋼の花が赤く咲く", 18, color_2, Vector2.new(0, 0.5), UDim2.fromScale(0, 0.5))
	frame_13.Parent = Title_2
	local label_11 = Instance.new("TextLabel")
	label_11.BackgroundTransparency = 1
	label_11.Text = "A K A Y U K I:"
	label_11.TextSize = 54
	label_11.FontFace = font
	label_11.TextColor3 = color
	label_11.TextXAlignment = Enum.TextXAlignment.Left
	label_11.AutomaticSize = Enum.AutomaticSize.XY
	label_11.Parent = Title_2
	label_11.Position = UDim2.fromOffset(69, 150)
	local label_12 = Instance.new("TextLabel")
	label_12.BackgroundTransparency = 1
	label_12.Text = "S T E E L   B L O S S O M S   R E D"
	label_12.TextSize = 18
	label_12.FontFace = font_2
	label_12.TextColor3 = color_2
	label_12.TextXAlignment = Enum.TextXAlignment.Left
	label_12.AutomaticSize = Enum.AutomaticSize.XY
	label_12.Parent = Title_2
	label_12.Position = UDim2.fromOffset(72, 214)
	local v_50 = UDim2.fromOffset(72, 252)
	local frame_14 = Instance.new("Frame")
	frame_14.BackgroundColor3 = color
	frame_14.BorderSizePixel = 0
	frame_14.Size = UDim2.fromOffset(140, 1)
	frame_14.Position = v_50
	frame_14.Parent = Title_2
	local v_51 = "v" .. Version.Number
	local Version_2 = Instance.new("TextLabel")
	Version_2.BackgroundTransparency = 1
	Version_2.Text = v_51
	Version_2.TextSize = 13
	Version_2.FontFace = font_2
	Version_2.TextColor3 = color_2
	Version_2.TextXAlignment = Enum.TextXAlignment.Left
	Version_2.AutomaticSize = Enum.AutomaticSize.XY
	Version_2.Parent = Title_2
	Version_2.Name = "Version"
	Version_2.AnchorPoint = Vector2.new(0, 1)
	Version_2.Position = UDim2.new(0, 72, 1, -20)
	local v_52 = MenuScroll.list(Panel, "Main", 72, 262, 0)
	table.insert(collection_2, {
		["fromScale"] = nil,
		["Center"] = "Main",
		["AnchorPoint"] = 262,
		["List"] = v_52
	})
	capturedVar_u_1 = item(v_52, mark("PLAY"), 0, function() --[[ Line: 1638 ]]
		--[[
		Upvalues:
			[1] = UIState
			[2] = param_2
			[3] = collectionState
			[4] = KatanaMenu
			[5] = Shop
			[6] = reportSettings
			[7] = SettingsSave
			[8] = CameraViews
			[9] = spawnInArenaTable
		--]]
		if UIState.Playing or not (param_2 and param_2(false)) then
			spawnInArenaTable.play(false)
		else
			for index_15, collection_13 in collectionState do
				collection_13.Leave()
			end

			UIState.MenuOpen = false
			KatanaMenu.Enabled = false

			if Shop.isOpen() then
				task.spawn(Shop.close, true)
			end

			reportSettings()
			SettingsSave.flush()
			CameraViews.save()
		end
	end)
	flag_5 = item(v_52, mark("PVP: ON"), 1, pressPeace)
	local Caption_3 = flag_5:FindFirstChild("Caption")
	local label_13 = Instance.new("TextLabel")
	label_13.BackgroundTransparency = 1
	label_13.Text = ""
	label_13.TextSize = 14
	label_13.FontFace = font_2
	label_13.TextColor3 = color_2
	label_13.TextXAlignment = Enum.TextXAlignment.Left
	label_13.AutomaticSize = Enum.AutomaticSize.XY
	label_13.Parent = Caption_3
	local TimeLeft = label_13
	TimeLeft.Name = "TimeLeft"
	TimeLeft.AnchorPoint = Vector2.new(0, 0.5)
	TimeLeft.Position = UDim2.new(1, 10, 0.5, 0)
	refreshPeace()
	flag_2 = item(v_52, mark("DOJO"), 2, pressDojo)
	flag_3 = item(v_52, mark("MAIN MENU"), 12, pressMainMenu)
	flag_3.Visible = false
	flag_4 = item(v_52, mark("1V1 QUEUE"), 2, function() --[[ Line: 1655 ]]
		--[[
		Upvalues:
			[1] = param_4
			[2] = collectionState
			[3] = UIState
			[4] = KatanaMenu
			[5] = Shop
			[6] = reportSettings
			[7] = SettingsSave
			[8] = CameraViews
		--]]
		if param_4 then
			for index_16, collection_14 in collectionState do
				collection_14.Leave()
			end

			UIState.MenuOpen = false
			KatanaMenu.Enabled = false

			if Shop.isOpen() then
				task.spawn(Shop.close, true)
			end

			reportSettings()
			SettingsSave.flush()
			CameraViews.save()
			param_4()
		end
	end)
	flag_4.Visible = false
	flag_8 = item(v_52, mark("CHARACTER"), 3, function() --[[ Line: 1663 ]]
		--[[
		Upvalues:
			[1] = param_5
			[2] = UIState
			[3] = collectionState
			[4] = KatanaMenu
			[5] = Shop
			[6] = reportSettings
			[7] = SettingsSave
			[8] = CameraViews
		--]]
		if param_5 and not UIState.Playing then
			for index_17, collection_15 in collectionState do
				collection_15.Leave()
			end

			UIState.MenuOpen = false
			KatanaMenu.Enabled = false

			if Shop.isOpen() then
				task.spawn(Shop.close, true)
			end

			reportSettings()
			SettingsSave.flush()
			CameraViews.save()
			param_5()
		end
	end)
	flag_8.Visible = param_5 ~= nil
	flag_9 = item(v_52, mark("MAP"), 3, function() --[[ Line: 1672 ]]
		--[[
		Upvalues:
			[1] = show
		--]]
		show("Map")
	end)
	flag_9.Visible = false
	NewDots.place(NewDots.afterCaption((flag_8:FindFirstChild("Caption"))), "Character", hasCharacter)
	local v_53 = item(v_52, mark("QUESTS"), 4, function() --[[ Line: 1682 ]]
		--[[
		Upvalues:
			[1] = show
		--]]
		show("Quests")
	end)
	local NewDot = Instance.new("Frame")
	NewDot.Name = "NewDot"
	NewDot.AnchorPoint = Vector2.new(0, 0.5)
	NewDot.Position = UDim2.new(1, 8, 0.5, -1)
	NewDot.Size = UDim2.fromOffset(9, 9)
	NewDot.BackgroundColor3 = color_5
	NewDot.BorderSizePixel = 0
	NewDot.Visible = false
	local uiStyle_8 = Instance.new("UICorner")
	uiStyle_8.CornerRadius = UDim.new(1, 0)
	uiStyle_8.Parent = NewDot
	NewDot.Parent = v_53:FindFirstChild("Caption")

	local function refreshQuestsDot() --[[ Line: 1698 ]]
		--[[
		Upvalues:
			[1] = NewDot
			[2] = Quests
		--]]
		NewDot.Visible = Quests.hasNews()
	end

	localPlayer:GetAttributeChangedSignal("Quests"):Connect(refreshQuestsDot)
	localPlayer:GetAttributeChangedSignal("QuestsSeen"):Connect(refreshQuestsDot)
	NewDot.Visible = Quests.hasNews()
	NewDots.addSource("Menu", Quests.hasNews)
	item(v_52, mark("ITEMS"), 5, function() --[[ Line: 1711 ]]
		--[[
		Upvalues:
			[1] = show
		--]]
		show("Items")
	end)
	flag_11 = item(v_52, mark("ADVENT CALENDAR"), 6, function() --[[ Line: 1717 ]]
		--[[
		Upvalues:
			[1] = show
		--]]
		show("Advent")
	end)
	flag_11.Visible = Advent.shown() ~= nil
	localPlayer:GetAttributeChangedSignal(Shamisen.PASS):Connect(function() --[[ Line: 1727 ]]
		--[[
		Upvalues:
			[1] = SHAMISEN
			[2] = UIState
			[3] = ShamisenPage
			[4] = ShamisenTable
			[5] = show
		--]]
		if SHAMISEN and UIState.MenuOpen then
			local v_55 = UIState.Playing

			if v_55 then
				v_55 = ShamisenPage.owned()
			end

			v_9.Visible = v_55
		end

		local v_55 = ShamisenTable.Shamisen

		if not ShamisenPage.owned() and (v_55 and v_55.Visible) then
			show("Main")
		end
	end)
	flag_12 = item(v_52, mark("SHOP"), 7, function() --[[ Line: 1737 ]]
		--[[
		Upvalues:
			[1] = Shop
			[2] = localPlayer
			[3] = UIState
			[4] = KatanaMenu
			[5] = show
		--]]
		if not Shop.isOpen() then
			local Family_4 = localPlayer:GetAttribute("Family")
			local flag_51

			if type(Family_4) == "string" then
				flag_51 = Family_4 ~= ""
			else
				flag_51 = false
			end

			if not flag_51 then
				return
			end

			task.spawn(function() --[[ Line: 1103 ]]
				--[[
				Upvalues:
					[1] = Shop
					[2] = UIState
					[3] = KatanaMenu
					[4] = show
				--]]
				Shop.open(function() --[[ Line: 1104 ]]
					--[[
					Upvalues:
						[1] = UIState
						[2] = KatanaMenu
						[3] = show
					--]]
					if UIState.MenuOpen then
						KatanaMenu.Enabled = true
						show("Main")
					end
				end, function() --[[ Line: 1109 ]]
					--[[
					Upvalues:
						[1] = KatanaMenu
					--]]
					KatanaMenu.Enabled = false
				end)
			end)
		end
	end)
	NewDots.place(NewDots.afterCaption((flag_12:FindFirstChild("Caption"))), "Shop", hasCharacter)
	refreshShopButton()
	local v_56 = item(v_52, mark("SETTINGS"), 9, function() --[[ Line: 1750 ]]
		--[[
		Upvalues:
			[1] = show
		--]]
		show("Settings")
	end)
	NewDots.place(NewDots.afterCaption((v_56:FindFirstChild("Caption"))), "Settings")
	flag_13 = item(v_52, mark("JOIN COMMUNITY"), 10, promptJoin)
	local Reward = Instance.new("TextLabel")
	Reward.BackgroundTransparency = 1
	Reward.Text = ""
	Reward.TextSize = 14
	Reward.FontFace = font_2
	Reward.TextColor3 = color_5
	Reward.TextXAlignment = Enum.TextXAlignment.Left
	Reward.AutomaticSize = Enum.AutomaticSize.XY
	Reward.Parent = flag_13
	Language.bind(Reward, "{ryo} + {spins} SPINS", {
		["slider"] = nil,
		["find"] = nil,
		["ryo"] = Economy.format(Community.Ryo),
		["spins"] = Community.Spins
	})
	Reward.Name = "Reward"
	Reward.Parent = flag_13:FindFirstChild("Caption")
	Reward.AnchorPoint = Vector2.new(0, 0.5)
	Reward.Position = UDim2.new(1, 10, 0.5, 0)

	if flag_13 then
		local flag_52 = flag_13
		local flag_53

		if Id == 0 then
			flag_53 = false
		else
			flag_53 = not IsInGroup
		end

		flag_52.Visible = flag_53
	end

	task.spawn(checkMember)
	flag_10 = item(v_52, mark("CODES"), 11, function() --[[ Line: 1766 ]]
		--[[
		Upvalues:
			[1] = show
		--]]
		show("Codes")
	end)
	buildYou(v_52)
	Language.changed(refreshYou)
	ShamisenTable.Main = v_52
	local state_table_2 = {
		["‹"] = nil,
		["Next"] = nil,
		["›"] = nil,
		["Choice"] = nil,
		["choice"] = nil,
		["ON"] = nil,
		["OFF"] = nil,
		["toggle"] = nil,
		["  ›"] = nil,
		["Ink"] = color,
		["Soft"] = color_2,
		["Light"] = font,
		["Regular"] = font_2,
		["Bold"] = font_3,
		["Item"] = item,
		["Line"] = line,
		["Back"] = function() --[[ Line: 1780 ]]
			--[[
			Upvalues:
				[1] = show
			--]]
			show("Main")
		end,
		["Hover"] = function(param_60: userdata, param_61: (...any) -> ...any) --[[ Line: 1783 ]]
			--[[
			Upvalues:
				[1] = collectionState
			--]]
			table.insert(collectionState, {
				nil,
				["Instance"] = nil,
				["Button"] = param_60,
				["Leave"] = param_61
			})
		end
	}
	ShamisenTable.Quests = Quests.build(Panel, 72, state_table_2)
	local state_table_3 = {
		["‹"] = nil,
		["Next"] = nil,
		["›"] = nil,
		["Choice"] = nil,
		["choice"] = nil,
		["ON"] = nil,
		["OFF"] = nil,
		["toggle"] = nil,
		["TextWrapped"] = nil,
		["Ink"] = color,
		["Soft"] = color_2,
		["Light"] = font,
		["Regular"] = font_2,
		["Bold"] = font_3,
		["Item"] = item,
		["Line"] = line,
		["Back"] = function() --[[ Line: 1795 ]]
			--[[
			Upvalues:
				[1] = show
			--]]
			show("Main")
		end,
		["Close"] = function() --[[ Line: 1798 ]]
			--[[
			Upvalues:
				[1] = collectionState
				[2] = UIState
				[3] = KatanaMenu
				[4] = Shop
				[5] = reportSettings
				[6] = SettingsSave
				[7] = CameraViews
			--]]
			for index_18, collection_16 in collectionState do
				collection_16.Leave()
			end

			UIState.MenuOpen = false
			KatanaMenu.Enabled = false

			if Shop.isOpen() then
				task.spawn(Shop.close, true)
			end

			reportSettings()
			SettingsSave.flush()
			CameraViews.save()
		end
	}
	ShamisenTable.Map = Map.build(KatanaMenu, 72, state_table_3)
	Shop.start()
	local v_57, v_58 = subpage("Codes", mark("CODES"), 10)
	local state_table_4 = {
		["‹"] = nil,
		["Next"] = nil,
		["Bottom"] = nil,
		["Choice"] = nil,
		["choice"] = nil,
		["ON"] = nil,
		["OFF"] = nil,
		["toggle"] = nil,
		["Ink"] = color,
		["Soft"] = color_2,
		["Red"] = color_4,
		["Regular"] = font_2,
		["Bold"] = font_3,
		["Item"] = item,
		["Line"] = line,
		["Back"] = function() --[[ Line: 1813 ]]
			--[[
			Upvalues:
				[1] = show
			--]]
			show("Main")
		end
	}
	Codes.fill(v_57, v_58, state_table_4)
	ShamisenTable.Codes = v_57
	local v_59, v_60 = subpage("Items", mark("ITEMS"), 10)
	local state_table_5 = {
		["‹"] = nil,
		["Next"] = nil,
		["Choice"] = nil,
		["choice"] = nil,
		["ON"] = nil,
		["OFF"] = nil,
		["toggle"] = nil,
		["TextWrapped"] = nil,
		["Ink"] = color,
		["Soft"] = color_2,
		["Regular"] = font_2,
		["Bold"] = font_3,
		["Item"] = item,
		["Line"] = line,
		["Back"] = function() --[[ Line: 1828 ]]
			--[[
			Upvalues:
				[1] = show
			--]]
			show("Main")
		end,
		["Close"] = function() --[[ Line: 1831 ]]
			--[[
			Upvalues:
				[1] = collectionState
				[2] = UIState
				[3] = KatanaMenu
				[4] = Shop
				[5] = reportSettings
				[6] = SettingsSave
				[7] = CameraViews
			--]]
			for index_19, collection_17 in collectionState do
				collection_17.Leave()
			end

			UIState.MenuOpen = false
			KatanaMenu.Enabled = false

			if Shop.isOpen() then
				task.spawn(Shop.close, true)
			end

			reportSettings()
			SettingsSave.flush()
			CameraViews.save()
		end
	}
	Items.fill(v_59, v_60, state_table_5)
	ShamisenTable.Items = v_59
	local v_61, v_62 = subpage("Advent", mark("ADVENT"), 10)
	local state_table_6 = {
		["‹"] = nil,
		["Next"] = nil,
		["Bottom"] = nil,
		["Choice"] = nil,
		["choice"] = nil,
		["ON"] = nil,
		["OFF"] = nil,
		["toggle"] = nil,
		["Ink"] = color,
		["Soft"] = color_2,
		["Red"] = color_4,
		["Regular"] = font_2,
		["Bold"] = font_3,
		["Item"] = item,
		["Line"] = line,
		["Back"] = function() --[[ Line: 1847 ]]
			--[[
			Upvalues:
				[1] = show
			--]]
			show("Main")
		end
	}
	Advent.fill(v_61, v_62, state_table_6)
	ShamisenTable.Advent = v_61
	local state_table_7 = {
		["string"] = nil,
		["ON"] = nil,
		["Playing"] = nil,
		["colourOf"] = nil,
		["AbsoluteSize"] = nil,
		["‹"] = nil,
		["Next"] = nil,
		["Bottom"] = nil,
		["Choice"] = nil,
		["choice"] = nil,
		["full"] = nil,
		["TextWrapped"] = nil,
		["Subpage"] = subpage,
		["Item"] = item,
		["Choice"] = choice,
		["Toggle"] = toggle,
		["Text"] = text_3,
		["Ink"] = color,
		["Soft"] = color_2,
		["Red"] = color_4,
		["Regular"] = font_2,
		["Bold"] = font_3,
		["Show"] = show,
		["Close"] = function() --[[ Line: 1867 ]]
			--[[
			Upvalues:
				[1] = collectionState
				[2] = UIState
				[3] = KatanaMenu
				[4] = Shop
				[5] = reportSettings
				[6] = SettingsSave
				[7] = CameraViews
			--]]
			for index_20, collection_18 in collectionState do
				collection_18.Leave()
			end

			UIState.MenuOpen = false
			KatanaMenu.Enabled = false

			if Shop.isOpen() then
				task.spawn(Shop.close, true)
			end

			reportSettings()
			SettingsSave.flush()
			CameraViews.save()
		end
	}
	ShamisenTable.Shamisen = ShamisenPage.build(state_table_7)
	local v_63, capturedVar_u_64 = subpage("Controls", mark("BINDINGS"), 4, 84)
	local collection_19 = {}
	local collection_20 = {}
	local Hint = Instance.new("TextLabel")
	Hint.BackgroundTransparency = 1
	Hint.Text = ""
	Hint.TextSize = 13
	Hint.FontFace = font_2
	Hint.TextColor3 = color_4
	Hint.TextXAlignment = Enum.TextXAlignment.Left
	Hint.AutomaticSize = Enum.AutomaticSize.XY
	Hint.Parent = v_63
	Hint.Name = "Hint"
	Hint.Position = UDim2.fromOffset(0, 62)

	local function fitKey(gui: userdata, gui_2: userdata) --[[ Line: 1889 ]]
		--[[
		Upvalues:
			[1] = ScreenScale
			[2] = TextService
		--]]
		local amount_3 = 0

		local function fit() --[[ Line: 1891 ]]
			--[[
			Upvalues:
				[1] = amount_3
				[2] = ScreenScale
				[3] = gui_2
				[4] = TextService
				[5] = gui
			--]]
			amount_3 = amount_3 + 1
			local GetTextBoundsParams = ScreenScale.get()
			local value_37 = math.max(GetTextBoundsParams, 0.01)
			GetTextBoundsParams = Instance.new("GetTextBoundsParams")
			GetTextBoundsParams.Text = gui_2.Text
			GetTextBoundsParams.Font = gui_2.FontFace
			GetTextBoundsParams.Size = gui_2.TextSize * value_37
			GetTextBoundsParams.Width = value_37 * 108
			local GetTextBoundsAsync, Y_2 = pcall(TextService.GetTextBoundsAsync, TextService, GetTextBoundsParams)

			if GetTextBoundsAsync and amount_3 == amount_3 then
				GetTextBoundsAsync = Y_2.Y / value_37
				value_37 = math.ceil(GetTextBoundsAsync)

				if Y_2.Y > GetTextBoundsParams.Size * 1.5 then
					gui_2.AutomaticSize = Enum.AutomaticSize.None
					gui_2.TextWrapped = true
					gui_2.Size = UDim2.fromOffset(108, value_37)
				else
					gui_2.TextWrapped = false
					gui_2.AutomaticSize = Enum.AutomaticSize.XY
					gui_2.Size = UDim2.fromOffset(0, 0)
				end

				Y_2 = gui
				local v_65 = value_37 + 2
				Y_2.Size = UDim2.fromOffset(gui.Size.X.Offset, (math.max(21, v_65)))
			end
		end

		gui_2:GetPropertyChangedSignal("Text"):Connect(function() --[[ Line: 1916 ]]
			--[[
			Upvalues:
				[1] = fit
			--]]
			task.spawn(fit)
		end)
		ScreenScale.changed(function() --[[ Line: 1919 ]]
			--[[
			Upvalues:
				[1] = fit
			--]]
			task.spawn(fit)
		end)
	end

	local function plainRow(entityState, param_62: number, param_63) --[[ Line: 1923 ]]
		--[[
		Upvalues:
			[1] = font_3
			[2] = color
			[3] = Language
			[4] = fitKey
			[5] = font_2
			[6] = color_2
			[7] = capturedVar_u_64
		--]]
		local frame_15 = Instance.new("Frame")
		frame_15.Name = entityState[1]
		frame_15.BackgroundTransparency = 1
		frame_15.Size = UDim2.fromOffset(380, 21)
		frame_15.LayoutOrder = param_62
		local v_66 = font_3
		local label_14 = Instance.new("TextLabel")
		label_14.BackgroundTransparency = 1
		label_14.Text = ""
		label_14.TextSize = 14
		label_14.FontFace = v_66
		label_14.TextColor3 = color
		label_14.TextXAlignment = Enum.TextXAlignment.Left
		label_14.AutomaticSize = Enum.AutomaticSize.XY
		label_14.Parent = frame_15
		Language.bind(label_14, entityState[1])
		label_14.AnchorPoint = Vector2.new(0, 0.5)
		label_14.Position = UDim2.new(0, 6, 0.5, 0)
		fitKey(frame_15, label_14)
		v_66 = Instance.new("TextLabel")
		v_66.BackgroundTransparency = 1
		v_66.Text = ""
		v_66.TextSize = 15
		v_66.FontFace = font_2
		v_66.TextColor3 = color_2
		v_66.TextXAlignment = Enum.TextXAlignment.Left
		v_66.AutomaticSize = Enum.AutomaticSize.XY
		v_66.Parent = frame_15
		Language.bind(v_66, entityState[2])
		v_66.AnchorPoint = Vector2.new(0, 0.5)
		v_66.Position = UDim2.new(0, 120, 0.5, 0)
		frame_15.Parent = capturedVar_u_64
		table.insert(param_63, frame_15)
	end

	local collection_21 = {}
	local Key_2 = nil
	local startedTable = {}

	local function showKeys() --[[ Line: 1946 ]]
		--[[
		Upvalues:
			[1] = collection_21
			[2] = Key_2
			[3] = InputMode
			[4] = t
			[5] = color_4
			[6] = startedTable
			[7] = Lang
			[8] = Keybinds
			[9] = color
		--]]
		for index_21, collection_22 in collection_21 do
			if Key_2 == index_21 then
				local v_67

				if InputMode.isGamepad() then
					v_67 = t("PRESS A BUTTON")
				else
					v_67 = t("PRESS A KEY")
				end

				collection_22.Text = v_67
				collection_22.TextColor3 = color_4
			elseif startedTable[index_21] and os.clock() < startedTable[index_21] then
				collection_22.Text = t("CAN\'T USE")
				collection_22.TextColor3 = color_4
			else
				collection_22.Text = Lang.upper(Keybinds.label(index_21))
				collection_22.TextColor3 = color
			end
		end
	end

	local function stopWaiting() --[[ Line: 1960 ]]
		--[[
		Upvalues:
			[1] = Key_2
			[2] = showKeys
			[3] = Keybinds
		--]]
		Key_2 = nil
		showKeys()
		task.delay(0.15, function() --[[ Line: 1963 ]]
			--[[
			Upvalues:
				[1] = Key_2
				[2] = Keybinds
			--]]
			if Key_2 == nil then
				Keybinds.capture(false)
			end
		end)
	end

	local collection_23 = {}
	local collection_24 = {}
	local collection_25 = table.clone(Controls.Actions)
	local state_table_8 = {
		["concat"] = "Chat",
		["No boosts: a common name."] = "",
		["AbsoluteSize"] = nil,
		["Text"] = mark("Chat.")
	}
	table.insert(collection_25, state_table_8)
	local frame_16 = nil

	for index_22, collection_26 in collection_25 do
		if collection_26.Key == "HipSwap" and not HipSwap.released() then
			continue
		end

		local frame_17 = Instance.new("Frame")
		frame_17.Name = collection_26.Key
		frame_17.BackgroundTransparency = 1
		frame_17.Size = UDim2.fromOffset(380, 21)
		frame_17.LayoutOrder = index_22
		local Key = Instance.new("TextButton")
		Key.Name = "Key"
		Key.BackgroundTransparency = 1
		Key.AutoButtonColor = false
		Key.Size = UDim2.fromOffset(104, 21)
		Key.TextXAlignment = Enum.TextXAlignment.Left
		Key.TextSize = 14
		Key.TextScaled = true
		local UITextSizeConstraint = Instance.new("UITextSizeConstraint")
		UITextSizeConstraint.MaxTextSize = 14
		UITextSizeConstraint.Parent = Key
		Key.FontFace = font_3
		Key.TextColor3 = color
		local uiStyle_9 = Instance.new("UIStroke")
		uiStyle_9.ApplyStrokeMode = Enum.ApplyStrokeMode.Border
		uiStyle_9.Color = color
		uiStyle_9.Transparency = 0.55
		uiStyle_9.Thickness = 1
		uiStyle_9.Parent = Key
		local uiStyle_10 = Instance.new("UIPadding")
		uiStyle_10.PaddingLeft = UDim.new(0, 6)
		uiStyle_10.Parent = Key
		local v_68 = UDim2.fromOffset(0, 20)
		local frame_18 = Instance.new("Frame")
		frame_18.BackgroundColor3 = color
		frame_18.BorderSizePixel = 0
		frame_18.Size = UDim2.fromOffset(0, 1)
		frame_18.Position = v_68
		frame_18.Parent = Key
		local flag_54 = false

		local function leave_2() --[[ Line: 2018 ]]
			--[[
			Upvalues:
				[1] = flag_54
				[2] = TweenService
				[3] = frame_18
			--]]
			if flag_54 then
				flag_54 = false
				TweenService:Create(frame_18, TweenInfo.new(0.2), {
					["BackgroundTransparency"] = nil,
					["Size"] = UDim2.fromOffset(0, 1)
				}):Play()
			end
		end

		Key.MouseEnter:Connect(function() --[[ Line: 2025 ]]
			--[[
			Upvalues:
				[1] = flag_54
				[2] = TweenService
				[3] = frame_18
			--]]
			flag_54 = true
			TweenService:Create(frame_18, TweenInfo.new(0.2), {
				["BackgroundTransparency"] = nil,
				["Size"] = UDim2.fromOffset(28, 1)
			}):Play()
		end)
		Key.MouseLeave:Connect(leave_2)
		table.insert(collectionState, {
			["ceil"] = nil,
			["format"] = nil,
			["Button"] = Key,
			["Leave"] = leave_2
		})
		Key.Activated:Connect(function() --[[ Line: 2031 ]]
			--[[
			Upvalues:
				[1] = MenuScroll
				[2] = Key_2
				[3] = collection_26
				[4] = showKeys
				[5] = Keybinds
				[6] = InputMode
				[7] = startedTable
			--]]
			if MenuScroll.dragged() then
				return
			elseif Key_2 == collection_26.Key then
				Key_2 = nil
				showKeys()
				task.delay(0.15, function() --[[ Line: 1963 ]]
					--[[
					Upvalues:
						[1] = Key_2
						[2] = Keybinds
					--]]
					if Key_2 == nil then
						Keybinds.capture(false)
					end
				end)
				return
			elseif collection_26.Key ~= "Jump" or not InputMode.isGamepad() then
				startedTable.__started = os.clock()
				Key_2 = collection_26.Key
				Keybinds.capture(true)
				showKeys()
			end
		end)
		Key.Parent = frame_17
		collection_21[collection_26.Key] = Key
		local label_15 = Instance.new("TextLabel")
		label_15.BackgroundTransparency = 1
		label_15.Text = ""
		label_15.TextSize = 15
		label_15.FontFace = font_2
		label_15.TextColor3 = color_2
		label_15.TextXAlignment = Enum.TextXAlignment.Left
		label_15.AutomaticSize = Enum.AutomaticSize.XY
		label_15.Parent = frame_17
		Language.bind(label_15, collection_26.Text)
		label_15.AnchorPoint = Vector2.new(0, 0.5)
		label_15.Position = UDim2.new(0, 120, 0.5, 0)
		frame_17.Parent = capturedVar_u_64

		if collection_26.Key == "Shamisen" then
			frame_16 = frame_17
		elseif collection_26.Key == "Chat" then
			table.insert(collection_23, frame_17)
		else
			table.insert(collection_19, frame_17)
		end
	end

	local function showShamisenRow(flag_55: boolean?) --[[ Line: 2068 ]]
		--[[
		Upvalues:
			[1] = frame_16
			[2] = InputMode
			[3] = localPlayer
			[4] = Shamisen
		--]]
		if frame_16 then
			if flag_55 == nil then
				flag_55 = InputMode.isTouch()
			end

			local flag_56 = not (flag_55 or InputMode.isGamepad())

			if flag_56 then
				flag_56 = localPlayer:GetAttribute(Shamisen.PASS) == true
			end

			v_10.Visible = flag_56
		end
	end

	localPlayer:GetAttributeChangedSignal(Shamisen.PASS):Connect(function() --[[ Line: 2075 ]]
		--[[
		Upvalues:
			[1] = frame_16
			[2] = InputMode
			[3] = localPlayer
			[4] = Shamisen
		--]]
		if frame_16 then
			local flag_57 = not (InputMode.isTouch() or InputMode.isGamepad())

			if flag_57 then
				flag_57 = localPlayer:GetAttribute(Shamisen.PASS) == true
			end

			v_13.Visible = flag_57
		end
	end)

	for index_23, collection_27 in collection do
		plainRow(collection_27, 50 + index_23, collection_24)
	end

	plainRow({ mark("LEFT STICK"), mark("Move and circle your opponent.") }, 51, collection_23)
	plainRow({ mark("RIGHT STICK"), mark("Steer the blade.") }, 52, collection_23)

	for index_24, collection_28 in collectionTable do
		if collection_28[1] == "HIP SWAP" and not HipSwap.released() then
			continue
		end

		plainRow(collection_28, index_24, collection_20)
	end

	local v_69 = item(capturedVar_u_64, mark("MOVE BUTTONS"), 97, function() --[[ Line: 2090 ]]
		--[[
		Upvalues:
			[1] = param_6
			[2] = collectionState
			[3] = UIState
			[4] = KatanaMenu
			[5] = Shop
			[6] = reportSettings
			[7] = SettingsSave
			[8] = CameraViews
			[9] = setOpen_2
			[10] = show
		--]]
		if param_6 then
			for index_25, collection_29 in collectionState do
				collection_29.Leave()
			end

			UIState.MenuOpen = false
			KatanaMenu.Enabled = false

			if Shop.isOpen() then
				task.spawn(Shop.close, true)
			end

			reportSettings()
			SettingsSave.flush()
			CameraViews.save()
			v_15(function() --[[ Line: 2094 ]]
				--[[
				Upvalues:
					[1] = setOpen_2
					[2] = show
				--]]
				setOpen_2(true)
				show("Controls")
			end)
		end
	end)
	table.insert(collection_20, v_69)
	UserInputService.InputBegan:Connect(function(input_2) --[[ Line: 2101 ]]
		--[[
		Upvalues:
			[1] = Key_2
			[2] = InputMode
			[3] = startedTable
			[4] = showKeys
			[5] = Keybinds
			[6] = Controls
		--]]
		if Key_2 == nil then
			return
		elseif InputMode.isPadInput(input_2) and InputMode.isGamepad() then
			local Name = input_2.KeyCode.Name

			if Name == "ButtonA" then
				if os.clock() - (startedTable.__started or 0) > 0.25 then
					Key_2 = nil
					showKeys()
					task.delay(0.15, function() --[[ Line: 1963 ]]
						--[[
						Upvalues:
							[1] = Key_2
							[2] = Keybinds
						--]]
						if Key_2 == nil then
							Keybinds.capture(false)
						end
					end)
				end

				return
			elseif Name ~= "ButtonStart" and string.sub(Name, 1, 10) ~= "Thumbstick" then
				if not Keybinds.set(Controls.padKey(v_16), Name) then
					startedTable[v_16] = os.clock() + 1.2
					task.delay(1.25, showKeys)
				end

				Key_2 = nil
				showKeys()
				task.delay(0.15, function() --[[ Line: 1963 ]]
					--[[
					Upvalues:
						[1] = Key_2
						[2] = Keybinds
					--]]
					if Key_2 == nil then
						Keybinds.capture(false)
					end
				end)
			end
		else
			local Name_2

			if input_2.UserInputType == Enum.UserInputType.Keyboard then
				Name_2 = input_2.KeyCode.Name
			else
				if input_2.UserInputType ~= Enum.UserInputType.MouseButton1 and (input_2.UserInputType ~= Enum.UserInputType.MouseButton2 and input_2.UserInputType ~= Enum.UserInputType.MouseButton3) then
					return
				end

				Name_2 = input_2.UserInputType.Name
			end

			if Name_2 == "Escape" then
				Key_2 = nil
				showKeys()
				task.delay(0.15, function() --[[ Line: 1963 ]]
					--[[
					Upvalues:
						[1] = Key_2
						[2] = Keybinds
					--]]
					if Key_2 == nil then
						Keybinds.capture(false)
					end
				end)
			else
				if not Keybinds.set(v_16, Name_2) then
					startedTable[v_16] = os.clock() + 1.2
					task.delay(1.25, showKeys)
				end

				Key_2 = nil
				showKeys()
				task.delay(0.15, function() --[[ Line: 1963 ]]
					--[[
					Upvalues:
						[1] = Key_2
						[2] = Keybinds
					--]]
					if Key_2 == nil then
						Keybinds.capture(false)
					end
				end)
			end
		end
	end)
	Keybinds.changed(showKeys)
	Language.changed(showKeys)
	local v_70 = item(capturedVar_u_64, mark("RESET TO DEFAULTS"), 98, function() --[[ Line: 2144 ]]
		--[[
		Upvalues:
			[1] = Keybinds
		--]]
		Keybinds.reset()
	end)
	table.insert(collection_19, v_70)

	local function showRows() --[[ Line: 2148 ]]
		--[[
		Upvalues:
			[1] = InputMode
			[2] = collection_19
			[3] = collection_24
			[4] = collection_23
			[5] = collection_20
			[6] = frame_16
			[7] = localPlayer
			[8] = Shamisen
			[9] = Language
			[10] = Hint
			[11] = mark
			[12] = Keybinds
			[13] = showKeys
		--]]
		local flag_58 = InputMode.isTouch()
		local flag_59 = InputMode.isGamepad()

		for index_26, collection_30 in collection_19 do
			collection_30.Visible = not flag_58
		end

		for index_27, collection_31 in collection_24 do
			local flag_60 = not flag_58

			if flag_60 then
				flag_60 = not flag_59
			end

			collection_31.Visible = flag_60
		end

		for index_28, collection_32 in collection_23 do
			collection_32.Visible = flag_59
		end

		for index_29, collection_33 in collection_20 do
			collection_33.Visible = flag_58
		end

		local flag_62

		if frame_16 then
			local flag_61

			if flag_58 == nil then
				flag_61 = InputMode.isTouch()
			else
				flag_61 = flag_58
			end

			flag_62 = not (flag_61 or InputMode.isGamepad())

			if flag_62 then
				flag_62 = localPlayer:GetAttribute(Shamisen.PASS) == true
			end

			flag_60.Visible = flag_62
		end

		if flag_59 then
			Language.bind(Hint, mark("Press {a} on a button to change it, then press the new button ({a} keeps it)."), {
				["FontFace"] = nil,
				["a"] = Keybinds.padLabel("ButtonA")
			})
		else
			if flag_58 then
				flag_58 = mark("MOVE BUTTONS: drag the on-screen buttons where you want them.")
			else
				flag_58 = mark("Click a key to change it, then press the new key (Esc keeps it).")
			end

			Language.bind(Hint, flag_58)
		end

		showKeys()
	end

	InputMode.changed(showRows)
	InputMode.padChanged(showRows)
	item(capturedVar_u_64, mark("BACK"), 99, function() --[[ Line: 2172 ]]
		--[[
		Upvalues:
			[1] = Key_2
			[2] = showKeys
			[3] = Keybinds
			[4] = show
		--]]
		if Key_2 then
			Key_2 = nil
			showKeys()
			task.delay(0.15, function() --[[ Line: 1963 ]]
				--[[
				Upvalues:
					[1] = Key_2
					[2] = Keybinds
				--]]
				if Key_2 == nil then
					Keybinds.capture(false)
				end
			end)
		end

		show("ControlsMenu")
	end)
	ShamisenTable.Controls = v_63
	local v_71, v_72 = subpage("Settings", mark("SETTINGS"), 10)
	local Settings = UIState.Settings
	local RULES = SavedSettings.RULES
	local camera_2 = SwordConfig.Camera
	local collection_34 = {}

	local function times(param_64: number) --[[ Line: 2200 ]]
		return string.format("%.2f x", param_64)
	end

	local function percent(value_38: number) --[[ Line: 2203 ]]
		local v_73 = value_38 * 100 + 0.5
		return string.format("%d%%", (math.floor(v_73)))
	end

	local function none() --[[ Line: 2206 ]]
		return ""
	end

	local v_74 = link(v_72, mark("GRAPHICS"), 1, "Settings", function() --[[ Line: 2212 ]]
		--[[
		Upvalues:
			[1] = t
			[2] = GraphicsLevels
			[3] = Settings
		--]]
		return t(GraphicsLevels.NAMES[Settings.Graphics] or Settings.Graphics)
	end, function() --[[ Line: 2214 ]]
		--[[
		Upvalues:
			[1] = show
		--]]
		show("Graphics")
	end, "Settings.Graphics", true)
	table.insert(collection_34, v_74)
	link(v_72, mark("SOUND"), 2, "Settings", none, function() --[[ Line: 2217 ]]
		--[[
		Upvalues:
			[1] = show
		--]]
		show("Sound")
	end, "Settings.Sound", true)
	link(v_72, mark("CAMERA"), 3, "Settings", function() --[[ Line: 2220 ]]
		--[[
		Upvalues:
			[1] = t
			[2] = camera_2
			[3] = Settings
		--]]
		return t(camera_2.ViewNames[Settings.CameraView] or Settings.CameraView)
	end, function() --[[ Line: 2222 ]]
		--[[
		Upvalues:
			[1] = show
		--]]
		show("Camera")
	end, "Settings.Camera", true)
	link(v_72, mark("CONTROLS"), 4, "Settings", none, function() --[[ Line: 2225 ]]
		--[[
		Upvalues:
			[1] = show
		--]]
		show("ControlsMenu")
	end, "Settings.Controls", true)
	link(v_72, mark("INTERFACE"), 5, "Settings", none, function() --[[ Line: 2228 ]]
		--[[
		Upvalues:
			[1] = show
		--]]
		show("Interface")
	end, "Settings.Interface", true)
	link(v_72, mark("SHAMISEN"), 6, "Settings", none, function() --[[ Line: 2234 ]]
		--[[
		Upvalues:
			[1] = ShamisenPage
			[2] = show
		--]]
		ShamisenPage.refresh()
		show("Shamisen")
	end, "Settings.Shamisen", true)
	SHAMISEN = v_72:FindFirstChild("SHAMISEN")

	if SHAMISEN then
		SHAMISEN.Visible = false
	end

	link(v_72, mark("PRIVATE SERVER"), 7, "Settings", none, function() --[[ Line: 2248 ]]
		--[[
		Upvalues:
			[1] = show
		--]]
		show("PrivateServer")
	end, "Settings.PrivateServer", true)
	local PRIVATESERVER = v_72:FindFirstChild("PRIVATE SERVER")

	local function showPrivateServerRow() --[[ Line: 2252 ]]
		--[[
		Upvalues:
			[1] = PRIVATESERVER
			[2] = ReplicatedStorage
			[3] = localPlayer
		--]]
		PRIVATESERVER.Visible = ReplicatedStorage:GetAttribute("PrivateServerOwner") == localPlayer.UserId
	end

	PRIVATESERVER.Visible = ReplicatedStorage:GetAttribute("PrivateServerOwner") == localPlayer.UserId
	ReplicatedStorage:GetAttributeChangedSignal("PrivateServerOwner"):Connect(showPrivateServerRow)
	local text_7 = nil
	local Caption_4 = item(v_72, mark("RESET TO DEFAULTS"), 98, function() --[[ Line: 2267 ]]
		--[[
		Upvalues:
			[1] = text_7
			[2] = NewDots
			[3] = ConfirmBox
			[4] = t
			[5] = SavedSettings
			[6] = UIState
			[7] = Settings
			[8] = NameStyle
			[9] = flag_14
			[10] = SettingsSave
		--]]
		if text_7 then
			NewDots.seen(flag_63)
		end

		if ConfirmBox.ask(t("Reset every setting to the default?"), t("Language and bindings stay as they are.")) then
			for index_30 in SavedSettings.RULES do
				local flag_63 = UIState.Defaults[index_30]

				if flag_63 == nil or Settings[index_30] == flag_63 then
					continue
				end

				if index_30 == "PlayerNames" then
					NameStyle.set(flag_63)
				else
					UIState.set(index_30, flag_63)
				end
			end

			if flag_14 then
				flag_63()
			end

			SettingsSave.flush()
		end
	end):FindFirstChild("Caption")
	local text_8 = "Setting.RESET TO DEFAULTS"
	local flag_64 = nil
	NewDots.bind(NewDots.afterCaption(Caption_4), function() --[[ Line: 660 ]]
		--[[
		Upvalues:
			[1] = NewDots
			[2] = text_8
			[3] = flag_64
		--]]
		local flag_65 = NewDots.isNew(text_8)

		if not flag_65 then
			if flag_64 == nil then
				flag_65 = false
			else
				flag_65 = NewDots.has(flag_64)
			end
		end

		return flag_65
	end)
	text_7 = "Setting.RESET TO DEFAULTS"
	item(v_72, mark("BACK"), 99, function() --[[ Line: 2293 ]]
		--[[
		Upvalues:
			[1] = show
		--]]
		show("Main")
	end)
	ShamisenTable.Settings = v_71
	local v_75, v_76 = subpage("Graphics", mark("GRAPHICS"), 10)

	local function studs(param_65: number) --[[ Line: 2318 ]]
		return string.format("%d", param_65)
	end

	local flag_66 = nil
	local callback = choice(v_76, mark("GRAPHICS"), 0, GraphicsLevels.LEVELS, GraphicsLevels.NAMES, Settings.Graphics, function(param_66) --[[ Line: 2322 ]]
		--[[
		Upvalues:
			[1] = UIState
			[2] = GraphicsLevels
			[3] = flag_66
		--]]
		UIState.set("Graphics", param_66)
		local RenderDistance = GraphicsLevels.profile(param_66)
		UIState.set("Shadows", RenderDistance.Shadows)
		UIState.set("RenderDistance", RenderDistance.RenderDistance)
		UIState.set("SceneryShadows", RenderDistance.SceneryShadows or GraphicsLevels.SCENERY_SHADOWS_ALL)
		UIState.set("Weather", RenderDistance.Weather)

		if flag_66 then
			RenderDistance()
		end
	end, function() --[[ Line: 2333 ]]
		--[[
		Upvalues:
			[1] = Settings
		--]]
		return Settings.Graphics
	end)
	local Set = slider(v_76, mark("RENDER DISTANCE"), 1, RULES.RenderDistance.Min, RULES.RenderDistance.Max, Settings.RenderDistance, studs, function(param_67) --[[ Line: 2336 ]]
		--[[
		Upvalues:
			[1] = UIState
		--]]
		UIState.set("RenderDistance", param_67)
	end)
	local callback_2 = choice(v_76, mark("SHADOWS"), 2, GraphicsLevels.SHADOWS, GraphicsLevels.SHADOW_NAMES, Settings.Shadows, function(param_68) --[[ Line: 2339 ]]
		--[[
		Upvalues:
			[1] = UIState
		--]]
		UIState.set("Shadows", param_68)
	end, function() --[[ Line: 2341 ]]
		--[[
		Upvalues:
			[1] = Settings
		--]]
		return Settings.Shadows
	end)
	local Set_2 = slider(v_76, mark("SCENERY SHADOWS"), 3, RULES.SceneryShadows.Min, RULES.SceneryShadows.Max, Settings.SceneryShadows, function(flag_67) --[[ Line: 2344 ]]
		--[[
		Upvalues:
			[1] = RULES
			[2] = t
			[3] = GraphicsLevels
			[4] = studs
		--]]
		if flag_67 <= RULES.SceneryShadows.Min then
			return t("OFF")
		elseif GraphicsLevels.SCENERY_SHADOWS_ALL <= flag_67 then
			return t("ALL")
		else
			return studs(flag_67)
		end
	end, function(param_69) --[[ Line: 2353 ]]
		--[[
		Upvalues:
			[1] = UIState
		--]]
		UIState.set("SceneryShadows", param_69)
	end)
	local Set_3 = slider(v_76, mark("WEATHER"), 4, RULES.Weather.Min, RULES.Weather.Max, Settings.Weather, function(flag_68) --[[ Line: 2362 ]]
		--[[
		Upvalues:
			[1] = RULES
			[2] = t
			[3] = percent
		--]]
		if flag_68 <= RULES.Weather.Min then
			return t("OFF")
		else
			return percent(flag_68)
		end
	end, function(param_70) --[[ Line: 2367 ]]
		--[[
		Upvalues:
			[1] = UIState
		--]]
		UIState.set("Weather", param_70)
	end)
	local Set_4 = slider(v_76, mark("BRIGHTNESS"), 5, RULES.Brightness.Min, RULES.Brightness.Max, Settings.Brightness, times, function(param_71) --[[ Line: 2374 ]]
		--[[
		Upvalues:
			[1] = UIState
		--]]
		UIState.set("Brightness", param_71)
	end)
	local callback_3 = toggle(v_76, mark("BLOOD"), 6, Settings.Blood, function(param_72) --[[ Line: 2377 ]]
		--[[
		Upvalues:
			[1] = UIState
		--]]
		UIState.set("Blood", param_72)
	end)
	item(v_76, mark("BACK"), 99, function() --[[ Line: 2380 ]]
		--[[
		Upvalues:
			[1] = show
		--]]
		show("Settings")
	end)
	ShamisenTable.Graphics = v_75

	flag_66 = function() --[[ Line: 2384 ]]
		--[[
		Upvalues:
			[1] = Set
			[2] = Settings
			[3] = callback_2
			[4] = Set_2
			[5] = Set_3
		--]]
		Set.Set(Settings.RenderDistance)
		callback_2()
		Set_2.Set(Settings.SceneryShadows)
		Set_3.Set(Settings.Weather)
	end

	table.insert(collection_34, function() --[[ Line: 2390 ]]
		--[[
		Upvalues:
			[1] = callback
			[2] = Set
			[3] = Settings
			[4] = callback_2
			[5] = Set_2
			[6] = Set_3
			[7] = Set_4
			[8] = callback_3
		--]]
		callback()
		Set.Set(Settings.RenderDistance)
		callback_2()
		Set_2.Set(Settings.SceneryShadows)
		Set_3.Set(Settings.Weather)
		Set_4.Set(Settings.Brightness)
		callback_3(Settings.Blood)
	end)
	local v_77, v_78 = subpage("Sound", mark("SOUND"), 10)
	local Set_5 = slider(v_78, mark("VOLUME"), 1, RULES.Volume.Min, RULES.Volume.Max, Settings.Volume, percent, function(param_73) --[[ Line: 2412 ]]
		--[[
		Upvalues:
			[1] = UIState
		--]]
		UIState.set("Volume", param_73)
	end)
	local Set_6 = slider(v_78, mark("MUSIC"), 2, RULES.MusicVolume.Min, RULES.MusicVolume.Max, Settings.MusicVolume, percent, function(param_74) --[[ Line: 2415 ]]
		--[[
		Upvalues:
			[1] = UIState
		--]]
		UIState.set("MusicVolume", param_74)
	end)
	local callback_4 = toggle(v_78, mark("BOSS MUSIC"), 3, Settings.BossMusic, function(param_75) --[[ Line: 2418 ]]
		--[[
		Upvalues:
			[1] = UIState
		--]]
		UIState.set("BossMusic", param_75)
	end)
	local callback_5 = toggle(v_78, mark("OTHERS\' SHAMISEN"), 4, Settings.OthersShamisen, function(param_76) --[[ Line: 2421 ]]
		--[[
		Upvalues:
			[1] = UIState
		--]]
		UIState.set("OthersShamisen", param_76)
	end)
	item(v_78, mark("BACK"), 99, function() --[[ Line: 2424 ]]
		--[[
		Upvalues:
			[1] = show
		--]]
		show("Settings")
	end)
	ShamisenTable.Sound = v_77
	table.insert(collection_34, function() --[[ Line: 2428 ]]
		--[[
		Upvalues:
			[1] = Set_5
			[2] = Settings
			[3] = Set_6
			[4] = callback_4
			[5] = callback_5
		--]]
		Set_5.Set(Settings.Volume)
		Set_6.Set(Settings.MusicVolume)
		callback_4(Settings.BossMusic)
		callback_5(Settings.OthersShamisen)
	end)
	local v_79, v_80 = subpage("ControlsMenu", mark("CONTROLS"), 10)
	link(v_80, mark("BINDINGS"), 1, "ControlsMenu", none, function() --[[ Line: 2448 ]]
		--[[
		Upvalues:
			[1] = show
		--]]
		show("Controls")
	end)
	local callback_6 = link(v_80, mark("SENSITIVITY"), 2, "ControlsMenu", function() --[[ Line: 2451 ]]
		--[[
		Upvalues:
			[1] = InputMode
			[2] = times
			[3] = Settings
		--]]
		if InputMode.isTouch() then
			return times(Settings.TouchSensitivity)
		else
			return InputMode.isGamepad() and "" or times(Settings.Sensitivity)
		end
	end, function() --[[ Line: 2458 ]]
		--[[
		Upvalues:
			[1] = show
		--]]
		show("Sensitivity")
	end, "Settings.Sensitivity", true)
	InputMode.changed(callback_6)
	InputMode.padChanged(callback_6)
	local callback_7 = choice(v_80, mark("LOCK ON TO"), 3, camera_2.LockTargets, camera_2.LockTargetNames, Settings.LockTarget, function(param_77) --[[ Line: 2463 ]]
		--[[
		Upvalues:
			[1] = UIState
		--]]
		UIState.set("LockTarget", param_77)
	end, function() --[[ Line: 2465 ]]
		--[[
		Upvalues:
			[1] = Settings
		--]]
		return Settings.LockTarget
	end)
	local callback_8 = choice(v_80, mark("DEFAULT DASH"), 4, SwordConfig.Dash.Defaults, SwordConfig.Dash.DefaultNames, Settings.DefaultDash, function(param_78) --[[ Line: 2468 ]]
		--[[
		Upvalues:
			[1] = UIState
		--]]
		UIState.set("DefaultDash", param_78)
	end, function() --[[ Line: 2470 ]]
		--[[
		Upvalues:
			[1] = Settings
		--]]
		return Settings.DefaultDash
	end)
	item(v_80, mark("BACK"), 99, function() --[[ Line: 2473 ]]
		--[[
		Upvalues:
			[1] = show
		--]]
		show("Settings")
	end)
	ShamisenTable.ControlsMenu = v_79
	table.insert(collection_34, function() --[[ Line: 2477 ]]
		--[[
		Upvalues:
			[1] = callback_6
			[2] = callback_7
			[3] = callback_8
		--]]
		callback_6()
		callback_7()
		callback_8()
	end)
	local v_81, capturedVar_u_82 = subpage("Sensitivity", mark("SENSITIVITY"), 10)
	local Set_7 = slider(capturedVar_u_82, mark("MOUSE SENSITIVITY"), 1, RULES.Sensitivity.Min, RULES.Sensitivity.Max, Settings.Sensitivity, times, function(param_79) --[[ Line: 2501 ]]
		--[[
		Upvalues:
			[1] = UIState
		--]]
		UIState.set("Sensitivity", param_79)
	end)
	local Set_8 = slider(capturedVar_u_82, mark("SIDE TO SIDE"), 2, RULES.SensitivitySide.Min, RULES.SensitivitySide.Max, Settings.SensitivitySide, times, function(param_80) --[[ Line: 2504 ]]
		--[[
		Upvalues:
			[1] = UIState
		--]]
		UIState.set("SensitivitySide", param_80)
	end)
	local Set_9 = slider(capturedVar_u_82, mark("UP AND DOWN"), 3, RULES.SensitivityUp.Min, RULES.SensitivityUp.Max, Settings.SensitivityUp, times, function(param_81) --[[ Line: 2507 ]]
		--[[
		Upvalues:
			[1] = UIState
		--]]
		UIState.set("SensitivityUp", param_81)
	end)
	local Set_10 = slider(capturedVar_u_82, mark("TOUCH SENSITIVITY"), 1, RULES.TouchSensitivity.Min, RULES.TouchSensitivity.Max, Settings.TouchSensitivity, times, function(param_82) --[[ Line: 2510 ]]
		--[[
		Upvalues:
			[1] = UIState
		--]]
		UIState.set("TouchSensitivity", param_82)
	end)
	local Set_11 = slider(capturedVar_u_82, mark("DRAW SENSITIVITY"), 4, RULES.DrawSensitivity.Min, RULES.DrawSensitivity.Max, Settings.DrawSensitivity, times, function(param_83) --[[ Line: 2513 ]]
		--[[
		Upvalues:
			[1] = UIState
		--]]
		UIState.set("DrawSensitivity", param_83)
	end)
	local CONTROLLER = Instance.new("Frame")
	CONTROLLER.Name = "CONTROLLER"
	CONTROLLER.BackgroundTransparency = 1
	CONTROLLER.Size = UDim2.fromOffset(380, 20)
	CONTROLLER.LayoutOrder = 5
	local label_16 = Instance.new("TextLabel")
	label_16.BackgroundTransparency = 1
	label_16.Text = ""
	label_16.TextSize = 13
	label_16.FontFace = font_2
	label_16.TextColor3 = color_2
	label_16.TextXAlignment = Enum.TextXAlignment.Left
	label_16.AutomaticSize = Enum.AutomaticSize.XY
	label_16.Parent = CONTROLLER
	label_16.AnchorPoint = Vector2.new(0, 1)
	label_16.Position = UDim2.new(0, 0, 1, 0)
	Language.bind(label_16, mark("CONTROLLER"))
	CONTROLLER.Parent = capturedVar_u_82
	local Set_12 = slider(capturedVar_u_82, mark("CAMERA SENSITIVITY"), 6, RULES.PadLookSensitivity.Min, RULES.PadLookSensitivity.Max, Settings.PadLookSensitivity, times, function(param_84) --[[ Line: 2527 ]]
		--[[
		Upvalues:
			[1] = UIState
		--]]
		UIState.set("PadLookSensitivity", param_84)
	end)
	local Set_13 = slider(capturedVar_u_82, mark("BLADE SENSITIVITY"), 7, RULES.PadBladeSensitivity.Min, RULES.PadBladeSensitivity.Max, Settings.PadBladeSensitivity, times, function(param_85) --[[ Line: 2530 ]]
		--[[
		Upvalues:
			[1] = UIState
		--]]
		UIState.set("PadBladeSensitivity", param_85)
	end)
	item(capturedVar_u_82, mark("BACK"), 99, function() --[[ Line: 2533 ]]
		--[[
		Upvalues:
			[1] = show
		--]]
		show("ControlsMenu")
	end)
	ShamisenTable.Sensitivity = v_81

	local function showSensitivityRows() --[[ Line: 2540 ]]
		--[[
		Upvalues:
			[1] = InputMode
			[2] = UserInputService
			[3] = capturedVar_u_82
		--]]
		local v_83 = InputMode.isTouch()
		local GamepadEnabled = UserInputService.GamepadEnabled or InputMode.isGamepad()

		for index_31, Name_3 in capturedVar_u_82:GetChildren() do
			if not Name_3:IsA("GuiObject") then
				continue
			end

			if Name_3.Name == "MOUSE SENSITIVITY" or (Name_3.Name == "SIDE TO SIDE" or Name_3.Name == "UP AND DOWN") then
				Name_3.Visible = not v_83
			elseif Name_3.Name == "TOUCH SENSITIVITY" then
				Name_3.Visible = v_83
			elseif Name_3.Name == "CONTROLLER" or (Name_3.Name == "CAMERA SENSITIVITY" or Name_3.Name == "BLADE SENSITIVITY") then
				Name_3.Visible = GamepadEnabled
			end
		end
	end

	InputMode.changed(showSensitivityRows)
	InputMode.padChanged(showSensitivityRows)
	UserInputService.GamepadConnected:Connect(showSensitivityRows)
	UserInputService.GamepadDisconnected:Connect(showSensitivityRows)
	table.insert(collection_34, function() --[[ Line: 2560 ]]
		--[[
		Upvalues:
			[1] = Set_7
			[2] = Settings
			[3] = Set_8
			[4] = Set_9
			[5] = Set_10
			[6] = Set_11
			[7] = Set_12
			[8] = Set_13
		--]]
		Set_7.Set(Settings.Sensitivity)
		Set_8.Set(Settings.SensitivitySide)
		Set_9.Set(Settings.SensitivityUp)
		Set_10.Set(Settings.TouchSensitivity)
		Set_11.Set(Settings.DrawSensitivity)
		Set_12.Set(Settings.PadLookSensitivity)
		Set_13.Set(Settings.PadBladeSensitivity)
	end)
	local v_84, v_85 = subpage("Interface", mark("INTERFACE"), 10)
	local v_86 = {}
	local v_87 = {}

	for index_32, Name_4 in Lang.LANGUAGES do
		table.insert(v_86, Name_4.Key)
		v_87[Name_4.Key] = Name_4.Name
	end

	choice(v_85, mark("LANGUAGE"), 0, v_86, v_87, Language.current(), function(param_86) --[[ Line: 2600 ]]
		--[[
		Upvalues:
			[1] = Language
		--]]
		Language.set(param_86)
	end, Language.current)
	local TextSize = RULES.TextSize

	local function onTextStep(value_39: number) --[[ Line: 2614 ]]
		--[[
		Upvalues:
			[1] = TextSize
		--]]
		local Step = TextSize.Step
		local value_40 = value_39 / Step
		local v_88 = math.round(value_40) * Step
		return math.clamp(v_88, TextSize.Min, TextSize.Max)
	end

	local TextSize_2 = Settings.TextSize
	local param_87 = false

	local function place_2() --[[ Line: 2619 ]]
		--[[
		Upvalues:
			[1] = TextSize_2
			[2] = Settings
			[3] = UIState
		--]]
		if TextSize_2 ~= Settings.TextSize then
			UIState.set("TextSize", TextSize_2)
		end
	end

	local Set_14 = slider(v_85, mark("TEXT SIZE"), 1, TextSize.Min, TextSize.Max, Settings.TextSize, function(value_41) --[[ Line: 2624 ]]
		--[[
		Upvalues:
			[1] = percent
			[2] = TextSize
		--]]
		local Step_2 = TextSize.Step
		local value_42 = value_41 / Step_2
		local v_89 = math.round(value_42) * Step_2
		return percent((math.clamp(v_89, TextSize.Min, TextSize.Max)))
	end, function(value_43) --[[ Line: 2626 ]]
		--[[
		Upvalues:
			[1] = TextSize_2
			[2] = TextSize
			[3] = param_87
			[4] = InputMode
			[5] = Settings
			[6] = UIState
		--]]
		local Step_3 = TextSize.Step
		local value_44 = value_43 / Step_3
		local v_90 = math.round(value_44) * Step_3
		local flag_69 = math.clamp(v_90, TextSize.Min, TextSize.Max)

		if (not param_87 or InputMode.isGamepad()) and flag_69 ~= Settings.TextSize then
			UIState.set("TextSize", flag_69)
		end
	end, function(flag_70: boolean) --[[ Line: 2631 ]]
		--[[
		Upvalues:
			[1] = param_87
			[2] = TextSize_2
			[3] = Settings
			[4] = UIState
		--]]
		param_87 = flag_70

		if not flag_70 and TextSize_2 ~= Settings.TextSize then
			UIState.set("TextSize", TextSize_2)
		end
	end)
	local callback_9 = link(v_85, mark("AIM DOT"), 2, "Interface", function() --[[ Line: 2638 ]]
		--[[
		Upvalues:
			[1] = Settings
			[2] = t
		--]]
		if Settings.AimDot then
			return t("ON")
		else
			return t("OFF")
		end
	end, function() --[[ Line: 2640 ]]
		--[[
		Upvalues:
			[1] = show
		--]]
		show("AimDot")
	end, "Settings.AimDot")
	local v_91 = toggle(v_85, mark("HIDE UI"), 3, UIState.HideUI, function(param_88) --[[ Line: 2643 ]]
		--[[
		Upvalues:
			[1] = HideUI
		--]]
		HideUI.set(param_88)
	end)
	HideUI.changed(v_91)

	local function onStep(Step_4) --[[ Line: 2647 ]]
		return function(value_45: number) --[[ Line: 2648 ]]
			--[[
			Upvalues:
				[1] = Step_4
			--]]
			local Step_5 = Step_4.Step
			local value_46 = value_45 / Step_5
			local v_92 = math.round(value_46) * Step_5
			return math.clamp(v_92, Step_4.Min, Step_4.Max)
		end
	end

	local ChatSize = RULES.ChatSize

	local function callback_10(value_47: number) --[[ Line: 2648 ]]
		--[[
		Upvalues:
			[1] = ChatSize
		--]]
		local Step_6 = ChatSize.Step
		local value_48 = value_47 / Step_6
		local v_93 = math.round(value_48) * Step_6
		return math.clamp(v_93, ChatSize.Min, ChatSize.Max)
	end

	local ChatTextSize = RULES.ChatTextSize

	local function callback_11(value_49: number) --[[ Line: 2648 ]]
		--[[
		Upvalues:
			[1] = ChatTextSize
		--]]
		local Step_7 = ChatTextSize.Step
		local value_50 = value_49 / Step_7
		local v_94 = math.round(value_50) * Step_7
		return math.clamp(v_94, ChatTextSize.Min, ChatTextSize.Max)
	end

	local function chatHeld(param_89: boolean) --[[ Line: 2654 ]]
		--[[
		Upvalues:
			[1] = param
			[2] = amount_2
		--]]
		param = param_89
		amount_2 = os.clock() + 1.2
	end

	local Set_15 = slider(v_85, mark("CHAT SIZE"), 4, RULES.ChatSize.Min, RULES.ChatSize.Max, Settings.ChatSize, function(param_90) --[[ Line: 2658 ]]
		--[[
		Upvalues:
			[1] = percent
			[2] = callback_10
		--]]
		return percent(callback_10(param_90))
	end, function(param_91) --[[ Line: 2660 ]]
		--[[
		Upvalues:
			[1] = UIState
			[2] = callback_10
			[3] = amount_2
		--]]
		UIState.set("ChatSize", callback_10(param_91))
		amount_2 = os.clock() + 1.2
	end, chatHeld)
	local Set_16 = slider(v_85, mark("CHAT TEXT SIZE"), 5, RULES.ChatTextSize.Min, RULES.ChatTextSize.Max, Settings.ChatTextSize, function(param_92) --[[ Line: 2664 ]]
		--[[
		Upvalues:
			[1] = percent
			[2] = callback_11
		--]]
		return percent(callback_11(param_92))
	end, function(param_93) --[[ Line: 2666 ]]
		--[[
		Upvalues:
			[1] = UIState
			[2] = callback_11
			[3] = amount_2
		--]]
		UIState.set("ChatTextSize", callback_11(param_93))
		amount_2 = os.clock() + 1.2
	end, chatHeld)
	local callback_12 = choice(v_85, mark("PLAYER NAMES"), 6, PlayerNames.STYLES, PlayerNames.NAMES, NameStyle.get(), function(param_94) --[[ Line: 2670 ]]
		--[[
		Upvalues:
			[1] = NameStyle
		--]]
		NameStyle.set(param_94)
	end, NameStyle.get)
	local callback_13 = choice(v_85, mark("CHAT NAME COLOURS"), 7, PlayerNames.CHAT_COLOURS, PlayerNames.CHAT_COLOUR_NAMES, Settings.ChatNameColours, function(param_95) --[[ Line: 2673 ]]
		--[[
		Upvalues:
			[1] = UIState
		--]]
		UIState.set("ChatNameColours", param_95)
	end, function() --[[ Line: 2675 ]]
		--[[
		Upvalues:
			[1] = Settings
		--]]
		return Settings.ChatNameColours
	end)
	local callback_14 = toggle(v_85, mark("PLAYER PING"), 8, Settings.PlayerPing, function(param_96) --[[ Line: 2678 ]]
		--[[
		Upvalues:
			[1] = UIState
		--]]
		UIState.set("PlayerPing", param_96)
	end)
	local callback_15 = toggle(v_85, mark("1V1 REQUESTS"), 9, Settings.DuelRequests, function(param_97) --[[ Line: 2681 ]]
		--[[
		Upvalues:
			[1] = UIState
		--]]
		UIState.set("DuelRequests", param_97)
	end)
	local collection_35 = {
		{
			["concat"] = "SpinWarnRarer",
			["Reset every setting to the default?"] = nil,
			["Label"] = mark("HIGHER RARITY NAMES")
		},
		{
			["concat"] = "SpinWarnLegendary",
			["Reset every setting to the default?"] = nil,
			["Label"] = mark("LEGENDARY+ NAMES")
		},
		{
			["concat"] = "SpinWarnExotic",
			["Reset every setting to the default?"] = nil,
			["Label"] = mark("DOUBLE CONFIRM EXOTIC")
		}
	}
	local callback_16 = link(v_85, mark("SPIN WARNINGS"), 10, "Interface", function() --[[ Line: 2689 ]]
		--[[
		Upvalues:
			[1] = collection_35
			[2] = Settings
			[3] = t
		--]]
		for index_33, collection_36 in collection_35 do
			if not Settings[collection_36.Key] then
				continue
			end

			local value_51 = value_51 + 1
		end

		if 0 == #collection_35 then
			return t("ON")
		elseif value_51 == 0 then
			return t("OFF")
		else
			return t("{on}/{all}", {
				["TextSize"] = nil,
				["FontFace"] = nil,
				["on"] = value_51,
				["all"] = #collection_35
			})
		end
	end, function() --[[ Line: 2697 ]]
		--[[
		Upvalues:
			[1] = show
		--]]
		show("SpinWarnings")
	end, "Settings.Warnings")
	item(v_85, mark("BACK"), 99, function() --[[ Line: 2700 ]]
		--[[
		Upvalues:
			[1] = show
		--]]
		show("Settings")
	end)
	ShamisenTable.Interface = v_84

	local function v_95() --[[ Line: 2704 ]]
		--[[
		Upvalues:
			[1] = Set_14
			[2] = Settings
			[3] = callback_9
			[4] = Set_15
			[5] = Set_16
			[6] = callback_12
			[7] = callback_13
			[8] = callback_14
			[9] = callback_15
			[10] = callback_16
		--]]
		Set_14.Set(Settings.TextSize)
		callback_9()
		Set_15.Set(Settings.ChatSize)
		Set_16.Set(Settings.ChatTextSize)
		callback_12()
		callback_13()
		callback_14(Settings.PlayerPing)
		callback_15(Settings.DuelRequests)
		callback_16()
	end

	table.insert(collection_34, v_95)
	local v_96, v_97 = subpage("SpinWarnings", mark("WARNINGS"), 10, 84)
	local Hint_3 = Instance.new("TextLabel")
	Hint_3.BackgroundTransparency = 1
	Hint_3.Text = ""
	Hint_3.TextSize = 13
	Hint_3.FontFace = font_2
	Hint_3.TextColor3 = color_2
	Hint_3.TextXAlignment = Enum.TextXAlignment.Left
	Hint_3.AutomaticSize = Enum.AutomaticSize.XY
	Hint_3.Parent = v_96
	Hint_3.Name = "Hint"
	Hint_3.Position = UDim2.fromOffset(0, 62)
	Language.bind(Hint_3, mark("Ask to confirm before a family name is lost."))
	local entryData = {}

	for index_34, collection_37 in collection_35 do
		entryData[collection_37.Key] = toggle(v_97, collection_37.Label, index_34, Settings[collection_37.Key] == true, function(param_98) --[[ Line: 2731 ]]
			--[[
			Upvalues:
				[1] = UIState
				[2] = collection_37
			--]]
			UIState.set(collection_37.Key, param_98)
		end)
	end

	item(v_97, mark("BACK"), 99, function() --[[ Line: 2735 ]]
		--[[
		Upvalues:
			[1] = show
		--]]
		show("Interface")
	end)
	ShamisenTable.SpinWarnings = v_96
	UIState.changed(function(param_99: string, param_100) --[[ Line: 2739 ]]
		--[[
		Upvalues:
			[1] = entryData
		--]]
		local flag_71 = entryData[param_99]

		if flag_71 then
			flag_71(param_100 == true)
		end
	end)
	local v_98, v_99 = subpage("PrivateServer", mark("PRIVATE SERVER"), 10)

	local function bossOn() --[[ Line: 2759 ]]
		--[[
		Upvalues:
			[1] = ReplicatedStorage
		--]]
		return ReplicatedStorage:GetAttribute("BossOff") ~= true
	end

	local callback_17 = nil
	callback_17 = toggle(v_99, mark("IZANAMI"), 1, ReplicatedStorage:GetAttribute("BossOff") ~= true, function(param_101) --[[ Line: 2763 ]]
		--[[
		Upvalues:
			[1] = ReplicatedStorage
			[2] = callback_17
		--]]
		local v_100 = ReplicatedStorage:FindFirstChild("Remotes")

		if v_100 then
			v_100 = v_100:FindFirstChild("PrivateServer")
		end

		if v_100 and v_100:IsA("RemoteEvent") then
			v_100:FireServer("Boss", param_101)
		end

		task.delay(1.5, function() --[[ Line: 2769 ]]
			--[[
			Upvalues:
				[1] = callback_17
				[2] = ReplicatedStorage
			--]]
			callback_17(ReplicatedStorage:GetAttribute("BossOff") ~= true)
		end)
	end)
	ReplicatedStorage:GetAttributeChangedSignal("BossOff"):Connect(function() --[[ Line: 2773 ]]
		--[[
		Upvalues:
			[1] = callback_17
			[2] = ReplicatedStorage
		--]]
		callback_17(ReplicatedStorage:GetAttribute("BossOff") ~= true)
	end)
	local BossNote = Instance.new("Frame")
	BossNote.Name = "BossNote"
	BossNote.BackgroundTransparency = 1
	BossNote.Size = UDim2.fromOffset(380, 0)
	BossNote.AutomaticSize = Enum.AutomaticSize.Y
	BossNote.LayoutOrder = 2
	local label_17 = Instance.new("TextLabel")
	label_17.BackgroundTransparency = 1
	label_17.Text = ""
	label_17.TextSize = 13
	label_17.FontFace = font_2
	label_17.TextColor3 = color_2
	label_17.TextXAlignment = Enum.TextXAlignment.Left
	label_17.AutomaticSize = Enum.AutomaticSize.XY
	label_17.Parent = BossNote
	label_17.AutomaticSize = Enum.AutomaticSize.Y
	label_17.Size = UDim2.fromOffset(360, 0)
	label_17.TextWrapped = true
	Language.bind(label_17, mark("Off: no boss fight, no night haunting, temple gate open all night."))
	BossNote.Parent = v_99

	local function botsOn() --[[ Line: 2789 ]]
		--[[
		Upvalues:
			[1] = ReplicatedStorage
		--]]
		return ReplicatedStorage:GetAttribute("BotsOff") ~= true
	end

	local callback_18 = nil
	callback_18 = toggle(v_99, mark("BOTS"), 3, ReplicatedStorage:GetAttribute("BotsOff") ~= true, function(param_102) --[[ Line: 2793 ]]
		--[[
		Upvalues:
			[1] = ReplicatedStorage
			[2] = callback_18
		--]]
		local v_101 = ReplicatedStorage:FindFirstChild("Remotes")

		if v_101 then
			v_101 = v_101:FindFirstChild("PrivateServer")
		end

		if v_101 and v_101:IsA("RemoteEvent") then
			v_101:FireServer("Bots", param_102)
		end

		task.delay(1.5, function() --[[ Line: 2799 ]]
			--[[
			Upvalues:
				[1] = callback_18
				[2] = ReplicatedStorage
			--]]
			callback_18(ReplicatedStorage:GetAttribute("BotsOff") ~= true)
		end)
	end)
	ReplicatedStorage:GetAttributeChangedSignal("BotsOff"):Connect(function() --[[ Line: 2803 ]]
		--[[
		Upvalues:
			[1] = callback_18
			[2] = ReplicatedStorage
		--]]
		callback_18(ReplicatedStorage:GetAttribute("BotsOff") ~= true)
	end)
	local BotsNote = BossNote:Clone()
	BotsNote.Name = "BotsNote"
	BotsNote.LayoutOrder = 4
	Language.bind(BotsNote:FindFirstChildWhichIsA("TextLabel"), mark("Off: no bots in the main arena or the beginners\' ring."))
	BotsNote.Parent = v_99
	item(v_99, mark("BACK"), 99, function() --[[ Line: 2812 ]]
		--[[
		Upvalues:
			[1] = show
		--]]
		show("Settings")
	end)
	ShamisenTable.PrivateServer = v_98
	local state_table_9 = {
		["string"] = nil,
		["ON"] = nil,
		["colourOf"] = nil,
		["AbsoluteSize"] = nil,
		["TOUCH SENSITIVITY"] = nil,
		["‹"] = nil,
		["Next"] = nil,
		["Choice"] = nil,
		["choice"] = nil,
		["full"] = nil,
		["Subpage"] = subpage,
		["Item"] = item,
		["Toggle"] = toggle,
		["Text"] = text_3,
		["RowDot"] = rowDot,
		["Ink"] = color,
		["Soft"] = color_2,
		["Regular"] = font_2,
		["Bold"] = font_3,
		["Show"] = show
	}
	ShamisenTable.AimDot = AimDotPage.build(state_table_9)
	local v_102, capturedVar_u_103 = subpage("Camera", mark("CAMERA"), 10, 84)
	local Hint_2 = Instance.new("TextLabel")
	Hint_2.BackgroundTransparency = 1
	Hint_2.Text = ""
	Hint_2.TextSize = 13
	Hint_2.FontFace = font_2
	Hint_2.TextColor3 = color_4
	Hint_2.TextXAlignment = Enum.TextXAlignment.Left
	Hint_2.AutomaticSize = Enum.AutomaticSize.XY
	Hint_2.Parent = v_102
	Hint_2.Name = "Hint"
	Hint_2.Position = UDim2.fromOffset(0, 62)
	local Custom = camera_2.Custom
	local collection_38 = {}
	local capturedVar_u_104 = nil

	local function refreshCamera() --[[ Line: 2852 ]]
		--[[
		Upvalues:
			[1] = Settings
			[2] = CameraViews
			[3] = collection_38
			[4] = capturedVar_u_104
			[5] = Language
			[6] = Hint_2
			[7] = mark
		--]]
		local CameraView = Settings.CameraView
		local flag_72 = CameraViews.isCustom(CameraView)
		local entry_7 = CameraViews.seat(CameraView)

		for index_35, collection_39 in collection_38 do
			collection_39.Set(entry_7[index_35])
			collection_39.Off(not flag_72)
		end

		capturedVar_u_104.Visible = flag_72

		if flag_72 then
			flag_72 = mark("Your own view: the camera moves as you drag. Kept for next time.")
		else
			flag_72 = mark("A built-in view. Pick CUSTOM 1, 2 or 3 to make your own.")
		end

		Language.bind(Hint_2, flag_72)
	end

	choice(capturedVar_u_103, mark("VIEW"), 0, CameraViews.options(), camera_2.ViewNames, Settings.CameraView, function(param_103) --[[ Line: 2864 ]]
		--[[
		Upvalues:
			[1] = CameraViews
			[2] = refreshCamera
		--]]
		CameraViews.pick(param_103)
		refreshCamera()
	end, function() --[[ Line: 2867 ]]
		--[[
		Upvalues:
			[1] = Settings
		--]]
		return Settings.CameraView
	end, true)

	local function seatSlider(param_104: string, param_105: string, param_106: number, param_107: (...any) -> ...any) --[[ Line: 2870 ]]
		--[[
		Upvalues:
			[1] = Custom
			[2] = collection_38
			[3] = slider
			[4] = capturedVar_u_103
			[5] = CameraViews
			[6] = Settings
		--]]
		local Max = Custom[param_104]
		collection_38[param_104] = slider(capturedVar_u_103, param_105, param_106, Max.Min, Max.Max, CameraViews.seat(Settings.CameraView)[param_104], param_107, function(param_108) --[[ Line: 2872 ]]
			--[[
			Upvalues:
				[1] = Settings
				[2] = CameraViews
				[3] = param_104
			--]]
			local CameraView_2 = Settings.CameraView

			if CameraViews.isCustom(CameraView_2) then
				local v_105 = CameraViews.custom(CameraView_2)
				v_105[param_104] = param_108
				CameraViews.setCustom(CameraView_2, v_105)
			end
		end)
	end

	local function studs_2(param_109: number) --[[ Line: 2881 ]]
		return string.format("%.1f", param_109)
	end

	local v_106 = mark("DISTANCE")
	local Distance = Custom.Distance
	local text_9 = "Distance"
	collection_38.Distance = slider(capturedVar_u_103, v_106, 1, Distance.Min, Distance.Max, CameraViews.seat(Settings.CameraView).Distance, studs_2, function(param_110) --[[ Line: 2872 ]]
		--[[
		Upvalues:
			[1] = Settings
			[2] = CameraViews
			[3] = text_9
		--]]
		local CameraView_3 = Settings.CameraView

		if CameraViews.isCustom(CameraView_3) then
			local v_107 = CameraViews.custom(CameraView_3)
			v_107[text_9] = param_110
			CameraViews.setCustom(CameraView_3, v_107)
		end
	end)
	local v_108 = mark("HEIGHT")
	local Height = Custom.Height
	local text_10 = "Height"
	collection_38.Height = slider(capturedVar_u_103, v_108, 2, Height.Min, Height.Max, CameraViews.seat(Settings.CameraView).Height, studs_2, function(param_111) --[[ Line: 2872 ]]
		--[[
		Upvalues:
			[1] = Settings
			[2] = CameraViews
			[3] = text_10
		--]]
		local CameraView_4 = Settings.CameraView

		if CameraViews.isCustom(CameraView_4) then
			local v_109 = CameraViews.custom(CameraView_4)
			v_109[text_10] = param_111
			CameraViews.setCustom(CameraView_4, v_109)
		end
	end)
	local v_110 = mark("SIDE")

	local function v_111(flag_73) --[[ Line: 2886 ]]
		--[[
		Upvalues:
			[1] = t
		--]]
		if math.abs(flag_73) < 0.05 then
			return t("middle")
		else
			local state_table_10 = {
				["Text"] = nil,
				["n"] = string.format("%.1f", (math.abs(flag_73)))
			}

			if flag_73 > 0 then
				return t("{n} right", state_table_10)
			else
				return t("{n} left", state_table_10)
			end
		end
	end

	local Side = Custom.Side
	local text_11 = "Side"
	collection_38.Side = slider(capturedVar_u_103, v_110, 3, Side.Min, Side.Max, CameraViews.seat(Settings.CameraView).Side, v_111, function(param_112) --[[ Line: 2872 ]]
		--[[
		Upvalues:
			[1] = Settings
			[2] = CameraViews
			[3] = text_11
		--]]
		local CameraView_5 = Settings.CameraView

		if CameraViews.isCustom(CameraView_5) then
			local v_112 = CameraViews.custom(CameraView_5)
			v_112[text_11] = param_112
			CameraViews.setCustom(CameraView_5, v_112)
		end
	end)
	local v_113 = mark("LOOK AHEAD")
	local LookAt = Custom.LookAt
	local text_12 = "LookAt"
	collection_38.LookAt = slider(capturedVar_u_103, v_113, 4, LookAt.Min, LookAt.Max, CameraViews.seat(Settings.CameraView).LookAt, function(value_52) --[[ Line: 2893 ]]
		local v_114 = value_52 * 100 + 0.5
		return string.format("%d%%", (math.floor(v_114)))
	end, function(param_113) --[[ Line: 2872 ]]
		--[[
		Upvalues:
			[1] = Settings
			[2] = CameraViews
			[3] = text_12
		--]]
		local CameraView_6 = Settings.CameraView

		if CameraViews.isCustom(CameraView_6) then
			local v_115 = CameraViews.custom(CameraView_6)
			v_115[text_12] = param_113
			CameraViews.setCustom(CameraView_6, v_115)
		end
	end)
	capturedVar_u_104 = item(capturedVar_u_103, mark("RESET TO DEFAULTS"), 5, function() --[[ Line: 2896 ]]
		--[[
		Upvalues:
			[1] = Settings
			[2] = CameraViews
			[3] = CameraSeats
			[4] = refreshCamera
		--]]
		local CameraView_7 = Settings.CameraView

		if CameraViews.isCustom(CameraView_7) then
			CameraViews.setCustom(CameraView_7, CameraSeats.start())
			refreshCamera()
		end
	end)
	local callback_19 = toggle(capturedVar_u_103, mark("SEE THROUGH BODY"), 6, Settings.SeeThroughBody, function(param_114) --[[ Line: 2908 ]]
		--[[
		Upvalues:
			[1] = UIState
		--]]
		UIState.set("SeeThroughBody", param_114)
	end)
	local callback_20 = toggle(capturedVar_u_103, mark("CAMERA SHAKE"), 7, Settings.Shake, function(param_115) --[[ Line: 2914 ]]
		--[[
		Upvalues:
			[1] = UIState
		--]]
		UIState.set("Shake", param_115)
	end)
	local callback_21 = toggle(capturedVar_u_103, mark("IMPACT FRAMES"), 8, Settings.ImpactFrames, function(param_116) --[[ Line: 2917 ]]
		--[[
		Upvalues:
			[1] = UIState
		--]]
		UIState.set("ImpactFrames", param_116)
	end)
	item(capturedVar_u_103, mark("BACK"), 99, function() --[[ Line: 2920 ]]
		--[[
		Upvalues:
			[1] = show
		--]]
		show("Settings")
	end)

	local function drawCameraToggles() --[[ Line: 2923 ]]
		--[[
		Upvalues:
			[1] = callback_19
			[2] = Settings
			[3] = callback_20
			[4] = callback_21
		--]]
		callback_19(Settings.SeeThroughBody)
		callback_20(Settings.Shake)
		callback_21(Settings.ImpactFrames)
	end

	entryTable.Camera = { refreshCamera, drawCameraToggles }
	table.insert(collection_34, drawCameraToggles)
	Language.changed(refreshCamera)
	refreshCamera()
	ShamisenTable.Camera = v_102

	flag_14 = function() --[[ Line: 2939 ]]
		--[[
		Upvalues:
			[1] = collection_34
		--]]
		for index_36, collection_40 in collection_34 do
			collection_40()
		end
	end

	SettingsSave.loaded(function(collection_41) --[[ Line: 2944 ]]
		--[[
		Upvalues:
			[1] = entry
			[2] = flag_14
		--]]
		for index_37, collection_42 in collection_41 do
			entry[index_37] = collection_42
		end

		flag_14()
	end)
	show("Main")
	KatanaMenu.Parent = localPlayer:WaitForChild("PlayerGui")
	UIState.soundGroup()
	startMusic()
	task.spawn(function() --[[ Line: 2957 ]]
		--[[
		Upvalues:
			[1] = ReplicatedStorage
			[2] = Play
			[3] = Stats
		--]]
		local Remotes = ReplicatedStorage:WaitForChild("Remotes")
		Play = Remotes:WaitForChild("Play")
		Stats = Remotes:WaitForChild("Stats")
	end)
	UserInputService.InputChanged:Connect(function(input_3) --[[ Line: 2964 ]]
		--[[
		Upvalues:
			[1] = UIState
			[2] = settleHovers
		--]]
		if UIState.MenuOpen and input_3.UserInputType == Enum.UserInputType.MouseMovement then
			settleHovers()
		end
	end)
	MenuScroll.scrolled(function() --[[ Line: 2970 ]]
		--[[
		Upvalues:
			[1] = UIState
			[2] = settleHovers
		--]]
		if UIState.MenuOpen then
			settleHovers()
		end
	end)

	for index_38, entry_8 in { "Family", "Given" } do
		localPlayer:GetAttributeChangedSignal(entry_8):Connect(function() --[[ Line: 2978 ]]
			--[[
			Upvalues:
				[1] = refreshShopButton
				[2] = UIState
				[3] = refreshYou
			--]]
			refreshShopButton()

			if UIState.MenuOpen then
				refreshYou()
			end
		end)
	end

	UserInputService.InputBegan:Connect(function(input_4, flag_74) --[[ Line: 2986 ]]
		--[[
		Upvalues:
			[1] = Keybinds
			[2] = UIState
			[3] = setOpen_2
			[4] = spawnInArenaTable
		--]]
		if Keybinds.handled(input_4, flag_74) or not UIState.Playing then
			return
		elseif Keybinds.is(input_4, "Menu") then
			setOpen_2(not UIState.MenuOpen)
		elseif Keybinds.is(input_4, "CameraSwitch") and not UIState.inputBlocked() then
			spawnInArenaTable.switchCamera()
		end
	end)

	if RunService:IsStudio() then
		local StudioMenuInput = Instance.new("BindableFunction")
		StudioMenuInput.Name = "StudioMenuInput"
		local state_table_11 = {
			["is"] = "Sensitivity",
			["Menu"] = "Sensitivity",
			["CameraSwitch"] = "Sensitivity",
			["inputBlocked"] = "Interface",
			["switchCamera"] = "Interface",
			["pageOf"] = "Controls"
		}
		local state_table_12 = {
			["clamp"] = true,
			["boosts"] = true,
			["InputBegan"] = true,
			["None"] = true,
			["Block"] = true,
			["Remotes"] = true,
			["onDojo"] = true,
			["COOLDOWN {time}"] = true,
			["ShowCursor"] = true,
			["Items"] = true,
			["PASS"] = true,
			["UIPadding"] = true,
			["Min"] = true,
			["Family"] = true,
			["CAMERA SENSITIVITY"] = true,
			["MusicVolume"] = true
		}

		local function pageOf(param_117: string) --[[ Line: 3006 ]]
			--[[
			Upvalues:
				[1] = state_table_11
				[2] = state_table_12
			--]]
			local param_118 = state_table_11[param_117] or param_117

			if state_table_12[param_118] then
				return param_118
			else
				return nil
			end
		end

		local function OnInvoke(self_10: string, ...) --[[ Line: 3010 ]]
			--[[
			Upvalues:
				[1] = spawnInArenaTable
				[2] = UIState
				[3] = param_2
				[4] = collectionState
				[5] = KatanaMenu
				[6] = Shop
				[7] = reportSettings
				[8] = SettingsSave
				[9] = CameraViews
				[10] = setOpen_2
				[11] = refreshMainMenu
				[12] = flag_3
				[13] = localPlayer
				[14] = show
				[15] = pressPeace
				[16] = flag_5
				[17] = text
				[18] = state_table_11
				[19] = state_table_12
				[20] = MenuScroll
				[21] = collection_2
			--]]
			if self_10 == "CameraSwitch" then
				return spawnInArenaTable.switchCamera() or false
			end

			if self_10 == "Play" then
				if UIState.Playing or not (param_2 and param_2(false)) then
					spawnInArenaTable.play(false)
				else
					for index_39, collection_43 in collectionState do
						collection_43.Leave()
					end

					UIState.MenuOpen = false
					KatanaMenu.Enabled = false

					if Shop.isOpen() then
						task.spawn(Shop.close, true)
					end

					reportSettings()
					SettingsSave.flush()
					CameraViews.save()
				end
			elseif self_10 == "Dojo" then
				if not UIState.Playing then
					if UIState.Playing or not (param_2 and param_2(true)) then
						spawnInArenaTable.play(true)
					else
						for index_40, collection_44 in collectionState do
							collection_44.Leave()
						end

						UIState.MenuOpen = false
						KatanaMenu.Enabled = false

						if Shop.isOpen() then
							task.spawn(Shop.close, true)
						end

						reportSettings()
						SettingsSave.flush()
						CameraViews.save()
					end
				end
			elseif self_10 == "MainMenu" then
				setOpen_2(true)
				refreshMainMenu()

				if UIState.Playing and not (flag_3 and flag_3:GetAttribute("Off")) then
					spawnInArenaTable.toTitle()
				end
			elseif self_10 == "PlayNow" then
				spawnInArenaTable.play()
			elseif self_10 == "Open" then
				setOpen_2(true)
			elseif self_10 == "Close" then
				for index_41, collection_45 in collectionState do
					collection_45.Leave()
				end

				UIState.MenuOpen = false
				KatanaMenu.Enabled = false

				if Shop.isOpen() then
					task.spawn(Shop.close, true)
				end

				reportSettings()
				SettingsSave.flush()
				CameraViews.save()
			elseif self_10 == "Shop" then
				setOpen_2(true)

				if not Shop.isOpen() then
					local Family_5 = localPlayer:GetAttribute("Family")
					local flag_75

					if type(Family_5) == "string" then
						flag_75 = Family_5 ~= ""
					else
						flag_75 = false
					end

					if flag_75 then
						task.spawn(function() --[[ Line: 1103 ]]
							--[[
							Upvalues:
								[1] = Shop
								[2] = UIState
								[3] = KatanaMenu
								[4] = show
							--]]
							Shop.open(function() --[[ Line: 1104 ]]
								--[[
								Upvalues:
									[1] = UIState
									[2] = KatanaMenu
									[3] = show
								--]]
								if UIState.MenuOpen then
									KatanaMenu.Enabled = true
									show("Main")
								end
							end, function() --[[ Line: 1109 ]]
								--[[
								Upvalues:
									[1] = KatanaMenu
								--]]
								KatanaMenu.Enabled = false
							end)
						end)
					end
				end
			else
				if self_10 == "Peace" then
					setOpen_2(true)

					if select(1, ...) ~= "State" then
						pressPeace()
					end

					local Visible_2 = flag_5
					local Caption_5 = Visible_2:FindFirstChild("Caption")
					return {
						["LayoutOrder"] = nil,
						["bind"] = nil,
						["Caption"] = nil,
						["BorderSizePixel"] = nil,
						["Shown"] = Visible_2.Visible,
						["Words"] = Caption_5.Text,
						["TimeLeft"] = text.Text,
						["Off"] = Visible_2:GetAttribute("Off") == true
					}
				end

				local self_11 = state_table_11[self_10] or self_10

				if not state_table_12[self_11] then
					self_11 = nil
				end

				if self_11 then
					setOpen_2(true)
					local self_12 = state_table_11[self_10] or self_10

					if not state_table_12[self_12] then
						self_12 = nil
					end

					show(self_12)
				elseif self_10 == "Scroll" then
					local flag_76, v_116 = ...

					if typeof(flag_76) == "Instance" and flag_76:IsA("ScrollingFrame") then
						if type(v_116) == "number" then
							MenuScroll.scrollTo(flag_76, v_116)
						end

						return MenuScroll.state(flag_76)
					else
						for index_42, collection_46 in collection_2 do
							if collection_46.Page ~= flag_76 then
								continue
							end

							if type(v_116) == "number" then
								MenuScroll.scrollTo(collection_46.List, v_116)
							end

							return MenuScroll.state(collection_46.List)
						end

						return nil
					end
				end
			end

			return UIState.MenuOpen
		end
		StudioMenuInput.OnInvoke = OnInvoke

		StudioMenuInput.Parent = ReplicatedStorage
	end
end
spawnInArenaTable.start = start

local function switchCamera() --[[ Line: 3071 ]]
	--[[
	Upvalues:
		[1] = CameraViews
		[2] = Hud
		[3] = t
		[4] = SwordConfig
	--]]
	local flag_77 = CameraViews.cycle()

	if flag_77 then
		Hud.notice(t(SwordConfig.Camera.ViewNames[flag_77] or flag_77), 2)
	else
		Hud.notice(t("Camera switch: set a custom view in SETTINGS first."), 4)
	end

	return flag_77
end
spawnInArenaTable.switchCamera = switchCamera

return spawnInArenaTable
