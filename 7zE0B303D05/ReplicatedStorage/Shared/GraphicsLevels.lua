-- [[ game.ReplicatedStorage.Shared.GraphicsLevels ]]
-- Decompiled with x2125.xyz
local mark = require(script.Parent.Lang).mark
local config = {
	["LEVELS"] = {
		"Low",
		"Medium",
		"High",
		"ExtraHigh"
	},
	["DEFAULT"] = "High",
	["NAMES"] = {
		["string"] = nil,
		["table"] = nil,
		["find"] = nil,
		["SHADOWS"] = nil,
		["Low"] = mark("LOW"),
		["Medium"] = mark("MEDIUM"),
		["High"] = mark("HIGH"),
		["ExtraHigh"] = mark("EXTRA HIGH")
	},
	["SHADOWS"] = { "Soft", "Hard", "Off" },
	["SHADOW_NAMES"] = {
		["script"] = nil,
		["Parent"] = nil,
		["Lang"] = nil,
		["Soft"] = mark("SOFT"),
		["Hard"] = mark("HARD"),
		["Off"] = mark("OFF")
	},
	["fogFor"] = function(value: number) --[[ Line: 139 ]]
		local value_2 = (value - 260) / 1040
		local value_3 = 1 - math.clamp(value_2, 0, 1)

		if value_3 <= 0 then
			return 0, 0
		end

		value_2 = 260 / math.max(value, 1)
		return value_3, math.min(value_2, 1) * 0.48 * value_3
	end,
	["SCENERY_SHADOWS_ALL"] = 600,
	["cleanShadows"] = function(flag) --[[ Line: 155 ]]
		--[[
		Upvalues:
			[1] = config
		--]]
		if type(flag) == "string" and table.find(config.SHADOWS, flag) then
			return flag
		else
			return nil
		end
	end
}
local configTable = {
	["Hard"] = nil,
	["Off"] = 1,
	["HARD"] = "Soft",
	["OFF"] = 1300,
	["SCENERY_SHADOWS_ALL"] = 0,
	["LODScale"] = 0,
	["Shadows"] = nil,
	["FogPlace"] = 1,
	["FogDensity"] = true,
	["Sway"] = true,
	["Bloom"] = 1,
	["SunRays"] = 1,
	["Snow"] = 1,
	["Rain"] = 1,
	["RainPuffs"] = 1,
	["Tornado"] = true,
	["Petals"] = 1,
	["Breath"] = true,
	["Weather"] = true,
	["WaterSpray"] = true,
	["Ripples"] = 1,
	["LOD"] = {}
}
local configState = {
	["string"] = nil,
	["table"] = nil,
	["find"] = nil,
	["SHADOWS"] = nil,
	["Low"] = {
		["Hard"] = nil,
		["OFF"] = 260,
		["HARD"] = "Off",
		["Shadows"] = 0,
		["FogPlace"] = 0,
		["FogDensity"] = false,
		["Sway"] = false,
		["Bloom"] = 0.15,
		["SunRays"] = 0.2,
		["Snow"] = 0,
		["Rain"] = 0.25,
		["RainPuffs"] = 0.3333333333333333,
		["Tornado"] = false,
		["Breath"] = false,
		["Weather"] = false,
		["WaterSpray"] = false,
		["Ripples"] = 0.5,
		["LOD"] = {
			[68] = 70,
			[70] = 70,
			[71] = 70,
			[72] = 50,
			[74] = 0,
			["RainPuffs"] = 0,
			[75] = 260,
			[76] = 260
		}
	},
	["Medium"] = {
		["Hard"] = nil,
		["Shadows"] = 150,
		["FogPlace"] = 0.5,
		["Bloom"] = 0.5,
		["SunRays"] = 0.6,
		["Snow"] = 0.6,
		["Rain"] = 0.6,
		["RainPuffs"] = 0.6666666666666666,
		["WaterSpray"] = false,
		["LOD"] = {
			[68] = 200,
			[70] = 450,
			[71] = 180,
			[72] = 150,
			[74] = 140,
			["RainPuffs"] = 200
		}
	},
	["High"] = {},
	["ExtraHigh"] = {
		["Off"] = 1.5
	}
}
config.PROFILES = configState

local function clean(self) --[[ Line: 270 ]]
	--[[
	Upvalues:
		[1] = config
	--]]
	if type(self) == "string" and table.find(config.LEVELS, self) then
		return self
	else
		return config.DEFAULT
	end
end
config.clean = clean

local entry = {}

local function profile(self_2) --[[ Line: 277 ]]
	--[[
	Upvalues:
		[1] = config
		[2] = entry
		[3] = configTable
	--]]
	local v_1 = config.clean(self_2)
	local flag_2 = entry[v_1]

	if flag_2 == nil then
		flag_2 = table.clone(configTable)

		for index, entry_2 in config.PROFILES[v_1] do
			flag_2[index] = entry_2
		end

		entry[v_1] = flag_2
	end

	return flag_2
end
config.profile = profile

return config
