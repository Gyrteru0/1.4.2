-- [[ game.ReplicatedStorage.Shared.Bounds ]]
-- Decompiled with x2125.xyz
local ArenaLayout = require(script.Parent.ArenaLayout)
local FREECAMTable = {
	["FREE_CAM"] = {
		["Inner"] = 280,
		["move"] = 4,
		["Join"] = 6,
		["insideFenceLine"] = 40
	}
}

local function insideLoop(entityState, flag: number, value: number) --[[ Line: 75 ]]
	local index = #entityState

	for index_2 = 1, #entityState do
		local X = entityState[index_2]
		local X_2 = entityState[index]

		if value < X.Y ~= (value < X_2.Y) and flag < (X_2.X - X.X) * (value - X.Y) / (X_2.Y - X.Y) + X.X then
			local v_1 = not v_1
		end

		index = index_2
	end

	return false
end

local flag_2 = nil

local function insideFence(self: number, param: number) --[[ Line: 90 ]]
	--[[
	Upvalues:
		[1] = ArenaLayout
		[2] = flag_2
		[3] = insideLoop
	--]]
	local Fence = ArenaLayout.Forest.Fence

	if Fence == nil then
		return true
	end

	if Fence.Inner and flag_2 == nil then
		local value_2 = table.move(Fence.Line, 1, Fence.Inner.Join, 1, {})
		flag_2 = table.move(Fence.Inner.Line, 1, #Fence.Inner.Line, #value_2 + 1, value_2)
	end

	local value_2 = insideLoop(Fence.Line, self, param)

	if value_2 then
		value_2 = flag_2 == nil and true or insideLoop(flag_2, self, param)
	end

	return value_2
end
FREECAMTable.insideFence = insideFence

local function insideFenceLine(self_2: number, param_2: number) --[[ Line: 105 ]]
	--[[
	Upvalues:
		[1] = ArenaLayout
		[2] = insideLoop
	--]]
	local Fence_2 = ArenaLayout.Forest.Fence
	return Fence_2 == nil and true or insideLoop(Fence_2.Line, self_2, param_2)
end
FREECAMTable.insideFenceLine = insideFenceLine

local collection = nil

local function fenceGap(self_3: number, param_3: number) --[[ Line: 112 ]]
	--[[
	Upvalues:
		[1] = ArenaLayout
		[2] = collection
	--]]
	local Fence_3 = ArenaLayout.Forest.Fence

	if Fence_3 == nil then
		return (1 / 0)
	end

	local entry, vector3_2

	if collection == nil then
		local v_3 = {}
		entry = {}
		local _

		for index_3, X_3 in Fence_3.Line do
			local vector3 = Vector3.new(X_3.X, 0, X_3.Y)
			table.insert(entry, vector3)
		end

		table.insert(entry, entry[1])
		table.insert(v_3, entry)

		if Fence_3.Inner then
			entry = {}

			for index_4, X_4 in Fence_3.Inner.Line do
				vector3_2 = Vector3.new(X_4.X, 0, X_4.Y)
				table.insert(entry, vector3_2)
			end

			table.insert(v_3, entry)
		end

		collection = v_3
	end

	for index_5, collectionTable in collection do
		for index_6 = 1, #collectionTable - 1 do
			local v_3 = math.min(v_3, ArenaLayout.segmentDistance(self_3, param_3, collectionTable[index_6], collectionTable[index_6 + 1]))
		end
	end

	return (1 / 0)
end
FREECAMTable.fenceGap = fenceGap

local function insideForest(self_4: number, value_3: number, value_4: number?) --[[ Line: 143 ]]
	--[[
	Upvalues:
		[1] = ArenaLayout
	--]]
	local Forest = ArenaLayout.Forest
	local value_5 = Forest.Radius - (value_4 or 0)

	if value_5 <= 0 then
		return false
	end

	local value_6 = self_4 - Forest.Centre.X
	local value_7 = value_3 - Forest.Centre.Y
	return value_6 * value_6 + value_7 * value_7 <= value_5 * value_5
end
FREECAMTable.insideForest = insideForest

local function freeCamWhy(self_5: vector) --[[ Line: 157 ]]
	--[[
	Upvalues:
		[1] = FREECAMTable
		[2] = ArenaLayout
	--]]
	local FREE_CAM = FREECAMTable.FREE_CAM
	return (not FREECAMTable.insideFence(self_5.X, self_5.Z) or FREECAMTable.fenceGap(self_5.X, self_5.Z) < FREE_CAM.FenceIn) and "Fence" or (not FREECAMTable.insideForest(self_5.X, self_5.Z, FREE_CAM.EdgeIn) and "Edge" or (self_5.Y > FREE_CAM.Ceiling and "Ceiling" or (self_5.Y < ArenaLayout.groundAt(self_5.X, self_5.Z) - FREE_CAM.FloorUnder and "Floor" or nil)))
end
FREECAMTable.freeCamWhy = freeCamWhy

local function inFreeCam(self_6: vector) --[[ Line: 174 ]]
	--[[
	Upvalues:
		[1] = FREECAMTable
	--]]
	return FREECAMTable.freeCamWhy(self_6) == nil
end
FREECAMTable.inFreeCam = inFreeCam

local function freeCamStop(self_7: vector, flag_3: vector) --[[ Line: 184 ]]
	--[[
	Upvalues:
		[1] = FREECAMTable
	--]]
	if FREECAMTable.inFreeCam(flag_3) then
		return flag_3
	end

	local flag_4 = 1

	for index_7 = 1, 12 do
		local flag_5 = (flag_6 + flag_4) / 2

		if FREECAMTable.inFreeCam(self_7:Lerp(flag_3, flag_5)) then
			local flag_6 = flag_5
		else
			flag_4 = flag_5
		end
	end

	return self_7:Lerp(flag_3, 0)
end
FREECAMTable.freeCamStop = freeCamStop

return FREECAMTable
