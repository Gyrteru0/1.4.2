-- [[ game.ReplicatedStorage.Shared.Slicer ]]
-- Decompiled with x2125.xyz
local melonFacesTable = {}

local function sortAround(collection, X: vector) --[[ Line: 30 ]]
	for index, collection_2 in collection do
		local value = value + collection_2
	end

	local value_2 = Vector3.new(0, 0, 0) / #collection
	local Unit = X:Cross(math.abs(X.X) < 0.9 and Vector3.new(1, 0, 0) or Vector3.new(0, 1, 0)).Unit
	local capturedVar_u_1 = X:Cross(Unit)
	local v_2 = table.clone(collection)
	table.sort(v_2, function(value_3, value_4) --[[ Line: 40 ]]
		--[[
		Upvalues:
			[1] = value_2
			[2] = capturedVar_u_1
			[3] = Unit
		--]]
		local v_3 = value_3 - value_2
		local v_4 = value_4 - value_2
		local v_5 = v_3:Dot(capturedVar_u_1)
		local v_6 = v_3:Dot(Unit)
		v_3 = math.atan2(v_5, v_6)
		v_6 = v_4:Dot(capturedVar_u_1)
		v_5 = v_4:Dot(Unit)
		return v_3 < math.atan2(v_6, v_5)
	end)
	return v_2
end

local function boxFaces(value_5: vector) --[[ Line: 48 ]]
	--[[
	Upvalues:
		[1] = sortAround
	--]]
	local X_2 = value_5 / 2
	local v_7 = {}

	for index_2, entry in { Vector3.new(1, 0, 0), Vector3.new(0, 1, 0), Vector3.new(0, 0, 1) } do
		for index_3, entry_2 in { 1, -1 } do
			local v_8 = entry * entry_2
			local v_9 = {}

			for index_4, entry_3 in { -1, 1 } do
				for index_5, entry_4 in { -1, 1 } do
					local v_10, v_11, v_12

					if entry == Vector3.new(1, 0, 0) then
						v_10 = entry_2 * X_2.X
						v_11 = entry_3 * X_2.Y
						v_12 = entry_4 * X_2.Z
						local v_15 = Vector3.new(v_10, v_11, v_12)
					else
						if entry == Vector3.new(0, 1, 0) then
							v_12 = entry_3 * X_2.X
							v_11 = entry_2 * X_2.Y
							v_10 = entry_4 * X_2.Z
						else
							v_12 = entry_3 * X_2.X
							v_11 = entry_4 * X_2.Y
							v_10 = entry_2 * X_2.Z
						end

						local v_15 = Vector3.new(v_12, v_11, v_10)
					end

					table.insert(v_9, v_15)
				end
			end

			local v_15 = {
				["Z"] = nil,
				["Vector3"] = nil,
				["new"] = false,
				["Points"] = sortAround(v_9, v_8),
				["Normal"] = v_8
			}
			table.insert(v_7, v_15)
		end
	end

	return v_7
end

local function clip(entityState, value_6: vector, param: vector, flag: boolean) --[[ Line: 76 ]]
	local value_7 = #entityState
	local v_16 = {}
	local v_17 = {}

	for index_6 = 1, value_7 do
		local value_8 = entityState[index_6]
		local value_9 = entityState[index_6 % value_7 + 1]
		local value_10 = (value_8 - value_6):Dot(param)
		local value_11 = (value_9 - value_6):Dot(param)

		if not flag then
			value_10 = -value_10
			value_11 = -value_11
		end

		if value_10 >= 0 then
			table.insert(v_16, value_8)
		end

		if value_10 >= 0 == (value_11 >= 0) then
			continue
		end

		local v_18 = value_8:Lerp(value_9, value_10 / (value_10 - value_11))
		table.insert(v_16, v_18)
		table.insert(v_17, v_18)
	end

	return v_16, v_17
end

local function piece(collection_3, param_2: vector, param_3: vector, flag_2: boolean) --[[ Line: 97 ]]
	--[[
	Upvalues:
		[1] = clip
		[2] = sortAround
	--]]
	local v_19 = {}
	local collectionTable = {}
	local stateTableState

	for index_7, collection_4 in collection_3 do
		local flag_3
		flag_3, stateTableState = clip(collection_4.Points, param_2, param_3, flag_2)
		local state_table

		if #flag_3 >= 3 then
			state_table = {
				nil,
				["Dot"] = nil,
				["math"] = false,
				["X"] = nil,
				["Points"] = flag_3,
				["Normal"] = collection_4.Normal,
				["Color"] = collection_4.Color
			}
			table.insert(v_19, state_table)
		end

		for index_8, collection_5 in stateTableState do
			for index_9, collection_6 in collectionTable do
				if (collection_5 - collection_6).Magnitude >= 0.0001 then
					continue
				end

				state_table = true
				break
			end

			if false then
				continue
			end

			table.insert(collectionTable, collection_5)
		end
	end

	if #collectionTable >= 3 then
		if flag_2 then
			param_3 = -param_3
		end

		stateTableState = {
			nil,
			["Dot"] = nil,
			["math"] = true,
			["Points"] = sortAround(collectionTable, param_3),
			["Normal"] = param_3
		}
		table.insert(v_19, stateTableState)
	end

	return v_19
end

local function sliceBox(self: vector, param_4: vector, Unit_2: vector) --[[ Line: 127 ]]
	--[[
	Upvalues:
		[1] = boxFaces
		[2] = piece
	--]]
	local v_20 = boxFaces(self)
	local Unit_3 = Unit_2.Unit
	return piece(v_20, param_4, Unit_3, true), piece(v_20, param_4, Unit_3, false)
end
melonFacesTable.sliceBox = sliceBox

local function polygon(collectionState) --[[ Line: 139 ]]
	--[[
	Upvalues:
		[1] = sortAround
	--]]
	local Unit_4 = Vector3.new(0, 0, 0)

	for index_10, collection_7 in collectionState do
		Unit_4 = Unit_4 + collection_7
	end

	local flag_4 = Unit_4 / #collectionState
	Unit_4 = (collectionState[2] - collectionState[1]):Cross(collectionState[3] - collectionState[1]).Unit

	if Unit_4:Dot(flag_4) < 0 then
		local v_21 = -Unit_4
	end

	return {
		["X"] = nil,
		["abs"] = nil,
		["Cross"] = false,
		["Points"] = sortAround(collectionState, Unit_4),
		["Normal"] = Unit_4
	}
end

local flagTable = nil

local function getHeadFaces() --[[ Line: 154 ]]
	--[[
	Upvalues:
		[1] = flagTable
		[2] = polygon
	--]]
	if flagTable then
		return flagTable
	end

	local entryTable = {}
	local value_12, v_22

	for index_11, entryState in {
		{ -0.6, 0.39999999999999997 },
		{ -0.39999999999999997, 0.6 },
		{ 0.39999999999999997, 0.6 },
		{ 0.6, 0.39999999999999997 }
	} do
		entryTable[index_11] = {}

		for index_12 = 1, 16 do
			value_12 = (index_12 - 0.5) / 16 * math.pi * 2
			local v_23 = math.cos(value_12) * entryState[2]
			v_22 = math.sin(value_12) * entryState[2]
			local vector3 = Vector3.new(v_23, entryState[1], v_22)
			table.insert(entryTable[index_11], vector3)
		end
	end

	local v_24 = { polygon(entryTable[1]), (polygon(entryTable[4])) }

	for index_13 = 1, 3 do
		for index_14 = 1, 16 do
			value_12 = index_14 % 16 + 1
			v_22 = polygon({
				entryTable[index_13][index_14],
				entryTable[index_13][value_12],
				entryTable[index_13 + 1][value_12],
				entryTable[index_13 + 1][index_14]
			})
			table.insert(v_24, v_22)
		end
	end

	flagTable = v_24
	return v_24
end

local function sliceHead(self_2: vector, Unit_5: vector) --[[ Line: 183 ]]
	--[[
	Upvalues:
		[1] = getHeadFaces
		[2] = piece
	--]]
	local v_25 = getHeadFaces()
	local Unit_6 = Unit_5.Unit
	return piece(v_25, self_2, Unit_6, true), piece(v_25, self_2, Unit_6, false)
end
melonFacesTable.sliceHead = sliceHead

local entryData = {}

local function melonFaces(self_3: vector, param_5: userdata, param_6: userdata) --[[ Line: 197 ]]
	--[[
	Upvalues:
		[1] = entryData
		[2] = polygon
	--]]
	local v_26 = tostring(self_3) .. tostring(param_5) .. tostring(param_6)
	local flag_5 = entryData[v_26]

	if flag_5 then
		return flag_5
	end

	local X_3 = self_3 / 2
	local entry_5 = {}
	local v_27, param_7

	for index_15 = 0, 9 do
		local value_13 = index_15 / 9 * math.pi
		local v_30 = {}

		for index_16 = 1, 18 do
			local value_14 = (index_16 - 0.5) / 18 * math.pi * 2
			local v_29 = X_3.X * math.cos(value_13)
			v_27 = X_3.Y * math.sin(value_13) * math.cos(value_14)
			param_7 = X_3.Z * math.sin(value_13) * math.sin(value_14)
			v_30[index_16] = Vector3.new(v_29, v_27, param_7)
		end

		entry_5[index_15] = v_30
	end

	local v_30 = {}

	for index_17 = 0, 8 do
		for index_18 = 1, 18 do
			X_3 = index_18 % 18 + 1

			if index_18 % 3 == 0 then
				param_7 = param_6
			else
				param_7 = param_5
			end

			if index_17 == 0 then
				v_27 = { entry_5[0][1], entry_5[1][index_18], entry_5[1][X_3] }
			elseif index_17 == 8 then
				v_27 = { entry_5[index_17][index_18], entry_5[index_17][X_3], entry_5[9][1] }
			else
				v_27 = {
					entry_5[index_17][index_18],
					entry_5[index_17][X_3],
					entry_5[index_17 + 1][X_3],
					entry_5[index_17 + 1][index_18]
				}
			end

			X_3 = polygon(v_27)
			X_3.Color = param_7
			table.insert(v_30, X_3)
		end
	end

	entryData[v_26] = v_30
	return v_30
end
melonFacesTable.melonFaces = melonFaces

local function dressMelonCap(collection_8, color: userdata, param_8: userdata, param_9: userdata) --[[ Line: 239 ]]
	for index_19, collection_9 in collection_8 do
		if not collection_9.Cap then
			continue
		end

		local v_34 = collection_9
	end

	if nil == nil then
		return
	else
		v_34.Color = color
		local position = Vector3.new(0, 0, 0)

		for index_20, entry_6 in v_34.Points do
			position = position + entry_6
		end

		local value_15 = position / #v_34.Points
		local v_32 = {}
		local Unit_7

		for index_21, entry_7 in v_34.Points do
			Unit_7 = value_15 + (entry_7 - value_15) * 0.84 + position * 0.006
			table.insert(v_32, Unit_7)
		end

		table.insert(collection_8, {
			["atan2"] = nil,
			["X"] = nil,
			false,
			["Dot"] = nil,
			["Points"] = v_32,
			["Normal"] = v_34.Normal,
			["Color"] = param_8
		})

		for index_22, entry_8 in v_34.Points do
			local value_16 = math.min(value_16, (entry_8 - value_15).Magnitude)
		end

		if (1 / 0) >= 0.25 then
			Unit_7 = v_34.Points[1] - value_15

			if Unit_7.Magnitude > 0.0001 then
				local v_34 = Unit_7.Unit
			else
				local v_34 = position:Cross(Vector3.new(0, 1, 0)).Unit
			end

			Unit_7 = position:Cross(v_34)

			for index_23 = 1, 7 do
				local value_17 = (index_23 + index_23 % 2 * 0.3) / 7 * math.pi * 2
				local value_18 = value_15 + (v_34 * math.cos(value_17) + Unit_7 * math.sin(value_17)) * value_16 * (index_23 % 3 * 0.12 / 2 + 0.42) + position * 0.012
				local value_19 = value_17 + 1.2
				local value_20 = v_34 * math.cos(value_19)
				value_19 = value_17 + 1.2
				value_17 = value_20 + Unit_7 * math.sin(value_19)
				value_20 = position:Cross(value_17)
				value_19 = value_17 * 0.045
				value_17 = value_20 * 0.03
				local config = {
					["atan2"] = nil,
					["X"] = nil,
					false,
					["Dot"] = nil,
					["Points"] = {
						value_18 - value_19 - value_17,
						value_18 + value_19 - value_17,
						value_18 + value_19 + value_17,
						value_18 - value_19 + value_17
					},
					["Normal"] = position,
					["Color"] = param_9
				}
				table.insert(collection_8, config)
			end
		end
	end
end

local function sliceMelon(self_4: vector, param_10: vector, Unit_8: vector, Stripe) --[[ Line: 286 ]]
	--[[
	Upvalues:
		[1] = melonFacesTable
		[2] = piece
		[3] = dressMelonCap
	--]]
	local v_35 = melonFacesTable.melonFaces(self_4, Stripe.Rind, Stripe.Stripe)
	local Unit_9 = Unit_8.Unit
	local v_36 = piece(v_35, param_10, Unit_9, true)
	local v_37 = piece(v_35, param_10, Unit_9, false)
	dressMelonCap(v_36, Stripe.Inner, Stripe.Flesh, Stripe.Seed)
	dressMelonCap(v_37, Stripe.Inner, Stripe.Flesh, Stripe.Seed)
	return v_36, v_37
end
melonFacesTable.sliceMelon = sliceMelon

local function bounds(self_5) --[[ Line: 296 ]]
	local value_21 = Vector3.new(1, 1, 1) * (1 / 0)
	local value_22 = Vector3.new(-1, -1, -1) * (1 / 0)

	for index_24, collection_10 in self_5 do
		for index_25, entry_9 in collection_10.Points do
			value_21 = value_21:Min(entry_9)
			value_22 = value_22:Max(entry_9)
		end
	end

	return (value_21 + value_22) / 2, value_22 - value_21
end
melonFacesTable.bounds = bounds

return melonFacesTable
