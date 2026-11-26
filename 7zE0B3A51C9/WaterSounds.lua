-- [[ game.StarterPlayer.StarterPlayerScripts.Client.WaterSounds ]]
-- Decompiled with x2125.xyz
local Players = game:GetService("Players")
local ReplicatedStorage = game:GetService("ReplicatedStorage")
local RunService = game:GetService("RunService")
local Shared = ReplicatedStorage:WaitForChild("Shared")
local ArenaLayout = require(Shared.ArenaLayout)
local SwordConfig = require(Shared.SwordConfig)
local Falls = require(script.Parent.Falls)
local Indoors = require(script.Parent.Indoors)
local Sounds = require(script.Parent.Sounds)
local Weather = require(script.Parent.Weather)
local Water = SwordConfig.Sounds.Nature.Water
local localPlayer = Players.LocalPlayer
local v_1 = {}

local function newSource(param: number) --[[ Line: 123 ]]
	local v_2 = {}

	for index = 1, param do
		v_2[index] = {
			{},
			{}
		}
	end

	return {
		(1 / 0),
		["Way"] = Vector3.new(0, 0, 0),
		["Gain"] = 0,
		["Mid"] = 1,
		["WantHigh"] = 0,
		["WantMid"] = 0,
		["Layers"] = 1,
		["newSource"] = 0,
		["math"] = 0,
		["clamp"] = nil,
		["Layers"] = v_2
	}
end

local From = newSource(2)
local From_2 = newSource(2)
local From_3 = newSource(1)
local state_table = {
	["X"] = nil,
	["heard"] = nil,
	["Y"] = nil,
	["River"] = From,
	["Falls"] = From_2,
	["Stream"] = From_3
}
local entry = {}

local function capturedVar_u_3() --[[ Line: 137 ]] end

local function capturedVar_u_4() --[[ Line: 138 ]] end

local raycastParams = RaycastParams.new()
raycastParams.FilterType = Enum.RaycastFilterType.Include
raycastParams.IgnoreWater = true
local camera = (-1 / 0)
local flag = false
local flag_2 = false

local function smooth(param_2: number) --[[ Line: 145 ]]
	local value = math.clamp(param_2, 0, 1)
	return value * value * (3 - value * 2)
end

local function heard(value_2: number, value_3: number, value_4: number) --[[ Line: 152 ]]
	local v_5 = (value_4 - value_2) / (value_4 - value_3)
	local value_5 = math.clamp(v_5, 0, 1)
	return value_5 * value_5 * (3 - value_5 * 2)
end

local function carried(value_6: number, value_7: number, value_8: number, value_9: number) --[[ Line: 160 ]]
	local value_10 = value_7 / math.max(value_6, value_7)
	local v_6 = (value_9 - value_6) / (value_9 - value_8)
	local value_11 = math.clamp(v_6, 0, 1)
	return value_10 * (value_11 * value_11 * (3 - value_11 * 2))
end

local function forest() --[[ Line: 164 ]]
	--[[
	Upvalues:
		[1] = ArenaLayout
	--]]
	return ArenaLayout.Look == "Forest"
end

local function fromRiver(X: vector) --[[ Line: 170 ]]
	--[[
	Upvalues:
		[1] = ArenaLayout
	--]]
	if ArenaLayout.Look ~= "Forest" then
		return (1 / 0)
	end

	local River = ArenaLayout.Forest.River
	local Line = River.Line

	for index_2 = 1, #Line - 1 do
		local X_2 = Line[index_2]
		local X_3 = Line[index_2 + 1]
		local value_12 = X_3.X - X_2.X
		local value_13 = X_3.Y - X_2.Y
		local value_14 = (X.X - X_2.X) * value_12 + (X.Z - X_2.Y) * value_13
		local value_15 = value_12 * value_12 + value_13 * value_13
		local value_16 = value_14 / math.max(value_15, 0.001)
		value_15 = math.clamp(value_16, 0, 1)
		value_16 = X_2.X + value_12 * value_15 - X.X
		value_12 = X_2.Y + value_13 * value_15 - X.Z
		value_15 = value_16 * value_16 + value_12 * value_12
		local v_7 = math.min(v_7, value_15)
	end

	local value_15 = math.sqrt((1 / 0)) - River.Half
	return math.max(0, value_15)
end

local function fromStream(X_4: vector) --[[ Line: 189 ]]
	--[[
	Upvalues:
		[1] = ArenaLayout
	--]]
	local value_17, value_69 = ArenaLayout.streamAt(X_4.X, X_4.Z)
	local v_9 = value_17 - value_69
	return math.max(0, v_9)
end

local flagTable = nil
local flagState = nil

local function lines() --[[ Line: 198 ]]
	--[[
	Upvalues:
		[1] = flagTable
		[2] = flagState
		[3] = ArenaLayout
	--]]
	if flagTable == nil or flagState == nil then
		local v_10 = {}
		local v_11 = {}

		if ArenaLayout.Look == "Forest" then
			local Forest = ArenaLayout.Forest
			local v_12

			for index_3, X_5 in Forest.River.Line do
				v_12 = {
					X_5.X,
					X_5.Y,
					Forest.River.Half,
					ArenaLayout.riverWater()
				}
				table.insert(v_10, v_12)
			end

			if Forest.Stream then
				for index_4, Level in { Forest.Stream.Upper, Forest.Stream.Lower } do
					v_12 = {}

					for index_5, entryTable in Level.Line do
						local v_13 = {
							entryTable[1],
							entryTable[2],
							entryTable[3],
							(entryTable[4] or Level.Level) - Forest.Raised
						}
						table.insert(v_12, v_13)
					end

					table.insert(v_11, v_12)
				end
			end
		end

		flagTable = v_10
		flagState = v_11
	end

	return flagTable, flagState
end

local function alongLine(param_3, entityState, X_6: vector) --[[ Line: 225 ]]
	--[[
	Upvalues:
		[1] = Water
		[2] = ArenaLayout
	--]]
	local Reach = Water.Reach
	local Nearest = Water.Nearest

	for index_6 = 1, #entityState - 1 do
		local entryState = entityState[index_6]
		local entryData = entityState[index_6 + 1]
		local value_18 = entryData[1] - entryState[1]
		local value_19 = entryData[2] - entryState[2]
		local v_14 = value_18 * value_18 + value_19 * value_19
		local value_20 = math.sqrt(v_14)

		if value_20 < 0.001 then
			continue
		end

		local vector3 = Vector3.new(entryState[1], 0, entryState[2])
		local value_21 = ArenaLayout.segmentDistance(X_6.X, X_6.Z, vector3, (Vector3.new(entryData[1], 0, entryData[2])))
		local value_22 = entryState[3]
		local value_23 = entryData[3]

		if Reach + math.max(value_22, value_23) >= value_21 then
			value_21 = -value_19 / value_20
			local value_24 = value_18 / value_20
			local value_25 = value_20 / Water.Step
			local value_26 = math.ceil(value_25)

			for index_7 = 0, value_26 - 1 do
				value_25 = (index_7 + 0.5) / value_26
				local value_27 = entryState[1] + value_18 * value_25
				local value_28 = entryState[2] + value_19 * value_25
				local v_15 = entryState[3] + (entryData[3] - entryState[3]) * value_25
				local v_16 = (X_6.X - value_27) * value_21 + (X_6.Z - value_28) * value_24
				local v_17 = -v_15
				local value_29 = math.clamp(v_16, v_17, v_15)
				v_17 = value_27 + value_21 * value_29
				value_27 = entryState[4] + (entryData[4] - entryState[4]) * value_25
				value_25 = value_28 + value_24 * value_29
				local vector3_2 = Vector3.new(v_17, value_27, value_25)
				v_17 = vector3_2 - X_6
				value_25 = v_17:Dot(v_17)

				if value_25 > Reach * Reach then
					continue
				end

				local stateTableState = {
					["Line"] = nil,
					["X"] = nil,
					["At"] = vector3_2
				}
				local value_30 = value_20 / value_26
				value_27 = Nearest * Nearest
				stateTableState.Weight = value_30 / math.max(value_25, value_27)
				table.insert(param_3, stateTableState)
			end
		end
	end
end

local function alongRiver(param_4, param_5: vector) --[[ Line: 251 ]]
	--[[
	Upvalues:
		[1] = lines
		[2] = alongLine
	--]]
	alongLine(param_4, lines(), param_5)
end

local function alongStream(param_6, param_7: vector) --[[ Line: 256 ]]
	--[[
	Upvalues:
		[1] = lines
		[2] = alongLine
	--]]
	local v_18, collection_8 = lines()

	for index_8, collection in collection_8 do
		alongLine(param_6, collection, param_7)
	end
end

local function overFalls(param_8, value_31: vector) --[[ Line: 266 ]]
	--[[
	Upvalues:
		[1] = Water
		[2] = Falls
	--]]
	local Reach_2 = Water.Reach
	local Nearest_2 = Water.Nearest

	for index_9, gui in Falls.sheets() do
		local PoolTop = gui:GetAttribute("PoolTop")
		local WaterTop = gui:GetAttribute("WaterTop")

		if type(PoolTop) ~= "number" or type(WaterTop) ~= "number" then
			continue
		end

		local X_7 = gui.Position + gui.CFrame.XVector * 2
		local value_32 = gui.Size.Z * (WaterTop - PoolTop) / 3

		for index_10, entry_2 in { WaterTop - 3, (WaterTop + PoolTop) / 2, PoolTop + 3 } do
			local vector3_3 = Vector3.new(X_7.X, entry_2, X_7.Z)
			local v_20 = vector3_3 - value_31
			local value_33 = v_20:Dot(v_20)

			if value_33 > Reach_2 * Reach_2 then
				continue
			end

			local stateTableData = {
				["River"] = nil,
				["Line"] = nil,
				["At"] = vector3_3
			}
			local value_34 = Nearest_2 * Nearest_2
			stateTableData.Weight = value_32 / math.max(value_33, value_34)
			table.insert(param_8, stateTableData)
		end
	end
end

local function wayOf(collection_2, value_35: vector) --[[ Line: 288 ]]
	local amount = 0

	for index_11, collection_3 in collection_2 do
		local position = collection_3.At - value_35
		local Magnitude = position.Magnitude

		if Magnitude > 0.01 then
			local value_36 = value_36 + position * (collection_3.Weight / Magnitude)
		end

		amount = amount + collection_3.Weight
	end

	return amount <= 0 and Vector3.new(0, 0, 0) or Vector3.new(0, 0, 0) / amount
end

local function blockedShare(collectionTable, value_37: vector) --[[ Line: 307 ]]
	--[[
	Upvalues:
		[1] = Water
		[2] = raycastParams
	--]]
	for index_12, collection_4 in collectionTable do
		local value_38 = value_38 + collection_4.Weight
	end

	if 0 <= 0 then
		return 0
	end

	local Weight = #collectionTable
	local value_39 = math.min(Water.Rays, Weight)
	Weight = collectionTable[1].Weight
	local amount_2 = 1

	for index_13 = 1, value_39 do
		local value_40 = (index_13 - 0.5) / value_39 * value_38

		while Weight < value_40 and amount_2 < #collectionTable do
			amount_2 = amount_2 + 1
			local v_21 = Weight + collectionTable[amount_2].Weight
		end

		value_40 = collectionTable[amount_2].At + Vector3.new(0, 1.5, 0)
		local Instance = workspace:Raycast(value_37, value_40 - value_37, raycastParams)

		if Instance and Instance.Instance ~= workspace.Terrain then
			local value_41 = value_41 + Water.PartBlock
		elseif Instance and (Instance.Position - value_40).Magnitude > Water.BankIgnore then
			local value_41 = value_41 + 1
		end
	end

	return 0 / value_39
end

local function aimFilters() --[[ Line: 335 ]]
	--[[
	Upvalues:
		[1] = raycastParams
	--]]
	local v_22 = workspace:FindFirstChild("Arena")
	local v_23

	if v_22 then
		v_23 = v_22:FindFirstChild("Temple")
	else
		v_23 = v_22
	end

	local v_24

	if v_22 then
		v_24 = v_22:FindFirstChild("Stream")
	else
		v_24 = v_22
	end

	local v_25 = { workspace.Terrain }
	local collectionState = {}

	if v_22 then
		v_22 = v_22:FindFirstChild("Bridge")
	end

	if v_24 then
		v_24 = v_24:FindFirstChild("Bridge")
	end

	__set_list(collectionState, 1, {v_23, v_22, v_24})

	for index_14, collection_5 in collectionState do
		if not collection_5 then
			continue
		end

		table.insert(v_25, collection_5)
	end

	raycastParams.FilterDescendantsInstances = v_25
end

local function lookAt(Blocked, param_9: vector, flag_3: number, callback: (...any) -> ...any, param_10: boolean, value_42: number?) --[[ Line: 352 ]]
	--[[
	Upvalues:
		[1] = wayOf
		[2] = blockedShare
		[3] = Water
		[4] = flag_2
		[5] = flag
	--]]
	local v_26 = {}

	if Blocked.From < flag_3 then
		callback(v_26, param_9)
	end

	Blocked.Way = wayOf(v_26, param_9)
	Blocked.Blocked = (not param_10 or #v_26 <= 0) and 0 or blockedShare(v_26, param_9)
	local value_43 = 1 + (Water.Blocked - 1) * Blocked.Blocked
	local value_44 = Water.BlockedHigh * Blocked.Blocked
	local value_45 = Water.BlockedMid * Blocked.Blocked

	if value_42 and flag_2 then
		local value_46 = 1 - Water.Temple
		local v_27 = (Water.TempleFar - value_42) / (Water.TempleFar - Water.TempleNear)
		local value_47 = math.clamp(v_27, 0, 1)
		value_43 = value_43 * (Water.Temple + value_46 * (value_47 * value_47 * (3 - value_47 * 2)))
	end

	if flag then
		value_43 = value_43 * Water.Indoors
		value_44 = value_44 + Water.IndoorsHigh
		value_45 = value_45 + Water.IndoorsMid
	end

	Blocked.WantGain = value_43
	Blocked.WantHigh = value_44
	Blocked.WantMid = value_45
end

local function look(X_8: vector) --[[ Line: 372 ]]
	--[[
	Upvalues:
		[1] = aimFilters
		[2] = localPlayer
		[3] = flag
		[4] = Indoors
		[5] = flag_2
		[6] = ArenaLayout
		[7] = From
		[8] = fromRiver
		[9] = From_2
		[10] = Falls
		[11] = From_3
		[12] = lookAt
		[13] = FallsCloseVolume
		[14] = alongRiver
		[15] = overFalls
		[16] = alongStream
	--]]
	aimFilters()
	local v_28 = localPlayer.Character

	if v_28 then
		v_28 = v_28:FindFirstChild("HumanoidRootPart")
	end

	if v_28 then
		local position_2 = v_28.Position
	else
		local position_2 = X_8
	end

	flag = Indoors.inside(position_2 + Vector3.new(0, 1.5, 0))
	flag_2 = ArenaLayout.inTemple(position_2.X, position_2.Z, 0)
	From.From = fromRiver(X_8)
	From_2.From = Falls.distance(X_8)
	v_28 = From_3
	local value_48, value_70 = ArenaLayout.streamAt(X_8.X, X_8.Z)
	local v_30 = value_48 - value_70
	v_28.From = math.max(0, v_30)
	lookAt(From, X_8, math.max(FallsCloseVolume.RiverHear, FallsCloseVolume.RiverCloseHear), alongRiver, false, nil)
	lookAt(From_2, X_8, FallsCloseVolume.FallsHear, overFalls, true, Falls.distance(position_2))
	local value_49, value_71 = ArenaLayout.streamAt(position_2.X, position_2.Z)
	local position_2 = value_49 - value_71
	lookAt(From_3, X_8, FallsCloseVolume.StreamHear, alongStream, true, (math.max(0, position_2)))
end

local function split(value_50: vector, value_51: vector) --[[ Line: 390 ]]
	local v_32 = (1 + value_50:Dot(value_51)) / 2
	local value_52 = math.clamp(v_32, 0.03, 0.97)
	v_32 = 1 - value_52
	return math.sqrt(v_32), math.sqrt(value_52)
end

local function dressAt(param_11: userdata) --[[ Line: 397 ]]
	return function(param_12: userdata) --[[ Line: 398 ]]
		--[[
		Upvalues:
			[1] = param_11
		--]]
		param_12.RollOffMode = Enum.RollOffMode.Inverse
		param_12.RollOffMinDistance = 1000
		param_12.RollOffMaxDistance = 10000
		local Muffle_3 = Instance.new("EqualizerSoundEffect")
		Muffle_3.Name = "Muffle"
		Muffle_3.LowGain = 0
		Muffle_3.MidGain = 0
		Muffle_3.HighGain = 0
		Muffle_3.Parent = param_12
		param_12.Parent = param_11
	end
end

local function play(Layers, param_13: number, param_14: number, value_53: number, param_15: number, param_16: string, value_54: vector, value_55: number) --[[ Line: 415 ]]
	--[[
	Upvalues:
		[1] = Weather
		[2] = capturedVar_u_3
		[3] = capturedVar_u_4
	--]]
	local value_56 = (1 + Layers.Way:Dot(value_54)) / 2
	local Muffle_4 = math.clamp(value_56, 0.03, 0.97)
	value_56 = 1 - Muffle_4
	local value_57 = math.sqrt(value_56)
	value_56 = math.sqrt(Muffle_4)
	Muffle_4 = value_53 * Layers.Gain * value_55
	local collectionData = Layers.Layers[param_13]
	Weather.keepLooping(collectionData[1], param_14, Muffle_4 * value_57, param_15, param_16, nil, capturedVar_u_3)
	Weather.keepLooping(collectionData[2], param_14, Muffle_4 * value_56, param_15, param_16, nil, capturedVar_u_4)

	for index_15, collection_6 in collectionData do
		for index_16, collection_7 in collection_6 do
			Muffle_4 = collection_7:FindFirstChild("Muffle")

			if not Muffle_4 then
				continue
			end

			Muffle_4.HighGain = Layers.High
			Muffle_4.MidGain = Layers.Mid
		end
	end
end

local function update(value_58: number) --[[ Line: 432 ]]
	--[[
	Upvalues:
		[1] = FallsCloseVolume
		[2] = camera
		[3] = look
		[4] = Water
		[5] = state_table
		[6] = entry
		[7] = Sounds
		[8] = play
		[9] = From
		[10] = From_2
		[11] = From_3
	--]]
	if FallsCloseVolume.River == 0 and (FallsCloseVolume.RiverClose == 0 and (FallsCloseVolume.Falls == 0 and (FallsCloseVolume.FallsClose == 0 and FallsCloseVolume.Stream == 0))) then
		return
	else
		local camera_2 = workspace.CurrentCamera

		if camera_2 ~= nil then
			local v_33 = camera_2.CFrame
			camera_2 = os.clock()

			if camera_2 - camera >= 0.25 then
				camera = camera_2
				look(v_33.Position)
			end

			local value_59 = -value_58 / Water.Ease
			local value_60 = 1 - math.exp(value_59)

			for index_17, state_table_2 in state_table do
				state_table_2.Gain = state_table_2.Gain + (state_table_2.WantGain - state_table_2.Gain) * value_60
				state_table_2.High = state_table_2.High + (state_table_2.WantHigh - state_table_2.High) * value_60
				state_table_2.Mid = state_table_2.Mid + (state_table_2.WantMid - state_table_2.Mid) * value_60
			end

			local Width = Water.Width
			value_59 = 1 - Width * Width
			local v_34 = math.max(value_59, 0)
			value_59 = math.sqrt(v_34)
			entry[1].WorldPosition = v_33.Position + (v_33.LookVector * value_59 - v_33.RightVector * Width) * 10
			entry[2].WorldPosition = v_33.Position + (v_33.LookVector * value_59 + v_33.RightVector * Width) * 10
			Width = Sounds.ambienceScale()
			local RightVector = v_33.RightVector
			v_33 = play
			local RiverHear = FallsCloseVolume.RiverHear
			local v_35 = (RiverHear - From.From) / (RiverHear - FallsCloseVolume.RiverNear)
			local value_61 = math.clamp(v_35, 0, 1)
			v_33(From, 1, FallsCloseVolume.River, FallsCloseVolume.RiverVolume * (value_61 * value_61 * (3 - value_61 * 2)), FallsCloseVolume.RiverFade, "RiverFlow", RightVector, Width)
			local From_4 = From
			local RiverCloseHear = FallsCloseVolume.RiverCloseHear
			local v_36 = (RiverCloseHear - From.From) / (RiverCloseHear - FallsCloseVolume.RiverCloseNear)
			local value_62 = math.clamp(v_36, 0, 1)
			play(From_4, 2, FallsCloseVolume.RiverClose, FallsCloseVolume.RiverCloseVolume * (value_62 * value_62 * (3 - value_62 * 2)), FallsCloseVolume.RiverCloseFade, "RiverClose", RightVector, Width)
			local v_37 = From_2.From
			local FallsNear = FallsCloseVolume.FallsNear
			v_33 = FallsCloseVolume.FallsHear
			local value_63 = FallsNear / math.max(v_37, FallsNear)
			local v_38 = (v_33 - v_37) / (v_33 - FallsCloseVolume.FallsFarFrom)
			local value_64 = math.clamp(v_38, 0, 1)
			play(From_2, 1, FallsCloseVolume.Falls, FallsCloseVolume.FallsVolume * (value_63 * (value_64 * value_64 * (3 - value_64 * 2))), FallsCloseVolume.FallsFade, "FallsFlow", RightVector, Width)
			From_4 = From_2.From
			local FallsCloseNear = FallsCloseVolume.FallsCloseNear
			v_37 = FallsCloseVolume.FallsHear
			local value_65 = FallsCloseNear / math.max(From_4, FallsCloseNear)
			local v_39 = (v_37 - From_4) / (v_37 - FallsCloseVolume.FallsFarFrom)
			local value_66 = math.clamp(v_39, 0, 1)
			play(From_2, 2, FallsCloseVolume.FallsClose, FallsCloseVolume.FallsCloseVolume * (value_65 * (value_66 * value_66 * (3 - value_66 * 2))), FallsCloseVolume.FallsCloseFade, "FallsClose", RightVector, Width)
			local StreamHear = FallsCloseVolume.StreamHear
			local v_40 = (StreamHear - From_3.From) / (StreamHear - FallsCloseVolume.StreamNear)
			local value_67 = math.clamp(v_40, 0, 1)
			play(From_3, 1, FallsCloseVolume.Stream, FallsCloseVolume.StreamVolume * (value_67 * value_67 * (3 - value_67 * 2)), FallsCloseVolume.StreamFade, "StreamFlow", RightVector, Width)
		end
	end
end

local function start() --[[ Line: 466 ]]
	--[[
	Upvalues:
		[1] = entry
		[2] = capturedVar_u_3
		[3] = capturedVar_u_4
		[4] = RunService
		[5] = update
		[6] = flag_2
		[7] = flag
		[8] = state_table
		[9] = ReplicatedStorage
	--]]
	for index_18, entry_3 in { "WaterLeft", "WaterRight" } do
		local attachment = Instance.new("Attachment")
		attachment.Name = entry_3
		attachment.Parent = workspace.Terrain
		entry[index_18] = attachment
	end

	local capturedVar_u_41 = entry[1]
	local capturedVar_u_42 = entry[2]

	capturedVar_u_3 = function(param_17: userdata) --[[ Line: 398 ]]
		--[[
		Upvalues:
			[1] = capturedVar_u_41
		--]]
		param_17.RollOffMode = Enum.RollOffMode.Inverse
		param_17.RollOffMinDistance = 1000
		param_17.RollOffMaxDistance = 10000
		local Muffle = Instance.new("EqualizerSoundEffect")
		Muffle.Name = "Muffle"
		Muffle.LowGain = 0
		Muffle.MidGain = 0
		Muffle.HighGain = 0
		Muffle.Parent = param_17
		param_17.Parent = capturedVar_u_41
	end

	capturedVar_u_4 = function(param_18: userdata) --[[ Line: 398 ]]
		--[[
		Upvalues:
			[1] = capturedVar_u_42
		--]]
		param_18.RollOffMode = Enum.RollOffMode.Inverse
		param_18.RollOffMinDistance = 1000
		param_18.RollOffMaxDistance = 10000
		local Muffle_2 = Instance.new("EqualizerSoundEffect")
		Muffle_2.Name = "Muffle"
		Muffle_2.LowGain = 0
		Muffle_2.MidGain = 0
		Muffle_2.HighGain = 0
		Muffle_2.Parent = param_18
		param_18.Parent = capturedVar_u_42
	end

	RunService.Heartbeat:Connect(update)

	if RunService:IsStudio() then
		local StudioWaterInput = Instance.new("BindableFunction")
		StudioWaterInput.Name = "StudioWaterInput"

		local function getStateTable() --[[ Line: 479 ]]
			--[[
			Upvalues:
				[1] = flag_2
				[2] = flag
				[3] = state_table
			--]]
			local camera_3 = workspace.CurrentCamera
			local RightVector_2 = not camera_3 and Vector3.new(1, 0, 0) or camera_3.CFrame.RightVector
			local stateTableTable = {
				["Mid"] = nil,
				["WantGain"] = nil,
				["Temple"] = flag_2,
				["Indoors"] = flag
			}

			for index_19, state_table_3 in state_table do
				local state_table_4 = {
					["WantMid"] = nil,
					["Layers"] = nil,
					["newSource"] = nil,
					["math"] = nil,
					["clamp"] = nil,
					["smooth"] = nil,
					["heard"] = nil
				}
				local value_68 = state_table_3.From * 10
				state_table_4.From = math.round(value_68) / 10
				value_68 = state_table_3.Way.Magnitude * 100
				state_table_4.Way = math.round(value_68) / 100
				value_68 = state_table_3.Way:Dot(RightVector_2) * 100
				state_table_4.Right = math.round(value_68) / 100
				value_68 = state_table_3.Blocked * 100
				state_table_4.Blocked = math.round(value_68) / 100
				value_68 = state_table_3.Gain * 100
				state_table_4.Gain = math.round(value_68) / 100
				value_68 = state_table_3.High * 10
				state_table_4.High = math.round(value_68) / 10
				value_68 = state_table_3.Mid * 10
				state_table_4.Mid = math.round(value_68) / 10
				stateTableTable[index_19] = state_table_4
			end

			return stateTableTable
		end
		StudioWaterInput.OnInvoke = getStateTable

		StudioWaterInput.Parent = ReplicatedStorage
	end
end
v_1.start = start

return v_1
