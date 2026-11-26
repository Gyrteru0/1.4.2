-- [[ game.ReplicatedStorage.Shared.TempleGate ]]
-- Decompiled with x2125.xyz
local HttpService = game:GetService("HttpService")
local ReplicatedStorage = game:GetService("ReplicatedStorage")
local ArenaLayout = require(script.Parent.ArenaLayout)
local config = {
	["table"] = 18.5,
	["number"] = 6,
	["hourAt"] = 4,
	["OpenAt"] = 0.7,
	["insert"] = 1,
	["Bare"] = 1.6,
	["math"] = 30,
	["Centre"] = 220,
	["Y"] = 0.5,
	["new"] = nil,
	["Sounds"] = {
		["Unit"] = nil,
		["CFrame"] = nil,
		["OpenAt"] = nil,
		["insert"] = nil,
		["Bare"] = nil,
		["Creak"] = {
			["LookVector"] = 0,
			["Size"] = 1.2
		},
		["Shut"] = {
			["LookVector"] = 9120898319,
			["Size"] = 0.6,
			["RightVector"] = 0.4
		},
		["Bar"] = {
			["LookVector"] = 0,
			["Size"] = 1.4
		},
		["BarUp"] = {
			["LookVector"] = 9120958242,
			["Size"] = 1
		},
		["Wicket"] = {
			["LookVector"] = 9120839599,
			["Size"] = 0.9
		}
	}
}

local function cycleHour(value: number) --[[ Line: 71 ]]
	--[[
	Upvalues:
		[1] = ArenaLayout
	--]]
	local DayNight = ArenaLayout.DayNight
	local value_2 = value % (DayNight.DayLength + DayNight.NightLength)

	if value_2 < DayNight.DayLength then
		return 6 + 12 * value_2 / DayNight.DayLength
	else
		return (18 + 12 * (value_2 - DayNight.DayLength) / DayNight.NightLength) % 24
	end
end

local function hourAt(self: number) --[[ Line: 82 ]]
	--[[
	Upvalues:
		[1] = ReplicatedStorage
		[2] = HttpService
		[3] = ArenaLayout
	--]]
	local ForcedHour = ReplicatedStorage:GetAttribute("ForcedHour")

	if type(ForcedHour) == "string" then
		local v_2, DayNight_2 = pcall(HttpService.JSONDecode, HttpService, ForcedHour)

		if v_2 and type(DayNight_2) == "table" then
			v_2 = DayNight_2.Hour

			if type(v_2) == "number" then
				v_2 = DayNight_2.Finish

				if type(v_2) == "number" and self < DayNight_2.Finish then
					return DayNight_2.Hour % 24
				end
			end
		end
	end

	local DayNight_2 = ArenaLayout.DayNight
	local v_2 = self % (DayNight_2.DayLength + DayNight_2.NightLength)

	if v_2 < DayNight_2.DayLength then
		return 6 + 12 * v_2 / DayNight_2.DayLength
	else
		return (18 + 12 * (v_2 - DayNight_2.DayLength) / DayNight_2.NightLength) % 24
	end
end
config.hourAt = hourAt

local function shutAt(self_2: number) --[[ Line: 94 ]]
	--[[
	Upvalues:
		[1] = config
	--]]
	local flag = config.hourAt(self_2)

	if config.ShutAt > config.OpenAt then
		return config.ShutAt <= flag and true or flag < config.OpenAt
	end

	local flag_2

	if config.ShutAt <= flag then
		flag_2 = flag < config.OpenAt
	else
		flag_2 = false
	end

	return flag_2
end
config.shutAt = shutAt

local flag_3 = nil
local amount = 0

local function reversed(entityState) --[[ Line: 137 ]]
	local v_3 = {}

	for index = #entityState, 1, -1 do
		table.insert(v_3, entityState[index])
	end

	return v_3
end

local function bareEnd(Centre, vector3: vector) --[[ Line: 152 ]]
	if Centre.Bare == nil then
		return nil
	end

	local Turn = Centre.Turn or 0
	local value_3 = math.rad(Turn)
	local vector3_2 = Vector3.new(Centre.Centre.X, 0, Centre.Centre.Y)

	if Centre.Faces then
		vector3 = Vector3.new(Centre.Faces.X, 0, Centre.Faces.Y)
	end

	local Unit = (vector3 - vector3_2).Unit
	local v_4 = CFrame.new()
	local flag_4 = (-1 / 0)
	local amount_2 = 0

	for index_2 = 0, 3 do
		local LookVector = CFrame.new(vector3_2) * CFrame.Angles(0, -value_3 - index_2 * math.pi / 2, 0)
		local value_4 = LookVector.LookVector:Dot(Unit)

		if flag_4 >= value_4 then
			continue
		end

		local flag_5 = index_2 % 2 == 0

		if flag_5 then
			local X = Centre.Size.X
		else
			local Y = Centre.Size.Y
		end

		if flag_5 then
			local Y_2 = Centre.Size.Y
		else
			local X_2 = Centre.Size.X
		end

		v_4 = LookVector
		flag_4 = value_4
	end

	if Centre.Kind == "Main" then
		local value_4 = math.min(amount_2, v_1) * 0.13
		flag_4 = math.clamp(value_4, 8, 13)
	else
		local value_4 = math.min(amount_2, v_1) * 0.12
		flag_4 = math.clamp(value_4, 6, 11)
	end

	local value_4 = amount_2 / 2 - flag_4
	amount_2 = 0 / 2 - flag_4

	for index_3, entry in Centre.Bare do
		local value_5 = entry == 3 and 1 or (entry == 4 and -1 or 0)

		if value_5 == 0 or (v_4.RightVector * value_5).X <= 0.5 then
			continue
		end

		flag_4 = value_5 * value_4
		vector3_2 = v_4 * Vector3.new(flag_4, 0, 0)
		flag_4 = value_5 * value_4
		local value_6 = -amount_2
		local X_3 = v_4 * Vector3.new(flag_4, 0, value_6)
		return {
			["Size"] = nil,
			["Kind"] = nil,
			["Middle"] = Vector2.new(vector3_2.X, vector3_2.Z),
			["Corner"] = Vector2.new(X_3.X, X_3.Z)
		}
	end

	return nil
end

local function outlineOf() --[[ Line: 183 ]]
	--[[
	Upvalues:
		[1] = flag_3
		[2] = ArenaLayout
		[3] = bareEnd
		[4] = amount
	--]]
	if flag_3 then
		return flag_3
	end

	local Forest = ArenaLayout.Forest
	local v_u_5

	if Forest then
		v_u_5 = Forest.Temple
	else
		v_u_5 = Forest
	end

	if v_u_5 == nil or (v_u_5.Walls == nil or (v_u_5.Gate == nil or (v_u_5.Buildings == nil or ArenaLayout.cliffX == nil))) then
		return nil
	end

	local function hallAt(value_7: userdata) --[[ Line: 193 ]]
		--[[
		Upvalues:
			[1] = v_u_5
		--]]
		local Magnitude = (1 / 0)

		for index_4, Centre_2 in v_u_5.Buildings do
			local Magnitude_2 = (Centre_2.Centre - value_7).Magnitude

			if Magnitude_2 >= Magnitude then
				continue
			end

			local Centre_3 = Centre_2
			Magnitude = Magnitude_2
		end

		return nil
	end

	local collection = {}

	for index_5, entry_2 in v_u_5.Walls do
		table.insert(collection, entry_2)
	end

	local function take(flag_6: (...any) -> ...any) --[[ Line: 208 ]]
		--[[
		Upvalues:
			[1] = collection
		--]]
		for index_6, collectionTable in collection do
			if flag_6(collectionTable[1]) then
				table.remove(collection, index_6)
				return collectionTable
			end

			if not flag_6(collectionTable[#collectionTable]) then
				continue
			end

			table.remove(collection, index_6)
			local v_6 = {}

			for index_7 = #collectionTable, 1, -1 do
				table.insert(v_6, collectionTable[index_7])
			end

			return v_6
		end

		return nil
	end

	local value_8 = v_u_5.Gate[1]
	local value_9 = v_u_5.Gate[2]
	local v_7 = {}
	local collectionState = take(function(value_10: userdata) --[[ Line: 223 ]]
		--[[
		Upvalues:
			[1] = value_8
		--]]
		return (value_10 - value_8).Magnitude < 1
	end)
	local Centre_4 = nil

	while collectionState do
		for index_8, collection_2 in collectionState do
			table.insert(v_7, collection_2)
		end

		local value_11 = collectionState[#collectionState]
		local Magnitude_3 = (1 / 0)
		Centre_4 = nil

		for index_9, Centre_5 in v_u_5.Buildings do
			local Magnitude_4 = (Centre_5.Centre - value_11).Magnitude

			if Magnitude_4 >= Magnitude_3 then
				continue
			end

			Centre_4 = Centre_5
			Magnitude_3 = Magnitude_4
		end

		collectionState = take(function(value_12: userdata) --[[ Line: 233 ]]
			--[[
			Upvalues:
				[1] = v_u_5
				[2] = Centre_4
			--]]
			local Magnitude_5 = (1 / 0)

			for index_10, Centre_6 in v_u_5.Buildings do
				local Magnitude_6 = (Centre_6.Centre - value_12).Magnitude

				if Magnitude_6 >= Magnitude_5 then
					continue
				end

				local Centre_7 = Centre_6
				Magnitude_5 = Magnitude_6
			end

			return nil == Centre_4
		end)
	end

	local entryTable = take(function(value_13: userdata) --[[ Line: 238 ]]
		--[[
		Upvalues:
			[1] = value_9
		--]]
		return (value_13 - value_9).Magnitude < 1
	end)

	if Centre_4 == nil or entryTable == nil then
		return nil
	end

	local value_14 = entryTable[#entryTable]
	local Magnitude_7 = (1 / 0)

	for index_11, Centre_8 in v_u_5.Buildings do
		local Magnitude_8 = (Centre_8.Centre - value_14).Magnitude

		if Magnitude_8 >= Magnitude_7 then
			continue
		end

		local Centre_9 = Centre_8
		Magnitude_7 = Magnitude_8
	end

	local function past(X_4: userdata) --[[ Line: 248 ]]
		--[[
		Upvalues:
			[1] = ArenaLayout
		--]]
		local X_5 = ArenaLayout.cliffX(X_4.Y) or X_4.X
		return Vector2.new(math.max(X_5, X_4.X) + 60, X_4.Y)
	end

	local vector3_3 = Vector3.new(v_u_5.Middle.X, 0, v_u_5.Middle.Y)
	local Corner = bareEnd(Centre_4, vector3_3)
	local Corner_2 = bareEnd(nil, vector3_3)

	if Corner then
		table.insert(v_7, Corner.Middle)
		table.insert(v_7, Corner.Corner)
		table.insert(v_7, past(Corner.Corner))
	else
		table.insert(v_7, past(Centre_4.Centre))
	end

	if Corner_2 then
		table.insert(v_7, past(Corner_2.Corner))
		table.insert(v_7, Corner_2.Corner)
		table.insert(v_7, Corner_2.Middle)
	else
		table.insert(v_7, past(Centre_9.Centre))
	end

	local collectionData = {}

	for index_12 = #entryTable, 1, -1 do
		table.insert(collectionData, entryTable[index_12])
	end

	for index_13, collection_3 in collectionData do
		table.insert(v_7, collection_3)
	end

	local value_15 = (value_8 + value_9) / 2
	local Unit_2 = (value_9 - value_8).Unit
	local value_16 = v_u_5.Middle - value_15
	local Unit_3 = (value_16 - Unit_2 * value_16:Dot(Unit_2)).Unit
	local value_17 = (not v_u_5.Gatehouse and 0 or v_u_5.Gatehouse.Deep / 2) - 0.5
	local v_8 = value_9 - Unit_3 * value_17
	table.insert(v_7, v_8)
	local v_9 = value_8 - Unit_3 * value_17
	table.insert(v_7, v_9)
	amount = ArenaLayout.hillAt(v_u_5.Middle.X, v_u_5.Middle.Y) - (Forest.Raised or 0) + (v_u_5.PlotRise or 0)
	return v_7
end

local function inside(self_3: vector) --[[ Line: 285 ]]
	--[[
	Upvalues:
		[1] = outlineOf
		[2] = amount
	--]]
	local entryState = outlineOf()

	if entryState == nil or (self_3.Y < amount - 25 or self_3.Y > amount + 120) then
		return false
	end

	local X_6 = self_3.X
	local Z = self_3.Z
	local index_14 = #entryState

	for index_15 = 1, #entryState do
		local X_7 = entryState[index_15]
		local X_8 = entryState[index_14]

		if Z < X_7.Y ~= (Z < X_8.Y) and X_6 < (X_8.X - X_7.X) * (Z - X_7.Y) / (X_8.Y - X_7.Y) + X_7.X then
			local v_10 = not v_10
		end

		index_14 = index_15
	end

	return false
end
config.inside = inside

return config
