-- [[ game.StarterPlayer.StarterPlayerScripts.Client.SnowflakePicture ]]
-- Decompiled with x2125.xyz
local AssetService = game:GetService("AssetService")
local collection = {
	{
		["buffer"] = nil,
		["Branches"] = {
			{ 0.42, 10 },
			{ 0.68, 7 }
		}
	},
	{
		["buffer"] = nil,
		["Branches"] = {
			{ 0.32, 7 },
			{ 0.55, 9 },
			{ 0.78, 5 }
		}
	},
	{
		["buffer"] = nil,
		["Width"] = 3.4,
		["Branches"] = {
			{ 0.55, 12 }
		}
	}
}
local imagesTable = {
	["VARIANTS"] = #collection
}
local flag = nil
local flag_2 = false

local function distance(value: number, value_2: number, value_3: number, value_4: number, value_5: number, value_6: number) --[[ Line: 46 ]]
	local value_7 = value_5 - value_3
	local value_8 = value_6 - value_4
	local value_9 = (value - value_3) * value_7 + (value_2 - value_4) * value_8
	local value_10 = value_7 * value_7 + value_8 * value_8
	local value_11 = value_9 / math.max(value_10, 1e-6)
	value_10 = math.clamp(value_11, 0, 1)
	value_11 = value_3 + value_7 * value_10 - value
	value_7 = value_4 + value_8 * value_10 - value_2
	value_10 = value_11 * value_11 + value_7 * value_7
	return math.sqrt(value_10)
end

local function draw(Branches) --[[ Line: 54 ]]
	--[[
	Upvalues:
		[1] = AssetService
	--]]
	local Width = Branches.Width or 2.6
	local collectionTable = {}
	local value_12, value_13, value_14, valueTable, value_16, value_17

	for index = 0, 5 do
		value_12 = index * 60 + 90
		value_13 = math.rad(value_12)
		value_12 = math.cos(value_13)
		value_14 = -math.sin(value_13)
		valueTable = {
			31.5,
			31.5,
			31.5 + value_12 * 29,
			31.5 + value_14 * 29,
			Width / 2
		}
		table.insert(collectionTable, valueTable)

		for index_2, entry in Branches.Branches do
			local value_15 = 31.5 + value_12 * 29 * entry[1]
			value_16 = 31.5 + value_14 * 29 * entry[1]

			for index_3, entry_2 in { -1, 1 } do
				value_17 = value_13 + entry_2 * 1.0122909661567112
				local v_4 = {
					value_15,
					value_16,
					value_15 + math.cos(value_17) * entry[2],
					value_16 - math.sin(value_17) * entry[2],
					1
				}
				table.insert(collectionTable, v_4)
			end
		end

		local v_4 = index * 60 + 90 + 30
		value_16 = math.rad(v_4)
		v_4 = (index + 1) * 60 + 90 + 30
		local value_18 = math.rad(v_4)
		local v_3 = {
			31.5 + math.cos(value_16) * 5,
			31.5 - math.sin(value_16) * 5,
			31.5 + math.cos(value_18) * 5,
			31.5 - math.sin(value_18) * 5,
			0.8
		}
		table.insert(collectionTable, v_3)
	end

	local v_4 = buffer.create(16384)

	for index_4 = 0, 63 do
		for index_5 = 0, 63 do
			local value_19 = 0
			local value_22

			for index_6, collectionState in collectionTable do
				value_16 = collectionState[5] + 0.5
				valueTable = collectionState[1]
				value_14 = collectionState[2]
				value_17 = collectionState[3] - valueTable
				local value_20 = collectionState[4] - value_14
				local value_21 = (index_5 - valueTable) * value_17 + (index_4 - value_14) * value_20
				value_22 = value_17 * value_17 + value_20 * value_20
				local value_23 = value_21 / math.max(value_22, 1e-6)
				value_22 = math.clamp(value_23, 0, 1)
				value_23 = valueTable + value_17 * value_22 - index_5
				value_17 = value_14 + value_20 * value_22 - index_4
				value_22 = value_23 * value_23 + value_17 * value_17
				value_23 = value_16 - math.sqrt(value_22)
				value_22 = math.clamp(value_23, 0, 1)

				if value_19 >= value_22 then
					continue
				end

				value_19 = value_22
			end

			if value_19 <= 0 then
				continue
			end

			value_22 = (index_4 * 64 + index_5) * 4
			buffer.writeu8(v_4, value_22, 255)
			local value_23 = value_22 + 1
			buffer.writeu8(v_4, value_23, 255)
			value_23 = value_22 + 2
			buffer.writeu8(v_4, value_23, 255)
			value_23 = value_22 + 3
			value_22 = value_19 * 255 + 0.5
			value_19 = math.floor(value_22)
			buffer.writeu8(v_4, value_23, value_19)
		end
	end

	local value_23 = AssetService:CreateEditableImage({
		["NormalId"] = nil,
		["Size"] = Vector2.new(64, 64)
	})
	value_23:WritePixelsBuffer(Vector2.zero, Vector2.new(64, 64), v_4)
	return value_23
end

local function images() --[[ Line: 97 ]]
	--[[
	Upvalues:
		[1] = flag
		[2] = flag_2
		[3] = collection
		[4] = draw
	--]]
	if flag == nil and not flag_2 then
		local function v_6() --[[ Line: 99 ]]
			--[[
			Upvalues:
				[1] = collection
				[2] = draw
			--]]
			local v_5 = {}

			for index_7, collection_2 in collection do
				v_5[index_7] = draw(collection_2)
			end

			return v_5
		end

		local flag_3, v_7 = pcall(v_6)

		if flag_3 then
			flag = v_7
		else
			flag_2 = true
			warn("SnowflakePicture: couldn\'t draw the snowflakes (" .. tostring(v_7) .. "), so FALLING SNOW keeps its squares")
		end
	end

	return flag
end
imagesTable.images = images

local function card(self: number, color: userdata, param: number?) --[[ Line: 117 ]]
	--[[
	Upvalues:
		[1] = imagesTable
	--]]
	local entryTable = imagesTable.images()

	if entryTable == nil then
		return nil
	end

	local v_8 = math.floor(param or 1)
	local Snowflake = #entryTable
	local v_9 = entryTable[math.clamp(v_8, 1, Snowflake)]
	Snowflake = Instance.new("Part")
	Snowflake.Name = "Snowflake"
	Snowflake.Anchored = true
	Snowflake.CanCollide = false
	Snowflake.CanQuery = false
	Snowflake.CanTouch = false
	Snowflake.CastShadow = false
	Snowflake.Transparency = 1
	Snowflake.Size = Vector3.new(self, 0.001, self)

	for index_8, entry_3 in { Enum.NormalId.Top, Enum.NormalId.Bottom } do
		local Flake = Instance.new("Decal")
		Flake.Name = "Flake"
		Flake.Face = entry_3
		Flake.TextureContent = Content.fromObject(v_9)
		Flake.Color3 = color
		Flake.Parent = Snowflake
	end

	return Snowflake
end
imagesTable.card = card

return imagesTable
