-- [[ game.ReplicatedStorage.Shared.RuinsLayout ]]
-- Decompiled with x2125.xyz
local RunService = game:GetService("RunService")
local config = {
	["Live"] = false,
	["InStudio"] = false,
	["built"] = function() --[[ Line: 40 ]]
		--[[
		Upvalues:
			[1] = config
			[2] = RunService
		--]]
		local flag = not config.Live and config.InStudio

		if flag then
			flag = RunService:IsStudio()
		end

		return flag
	end,
	["Colors"] = {
		["BendLength"] = nil,
		["math"] = nil,
		["sin"] = nil,
		["riverX"] = nil,
		["Half"] = nil,
		["Depth"] = nil,
		["Land"] = nil,
		["Dirt"] = Color3.fromRGB(56, 46, 38),
		["Mud"] = Color3.fromRGB(42, 37, 33),
		["Rock"] = Color3.fromRGB(78, 79, 78),
		["Snow"] = Color3.fromRGB(238, 239, 241),
		["Water"] = Color3.fromRGB(30, 52, 58),
		["Wood"] = Color3.fromRGB(66, 50, 38),
		["WoodDark"] = Color3.fromRGB(46, 36, 29)
	}
}
local configTable = {
	["From"] = 340,
	["Y"] = 336,
	["X"] = 1320,
	["inRiver"] = 1320,
	["Bounds"] = -0.5,
	["nearWallX"] = -44,
	["RunService"] = nil,
	["Seam"] = {
		["Dirt"] = 90,
		["Rock"] = nil,
		["Snow"] = nil,
		["Water"] = 7,
		["Radius"] = { 5, 12 },
		["Rise"] = { 0.15, 0.45 }
	}
}
config.Land = configTable
local configState = {
	["PlateEdge"] = 385,
	["Seam"] = 18,
	["Radius"] = 260,
	["inRiver"] = 26,
	["Step"] = 16,
	["Within"] = -4,
	["Y"] = -1320,
	["X"] = 1320,
	["Reflectance"] = 8,
	["WaveSpeed"] = nil,
	["Half"] = nil,
	["BankRocks"] = {
		["Dirt"] = 90,
		["Rock"] = nil,
		["Water"] = 13,
		["Spacing"] = 700,
		["Clear"] = 24,
		["Radius"] = { 2.5, 6 }
	},
	["Water"] = {
		["Width"] = 0.35,
		["Thickness"] = 0.25,
		["PostEvery"] = 0.06,
		["Piers"] = 6
	}
}
config.River = configState

local function riverX(self: number) --[[ Line: 94 ]]
	--[[
	Upvalues:
		[1] = config
	--]]
	local River = config.River
	local value = self / River.BendLength
	return River.Middle + River.Bend * math.sin(value)
end
config.riverX = riverX

local function channel() --[[ Line: 100 ]]
	--[[
	Upvalues:
		[1] = config
	--]]
	local River_2 = config.River
	local value_2 = (River_2.Half ^ 2 + River_2.Depth ^ 2) / (2 * River_2.Depth)
	return value_2, config.Land.Top - River_2.Depth + value_2
end
config.channel = channel

local function halfAt(self_2: number) --[[ Line: 107 ]]
	--[[
	Upvalues:
		[1] = config
	--]]
	local value_3, value_5 = config.channel()
	local value_4 = value_5 - self_2

	if value_3 <= value_4 or config.Land.Top < self_2 then
		return 0
	end

	value_5 = value_3 * value_3 - value_4 * value_4
	return math.sqrt(value_5)
end
config.halfAt = halfAt

local function inRiver(self_3: vector) --[[ Line: 118 ]]
	--[[
	Upvalues:
		[1] = config
	--]]
	local River_3 = config.River

	if self_3.Z < River_3.From or (self_3.Z > River_3.To or self_3.Y > River_3.WaterTop + 1.5) then
		return false
	end

	local v_1 = self_3.X - config.riverX(self_3.Z)
	return math.abs(v_1) < config.halfAt(River_3.WaterTop) + 1
end
config.inRiver = inRiver

config.Path = {
	["inRiver"] = 6,
	["Outcrops"] = 171,
	["ClearHalf"] = 346,
	["Mountain"] = 3.4,
	["Water"] = 71,
	[91] = nil,
	[92] = 20,
	["Lanterns"] = {
		[95] = 176,
		[97] = 9
	}
}
config.Bridge = {
	[101] = 0,
	["Y"] = 348,
	["X"] = 422,
	[105] = 10,
	["Snow"] = 3,
	[108] = -0.4,
	[110] = 0.8,
	[112] = 16,
	[113] = 4.625,
	[115] = 3.2,
	[117] = nil,
	[91] = nil,
	["Piers"] = { 372, 398 },
	["Lanterns"] = {
		[95] = 3,
		[97] = 7.5
	}
}
local configData = {
	["Y"] = 450,
	["X"] = 760,
	["inRiver"] = 320,
	[125] = nil,
	[126] = nil,
	[127] = nil,
	["Mounds"] = {
		{
			[129] = 520,
			[101] = -180,
			["Rock"] = 34,
			[133] = 5
		},
		{
			[129] = 640,
			[101] = 90,
			["Rock"] = 46,
			[133] = 7
		},
		{
			[129] = 720,
			[101] = -60,
			["Rock"] = 28,
			[133] = 4
		},
		{
			[129] = 560,
			[101] = 230,
			["Rock"] = 30,
			[133] = 5
		}
	},
	["Dips"] = {
		{
			[129] = 600,
			[101] = -40,
			["Rock"] = 26,
			[133] = 3
		},
		{
			[129] = 500,
			[101] = 120,
			["Rock"] = 22,
			[133] = 2.5
		}
	},
	["SnowPatches"] = {
		["Dirt"] = 14,
		["Rock"] = nil,
		["Snow"] = nil,
		["Water"] = 29,
		["Radius"] = { 10, 22 },
		["Rise"] = { 0.4, 1.2 }
	}
}
config.Ruins = configData
config.Bounds = {
	["inRiver"] = 430,
	[162] = 9,
	[163] = 40
}

local function nearWallX(self_4: number) --[[ Line: 192 ]]
	--[[
	Upvalues:
		[1] = config
	--]]
	return config.riverX(self_4) - config.halfAt(config.River.WaterTop) + config.Bounds.NearOut
end
config.nearWallX = nearWallX

local config_2 = {
	[169] = 830,
	[171] = 210,
	["Bounds"] = 210,
	[173] = 110,
	[175] = 3,
	[176] = nil,
	[177] = nil,
	[178] = 520,
	[179] = 5,
	["Outcrops"] = {
		["Dirt"] = 46,
		["Rock"] = nil,
		["Water"] = 19,
		["Spacing"] = 900,
		["Radius"] = { 9, 24 }
	},
	["Ledge"] = {
		["Y"] = 905,
		["X"] = 968,
		["inRiver"] = 38,
		[133] = 90
	}
}
config.Mountain = config_2
config.TreesUpTo = 330
return config
