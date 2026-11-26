-- [[ game.ReplicatedStorage.Shared.WeatherPlan ]]
-- Decompiled with x2125.xyz
local HttpService = game:GetService("HttpService")
local ReplicatedStorage = game:GetService("ReplicatedStorage")
local RunService = game:GetService("RunService")
local ArenaLayout = require(script.Parent.ArenaLayout)
local flag = RunService:IsStudio()
local Weather = ArenaLayout.Weather
local DayNight = ArenaLayout.DayNight
local Tornado = ArenaLayout.Tornado
local value = DayNight.DayLength + DayNight.NightLength
local Unit = ArenaLayout.Wind.Breeze.Unit
local tornadoAtTable = {}

local function remember(flag_2, param, param_2: number) --[[ Line: 89 ]]
	table.insert(flag_2, param_2)

	if #flag_2 > 32 then
		param[table.remove(flag_2, 1)] = nil
	end
end

local ForcedWeather = nil
local Finish = nil

local function forced() --[[ Line: 99 ]]
	--[[
	Upvalues:
		[1] = ReplicatedStorage
		[2] = ForcedWeather
		[3] = Finish
		[4] = HttpService
	--]]
	local ForcedWeather_2 = ReplicatedStorage:GetAttribute("ForcedWeather")

	if ForcedWeather_2 ~= ForcedWeather then
		ForcedWeather = ForcedWeather_2
		Finish = nil

		if type(ForcedWeather_2) == "string" and ForcedWeather_2 ~= "" then
			local v_1, v_2 = pcall(HttpService.JSONDecode, HttpService, ForcedWeather_2)

			if v_1 and type(v_2) == "table" then
				v_1 = v_2.Kind

				if type(v_1) == "string" then
					v_1 = v_2.Start

					if type(v_1) == "number" then
						v_1 = v_2.Finish

						if type(v_1) == "number" then
							Finish = v_2
						end
					end
				end
			end
		end
	end

	return Finish
end

local function forcedNow(flag_3: number) --[[ Line: 115 ]]
	--[[
	Upvalues:
		[1] = forced
	--]]
	local Finish_2 = forced()

	if Finish_2 and (Finish_2.Start <= flag_3 and flag_3 < Finish_2.Finish) then
		return Finish_2
	else
		return nil
	end
end

local flag_4 = nil
local state_table = nil

local function planOfForced(Finish_3) --[[ Line: 127 ]]
	--[[
	Upvalues:
		[1] = flag_4
		[2] = state_table
		[3] = ArenaLayout
		[4] = Weather
		[5] = Unit
	--]]
	if flag_4 ~= Finish_3 then
		flag_4 = Finish_3
		state_table = nil
		local Ramp = ArenaLayout[Finish_3.Kind]

		if table.find(Weather.Kinds, Finish_3.Kind) and Ramp then
			local stateTableState = {
				nil,
				["ForcedWeather"] = nil,
				["GetAttribute"] = nil,
				["type"] = nil,
				["string"] = nil,
				[""] = nil,
				["JSONDecode"] = true,
				["Kind"] = Finish_3.Kind,
				["Start"] = Finish_3.Start,
				["Finish"] = Finish_3.Finish
			}
			local v_3 = (Finish_3.Finish - Finish_3.Start) / 2
			stateTableState.Ramp = math.min(Ramp.Ramp, v_3)
			stateTableState.Wind = Unit
			local value_2 = Finish_3.Start * 1000
			stateTableState.Seed = math.floor(value_2) % 1073741824 + 1
			state_table = stateTableState
		end
	end

	return state_table
end

local entry = {}
local capturedVar_u_4 = {}

local function spellCloud(value_3: number) --[[ Line: 151 ]]
	--[[
	Upvalues:
		[1] = entry
		[2] = ArenaLayout
		[3] = capturedVar_u_4
	--]]
	local Cloud = entry[value_3]

	if Cloud == nil then
		local v_5 = ArenaLayout.Fog.Sky

		for index, Weight in v_5.Kinds do
			local value_4 = value_4 + Weight.Weight
		end

		local valueTable = Random.new(v_5.Seed * 7919 + value_3):NextNumber() * 0

		for index_2, Weight_2 in v_5.Kinds do
			valueTable = valueTable - Weight_2.Weight

			if valueTable >= 0 then
				continue
			end

			Cloud = Weight_2.Cloud
			break
		end

		entry[value_3] = v_5.Kinds[#v_5.Kinds].Cloud
		valueTable = capturedVar_u_4
		v_5 = entry
		table.insert(valueTable, value_3)

		if #valueTable > 32 then
			v_5[table.remove(valueTable, 1)] = nil
		end
	end

	return Cloud
end

local function cloudiness(self: number) --[[ Line: 179 ]]
	--[[
	Upvalues:
		[1] = ArenaLayout
		[2] = flag
		[3] = ReplicatedStorage
		[4] = forced
		[5] = spellCloud
	--]]
	local Sky = ArenaLayout.Fog.Sky

	if Sky == nil then
		return 1
	end

	if flag then
		local StudioCloudiness = ReplicatedStorage:GetAttribute("StudioCloudiness")
	else
		local StudioCloudiness = nil
	end

	if type(StudioCloudiness) == "number" then
		return math.clamp(StudioCloudiness, 0, 1)
	end

	local StudioCloudiness = forced()

	if not StudioCloudiness or (StudioCloudiness.Start > self or self >= StudioCloudiness.Finish) then
		StudioCloudiness = nil
	end

	if StudioCloudiness and StudioCloudiness.Kind == "Clear" then
		return 0
	end

	StudioCloudiness = self / Sky.Every
	local value_5 = math.floor(StudioCloudiness)
	StudioCloudiness = spellCloud(value_5)
	local value_6 = self - value_5 * Sky.Every - (Sky.Every - Sky.Ramp)

	if value_6 <= 0 then
		return StudioCloudiness
	end

	local value_7 = value_6 / Sky.Ramp
	value_6 = math.clamp(value_7, 0, 1)
	value_7 = value_6 * value_6 * (3 - value_6 * 2)
	return StudioCloudiness + (spellCloud(value_5 + 1) - StudioCloudiness) * value_7
end
tornadoAtTable.cloudiness = cloudiness

local entryTable = {}
local capturedVar_u_6 = {}

local function skyOf(value_8: number) --[[ Line: 206 ]]
	--[[
	Upvalues:
		[1] = entryTable
		[2] = Weather
		[3] = ArenaLayout
		[4] = capturedVar_u_6
	--]]
	local flag_5 = entryTable[value_8]

	if flag_5 == nil then
		local random = Random.new(Weather.Seed * 31 + value_8 * 104729)
		local stateTableData = {
			["GetAttribute"] = nil,
			["type"] = nil,
			["BloodMoon"] = random:NextNumber() < ArenaLayout.BloodMoon.Chance,
			["Eclipse"] = random:NextNumber() < ArenaLayout.Eclipse.Chance
		}
		entryTable[value_8] = stateTableData
		random = capturedVar_u_6
		local entryState = entryTable
		table.insert(random, value_8)

		if #random > 32 then
			entryState[table.remove(random, 1)] = nil
		end
	end

	return flag_5
end

local function nightOf(value_9: number) --[[ Line: 221 ]]
	--[[
	Upvalues:
		[1] = value
		[2] = DayNight
	--]]
	return value_9 * value + DayNight.DayLength, (value_9 + 1) * value
end

local function eclipseOf(value_10: number) --[[ Line: 224 ]]
	--[[
	Upvalues:
		[1] = value
		[2] = DayNight
		[3] = ArenaLayout
	--]]
	local value_11 = value_10 * value + DayNight.DayLength / 2
	local value_12 = ArenaLayout.Eclipse.Length / 2
	return value_11 - value_12, value_11 + value_12
end

local function nearSky(value_13: number, value_14: number) --[[ Line: 232 ]]
	--[[
	Upvalues:
		[1] = value
		[2] = skyOf
		[3] = DayNight
		[4] = ArenaLayout
	--]]
	local v_7 = value_13 / value
	local v_8 = math.floor(v_7)
	v_7 = value_14 / value

	for index_3 = v_8, math.floor(v_7) do
		local BloodMoon = skyOf(index_3)
		local flag_6, value_15

		if BloodMoon.BloodMoon then
			flag_6 = index_3 * value + DayNight.DayLength
			value_15 = (index_3 + 1) * value

			if flag_6 < value_14 and value_13 < value_15 then
				return true
			end
		end

		if not BloodMoon.Eclipse then
			continue
		end

		BloodMoon = index_3 * value + DayNight.DayLength / 2
		value_15 = ArenaLayout.Eclipse.Length / 2
		flag_6 = BloodMoon - value_15
		local flag_7 = BloodMoon + value_15

		if flag_6 < value_14 and value_13 < flag_7 then
			return true
		end
	end

	return false
end

local function rolledPlan(value_16: number) --[[ Line: 252 ]]
	--[[
	Upvalues:
		[1] = Weather
		[2] = ArenaLayout
		[3] = Unit
		[4] = nearSky
	--]]
	local random_2 = Random.new(Weather.Seed + value_16 * 7919)
	local value_17 = random_2:NextNumber()

	for index_4, entry_2 in Weather.Kinds do
		local Chance = ArenaLayout[entry_2]

		if value_17 < Chance.Chance then
			local value_18 = random_2:NextNumber(Chance.Length[1], Chance.Length[2])
			local value_19 = value_16 * Weather.Every + random_2:NextNumber(0, Weather.Every - value_18)
			random_2:NextNumber(0, (math.pi * 2))
			local stateTableTable = {
				["pcall"] = nil,
				["Kind"] = nil,
				["Start"] = nil,
				["number"] = nil,
				["Finish"] = nil,
				["remove"] = nil,
				["Kind"] = entry_2,
				["Start"] = value_19,
				["Finish"] = value_19 + value_18,
				["Ramp"] = Chance.Ramp,
				["Wind"] = Unit,
				["Seed"] = random_2:NextInteger(1, 1073741824)
			}

			if not nearSky(stateTableTable.Start, stateTableTable.Finish) then
				return stateTableTable
			end

			break
		end

		value_17 = value_17 - Chance.Chance
	end

	return nil
end

local entryData = {}
local capturedVar_u_9 = {}

local function windowPlan(value_20: number) --[[ Line: 285 ]]
	--[[
	Upvalues:
		[1] = entryData
		[2] = rolledPlan
		[3] = Weather
		[4] = capturedVar_u_9
	--]]
	local flag_8 = entryData[value_20]

	if flag_8 == nil then
		local Start = rolledPlan(value_20) or false

		if Start then
			local FinishTable = rolledPlan(value_20 - 1)
		else
			local FinishTable = nil
		end

		if Start and (FinishTable and Start.Start - FinishTable.Finish < Weather.Gap) then
			Start = false
		end

		entryData[value_20] = Start
		local FinishTable = capturedVar_u_9
		local entry_3 = entryData
		table.insert(FinishTable, value_20)

		if #FinishTable > 32 then
			entry_3[table.remove(FinishTable, 1)] = nil
		end
	end

	return flag_8 or nil
end

local function current(self_2: number) --[[ Line: 300 ]]
	--[[
	Upvalues:
		[1] = forced
		[2] = planOfForced
		[3] = windowPlan
		[4] = Weather
	--]]
	local Finish_4 = forced()

	if not Finish_4 or (Finish_4.Start > self_2 or self_2 >= Finish_4.Finish) then
		Finish_4 = nil
	end

	if Finish_4 then
		return planOfForced(Finish_4)
	else
		local v_10 = self_2 / Weather.Every
		local Finish_5 = windowPlan((math.floor(v_10)))

		if Finish_5 and (Finish_5.Start < self_2 and self_2 < Finish_5.Finish) then
			return Finish_5
		else
			return nil
		end
	end
end
tornadoAtTable.current = current

local function strength(self_3, value_21: number) --[[ Line: 313 ]]
	local v_11 = value_21 - self_3.Start
	local v_12 = self_3.Finish - value_21
	local value_22 = math.min(v_11, v_12)
	v_11 = value_22 / math.max(self_3.Ramp, 0.001)
	value_22 = math.clamp(v_11, 0, 1)
	return value_22 * value_22 * (3 - value_22 * 2)
end
tornadoAtTable.strength = strength

local function spec(self_4: string) --[[ Line: 320 ]]
	--[[
	Upvalues:
		[1] = ArenaLayout
	--]]
	return ArenaLayout[self_4]
end
tornadoAtTable.spec = spec

local function bloodMoonAt(self_5: number) --[[ Line: 325 ]]
	--[[
	Upvalues:
		[1] = forced
		[2] = value
		[3] = skyOf
		[4] = DayNight
	--]]
	local Finish_6 = forced()

	if not Finish_6 or (Finish_6.Start > self_5 or self_5 >= Finish_6.Finish) then
		Finish_6 = nil
	end

	if Finish_6 then
		return Finish_6.Kind == "BloodMoon" and {
			nil,
			["table"] = nil,
			["remember"] = true,
			["Start"] = Finish_6.Start,
			["Finish"] = Finish_6.Finish
		} or nil
	end

	Finish_6 = self_5 / value
	local value_23 = math.floor(Finish_6)

	if skyOf(value_23).BloodMoon then
		Finish_6 = value_23 * value + DayNight.DayLength
		local flag_9 = (value_23 + 1) * value

		if Finish_6 <= self_5 and self_5 < flag_9 then
			return {
				nil,
				["table"] = nil,
				["Start"] = Finish_6,
				["Finish"] = flag_9
			}
		end
	end

	return nil
end
tornadoAtTable.bloodMoonAt = bloodMoonAt

local function eclipseAt(self_6: number) --[[ Line: 341 ]]
	--[[
	Upvalues:
		[1] = forced
		[2] = value
		[3] = skyOf
		[4] = DayNight
		[5] = ArenaLayout
	--]]
	local Finish_7 = forced()

	if not Finish_7 or (Finish_7.Start > self_6 or self_6 >= Finish_7.Finish) then
		Finish_7 = nil
	end

	if Finish_7 then
		return Finish_7.Kind == "Eclipse" and {
			nil,
			["table"] = nil,
			["remember"] = true,
			["Start"] = Finish_7.Start,
			["Finish"] = Finish_7.Finish
		} or nil
	end

	Finish_7 = self_6 / value
	local value_24 = math.floor(Finish_7)

	if skyOf(value_24).Eclipse then
		Finish_7 = value_24 * value + DayNight.DayLength / 2
		value_24 = ArenaLayout.Eclipse.Length / 2
		local flag_10 = Finish_7 - value_24
		local flag_11 = Finish_7 + value_24

		if flag_10 <= self_6 and self_6 < flag_11 then
			return {
				nil,
				["table"] = nil,
				["Start"] = flag_10,
				["Finish"] = flag_11
			}
		end
	end

	return nil
end
tornadoAtTable.eclipseAt = eclipseAt

local function eclipseOffset(self_7, value_25: number) --[[ Line: 359 ]]
	--[[
	Upvalues:
		[1] = ArenaLayout
	--]]
	local value_26 = self_7.Finish - self_7.Start
	local value_27 = value_26 / 2
	local value_28 = math.min(ArenaLayout.Eclipse.Total, value_27)
	value_27 = value_25 - self_7.Start - value_26 / 2
	local value_29 = math.abs(value_27) - value_28 / 2
	local value_30 = value_26 / 2 - value_28 / 2
	value_28 = value_29 / math.max(value_30, 0.001)
	return math.sign(value_27) * math.clamp(value_28, 0, 1)
end
tornadoAtTable.eclipseOffset = eclipseOffset

local entry_4 = setmetatable({}, {
	["skyOf"] = "k"
})

local function strikes(self_8) --[[ Line: 370 ]]
	--[[
	Upvalues:
		[1] = entry_4
		[2] = ArenaLayout
	--]]
	local flag_12 = entry_4[self_8]

	if flag_12 == nil then
		local v_13 = {}
		local random_3 = Random.new(self_8.Seed)
		local value_31 = self_8.Start + self_8.Ramp * 0.6 + random_3:NextNumber(0, ArenaLayout.Thunder.Strikes[1])

		while value_31 < self_8.Finish - self_8.Ramp * 0.4 do
			local value_32 = random_3:NextNumber(0, (math.pi * 2))
			local value_33 = v_4.Near + (v_4.Far - v_4.Near) * random_3:NextNumber() ^ 1.4
			local state_table_2 = {
				["forced"] = nil,
				["forcedNow"] = nil,
				["remember"] = nil,
				["At"] = value_31
			}
			local v_14 = math.cos(value_32) * value_33
			local v_15 = math.sin(value_32) * value_33
			state_table_2.Position = Vector3.new(v_14, 0, v_15)
			state_table_2.Seed = random_3:NextInteger(1, 1073741824)
			table.insert(v_13, state_table_2)
			value_31 = value_31 + random_3:NextNumber(v_4.Strikes[1], v_4.Strikes[2])
		end

		entry_4[self_8] = v_13
	end

	return flag_12
end
tornadoAtTable.strikes = strikes

local entry_5 = setmetatable({}, {
	["skyOf"] = "k"
})

local function footAt(Seed, value_34: number) --[[ Line: 391 ]]
	--[[
	Upvalues:
		[1] = entry_5
		[2] = Tornado
	--]]
	local Wobble = entry_5[Seed]

	if Wobble == nil then
		local v_17 = Random.new(Seed.Seed + 17)
		local state_table_3 = {
			["ForcedWeather"] = nil,
			["GetAttribute"] = nil,
			["type"] = nil,
			["string"] = nil,
			["Angle"] = v_17:NextNumber(0, (math.pi * 2)),
			["Way"] = v_17:NextNumber() < 0.5 and -1 or 1,
			["Phase"] = v_17:NextNumber(0, (math.pi * 2)),
			["Wobble"] = v_17:NextNumber(0, (math.pi * 2))
		}
		entry_5[Seed] = state_table_3
	end

	local v_17 = Tornado.Orbit
	local value_35 = Wobble.Angle + Wobble.Way * Tornado.Turn * value_34
	local value_36 = v_17[2] - v_17[1]
	local value_37 = value_34 * Tornado.Sway + Wobble.Phase
	local value_38 = v_17[1] + value_36 * (math.sin(value_37) * 0.5 + 0.5)
	value_36 = value_34 * 0.7 + Wobble.Wobble
	local value_39 = value_38 + math.sin(value_36) * 4
	value_38 = math.cos(value_35) * value_39
	value_36 = math.sin(value_35) * value_39
	return Vector3.new(value_38, 0, value_36)
end

local function tornadoAt(self_9, value_40: number) --[[ Line: 412 ]]
	--[[
	Upvalues:
		[1] = footAt
	--]]
	local value_41 = value_40 - self_9.Start
	return footAt(self_9, value_41), (footAt(self_9, value_41 + 0.05) - footAt(self_9, value_41 - 0.05)) * 10
end
tornadoAtTable.tornadoAt = tornadoAt

local function pull(self_10, X: vector, param_3: number, value_42: number) --[[ Line: 421 ]]
	--[[
	Upvalues:
		[1] = Tornado
		[2] = tornadoAtTable
	--]]
	local CatchHeight = Tornado
	local vector3, value_59 = tornadoAtTable.tornadoAt(self_10, param_3)
	local value_43 = X.X - vector3.X
	local v_19 = X.Z - vector3.Z
	vector3 = Vector3.new(value_43, 0, v_19)
	local Magnitude = vector3.Magnitude

	if CatchHeight.Pull <= Magnitude or (Magnitude < 0.1 or X.Y > CatchHeight.CatchHeight * 2) then
		return Vector3.new(0, 0, 0)
	end

	value_43 = 1 - Magnitude / CatchHeight.Pull
	local value_44 = -vector3 / Magnitude
	local value_45 = -vector3.Z
	local X_2 = vector3.X
	vector3 = Vector3.new(value_45, 0, X_2) / Magnitude
	return (value_44 * CatchHeight.PullIn * math.sqrt(value_43) + vector3 * CatchHeight.PullAround * value_43 + value_59 * math.sqrt(value_43)) * value_42
end
tornadoAtTable.pull = pull

local function catches(self_11, X_3: vector, param_4: number, param_5: number) --[[ Line: 436 ]]
	--[[
	Upvalues:
		[1] = Tornado
		[2] = tornadoAtTable
	--]]
	if X_3.Y > Tornado.CatchHeight then
		return false
	end

	local X_4 = tornadoAtTable.tornadoAt(self_11, param_4)
	local v_20 = X_3.X - X_4.X
	local v_21 = X_3.Z - X_4.Z
	return Vector3.new(v_20, 0, v_21).Magnitude < param_5
end
tornadoAtTable.catches = catches

local function catch(self_12, X_5: vector, param_6: number, param_7: number) --[[ Line: 445 ]]
	--[[
	Upvalues:
		[1] = tornadoAtTable
	--]]
	local vector3_2 = tornadoAtTable.tornadoAt(self_12, param_6)
	local v_22 = X_5.X - vector3_2.X
	local v_23 = X_5.Z - vector3_2.Z
	vector3_2 = Vector3.new(v_22, 0, v_23)
	local state_table_4 = {
		["GetAttribute"] = nil,
		["type"] = nil,
		["string"] = nil,
		[""] = nil,
		["JSONDecode"] = nil,
		["At"] = param_6
	}
	state_table_4.Angle = math.atan2(vector3_2.Z, vector3_2.X)
	state_table_4.Radius = vector3_2.Magnitude
	state_table_4.Height = X_5.Y
	state_table_4.Peak = param_7
	return state_table_4
end
tornadoAtTable.catch = catch

local function ride(self_13, Height, value_46: vector, value_47: number) --[[ Line: 453 ]]
	--[[
	Upvalues:
		[1] = Tornado
		[2] = tornadoAtTable
	--]]
	local RideSpin = Tornado
	local value_48, value_60 = tornadoAtTable.tornadoAt(self_13, value_47)
	local value_49 = value_47 - Height.At
	local value_50 = Height.Angle + RideSpin.RideSpin * value_49
	local value_51 = RideSpin.Ride - Height.Radius
	local value_52 = value_49 / 0.8
	local value_53 = Height.Radius + value_51 * math.min(value_52, 1)
	value_52 = Height.Peak + 2
	value_51 = Height.Height + RideSpin.Rise * value_49
	value_49 = math.min(value_51, value_52)
	value_51 = math.cos(value_50) * value_53
	local value_54 = math.sin(value_50) * value_53
	local value_55 = value_48 + Vector3.new(value_51, value_49, value_54)
	value_51 = -math.sin(value_50)
	value_54 = math.cos(value_50)
	local value_56 = Vector3.new(value_51, 0, value_54) * value_53 * RideSpin.RideSpin
	local Rise = value_49 >= value_52 and 0 or RideSpin.Rise
	return value_60 + value_56 + Vector3.new(0, Rise, 0) + (value_55 - value_46) * RideSpin.Follow
end
tornadoAtTable.ride = ride

local function thrownNow(self_14, Y: vector, value_57: number) --[[ Line: 468 ]]
	--[[
	Upvalues:
		[1] = Tornado
	--]]
	return Y.Y >= self_14.Peak and true or value_57 - self_14.At >= Tornado.MaxRide
end
tornadoAtTable.thrownNow = thrownNow

local function throw(self_15, X_6: vector, param_8: number) --[[ Line: 474 ]]
	--[[
	Upvalues:
		[1] = tornadoAtTable
		[2] = Tornado
	--]]
	local vector3_3 = tornadoAtTable.tornadoAt(self_15, param_8)
	local v_25 = X_6.X - vector3_3.X
	local Unit_2 = X_6.Z - vector3_3.Z
	vector3_3 = Vector3.new(v_25, 0, Unit_2)
	Unit_2 = -X_6.X
	v_25 = -X_6.Z
	local vector3_4 = Vector3.new(Unit_2, 0, v_25)
	Unit_2 = (vector3_3.Magnitude <= 0.1 and Vector3.new(1, 0, 0) or vector3_3.Unit) + (vector3_4.Magnitude <= 0.1 and Vector3.new(0, 0, 0) or vector3_4.Unit * 1.3)
	local value_58 = (Unit_2.Magnitude <= 0.1 and Vector3.new(1, 0, 0) or Unit_2.Unit) * Tornado.Throw
	return value_58 + Vector3.new(0, Tornado.ThrowUp, 0)
end
tornadoAtTable.throw = throw

local function peak(self_16: userdata) --[[ Line: 484 ]]
	--[[
	Upvalues:
		[1] = Tornado
	--]]
	return self_16:NextNumber(Tornado.Peak[1], Tornado.Peak[2])
end
tornadoAtTable.peak = peak

return tornadoAtTable
