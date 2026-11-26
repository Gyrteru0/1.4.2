-- [[ game.ReplicatedStorage.Shared.TrainingSchool ]]
-- Decompiled with x2125.xyz
local state_table = {
	["Hall"] = "D",
	["Max"] = 1000000,
	["SaveVersion"] = 2,
	["LegacyMax"] = 100000,
	["RingCentre"] = Vector2.new(0, 7)
}
state_table.RingCentres = { Vector2.new(-58, 7), state_table.RingCentre, Vector2.new(58, 7) }
state_table.RingRadius = 17
state_table.RingHeight = 1.775
state_table.RingThick = 2.55
state_table.RingMultiplier = 100
state_table.RingOutMargin = 1
state_table.RingOutWindow = 0.65
state_table.RingOutBlock = 3
local value = CFrame.new(-674.8, 88.9, -27.1) * CFrame.Angles(0, -1.726130630222392, 0)
state_table.Wall = 0.5
state_table.Room = value
state_table.RoomHalf = Vector3.new(81.8, 19, 32.25)
state_table.Door = value * CFrame.new(6, 3, -37.25)

local function canAccess(self: userdata) --[[ Line: 53 ]]
	return self:GetAttribute("GhostBeaten") == true
end
state_table.canAccess = canAccess

local function inside(self_2: vector) --[[ Line: 57 ]]
	--[[
	Upvalues:
		[1] = value
		[2] = state_table
	--]]
	local X = value:PointToObjectSpace(self_2)
	local Wall = state_table.Wall
	local v_1 = X.X

	if math.abs(v_1) <= 81.80000305175781 - Wall then
		v_1 = X.Z

		if math.abs(v_1) <= 32.25 - Wall and X.Y >= -2 then
			local v_2 = X.Y <= 19
		else
			local flag = false
		end
	else
		local flag_2 = false
	end

	return v_1
end
state_table.inside = inside

local function onRing(self_3: vector) --[[ Line: 65 ]]
	--[[
	Upvalues:
		[1] = value
		[2] = state_table
	--]]
	local Y = value:PointToObjectSpace(self_3)

	if state_table.ringDistance(self_3) <= state_table.RingRadius then
		local v_3 = Y.Y - state_table.RingHeight - 3
		Y = math.abs(v_3) <= 0.8
	else
		Y = false
	end

	return Y
end
state_table.onRing = onRing

local function inRing(self_4: vector) --[[ Line: 74 ]]
	--[[
	Upvalues:
		[1] = state_table
	--]]
	local flag_3 = state_table.inside(self_4)

	if flag_3 then
		flag_3 = state_table.ringDistance(self_4) <= state_table.RingRadius
	end

	return flag_3
end
state_table.inRing = inRing

local function ringBlocked(RingBlockedUntil: userdata?) --[[ Line: 79 ]]
	if RingBlockedUntil then
		RingBlockedUntil = RingBlockedUntil:GetAttribute("RingBlockedUntil")
	end

	local flag_4

	if type(RingBlockedUntil) == "number" then
		flag_4 = workspace:GetServerTimeNow() < RingBlockedUntil
	else
		flag_4 = false
	end

	return flag_4
end
state_table.ringBlocked = ringBlocked

local function ringDistance(self_5: vector, value_2: number?) --[[ Line: 86 ]]
	--[[
	Upvalues:
		[1] = value
		[2] = state_table
	--]]
	local X_2 = value:PointToObjectSpace(self_5)
	local vector2 = Vector2.new(X_2.X, X_2.Z)

	if value_2 then
		return (vector2 - state_table.RingCentres[value_2]).Magnitude, value_2
	end

	for index, entry in state_table.RingCentres do
		local Magnitude = (vector2 - entry).Magnitude

		if Magnitude >= X_2 then
			continue
		end

		local index_2 = index
		X_2 = Magnitude
	end

	return (1 / 0), 1
end
state_table.ringDistance = ringDistance

local function total(self_6) --[[ Line: 102 ]]
	if type(self_6) ~= "number" or (self_6 ~= self_6 or math.abs(self_6) >= (1 / 0)) then
		return 0
	end

	local v_4 = math.clamp(self_6, 0, 9007199254740991)
	return math.floor(v_4)
end
state_table.total = total

local function migrate(entityState) --[[ Line: 110 ]]
	--[[
	Upvalues:
		[1] = state_table
	--]]
	if entityState.Version ~= state_table.SaveVersion then
		local v_5 = state_table.total(entityState.Points)
		local value_3 = math.min(v_5, state_table.LegacyMax)
		entityState.LegacyPoints = value_3
		entityState.Points = value_3 * (state_table.Max / state_table.LegacyMax)
		entityState.Version = state_table.SaveVersion
	end

	entityState.Points = state_table.clean(entityState.Points)

	for index_3, entry_2 in {
		"Kicks",
		"BasePoints",
		"RingOuts",
		"Losses"
	} do
		entityState[entry_2] = state_table.total(entityState[entry_2])
	end
end
state_table.migrate = migrate

local function clean(self_7) --[[ Line: 123 ]]
	--[[
	Upvalues:
		[1] = state_table
	--]]
	if type(self_7) ~= "number" or self_7 ~= self_7 then
		return 0
	end

	local v_6 = math.clamp(self_7, 0, state_table.Max)
	return math.floor(v_6)
end
state_table.clean = clean

return state_table
