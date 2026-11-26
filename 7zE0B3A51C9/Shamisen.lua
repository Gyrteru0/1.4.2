-- [[ game.StarterPlayer.StarterPlayerScripts.Client.Shamisen ]]
-- Decompiled with x2125.xyz
local GuiService = game:GetService("GuiService")
local Players = game:GetService("Players")
local ProximityPromptService = game:GetService("ProximityPromptService")
local ReplicatedStorage = game:GetService("ReplicatedStorage")
local RunService = game:GetService("RunService")
local TextService = game:GetService("TextService")
game:GetService("TweenService")
local UserInputService = game:GetService("UserInputService")
local Shared = ReplicatedStorage:WaitForChild("Shared")
local Controls = require(Shared.Controls)
local Lang = require(Shared.Lang)
local Shamisen = require(Shared.Shamisen)
local Hud = require(script.Parent.Hud)
local InputMode = require(script.Parent.InputMode)
local Keybinds = require(script.Parent.Keybinds)
local Language = require(script.Parent.Language)
local ScreenScale = require(script.Parent.ScreenScale)
local ShamisenLook = require(script.Parent.ShamisenLook)
local ShamisenPose = require(script.Parent.ShamisenPose)
local SwordController = require(script.Parent.SwordController)
local TouchLook = require(script.Parent.TouchLook)
local UIState = require(script.Parent.UIState)
local WalkEase = require(script.Parent.WalkEase)
local mark = Lang.mark
local t = Language.t
local toggleTable = {}
local vector2 = Vector2.new(440, 540)
local collection = { 95, 220, 345 }
local value = vector2.Y - 14 - 30
local value_2 = vector2.X * 0.784
local collectionTable = { collection[1] / vector2.X, collection[2] / vector2.X, collection[3] / vector2.X }
local INK = TouchLook.INK
local PAPER = TouchLook.PAPER
local RED = TouchLook.RED
local color = Color3.fromRGB(230, 212, 156)
local color_2 = Color3.fromRGB(255, 244, 205)
local color_3 = Color3.fromRGB(234, 224, 198)
local color_4 = Color3.fromRGB(124, 66, 50)
local color_5 = Color3.fromRGB(92, 48, 38)
local color_6 = Color3.fromRGB(44, 21, 16)
local color_7 = Color3.fromRGB(242, 234, 214)
local color_8 = Color3.fromRGB(221, 208, 183)
local color_9 = Color3.fromRGB(226, 142, 66)
local color_10 = Color3.fromRGB(170, 86, 32)
local color_11 = Color3.fromRGB(236, 212, 158)
local color_12 = Color3.fromRGB(178, 144, 90)
local color_13 = Color3.fromRGB(236, 196, 108)
local color_14 = Color3.fromRGB(160, 116, 46)
local color_15 = Color3.fromRGB(140, 34, 34)
local color_16 = Color3.fromRGB(26, 13, 10)
local color_17 = Color3.fromRGB(244, 236, 216)
local color_18 = Color3.fromRGB(196, 38, 34)
local color_19 = Color3.fromRGB(32, 26, 22)
local color_20 = Color3.fromRGB(255, 170, 150)
local font = Font.new("rbxasset://fonts/families/JosefinSans.json", Enum.FontWeight.Regular)
local entry = {
	[Enum.KeyCode.One] = "A",
	[Enum.KeyCode.Two] = "B",
	[Enum.KeyCode.Three] = "C"
}
local vector2_2 = Vector2.new(46, 36)
local localPlayer = Players.LocalPlayer
local Shamisen_2 = nil
local flag = false
local flag_2 = false
local flag_3 = false
local flag_4 = nil
local capturedVar_u_1 = {}
local X = nil
local entryTable = {}
local v_u_2 = false
local v_u_3 = false
local flag_5 = false
local param = nil
local flag_6 = nil
local state_table = nil
local entryState = {}
local entryData = {}
local entry_2 = {}
local entry_3 = {}
local flag_7 = nil
local TouchControlsEnabled = nil
local Enabled = nil
local cframe = nil
local entry_4 = {}
local entry_5 = {}
local collectionState = {}
local Shamisen_3 = nil
local ShamisenTop = nil
local Keys = nil
local Touch = nil
local Bachi = nil
local capturedVar_u_4 = nil
local capturedVar_u_5 = nil
local TouchSustainTable = {}
local value_3 = nil
local capturedVar_u_6 = nil
local capturedVar_u_7 = nil
local flag_8 = nil
local Strings = nil
local Lying = nil
local v_u_8 = nil
local collectionData = {}
local value_4 = -1
local collection_2 = {}
local frame = nil
local frame_2 = nil
local value_5 = nil
local PutAway = nil
local Words = nil

local function body() --[[ Line: 329 ]]
	--[[
	Upvalues:
		[1] = localPlayer
	--]]
	local character = localPlayer.Character
	local v_9

	if character then
		v_9 = character:FindFirstChildOfClass("Humanoid")
	else
		v_9 = character
	end

	local v_10

	if character then
		v_10 = character:FindFirstChild("HumanoidRootPart")
	else
		v_10 = character
	end

	if v_9 == nil or (v_9.Health <= 0 or (v_10 == nil or not v_10:IsA("BasePart"))) then
		return nil, nil, nil
	else
		return character, v_9, v_10
	end
end

local function spotOf(flag_9: number) --[[ Line: 341 ]]
	--[[
	Upvalues:
		[1] = entryTable
		[2] = Shamisen
	--]]
	for index = #entryTable, 1, -1 do
		local flag_10, v_11 = Shamisen.keySpot(entryTable[index])

		if flag_10 ~= flag_9 then
			continue
		end

		return v_11
	end

	return 0
end

local function refusal() --[[ Line: 353 ]]
	--[[
	Upvalues:
		[1] = localPlayer
		[2] = Shamisen
		[3] = mark
		[4] = UIState
	--]]
	if localPlayer:GetAttribute(Shamisen.PASS) == true then
		local character_2 = localPlayer.Character
		local v_12

		if character_2 then
			v_12 = character_2:FindFirstChildOfClass("Humanoid")
		else
			v_12 = character_2
		end

		local v_13

		if character_2 then
			v_13 = character_2:FindFirstChild("HumanoidRootPart")
		else
			v_13 = character_2
		end

		if v_12 == nil or (v_12.Health <= 0 or (v_13 == nil or not v_13:IsA("BasePart"))) then
			character_2 = nil
		end

		if character_2 == nil then
			return mark("Not while dead.")
		elseif UIState.InDojo then
			return mark("Not in the dojo.")
		elseif UIState.Forging then
			return mark("Not at the forge.")
		elseif localPlayer:GetAttribute("Duel") == nil then
			return nil
		else
			return mark("Not in a 1v1.")
		end
	else
		return mark("Needs the Shamisen pass.")
	end
end

local function shakeLine(flag_11: userdata?) --[[ Line: 372 ]]
	--[[
	Upvalues:
		[1] = collectionState
	--]]
	if flag_11 then
		collectionState[flag_11] = os.clock()
	end
end

local function pluck(flag_12: number, param_2: number, param_3: boolean) --[[ Line: 379 ]]
	--[[
	Upvalues:
		[1] = localPlayer
		[2] = entry_3
		[3] = UIState
		[4] = Shamisen
		[5] = entryTable
		[6] = v_u_2
		[7] = v_u_3
		[8] = flag_5
		[9] = InputMode
		[10] = ShamisenLook
		[11] = state_table
		[12] = entryState
		[13] = entryData
		[14] = entry_2
		[15] = collectionData
		[16] = collectionState
		[17] = Shamisen_2
	--]]
	local character_3 = localPlayer.Character

	if character_3 then
		local v_19 = character_3:FindFirstChildOfClass("Humanoid")
	else
		local v_19 = character_3
	end

	if character_3 then
		local v_18 = character_3:FindFirstChild("HumanoidRootPart")
	else
		local v_18 = character_3
	end

	if v_19 == nil or (v_19.Health <= 0 or (v_18 == nil or not v_18:IsA("BasePart"))) then
		character_3 = nil
	end

	if character_3 == nil then
		return
	end

	local v_18 = os.clock()

	for index_2 = #entry_3, 1, -1 do
		if v_18 - entry_3[index_2] <= 1 then
			continue
		end

		table.remove(entry_3, index_2)
	end

	if #entry_3 >= 24 then
		return
	end

	local v_19 = entry_3
	table.insert(v_19, v_18)
	v_19 = UIState.Settings
	local ShamisenTuning = v_19.ShamisenTuning
	local ShamisenScale = v_19.ShamisenScale
	local _, value_7

	for index_3 = #entryTable, 1, -1 do
		local v_20
		v_19, v_20 = Shamisen.keySpot(entryTable[index_3])

		if v_19 ~= flag_12 then
			continue
		end

		local v_22
		v_22, v_19 = v_1(ShamisenTuning, ShamisenScale, flag_12, v_20, v_u_2)
		local value_6 = Shamisen.loudness(param_2, param_3)
		local flag_13 = not v_u_3 and flag_5

		if flag_13 then
			flag_13 = InputMode.isTouch()
		end

		ShamisenLook.play(character_3, flag_12, v_22, v_19, value_6, param_3, flag_13)
		state_table = {
			["clock"] = nil,
			["shakeLine"] = nil,
			["String"] = flag_12,
			["At"] = v_18
		}
		entryState[flag_12] = v_18
		entryData[flag_12] = v_18
		entry_2[flag_12] = v_22
		local flag_14 = collectionData[flag_12]

		if flag_14 then
			collectionState[flag_14] = os.clock()
		end

		if Shamisen_2 then
			value_7 = value_6 * 100 + 0.5
			Shamisen_2:FireServer("Note", flag_12, v_22, v_19, math.floor(value_7) / 100, param_3, workspace:GetServerTimeNow(), flag_13)
		end

		return
	end

	local v_22
	v_22, v_19 = Shamisen.pitchOf(ShamisenTuning, ShamisenScale, flag_12, 0, v_u_2)
	local value_6 = Shamisen.loudness(param_2, param_3)
	local flag_13 = not v_u_3 and flag_5

	if flag_13 then
		flag_13 = InputMode.isTouch()
	end

	ShamisenLook.play(character_3, flag_12, v_22, v_19, value_6, param_3, flag_13)
	state_table = {
		["clock"] = nil,
		["shakeLine"] = nil,
		["String"] = flag_12,
		["At"] = v_18
	}
	entryState[flag_12] = v_18
	entryData[flag_12] = v_18
	entry_2[flag_12] = v_22
	local flag_14 = collectionData[flag_12]

	if flag_14 then
		collectionState[flag_14] = os.clock()
	end

	if Shamisen_2 then
		value_7 = value_6 * 100 + 0.5
		Shamisen_2:FireServer("Note", flag_12, v_22, v_19, math.floor(value_7) / 100, param_3, workspace:GetServerTimeNow(), flag_13)
	end
end

local function fingered(flag_15: number, flag_16: boolean) --[[ Line: 414 ]]
	--[[
	Upvalues:
		[1] = localPlayer
		[2] = UIState
		[3] = Shamisen
		[4] = entryTable
		[5] = v_u_2
		[6] = entryState
		[7] = entry_2
		[8] = ShamisenLook
		[9] = Shamisen_2
		[10] = ShamisenPose
	--]]
	local character_4 = localPlayer.Character

	if character_4 then
		local v_24 = character_4:FindFirstChildOfClass("Humanoid")
	else
		local v_24 = character_4
	end

	if character_4 then
		local v_27 = character_4:FindFirstChild("HumanoidRootPart")
	else
		local v_27 = character_4
	end

	if v_24 == nil or (v_24.Health <= 0 or (v_27 == nil or not v_27:IsA("BasePart"))) then
		character_4 = nil
	end

	if character_4 == nil then
		return
	end

	local v_27 = UIState.Settings
	local ShamisenTuning_2 = v_27.ShamisenTuning
	local ShamisenScale_2 = v_27.ShamisenScale

	for index_4 = #entryTable, 1, -1 do
		local v_28
		v_27, v_28 = Shamisen.keySpot(entryTable[index_4])

		if v_27 ~= flag_15 then
			continue
		end

		local v_30
		v_27, v_30 = v_24(ShamisenTuning_2, ShamisenScale_2, flag_15, v_28, v_u_2)
		local value_8 = entryState[flag_15]

		if flag_16 and (value_8 and (os.clock() - value_8 <= Shamisen.RingFor and entry_2[flag_15] ~= v_27)) then
			entry_2[flag_15] = v_27
			ShamisenLook.slide(character_4, flag_15, v_27, v_30)

			if Shamisen_2 then
				Shamisen_2:FireServer("Slide", flag_15, v_27, v_30, workspace:GetServerTimeNow())
				return
			end
		else
			ShamisenPose.hold(character_4, v_30)
		end

		return
	end

	local v_30
	v_27, v_30 = Shamisen.pitchOf(ShamisenTuning_2, ShamisenScale_2, flag_15, 0, v_u_2)
	local value_8 = entryState[flag_15]

	if flag_16 and (value_8 and (os.clock() - value_8 <= Shamisen.RingFor and entry_2[flag_15] ~= v_27)) then
		entry_2[flag_15] = v_27
		ShamisenLook.slide(character_4, flag_15, v_27, v_30)

		if Shamisen_2 then
			Shamisen_2:FireServer("Slide", flag_15, v_27, v_30, workspace:GetServerTimeNow())
			return
		end
	else
		ShamisenPose.hold(character_4, v_30)
	end
end

local function lastString() --[[ Line: 434 ]]
	--[[
	Upvalues:
		[1] = state_table
	--]]
	return not state_table and 1 or state_table.String
end

local function press(param_4: number) --[[ Line: 438 ]]
	--[[
	Upvalues:
		[1] = entryTable
		[2] = fingered
		[3] = Shamisen
	--]]
	local flag_17 = table.find(entryTable, param_4)

	if flag_17 then
		table.remove(entryTable, flag_17)
	end

	table.insert(entryTable, param_4)
	fingered(Shamisen.keySpot(param_4), true)
end

local function release(param_5: number) --[[ Line: 450 ]]
	--[[
	Upvalues:
		[1] = entryTable
		[2] = fingered
		[3] = Shamisen
	--]]
	local flag_18 = table.find(entryTable, param_5)

	if flag_18 then
		table.remove(entryTable, flag_18)
		fingered(Shamisen.keySpot(param_5), true)
	end
end

local function cross(entityState, entityStateTable, param_6: number, value_9: number, value_10: number, value_11: number, param_7: number?) --[[ Line: 468 ]]
	--[[
	Upvalues:
		[1] = pluck
	--]]
	local value_12 = value_10 - value_9
	local v_31 = math.abs(value_12) / math.max(value_11, 0.004166666666666667) / (entityStateTable[2] - entityStateTable[1])

	for index_5, entry_6 in value_9 <= value_10 and { 1, 2, 3 } or { 3, 2, 1 } do
		local value_13 = entityStateTable[entry_6]
		local flag_19 = entityState[entry_6]
		local param_8

		if flag_19 == nil then
			param_8 = math.max(param_7 or param_6, param_6)
		else
			param_8 = param_6
		end

		local flag_20

		if value_13 + param_8 <= value_10 then
			flag_20 = true
		elseif value_10 <= value_13 - param_8 then
			flag_20 = false
		else
			flag_20 = flag_19
		end

		if flag_20 == nil or flag_20 == flag_19 then
			continue
		end

		entityState[entry_6] = flag_20

		if flag_19 ~= nil then
			pluck(entry_6, v_31, flag_20)
		end
	end
end

local function sidesAt(entityStateState, param_9: number) --[[ Line: 491 ]]
	return { entityStateState[1] < param_9, entityStateState[2] < param_9, entityStateState[3] < param_9 }
end

local function stringAt(collection_3, flag_21: number, value_14: number) --[[ Line: 496 ]]
	for index_6, collection_4 in collection_3 do
		local v_32 = value_14 - collection_4
		local flag_22 = math.abs(v_32)

		if flag_22 > flag_21 then
			continue
		end

		local index_7 = index_6
		flag_21 = flag_22
	end

	return nil
end

local function pointerPoint() --[[ Line: 508 ]]
	--[[
	Upvalues:
		[1] = UserInputService
		[2] = GuiService
	--]]
	return UserInputService:GetMouseLocation() - GuiService:GetGuiInset()
end

local function bodyShares(value_15: userdata) --[[ Line: 513 ]]
	--[[
	Upvalues:
		[1] = Strings
	--]]
	return (value_15 - Strings.AbsolutePosition) / Strings.AbsoluteSize
end

local function onGround(X_2: userdata) --[[ Line: 518 ]]
	local flag_23

	if X_2.X >= 0 and (X_2.X <= 1 and X_2.Y >= 0) then
		flag_23 = X_2.Y <= 1
	else
		flag_23 = false
	end

	return flag_23
end

local function pluckingByKey() --[[ Line: 525 ]]
	--[[
	Upvalues:
		[1] = UIState
		[2] = InputMode
	--]]
	local flag_24

	if UIState.Settings.ShamisenPluckKeys == true then
		flag_24 = not InputMode.isTouch()
	else
		flag_24 = false
	end

	return flag_24
end

local function pointing() --[[ Line: 530 ]]
	--[[
	Upvalues:
		[1] = flag
		[2] = InputMode
		[3] = UIState
		[4] = GuiService
	--]]
	local flag_25 = flag and not (InputMode.isTouch() or UIState.MenuOpen)

	if flag_25 then
		flag_25 = not GuiService.MenuIsOpen
	end

	return flag_25
end

local function click(X_3: userdata) --[[ Line: 538 ]]
	--[[
	Upvalues:
		[1] = flag_4
		[2] = capturedVar_u_1
		[3] = collectionTable
		[4] = value_2
		[5] = pluck
	--]]
	local flag_26

	if X_3.X >= 0 and (X_3.X <= 1 and X_3.Y >= 0) then
		flag_26 = X_3.Y <= 1
	else
		flag_26 = false
	end

	if flag_26 then
		flag_26 = 1 - X_3.Y
		flag_4 = flag_26
		local collection_5 = collectionTable
		capturedVar_u_1 = { collection_5[1] < flag_26, collection_5[2] < flag_26, collection_5[3] < flag_26 }
		local flag_27 = 18 / value_2

		for index_8, collection_6 in collectionTable do
			local v_33 = flag_26 - collection_6
			local flag_28 = math.abs(v_33)

			if flag_28 > flag_27 then
				continue
			end

			local index_9 = index_8
			flag_27 = flag_28
		end

		if nil then
			capturedVar_u_1[index_9] = nil
			pluck(index_9, 6, true)
		end
	end
end

local function mouse(self: userdata, param_10: number) --[[ Line: 557 ]]
	--[[
	Upvalues:
		[1] = flag
		[2] = InputMode
		[3] = UIState
		[4] = GuiService
		[5] = flag_4
		[6] = X
		[7] = UserInputService
		[8] = Strings
		[9] = flag_3
		[10] = capturedVar_u_1
		[11] = collectionTable
		[12] = cross
		[13] = value_2
	--]]
	local flag_29 = flag and not (InputMode.isTouch() or UIState.MenuOpen)

	if flag_29 then
		flag_29 = not GuiService.MenuIsOpen
	end

	if flag_29 then
		local X_4 = (UserInputService:GetMouseLocation() - GuiService:GetGuiInset() - Strings.AbsolutePosition) / Strings.AbsoluteSize
		local flag_30

		if X_4.X >= 0 and (X_4.X <= 1 and X_4.Y >= 0) then
			flag_30 = X_4.Y <= 1
		else
			flag_30 = false
		end

		local v_34

		if flag_30 then
			v_34 = X_4
		else
			v_34 = nil
		end

		X = v_34

		if flag_30 and flag_3 then
			flag_30 = 1 - X_4.Y

			if flag_4 == nil then
				flag_4 = flag_30
				v_34 = collectionTable
				capturedVar_u_1 = { v_34[1] < flag_30, v_34[2] < flag_30, v_34[3] < flag_30 }
			else
				cross(capturedVar_u_1, collectionTable, 6 / value_2, X_4, flag_30, param_10, 18 / value_2)
				flag_4 = flag_30
			end
		else
			flag_4 = nil
			return
		end
	else
		flag_4 = nil
		X = nil
		return
	end
end
toggleTable.mouse = mouse

local function inside(AbsolutePosition: userdata, value_16: userdata) --[[ Line: 581 ]]
	local X_5 = (value_16 - AbsolutePosition.AbsolutePosition) / AbsolutePosition.AbsoluteSize

	if X_5.X < 0 or (X_5.X > 1 or (X_5.Y < 0 or X_5.Y > 1)) then
		return nil
	else
		return X_5
	end
end

local function padAt(value_17: userdata) --[[ Line: 590 ]]
	--[[
	Upvalues:
		[1] = collection_2
	--]]
	for index_10, collection_7 in collection_2 do
		if not collection_7.Visible then
			continue
		end

		local X_6 = (value_17 - collection_7.AbsolutePosition) / collection_7.AbsoluteSize

		if X_6.X < 0 or (X_6.X > 1 or (X_6.Y < 0 or X_6.Y > 1)) then
			X_6 = nil
		end

		if X_6 then
			return index_10
		end
	end

	return nil
end

local function holdKey(flag_31: string, flag_32: boolean) --[[ Line: 603 ]]
	--[[
	Upvalues:
		[1] = UIState
		[2] = v_u_3
		[3] = v_u_2
		[4] = fingered
		[5] = state_table
	--]]
	local flag_33 = UIState.Settings.ShamisenToggleKeys == true

	if flag_33 and not flag_32 then
		return
	elseif flag_31 == "Sustain" then
		if flag_33 then
			flag_32 = not v_u_3
		end

		v_u_3 = flag_32
	else
		if flag_33 then
			flag_32 = not v_u_2
		end

		if flag_32 ~= v_u_2 then
			v_u_2 = flag_32
			fingered(not state_table and 1 or state_table.String, true)
		end
	end
end

local function onTouch(param_11, value_18: userdata, flag_34: string) --[[ Line: 624 ]]
	--[[
	Upvalues:
		[1] = flag
		[2] = InputMode
		[3] = UIState
		[4] = entry_4
		[5] = frame_2
		[6] = flag_5
		[7] = Strings
		[8] = collectionTable
		[9] = value_2
		[10] = pluck
		[11] = frame
		[12] = v_u_2
		[13] = fingered
		[14] = state_table
		[15] = collection_2
		[16] = entryTable
		[17] = Shamisen
		[18] = cross
	--]]
	if not flag or (not InputMode.isTouch() or UIState.MenuOpen) then
		return
	end

	local AbsoluteSize = entry_4[param_11]
	local v_35

	if flag_34 == "Began" then
		local AbsolutePosition_2 = frame_2
		v_35 = AbsolutePosition_2.AbsolutePosition
		local v_44 = AbsolutePosition_2.AbsoluteSize
		AbsolutePosition_2 = (value_18 - v_35) / v_44

		if AbsolutePosition_2.X < 0 or (AbsolutePosition_2.X > 1 or (AbsolutePosition_2.Y < 0 or AbsolutePosition_2.Y > 1)) then
			AbsolutePosition_2 = nil
		end

		if AbsolutePosition_2 then
			flag_5 = not flag_5
			entry_4[param_11] = {
				["BasePart"] = "Sustain",
				["body"] = nil,
				["At"] = os.clock()
			}
			return
		end
	end

	if flag_34 ~= "Began" then
		if flag_34 ~= "Moved" or not AbsoluteSize then
			if flag_34 == "Ended" and AbsoluteSize then
				entry_4[param_11] = nil

				if AbsoluteSize.Kind == "Pad" then
					local v_44 = table.find(entryTable, AbsoluteSize.Pad)

					if v_44 then
						table.remove(entryTable, v_44)
						fingered(Shamisen.keySpot(AbsolutePosition_2), true)
						return
					end
				elseif AbsoluteSize.Kind == "Octave" then
					v_u_2 = false
					fingered(not state_table and 1 or state_table.String, true)
				end
			end

			return
		end

		if AbsoluteSize.Kind == "Strings" then
			local AbsolutePosition_2 = 1 - ((value_18 - Strings.AbsolutePosition) / Strings.AbsoluteSize).Y
			local v_44 = math.clamp(AbsolutePosition_2, 0, 1)
			AbsolutePosition_2 = os.clock()
			cross(AbsoluteSize.Sides, collectionTable, 6 / value_2, AbsoluteSize.Y, v_44, AbsolutePosition_2 - AbsoluteSize.At, 18 / value_2)
			AbsoluteSize.Y = v_44
			AbsoluteSize.At = AbsolutePosition_2
			return
		end

		if AbsoluteSize.Kind == "Pad" then
			for index_11, collection_8 in collection_2 do
				if not collection_8.Visible then
					continue
				end

				v_35 = (value_18 - collection_8.AbsolutePosition) / collection_8.AbsoluteSize

				if v_35.X < 0 or (v_35.X > 1 or (v_35.Y < 0 or v_35.Y > 1)) then
					v_35 = nil
				end

				if v_35 then
					if index_11 and index_11 ~= AbsoluteSize.Pad then
						local v_44 = table.find(entryTable, AbsoluteSize.Pad)

						if v_44 then
							table.remove(entryTable, v_44)
							fingered(Shamisen.keySpot(v_2), true)
						end

						AbsoluteSize.Pad = index_11
						local AbsolutePosition_2 = table.find(entryTable, index_11)

						if AbsolutePosition_2 then
							table.remove(entryTable, AbsolutePosition_2)
						end

						table.insert(entryTable, index_11)
						fingered(Shamisen.keySpot(index_11), true)
						return
					end

					return
				end
			end

			local index_11 = nil

			if index_11 and index_11 ~= AbsoluteSize.Pad then
				local v_44 = table.find(entryTable, AbsoluteSize.Pad)

				if v_44 then
					table.remove(entryTable, v_44)
					fingered(Shamisen.keySpot(v_2), true)
				end

				AbsoluteSize.Pad = index_11
				local AbsolutePosition_2 = table.find(entryTable, index_11)

				if AbsolutePosition_2 then
					table.remove(entryTable, AbsolutePosition_2)
				end

				table.insert(entryTable, index_11)
				fingered(Shamisen.keySpot(index_11), true)
				return
			end

			return
		end

		return
	end

	local v_41 = Strings
	local AbsolutePosition_2 = v_41.AbsolutePosition
	AbsoluteSize = v_41.AbsoluteSize
	v_41 = (value_18 - AbsolutePosition_2) / AbsoluteSize

	if v_41.X < 0 or (v_41.X > 1 or (v_41.Y < 0 or v_41.Y > 1)) then
		v_41 = nil
	end

	if v_41 then
		local value_19 = 1 - v_41.Y
		v_41 = collectionTable
		local v_42 = { v_41[1] < value_19, v_41[2] < value_19, v_41[3] < value_19 }
		v_35 = 18 / value_2

		for index_12, collection_9 in collectionTable do
			local v_43 = value_19 - collection_9
			local flag_35 = math.abs(v_43)

			if flag_35 > v_35 then
				continue
			end

			local v_44 = index_12
			v_35 = flag_35
		end

		if nil then
			v_42[v_44] = nil
			pluck(v_44, 6, true)
		end

		entry_4[param_11] = {
			["BasePart"] = "Strings",
			["Health"] = nil,
			["Duel"] = nil,
			["body"] = nil,
			["Y"] = value_19,
			["Sides"] = v_42,
			["At"] = os.clock()
		}
		return
	end

	AbsolutePosition_2 = frame
	local X_7 = (value_18 - AbsolutePosition_2.AbsolutePosition) / AbsolutePosition_2.AbsoluteSize

	if X_7.X < 0 or (X_7.X > 1 or (X_7.Y < 0 or X_7.Y > 1)) then
		X_7 = nil
	end

	if X_7 then
		entry_4[param_11] = {
			["BasePart"] = "Octave",
			["body"] = nil,
			["At"] = os.clock()
		}
		v_u_2 = true
		fingered(not state_table and 1 or state_table.String, true)
		return
	end

	for index_13, collection_10 in collection_2 do
		if not collection_10.Visible then
			continue
		end

		local X_8 = (value_18 - collection_10.AbsolutePosition) / collection_10.AbsoluteSize

		if X_8.X < 0 or (X_8.X > 1 or (X_8.Y < 0 or X_8.Y > 1)) then
			X_8 = nil
		end

		if X_8 then
			if index_13 then
				entry_4[param_11] = {
					["BasePart"] = "Pad",
					["table"] = nil,
					["body"] = nil,
					["Pad"] = index_13,
					["At"] = os.clock()
				}
				local X_8 = table.find(entryTable, index_13)

				if X_8 then
					table.remove(entryTable, X_8)
				end

				table.insert(entryTable, index_13)
				fingered(Shamisen.keySpot(index_13), true)
				return
			end

			return
		end
	end

	if nil then
		entry_4[param_11] = {
			["BasePart"] = "Pad",
			["table"] = nil,
			["body"] = nil,
			["Pad"] = index_13,
			["At"] = os.clock()
		}
		local X_8 = table.find(entryTable, index_13)

		if X_8 then
			table.remove(entryTable, X_8)
		end

		table.insert(entryTable, index_13)
		fingered(Shamisen.keySpot(index_13), true)
		return
	end
end

local function robloxTouch(flag_36: boolean) --[[ Line: 688 ]]
	--[[
	Upvalues:
		[1] = TouchControlsEnabled
		[2] = GuiService
	--]]
	if flag_36 then
		if TouchControlsEnabled ~= nil then
			GuiService.TouchControlsEnabled = TouchControlsEnabled
			TouchControlsEnabled = nil
			return
		end
	elseif TouchControlsEnabled == nil then
		TouchControlsEnabled = GuiService.TouchControlsEnabled
		GuiService.TouchControlsEnabled = false
	end
end

local function prompts(flag_37: boolean) --[[ Line: 707 ]]
	--[[
	Upvalues:
		[1] = Enabled
		[2] = ProximityPromptService
	--]]
	if flag_37 then
		if Enabled ~= nil then
			local Enabled_2 = Enabled
			Enabled = nil

			local function v_45() --[[ Line: 712 ]]
				--[[
				Upvalues:
					[1] = ProximityPromptService
					[2] = Enabled_2
				--]]
				ProximityPromptService.Enabled = Enabled_2
			end

			pcall(v_45)
			return
		end
	elseif Enabled == nil then
		Enabled = ProximityPromptService.Enabled

		local function v_46() --[[ Line: 718 ]]
			--[[
			Upvalues:
				[1] = ProximityPromptService
			--]]
			ProximityPromptService.Enabled = false
		end

		pcall(v_46)
	end
end

local function begin() --[[ Line: 724 ]]
	--[[
	Upvalues:
		[1] = flag
		[2] = localPlayer
		[3] = flag_2
		[4] = UIState
		[5] = SwordController
		[6] = WalkEase
		[7] = flag_7
		[8] = TouchControlsEnabled
		[9] = GuiService
		[10] = Enabled
		[11] = ProximityPromptService
		[12] = entryTable
		[13] = entry_4
		[14] = entryState
		[15] = v_u_2
		[16] = v_u_3
		[17] = state_table
		[18] = flag_3
		[19] = flag_4
		[20] = X
		[21] = cframe
		[22] = Shamisen_3
	--]]
	if flag then
		return
	else
		local v_47 = localPlayer.Character
		local v_48

		if v_47 then
			v_48 = v_47:FindFirstChildOfClass("Humanoid")
		else
			v_48 = v_47
		end

		if v_47 then
			v_47 = v_47:FindFirstChild("HumanoidRootPart")
		end

		if v_48 == nil or (v_48.Health <= 0 or (v_47 == nil or not v_47:IsA("BasePart"))) then
			v_48 = nil
		end

		if v_48 ~= nil then
			flag = true
			flag_2 = false
			UIState.Shamisen = true
			SwordController.stowNow(true)
			WalkEase.hold(true)
			flag_7 = v_48:GetStateEnabled(Enum.HumanoidStateType.Jumping)
			v_48:SetStateEnabled(Enum.HumanoidStateType.Jumping, false)

			if TouchControlsEnabled == nil then
				TouchControlsEnabled = GuiService.TouchControlsEnabled
				GuiService.TouchControlsEnabled = false
			end

			if Enabled == nil then
				Enabled = ProximityPromptService.Enabled

				local function v_49() --[[ Line: 718 ]]
					--[[
					Upvalues:
						[1] = ProximityPromptService
					--]]
					ProximityPromptService.Enabled = false
				end

				pcall(v_49)
			end

			table.clear(entryTable)
			table.clear(entry_4)
			table.clear(entryState)
			v_u_2 = false
			v_u_3 = false
			state_table = nil
			flag_3 = false
			flag_4 = nil
			X = nil
			local cframe_2

			if workspace.CurrentCamera then
				cframe_2 = workspace.CurrentCamera.CFrame
			else
				cframe_2 = nil
			end

			cframe = cframe_2
			Shamisen_3.Enabled = true
		end
	end
end

local function finish() --[[ Line: 752 ]]
	--[[
	Upvalues:
		[1] = flag
		[2] = flag_2
		[3] = UIState
		[4] = WalkEase
		[5] = localPlayer
		[6] = flag_7
		[7] = TouchControlsEnabled
		[8] = GuiService
		[9] = Enabled
		[10] = ProximityPromptService
		[11] = entryTable
		[12] = entry_4
		[13] = v_u_2
		[14] = v_u_3
		[15] = flag_3
		[16] = flag_4
		[17] = X
		[18] = Shamisen_3
		[19] = ShamisenTop
	--]]
	if flag then
		flag = false
		flag_2 = false
		UIState.Shamisen = false
		WalkEase.hold(false)
		local v_50 = localPlayer.Character
		local v_51

		if v_50 then
			v_51 = v_50:FindFirstChildOfClass("Humanoid")
		else
			v_51 = v_50
		end

		if v_50 then
			v_50 = v_50:FindFirstChild("HumanoidRootPart")
		end

		if v_51 == nil or (v_51.Health <= 0 or (v_50 == nil or not v_50:IsA("BasePart"))) then
			v_51 = nil
		end

		if v_51 and flag_7 ~= nil then
			v_51:SetStateEnabled(Enum.HumanoidStateType.Jumping, flag_7)
		end

		flag_7 = nil

		if TouchControlsEnabled ~= nil then
			GuiService.TouchControlsEnabled = TouchControlsEnabled
			TouchControlsEnabled = nil
		end

		if Enabled ~= nil then
			local Enabled_3 = Enabled
			Enabled = nil

			local function v_52() --[[ Line: 712 ]]
				--[[
				Upvalues:
					[1] = ProximityPromptService
					[2] = Enabled_3
				--]]
				ProximityPromptService.Enabled = Enabled_3
			end

			pcall(v_52)
		end

		table.clear(entryTable)
		table.clear(entry_4)
		v_u_2 = false
		v_u_3 = false
		flag_3 = false
		flag_4 = nil
		X = nil
		Shamisen_3.Enabled = false
		ShamisenTop.Enabled = false
	else
		flag_2 = false
	end
end

local function toggle() --[[ Line: 778 ]]
	--[[
	Upvalues:
		[1] = Shamisen
		[2] = localPlayer
		[3] = flag
		[4] = flag_2
		[5] = Shamisen_2
		[6] = finish
		[7] = refusal
		[8] = Hud
		[9] = t
	--]]
	if Shamisen.shownTo(localPlayer) then
		if flag or flag_2 then
			if Shamisen_2 then
				Shamisen_2:FireServer("Put")
			end

			finish()
			return
		else
			local flag_38 = refusal()

			if flag_38 then
				Hud.notice(t(flag_38), 3)
			else
				flag_2 = true

				if Shamisen_2 then
					Shamisen_2:FireServer("Take")
				end

				task.delay(3, function() --[[ Line: 798 ]]
					--[[
					Upvalues:
						[1] = flag_2
					--]]
					flag_2 = false
				end)
			end
		end
	else
		return
	end
end
toggleTable.toggle = toggle

local function isPlaying() --[[ Line: 804 ]]
	--[[
	Upvalues:
		[1] = flag
	--]]
	return flag
end
toggleTable.isPlaying = isPlaying

local function setMenuClose(self_2: (...any) -> ...any) --[[ Line: 811 ]]
	--[[
	Upvalues:
		[1] = param
	--]]
	param = self_2
end
toggleTable.setMenuClose = setMenuClose

local function ownsCamera() --[[ Line: 816 ]]
	--[[
	Upvalues:
		[1] = flag
		[2] = localPlayer
	--]]
	local flag_39 = flag

	if flag_39 then
		local character_5 = localPlayer.Character
		local v_53

		if character_5 then
			v_53 = character_5:FindFirstChildOfClass("Humanoid")
		else
			v_53 = character_5
		end

		local v_54

		if character_5 then
			v_54 = character_5:FindFirstChild("HumanoidRootPart")
		else
			v_54 = character_5
		end

		if v_53 == nil or (v_53.Health <= 0 or (v_54 == nil or not v_54:IsA("BasePart"))) then
			character_5 = nil
		end

		flag_39 = character_5 ~= nil
	end

	return flag_39
end
toggleTable.ownsCamera = ownsCamera

local function follow() --[[ Line: 821 ]]
	--[[
	Upvalues:
		[1] = localPlayer
		[2] = Shamisen
		[3] = begin
		[4] = finish
	--]]
	local character_6 = localPlayer.Character
	local v_55

	if character_6 then
		v_55 = character_6:FindFirstChildOfClass("Humanoid")
	else
		v_55 = character_6
	end

	local v_56

	if character_6 then
		v_56 = character_6:FindFirstChild("HumanoidRootPart")
	else
		v_56 = character_6
	end

	if v_55 == nil or (v_55.Health <= 0 or (v_56 == nil or not v_56:IsA("BasePart"))) then
		character_6 = nil
	end

	if character_6 and character_6:GetAttribute(Shamisen.PLAYING) == true then
		begin()
	else
		finish()
	end
end

local function cap(param_12: userdata, param_13: string, X_9: userdata, position: CFrame, param_14: number) --[[ Line: 831 ]]
	--[[
	Upvalues:
		[1] = TouchLook
		[2] = PAPER
	--]]
	local frame_3 = Instance.new("Frame")
	frame_3.Name = param_13
	frame_3.Size = UDim2.fromOffset(X_9.X, X_9.Y)
	frame_3.Position = position
	local v_57 = TouchLook.dress(frame_3, UDim.new(0, 10))
	local Key_2 = Instance.new("TextLabel")
	Key_2.Name = "Key"
	Key_2.BackgroundTransparency = 1
	Key_2.Size = UDim2.fromScale(1, 1)
	Key_2.FontFace = TouchLook.FONT
	Key_2.TextSize = param_14
	Key_2.TextColor3 = PAPER
	Key_2.TextScaled = false
	Key_2.Text = ""
	Key_2.Parent = frame_3
	frame_3.Parent = param_12
	return {
		["FindFirstChildOfClass"] = nil,
		["insert"] = nil,
		["InDojo"] = nil,
		["Frame"] = frame_3,
		["Stroke"] = v_57,
		["Key"] = Key_2
	}
end

local function words(param_15: userdata, param_16: string, param_17: number, position_2: CFrame, param_18: userdata?, param_19) --[[ Line: 851 ]]
	--[[
	Upvalues:
		[1] = font
		[2] = PAPER
	--]]
	local label = Instance.new("TextLabel")
	label.Name = param_16
	label.BackgroundTransparency = 1
	label.AutomaticSize = Enum.AutomaticSize.XY
	label.Size = UDim2.fromOffset(0, 0)
	label.Position = position_2
	label.AnchorPoint = param_18 or Vector2.zero
	label.FontFace = font
	label.TextSize = param_17
	label.TextColor3 = PAPER
	label.TextXAlignment = param_19 or Enum.TextXAlignment.Left
	label.TextStrokeColor3 = Color3.new(0, 0, 0)
	label.TextStrokeTransparency = 0.55
	label.Text = ""
	label.Parent = param_15
	return label
end

local function widthOf(text: string, param_20: userdata, size: number) --[[ Line: 871 ]]
	--[[
	Upvalues:
		[1] = TextService
	--]]
	local GetTextBoundsParams = Instance.new("GetTextBoundsParams")
	GetTextBoundsParams.Text = text
	GetTextBoundsParams.Font = param_20
	GetTextBoundsParams.Size = size
	GetTextBoundsParams.Width = 100000
	local GetTextBoundsAsync, X_19 = pcall(TextService.GetTextBoundsAsync, TextService, GetTextBoundsParams)

	if GetTextBoundsAsync then
		return X_19.X
	else
		return nil
	end
end

local entry_7 = {}

local function fitCapWords(Key_3, gui: userdata) --[[ Line: 886 ]]
	--[[
	Upvalues:
		[1] = entry_7
		[2] = TextService
	--]]
	local flag_40 = (entry_7[gui] or 0) + 1
	entry_7[gui] = flag_40
	task.spawn(function() --[[ Line: 889 ]]
		--[[
		Upvalues:
			[1] = Key_3
			[2] = TextService
			[3] = entry_7
			[4] = gui
			[5] = flag_40
		--]]
		local GetTextBoundsParams_2 = Instance.new("GetTextBoundsParams")
		GetTextBoundsParams_2.Text = Key_3.Key.Text
		GetTextBoundsParams_2.Font = Key_3.Key.FontFace
		GetTextBoundsParams_2.Size = Key_3.Key.TextSize
		GetTextBoundsParams_2.Width = 100000
		local X_10
		local v_59
		v_59, X_10 = pcall(TextService.GetTextBoundsAsync, TextService, GetTextBoundsParams_2)

		if v_59 then
			v_59 = X_10.X
		else
			v_59 = nil
		end

		if v_59 == nil or entry_7[gui] ~= flag_40 then
			return
		end

		X_10 = Key_3.Frame.Size.X.Offset - 12 - 12 - 10 - v_59
		local amount = 17

		while amount > 10 do
			local GetTextBoundsParams_3 = Instance.new("GetTextBoundsParams")
			GetTextBoundsParams_3.Text = gui.Text
			GetTextBoundsParams_3.Font = gui.FontFace
			GetTextBoundsParams_3.Size = amount
			GetTextBoundsParams_3.Width = 100000
			local v_60, v_61 = pcall(TextService.GetTextBoundsAsync, TextService, GetTextBoundsParams_3)

			if v_60 then
				v_60 = v_61.X
			else
				v_60 = nil
			end

			if entry_7[gui] ~= flag_40 then
				return
			end

			if v_60 == nil or v_60 <= X_10 then
				break
			end

			amount = amount - 1
		end

		gui.TextSize = amount
	end)
end

local function fitOctaveWords() --[[ Line: 909 ]]
	--[[
	Upvalues:
		[1] = TouchSustainTable
		[2] = value_3
		[3] = entry_7
		[4] = TextService
		[5] = value_5
	--]]
	local Octave = TouchSustainTable.Octave
	local flag_41 = (entry_7[value_3] or 0) + 1
	entry_7[label_2] = flag_41
	task.spawn(function() --[[ Line: 889 ]]
		--[[
		Upvalues:
			[1] = Octave
			[2] = TextService
			[3] = entry_7
			[4] = label_2
			[5] = flag_41
		--]]
		local GetTextBoundsParams_4 = Instance.new("GetTextBoundsParams")
		GetTextBoundsParams_4.Text = Octave.Key.Text
		GetTextBoundsParams_4.Font = Octave.Key.FontFace
		GetTextBoundsParams_4.Size = Octave.Key.TextSize
		GetTextBoundsParams_4.Width = 100000
		local X_11
		local v_62
		v_62, X_11 = pcall(TextService.GetTextBoundsAsync, TextService, GetTextBoundsParams_4)

		if v_62 then
			v_62 = X_11.X
		else
			v_62 = nil
		end

		if v_62 == nil or entry_7[label_2] ~= flag_41 then
			return
		end

		X_11 = Octave.Frame.Size.X.Offset - 12 - 12 - 10 - v_62
		local amount_2 = 17

		while amount_2 > 10 do
			local GetTextBoundsParams_5 = Instance.new("GetTextBoundsParams")
			GetTextBoundsParams_5.Text = label_2.Text
			GetTextBoundsParams_5.Font = label_2.FontFace
			GetTextBoundsParams_5.Size = amount_2
			GetTextBoundsParams_5.Width = 100000
			local v_63, v_64 = pcall(TextService.GetTextBoundsAsync, TextService, GetTextBoundsParams_5)

			if v_63 then
				v_63 = v_64.X
			else
				v_63 = nil
			end

			if entry_7[label_2] ~= flag_41 then
				return
			end

			if v_63 == nil or v_63 <= X_11 then
				break
			end

			amount_2 = amount_2 - 1
		end

		label_2.TextSize = amount_2
	end)
	local Sustain = TouchSustainTable.Sustain
	local flag_42 = (entry_7[value_5] or 0) + 1
	entry_7[label_3] = flag_42
	task.spawn(function() --[[ Line: 889 ]]
		--[[
		Upvalues:
			[1] = Sustain
			[2] = TextService
			[3] = entry_7
			[4] = label_3
			[5] = flag_42
		--]]
		local GetTextBoundsParams_6 = Instance.new("GetTextBoundsParams")
		GetTextBoundsParams_6.Text = Sustain.Key.Text
		GetTextBoundsParams_6.Font = Sustain.Key.FontFace
		GetTextBoundsParams_6.Size = Sustain.Key.TextSize
		GetTextBoundsParams_6.Width = 100000
		local X_12
		local v_65
		v_65, X_12 = pcall(TextService.GetTextBoundsAsync, TextService, GetTextBoundsParams_6)

		if v_65 then
			v_65 = X_12.X
		else
			v_65 = nil
		end

		if v_65 == nil or entry_7[label_3] ~= flag_42 then
			return
		end

		X_12 = Sustain.Frame.Size.X.Offset - 12 - 12 - 10 - v_65
		local amount_3 = 17

		while amount_3 > 10 do
			local GetTextBoundsParams_7 = Instance.new("GetTextBoundsParams")
			GetTextBoundsParams_7.Text = label_3.Text
			GetTextBoundsParams_7.Font = label_3.FontFace
			GetTextBoundsParams_7.Size = amount_3
			GetTextBoundsParams_7.Width = 100000
			local v_66, v_67 = pcall(TextService.GetTextBoundsAsync, TextService, GetTextBoundsParams_7)

			if v_66 then
				v_66 = v_67.X
			else
				v_66 = nil
			end

			if entry_7[label_3] ~= flag_42 then
				return
			end

			if v_66 == nil or v_66 <= X_12 then
				break
			end

			amount_3 = amount_3 - 1
		end

		label_3.TextSize = amount_3
	end)
end

local function piece(param_21: userdata, param_22: string, position_3: CFrame, size_2: CFrame, param_23: number, flag_43: UDim2?) --[[ Line: 915 ]]
	local frame_4 = Instance.new("Frame")
	frame_4.Name = param_22
	frame_4.Position = position_3
	frame_4.Size = size_2
	frame_4.BackgroundColor3 = Color3.new(1, 1, 1)
	frame_4.BorderSizePixel = 0
	frame_4.ZIndex = param_23

	if flag_43 then
		local uiStyle = Instance.new("UICorner")
		uiStyle.CornerRadius = flag_43
		uiStyle.Parent = frame_4
	end

	frame_4.Parent = param_21
	return frame_4
end

local function shade(param_24: userdata, param_25: number, param_26: UDim, param_27: UDim, flag_44: UDim?) --[[ Line: 932 ]]
	local uiStyle_2 = Instance.new("UIGradient")
	uiStyle_2.Rotation = param_25
	local colorSequence

	if flag_44 then
		colorSequence = ColorSequence.new({ ColorSequenceKeypoint.new(0, param_26), ColorSequenceKeypoint.new(0.5, flag_44), ColorSequenceKeypoint.new(1, param_27) })
	else
		colorSequence = ColorSequence.new(param_26, param_27)
	end

	uiStyle_2.Color = colorSequence
	uiStyle_2.Parent = param_24
end

local function outline(param_28: userdata, param_29: number, param_30: number) --[[ Line: 939 ]]
	--[[
	Upvalues:
		[1] = color_16
	--]]
	local uiStyle_3 = Instance.new("UIStroke")
	uiStyle_3.Color = color_16
	uiStyle_3.Thickness = param_29
	uiStyle_3.Transparency = param_30
	uiStyle_3.ApplyStrokeMode = Enum.ApplyStrokeMode.Border
	uiStyle_3.Parent = param_28
	return uiStyle_3
end

local function line(param_31: userdata, param_32: string, X_13: userdata, X_14: userdata, param_33: number, backgroundColor: UDim, param_34: number) --[[ Line: 950 ]]
	local frame_5 = Instance.new("Frame")
	frame_5.Name = param_32
	frame_5.AnchorPoint = Vector2.new(0.5, 0.5)
	frame_5.Position = UDim2.fromOffset((X_13.X + X_14.X) / 2, (X_13.Y + X_14.Y) / 2)
	frame_5.Size = UDim2.fromOffset((X_14 - X_13).Magnitude, param_33)
	local v_68 = X_14.Y - X_13.Y
	local v_69 = X_14.X - X_13.X
	local v_70 = math.atan2(v_68, v_69)
	frame_5.Rotation = math.deg(v_70)
	frame_5.BackgroundColor3 = backgroundColor
	frame_5.BorderSizePixel = 0
	frame_5.ZIndex = param_34
	frame_5.Parent = param_31
	return frame_5
end

local function bead(param_35: userdata, param_36: string, param_37: number, X_15: userdata, param_38: number) --[[ Line: 966 ]]
	--[[
	Upvalues:
		[1] = color_17
		[2] = color_16
		[3] = TouchLook
		[4] = color_19
	--]]
	local frame_6 = Instance.new("Frame")
	frame_6.Name = param_36
	frame_6.AnchorPoint = Vector2.new(0.5, 0.5)
	frame_6.Position = UDim2.fromOffset(X_15.X, X_15.Y)
	frame_6.Size = UDim2.fromOffset(param_37, param_37)
	frame_6.BackgroundColor3 = color_17
	frame_6.BorderSizePixel = 0
	frame_6.ZIndex = 9
	local uiStyle_4 = Instance.new("UICorner")
	uiStyle_4.CornerRadius = UDim.new(0.5, 0)
	uiStyle_4.Parent = frame_6
	uiStyle_4 = Instance.new("UIStroke")
	uiStyle_4.Color = color_16
	uiStyle_4.Thickness = 1.5
	uiStyle_4.Transparency = 0.35
	uiStyle_4.ApplyStrokeMode = Enum.ApplyStrokeMode.Border
	uiStyle_4.Parent = frame_6
	local Key = Instance.new("TextLabel")
	Key.Name = "Key"
	Key.BackgroundTransparency = 1
	Key.Size = UDim2.fromScale(1, 1)
	Key.FontFace = TouchLook.FONT
	Key.TextSize = param_38
	Key.TextColor3 = color_19
	Key.Text = ""
	Key.ZIndex = 10
	Key.Parent = frame_6
	frame_6.Parent = param_35
	return {
		["FindFirstChildOfClass"] = nil,
		["RingFor"] = nil,
		["play"] = nil,
		["slide"] = true,
		["Frame"] = frame_6,
		["Stroke"] = uiStyle_4,
		["Key"] = Key
	}
end

local function peg(param_39: userdata, value_20: number, value_21: number, value_22: number, param_40: number) --[[ Line: 996 ]]
	--[[
	Upvalues:
		[1] = piece
		[2] = shade
		[3] = color_11
		[4] = color_12
		[5] = color_16
	--]]
	for index_14, entry_8 in {
		{ 30, 6 },
		{ 28, 9 },
		{ 24, 12 },
		{ 18, 15 }
	} do
		local value_23 = entry_8[1] * 0.784
		local value_24 = entry_8[2] * 0.784
		local v_71 = value_20 - value_24 / 2

		if value_22 > 0 then
			local v_74 = value_21 - value_23 - 1
		else
			local v_74 = value_21
		end

		shade(piece(param_39, "Peg", UDim2.fromOffset(v_71, v_74), UDim2.fromOffset(value_24, value_23 + 1), param_40, UDim.new(0, 3)), 0, color_11, color_12)
		value_21 = value_21 - value_22 * value_23
	end

	local value_23 = piece(param_39, "PegEnd", UDim2.fromOffset(value_20 - 7.056, value_21 - 2.3520000000000003), UDim2.fromOffset(14.112, 4.704000000000001), param_40, UDim.new(0, 2))
	shade(value_23, 90, color_12, color_11)
	local v_74 = Instance.new("UIStroke")
	v_74.Color = color_16
	v_74.Thickness = 1
	v_74.Transparency = 0.5
	v_74.ApplyStrokeMode = Enum.ApplyStrokeMode.Border
	v_74.Parent = value_23
end

local function drawBody(param_41: userdata) --[[ Line: 1011 ]]
	--[[
	Upvalues:
		[1] = piece
		[2] = shade
		[3] = color_4
		[4] = color_6
		[5] = color_16
		[6] = color_9
		[7] = color_10
		[8] = color_7
		[9] = color_8
	--]]
	local uiStyle_5 = piece(param_41, "Body", UDim2.fromOffset(0, 0), UDim2.fromScale(1, 1), 1, UDim.new(0, 18))
	shade(uiStyle_5, 0, color_4, color_6)
	local uiStyle_6 = Instance.new("UIStroke")
	uiStyle_6.Color = color_16
	uiStyle_6.Thickness = 1.5
	uiStyle_6.Transparency = 0.3
	uiStyle_6.ApplyStrokeMode = Enum.ApplyStrokeMode.Border
	uiStyle_6.Parent = uiStyle_5
	uiStyle_6 = piece(uiStyle_5, "Cover", UDim2.new(0, 0, 1, -26.656000000000002), UDim2.new(1, 0, 0, 26.656000000000002), 2, UDim.new(0, 18))
	shade(uiStyle_6, 270, color_9, color_10)
	local uiStyle_7 = Instance.new("UIStroke")
	uiStyle_7.Color = color_16
	uiStyle_7.Thickness = 1
	uiStyle_7.Transparency = 0.45
	uiStyle_7.ApplyStrokeMode = Enum.ApplyStrokeMode.Border
	uiStyle_7.Parent = uiStyle_6
	uiStyle_7 = piece(uiStyle_5, "Skin", UDim2.fromOffset(6.272, 10.976), UDim2.new(1, -12.544, 1, -32.928000000000004), 3, UDim.new(0, 12))
	shade(uiStyle_7, 0, color_7, color_8)
	uiStyle_5 = Instance.new("UIStroke")
	uiStyle_5.Color = color_16
	uiStyle_5.Thickness = 1
	uiStyle_5.Transparency = 0.55
	uiStyle_5.ApplyStrokeMode = Enum.ApplyStrokeMode.Border
	uiStyle_5.Parent = uiStyle_7
end

local function build() --[[ Line: 1023 ]]
	--[[
	Upvalues:
		[1] = Shamisen_3
		[2] = ScreenScale
		[3] = Lying
		[4] = value_2
		[5] = v_u_8
		[6] = vector2
		[7] = collection
		[8] = Strings
		[9] = drawBody
		[10] = piece
		[11] = value
		[12] = shade
		[13] = color_13
		[14] = color_14
		[15] = color_16
		[16] = line
		[17] = color
		[18] = color_15
		[19] = color_6
		[20] = color_5
		[21] = peg
		[22] = color_4
		[23] = collectionData
		[24] = value_4
		[25] = Shamisen
		[26] = collection_2
		[27] = TouchSustainTable
		[28] = bead
		[29] = Bachi
		[30] = color_3
		[31] = Keys
		[32] = cap
		[33] = value_3
		[34] = words
		[35] = value_5
		[36] = capturedVar_u_6
		[37] = capturedVar_u_7
		[38] = vector2_2
		[39] = capturedVar_u_4
		[40] = capturedVar_u_5
		[41] = RunService
		[42] = flag_8
		[43] = Touch
		[44] = frame
		[45] = frame_2
		[46] = localPlayer
		[47] = ShamisenTop
		[48] = PutAway
		[49] = TouchLook
		[50] = Words
		[51] = UIState
		[52] = param
		[53] = toggleTable
		[54] = Language
		[55] = t
		[56] = Keybinds
		[57] = flag_6
		[58] = Controls
		[59] = Lang
		[60] = entry_7
		[61] = TextService
		[62] = v_u_3
		[63] = v_u_2
		[64] = fingered
		[65] = state_table
	--]]
	Shamisen_3 = Instance.new("ScreenGui")
	Shamisen_3.Name = "Shamisen"
	Shamisen_3.ResetOnSpawn = false
	Shamisen_3.DisplayOrder = 6
	Shamisen_3.ZIndexBehavior = Enum.ZIndexBehavior.Global
	Shamisen_3.Enabled = false
	ScreenScale.apply(Shamisen_3)
	Lying = Instance.new("Frame")
	Lying.Name = "Lying"
	Lying.BackgroundTransparency = 1
	Lying.AnchorPoint = Vector2.new(0, 1)
	Lying.Position = UDim2.new(0, 0, 1, -10)
	Lying.Size = UDim2.new(1, 0, 0, value_2)
	Lying.Parent = Shamisen_3
	v_u_8 = Instance.new("UIScale")
	v_u_8.Name = "BandScale"
	v_u_8.Parent = Lying

	local function across(value_25: number) --[[ Line: 1057 ]]
		--[[
		Upvalues:
			[1] = vector2
		--]]
		return (vector2.X - value_25) * 0.784
	end

	local function along(value_26: number) --[[ Line: 1060 ]]
		return value_26 * 0.784 + 6
	end

	local function bandAt(param_42: number, param_43: number, param_44: number) --[[ Line: 1063 ]]
		return UDim2.new(param_42, param_43, 0, param_44)
	end

	local entry_9 = {}
	local v_75 = (vector2.X - collection[1]) * 0.784
	local v_76 = (vector2.X - collection[2]) * 0.784
	local value_27 = collection[3]
	__set_list(entry_9, 1, {v_75, v_76, (vector2.X - value_27) * 0.784})
	local value_28 = vector2.X - 48
	local value_29 = (vector2.X - value_28) * 0.784
	Strings = Instance.new("Frame")
	Strings.Name = "Strings"
	Strings.AnchorPoint = Vector2.new(1, 0)
	Strings.Position = UDim2.new(1, -24, 0, 0)
	Strings.Size = UDim2.new(0.4, 0, 1, 0)
	Strings.BackgroundTransparency = 1
	Strings.Parent = Lying
	drawBody(Strings)
	local v_77 = -(vector2.Y - value + 7) * 0.784
	local value_30 = collection[3] + 15
	local v_78 = piece(Strings, "Bridge", UDim2.new(1, v_77, 0, (vector2.X - value_30) * 0.784), UDim2.new(0, 10.976, 0, (collection[3] - collection[1] + 30) * 0.784), 6, UDim.new(0, 4))
	shade(v_78, 0, color_13, color_14)
	local uiStyle_8 = Instance.new("UIStroke")
	uiStyle_8.Color = color_16
	uiStyle_8.Thickness = 1.5
	uiStyle_8.Transparency = 0.3
	uiStyle_8.ApplyStrokeMode = Enum.ApplyStrokeMode.Border
	uiStyle_8.Parent = v_78
	local Tail = Instance.new("Frame")
	Tail.Name = "Tail"
	Tail.BackgroundTransparency = 1
	Tail.AnchorPoint = Vector2.new(1, 0)
	Tail.Position = UDim2.fromScale(1, 0)
	Tail.Size = UDim2.new(0, 60, 1, 0)
	Tail.Parent = Strings

	local function towardsFoot(value_31: number) --[[ Line: 1088 ]]
		--[[
		Upvalues:
			[1] = vector2
		--]]
		return 60 - (vector2.Y - value_31) * 0.784
	end

	for index_15, collection_11 in collection do
		local v_79 = "ToCord" .. index_15
		local vector2_3 = Vector2.new(60 - (vector2.Y - value) * 0.784, (vector2.X - collection_11) * 0.784)
		local value_32 = vector2.Y - 10
		local v_80 = 60 - (vector2.Y - value_32) * 0.784
		local value_33 = vector2.X / 2 + (index_15 - 2) * 8
		line(Tail, v_79, vector2_3, Vector2.new(v_80, (vector2.X - value_33) * 0.784), 2, color:Lerp(Color3.new(0, 0, 0), 0.5), 7)
	end

	local value_34 = vector2.X / 2 + 15
	local v_81 = piece(Strings, "Cord", UDim2.new(1, -15.68, 0, (vector2.X - value_34) * 0.784), UDim2.fromOffset(15.68, 23.52), 8, UDim.new(0, 8))
	shade(v_81, 0, color_15:Lerp(Color3.new(1, 1, 1), 0.15), color_15:Lerp(Color3.new(0, 0, 0), 0.4))
	local uiStyle_9 = Instance.new("UIStroke")
	uiStyle_9.Color = color_16
	uiStyle_9.Thickness = 1
	uiStyle_9.Transparency = 0.4
	uiStyle_9.ApplyStrokeMode = Enum.ApplyStrokeMode.Border
	uiStyle_9.Parent = v_81
	local amount_4 = 48.336
	local v_82 = piece(Lying, "Neck", UDim2.new(0, amount_4, 0, value_29), UDim2.new(0.6, -11.456 - amount_4, 0, (vector2.X - 96) * 0.784), 2, UDim.new(0, 14))
	shade(v_82, 90, color_6, color_6, color_5)
	local uiStyle_10 = Instance.new("UIStroke")
	uiStyle_10.Color = color_16
	uiStyle_10.Thickness = 1.5
	uiStyle_10.Transparency = 0.3
	uiStyle_10.ApplyStrokeMode = Enum.ApplyStrokeMode.Border
	uiStyle_10.Parent = v_82
	local value_35 = vector2.X / 2 - 62
	local value_36 = value_35 + 116
	peg(Lying, 16.976, (vector2.X - value_36) * 0.784, 1, 3)
	local value_37 = value_35 + 8
	peg(Lying, 29.52, (vector2.X - value_37) * 0.784, -1, 3)
	local value_38 = value_35 + 116
	peg(Lying, 42.064, (vector2.X - value_38) * 0.784, 1, 3)
	local value_39 = value_35 + 124
	local v_83 = piece(Lying, "Head", UDim2.fromOffset(6, (vector2.X - value_39) * 0.784), UDim2.fromOffset(48.608000000000004, 97.21600000000001), 4, UDim.new(0, 15.68))
	shade(v_83, 0, color_4, color_6)
	local uiStyle_11 = Instance.new("UIStroke")
	uiStyle_11.Color = color_16
	uiStyle_11.Thickness = 1.5
	uiStyle_11.Transparency = 0.3
	uiStyle_11.ApplyStrokeMode = Enum.ApplyStrokeMode.Border
	uiStyle_11.Parent = v_83
	piece(v_83, "Slot", UDim2.fromOffset(7.84, 28.224), UDim2.fromOffset(29.792, 40.768), 5, UDim.new(0, 9.408000000000001)).BackgroundColor3 = color_16
	local value_40 = collection[3] + 26
	local v_84 = piece(Lying, "Nut", UDim2.fromOffset(49.904, (vector2.X - value_40) * 0.784), UDim2.fromOffset(6.272, (collection[3] - collection[1] + 52) * 0.784), 6, UDim.new(0, 3))
	shade(v_84, 0, color_13, color_14)
	local uiStyle_12 = Instance.new("UIStroke")
	uiStyle_12.Color = color_16
	uiStyle_12.Thickness = 1
	uiStyle_12.Transparency = 0.4
	uiStyle_12.ApplyStrokeMode = Enum.ApplyStrokeMode.Border
	uiStyle_12.Parent = v_84

	for index_16, collection_12 in collection do
		local v_85 = "IntoHead" .. index_16
		local vector2_4 = Vector2.new(51.472, (vector2.X - collection_12) * 0.784)
		local value_41 = vector2.X / 2 + (index_16 - 2) * 10
		line(Lying, v_85, vector2_4, Vector2.new(18.544, (vector2.X - value_41) * 0.784), 2, color, 6)
	end

	collectionData = {}

	for index_17, collection_13 in collection do
		local v_86 = ({ 8, 7, 6 })[index_17]
		local frame_7 = Instance.new("Frame")
		frame_7.Name = "String" .. index_17
		frame_7.AnchorPoint = Vector2.new(0, 0.5)
		frame_7.Position = UDim2.new(0, 53.04, 0, (vector2.X - collection_13) * 0.784)
		frame_7.Size = UDim2.new(1, -24 - (vector2.Y - value) * 0.784 - 53.04, 0, v_86)
		frame_7.BackgroundColor3 = color
		frame_7.BorderSizePixel = 0
		frame_7.ZIndex = 7
		frame_7:SetAttribute("Thick", v_86)
		frame_7:SetAttribute("Upright", false)
		Instance.new("UIGradient").Parent = frame_7
		local uiStyle_13 = Instance.new("UIStroke")
		uiStyle_13.Color = Color3.new(0, 0, 0)
		uiStyle_13.Transparency = 0.6
		uiStyle_13.Thickness = 1
		uiStyle_13.Parent = frame_7
		frame_7.Parent = Lying
		collectionData[index_17] = frame_7
	end

	value_4 = -1
	local value_42 = (collection[2] - collection[1]) * 0.784

	for index_18 = 1, Shamisen.POSITIONS do
		local v_87, v_88 = Shamisen.keySpot(index_18)
		local frame_8 = Instance.new("Frame")
		frame_8.Name = "Pad" .. index_18
		frame_8.BackgroundTransparency = 1
		frame_8.AnchorPoint = Vector2.new(0.5, 0.5)
		frame_8.Position = UDim2.fromOffset(108 + (v_88 - 1) * 108, entry_9[v_87])
		frame_8.Size = UDim2.fromOffset(108, value_42)
		frame_8.Parent = Lying
		collection_2[index_18] = frame_8
		TouchSustainTable["Position" .. index_18] = bead(frame_8, "Bead", 76, Vector2.new(54, value_42 / 2), 30)
	end

	Bachi = Instance.new("Frame")
	Bachi.Name = "Bachi"
	Bachi.BackgroundTransparency = 1
	Bachi.Size = UDim2.fromOffset(46, 46)
	Bachi.AnchorPoint = Vector2.new(0.5, 1)
	Bachi.Rotation = -24
	local Blade = Instance.new("Frame")
	Blade.Name = "Blade"
	Blade.AnchorPoint = Vector2.new(0.5, 1)
	Blade.Position = UDim2.fromScale(0.5, 1)
	Blade.Size = UDim2.fromOffset(40, 30)
	Blade.BackgroundColor3 = color_3
	Blade.BorderSizePixel = 0
	Blade.ZIndex = 12
	local uiStyle_14 = Instance.new("UIGradient")
	uiStyle_14.Rotation = 90
	uiStyle_14.Color = ColorSequence.new(Color3.fromRGB(200, 188, 160), color_3)
	uiStyle_14.Parent = Blade
	local uiStyle_15 = Instance.new("UICorner")
	uiStyle_15.CornerRadius = UDim.new(0, 3)
	uiStyle_15.Parent = Blade
	Blade.Parent = Bachi
	local Handle = Instance.new("Frame")
	Handle.Name = "Handle"
	Handle.AnchorPoint = Vector2.new(0.5, 1)
	Handle.Position = UDim2.new(0.5, 0, 1, -28)
	Handle.Size = UDim2.fromOffset(9, 18)
	Handle.BackgroundColor3 = Color3.fromRGB(20, 18, 18)
	Handle.BorderSizePixel = 0
	Handle.ZIndex = 13
	Handle.Parent = Bachi
	Bachi.ZIndex = 12
	Bachi.Visible = false
	Bachi.Parent = Strings
	Keys = Instance.new("Frame")
	Keys.Name = "Keys"
	Keys.BackgroundTransparency = 1
	Keys.Size = UDim2.fromScale(1, 1)
	Keys.Parent = Lying
	local Positions = Instance.new("Frame")
	Positions.Name = "Positions"
	Positions.BackgroundTransparency = 1
	Positions.AnchorPoint = Vector2.new(0, 1)
	local v_89 = value_29 - 10
	Positions.Position = UDim2.new(0, 40, 0, v_89)
	Positions.Size = UDim2.fromOffset(212, 44)
	Positions.Parent = Keys
	TouchSustainTable.Octave = cap(Positions, "Octave", Vector2.new(212, 44), UDim2.fromOffset(0, -54), 20)
	TouchSustainTable.Octave.Key.TextXAlignment = Enum.TextXAlignment.Left
	local uiStyle_16 = Instance.new("UIPadding")
	uiStyle_16.PaddingLeft = UDim.new(0, 12)
	uiStyle_16.Parent = TouchSustainTable.Octave.Key
	value_3 = words(TouchSustainTable.Octave.Frame, "Words", 17, UDim2.new(1, -12, 0.5, 0), Vector2.new(1, 0.5), Enum.TextXAlignment.Right)
	value_3.TextStrokeTransparency = 1
	TouchSustainTable.Sustain = cap(Positions, "Sustain", Vector2.new(212, 44), UDim2.fromOffset(0, 0), 20)
	TouchSustainTable.Sustain.Key.TextXAlignment = Enum.TextXAlignment.Left
	local uiStyle_17 = Instance.new("UIPadding")
	uiStyle_17.PaddingLeft = UDim.new(0, 12)
	uiStyle_17.Parent = TouchSustainTable.Sustain.Key
	value_5 = words(TouchSustainTable.Sustain.Frame, "Words", 17, UDim2.new(1, -12, 0.5, 0), Vector2.new(1, 0.5), Enum.TextXAlignment.Right)
	value_5.TextStrokeTransparency = 1
	capturedVar_u_6 = words(Positions, "Open", 17, UDim2.fromOffset(0, -62), Vector2.new(0, 1))
	capturedVar_u_7 = words(Positions, "PutAway", 20, UDim2.fromOffset(0, -88), Vector2.new(0, 1))

	for index_19 in collection do
		local v_90 = "Pluck" .. index_19
		local Key_4 = cap(Keys, v_90, vector2_2, UDim2.new(0.8, -24, 0, entry_9[index_19]), 18)
		Key_4.Frame.AnchorPoint = Vector2.new(0.5, 0.5)
		Key_4.Frame.ZIndex = 10
		Key_4.Key.ZIndex = 11
		Key_4.Key.TextScaled = true
		local UITextSizeConstraint = Instance.new("UITextSizeConstraint")
		UITextSizeConstraint.MaxTextSize = 18
		UITextSizeConstraint.Parent = Key_4.Key
		local uiStyle_18 = Instance.new("UIPadding")
		uiStyle_18.PaddingLeft = UDim.new(0, 4)
		uiStyle_18.PaddingRight = UDim.new(0, 4)
		uiStyle_18.Parent = Key_4.Key
		TouchSustainTable["Pluck" .. index_19] = Key_4
	end

	capturedVar_u_4 = words(Keys, "Tuning", 24, UDim2.new(0.6, -24, 0, -10), Vector2.new(0, 1))
	capturedVar_u_5 = words(Keys, "Mode", 18, UDim2.new(1, -24, 0, -12), Vector2.new(1, 1), Enum.TextXAlignment.Right)

	if RunService:IsStudio() then
		flag_8 = words(Keys, "Studio", 14, UDim2.new(1, -24, 0, -46), Vector2.new(1, 1), Enum.TextXAlignment.Right)
	end

	Touch = Instance.new("Frame")
	Touch.Name = "Touch"
	Touch.BackgroundTransparency = 1
	Touch.Size = UDim2.fromScale(1, 1)
	Touch.Parent = Lying
	local vector2_5 = Vector2.new(292, 54)
	local v_91 = value_29 - 10 - 54
	local frame_9 = cap(Touch, "Octave", vector2_5, UDim2.new(0, 70, 0, v_91), 18)
	frame = frame_9.Frame
	TouchSustainTable.TouchOctave = frame_9
	local frame_10 = cap(Touch, "Sustain", Vector2.new(292, 54), UDim2.new(1, -24, 0, -10), 18)
	frame_10.Frame.AnchorPoint = Vector2.new(1, 1)
	frame_2 = frame_10.Frame
	TouchSustainTable.TouchSustain = frame_10
	Shamisen_3.Parent = localPlayer:WaitForChild("PlayerGui")
	ShamisenTop = Instance.new("ScreenGui")
	ShamisenTop.Name = "ShamisenTop"
	ShamisenTop.ResetOnSpawn = false
	ShamisenTop.DisplayOrder = 11
	ShamisenTop.Enabled = false
	PutAway = Instance.new("TextButton")
	PutAway.Name = "PutAway"
	PutAway.AutoButtonColor = false
	PutAway.Text = ""
	PutAway.AnchorPoint = Vector2.new(1, 0)
	PutAway.Size = UDim2.fromOffset(100, 30)
	PutAway.Position = UDim2.new(1, -12, 0, 6)
	TouchLook.dress(PutAway, UDim.new(0, 8))
	Words = TouchLook.label(12)
	Words.Name = "Words"
	Words.Parent = PutAway
	PutAway.Activated:Connect(function() --[[ Line: 1305 ]]
		--[[
		Upvalues:
			[1] = ShamisenTop
			[2] = UIState
			[3] = param
			[4] = toggleTable
		--]]
		if ShamisenTop.Enabled then
			if UIState.MenuOpen and param then
				param()
			end

			toggleTable.toggle()
		end
	end)
	PutAway.Parent = ShamisenTop
	ShamisenTop.Parent = Shamisen_3.Parent

	local function rewrite() --[[ Line: 1317 ]]
		--[[
		Upvalues:
			[1] = UIState
			[2] = capturedVar_u_4
			[3] = Language
			[4] = t
			[5] = Shamisen
			[6] = capturedVar_u_5
			[7] = value_3
			[8] = value_5
			[9] = capturedVar_u_6
			[10] = capturedVar_u_7
			[11] = Keybinds
			[12] = TouchSustainTable
			[13] = Words
			[14] = flag_6
			[15] = Controls
			[16] = Lang
			[17] = entry_7
			[18] = TextService
		--]]
		local Settings = UIState.Settings
		capturedVar_u_4.Text = Language.spaced(t(Shamisen.tuning(Settings.ShamisenTuning).Name))
		capturedVar_u_5.Text = t(Shamisen.scale(Settings.ShamisenScale).Name)
		value_3.Text = t("octave up")
		value_5.Text = t("let ring")
		capturedVar_u_6.Text = t("No key: open string")
		capturedVar_u_7.Text = Keybinds.fill(t("{Shamisen}   put away"))
		TouchSustainTable.TouchOctave.Key.Text = t("OCTAVE UP")
		TouchSustainTable.TouchSustain.Key.Text = t("LET RING")
		local Words_2 = Words
		local v_92

		if flag_6 == "Shamisen" then
			v_92 = t("SHAMISEN")
		else
			v_92 = t("PUT AWAY")
		end

		Words_2.Text = v_92

		for index_20, Key_5 in Controls.ShamisenKeys do
			local Key_6 = TouchSustainTable[Key_5.Key]

			if not Key_6 then
				continue
			end

			Key_6.Key.Text = Lang.upper(Keybinds.label(Key_5.Key))
		end

		local Octave_2 = TouchSustainTable.Octave
		local flag_45 = (entry_7[value_3] or 0) + 1
		entry_7[label_4] = flag_45
		task.spawn(function() --[[ Line: 889 ]]
			--[[
			Upvalues:
				[1] = Octave_2
				[2] = TextService
				[3] = entry_7
				[4] = label_4
				[5] = flag_45
			--]]
			local GetTextBoundsParams_8 = Instance.new("GetTextBoundsParams")
			GetTextBoundsParams_8.Text = Octave_2.Key.Text
			GetTextBoundsParams_8.Font = Octave_2.Key.FontFace
			GetTextBoundsParams_8.Size = Octave_2.Key.TextSize
			GetTextBoundsParams_8.Width = 100000
			local X_16
			local v_93
			v_93, X_16 = pcall(TextService.GetTextBoundsAsync, TextService, GetTextBoundsParams_8)

			if v_93 then
				v_93 = X_16.X
			else
				v_93 = nil
			end

			if v_93 == nil or entry_7[label_4] ~= flag_45 then
				return
			end

			X_16 = Octave_2.Frame.Size.X.Offset - 12 - 12 - 10 - v_93
			local amount_5 = 17

			while amount_5 > 10 do
				local GetTextBoundsParams_9 = Instance.new("GetTextBoundsParams")
				GetTextBoundsParams_9.Text = label_4.Text
				GetTextBoundsParams_9.Font = label_4.FontFace
				GetTextBoundsParams_9.Size = amount_5
				GetTextBoundsParams_9.Width = 100000
				local v_94, v_95 = pcall(TextService.GetTextBoundsAsync, TextService, GetTextBoundsParams_9)

				if v_94 then
					v_94 = v_95.X
				else
					v_94 = nil
				end

				if entry_7[label_4] ~= flag_45 then
					return
				end

				if v_94 == nil or v_94 <= X_16 then
					break
				end

				amount_5 = amount_5 - 1
			end

			label_4.TextSize = amount_5
		end)
		local Sustain_2 = TouchSustainTable.Sustain
		local flag_46 = (entry_7[value_5] or 0) + 1
		entry_7[label_5] = flag_46
		task.spawn(function() --[[ Line: 889 ]]
			--[[
			Upvalues:
				[1] = Sustain_2
				[2] = TextService
				[3] = entry_7
				[4] = label_5
				[5] = flag_46
			--]]
			local GetTextBoundsParams_10 = Instance.new("GetTextBoundsParams")
			GetTextBoundsParams_10.Text = Sustain_2.Key.Text
			GetTextBoundsParams_10.Font = Sustain_2.Key.FontFace
			GetTextBoundsParams_10.Size = Sustain_2.Key.TextSize
			GetTextBoundsParams_10.Width = 100000
			local X_17
			local v_96
			v_96, X_17 = pcall(TextService.GetTextBoundsAsync, TextService, GetTextBoundsParams_10)

			if v_96 then
				v_96 = X_17.X
			else
				v_96 = nil
			end

			if v_96 == nil or entry_7[label_5] ~= flag_46 then
				return
			end

			X_17 = Sustain_2.Frame.Size.X.Offset - 12 - 12 - 10 - v_96
			local amount_6 = 17

			while amount_6 > 10 do
				local GetTextBoundsParams_11 = Instance.new("GetTextBoundsParams")
				GetTextBoundsParams_11.Text = label_5.Text
				GetTextBoundsParams_11.Font = label_5.FontFace
				GetTextBoundsParams_11.Size = amount_6
				GetTextBoundsParams_11.Width = 100000
				local v_97, v_98 = pcall(TextService.GetTextBoundsAsync, TextService, GetTextBoundsParams_11)

				if v_97 then
					v_97 = v_98.X
				else
					v_97 = nil
				end

				if entry_7[label_5] ~= flag_46 then
					return
				end

				if v_97 == nil or v_97 <= X_17 then
					break
				end

				amount_6 = amount_6 - 1
			end

			label_5.TextSize = amount_6
		end)
	end

	Language.changed(rewrite)
	Keybinds.changed(rewrite)
	UIState.changed(function(flag_47: string) --[[ Line: 1338 ]]
		--[[
		Upvalues:
			[1] = rewrite
			[2] = v_u_3
			[3] = v_u_2
			[4] = fingered
			[5] = state_table
		--]]
		if flag_47 == "ShamisenTuning" or flag_47 == "ShamisenScale" then
			rewrite()
		elseif flag_47 == "ShamisenToggleKeys" then
			v_u_3 = false

			if v_u_2 then
				v_u_2 = false
				fingered(not state_table and 1 or state_table.String, true)
			end
		end
	end)
	rewrite()
end

local vector2_6 = Vector2.new(190, 44)
local flag_48 = nil

local function drawTop() --[[ Line: 1373 ]]
	--[[
	Upvalues:
		[1] = InputMode
		[2] = flag
		[3] = flag_2
		[4] = UIState
		[5] = refusal
		[6] = ShamisenTop
		[7] = Keybinds
		[8] = flag_6
		[9] = flag_48
		[10] = t
		[11] = Words
		[12] = ScreenScale
		[13] = PutAway
		[14] = vector2_6
		[15] = localPlayer
		[16] = GuiService
	--]]
	local flag_49 = InputMode.isTouch()
	local PutAway_2 = InputMode.isGamepad()
	local v_99 = not (flag or flag_2) and ((flag_49 or PutAway_2) and (UIState.MenuOpen and UIState.Playing))

	if v_99 then
		v_99 = refusal() == nil
	end

	if flag then
		v_99 = flag_49 or (PutAway_2 or v_99)
	end

	if ShamisenTop.Enabled ~= v_99 then
		ShamisenTop.Enabled = v_99
	end

	if v_99 then
		v_99 = flag and "PutAway" or "Shamisen"

		if PutAway_2 then
			flag_49 = Keybinds.padLabel("ButtonY")
		else
			flag_49 = nil
		end

		local v_100

		if v_99 ~= flag_6 or flag_49 ~= flag_48 then
			flag_6 = v_99
			flag_48 = flag_49

			if v_99 == "Shamisen" then
				v_99 = t("SHAMISEN")
			else
				v_99 = t("PUT AWAY")
			end

			v_100 = Words

			if flag_49 then
				v_99 = flag_49 .. "   " .. v_99
			end

			v_100.Text = v_99
		end

		local v_101

		if PutAway_2 then
			PutAway_2 = ScreenScale.get()
			ShamisenTop.IgnoreGuiInset = false
			PutAway.AnchorPoint = Vector2.new(1, 0.5)
			v_100 = PutAway
			flag_49 = vector2_6.X * PutAway_2
			v_101 = math.floor(flag_49)
			flag_49 = vector2_6.Y * PutAway_2
			v_100.Size = UDim2.fromOffset(v_101, (math.floor(flag_49)))
			v_101 = PutAway
			local v_102 = 28 * PutAway_2
			v_101.Position = UDim2.new(1, -math.floor(v_102), 0.5, 0)
			return
		else
			v_101 = localPlayer:FindFirstChild("PlayerGui")

			if v_101 then
				v_101 = localPlayer.PlayerGui:FindFirstChild("TouchControls")
			end

			for index_21, entry_10 in { "MENU", "BOARD" } do
				if v_101 then
					v_99 = v_101:FindFirstChild(entry_10, true)
				else
					v_99 = v_101
				end

				if not v_99 or (not v_99:IsA("GuiObject") or (not v_99.Visible or v_100 ~= nil and v_99.AbsolutePosition.X >= v_100.AbsolutePosition.X)) then
					continue
				end

				v_100 = v_99
			end

			if nil then
				v_101 = v_100.AbsoluteSize
				v_99 = GuiService:GetGuiInset()
				PutAway.AnchorPoint = Vector2.new(1, 0)
				PutAway_2 = PutAway
				local v_103 = v_101.X * 1.5
				PutAway_2.Size = UDim2.fromOffset(math.floor(v_103), v_101.Y)
				PutAway.Position = UDim2.fromOffset(v_100.AbsolutePosition.X - 8, v_100.AbsolutePosition.Y + v_99.Y)
				ShamisenTop.IgnoreGuiInset = true
			else
				ShamisenTop.IgnoreGuiInset = false
				PutAway.Size = UDim2.fromOffset(100, 30)
				PutAway.Position = UDim2.new(1, -12, 0, 6)
			end
		end
	else
		return
	end
end

local function shadeStrings() --[[ Line: 1426 ]]
	--[[
	Upvalues:
		[1] = Strings
		[2] = value_2
		[3] = Lying
		[4] = value_4
		[5] = collectionData
	--]]
	local value_43 = Strings.AbsoluteSize.Y / value_2

	if value_43 <= 0 then
		return
	else
		local value_44 = Lying.AbsoluteSize.X / value_43
		local value_45 = value_44 - value_4

		if math.abs(value_45) >= 0.5 then
			value_4 = value_44
			local color_21 = Color3.new(0.5, 0.5, 0.5)
			value_45 = Strings.AbsolutePosition.X + 12.544 * value_43

			for index_22, collection_14 in collectionData do
				value_43 = value_45 - collection_14.AbsolutePosition.X
				local uiStyle_19 = value_43 / math.max(collection_14.AbsoluteSize.X, 1)
				local value_46 = math.clamp(uiStyle_19, 0.03, 0.97)
				uiStyle_19 = collection_14:FindFirstChildOfClass("UIGradient")

				if not uiStyle_19 then
					continue
				end

				uiStyle_19.Color = ColorSequence.new({
					ColorSequenceKeypoint.new(0, Color3.new(1, 1, 1)),
					ColorSequenceKeypoint.new(value_46 - 0.002, Color3.new(1, 1, 1)),
					ColorSequenceKeypoint.new(value_46 + 0.002, color_21),
					ColorSequenceKeypoint.new(1, color_21)
				})
			end
		end
	end
end

local function draw() --[[ Line: 1454 ]]
	--[[
	Upvalues:
		[1] = InputMode
		[2] = Shamisen_3
		[3] = flag
		[4] = UIState
		[5] = Keys
		[6] = Touch
		[7] = v_u_8
		[8] = Lying
		[9] = value_2
		[10] = shadeStrings
		[11] = TouchSustainTable
		[12] = Shamisen
		[13] = entryTable
		[14] = entryData
		[15] = v_u_2
		[16] = v_u_3
		[17] = flag_5
		[18] = color_18
		[19] = color_17
		[20] = color_19
		[21] = color_20
		[22] = color_16
		[23] = RED
		[24] = INK
		[25] = TouchLook
		[26] = X
		[27] = Bachi
		[28] = flag_3
		[29] = collectionState
		[30] = color
		[31] = color_2
		[32] = flag_8
		[33] = ShamisenLook
	--]]
	local flag_50 = InputMode.isTouch()
	local v_104 = Shamisen_3
	local value_47 = flag and not UIState.MenuOpen

	if value_47 then
		value_47 = not UIState.HideUI
	end

	v_104.Enabled = value_47
	Keys.Visible = not flag_50
	Touch.Visible = flag_50
	value_47 = flag_50 and 1 or 0.75

	if v_u_8.Scale ~= value_47 then
		v_u_8.Scale = value_47
		Lying.Size = UDim2.new(1 / value_47, 0, 0, value_2)
	end

	shadeStrings()
	value_47 = os.clock()
	v_104 = UIState.Settings.ShamisenPluckKeys == true
	local Stroke, color_24, frame_12, v_105

	for index_23, TouchSustain in TouchSustainTable do
		local v_107 = false
		local color_22 = tonumber(string.match(index_23, "^Position(%d)$"))
		local value_48 = tonumber(string.match(index_23, "^Pluck(%d)$"))
		local frame_11, Key_7

		if color_22 then
			local color_23
			color_23, frame_11 = Shamisen.keySpot(color_22)
			local Stroke, Key_7, color_22 = #entryTable, 1, -1
			Stroke = Stroke + color_22
if Stroke <= Key_7 then
end
			Key_7, color_22 = Shamisen.keySpot(entryTable[Stroke])

			if Key_7 == color_23 then
				v_107 = 0 == frame_11
			else
				v_107 = color_22 == frame_11
			end

			if TouchSustain.Bead then
				frame_11 = TouchSustain.Frame

				if v_107 then
					color_22 = color_18
				else
					color_22 = color_17
				end

				frame_11.BackgroundColor3 = color_22
				Key_7 = TouchSustain.Key

				if v_107 then
					local color_23 = color_17
				else
					local color_23 = color_19
				end

				Key_7.TextColor3 = color_23
				TouchSustain.Key.Visible = not flag_50
				Stroke = TouchSustain.Stroke

				if v_107 then
					color_24 = color_20
				else
					color_24 = color_16
				end

				Stroke.Color = color_24
			else
				frame_12 = TouchSustain.Frame

				if v_107 then
					v_105 = RED
				else
					v_105 = INK
				end

				frame_12.BackgroundColor3 = v_105
				TouchSustain.Frame.BackgroundTransparency = v_107 and 0.08 or TouchLook.FILL_CLEAR
			end
		else
			if value_48 then
				TouchSustain.Frame.Visible = v_104
				v_107 = value_47 - (entryData[value_48] or -1) < 0.12
			elseif index_23 == "Octave" or index_23 == "TouchOctave" then
				v_107 = v_u_2
			elseif index_23 == "Sustain" then
				v_107 = v_u_3
			elseif index_23 == "TouchSustain" then
				v_107 = flag_5
			end

			if TouchSustain.Bead then
				frame_11 = TouchSustain.Frame

				if v_107 then
					color_22 = color_18
				else
					color_22 = color_17
				end

				frame_11.BackgroundColor3 = color_22
				Key_7 = TouchSustain.Key

				if v_107 then
					local color_23 = color_17
				else
					local color_23 = color_19
				end

				Key_7.TextColor3 = color_23
				TouchSustain.Key.Visible = not flag_50
				Stroke = TouchSustain.Stroke

				if v_107 then
					color_24 = color_20
				else
					color_24 = color_16
				end

				Stroke.Color = color_24
			else
				frame_12 = TouchSustain.Frame

				if v_107 then
					v_105 = RED
				else
					v_105 = INK
				end

				frame_12.BackgroundColor3 = v_105
				TouchSustain.Frame.BackgroundTransparency = v_107 and 0.08 or TouchLook.FILL_CLEAR
			end
		end
	end

	local v_107 = X
	Bachi.Visible = v_107 ~= nil

	if v_107 then
		Bachi.Position = UDim2.fromScale(v_107.X, v_107.Y)
		v_107 = flag_3 and 0 or 0.6

		for index_24, entry_11 in Bachi:GetChildren() do
			if not entry_11:IsA("Frame") then
				continue
			end

			entry_11.BackgroundTransparency = v_107
		end
	end

	v_107 = os.clock()

	for gui_2, collection_15 in collectionState do
		local value_49 = v_107 - collection_15
		v_104 = gui_2:GetAttribute("Thick")
		flag_50 = gui_2:GetAttribute("Upright") == true
		v_105 = 1

		if value_49 > 0.4 then
			collectionState[gui_2] = nil
			gui_2.BackgroundColor3 = color
		else
			frame_12 = 1 - value_49 / 0.4
			color_24 = 1.4 * frame_12
			Stroke = value_49 * 70
			value_49 = math.sin(Stroke)
			v_105 = 1 + color_24 * (math.abs(value_49) * 0.4 + 0.6)
			gui_2.BackgroundColor3 = color:Lerp(color_2, frame_12)
		end

		if flag_50 then
			local uDim2 = UDim2.new(0, v_104 * v_105, gui_2.Size.Y.Scale, gui_2.Size.Y.Offset)
		else
			local uDim2_2 = UDim2.new(gui_2.Size.X.Scale, gui_2.Size.X.Offset, 0, v_104 * v_105)
		end

		gui_2.Size = flag_50
	end

	if flag_8 then
		flag_8.Text = "Studio: sounds " .. ShamisenLook.soundSet() .. "  (1 2 3 switch)  ·  ring " .. (ShamisenLook.ring() and "on" or "off") .. "  (4)"
	end
end

local function update(self_3: number) --[[ Line: 1540 ]]
	--[[
	Upvalues:
		[1] = localPlayer
		[2] = UserInputService
		[3] = UIState
		[4] = X
		[5] = GuiService
		[6] = InputMode
		[7] = cframe
		[8] = draw
	--]]
	local camera = workspace.CurrentCamera
	local v_108 = localPlayer.Character
	local v_109

	if v_108 then
		v_109 = v_108:FindFirstChildOfClass("Humanoid")
	else
		v_109 = v_108
	end

	if v_108 then
		v_108 = v_108:FindFirstChild("HumanoidRootPart")
	end

	if v_109 == nil or (v_109.Health <= 0 or (v_108 == nil or not v_108:IsA("BasePart"))) then
		v_108 = nil
	end

	if camera ~= nil and v_108 ~= nil then
		camera.CameraType = Enum.CameraType.Scriptable
		UserInputService.MouseBehavior = Enum.MouseBehavior.Default
		UIState.ShowCursor = X == nil and true or (GuiService.MenuIsOpen or UIState.MenuOpen)
		v_109 = v_108.CFrame * CFrame.lookAt(Vector3.new(-4.2, 0.6, -7.2), Vector3.new(-0.2, -1.5, -0.9))

		if not InputMode.isTouch() then
			v_109 = v_109 * CFrame.Angles(-0.06981317007977318, 0, 0)
		end

		local cframe_3 = cframe or camera.CFrame
		local v_110 = self_3 * 5
		cframe = cframe_3:Lerp(v_109, (math.min(1, v_110)))
		camera.CFrame = cframe
		draw()
	end
end
toggleTable.update = update

local function start() --[[ Line: 1559 ]]
	--[[
	Upvalues:
		[1] = build
		[2] = RunService
		[3] = drawTop
		[4] = Shamisen_2
		[5] = ReplicatedStorage
		[6] = flag_2
		[7] = Hud
		[8] = Shamisen
		[9] = follow
		[10] = finish
		[11] = localPlayer
		[12] = begin
		[13] = UserInputService
		[14] = Keybinds
		[15] = ShamisenTop
		[16] = InputMode
		[17] = UIState
		[18] = param
		[19] = toggleTable
		[20] = flag
		[21] = onTouch
		[22] = flag_3
		[23] = GuiService
		[24] = click
		[25] = Strings
		[26] = entryTable
		[27] = fingered
		[28] = collection
		[29] = pluck
		[30] = v_u_3
		[31] = v_u_2
		[32] = state_table
		[33] = entry
		[34] = ShamisenLook
		[35] = entry_4
		[36] = flag_4
		[37] = entryState
		[38] = ShamisenPose
		[39] = cross
		[40] = capturedVar_u_1
		[41] = collectionTable
		[42] = value_2
		[43] = entry_5
		[44] = frame
		[45] = frame_2
		[46] = PutAway
		[47] = TouchSustainTable
		[48] = collection_2
		[49] = collectionData
		[50] = flag_5
		[51] = Words
		[52] = X
		[53] = entry_3
		[54] = entry_2
	--]]
	build()
	RunService.RenderStepped:Connect(drawTop)
	task.spawn(function() --[[ Line: 1562 ]]
		--[[
		Upvalues:
			[1] = Shamisen_2
			[2] = ReplicatedStorage
			[3] = flag_2
			[4] = Hud
		--]]
		Shamisen_2 = ReplicatedStorage:WaitForChild("Remotes"):WaitForChild("Shamisen")
		Shamisen_2.OnClientEvent:Connect(function(arguments: string, flag_51) --[[ Line: 1564 ]]
			--[[
			Upvalues:
				[1] = flag_2
				[2] = Hud
			--]]
			if arguments == "Refused" and type(flag_51) == "string" then
				flag_2 = false
				Hud.notice(flag_51, 3)
			end
		end)
	end)

	local function watchBody(param_45: userdata) --[[ Line: 1571 ]]
		--[[
		Upvalues:
			[1] = Shamisen
			[2] = follow
			[3] = finish
			[4] = localPlayer
			[5] = begin
		--]]
		param_45:GetAttributeChangedSignal(Shamisen.PLAYING):Connect(follow)
		local v_111 = param_45:WaitForChild("Humanoid", 10)

		if v_111 and v_111:IsA("Humanoid") then
			v_111.Died:Connect(finish)
		end

		v_111 = localPlayer.Character
		local v_112

		if v_111 then
			v_112 = v_111:FindFirstChildOfClass("Humanoid")
		else
			v_112 = v_111
		end

		local v_113

		if v_111 then
			v_113 = v_111:FindFirstChild("HumanoidRootPart")
		else
			v_113 = v_111
		end

		if v_112 == nil or (v_112.Health <= 0 or (v_113 == nil or not v_113:IsA("BasePart"))) then
			v_111 = nil
		end

		if v_111 and v_111:GetAttribute(Shamisen.PLAYING) == true then
			begin()
		else
			finish()
		end
	end

	if localPlayer.Character then
		task.spawn(watchBody, localPlayer.Character)
	end

	localPlayer.CharacterAdded:Connect(function(character_7) --[[ Line: 1582 ]]
		--[[
		Upvalues:
			[1] = finish
			[2] = watchBody
		--]]
		finish()
		watchBody(character_7)
	end)
	localPlayer.CharacterRemoving:Connect(finish)
	UserInputService.InputBegan:Connect(function(input: userdata, flag_52: boolean) --[[ Line: 1588 ]]
		--[[
		Upvalues:
			[1] = Keybinds
			[2] = ShamisenTop
			[3] = InputMode
			[4] = UIState
			[5] = param
			[6] = toggleTable
			[7] = flag
			[8] = onTouch
			[9] = flag_3
			[10] = GuiService
			[11] = click
			[12] = UserInputService
			[13] = Strings
			[14] = Shamisen
			[15] = entryTable
			[16] = fingered
			[17] = collection
			[18] = pluck
			[19] = v_u_3
			[20] = v_u_2
			[21] = state_table
			[22] = RunService
			[23] = entry
			[24] = ShamisenLook
		--]]
		if Keybinds.handled(input, flag_52) or Keybinds.isCapturing() then
			return
		elseif Keybinds.isPad(input) and (input.KeyCode.Name == "ButtonY" and (ShamisenTop.Enabled and InputMode.isGamepad())) then
			if UIState.MenuOpen and param then
				param()
			end

			toggleTable.toggle()
			return
		elseif Keybinds.is(input, "Shamisen") then
			if not UIState.MenuOpen then
				toggleTable.toggle()
			end

			return
		elseif flag and not UIState.MenuOpen then
			if input.UserInputType == Enum.UserInputType.Touch then
				onTouch(input, Vector2.new(input.Position.X, input.Position.Y), "Began")
				return
			else
				local flag_53

				if input.UserInputType == Enum.UserInputType.MouseButton1 then
					flag_3 = true
					flag_53 = flag and not (InputMode.isTouch() or UIState.MenuOpen)

					if flag_53 then
						flag_53 = not GuiService.MenuIsOpen
					end

					if flag_53 then
						click((UserInputService:GetMouseLocation() - GuiService:GetGuiInset() - Strings.AbsolutePosition) / Strings.AbsoluteSize)
					end

					return
				else
					for index_25 = 1, Shamisen.POSITIONS do
						if not Keybinds.is(input, "Position" .. index_25) then
							continue
						end

						flag_53 = table.find(entryTable, index_25)

						if flag_53 then
							table.remove(entryTable, flag_53)
						end

						table.insert(entryTable, index_25)
						fingered(Shamisen.keySpot(index_25), true)
						return
					end

					if UIState.Settings.ShamisenPluckKeys == true then
						flag_53 = not InputMode.isTouch()
					else
						flag_53 = false
					end

					if flag_53 then
						for index_26 in collection do
							if not Keybinds.is(input, "Pluck" .. index_26) then
								continue
							end

							pluck(index_26, 6, true)
							return
						end
					end

					if Keybinds.is(input, "Sustain") then
						v_u_3 = UIState.Settings.ShamisenToggleKeys ~= true and true or not v_u_3
						return
					elseif Keybinds.is(input, "Octave") then
						flag_53 = UIState.Settings.ShamisenToggleKeys ~= true and true or not v_u_2

						if flag_53 ~= v_u_2 then
							v_u_2 = flag_53
							fingered(not state_table and 1 or state_table.String, true)
						end

						return
					elseif RunService:IsStudio() and entry[input.KeyCode] then
						ShamisenLook.setSoundSet(entry[input.KeyCode])
					elseif RunService:IsStudio() and input.KeyCode == Enum.KeyCode.Four then
						ShamisenLook.setRing(not ShamisenLook.ring())
					end
				end
			end
		else
			return
		end
	end)
	UserInputService.InputEnded:Connect(function(input_2: userdata) --[[ Line: 1653 ]]
		--[[
		Upvalues:
			[1] = flag
			[2] = InputMode
			[3] = UIState
			[4] = entry_4
			[5] = entryTable
			[6] = fingered
			[7] = Shamisen
			[8] = v_u_2
			[9] = state_table
			[10] = flag_3
			[11] = flag_4
			[12] = Keybinds
			[13] = v_u_3
		--]]
		local Kind

		if input_2.UserInputType == Enum.UserInputType.Touch then
			Vector2.new(input_2.Position.X, input_2.Position.Y)

			if flag and InputMode.isTouch() then
				if UIState.MenuOpen then
					return
				end

				Kind = entry_4[input_2]

				if Kind then
					entry_4[input_2] = nil

					if Kind.Kind == "Pad" then
						local flag_54 = table.find(entryTable, Kind.Pad)

						if flag_54 then
							table.remove(entryTable, flag_54)
							fingered(Shamisen.keySpot(v_3), true)
							return
						end
					elseif Kind.Kind == "Octave" then
						v_u_2 = false
						fingered(not state_table and 1 or state_table.String, true)
					end
				end
			end

			return
		elseif input_2.UserInputType == Enum.UserInputType.MouseButton1 then
			flag_3 = false
			flag_4 = nil
			return
		else
			for index_27 = 1, Shamisen.POSITIONS do
				if not Keybinds.is(input_2, "Position" .. index_27) then
					continue
				end

				Kind = table.find(entryTable, index_27)

				if Kind then
					table.remove(entryTable, Kind)
					fingered(Shamisen.keySpot(index_27), true)
				end

				return
			end

			if Keybinds.is(input_2, "Sustain") then
				Kind = UIState.Settings.ShamisenToggleKeys == true

				if not Kind then
					if Kind then
						Kind = not v_u_3
					else
						Kind = false
					end

					v_u_3 = Kind
				end
			else
				if Keybinds.is(input_2, "Octave") then
					Kind = UIState.Settings.ShamisenToggleKeys == true

					if Kind then
						return
					end

					if Kind then
						Kind = not v_u_2
					else
						Kind = false
					end

					if Kind ~= v_u_2 then
						v_u_2 = Kind
						fingered(not state_table and 1 or state_table.String, true)
					end
				end

				return
			end
		end
	end)
	UserInputService.TouchMoved:Connect(function(touch: userdata) --[[ Line: 1679 ]]
		--[[
		Upvalues:
			[1] = onTouch
		--]]
		onTouch(touch, Vector2.new(touch.Position.X, touch.Position.Y), "Moved")
	end)

	if RunService:IsStudio() then
		local StudioShamisenInput = Instance.new("BindableFunction")
		StudioShamisenInput.Name = "StudioShamisenInput"

		local function getStateTable(self_4: string?, value_50, value_51, flag_55) --[[ Line: 1686 ]]
			--[[
			Upvalues:
				[1] = toggleTable
				[2] = entryTable
				[3] = fingered
				[4] = Shamisen
				[5] = state_table
				[6] = localPlayer
				[7] = UIState
				[8] = v_u_2
				[9] = entryState
				[10] = ShamisenPose
				[11] = v_u_3
				[12] = pluck
				[13] = InputMode
				[14] = click
				[15] = flag_4
				[16] = RunService
				[17] = cross
				[18] = capturedVar_u_1
				[19] = collectionTable
				[20] = value_2
				[21] = ShamisenLook
				[22] = entry_5
				[23] = onTouch
				[24] = Strings
				[25] = frame
				[26] = frame_2
				[27] = PutAway
				[28] = TouchSustainTable
				[29] = collection
				[30] = collection_2
				[31] = collectionData
				[32] = flag
				[33] = flag_2
				[34] = flag_5
				[35] = Keybinds
				[36] = ShamisenTop
				[37] = Words
				[38] = X
				[39] = flag_3
				[40] = entry_3
				[41] = entry_2
			--]]
			local v_114, v_115, v_116

			if self_4 == "Toggle" then
				toggleTable.toggle()
			else
				if self_4 ~= "Hold" then
					if self_4 == "Press" and type(value_50) == "number" then
						v_114 = table.find(entryTable, value_50)

						if v_114 then
							table.remove(entryTable, v_114)
						end

						table.insert(entryTable, value_50)
						fingered(Shamisen.keySpot(value_50), true)
					elseif self_4 == "Release" and type(value_50) == "number" then
						v_114 = table.find(entryTable, value_50)

						if v_114 then
							table.remove(entryTable, v_114)
							fingered(Shamisen.keySpot(value_50), true)
						end
					elseif self_4 == "Octave" then
						v_u_2 = value_50 == true
						fingered(not state_table and 1 or state_table.String, true)
					elseif self_4 == "Sustain" then
						v_u_3 = value_50 == true
					elseif self_4 == "Key" and (value_50 == "Octave" or value_50 == "Sustain") then
						v_114 = value_51 == true
						local v_161 = UIState.Settings.ShamisenToggleKeys == true

						if not v_161 or v_114 then
							if value_50 == "Sustain" then
								if v_161 then
									v_114 = not v_u_3
								end

								v_u_3 = v_114
							else
								if v_161 then
									v_114 = not v_u_2
								end

								if v_114 ~= v_u_2 then
									v_u_2 = v_114
									fingered(not state_table and 1 or state_table.String, true)
								end
							end
						end
					elseif self_4 == "Pluck" and type(value_50) == "number" then
						pluck(value_50, type(flag_55) ~= "number" and 5 or flag_55, value_51 ~= false)
					elseif self_4 == "PluckKey" and type(value_50) == "number" then
						if UIState.Settings.ShamisenPluckKeys == true then
							v_114 = not InputMode.isTouch()
						else
							v_114 = false
						end

						if v_114 then
							pluck(value_50, 6, true)
						end
					elseif self_4 == "Click" and type(value_50) == "number" then
						click(Vector2.new(0.5, 1 - value_50))

						if type(value_51) == "number" and flag_4 ~= nil then
							v_114 = type(flag_55) ~= "number" and 0.1 or flag_55
							local v_161 = os.clock()

							while os.clock() - v_161 < v_114 do
								local v_159 = RunService.RenderStepped:Wait()
								v_116 = value_51 - value_50
								local v_155 = (os.clock() - v_161) / v_114
								local v_153 = value_50 + v_116 * math.min(1, v_155)
								cross(capturedVar_u_1, collectionTable, 6 / value_2, v_115, v_153, v_159, 18 / value_2)
								v_115 = v_153
							end

							cross(capturedVar_u_1, collectionTable, 6 / value_2, value_50, value_51, 0.016666666666666666, 18 / value_2)
						end

						flag_4 = nil
					elseif self_4 == "Sweep" and (type(value_50) == "number" and type(value_51) == "number") then
						v_115 = type(flag_55) ~= "number" and 0.1 or flag_55
						local v_153 = collectionTable
						local v_161 = { v_153[1] < value_50, v_153[2] < value_50, v_153[3] < value_50 }
						v_153 = os.clock()

						while os.clock() - v_153 < v_115 do
							local v_155 = RunService.RenderStepped:Wait()
							v_116 = value_51 - value_50
							local v_145 = (os.clock() - v_153) / v_115
							local v_150 = value_50 + v_116 * math.min(1, v_145)
							cross(v_161, collectionTable, 6 / value_2, v_159, v_150, v_155, 18 / value_2)
							v_114 = os.clock()
							local v_159 = v_150
						end

						local v_128 = 6 / value_2
						local v_155 = os.clock() - v_153
						cross(v_161, collectionTable, v_128, value_50, value_51, math.max(v_155, 0.016666666666666666), 18 / value_2)
					elseif self_4 == "Sounds" and type(value_50) == "string" then
						ShamisenLook.setSoundSet(value_50)
					elseif self_4 == "Ring" then
						ShamisenLook.setRing(value_50 ~= false)
					elseif self_4 == "Finger" and (type(value_50) == "number" and (type(value_51) == "string" and typeof(flag_55) == "Vector2")) then
						entry_5[value_50] = entry_5[value_50] or {}
						onTouch(entry_5[value_50], flag_55, value_51)

						if value_51 == "Ended" then
							entry_5[value_50] = nil
						end
					elseif self_4 == "Spot" then
						local function v_150(AbsolutePosition_3: userdata) --[[ Line: 1766 ]]
							local X_18 = AbsolutePosition_3.AbsolutePosition + AbsolutePosition_3.AbsoluteSize / 2
							return {
								X_18.X,
								X_18.Y,
								AbsolutePosition_3.AbsoluteSize.X,
								AbsolutePosition_3.AbsoluteSize.Y
							}
						end

						local stateTableState = {
							["pointing"] = nil,
							["ShamisenScale"] = nil,
							["loudness"] = nil,
							["click"] = nil,
							["mouse"] = nil,
							["inside"] = nil
						}
						local v_153 = Strings
						local v_155 = v_153.AbsolutePosition + v_153.AbsoluteSize / 2
						stateTableState.Strings = {
							v_155.X,
							v_155.Y,
							v_153.AbsoluteSize.X,
							v_153.AbsoluteSize.Y
						}
						v_153 = frame
						v_155 = v_153.AbsolutePosition + v_153.AbsoluteSize / 2
						stateTableState.Octave = {
							v_155.X,
							v_155.Y,
							v_153.AbsoluteSize.X,
							v_153.AbsoluteSize.Y
						}
						v_153 = frame_2
						v_155 = v_153.AbsolutePosition + v_153.AbsoluteSize / 2
						stateTableState.Sustain = {
							v_155.X,
							v_155.Y,
							v_153.AbsoluteSize.X,
							v_153.AbsoluteSize.Y
						}
						v_153 = PutAway
						v_155 = v_153.AbsolutePosition + v_153.AbsoluteSize / 2
						stateTableState.PutAway = {
							v_155.X,
							v_155.Y,
							v_153.AbsoluteSize.X,
							v_153.AbsoluteSize.Y
						}
						v_153 = TouchSustainTable.Octave.Frame
						v_155 = v_153.AbsolutePosition + v_153.AbsoluteSize / 2
						stateTableState.OctaveKey = {
							v_155.X,
							v_155.Y,
							v_153.AbsoluteSize.X,
							v_153.AbsoluteSize.Y
						}
						v_153 = TouchSustainTable.Sustain.Frame
						v_155 = v_153.AbsolutePosition + v_153.AbsoluteSize / 2
						stateTableState.SustainKey = {
							v_155.X,
							v_155.Y,
							v_153.AbsoluteSize.X,
							v_153.AbsoluteSize.Y
						}

						for index_28 in collection do
							v_153 = "PluckKey" .. index_28
							local frame_13 = TouchSustainTable["Pluck" .. index_28].Frame
							local v_159 = frame_13.AbsolutePosition + frame_13.AbsoluteSize / 2
							stateTableState[v_153] = {
								v_159.X,
								v_159.Y,
								frame_13.AbsoluteSize.X,
								frame_13.AbsoluteSize.Y
							}
						end

						for index_29, collection_16 in collection_2 do
							v_153 = "Pad" .. index_29
							v_155 = collection_16.AbsolutePosition + collection_16.AbsoluteSize / 2
							stateTableState[v_153] = {
								v_155.X,
								v_155.Y,
								collection_16.AbsoluteSize.X,
								collection_16.AbsoluteSize.Y
							}
						end

						for index_30, collection_17 in collectionData do
							v_153 = "Line" .. index_30
							v_155 = collection_17.AbsolutePosition + collection_17.AbsoluteSize / 2
							stateTableState[v_153] = {
								v_155.X,
								v_155.Y,
								collection_17.AbsoluteSize.X,
								collection_17.AbsoluteSize.Y
							}
						end

						return stateTableState
					end
				end

				table.clear(entryTable)

				if type(value_50) ~= "number" or value_50 <= 0 then
					local v_150 = not state_table and 1 or state_table.String
					local v_153 = localPlayer.Character

					if v_153 then
						local v_155 = v_153:FindFirstChildOfClass("Humanoid")
					else
						local v_155 = v_153
					end

					if v_153 then
						local v_159 = v_153:FindFirstChild("HumanoidRootPart")
					else
						local v_159 = v_153
					end

					if v_155 == nil or (v_155.Health <= 0 or (v_159 == nil or not v_159:IsA("BasePart"))) then
						v_153 = nil
					end

					if v_153 == nil then
					end

					local v_155 = UIState.Settings
					v_115 = v_155.ShamisenTuning
					local v_161 = v_155.ShamisenScale

					for index_31 = #entryTable, 1, -1 do
						v_155, v_114 = Shamisen.keySpot(entryTable[index_31])

						if v_155 ~= v_150 then
							continue
						end

						local v_145
						v_155, v_145 = v_159(v_115, v_161, v_150, v_114, v_u_2)
						v_116 = entryState[v_150]
						ShamisenPose.hold(v_153, v_145)
					end

					local v_145
					v_155, v_145 = Shamisen.pitchOf(v_115, v_161, v_150, 0, v_u_2)
					v_116 = entryState[v_150]
					ShamisenPose.hold(v_153, v_145)
				end

				local v_145 = table.find(entryTable, value_50)

				if v_145 then
					table.remove(entryTable, v_145)
				end

				table.insert(entryTable, value_50)
				fingered(Shamisen.keySpot(value_50), true)
			end

			::l0__u0::
			local v_145 = localPlayer.Character

			if v_145 then
				local v_153 = v_145:FindFirstChildOfClass("Humanoid")
			else
				local v_153 = v_145
			end

			if v_145 then
				local v_150 = v_145:FindFirstChild("HumanoidRootPart")
			else
				local v_150 = v_145
			end

			if v_153 == nil or (v_153.Health <= 0 or (v_150 == nil or not v_150:IsA("BasePart"))) then
				v_145 = nil
			end

			local v_150 = {
				["Octave"] = nil,
				["Pad"] = nil,
				["Moved"] = nil,
				["clamp"] = nil,
				["ShamisenScale"] = nil,
				["loudness"] = nil,
				["Ended"] = nil,
				["onTouch"] = nil,
				["TouchControlsEnabled"] = nil,
				["robloxTouch"] = nil,
				["Enabled"] = nil,
				["pcall"] = nil,
				["prompts"] = nil,
				["Shamisen"] = nil,
				["stowNow"] = nil,
				["Enum"] = nil,
				["HumanoidStateType"] = nil,
				["Jumping"] = nil,
				["bodyShares"] = nil,
				["GetStateEnabled"] = nil,
				["SetStateEnabled"] = nil,
				["Playing"] = flag,
				["Asked"] = flag_2
			}

			if v_145 then
				local v_153 = v_145:GetAttribute(Shamisen.PLAYING)
			else
				local v_153 = nil
			end

			v_150.Attribute = v_153
			local v_153 = {}
			local v_154

			for index_32 = #entryTable, 1, -1 do
				local v_155
				v_116, v_155 = Shamisen.keySpot(entryTable[index_32])

				if v_116 ~= 1 then
					continue
				end

				for index_33 = #entryTable, 1, -1 do
					local v_159
					v_116, v_159 = Shamisen.keySpot(entryTable[index_33])

					if v_116 ~= 2 then
						continue
					end

					for index_34 = #entryTable, 1, -1 do
						local v_161
						v_115, v_161 = Shamisen.keySpot(entryTable[index_34])

						if v_115 ~= 3 then
							continue
						end

						__set_list(v_153, 1, {v_155, v_159, v_161})
						v_150.Spots = v_153
						v_150.Octave = v_u_2
						v_150.Sustain = v_u_3
						v_150.TouchRing = flag_5
						v_150.PluckKeys = UIState.Settings.ShamisenPluckKeys == true
						v_150.ToggleKeys = UIState.Settings.ShamisenToggleKeys == true
						v_150.PluckNames = { Keybinds.label("Pluck1"), Keybinds.label("Pluck2"), Keybinds.label("Pluck3") }

						if ShamisenTop.Enabled then
							v_114 = Words.Text
						else
							v_114 = false
						end

						v_150.Top = v_114
						v_150.Pointer = X
						v_150.MouseHeld = flag_3
						v_150.Set = ShamisenLook.soundSet()
						v_150.Tuning = UIState.Settings.ShamisenTuning
						v_150.Scale = UIState.Settings.ShamisenScale
						v_150.Touch = InputMode.isTouch()
						v_150.Notes = #entry_3
						v_150.Ring = ShamisenLook.ring()
						v_150.Pitches = { entry_2[1] or false, entry_2[2] or false, entry_2[3] or false }

						if v_145 then
							v_154 = ShamisenLook.voices(v_145)
						else
							v_154 = nil
						end

						v_150.Voices = v_154
						return v_150
					end

					__set_list(v_153, 1, {v_155, v_159, 0})
					v_150.Spots = v_153
					v_150.Octave = v_u_2
					v_150.Sustain = v_u_3
					v_150.TouchRing = flag_5
					v_150.PluckKeys = UIState.Settings.ShamisenPluckKeys == true
					v_150.ToggleKeys = UIState.Settings.ShamisenToggleKeys == true
					v_150.PluckNames = { Keybinds.label("Pluck1"), Keybinds.label("Pluck2"), Keybinds.label("Pluck3") }

					if ShamisenTop.Enabled then
						v_114 = Words.Text
					else
						v_114 = false
					end

					v_150.Top = v_114
					v_150.Pointer = X
					v_150.MouseHeld = flag_3
					v_150.Set = ShamisenLook.soundSet()
					v_150.Tuning = UIState.Settings.ShamisenTuning
					v_150.Scale = UIState.Settings.ShamisenScale
					v_150.Touch = InputMode.isTouch()
					v_150.Notes = #entry_3
					v_150.Ring = ShamisenLook.ring()
					v_150.Pitches = { entry_2[1] or false, entry_2[2] or false, entry_2[3] or false }

					if v_145 then
						v_154 = ShamisenLook.voices(v_145)
					else
						v_154 = nil
					end

					v_150.Voices = v_154
					return v_150
				end

				for index_34 = #entryTable, 1, -1 do
					local v_161
					v_115, v_161 = Shamisen.keySpot(entryTable[index_34])

					if v_115 ~= 3 then
						continue
					end

					__set_list(v_153, 1, {v_155, v_159, v_161})
					v_150.Spots = v_153
					v_150.Octave = v_u_2
					v_150.Sustain = v_u_3
					v_150.TouchRing = flag_5
					v_150.PluckKeys = UIState.Settings.ShamisenPluckKeys == true
					v_150.ToggleKeys = UIState.Settings.ShamisenToggleKeys == true
					v_150.PluckNames = { Keybinds.label("Pluck1"), Keybinds.label("Pluck2"), Keybinds.label("Pluck3") }

					if ShamisenTop.Enabled then
						v_114 = Words.Text
					else
						v_114 = false
					end

					v_150.Top = v_114
					v_150.Pointer = X
					v_150.MouseHeld = flag_3
					v_150.Set = ShamisenLook.soundSet()
					v_150.Tuning = UIState.Settings.ShamisenTuning
					v_150.Scale = UIState.Settings.ShamisenScale
					v_150.Touch = InputMode.isTouch()
					v_150.Notes = #entry_3
					v_150.Ring = ShamisenLook.ring()
					v_150.Pitches = { entry_2[1] or false, entry_2[2] or false, entry_2[3] or false }

					if v_145 then
						v_154 = ShamisenLook.voices(v_145)
					else
						v_154 = nil
					end

					v_150.Voices = v_154
					return v_150
				end

				__set_list(v_153, 1, {v_155, 0, 0})
				v_150.Spots = v_153
				v_150.Octave = v_u_2
				v_150.Sustain = v_u_3
				v_150.TouchRing = flag_5
				v_150.PluckKeys = UIState.Settings.ShamisenPluckKeys == true
				v_150.ToggleKeys = UIState.Settings.ShamisenToggleKeys == true
				v_150.PluckNames = { Keybinds.label("Pluck1"), Keybinds.label("Pluck2"), Keybinds.label("Pluck3") }

				if ShamisenTop.Enabled then
					v_114 = Words.Text
				else
					v_114 = false
				end

				v_150.Top = v_114
				v_150.Pointer = X
				v_150.MouseHeld = flag_3
				v_150.Set = ShamisenLook.soundSet()
				v_150.Tuning = UIState.Settings.ShamisenTuning
				v_150.Scale = UIState.Settings.ShamisenScale
				v_150.Touch = InputMode.isTouch()
				v_150.Notes = #entry_3
				v_150.Ring = ShamisenLook.ring()
				v_150.Pitches = { entry_2[1] or false, entry_2[2] or false, entry_2[3] or false }

				if v_145 then
					v_154 = ShamisenLook.voices(v_145)
				else
					v_154 = nil
				end

				v_150.Voices = v_154
				return v_150
			end

			for index_33 = #entryTable, 1, -1 do
				local v_159
				v_116, v_159 = Shamisen.keySpot(entryTable[index_33])

				if v_116 ~= 2 then
					continue
				end

				for index_34 = #entryTable, 1, -1 do
					local v_161
					v_115, v_161 = Shamisen.keySpot(entryTable[index_34])

					if v_115 ~= 3 then
						continue
					end

					__set_list(v_153, 1, {v_155, v_159, v_161})
					v_150.Spots = v_153
					v_150.Octave = v_u_2
					v_150.Sustain = v_u_3
					v_150.TouchRing = flag_5
					v_150.PluckKeys = UIState.Settings.ShamisenPluckKeys == true
					v_150.ToggleKeys = UIState.Settings.ShamisenToggleKeys == true
					v_150.PluckNames = { Keybinds.label("Pluck1"), Keybinds.label("Pluck2"), Keybinds.label("Pluck3") }

					if ShamisenTop.Enabled then
						v_114 = Words.Text
					else
						v_114 = false
					end

					v_150.Top = v_114
					v_150.Pointer = X
					v_150.MouseHeld = flag_3
					v_150.Set = ShamisenLook.soundSet()
					v_150.Tuning = UIState.Settings.ShamisenTuning
					v_150.Scale = UIState.Settings.ShamisenScale
					v_150.Touch = InputMode.isTouch()
					v_150.Notes = #entry_3
					v_150.Ring = ShamisenLook.ring()
					v_150.Pitches = { entry_2[1] or false, entry_2[2] or false, entry_2[3] or false }

					if v_145 then
						v_154 = ShamisenLook.voices(v_145)
					else
						v_154 = nil
					end

					v_150.Voices = v_154
					return v_150
				end

				__set_list(v_153, 1, {v_155, v_159, 0})
				v_150.Spots = v_153
				v_150.Octave = v_u_2
				v_150.Sustain = v_u_3
				v_150.TouchRing = flag_5
				v_150.PluckKeys = UIState.Settings.ShamisenPluckKeys == true
				v_150.ToggleKeys = UIState.Settings.ShamisenToggleKeys == true
				v_150.PluckNames = { Keybinds.label("Pluck1"), Keybinds.label("Pluck2"), Keybinds.label("Pluck3") }

				if ShamisenTop.Enabled then
					v_114 = Words.Text
				else
					v_114 = false
				end

				v_150.Top = v_114
				v_150.Pointer = X
				v_150.MouseHeld = flag_3
				v_150.Set = ShamisenLook.soundSet()
				v_150.Tuning = UIState.Settings.ShamisenTuning
				v_150.Scale = UIState.Settings.ShamisenScale
				v_150.Touch = InputMode.isTouch()
				v_150.Notes = #entry_3
				v_150.Ring = ShamisenLook.ring()
				v_150.Pitches = { entry_2[1] or false, entry_2[2] or false, entry_2[3] or false }

				if v_145 then
					v_154 = ShamisenLook.voices(v_145)
				else
					v_154 = nil
				end

				v_150.Voices = v_154
				return v_150
			end

			for index_34 = #entryTable, 1, -1 do
				local v_161
				v_115, v_161 = Shamisen.keySpot(entryTable[index_34])

				if v_115 ~= 3 then
					continue
				end

				__set_list(v_153, 1, {v_155, v_159, v_161})
				v_150.Spots = v_153
				v_150.Octave = v_u_2
				v_150.Sustain = v_u_3
				v_150.TouchRing = flag_5
				v_150.PluckKeys = UIState.Settings.ShamisenPluckKeys == true
				v_150.ToggleKeys = UIState.Settings.ShamisenToggleKeys == true
				v_150.PluckNames = { Keybinds.label("Pluck1"), Keybinds.label("Pluck2"), Keybinds.label("Pluck3") }

				if ShamisenTop.Enabled then
					v_114 = Words.Text
				else
					v_114 = false
				end

				v_150.Top = v_114
				v_150.Pointer = X
				v_150.MouseHeld = flag_3
				v_150.Set = ShamisenLook.soundSet()
				v_150.Tuning = UIState.Settings.ShamisenTuning
				v_150.Scale = UIState.Settings.ShamisenScale
				v_150.Touch = InputMode.isTouch()
				v_150.Notes = #entry_3
				v_150.Ring = ShamisenLook.ring()
				v_150.Pitches = { entry_2[1] or false, entry_2[2] or false, entry_2[3] or false }

				if v_145 then
					v_154 = ShamisenLook.voices(v_145)
				else
					v_154 = nil
				end

				v_150.Voices = v_154
				return v_150
			end

			__set_list(v_153, 1, {0, 0, 0})
			v_150.Spots = v_153
			v_150.Octave = v_u_2
			v_150.Sustain = v_u_3
			v_150.TouchRing = flag_5
			v_150.PluckKeys = UIState.Settings.ShamisenPluckKeys == true
			v_150.ToggleKeys = UIState.Settings.ShamisenToggleKeys == true
			v_150.PluckNames = { Keybinds.label("Pluck1"), Keybinds.label("Pluck2"), Keybinds.label("Pluck3") }

			if ShamisenTop.Enabled then
				v_114 = Words.Text
			else
				v_114 = false
			end

			v_150.Top = v_114
			v_150.Pointer = X
			v_150.MouseHeld = flag_3
			v_150.Set = ShamisenLook.soundSet()
			v_150.Tuning = UIState.Settings.ShamisenTuning
			v_150.Scale = UIState.Settings.ShamisenScale
			v_150.Touch = InputMode.isTouch()
			v_150.Notes = #entry_3
			v_150.Ring = ShamisenLook.ring()
			v_150.Pitches = { entry_2[1] or false, entry_2[2] or false, entry_2[3] or false }

			if v_145 then
				v_154 = ShamisenLook.voices(v_145)
			else
				v_154 = nil
			end

			v_150.Voices = v_154
			return v_150
		end
		StudioShamisenInput.OnInvoke = getStateTable

		StudioShamisenInput.Parent = ReplicatedStorage
	end
end
toggleTable.start = start

return toggleTable
