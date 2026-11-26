-- [[ game.StarterPlayer.StarterPlayerScripts.Client.LiveFire ]]
-- Decompiled with x2125.xyz
local AssetService = game:GetService("AssetService")
local vector2 = Vector2.new(49, 64)
local floor = math.floor
local sqrt = math.sqrt
local max = math.max
local min = math.min
local entry = {}
local entryTable = {}
local entryState = {}
local random = Random.new(1934)

for index = 0, 255 do
	entry[index + 1] = index
	entryTable[index + 1] = random:NextNumber(-1, 1)
	entryState[index + 1] = random:NextNumber(-1, 1)
end

for index_2 = 256, 2, -1 do
	local v_1 = random:NextInteger(1, index_2)
	entry[index_2] = entry[v_1]
	entry[v_1] = entry[index_2]
end

for index_3 = 1, 256 do
	entry[index_3 + 256] = entry[index_3]
end

local function corner(value: number, value_2: number, value_3: number, value_4: number) --[[ Line: 76 ]]
	--[[
	Upvalues:
		[1] = entry
		[2] = entryTable
		[3] = entryState
	--]]
	local value_5 = entry[value + entry[value_2 + 1] + 1] + 1
	return entryTable[value_5] * value_3 + entryState[value_5] * value_4
end

local function noise(value_6: number, value_7: number) --[[ Line: 82 ]]
	--[[
	Upvalues:
		[1] = floor
		[2] = entry
		[3] = entryTable
		[4] = entryState
	--]]
	local amount = (value_6 + value_7) * 0.366025404
	local value_8 = floor(value_6 + amount)
	local value_9 = floor(value_7 + amount)
	amount = (value_8 + value_9) * 0.211324865
	local value_10 = value_6 - value_8 + amount
	local value_11 = value_7 - value_9 + amount
	local amount_2

	if value_11 < value_10 then
		amount = 1
		amount_2 = 0
	else
		amount = 0
		amount_2 = 1
	end

	local value_12 = value_10 - amount + 0.211324865
	local value_13 = value_11 - amount_2 + 0.211324865
	local value_14 = value_10 - 1 + 0.42264973
	local value_15 = value_11 - 1 + 0.42264973
	local value_16 = value_8 % 256
	value_8 = value_9 % 256
	local value_17 = 0.5 - value_10 * value_10 - value_11 * value_11

	if value_17 > 0 then
		local value_18 = value_17 * value_17
		value_17 = value_18 * value_18
		value_18 = entry[value_16 + entry[value_8 + 1] + 1] + 1
		value_9 = value_9 + value_17 * (entryTable[value_18] * value_10 + entryState[value_18] * value_11)
	end

	local value_18 = 0.5 - value_12 * value_12 - value_13 * value_13

	if value_18 > 0 then
		value_17 = value_18 * value_18
		value_18 = value_17 * value_17
		value_17 = entry[value_16 + amount + entry[value_8 + amount_2 + 1] + 1] + 1
		value_9 = value_9 + value_18 * (entryTable[value_17] * value_12 + entryState[value_17] * value_13)
	end

	value_18 = 0.5 - value_14 * value_14 - value_15 * value_15

	if value_18 > 0 then
		value_17 = value_18 * value_18
		value_18 = value_17 * value_17
		value_17 = entry[value_16 + 1 + entry[value_8 + 1 + 1] + 1] + 1
		value_9 = value_9 + value_18 * (entryTable[value_17] * value_14 + entryState[value_17] * value_15)
	end

	return 0 * 70
end

local function fbm(value_19: number, value_20: number) --[[ Line: 118 ]]
	--[[
	Upvalues:
		[1] = noise
	--]]
	local value_21 = noise(value_19, value_20) * 0.5
	local value_22 = value_19 * 1.6 - value_20 * 1.2
	local value_23 = value_19 * 1.2 + value_20 * 1.6
	local value_24 = value_21 + noise(value_22, value_23) * 0.25
	value_21 = value_22 * 1.6 - value_23 * 1.2
	local value_25 = value_22 * 1.2 + value_23 * 1.6
	return (value_24 + noise(value_21, value_25) * 0.125 + noise(value_21 * 1.6 - value_25 * 1.2, value_21 * 1.2 + value_25 * 1.6) * 0.0625) * 0.5 + 0.5
end

local function draw(param: buffer, value_26: number) --[[ Line: 130 ]]
	--[[
	Upvalues:
		[1] = max
		[2] = sqrt
		[3] = fbm
		[4] = min
		[5] = floor
	--]]
	local value_27 = value_26 * 3

	for index_4 = 0, 63 do
		local value_28 = (1 - (index_4 + 0.5) / 64) * 0.7382764286082057
		local value_29 = value_28 * 1.9 - 0.25
		local value_30 = max(0, value_29 + 0.25)
		local value_31 = 1.5 - (value_28 * 1.5625) ^ 4
		local value_32 = value_29 * 1.5 + 1.44

		for index_5 = 0, 48 do
			local value_33 = (index_5 + 0.5) / 49 * 0.56 + 0.22 - 0.5
			local value_34 = value_33 * value_32
			local amount_3 = value_29 * 0.75
			local value_35 = sqrt(value_34 * value_34 + amount_3 * amount_3)
			amount_3 = 0

			if value_31 > 0 and value_35 - value_30 <= 0.09921256574801246 then
				value_34 = fbm(value_33 * 1, value_29 * 1 - value_27)
				value_33 = 1 - max(0, value_35 - value_34 * value_30) ^ 1.2 * 16
				value_35 = min(1, (max(0, value_34 * value_33 * value_31)))

				if value_35 > 0 then
					value_34 = value_35 * value_35 * value_35
					amount_3 = min(1, (max(0, (value_35 * 0.45 + value_34 * 0.885 + value_34 * 0.11 * value_35 * value_35) * value_33 * (1 - value_28 * value_28 * value_28))))
				end
			end

			value_35 = floor((min(1, amount_3 * 1.275) * 0.30000000000000004 + 0.7) * 255)
			value_34 = floor(min(1, amount_3 * 1.7) * 255)
			amount_3 = (index_4 * 49 + index_5) * 4
			value_33 = value_35 + value_35 * 256 + value_35 * 65536 + value_34 * 16777216
			buffer.writeu32(param, amount_3, value_33)
		end
	end
end

local capturedVar_u_2 = {}
capturedVar_u_2.__index = capturedVar_u_2

local function new(self) --[[ Line: 177 ]]
	--[[
	Upvalues:
		[1] = AssetService
		[2] = vector2
		[3] = capturedVar_u_2
	--]]
	local collection = {}
	local v_3 = {}

	for index_6 = 1, #self do
		local function v_4() --[[ Line: 181 ]]
			--[[
			Upvalues:
				[1] = AssetService
				[2] = vector2
			--]]
			return AssetService:CreateEditableImage({
				nil,
				["Size"] = vector2
			})
		end

		local flag, v_5 = pcall(v_4)

		if not flag or v_5 == nil then
			for index_7, collection_2 in collection do
				collection_2:Destroy()
			end

			return nil
		end

		collection[index_6] = v_5
		v_3[index_6] = Content.fromObject(v_5)
	end

	local flag_2 = buffer.create(12544)

	for index_8, collection_3 in collection do
		local WritePixelsBuffer = collection_3.WritePixelsBuffer
		local zero = Vector2.zero

		if pcall(WritePixelsBuffer, collection_3, zero, vector2, flag_2) then
			continue
		end

		for index_9, collection_4 in collection do
			collection_4:Destroy()
		end

		return nil
	end

	local entryData = {}

	for index_10, collection_5 in self do
		local v_6 = collection_5 * 30
		entryData[index_10] = math.round(v_6)
		local v_7 = math.max(v_7, entryData[index_10])
	end

	local v_8 = {}

	for index_11 = 1, 0 + 1 do
		v_8[index_11] = buffer.create(12544)
	end

	local state_table = {
		["Images"] = nil,
		["Behind"] = nil,
		["Frames"] = nil,
		["Head"] = nil,
		["Time"] = nil,
		["Owed"] = 1,
		["Random"] = nil,
		["new"] = 0.03333333333333333,
		["Contents"] = v_3,
		["Size"] = vector2,
		["Images"] = collection,
		["Behind"] = entryData,
		["Frames"] = v_8,
		["Time"] = Random.new():NextNumber(0, 100)
	}
	return setmetatable(state_table, capturedVar_u_2)
end
capturedVar_u_2.new = new

local function step(self_2, value_36: number, value_37: number?) --[[ Line: 226 ]]
	--[[
	Upvalues:
		[1] = draw
		[2] = vector2
	--]]
	self_2.Time = self_2.Time + value_36 * 0.55 * (value_37 or 1)
	self_2.Owed = self_2.Owed + value_36

	if self_2.Owed >= 0.03333333333333333 then
		local value_38 = self_2.Owed - 0.03333333333333333
		self_2.Owed = math.min(value_38, 0.03333333333333333)
		value_38 = #self_2.Frames
		self_2.Head = self_2.Head % value_38 + 1
		draw(self_2.Frames[self_2.Head], self_2.Time)

		for index_12, entry_2 in self_2.Images do
			local v_9 = (self_2.Head - 1 - self_2.Behind[index_12]) % value_38 + 1
			entry_2:WritePixelsBuffer(Vector2.zero, vector2, self_2.Frames[v_9])
		end
	end
end
capturedVar_u_2.step = step

local function destroy(self_3) --[[ Line: 242 ]]
	for index_13, entry_3 in self_3.Images do
		entry_3:Destroy()
	end

	table.clear(self_3.Images)
end
capturedVar_u_2.destroy = destroy

return capturedVar_u_2
