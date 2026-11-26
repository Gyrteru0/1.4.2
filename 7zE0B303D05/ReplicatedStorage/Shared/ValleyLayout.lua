-- [[ game.ReplicatedStorage.Shared.ValleyLayout ]]
-- Decompiled with x2125.xyz
local ArenaLayout = require(script.Parent.ArenaLayout)
local config = {
	["Colors"] = {
		["Z"] = nil,
		["sqrt"] = nil,
		["toSegment"] = nil,
		["Paths"] = nil,
		["Ring"] = nil,
		["Radius"] = nil,
		["abs"] = nil,
		["Lines"] = nil,
		["min"] = nil,
		["pathDistance"] = nil,
		["Flat"] = nil,
		["EastFrom"] = nil,
		["EastTo"] = nil,
		["Zones"] = nil,
		["From"] = nil,
		["Snow"] = Color3.fromRGB(234, 238, 243),
		["SnowOn"] = Color3.fromRGB(246, 248, 251),
		["Path"] = Color3.fromRGB(172, 165, 156),
		["Ice"] = Color3.fromRGB(166, 190, 204),
		["Stubble"] = Color3.fromRGB(146, 122, 82),
		["Straw"] = Color3.fromRGB(184, 156, 104),
		["Thatch"] = Color3.fromRGB(104, 86, 66),
		["Timber"] = Color3.fromRGB(56, 42, 33),
		["Plaster"] = Color3.fromRGB(226, 222, 212),
		["Paper"] = Color3.fromRGB(240, 226, 190),
		["Foundation"] = Color3.fromRGB(112, 110, 105),
		["Bark"] = Color3.fromRGB(60, 50, 44),
		["Pine"] = Color3.fromRGB(38, 56, 44),
		["PineLight"] = Color3.fromRGB(50, 70, 54),
		["Cedar"] = Color3.fromRGB(34, 50, 42)
	},
	["Ground"] = {
		["Gardens"] = 48,
		["Pads"] = nil,
		["padShare"] = 1100,
		["Power"] = 1.2,
		["East"] = -0.05,
		["Height"] = -3,
		["Size"] = 0.07,
		["cos"] = 0.8,
		["Steps"] = {
			{
				["RingFrom"] = 185,
				["OutsideFrom"] = 12
			},
			{
				["RingFrom"] = 430,
				["OutsideFrom"] = 24
			}
		}
	},
	["Sides"] = {
		["heightAt"] = nil,
		["Block"] = nil,
		["Reach"] = 0.3,
		["Within"] = 1.3,
		["West"] = {
			{ 70, 0 },
			{ 165, 3.6 },
			{ 225, 14 },
			{ 320, 30 },
			{ 430, 44 },
			{ 560, 44 },
			{ 700, -0.05 }
		},
		["East"] = {
			{ 70, 0 },
			{ 165, 3.6 },
			{ 225, 15 },
			{ 268, 16 },
			{ 320, -0.05 }
		}
	},
	["Rolls"] = {
		["cutsDown"] = 4,
		["Fields"] = 150,
		["Reach"] = 200,
		["Vector3"] = 320
	},
	["Bumps"] = {
		["Origin"] = 0.4,
		["Y"] = 55,
		["atan2"] = 1.1,
		["table"] = 90,
		["fieldPaddies"] = 1.8,
		["Angles"] = 170,
		["PointToObjectSpace"] = 260,
		["Paddies"] = 0.35,
		["Vector2"] = 10,
		["Length"] = 0.1
	}
}
local configTable = {
	["Magnitude"] = nil,
	["keepsClear"] = 290,
	["script"] = 330,
	["Zones"] = {
		{
			["Snow"] = Vector3.new(0, 0, 214),
			["Path"] = 30,
			["Stubble"] = 24
		},
		{
			["Snow"] = Vector3.new(46, 0, 214),
			["Path"] = 50,
			["Stubble"] = 24
		},
		{
			["Snow"] = Vector3.new(90, 0, 264),
			["Path"] = 28,
			["Stubble"] = 20
		},
		{
			["Snow"] = Vector3.new(0, 0, 186),
			["Path"] = 18,
			["Stubble"] = 12
		},
		{
			["Snow"] = nil,
			["Path"] = 104,
			["Stubble"] = 30,
			["Position"] = ArenaLayout.Beginners.Centre
		},
		{
			["Snow"] = Vector3.new(-26, 0, 198),
			["Path"] = 26,
			["Stubble"] = 14
		},
		{
			["Snow"] = nil,
			["Path"] = 152,
			["Stubble"] = 30,
			["Position"] = ArenaLayout.Boss.Centre
		},
		{
			["Snow"] = nil,
			["Path"] = 16,
			["Stubble"] = 10,
			["Position"] = ArenaLayout.Torii.Position
		},
		{
			["Reach"] = Vector3.new(0, 0, -160),
			["Vector3"] = Vector3.new(0, 0, -240),
			["Path"] = 22,
			["Stubble"] = 14
		}
	}
}
config.Flat = configTable
config.Knolls = {
	{
		["Snow"] = Vector3.new(88, 0, 100),
		["Path"] = 30,
		["cutsDown"] = 8
	}
}
config.Ponds = {
	{
		["Snow"] = Vector3.new(40, 0, 122),
		["Path"] = 13,
		["Power"] = 1.1,
		["Outer"] = 12,
		["Paths"] = -0.95
	}
}
config.Paths = {
	["Sink"] = 2.2,
	["Near"] = 4,
	["SugiHeight"] = 0.07,
	["Inside"] = 0.5,
	["atan2"] = nil,
	["Sugi"] = nil,
	["Ring"] = {
		["Path"] = 62,
		[149] = 96
	},
	["Lines"] = {
		{ Vector3.new(0, 0, -62), Vector3.new(0, 0, -146) },
		{ Vector3.new(0, 0, 62), Vector3.new(0, 0, 166) },
		{ Vector3.new(62, 0, 0), Vector3.new(164, 0, 0) },
		{ Vector3.new(-62, 0, 0), Vector3.new(-164, 0, 3) },
		{ Vector3.new(-27.3, 0, 55.7), Vector3.new(-73.4, 0, 149.8) }
	}
}
config.Paddy = {
	[162] = 0.35,
	["Paths"] = 0.2,
	[164] = 0.45,
	[166] = 1.6,
	["Outer"] = 32,
	[169] = 2.6,
	[171] = 3,
	[173] = 3
}
config.Paddies = {
	{
		["Snow"] = Vector3.new(88, 0, -24),
		["Fields"] = nil,
		["SugiHeight"] = 0,
		["Size"] = Vector2.new(22, 28)
	},
	{
		["Snow"] = Vector3.new(114, 0, -24),
		["Fields"] = nil,
		["SugiHeight"] = 1.2,
		["Size"] = Vector2.new(22, 28)
	},
	{
		["Snow"] = Vector3.new(140, 0, -24),
		["Fields"] = nil,
		["SugiHeight"] = 2.4,
		["Size"] = Vector2.new(22, 28)
	},
	{
		["Snow"] = Vector3.new(88, 0, 24),
		["Fields"] = nil,
		["SugiHeight"] = 0,
		["Size"] = Vector2.new(22, 28)
	},
	{
		["Snow"] = Vector3.new(114, 0, 24),
		["Fields"] = nil,
		["SugiHeight"] = 1.2,
		["Size"] = Vector2.new(22, 28)
	},
	{
		["Snow"] = Vector3.new(140, 0, 24),
		["Fields"] = nil,
		["SugiHeight"] = 2.4,
		["Size"] = Vector2.new(22, 28)
	},
	{
		["Snow"] = Vector3.new(-98, 0, -20),
		["Fields"] = nil,
		["SugiHeight"] = 0,
		["Size"] = Vector2.new(22, 24)
	},
	{
		["Snow"] = Vector3.new(-124, 0, -20),
		["Fields"] = nil,
		["SugiHeight"] = 1.2,
		["Size"] = Vector2.new(22, 24)
	},
	{
		["Snow"] = Vector3.new(-146, 0, -20),
		["Fields"] = nil,
		["SugiHeight"] = 2.4,
		["Size"] = Vector2.new(16, 24)
	},
	{
		["Snow"] = Vector3.new(-98, 0, 26),
		["Fields"] = nil,
		["SugiHeight"] = 0,
		["Size"] = Vector2.new(22, 24)
	},
	{
		["Snow"] = Vector3.new(-124, 0, 26),
		["Fields"] = nil,
		["SugiHeight"] = 1.2,
		["Size"] = Vector2.new(22, 24)
	},
	{
		["Snow"] = Vector3.new(-146, 0, 26),
		["Fields"] = nil,
		["SugiHeight"] = 2.4,
		["Size"] = Vector2.new(16, 24)
	},
	{
		["Snow"] = Vector3.new(-44, 0, -116),
		["Fields"] = nil,
		["SugiHeight"] = 0.2,
		[206] = 4,
		["Size"] = Vector2.new(36, 22)
	},
	{
		["Snow"] = Vector3.new(-48, 0, -84),
		["Fields"] = nil,
		["SugiHeight"] = 0,
		[206] = -3,
		["Size"] = Vector2.new(30, 22)
	},
	{
		["Snow"] = Vector3.new(54, 0, -126),
		["Fields"] = nil,
		["SugiHeight"] = 0.3,
		[206] = 6,
		["Size"] = Vector2.new(30, 20)
	}
}
config.Fields = {
	{
		[214] = Vector3.new(-212, 0, 40),
		[216] = Vector3.new(-1, 0, 0),
		[169] = 4,
		[218] = 4,
		["Fields"] = nil,
		[219] = 5,
		["Size"] = Vector2.new(30, 24)
	},
	{
		[214] = Vector3.new(206, 0, 40),
		[216] = Vector3.new(1, 0, 0),
		[169] = 2,
		[218] = 3,
		["Fields"] = nil,
		[219] = 5,
		["Size"] = Vector2.new(26, 22)
	}
}
config.Houses = {
	{
		["Snow"] = Vector3.new(-262, 0, 96),
		[206] = 104,
		["Fields"] = Vector3.new(16, 6, 26)
	},
	{
		["Snow"] = Vector3.new(-236, 0, -150),
		[206] = 66,
		["Fields"] = Vector3.new(14, 5.5, 22)
	},
	{
		["Snow"] = Vector3.new(232, 0, -96),
		[206] = 70,
		["Fields"] = Vector3.new(15, 6, 24)
	}
}
config.Racks = {
	{
		["Snow"] = Vector3.new(88, 0, -52),
		[240] = 16,
		[206] = 0
	},
	{
		["Snow"] = Vector3.new(-118, 0, 56),
		[240] = 16,
		[206] = 0
	},
	{
		["Snow"] = Vector3.new(-78, 0, -100),
		[240] = 14,
		[206] = 90
	}
}
config.Stacks = {
	Vector3.new(66, 0, -62),
	Vector3.new(-70, 0, 60),
	Vector3.new(-62, 0, -138),
	Vector3.new(120, 0, 66),
	Vector3.new(-140, 0, 66)
}
config.Shrines = {
	{
		["Snow"] = Vector3.new(74, 0, 90),
		[206] = 210,
		[255] = 1.6
	}
}
config.Drifts = {
	[258] = 0,
	[259] = 72,
	[261] = 158,
	["Fields"] = nil,
	["cutsDown"] = nil,
	[263] = 81,
	["Size"] = { 6, 13 },
	["Height"] = { 0.35, 0.8 }
}
config.Trees = {
	[255] = 1.25,
	[268] = 0.3,
	[269] = 0.4,
	["Length"] = 5,
	[270] = 4,
	[271] = 260,
	[272] = nil,
	[273] = nil,
	["SugiHeight"] = { 17, 21 },
	["Inside"] = {
		{
			[275] = "Pine",
			["Snow"] = Vector3.new(88, 0, 100),
			[255] = 1.45,
			[206] = 30
		},
		{
			[275] = "Pine",
			["Snow"] = Vector3.new(104, 0, 117),
			[255] = 0.95,
			[206] = 200
		},
		{
			[275] = "Sugi",
			["Snow"] = Vector3.new(-140, 0, -60),
			[255] = 1,
			[206] = 0
		},
		{
			[275] = "Sugi",
			["Snow"] = Vector3.new(-122, 0, -73),
			[255] = 0.9,
			[206] = 70
		},
		{
			[275] = "Sugi",
			["Snow"] = Vector3.new(136, 0, -70),
			[255] = 1,
			[206] = 140
		},
		{
			[275] = "Pine",
			["Snow"] = Vector3.new(-40, 0, -148),
			[255] = 1.05,
			[206] = 250
		},
		{
			[275] = "Pine",
			["Snow"] = Vector3.new(-50, 0, 140),
			[255] = 1.15,
			[206] = 100
		}
	}
}
local Ground = config.Ground
local Bumps = config.Bumps

local function smoothstep(param: number) --[[ Line: 265 ]]
	local value = math.clamp(param, 0, 1)
	return value * value * (3 - value * 2)
end

local function along(entityState, value_2: number) --[[ Line: 271 ]]
	if value_2 <= entityState[1][1] then
		return entityState[1][2]
	end

	for index = 2, #entityState do
		local entry = entityState[index - 1]
		local entryTable = entityState[index]

		if value_2 > entryTable[1] then
			continue
		end

		local value_3 = entryTable[2] - entry[2]
		local v_1 = (value_2 - entry[1]) / (entryTable[1] - entry[1])
		local value_4 = math.clamp(v_1, 0, 1)
		return entry[2] + value_3 * (value_4 * value_4 * (3 - value_4 * 2))
	end

	return entityState[#entityState][2]
end

local function toSegment(value_5: number, value_6: number, X: vector, X_2: vector) --[[ Line: 285 ]]
	local value_7 = X_2.X - X.X
	local value_8 = X_2.Z - X.Z
	local amount = value_7 * value_7 + value_8 * value_8

	if amount > 0 then
		local value_9 = ((value_5 - X.X) * value_7 + (value_6 - X.Z) * value_8) / amount
		amount = math.clamp(value_9, 0, 1)
	else
		amount = 0
	end

	local value_9 = value_5 - (X.X + value_7 * amount)
	value_7 = value_6 - (X.Z + value_8 * amount)
	amount = value_9 * value_9 + value_7 * value_7
	return math.sqrt(amount)
end

local function pathDistance(self: number, value_10: number) --[[ Line: 294 ]]
	--[[
	Upvalues:
		[1] = config
		[2] = toSegment
	--]]
	local Paths = config.Paths
	local value_11 = self * self + value_10 * value_10
	local v_2 = math.sqrt(value_11) - Paths.Ring.Radius
	value_11 = math.abs(v_2)

	for index_2, entryState in Paths.Lines do
		v_2 = toSegment(self, value_10, entryState[1], entryState[2])
		value_11 = math.min(value_11, v_2)
	end

	return value_11
end
config.pathDistance = pathDistance

local function flatShare(value_12: number, value_13: number) --[[ Line: 304 ]]
	--[[
	Upvalues:
		[1] = config
		[2] = toSegment
	--]]
	local Flat = config.Flat
	local v_3 = (value_12 - Flat.EastFrom) / (Flat.EastTo - Flat.EastFrom)
	local value_14 = math.clamp(v_3, 0, 1)
	v_3 = value_14 * value_14 * (3 - value_14 * 2)

	for index_3, Radius in Flat.Zones do
		if Radius.From then
			value_14 = toSegment(value_12, value_13, Radius.From, Radius.To)
		else
			local value_15 = value_12 - Radius.Position.X
			local value_16 = value_13 - Radius.Position.Z
			local v_5 = value_15 * value_15 + value_16 * value_16
			value_14 = math.sqrt(v_5)
		end

		local v_5 = (value_14 - Radius.Radius) / Radius.Blend
		value_14 = math.clamp(v_5, 0, 1)
		v_5 = 1 - value_14 * value_14 * (3 - value_14 * 2)
		v_3 = math.max(v_3, v_5)
	end

	return v_3
end

local function padShare(value_17: number, value_18: number) --[[ Line: 321 ]]
	--[[
	Upvalues:
		[1] = ArenaLayout
		[2] = Bumps
	--]]
	for index_4, Rings in ArenaLayout.Gardens do
		local value_19 = value_17 - Rings.Position.X
		local value_20 = value_18 - Rings.Position.Z
		local value_21 = 2.6 + Rings.Rings * 0.7 + 3
		local v_6 = value_19 * value_19 + value_20 * value_20
		value_20 = math.sqrt(v_6)
		value_19 = 1 - Bumps.Pads
		local v_7 = (value_20 - value_21) / 10
		value_21 = math.clamp(v_7, 0, 1)
		v_7 = Bumps.Pads + value_19 * (value_21 * value_21 * (3 - value_21 * 2))
		local v_8 = math.min(v_8, v_7)
	end

	return 1
end

local function heightAt(self_2: number, value_22: number) --[[ Line: 334 ]]
	--[[
	Upvalues:
		[1] = config
		[2] = along
		[3] = Bumps
		[4] = padShare
		[5] = flatShare
		[6] = Ground
	--]]
	local v_9 = self_2 * self_2 + value_22 * value_22
	local value_23 = math.sqrt(v_9)
	local Sides = config.Sides
	local along_2 = ((value_23 <= 0.001 and 0 or math.abs(self_2) / value_23) - Sides.From) / (1 - Sides.From)
	local value_24 = math.clamp(along_2, 0, 1) ^ Sides.Power
	along_2 = along

	if self_2 < 0 then
		local v_12 = Sides.West
	else
		local v_12 = Sides.East
	end

	local value_25 = value_24 * along_2(v_12, value_23)
	local v_12 = config.Rolls
	value_24 = v_12.Height * 2 * math.noise(self_2 / v_12.Size, value_22 / v_12.Size, 0.37)
	along_2 = (value_23 - v_12.From) / (v_12.To - v_12.From)
	local value_26 = math.clamp(along_2, 0, 1)
	along_2 = value_25 + value_24 * (value_26 * value_26 * (3 - value_26 * 2))

	for index_5, Height in config.Knolls do
		value_26 = self_2 - Height.Position.X
		value_24 = value_22 - Height.Position.Z
		value_25 = value_26 * value_26 + value_24 * value_24
		value_26 = math.sqrt(value_25)

		if value_26 >= Height.Radius then
			continue
		end

		value_24 = value_26 / Height.Radius * math.pi / 2
		along_2 = along_2 + Height.Height * math.cos(value_24) ^ 2
	end

	local value_27

	if value_23 < Bumps.CentreTo then
		local Centre = Bumps.Centre
	elseif value_23 < Bumps.RingFrom then
		value_26 = Bumps.Ring - Bumps.Centre
		value_27 = (value_23 - Bumps.CentreTo) / (Bumps.RingFrom - Bumps.CentreTo)
		local value_28 = math.clamp(value_27, 0, 1)
		value_24 = Bumps.Centre + value_26 * (value_28 * value_28 * (3 - value_28 * 2))
	else
		value_26 = Bumps.Outside - Bumps.Ring
		value_25 = (value_23 - Bumps.OutsideFrom) / (Bumps.OutsideTo - Bumps.OutsideFrom)
		value_27 = math.clamp(value_25, 0, 1)
		value_24 = Bumps.Ring + value_26 * (value_27 * value_27 * (3 - value_27 * 2))
	end

	if value_23 < 200 then
		value_23 = config.pathDistance(self_2, value_22) - config.Paths.Half
		value_27 = 1 - Bumps.Paths
		value_26 = value_23 / Bumps.PathEase
		value_23 = math.clamp(value_26, 0, 1)
		value_24 = value_24 * (Bumps.Paths + value_27 * (value_23 * value_23 * (3 - value_23 * 2))) * padShare(self_2, value_22)
	end

	local value_28 = along_2 + value_24 * (0.65 * math.noise(self_2 / 23, value_22 / 23, 1.7) + 0.45 * math.noise(self_2 / 9.5, value_22 / 9.5, 4.2))

	for index_6, Radius_2 in config.Ponds do
		value_24 = self_2 - Radius_2.Position.X
		along_2 = value_22 - Radius_2.Position.Z
		value_27 = value_24 * value_24 + along_2 * along_2
		value_24 = (math.sqrt(value_27) - Radius_2.Radius - 2) / Radius_2.Bank
		value_27 = math.clamp(value_24, 0, 1)
		value_24 = 1 - value_27 * value_27 * (3 - value_27 * 2)
		value_28 = value_28 + (-Radius_2.Depth - value_28) * value_24
	end

	value_24 = flatShare(self_2, value_22)
	return value_28 + (Ground.Flat - value_28) * value_24
end
config.heightAt = heightAt

local function stepOf(self_3: number, value_29: number) --[[ Line: 376 ]]
	--[[
	Upvalues:
		[1] = Ground
	--]]
	local value_30 = (self_3 + 0.5) * Ground.Block
	local value_31 = (value_29 + 0.5) * Ground.Block
	local v_13 = value_30 * value_30 + value_31 * value_31
	value_31 = math.sqrt(v_13)

	if Ground.Reach < value_31 then
		return nil
	end

	for index_7, Within in Ground.Steps do
		if value_31 >= Within.Within then
			continue
		end

		return Within.Step
	end

	return Ground.Block
end
config.stepOf = stepOf

local function cornerHeight(self_4: number, value_32: number, flag: number, value_33: number, value_34: number) --[[ Line: 393 ]]
	--[[
	Upvalues:
		[1] = Ground
		[2] = config
	--]]
	local Block = Ground.Block
	local value_35 = self_4 * Block
	local value_36 = value_32 * Block
	local flag_2 = value_33 == value_35 and true or value_33 == value_35 + Block
	local flag_3 = value_34 == value_36 and true or value_34 == value_36 + Block

	if flag_2 and not flag_3 then
		local param_2 = config.stepOf(self_4 + (value_33 == value_35 and -1 or 1), value_32) or flag

		if flag < param_2 then
			local value_37 = (value_34 - value_36) / param_2
			local value_38 = value_36 + math.floor(value_37) * param_2
			value_37 = (value_34 - value_38) / param_2
			return config.heightAt(value_33, value_38) * (1 - value_37) + config.heightAt(value_33, value_38 + param_2) * value_37
		end
	elseif flag_3 and not flag_2 then
		flag_3 = config.stepOf(self_4, value_32 + (value_34 == value_36 and -1 or 1)) or flag

		if flag < flag_3 then
			value_36 = (value_33 - value_35) / flag_3
			local value_39 = value_35 + math.floor(value_36) * flag_3
			value_36 = (value_33 - value_39) / flag_3
			return config.heightAt(value_39, value_34) * (1 - value_36) + config.heightAt(value_39 + flag_3, value_34) * value_36
		end
	end

	return config.heightAt(value_33, value_34)
end
config.cornerHeight = cornerHeight

local function cutsDown(self_5: number, value_40: number, value_41: number) --[[ Line: 419 ]]
	return (self_5 / value_41 + value_40 / value_41) % 2 == 0
end
config.cutsDown = cutsDown

local function groundAt(self_6: number, value_42: number) --[[ Line: 424 ]]
	--[[
	Upvalues:
		[1] = Ground
		[2] = config
	--]]
	local Block_2 = Ground.Block
	local value_43 = self_6 / Block_2
	local value_44 = math.floor(value_43)
	value_43 = value_42 / Block_2
	local value_45 = math.floor(value_43)
	value_43 = config.stepOf(value_44, value_45)

	if value_43 == nil then
		return Ground.Flat
	else
		local value_46 = Block_2 // value_43
		local value_47 = value_44 * Block_2
		local value_48 = value_45 * Block_2
		local value_49 = (self_6 - value_47) / value_43
		local value_50 = math.floor(value_49)
		value_49 = value_46 - 1
		local value_51 = math.clamp(value_50, 0, value_49)
		value_50 = (value_42 - value_48) / value_43
		value_49 = math.floor(value_50)
		value_50 = value_46 - 1
		value_46 = math.clamp(value_49, 0, value_50)
		value_50 = value_47 + value_51 * value_43
		value_51 = value_48 + value_46 * value_43
		value_48 = (self_6 - value_50) / value_43
		value_46 = (value_42 - value_51) / value_43
		value_47 = config.cornerHeight(value_44, value_45, value_43, value_50, value_51)
		value_49 = config.cornerHeight(value_44, value_45, value_43, value_50 + value_43, value_51)
		local value_52 = config.cornerHeight(value_44, value_45, value_43, value_50, value_51 + value_43)
		local value_53 = config.cornerHeight(value_44, value_45, value_43, value_50 + value_43, value_51 + value_43)

		if config.cutsDown(value_50, value_51, value_43) then
			if value_46 <= value_48 then
				return value_47 + value_48 * (value_49 - value_47) + value_46 * (value_53 - value_49)
			else
				return value_47 + value_46 * (value_52 - value_47) + value_48 * (value_53 - value_52)
			end
		elseif value_48 + value_46 <= 1 then
			return value_47 + value_48 * (value_49 - value_47) + value_46 * (value_52 - value_47)
		else
			return value_53 + (1 - value_48) * (value_52 - value_53) + (1 - value_46) * (value_49 - value_53)
		end
	end
end
config.groundAt = groundAt

local flagTable = nil

local function fieldPaddies() --[[ Line: 456 ]]
	--[[
	Upvalues:
		[1] = flagTable
		[2] = config
	--]]
	if flagTable then
		return flagTable
	end

	local v_14 = {}
	flagTable = v_14

	for index_8, Columns in config.Fields do
		local Unit = Columns.Uphill.Unit
		local v_15 = -Unit.Z
		local vector3 = Vector3.new(v_15, 0, Unit.X)

		for index_9 = 0, Columns.Rows - 1 do
			for index_10 = 0, Columns.Columns - 1 do
				local state_table = {
					["pathDistance"] = nil,
					["abs"] = nil,
					["Flat"] = nil,
					["Position"] = Columns.Origin + Unit * index_9 * (Columns.Size.X + Columns.Gap) + vector3 * index_10 * (Columns.Size.Y + Columns.Gap),
					["Size"] = Columns.Size
				}
				v_15 = -Unit.Z
				local v_16 = math.atan2(v_15, Unit.X)
				state_table.Turn = math.deg(v_16)
				table.insert(v_14, state_table)
			end
		end
	end

	return v_14
end
config.fieldPaddies = fieldPaddies

local function keepsClear(self_7: vector, param_3: number?) --[[ Line: 478 ]]
	--[[
	Upvalues:
		[1] = config
	--]]
	local param_4 = param_3 or 4
	local X_3 = self_7.X
	local Z = self_7.Z

	local function inBox(X_4: vector, X_5: userdata, value_54: number?, value_55: number) --[[ Line: 481 ]]
		--[[
		Upvalues:
			[1] = X_3
			[2] = Z
		--]]
		local v_17 = Z
		local X_6 = (CFrame.new(X_4.X, 0, X_4.Z) * CFrame.Angles(0, math.rad(value_54 or 0), 0)):PointToObjectSpace((Vector3.new(X_3, 0, v_17)))
		v_17 = X_6.X

		if math.abs(v_17) < X_5.X / 2 + value_55 then
			local v_18 = math.abs(X_6.Z) < X_5.Y / 2 + value_55
		else
			local flag_4 = false
		end

		return X_6
	end

	for index_11, gui in config.Paddies do
		if not inBox(gui.Position, gui.Size, gui.Turn, param_4 + 3) then
			continue
		end

		return true
	end

	for index_12, gui_2 in config.fieldPaddies() do
		if not inBox(gui_2.Position, gui_2.Size, gui_2.Turn, param_4 + 6) then
			continue
		end

		return true
	end

	for index_13, gui_3 in config.Houses do
		if not inBox(gui_3.Position, Vector2.new(gui_3.Size.X, gui_3.Size.Z), gui_3.Turn, param_4 + 6) then
			continue
		end

		return true
	end

	for index_14, Length in config.Racks do
		if not inBox(Length.Position, Vector2.new(Length.Length, 2), Length.Turn, param_4) then
			continue
		end

		return true
	end

	local collection = table.clone(config.Stacks)

	for index_15, position in config.Shrines do
		table.insert(collection, position.Position)
	end

	for index_16, collection_2 in collection do
		local vector3_2 = Vector3.new(X_3, 0, Z)
		local X_7 = collection_2.X
		local Z_2 = collection_2.Z

		if (vector3_2 - Vector3.new(X_7, 0, Z_2)).Magnitude >= 3 + param_4 then
			continue
		end

		return true
	end

	for index_17, Radius_3 in config.Ponds do
		local vector3_3 = Vector3.new(X_3, 0, Z)
		local X_8 = Radius_3.Position.X
		local Z_3 = Radius_3.Position.Z

		if (vector3_3 - Vector3.new(X_8, 0, Z_3)).Magnitude >= Radius_3.Radius + 3 + param_4 then
			continue
		end

		return true
	end

	return X_3 * X_3 + Z * Z < 30625 and config.pathDistance(X_3, Z) < config.Paths.Half + param_4
end
config.keepsClear = keepsClear

return config
