-- [[ game.ReplicatedStorage.Shared.Appearance ]]
-- Decompiled with x2125.xyz
local mark = require(script.Parent.Lang).mark
local config = {
	["PARTS"] = {
		{
			["Charcoal"] = "Head",
			["Right Leg"] = nil,
			["Label"] = mark("HEAD")
		},
		{
			["Charcoal"] = "Torso",
			["Right Leg"] = nil,
			["Label"] = mark("TORSO")
		},
		{
			["Charcoal"] = "Left Arm",
			["Right Leg"] = nil,
			["Label"] = mark("LEFT ARM")
		},
		{
			["Charcoal"] = "Right Arm",
			["Right Leg"] = nil,
			["Label"] = mark("RIGHT ARM")
		},
		{
			["Charcoal"] = "Left Leg",
			["Right Leg"] = nil,
			["Label"] = mark("LEFT LEG")
		},
		{
			["Charcoal"] = "Right Leg",
			["Right Leg"] = nil,
			["Label"] = mark("RIGHT LEG")
		}
	},
	["PALETTE"] = {
		{
			["script"] = "Pale",
			["Lang"] = nil,
			["Colour"] = Color3.fromRGB(245, 222, 196)
		},
		{
			["script"] = "Fair",
			["Lang"] = nil,
			["Colour"] = Color3.fromRGB(234, 200, 160)
		},
		{
			["script"] = "Warm",
			["Lang"] = nil,
			["Colour"] = Color3.fromRGB(214, 170, 128)
		},
		{
			["script"] = "Tan",
			["Lang"] = nil,
			["Colour"] = Color3.fromRGB(180, 132, 92)
		},
		{
			["script"] = "Umber",
			["Lang"] = nil,
			["Colour"] = Color3.fromRGB(138, 94, 62)
		},
		{
			["script"] = "Deep",
			["Lang"] = nil,
			["Colour"] = Color3.fromRGB(92, 62, 44)
		},
		{
			["script"] = "Indigo",
			["Lang"] = nil,
			["Colour"] = Color3.fromRGB(38, 48, 82)
		},
		{
			["script"] = "Navy",
			["Lang"] = nil,
			["Colour"] = Color3.fromRGB(24, 30, 52)
		},
		{
			["script"] = "Black",
			["Lang"] = nil,
			["Colour"] = Color3.fromRGB(30, 30, 34)
		},
		{
			["script"] = "Charcoal",
			["Lang"] = nil,
			["Colour"] = Color3.fromRGB(44, 44, 50)
		},
		{
			["script"] = "Slate",
			["Lang"] = nil,
			["Colour"] = Color3.fromRGB(88, 96, 108)
		},
		{
			["script"] = "Ash",
			["Lang"] = nil,
			["Colour"] = Color3.fromRGB(150, 148, 144)
		},
		{
			["script"] = "Undyed",
			["Lang"] = nil,
			["Colour"] = Color3.fromRGB(206, 198, 182)
		},
		{
			["script"] = "Brown",
			["Lang"] = nil,
			["Colour"] = Color3.fromRGB(70, 52, 40)
		},
		{
			["script"] = "Ochre",
			["Lang"] = nil,
			["Colour"] = Color3.fromRGB(150, 112, 56)
		},
		{
			["script"] = "Pine",
			["Lang"] = nil,
			["Colour"] = Color3.fromRGB(46, 72, 60)
		},
		{
			["script"] = "Moss",
			["Lang"] = nil,
			["Colour"] = Color3.fromRGB(92, 104, 64)
		},
		{
			["script"] = "Crimson",
			["Lang"] = nil,
			["Colour"] = Color3.fromRGB(130, 30, 36)
		},
		{
			["script"] = "Plum",
			["Lang"] = nil,
			["Colour"] = Color3.fromRGB(74, 44, 70)
		},
		{
			["script"] = "Rust",
			["Lang"] = nil,
			["Colour"] = Color3.fromRGB(140, 70, 44)
		}
	},
	["SKIN_ORDER"] = {
		"Pale",
		"Fair",
		"Warm",
		"Tan",
		"Umber",
		"Deep",
		"Brown"
	},
	["SKIN"] = {}
}

for index, entry in config.SKIN_ORDER do
	config.SKIN[entry] = true
end

config.NEAR = 1
config.COVER = "Black"
local entryTable = {}

for index_2, Colour in config.PALETTE do
	entryTable[Colour.Name] = Colour.Colour
end

local entryState = {
	"Indigo",
	"Black",
	"Slate",
	"Brown",
	"Pine"
}

local function colour(self: string?) --[[ Line: 90 ]]
	--[[
	Upvalues:
		[1] = entryTable
	--]]
	if self then
		return entryTable[self]
	else
		return nil
	end
end
config.colour = colour

local function defaults(self_2: number) --[[ Line: 95 ]]
	--[[
	Upvalues:
		[1] = entryState
	--]]
	local v_1 = entryState[self_2 % #entryState + 1]
	return {
		["Head"] = "Fair",
		["Torso"] = v_1,
		["Left Arm"] = v_1,
		["Right Arm"] = v_1,
		["Left Leg"] = "Charcoal",
		["Right Leg"] = "Charcoal"
	}
end
config.defaults = defaults

local function clean(entityState, param: number) --[[ Line: 109 ]]
	--[[
	Upvalues:
		[1] = config
		[2] = entryTable
	--]]
	local v_2 = config.defaults(param)

	if type(entityState) == "table" then
		for index_3, part in config.PARTS do
			local flag = entityState[part.Part]

			if type(flag) ~= "string" or not entryTable[flag] then
				continue
			end

			v_2[part.Part] = flag
		end
	end

	return v_2
end
config.clean = clean

local function torsoCovered(self_3, flag_2: string?) --[[ Line: 125 ]]
	--[[
	Upvalues:
		[1] = config
	--]]
	local flag_3

	if flag_2 == nil or flag_2 == "Gi" then
		flag_3 = config.SKIN[self_3["Left Leg"]] == true and true or config.SKIN[self_3["Right Leg"]] == true
	else
		flag_3 = false
	end

	return flag_3
end
config.torsoCovered = torsoCovered

local entryData = {}

for index_4, entry_2 in config.SKIN_ORDER do
	entryData[entry_2] = index_4
end

local function blocked(entityStateTable, flag_4: string?, value: string?) --[[ Line: 136 ]]
	--[[
	Upvalues:
		[1] = entryData
		[2] = config
	--]]
	if value then
		value = entryData[value]
	end

	if value == nil or not config.torsoCovered(entityStateTable, flag_4) then
		return false
	end

	for index_5, entry_3 in { "Left Leg", "Right Leg" } do
		local value_2 = entryData[entityStateTable[entry_3]]

		if not value_2 then
			continue
		end

		local flag_5 = value_2 - value

		if math.abs(flag_5) <= config.NEAR then
			return true
		end
	end

	return false
end
config.blocked = blocked

local function covered(self_4, flag_6: string?) --[[ Line: 152 ]]
	--[[
	Upvalues:
		[1] = config
	--]]
	local Torso = table.clone(self_4)

	if config.blocked(Torso, flag_6, Torso.Torso) then
		Torso.Torso = config.COVER
	end

	return Torso
end
config.covered = covered

return config
