-- [[ game.ReplicatedStorage.Shared.Geometry ]]
-- Decompiled with x2125.xyz
local segmentBoxLocalTable = {}
local collection = { "X", "Y", "Z" }

local function segmentBox(self: vector, param: vector, param_2: userdata, param_3: vector) --[[ Line: 21 ]]
	--[[
	Upvalues:
		[1] = segmentBoxLocalTable
	--]]
	return segmentBoxLocalTable.segmentBoxLocal(param_2:PointToObjectSpace(self), param_2:PointToObjectSpace(param), param_3)
end
segmentBoxLocalTable.segmentBox = segmentBox

local function segmentBoxLocal(entityState: vector, value: vector, entityStateTable: vector) --[[ Line: 27 ]]
	--[[
	Upvalues:
		[1] = collection
	--]]
	local entry = value - entityState
	local amount = 1

	for index, collection_2 in collection do
		local value_2 = entityState[collection_2]
		local value_3 = entry[collection_2]
		local value_4 = entityStateTable[collection_2]

		if math.abs(value_3) < 1e-6 then
			if value_2 < -value_4 or value_4 < value_2 then
				return nil
			end
		else
			local flag = (-value_4 - value_2) / value_3
			local flag_2 = (value_4 - value_2) / value_3

			if flag_2 >= flag then
				flag_2, flag = flag, flag_2 -- parallel
			end

			local flag_3 = math.max(flag_3, flag_2)
			amount = math.min(amount, flag)

			if amount < flag_3 then
				return nil
			end
		end
	end

	return 0
end
segmentBoxLocalTable.segmentBoxLocal = segmentBoxLocal

local function inside(self_2: vector, param_4: userdata, param_5: vector) --[[ Line: 53 ]]
	--[[
	Upvalues:
		[1] = segmentBoxLocalTable
	--]]
	return segmentBoxLocalTable.insideLocal(param_4:PointToObjectSpace(self_2), param_5)
end
segmentBoxLocalTable.inside = inside

local function insideLocal(self_3: vector, X: vector) --[[ Line: 57 ]]
	local v_1 = self_3.X
	local flag_4

	if math.abs(v_1) <= X.X then
		v_1 = self_3.Y

		if math.abs(v_1) <= X.Y then
			flag_4 = math.abs(self_3.Z) <= X.Z
		else
			flag_4 = false
		end
	else
		flag_4 = false
	end

	return flag_4
end
segmentBoxLocalTable.insideLocal = insideLocal

local function closestPoints(self_4: vector, value_5: vector, value_6: vector, value_7: vector) --[[ Line: 63 ]]
	local value_8 = value_5 - self_4
	local value_9 = value_7 - value_6
	local value_10 = self_4 - value_6
	local value_11 = value_8:Dot(value_8)
	local value_12 = value_9:Dot(value_9)
	local value_13 = value_9:Dot(value_10)

	if value_11 < 1e-9 and value_12 < 1e-9 then
		return 0, 0, self_4, value_6
	end

	local amount_2, amount_3

	if value_11 < 1e-9 then
		amount_2 = value_13 / value_12
		amount_3 = math.clamp(amount_2, 0, 1)
		amount_2 = 0
	else
		local value_14 = value_8:Dot(value_10)

		if value_12 < 1e-9 then
			value_10 = -value_14 / value_11
			amount_2 = math.clamp(value_10, 0, 1)
			amount_3 = 0
		else
			value_10 = value_8:Dot(value_9)
			local value_15 = value_11 * value_12 - value_10 * value_10

			if value_15 > 1e-9 then
				local v_2 = (value_10 * value_13 - value_14 * value_12) / value_15
				amount_2 = math.clamp(v_2, 0, 1)
			else
				amount_2 = 0
			end

			amount_3 = (value_10 * amount_2 + value_13) / value_12

			if amount_3 < 0 then
				value_13 = -value_14 / value_11
				amount_2 = math.clamp(value_13, 0, 1)
				amount_3 = 0
			elseif amount_3 > 1 then
				value_13 = (value_10 - value_14) / value_11
				amount_2 = math.clamp(value_13, 0, 1)
				amount_3 = 1
			end
		end
	end

	return amount_2, amount_3, self_4 + value_8 * amount_2, value_6 + value_9 * amount_3
end
segmentBoxLocalTable.closestPoints = closestPoints

local function bladesCrossed(self_5: vector, param_6: vector, value_16: vector, value_17: vector, value_18: vector, value_19: vector, value_20: number) --[[ Line: 101 ]]
	--[[
	Upvalues:
		[1] = segmentBoxLocalTable
	--]]
	local flag_5, flag_7, value_23, value_24 = segmentBoxLocalTable.closestPoints(value_16, value_17, value_18, value_19)

	if (value_23 - value_24).Magnitude <= value_20 * 2 then
		return true, (value_23 + value_24) / 2
	else
		local Unit = (value_17 - value_16):Cross(value_19 - value_18)

		if Unit.Magnitude < 0.0001 then
			return false, nil
		else
			local Unit_2 = Unit.Unit
			local flag_6, v_6, value_22
			flag_6, v_6, Unit, value_22 = segmentBoxLocalTable.closestPoints(self_5, param_6, value_18, value_19)
			local value_21 = (Unit - value_22):Dot(Unit_2)
			value_22 = (value_23 - value_24):Dot(Unit_2)

			if flag_5 > 0.001 and (flag_5 < 0.999 and (flag_7 > 0.001 and (flag_7 < 0.999 and (flag_6 > 0.001 and (flag_6 < 0.999 and v_6 > 0.001))))) then
				flag_6 = v_6 < 0.999
			else
				flag_6 = false
			end

			if flag_6 and value_21 * value_22 < 0 then
				return true, (value_23 + value_24) / 2
			else
				return false, nil
			end
		end
	end
end
segmentBoxLocalTable.bladesCrossed = bladesCrossed

return segmentBoxLocalTable
