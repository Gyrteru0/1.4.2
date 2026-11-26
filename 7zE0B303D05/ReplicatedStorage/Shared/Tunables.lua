-- [[ game.ReplicatedStorage.Shared.Tunables ]]
-- Decompiled with x2125.xyz
local Body = require(script.Parent.Body)
local SwordConfig = require(script.Parent.SwordConfig)
local Weapons = require(script.Parent.Weapons)
local v_1 = {}
local collection = {}
local entry = {}

local function add(param: string, param_2: string, param_3: string, param_4: number, param_5: number, param_6: number, param_7: (...any) -> ...any, param_8: (...any) -> ...any) --[[ Line: 48 ]]
	--[[
	Upvalues:
		[1] = collection
		[2] = entry
	--]]
	local state_table = {
		nil,
		["Name"] = nil,
		["Group"] = nil,
		["Label"] = nil,
		["Min"] = nil,
		["Max"] = nil,
		["Step"] = nil,
		["Get"] = nil,
		["Name"] = param,
		["Group"] = param_2,
		["Label"] = param_3,
		["Min"] = param_4,
		["Max"] = param_5,
		["Step"] = param_6,
		["Get"] = param_7,
		["Set"] = param_8
	}
	table.insert(collection, state_table)
	entry[param] = state_table
end

local function field(stateMap, param_9: string, flag: boolean?) --[[ Line: 55 ]]
	return function() --[[ Line: 56 ]]
		--[[
		Upvalues:
			[1] = flag
			[2] = stateMap
			[3] = param_9
		--]]
		if not flag then
			return stateMap[param_9]
		end

		return math.deg(stateMap[param_9])
	end, function(param_10: number) --[[ Line: 58 ]]
		--[[
		Upvalues:
			[1] = stateMap
			[2] = param_9
			[3] = flag
		--]]
		local entry_2 = stateMap
		local param_11 = param_9

		if flag then
			param_10 = math.rad(param_10)
		end

		entry_2[param_11] = param_10
	end
end

local function axis(stateMapTable, param_12: string, flag_2: string) --[[ Line: 64 ]]
	return function() --[[ Line: 65 ]]
		--[[
		Upvalues:
			[1] = stateMapTable
			[2] = param_12
			[3] = flag_2
		--]]
		return stateMapTable[param_12][flag_2]
	end, function(Z: number) --[[ Line: 67 ]]
		--[[
		Upvalues:
			[1] = stateMapTable
			[2] = param_12
			[3] = flag_2
		--]]
		local X = stateMapTable[param_12]
		local entry_3 = stateMapTable
		local param_13 = param_12
		local X_2

		if flag_2 == "X" then
			X_2 = Z
		else
			X_2 = X.X
		end

		local Y

		if flag_2 == "Y" then
			Y = Z
		else
			Y = X.Y
		end

		if flag_2 ~= "Z" then
			Z = X.Z
		end

		entry_3[param_13] = Vector3.new(X_2, Y, Z)
	end
end

local CUT_SETUPS = Body.CUT_SETUPS

for index, CUTSETUPSTable in CUT_SETUPS do
	local v_2 = string.format("Set-up %d", CUTSETUPSTable.Roll)
	local v_3 = string.format("Setup%d_", CUTSETUPSTable.Roll)
	local v_4 = v_3 .. "Roll"
	local stateTableState = {
		["Z"] = nil,
		["Vector3"] = nil,
		["new"] = "Blade turned, seen from behind (degrees: 90 = edge left, 180 = up)",
		["Roll"] = 0,
		["Sheath"] = 260,
		["Highest"] = 1,
		["list"] = nil,
		["get"] = nil,
		["Name"] = v_4,
		["Group"] = v_2,
		["Get"] = function() --[[ Line: 79 ]]
			--[[
			Upvalues:
				[1] = CUTSETUPSTable
			--]]
			return CUTSETUPSTable.Roll
		end,
		["Set"] = function(param_14: number) --[[ Line: 81 ]]
			--[[
			Upvalues:
				[1] = CUT_SETUPS
				[2] = index
				[3] = CUTSETUPSTable
				[4] = SwordConfig
			--]]
			local Roll = CUT_SETUPS[index - 1]
			local Roll_2 = CUT_SETUPS[index + 1]
			local v_5 = not Roll and 0 or Roll.Roll + 1
			local v_6 = not Roll_2 and 260 or Roll_2.Roll - 1
			local flag_3 = math.clamp(param_14, v_5, v_6)
			CUTSETUPSTable.Roll = flag_3
			local Cut = SwordConfig.Sheath.Cut

			if Roll_2 == nil and Cut.Highest < flag_3 then
				Cut.Highest = flag_3
			elseif Roll == nil and flag_3 < Cut.Lowest then
				Cut.Lowest = flag_3
			end
		end
	}
	table.insert(collection, stateTableState)
	entry[v_4] = stateTableState
	local v_7 = v_3 .. "MouthX"
	local text = "Mouth"
	local text_2 = "X"

	local function v_8() --[[ Line: 65 ]]
		--[[
		Upvalues:
			[1] = CUTSETUPSTable
			[2] = text
			[3] = text_2
		--]]
		return CUTSETUPSTable[text][text_2]
	end

	local text_3 = "Mouth"
	local text_4 = "X"
	local stateTableData = {
		["Z"] = nil,
		["Vector3"] = nil,
		["new"] = "Saya mouth: right / left",
		["Roll"] = -2.5,
		["Sheath"] = 1,
		["Highest"] = 0.05,
		["list"] = nil,
		["get"] = nil,
		["Name"] = v_7,
		["Group"] = v_2,
		["Get"] = v_8,
		["Set"] = function(Z_2: number) --[[ Line: 67 ]]
			--[[
			Upvalues:
				[1] = CUTSETUPSTable
				[2] = text_3
				[3] = text_4
			--]]
			local X_3 = CUTSETUPSTable[text_3]
			local CUT_SETUPS_2 = CUTSETUPSTable
			local text_5 = text_3
			local X_4

			if text_4 == "X" then
				X_4 = Z_2
			else
				X_4 = X_3.X
			end

			local Y_2

			if text_4 == "Y" then
				Y_2 = Z_2
			else
				Y_2 = X_3.Y
			end

			if text_4 ~= "Z" then
				Z_2 = X_3.Z
			end

			CUT_SETUPS_2[text_5] = Vector3.new(X_4, Y_2, Z_2)
		end
	}
	table.insert(collection, stateTableData)
	entry[v_7] = stateTableData
	local v_9 = v_3 .. "MouthY"
	local text_6 = "Mouth"
	local text_7 = "Y"

	local function v_10() --[[ Line: 65 ]]
		--[[
		Upvalues:
			[1] = CUTSETUPSTable
			[2] = text_6
			[3] = text_7
		--]]
		return CUTSETUPSTable[text_6][text_7]
	end

	local text_8 = "Mouth"
	local text_9 = "Y"
	local stateTableTable = {
		["Z"] = nil,
		["Vector3"] = nil,
		["new"] = "Saya mouth: up / down",
		["Roll"] = -1.5,
		["Sheath"] = 1.5,
		["Highest"] = 0.05,
		["list"] = nil,
		["get"] = nil,
		["Name"] = v_9,
		["Group"] = v_2,
		["Get"] = v_10,
		["Set"] = function(Z_3: number) --[[ Line: 67 ]]
			--[[
			Upvalues:
				[1] = CUTSETUPSTable
				[2] = text_8
				[3] = text_9
			--]]
			local X_5 = CUTSETUPSTable[text_8]
			local CUT_SETUPS_3 = CUTSETUPSTable
			local text_10 = text_8
			local X_6

			if text_9 == "X" then
				X_6 = Z_3
			else
				X_6 = X_5.X
			end

			local Y_3

			if text_9 == "Y" then
				Y_3 = Z_3
			else
				Y_3 = X_5.Y
			end

			if text_9 ~= "Z" then
				Z_3 = X_5.Z
			end

			CUT_SETUPS_3[text_10] = Vector3.new(X_6, Y_3, Z_3)
		end
	}
	table.insert(collection, stateTableTable)
	entry[v_9] = stateTableTable
	local v_11 = v_3 .. "MouthZ"
	local text_11 = "Mouth"
	local text_12 = "Z"

	local function v_12() --[[ Line: 65 ]]
		--[[
		Upvalues:
			[1] = CUTSETUPSTable
			[2] = text_11
			[3] = text_12
		--]]
		return CUTSETUPSTable[text_11][text_12]
	end

	local text_13 = "Mouth"
	local text_14 = "Z"
	local state_table_2 = {
		["Z"] = nil,
		["Vector3"] = nil,
		["new"] = "Saya mouth: back / forward (minus is forward)",
		["Roll"] = -2.5,
		["Sheath"] = 0.5,
		["Highest"] = 0.05,
		["list"] = nil,
		["get"] = nil,
		["Name"] = v_11,
		["Group"] = v_2,
		["Get"] = v_12,
		["Set"] = function(Z_4: number) --[[ Line: 67 ]]
			--[[
			Upvalues:
				[1] = CUTSETUPSTable
				[2] = text_13
				[3] = text_14
			--]]
			local X_7 = CUTSETUPSTable[text_13]
			local CUT_SETUPS_4 = CUTSETUPSTable
			local text_15 = text_13
			local X_8

			if text_14 == "X" then
				X_8 = Z_4
			else
				X_8 = X_7.X
			end

			local Y_4

			if text_14 == "Y" then
				Y_4 = Z_4
			else
				Y_4 = X_7.Y
			end

			if text_14 ~= "Z" then
				Z_4 = X_7.Z
			end

			CUT_SETUPS_4[text_15] = Vector3.new(X_8, Y_4, Z_4)
		end
	}
	table.insert(collection, state_table_2)
	entry[v_11] = state_table_2
	local v_13 = v_3 .. "Pitch"
	local flag_4 = nil
	local text_16 = "Pitch"

	local function v_14() --[[ Line: 56 ]]
		--[[
		Upvalues:
			[1] = flag_4
			[2] = CUTSETUPSTable
			[3] = text_16
		--]]
		if not flag_4 then
			return CUTSETUPSTable[text_16]
		end

		return math.deg(CUTSETUPSTable[text_16])
	end

	local text_17 = "Pitch"
	local flag_5 = nil
	local state_table_3 = {
		["Z"] = nil,
		["Vector3"] = nil,
		["new"] = "Hilt tilted up (degrees)",
		["Roll"] = -45,
		["Sheath"] = 90,
		["Highest"] = 1,
		["list"] = nil,
		["get"] = nil,
		["Name"] = v_13,
		["Group"] = v_2,
		["Get"] = v_14,
		["Set"] = function(param_15: number) --[[ Line: 58 ]]
			--[[
			Upvalues:
				[1] = CUTSETUPSTable
				[2] = text_17
				[3] = flag_5
			--]]
			local CUT_SETUPS_5 = CUTSETUPSTable
			local text_18 = text_17

			if flag_5 then
				param_15 = math.rad(param_15)
			end

			CUT_SETUPS_5[text_18] = param_15
		end
	}
	table.insert(collection, state_table_3)
	entry[v_13] = state_table_3
	local v_15 = v_3 .. "Yaw"
	local flag_6 = nil
	local text_19 = "Yaw"

	local function v_16() --[[ Line: 56 ]]
		--[[
		Upvalues:
			[1] = flag_6
			[2] = CUTSETUPSTable
			[3] = text_19
		--]]
		if not flag_6 then
			return CUTSETUPSTable[text_19]
		end

		return math.deg(CUTSETUPSTable[text_19])
	end

	local text_20 = "Yaw"
	local flag_7 = nil
	local state_table_4 = {
		["Z"] = nil,
		["Vector3"] = nil,
		["new"] = "Hilt turned right (degrees)",
		["Roll"] = -60,
		["Sheath"] = 60,
		["Highest"] = 1,
		["list"] = nil,
		["get"] = nil,
		["Name"] = v_15,
		["Group"] = v_2,
		["Get"] = v_16,
		["Set"] = function(param_16: number) --[[ Line: 58 ]]
			--[[
			Upvalues:
				[1] = CUTSETUPSTable
				[2] = text_20
				[3] = flag_7
			--]]
			local CUT_SETUPS_6 = CUTSETUPSTable
			local text_21 = text_20

			if flag_7 then
				param_16 = math.rad(param_16)
			end

			CUT_SETUPS_6[text_21] = param_16
		end
	}
	table.insert(collection, state_table_4)
	entry[v_15] = state_table_4
	local v_17 = v_3 .. "Turn"
	local flag_8 = true
	local text_22 = "Turn"

	local function v_18() --[[ Line: 56 ]]
		--[[
		Upvalues:
			[1] = flag_8
			[2] = CUTSETUPSTable
			[3] = text_22
		--]]
		if not flag_8 then
			return CUTSETUPSTable[text_22]
		end

		return math.deg(CUTSETUPSTable[text_22])
	end

	local text_23 = "Turn"
	local flag_9 = true
	local state_table_5 = {
		["Z"] = nil,
		["Vector3"] = nil,
		["new"] = "Body turned left (degrees)",
		["Roll"] = -20,
		["Sheath"] = 100,
		["Highest"] = 1,
		["list"] = nil,
		["get"] = nil,
		["Name"] = v_17,
		["Group"] = v_2,
		["Get"] = v_18,
		["Set"] = function(param_17: number) --[[ Line: 58 ]]
			--[[
			Upvalues:
				[1] = CUTSETUPSTable
				[2] = text_23
				[3] = flag_9
			--]]
			local CUT_SETUPS_7 = CUTSETUPSTable
			local text_24 = text_23

			if flag_9 then
				param_17 = math.rad(param_17)
			end

			CUT_SETUPS_7[text_24] = param_17
		end
	}
	table.insert(collection, state_table_5)
	entry[v_17] = state_table_5
	local v_19 = v_3 .. "Lean"
	local flag_10 = true
	local text_25 = "Lean"

	local function v_20() --[[ Line: 56 ]]
		--[[
		Upvalues:
			[1] = flag_10
			[2] = CUTSETUPSTable
			[3] = text_25
		--]]
		if not flag_10 then
			return CUTSETUPSTable[text_25]
		end

		return math.deg(CUTSETUPSTable[text_25])
	end

	local text_26 = "Lean"
	local flag_11 = true
	local state_table_6 = {
		["Z"] = nil,
		["Vector3"] = nil,
		["new"] = "Body leaning forward (degrees)",
		["Roll"] = -10,
		["Sheath"] = 30,
		["Highest"] = 1,
		["list"] = nil,
		["get"] = nil,
		["Name"] = v_19,
		["Group"] = v_2,
		["Get"] = v_20,
		["Set"] = function(param_18: number) --[[ Line: 58 ]]
			--[[
			Upvalues:
				[1] = CUTSETUPSTable
				[2] = text_26
				[3] = flag_11
			--]]
			local CUT_SETUPS_8 = CUTSETUPSTable
			local text_27 = text_26

			if flag_11 then
				param_18 = math.rad(param_18)
			end

			CUT_SETUPS_8[text_27] = param_18
		end
	}
	table.insert(collection, state_table_6)
	entry[v_19] = state_table_6
	local v_21 = v_3 .. "Pull"
	local flag_12 = nil
	local text_28 = "Pull"

	local function v_22() --[[ Line: 56 ]]
		--[[
		Upvalues:
			[1] = flag_12
			[2] = CUTSETUPSTable
			[3] = text_28
		--]]
		if not flag_12 then
			return CUTSETUPSTable[text_28]
		end

		return math.deg(CUTSETUPSTable[text_28])
	end

	local text_29 = "Pull"
	local flag_13 = nil
	local state_table_7 = {
		["Z"] = nil,
		["Vector3"] = nil,
		["new"] = "Saya pulled back while drawing (studs)",
		["Roll"] = 0,
		["Sheath"] = 2.5,
		["Highest"] = 0.05,
		["list"] = nil,
		["get"] = nil,
		["Name"] = v_21,
		["Group"] = v_2,
		["Get"] = v_22,
		["Set"] = function(param_19: number) --[[ Line: 58 ]]
			--[[
			Upvalues:
				[1] = CUTSETUPSTable
				[2] = text_29
				[3] = flag_13
			--]]
			local CUT_SETUPS_9 = CUTSETUPSTable
			local text_30 = text_29

			if flag_13 then
				param_19 = math.rad(param_19)
			end

			CUT_SETUPS_9[text_30] = param_19
		end
	}
	table.insert(collection, state_table_7)
	entry[v_21] = state_table_7
end

for index_2, RollTable in SwordConfig.Sheath.Cuts do
	local v_23 = string.format("Cut %d", RollTable.Roll)
	local v_24 = string.format("Cut%d_", RollTable.Roll)
	local v_25 = v_24 .. "Sweep"
	local flag_14 = nil
	local text_31 = "Sweep"

	local function v_26() --[[ Line: 56 ]]
		--[[
		Upvalues:
			[1] = flag_14
			[2] = RollTable
			[3] = text_31
		--]]
		if not flag_14 then
			return RollTable[text_31]
		end

		return math.deg(RollTable[text_31])
	end

	local text_32 = "Sweep"
	local flag_15 = nil
	local state_table_8 = {
		["Z"] = nil,
		["Vector3"] = nil,
		["new"] = "How far the cut swings (degrees)",
		["Roll"] = 90,
		["Sheath"] = 340,
		["Highest"] = 5,
		["list"] = nil,
		["get"] = nil,
		["Name"] = v_25,
		["Group"] = v_23,
		["Get"] = v_26,
		["Set"] = function(param_20: number) --[[ Line: 58 ]]
			--[[
			Upvalues:
				[1] = RollTable
				[2] = text_32
				[3] = flag_15
			--]]
			local Roll_3 = RollTable
			local text_33 = text_32

			if flag_15 then
				param_20 = math.rad(param_20)
			end

			Roll_3[text_33] = param_20
		end
	}
	table.insert(collection, state_table_8)
	entry[v_25] = state_table_8
	local v_27 = v_24 .. "Wrist"
	local flag_16 = nil
	local text_34 = "Wrist"

	local function v_28() --[[ Line: 56 ]]
		--[[
		Upvalues:
			[1] = flag_16
			[2] = RollTable
			[3] = text_34
		--]]
		if not flag_16 then
			return RollTable[text_34]
		end

		return math.deg(RollTable[text_34])
	end

	local text_35 = "Wrist"
	local flag_17 = nil
	local state_table_9 = {
		["Z"] = nil,
		["Vector3"] = nil,
		["new"] = "Of that, the sword turning in the hand first (degrees)",
		["Roll"] = 0,
		["Sheath"] = 180,
		["Highest"] = 5,
		["list"] = nil,
		["get"] = nil,
		["Name"] = v_27,
		["Group"] = v_23,
		["Get"] = v_28,
		["Set"] = function(param_21: number) --[[ Line: 58 ]]
			--[[
			Upvalues:
				[1] = RollTable
				[2] = text_35
				[3] = flag_17
			--]]
			local Roll_4 = RollTable
			local text_36 = text_35

			if flag_17 then
				param_21 = math.rad(param_21)
			end

			Roll_4[text_36] = param_21
		end
	}
	table.insert(collection, state_table_9)
	entry[v_27] = state_table_9
end

local CutTable = SwordConfig.Sheath.Cut
local flag_18 = nil
local text_37 = "Lowest"

local function v_29() --[[ Line: 56 ]]
	--[[
	Upvalues:
		[1] = flag_18
		[2] = CutTable
		[3] = text_37
	--]]
	if not flag_18 then
		return CutTable[text_37]
	end

	return math.deg(CutTable[text_37])
end

local text_38 = "Lowest"
local flag_19 = nil
local state_table_10 = {
	["Z"] = "Cut_Lowest",
	["Vector3"] = "Cut range and body",
	["new"] = "Lowest blade turn (degrees: 0 = edge down, 90 = left)",
	["Roll"] = 0,
	["Sheath"] = 120,
	["Highest"] = 1,
	["list"] = nil,
	["get"] = nil,
	["Get"] = v_29,
	["Set"] = function(param_22: number) --[[ Line: 58 ]]
		--[[
		Upvalues:
			[1] = CutTable
			[2] = text_38
			[3] = flag_19
		--]]
		local Cut_2 = CutTable
		local text_39 = text_38

		if flag_19 then
			param_22 = math.rad(param_22)
		end

		Cut_2[text_39] = param_22
	end
}
table.insert(collection, state_table_10)
entry.Cut_Lowest = state_table_10
local flag_20 = nil
local text_40 = "Highest"

local function v_30() --[[ Line: 56 ]]
	--[[
	Upvalues:
		[1] = flag_20
		[2] = CutTable
		[3] = text_40
	--]]
	if not flag_20 then
		return CutTable[text_40]
	end

	return math.deg(CutTable[text_40])
end

local text_41 = "Highest"
local flag_21 = nil
local state_table_11 = {
	["Z"] = "Cut_Highest",
	["Vector3"] = "Cut range and body",
	["new"] = "Highest blade turn (degrees: 180 = edge up)",
	["Roll"] = 120,
	["Sheath"] = 240,
	["Highest"] = 1,
	["list"] = nil,
	["get"] = nil,
	["Get"] = v_30,
	["Set"] = function(param_23: number) --[[ Line: 58 ]]
		--[[
		Upvalues:
			[1] = CutTable
			[2] = text_41
			[3] = flag_21
		--]]
		local Cut_3 = CutTable
		local text_42 = text_41

		if flag_21 then
			param_23 = math.rad(param_23)
		end

		Cut_3[text_42] = param_23
	end
}
table.insert(collection, state_table_11)
entry.Cut_Highest = state_table_11
local flag_22 = nil
local text_43 = "ArmFront"

local function v_31() --[[ Line: 56 ]]
	--[[
	Upvalues:
		[1] = flag_22
		[2] = CutTable
		[3] = text_43
	--]]
	if not flag_22 then
		return CutTable[text_43]
	end

	return math.deg(CutTable[text_43])
end

local text_44 = "ArmFront"
local flag_23 = nil
local state_table_12 = {
	["Z"] = "Cut_ArmFront",
	["Vector3"] = "Cut range and body",
	["new"] = "Body joins when the arm comes this close to the shoulder line (degrees)",
	["Roll"] = -40,
	["Sheath"] = 60,
	["Highest"] = 1,
	["list"] = nil,
	["get"] = nil,
	["Get"] = v_31,
	["Set"] = function(param_24: number) --[[ Line: 58 ]]
		--[[
		Upvalues:
			[1] = CutTable
			[2] = text_44
			[3] = flag_23
		--]]
		local Cut_4 = CutTable
		local text_45 = text_44

		if flag_23 then
			param_24 = math.rad(param_24)
		end

		Cut_4[text_45] = param_24
	end
}
table.insert(collection, state_table_12)
entry.Cut_ArmFront = state_table_12
local flag_24 = nil
local text_46 = "ArmLow"

local function v_32() --[[ Line: 56 ]]
	--[[
	Upvalues:
		[1] = flag_24
		[2] = CutTable
		[3] = text_46
	--]]
	if not flag_24 then
		return CutTable[text_46]
	end

	return math.deg(CutTable[text_46])
end

local text_47 = "ArmLow"
local flag_25 = nil
local state_table_13 = {
	["Z"] = "Cut_ArmLow",
	["Vector3"] = "Cut range and body",
	["new"] = "...or points this far down (degrees)",
	["Roll"] = 10,
	["Sheath"] = 90,
	["Highest"] = 1,
	["list"] = nil,
	["get"] = nil,
	["Get"] = v_32,
	["Set"] = function(param_25: number) --[[ Line: 58 ]]
		--[[
		Upvalues:
			[1] = CutTable
			[2] = text_47
			[3] = flag_25
		--]]
		local Cut_5 = CutTable
		local text_48 = text_47

		if flag_25 then
			param_25 = math.rad(param_25)
		end

		Cut_5[text_48] = param_25
	end
}
table.insert(collection, state_table_13)
entry.Cut_ArmLow = state_table_13
local flag_26 = nil
local text_49 = "BodyTurn"

local function v_33() --[[ Line: 56 ]]
	--[[
	Upvalues:
		[1] = flag_26
		[2] = CutTable
		[3] = text_49
	--]]
	if not flag_26 then
		return CutTable[text_49]
	end

	return math.deg(CutTable[text_49])
end

local text_50 = "BodyTurn"
local flag_27 = nil
local state_table_14 = {
	["Z"] = "Cut_BodyTurn",
	["Vector3"] = "Cut range and body",
	["new"] = "Most the body turns in a cut (degrees)",
	["Roll"] = 0,
	["Sheath"] = 160,
	["Highest"] = 1,
	["list"] = nil,
	["get"] = nil,
	["Get"] = v_33,
	["Set"] = function(param_26: number) --[[ Line: 58 ]]
		--[[
		Upvalues:
			[1] = CutTable
			[2] = text_50
			[3] = flag_27
		--]]
		local Cut_6 = CutTable
		local text_51 = text_50

		if flag_27 then
			param_26 = math.rad(param_26)
		end

		Cut_6[text_51] = param_26
	end
}
table.insert(collection, state_table_14)
entry.Cut_BodyTurn = state_table_14
local Sheath = SwordConfig.Sheath
local flag_28 = nil
local text_52 = "SlideSlow"

local function v_34() --[[ Line: 56 ]]
	--[[
	Upvalues:
		[1] = flag_28
		[2] = Sheath
		[3] = text_52
	--]]
	if not flag_28 then
		return Sheath[text_52]
	end

	return math.deg(Sheath[text_52])
end

local text_53 = "SlideSlow"
local flag_29 = nil
local state_table_15 = {
	["Z"] = "Draw_SlideSlow",
	["Vector3"] = "Draw speed",
	["new"] = "Blade sliding out, slow swipe (seconds)",
	["Roll"] = 0.03,
	["Sheath"] = 0.6,
	["Highest"] = 0.01,
	["list"] = nil,
	["get"] = nil,
	["Get"] = v_34,
	["Set"] = function(param_27: number) --[[ Line: 58 ]]
		--[[
		Upvalues:
			[1] = Sheath
			[2] = text_53
			[3] = flag_29
		--]]
		local Sheath_2 = Sheath
		local text_54 = text_53

		if flag_29 then
			param_27 = math.rad(param_27)
		end

		Sheath_2[text_54] = param_27
	end
}
table.insert(collection, state_table_15)
entry.Draw_SlideSlow = state_table_15
local flag_30 = nil
local text_55 = "SlideFast"

local function v_35() --[[ Line: 56 ]]
	--[[
	Upvalues:
		[1] = flag_30
		[2] = Sheath
		[3] = text_55
	--]]
	if not flag_30 then
		return Sheath[text_55]
	end

	return math.deg(Sheath[text_55])
end

local text_56 = "SlideFast"
local flag_31 = nil
local state_table_16 = {
	["Z"] = "Draw_SlideFast",
	["Vector3"] = "Draw speed",
	["new"] = "Blade sliding out, fast swipe (seconds)",
	["Roll"] = 0.03,
	["Sheath"] = 0.6,
	["Highest"] = 0.01,
	["list"] = nil,
	["get"] = nil,
	["Get"] = v_35,
	["Set"] = function(param_28: number) --[[ Line: 58 ]]
		--[[
		Upvalues:
			[1] = Sheath
			[2] = text_56
			[3] = flag_31
		--]]
		local Sheath_3 = Sheath
		local text_57 = text_56

		if flag_31 then
			param_28 = math.rad(param_28)
		end

		Sheath_3[text_57] = param_28
	end
}
table.insert(collection, state_table_16)
entry.Draw_SlideFast = state_table_16
local flag_32 = nil
local text_58 = "DrawSpeedSlow"

local function v_36() --[[ Line: 56 ]]
	--[[
	Upvalues:
		[1] = flag_32
		[2] = Sheath
		[3] = text_58
	--]]
	if not flag_32 then
		return Sheath[text_58]
	end

	return math.deg(Sheath[text_58])
end

local text_59 = "DrawSpeedSlow"
local flag_33 = nil
local state_table_17 = {
	["Z"] = "Draw_SpeedSlow",
	["Vector3"] = "Draw speed",
	["new"] = "Cut\'s top speed, slow swipe (times the normal top speed)",
	["Roll"] = 0.5,
	["Sheath"] = 4,
	["Highest"] = 0.05,
	["list"] = nil,
	["get"] = nil,
	["Get"] = v_36,
	["Set"] = function(param_29: number) --[[ Line: 58 ]]
		--[[
		Upvalues:
			[1] = Sheath
			[2] = text_59
			[3] = flag_33
		--]]
		local Sheath_4 = Sheath
		local text_60 = text_59

		if flag_33 then
			param_29 = math.rad(param_29)
		end

		Sheath_4[text_60] = param_29
	end
}
table.insert(collection, state_table_17)
entry.Draw_SpeedSlow = state_table_17
local flag_34 = nil
local text_61 = "DrawSpeedFast"

local function v_37() --[[ Line: 56 ]]
	--[[
	Upvalues:
		[1] = flag_34
		[2] = Sheath
		[3] = text_61
	--]]
	if not flag_34 then
		return Sheath[text_61]
	end

	return math.deg(Sheath[text_61])
end

local text_62 = "DrawSpeedFast"
local flag_35 = nil
local state_table_18 = {
	["Z"] = "Draw_SpeedFast",
	["Vector3"] = "Draw speed",
	["new"] = "Cut\'s top speed, fast swipe (the server allows up to this)",
	["Roll"] = 0.5,
	["Sheath"] = 4,
	["Highest"] = 0.05,
	["list"] = nil,
	["get"] = nil,
	["Get"] = v_37,
	["Set"] = function(param_30: number) --[[ Line: 58 ]]
		--[[
		Upvalues:
			[1] = Sheath
			[2] = text_62
			[3] = flag_35
		--]]
		local Sheath_5 = Sheath
		local text_63 = text_62

		if flag_35 then
			param_30 = math.rad(param_30)
		end

		Sheath_5[text_63] = param_30
	end
}
table.insert(collection, state_table_18)
entry.Draw_SpeedFast = state_table_18
local flag_36 = nil
local text_64 = "HoldTime"

local function v_38() --[[ Line: 56 ]]
	--[[
	Upvalues:
		[1] = flag_36
		[2] = Sheath
		[3] = text_64
	--]]
	if not flag_36 then
		return Sheath[text_64]
	end

	return math.deg(Sheath[text_64])
end

local text_65 = "HoldTime"
local flag_37 = nil
local state_table_19 = {
	["Z"] = "Draw_HoldTime",
	["Vector3"] = "Draw speed",
	["new"] = "The blade stays still at the end of the cut (seconds)",
	["Roll"] = 0,
	["Sheath"] = 1,
	["Highest"] = 0.02,
	["list"] = nil,
	["get"] = nil,
	["Get"] = v_38,
	["Set"] = function(param_31: number) --[[ Line: 58 ]]
		--[[
		Upvalues:
			[1] = Sheath
			[2] = text_65
			[3] = flag_37
		--]]
		local Sheath_6 = Sheath
		local text_66 = text_65

		if flag_37 then
			param_31 = math.rad(param_31)
		end

		Sheath_6[text_66] = param_31
	end
}
table.insert(collection, state_table_19)
entry.Draw_HoldTime = state_table_19
local DRAW_SHOULDERS = Body.DRAW_SHOULDERS
local text_67 = "RightArm"
local text_68 = "X"

local function v_39() --[[ Line: 65 ]]
	--[[
	Upvalues:
		[1] = DRAW_SHOULDERS
		[2] = text_67
		[3] = text_68
	--]]
	return DRAW_SHOULDERS[text_67][text_68]
end

local text_69 = "RightArm"
local text_70 = "X"
local state_table_20 = {
	["Z"] = "Shoulder_X",
	["Vector3"] = "Right shoulder (drawing)",
	["new"] = "Out to the side",
	["Roll"] = 1,
	["Sheath"] = 2,
	["Highest"] = 0.02,
	["list"] = nil,
	["get"] = nil,
	["Get"] = v_39,
	["Set"] = function(Z_5: number) --[[ Line: 67 ]]
		--[[
		Upvalues:
			[1] = DRAW_SHOULDERS
			[2] = text_69
			[3] = text_70
		--]]
		local X_9 = DRAW_SHOULDERS[text_69]
		local DRAW_SHOULDERS_2 = DRAW_SHOULDERS
		local text_71 = text_69
		local X_10

		if text_70 == "X" then
			X_10 = Z_5
		else
			X_10 = X_9.X
		end

		local Y_5

		if text_70 == "Y" then
			Y_5 = Z_5
		else
			Y_5 = X_9.Y
		end

		if text_70 ~= "Z" then
			Z_5 = X_9.Z
		end

		DRAW_SHOULDERS_2[text_71] = Vector3.new(X_10, Y_5, Z_5)
	end
}
table.insert(collection, state_table_20)
entry.Shoulder_X = state_table_20
local DRAWSHOULDERSTable = Body.DRAW_SHOULDERS
local text_72 = "RightArm"
local text_73 = "Y"

local function v_40() --[[ Line: 65 ]]
	--[[
	Upvalues:
		[1] = DRAWSHOULDERSTable
		[2] = text_72
		[3] = text_73
	--]]
	return DRAWSHOULDERSTable[text_72][text_73]
end

local text_74 = "RightArm"
local text_75 = "Y"
local state_table_21 = {
	["Z"] = "Shoulder_Y",
	["Vector3"] = "Right shoulder (drawing)",
	["new"] = "Height",
	["Roll"] = 0.2,
	["Sheath"] = 1.1,
	["Highest"] = 0.02,
	["list"] = nil,
	["get"] = nil,
	["Get"] = v_40,
	["Set"] = function(Z_6: number) --[[ Line: 67 ]]
		--[[
		Upvalues:
			[1] = DRAWSHOULDERSTable
			[2] = text_74
			[3] = text_75
		--]]
		local X_11 = DRAWSHOULDERSTable[text_74]
		local DRAW_SHOULDERS_3 = DRAWSHOULDERSTable
		local text_76 = text_74
		local X_12

		if text_75 == "X" then
			X_12 = Z_6
		else
			X_12 = X_11.X
		end

		local Y_6

		if text_75 == "Y" then
			Y_6 = Z_6
		else
			Y_6 = X_11.Y
		end

		if text_75 ~= "Z" then
			Z_6 = X_11.Z
		end

		DRAW_SHOULDERS_3[text_76] = Vector3.new(X_12, Y_6, Z_6)
	end
}
table.insert(collection, state_table_21)
entry.Shoulder_Y = state_table_21
local DRAWSHOULDERSState = Body.DRAW_SHOULDERS
local text_77 = "RightArm"
local text_78 = "Z"

local function v_41() --[[ Line: 65 ]]
	--[[
	Upvalues:
		[1] = DRAWSHOULDERSState
		[2] = text_77
		[3] = text_78
	--]]
	return DRAWSHOULDERSState[text_77][text_78]
end

local text_79 = "RightArm"
local text_80 = "Z"
local state_table_22 = {
	["Z"] = "Shoulder_Z",
	["Vector3"] = "Right shoulder (drawing)",
	["new"] = "Back / forward (minus is forward)",
	["Roll"] = -0.7,
	["Sheath"] = 0.4,
	["Highest"] = 0.02,
	["list"] = nil,
	["get"] = nil,
	["Get"] = v_41,
	["Set"] = function(Z_7: number) --[[ Line: 67 ]]
		--[[
		Upvalues:
			[1] = DRAWSHOULDERSState
			[2] = text_79
			[3] = text_80
		--]]
		local X_13 = DRAWSHOULDERSState[text_79]
		local DRAW_SHOULDERS_4 = DRAWSHOULDERSState
		local text_81 = text_79
		local X_14

		if text_80 == "X" then
			X_14 = Z_7
		else
			X_14 = X_13.X
		end

		local Y_7

		if text_80 == "Y" then
			Y_7 = Z_7
		else
			Y_7 = X_13.Y
		end

		if text_80 ~= "Z" then
			Z_7 = X_13.Z
		end

		DRAW_SHOULDERS_4[text_81] = Vector3.new(X_14, Y_7, Z_7)
	end
}
table.insert(collection, state_table_22)
entry.Shoulder_Z = state_table_22
local DRAW_ARM = Body.DRAW_ARM
local flag_38 = nil
local text_82 = "Slide"

local function v_42() --[[ Line: 56 ]]
	--[[
	Upvalues:
		[1] = flag_38
		[2] = DRAW_ARM
		[3] = text_82
	--]]
	if not flag_38 then
		return DRAW_ARM[text_82]
	end

	return math.deg(DRAW_ARM[text_82])
end

local text_83 = "Slide"
local flag_39 = nil
local state_table_23 = {
	["Z"] = "Shoulder_Slide",
	["Vector3"] = "Right shoulder (drawing)",
	["new"] = "How far the arm may slide out to the handle (studs)",
	["Roll"] = 0,
	["Sheath"] = 1,
	["Highest"] = 0.02,
	["list"] = nil,
	["get"] = nil,
	["Get"] = v_42,
	["Set"] = function(param_32: number) --[[ Line: 58 ]]
		--[[
		Upvalues:
			[1] = DRAW_ARM
			[2] = text_83
			[3] = flag_39
		--]]
		local DRAW_ARM_2 = DRAW_ARM
		local text_84 = text_83

		if flag_39 then
			param_32 = math.rad(param_32)
		end

		DRAW_ARM_2[text_84] = param_32
	end
}
table.insert(collection, state_table_23)
entry.Shoulder_Slide = state_table_23
local DRAWARMTable = Body.DRAW_ARM
local flag_40 = nil
local text_85 = "Stretch"

local function v_43() --[[ Line: 56 ]]
	--[[
	Upvalues:
		[1] = flag_40
		[2] = DRAWARMTable
		[3] = text_85
	--]]
	if not flag_40 then
		return DRAWARMTable[text_85]
	end

	return math.deg(DRAWARMTable[text_85])
end

local text_86 = "Stretch"
local flag_41 = nil
local state_table_24 = {
	["Z"] = "Shoulder_Stretch",
	["Vector3"] = "Right shoulder (drawing)",
	["new"] = "How far the shoulder may stretch to the handle (studs)",
	["Roll"] = 0,
	["Sheath"] = 0.8,
	["Highest"] = 0.02,
	["list"] = nil,
	["get"] = nil,
	["Get"] = v_43,
	["Set"] = function(param_33: number) --[[ Line: 58 ]]
		--[[
		Upvalues:
			[1] = DRAWARMTable
			[2] = text_86
			[3] = flag_41
		--]]
		local DRAW_ARM_3 = DRAWARMTable
		local text_87 = text_86

		if flag_41 then
			param_33 = math.rad(param_33)
		end

		DRAW_ARM_3[text_87] = param_33
	end
}
table.insert(collection, state_table_24)
entry.Shoulder_Stretch = state_table_24
local TwoStep = Weapons.Tachi.TwoStep

if TwoStep then
	local flag_42 = nil
	local text_88 = "Cut"

	local function v_44() --[[ Line: 56 ]]
		--[[
		Upvalues:
			[1] = flag_42
			[2] = TwoStep
			[3] = text_88
		--]]
		if not flag_42 then
			return TwoStep[text_88]
		end

		return math.deg(TwoStep[text_88])
	end

	local text_89 = "Cut"
	local flag_43 = nil
	local state_table_25 = {
		["Z"] = "Tachi_Cut",
		["Vector3"] = "Tachi draw",
		["new"] = "A swipe\'s draw ends in a cut (1) or only draws the blade (0)",
		["Roll"] = 0,
		["Sheath"] = 1,
		["Highest"] = 1,
		["list"] = nil,
		["get"] = nil,
		["Get"] = v_44,
		["Set"] = function(param_34: number) --[[ Line: 58 ]]
			--[[
			Upvalues:
				[1] = TwoStep
				[2] = text_89
				[3] = flag_43
			--]]
			local TwoStep_2 = TwoStep
			local text_90 = text_89

			if flag_43 then
				param_34 = math.rad(param_34)
			end

			TwoStep_2[text_90] = param_34
		end
	}
	table.insert(collection, state_table_25)
	entry.Tachi_Cut = state_table_25
	local flag_44 = nil
	local text_91 = "SlideSlow"

	local function v_45() --[[ Line: 56 ]]
		--[[
		Upvalues:
			[1] = flag_44
			[2] = TwoStep
			[3] = text_91
		--]]
		if not flag_44 then
			return TwoStep[text_91]
		end

		return math.deg(TwoStep[text_91])
	end

	local text_92 = "SlideSlow"
	local flag_45 = nil
	local state_table_26 = {
		["Z"] = "Tachi_SlideSlow",
		["Vector3"] = "Tachi draw",
		["new"] = "Blade sliding out, slow swipe (seconds)",
		["Roll"] = 0.03,
		["Sheath"] = 1,
		["Highest"] = 0.01,
		["list"] = nil,
		["get"] = nil,
		["Get"] = v_45,
		["Set"] = function(param_35: number) --[[ Line: 58 ]]
			--[[
			Upvalues:
				[1] = TwoStep
				[2] = text_92
				[3] = flag_45
			--]]
			local TwoStep_3 = TwoStep
			local text_93 = text_92

			if flag_45 then
				param_35 = math.rad(param_35)
			end

			TwoStep_3[text_93] = param_35
		end
	}
	table.insert(collection, state_table_26)
	entry.Tachi_SlideSlow = state_table_26
	local flag_46 = nil
	local text_94 = "SlideFast"

	local function v_46() --[[ Line: 56 ]]
		--[[
		Upvalues:
			[1] = flag_46
			[2] = TwoStep
			[3] = text_94
		--]]
		if not flag_46 then
			return TwoStep[text_94]
		end

		return math.deg(TwoStep[text_94])
	end

	local text_95 = "SlideFast"
	local flag_47 = nil
	local state_table_27 = {
		["Z"] = "Tachi_SlideFast",
		["Vector3"] = "Tachi draw",
		["new"] = "Blade sliding out, fast swipe (seconds)",
		["Roll"] = 0.03,
		["Sheath"] = 1,
		["Highest"] = 0.01,
		["list"] = nil,
		["get"] = nil,
		["Get"] = v_46,
		["Set"] = function(param_36: number) --[[ Line: 58 ]]
			--[[
			Upvalues:
				[1] = TwoStep
				[2] = text_95
				[3] = flag_47
			--]]
			local TwoStep_4 = TwoStep
			local text_96 = text_95

			if flag_47 then
				param_36 = math.rad(param_36)
			end

			TwoStep_4[text_96] = param_36
		end
	}
	table.insert(collection, state_table_27)
	entry.Tachi_SlideFast = state_table_27
	local flag_48 = nil
	local text_97 = "Turn"

	local function v_47() --[[ Line: 56 ]]
		--[[
		Upvalues:
			[1] = flag_48
			[2] = TwoStep
			[3] = text_97
		--]]
		if not flag_48 then
			return TwoStep[text_97]
		end

		return math.deg(TwoStep[text_97])
	end

	local text_98 = "Turn"
	local flag_49 = nil
	local state_table_28 = {
		["Z"] = "Tachi_Turn",
		["Vector3"] = "Tachi draw",
		["new"] = "Carried on round, winding up for the cut (seconds)",
		["Roll"] = 0,
		["Sheath"] = 1,
		["Highest"] = 0.01,
		["list"] = nil,
		["get"] = nil,
		["Get"] = v_47,
		["Set"] = function(param_37: number) --[[ Line: 58 ]]
			--[[
			Upvalues:
				[1] = TwoStep
				[2] = text_98
				[3] = flag_49
			--]]
			local TwoStep_5 = TwoStep
			local text_99 = text_98

			if flag_49 then
				param_37 = math.rad(param_37)
			end

			TwoStep_5[text_99] = param_37
		end
	}
	table.insert(collection, state_table_28)
	entry.Tachi_Turn = state_table_28
	local flag_50 = nil
	local text_100 = "Ready"

	local function v_48() --[[ Line: 56 ]]
		--[[
		Upvalues:
			[1] = flag_50
			[2] = TwoStep
			[3] = text_100
		--]]
		if not flag_50 then
			return TwoStep[text_100]
		end

		return math.deg(TwoStep[text_100])
	end

	local text_101 = "Ready"
	local flag_51 = nil
	local state_table_29 = {
		["Z"] = "Tachi_Ready",
		["Vector3"] = "Tachi draw",
		["new"] = "Wound up: share of the cut\'s wrist turn (0 = in line with the saya)",
		["Roll"] = 0,
		["Sheath"] = 1.2,
		["Highest"] = 0.05,
		["list"] = nil,
		["get"] = nil,
		["Get"] = v_48,
		["Set"] = function(param_38: number) --[[ Line: 58 ]]
			--[[
			Upvalues:
				[1] = TwoStep
				[2] = text_101
				[3] = flag_51
			--]]
			local TwoStep_6 = TwoStep
			local text_102 = text_101

			if flag_51 then
				param_38 = math.rad(param_38)
			end

			TwoStep_6[text_102] = param_38
		end
	}
	table.insert(collection, state_table_29)
	entry.Tachi_Ready = state_table_29
	local flag_52 = nil
	local text_103 = "Back"

	local function v_49() --[[ Line: 56 ]]
		--[[
		Upvalues:
			[1] = flag_52
			[2] = TwoStep
			[3] = text_103
		--]]
		if not flag_52 then
			return TwoStep[text_103]
		end

		return math.deg(TwoStep[text_103])
	end

	local text_104 = "Back"
	local flag_53 = nil
	local state_table_30 = {
		["Z"] = "Tachi_Back",
		["Vector3"] = "Tachi draw",
		["new"] = "Wound up: the arm swung back, against the cut (degrees)",
		["Roll"] = 0,
		["Sheath"] = 90,
		["Highest"] = 5,
		["list"] = nil,
		["get"] = nil,
		["Get"] = v_49,
		["Set"] = function(param_39: number) --[[ Line: 58 ]]
			--[[
			Upvalues:
				[1] = TwoStep
				[2] = text_104
				[3] = flag_53
			--]]
			local TwoStep_7 = TwoStep
			local text_105 = text_104

			if flag_53 then
				param_39 = math.rad(param_39)
			end

			TwoStep_7[text_105] = param_39
		end
	}
	table.insert(collection, state_table_30)
	entry.Tachi_Back = state_table_30
	local flag_54 = nil
	local text_106 = "Clear"

	local function v_50() --[[ Line: 56 ]]
		--[[
		Upvalues:
			[1] = flag_54
			[2] = TwoStep
			[3] = text_106
		--]]
		if not flag_54 then
			return TwoStep[text_106]
		end

		return math.deg(TwoStep[text_106])
	end

	local text_107 = "Clear"
	local flag_55 = nil
	local state_table_31 = {
		["Z"] = "Tachi_Clear",
		["Vector3"] = "Tachi draw",
		["new"] = "Tip clear of the sheath\'s mouth before the blade turns (studs)",
		["Roll"] = 0,
		["Sheath"] = 0.8,
		["Highest"] = 0.05,
		["list"] = nil,
		["get"] = nil,
		["Get"] = v_50,
		["Set"] = function(param_40: number) --[[ Line: 58 ]]
			--[[
			Upvalues:
				[1] = TwoStep
				[2] = text_107
				[3] = flag_55
			--]]
			local TwoStep_8 = TwoStep
			local text_108 = text_107

			if flag_55 then
				param_40 = math.rad(param_40)
			end

			TwoStep_8[text_108] = param_40
		end
	}
	table.insert(collection, state_table_31)
	entry.Tachi_Clear = state_table_31
	local flag_56 = nil
	local text_109 = "CutSpeed"

	local function v_51() --[[ Line: 56 ]]
		--[[
		Upvalues:
			[1] = flag_56
			[2] = TwoStep
			[3] = text_109
		--]]
		if not flag_56 then
			return TwoStep[text_109]
		end

		return math.deg(TwoStep[text_109])
	end

	local text_110 = "CutSpeed"
	local flag_57 = nil
	local state_table_32 = {
		["Z"] = "Tachi_CutSpeed",
		["Vector3"] = "Tachi draw",
		["new"] = "The cut\'s top speed (times the tachi\'s own swing)",
		["Roll"] = 0.5,
		["Sheath"] = 2,
		["Highest"] = 0.05,
		["list"] = nil,
		["get"] = nil,
		["Get"] = v_51,
		["Set"] = function(param_41: number) --[[ Line: 58 ]]
			--[[
			Upvalues:
				[1] = TwoStep
				[2] = text_110
				[3] = flag_57
			--]]
			local TwoStep_9 = TwoStep
			local text_111 = text_110

			if flag_57 then
				param_41 = math.rad(param_41)
			end

			TwoStep_9[text_111] = param_41
		end
	}
	table.insert(collection, state_table_32)
	entry.Tachi_CutSpeed = state_table_32
end

local function list() --[[ Line: 148 ]]
	--[[
	Upvalues:
		[1] = collection
	--]]
	return collection
end
v_1.list = list

local function get(self: string) --[[ Line: 152 ]]
	--[[
	Upvalues:
		[1] = entry
	--]]
	return entry[self]
end
v_1.get = get

local function apply(self_2: string, flag_58: number) --[[ Line: 158 ]]
	--[[
	Upvalues:
		[1] = entry
	--]]
	local Max = entry[self_2]

	if Max == nil or (type(flag_58) ~= "number" or (flag_58 ~= flag_58 or (flag_58 == (1 / 0) or flag_58 == (-1 / 0)))) then
		return false
	end

	Max.Set((math.clamp(flag_58, Max.Min, Max.Max)))
	return true
end
v_1.apply = apply

local function groups() --[[ Line: 168 ]]
	--[[
	Upvalues:
		[1] = collection
	--]]
	local entryTable = {}
	local v_52 = {}

	for index_3, collection_2 in collection do
		if entryTable[collection_2.Group] then
			continue
		end

		entryTable[collection_2.Group] = true
		table.insert(v_52, collection_2.Group)
	end

	return v_52
end
v_1.groups = groups

return v_1
