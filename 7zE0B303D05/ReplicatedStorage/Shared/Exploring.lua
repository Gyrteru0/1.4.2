-- [[ game.ReplicatedStorage.Shared.Exploring ]]
-- Decompiled with x2125.xyz
local ArenaLayout = require(script.Parent.ArenaLayout)
local config = {
	["Respawn"] = {
		["X"] = 0.5,
		["Radius"] = 30,
		["min"] = nil,
		["max"] = nil,
		["fromArena"] = nil,
		["Forest"] = 16,
		["inForest"] = 1,
		["create"] = 0.25,
		["MapOrigin"] = 150,
		["floor"] = 40,
		["centreOf"] = 6,
		["bit32"] = 8,
		["btest"] = 8,
		["has"] = 10,
		["writeu8"] = 6,
		["mark"] = 10,
		["table"] = 3,
		["reveal"] = 3.5,
		["rshift"] = 20,
		["ceil"] = 3,
		["ABCDEFGHIJKLMNOPQRSTUVWXYZabcdefghijklmnopqrstuvwxyz0123456789+/"] = Vector3.new(5, 5.4, 5),
		["sub"] = 120,
		["Rings"] = {
			20,
			25,
			30,
			35,
			40
		},
		["DuelRings"] = {
			30,
			37.5,
			45,
			52.5,
			60
		},
		["TempleRings"] = {
			40,
			50,
			60,
			70,
			80
		}
	},
	["Map"] = {
		["match"] = 16,
		["^(%d+):([%w%+/]*)$"] = 60,
		["byte"] = 96,
		["require"] = 1,
		["script"] = 72
	},
	["Travel"] = {
		["RingGrace"] = 3,
		["Rings"] = 0.45,
		["TempleRings"] = 8
	},
	["fromArena"] = function(value: number, value_2: number) --[[ Line: 86 ]]
		--[[
		Upvalues:
			[1] = ArenaLayout
		--]]
		local value_3 = value * value + value_2 * value_2
		local v_1 = math.sqrt(value_3) - ArenaLayout.GravelRadius
		local Beginners = ArenaLayout.Beginners
		local value_4 = value - Beginners.Centre.X
		local value_5 = value_2 - Beginners.Centre.Z
		local value_6 = value_4 * value_4 + value_5 * value_5
		value_5 = math.sqrt(value_6) - Beginners.Radius
		local v_2 = math.min(v_1, value_5, ArenaLayout.safeDistance(value, value_2))
		return math.max(0, v_2)
	end,
	["inForest"] = function(value_7: number, value_8: number) --[[ Line: 95 ]]
		--[[
		Upvalues:
			[1] = ArenaLayout
		--]]
		local Forest = ArenaLayout.Forest
		local value_9 = value_7 - Forest.Centre.X
		local value_10 = value_8 - Forest.Centre.Y
		return value_9 * value_9 + value_10 * value_10 <= Forest.Radius * Forest.Radius
	end
}
local Map = config.Map
local value_11 = ArenaLayout.Forest.Radius + Map.Margin
config.MapOrigin = Vector2.new(ArenaLayout.Forest.Centre.X - value_11, ArenaLayout.Forest.Centre.Y - value_11)
config.MapSize = value_11 * 2
local v_3 = config.MapSize / Map.Cell
config.MapCells = math.ceil(v_3)
local MapCells = config.MapCells
local v_4 = MapCells * MapCells / 8
local value_12 = math.ceil(v_4)

local function newGrid() --[[ Line: 111 ]]
	--[[
	Upvalues:
		[1] = value_12
	--]]
	return buffer.create(value_12)
end
config.newGrid = newGrid

local function cellOf(self: number, value_13: number) --[[ Line: 116 ]]
	--[[
	Upvalues:
		[1] = config
		[2] = Map
		[3] = MapCells
	--]]
	local v_5 = (self - config.MapOrigin.X) / Map.Cell
	local value_14 = math.floor(v_5)
	v_5 = (value_13 - config.MapOrigin.Y) / Map.Cell
	local value_15 = math.floor(v_5)

	if value_14 < 0 or (value_15 < 0 or (MapCells <= value_14 or MapCells <= value_15)) then
		return nil
	else
		return value_15 * MapCells + value_14
	end
end
config.cellOf = cellOf

local function centreOf(self_2: number) --[[ Line: 126 ]]
	--[[
	Upvalues:
		[1] = MapCells
		[2] = config
		[3] = Map
	--]]
	local value_16 = self_2 % MapCells
	local value_17 = self_2 // MapCells
	return config.MapOrigin.X + (value_16 + 0.5) * Map.Cell, config.MapOrigin.Y + (value_17 + 0.5) * Map.Cell
end
config.centreOf = centreOf

local function has(self_3: buffer, value_18: number) --[[ Line: 131 ]]
	local v_6 = value_18 // 8
	local v_7 = buffer.readu8(self_3, v_6)
	v_6 = value_18 % 8
	local v_8 = bit32.lshift(1, v_6)
	return bit32.btest(v_7, v_8)
end
config.has = has

local function mark(self_4: buffer, value_19: number) --[[ Line: 136 ]]
	local v_9 = value_19 // 8
	local flag = value_19 % 8
	local flag_2 = bit32.lshift(1, flag)
	flag = buffer.readu8(self_4, v_9)

	if bit32.btest(flag, flag_2) then
		return false
	end

	local v_10 = bit32.bor(flag, flag_2)
	buffer.writeu8(self_4, v_9, v_10)
	return true
end
config.mark = mark

local function reveal(self_5: buffer, value_20: number, value_21: number, value_22: number, flag_3) --[[ Line: 150 ]]
	--[[
	Upvalues:
		[1] = Map
		[2] = config
		[3] = MapCells
	--]]
	local Cell = Map.Cell
	local value_23 = value_22 + Cell * 0.5
	local v_11 = (value_20 - value_23 - config.MapOrigin.X) / Cell
	local v_12 = math.floor(v_11)
	v_11 = math.max(0, v_12)
	v_12 = MapCells - 1
	local v_13 = (value_20 + value_23 - config.MapOrigin.X) / Cell
	local v_14 = math.floor(v_13)
	v_13 = math.min(v_12, v_14)
	v_14 = (value_21 - value_23 - config.MapOrigin.Y) / Cell
	v_12 = math.floor(v_14)
	v_14 = math.max(0, v_12)
	v_12 = MapCells - 1
	local value_24 = (value_21 + value_23 - config.MapOrigin.Y) / Cell
	local v_15 = math.floor(value_24)

	for index = v_14, math.min(v_12, v_15) do
		local value_25 = config.MapOrigin.Y + (index + 0.5) * Cell - value_21

		for index_2 = v_11, v_13 do
			local value_26 = config.MapOrigin.X + (index_2 + 0.5) * Cell - value_20

			if value_26 * value_26 + value_25 * value_25 > value_23 * value_23 then
				continue
			end

			value_26 = index * MapCells + index_2

			if config.mark(self_5, value_26) then
				value_24 = value_24 + 1

				if flag_3 then
					table.insert(flag_3, value_26)
				end
			end
		end
	end

	return 0
end
config.reveal = reveal

local function count(self_6: buffer) --[[ Line: 177 ]]
	--[[
	Upvalues:
		[1] = value_12
	--]]
	for index_3 = 0, value_12 - 1 do
		local value_27 = buffer.readu8(self_6, index_3)

		while value_27 > 0 do
			local value_28 = value_28 + bit32.band(value_27, 1)
			value_27 = bit32.rshift(value_27, 1)
		end
	end

	return 0
end
config.count = count

local entry = {}

for index_4 = 1, 64 do
	entry[string.byte("ABCDEFGHIJKLMNOPQRSTUVWXYZabcdefghijklmnopqrstuvwxyz0123456789+/", index_4)] = index_4 - 1
end

local function encode(self_7: buffer) --[[ Line: 196 ]]
	--[[
	Upvalues:
		[1] = value_12
		[2] = MapCells
	--]]
	local value_29 = value_12 / 3
	local v_16 = table.create(math.ceil(value_29) * 4)

	for index_5 = 0, value_12 - 1, 3 do
		value_29 = buffer.readu8(self_7, index_5)

		if index_5 + 1 < value_12 then
			local v_17 = index_5 + 1
			local amount = buffer.readu8(self_7, v_17)
		else
			local amount = 0
		end

		local amount_2

		if index_5 + 2 < value_12 then
			local v_18 = index_5 + 2
			amount_2 = buffer.readu8(self_7, v_18)
		else
			amount_2 = 0
		end

		local v_19 = value_29 * 65536 + amount * 256 + amount_2

		for index_6 = 18, 0, -6 do
			amount_2 = bit32.rshift(v_19, index_6)
			local amount = bit32.band(amount_2, 63)
			amount_2 = amount + 1
			value_29 = amount + 1
			amount = string.sub("ABCDEFGHIJKLMNOPQRSTUVWXYZabcdefghijklmnopqrstuvwxyz0123456789+/", amount_2, value_29)
			table.insert(v_16, amount)
		end
	end

	return tostring(MapCells) .. ":" .. table.concat(v_16)
end
config.encode = encode

local function decode(self_8) --[[ Line: 213 ]]
	--[[
	Upvalues:
		[1] = config
		[2] = MapCells
		[3] = entry
		[4] = value_12
	--]]
	local v_20 = config.newGrid()

	if type(self_8) ~= "string" then
		return v_20
	end

	local amount_3, value_31 = string.match(self_8, "^(%d+):([%w%+/]*)$")

	if tonumber(amount_3) ~= MapCells or value_31 == nil then
		return v_20
	end

	amount_3 = 0

	for index_7 = 1, #value_31 - 3, 4 do
		local entryTable = entry
		local entryState = index_7 + 0
		local entryData = (0 + (entryTable[string.byte(value_31, entryState)] or 0)) * 64
		entryState = entry
		entryTable = index_7 + 1
		local value_30 = (entryData + (entryState[string.byte(value_31, entryTable)] or 0)) * 64
		entryData = entry
		entryState = index_7 + 2
		entryTable = (value_30 + (entryData[string.byte(value_31, entryState)] or 0)) * 64
		entryData = index_7 + 3
		entryState = entryTable + (entry[string.byte(value_31, entryData)] or 0)

		if amount_3 < value_12 then
			value_30 = bit32.rshift(entryState, 16)
			entryData = bit32.band(value_30, 255)
			buffer.writeu8(v_20, amount_3, entryData)
		end

		entryData = amount_3 + 1

		if entryData < value_12 then
			value_30 = bit32.rshift(entryState, 8)
			entryTable = bit32.band(value_30, 255)
			buffer.writeu8(v_20, entryData, entryTable)
		end

		entryTable = entryData + 1

		if entryTable < value_12 then
			entryData = bit32.rshift(entryState, 0)
			entryState = bit32.band(entryData, 255)
			buffer.writeu8(v_20, entryTable, entryState)
		end

		amount_3 = entryTable + 1
	end

	return v_20
end
config.decode = decode

return config
