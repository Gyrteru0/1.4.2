-- [[ game.ReplicatedStorage.Shared.ArenaLayout ]]
-- Decompiled with x2125.xyz
local RunService = game:GetService("RunService")
local MapPlan = require(script.Parent.MapPlan)
local config = {
	["Colors"] = {
		["Gravel"] = Color3.fromRGB(226, 223, 214),
		["RakeLight"] = Color3.fromRGB(234, 231, 222),
		["RakeDark"] = Color3.fromRGB(208, 204, 194),
		["Footprint"] = Color3.fromRGB(196, 198, 204),
		["Grass"] = Color3.fromRGB(120, 132, 104),
		["Moss"] = Color3.fromRGB(98, 112, 82),
		["Kerb"] = Color3.fromRGB(112, 110, 104),
		["Stone"] = Color3.fromRGB(150, 147, 139),
		["SteppingStone"] = Color3.fromRGB(98, 99, 95),
		["Rock"] = Color3.fromRGB(72, 75, 71),
		["Lacquer"] = Color3.fromRGB(28, 26, 25),
		["Bark"] = Color3.fromRGB(58, 50, 44),
		["DeadBark"] = Color3.fromRGB(36, 31, 34),
		["Pine"] = Color3.fromRGB(46, 60, 50),
		["Blossom"] = Color3.fromRGB(244, 219, 225),
		["BlossomDeep"] = Color3.fromRGB(236, 200, 210),
		["Paper"] = Color3.fromRGB(250, 238, 206),
		["Wood"] = Color3.fromRGB(70, 52, 38),
		["Roof"] = Color3.fromRGB(50, 52, 58),
		["Plaster"] = Color3.fromRGB(236, 232, 222),
		["Earth"] = Color3.fromRGB(78, 66, 56),
		["Iron"] = Color3.fromRGB(40, 40, 44),
		["FurnaceClay"] = Color3.fromRGB(106, 82, 68),
		["FurnaceStone"] = Color3.fromRGB(104, 100, 95),
		["Mortar"] = Color3.fromRGB(58, 55, 52),
		["FurnaceBrick"] = Color3.fromRGB(92, 74, 66),
		["FurnaceIron"] = Color3.fromRGB(44, 40, 38),
		["Soot"] = Color3.fromRGB(26, 22, 20),
		["Charcoal"] = Color3.fromRGB(30, 27, 26),
		["CoalsHot"] = Color3.fromRGB(220, 48, 12),
		["CoalsCool"] = Color3.fromRGB(100, 12, 4),
		["Water"] = Color3.fromRGB(88, 110, 122),
		["Snow"] = Color3.fromRGB(247, 247, 245),
		["Mountains"] = { Color3.fromRGB(104, 114, 122), Color3.fromRGB(142, 152, 164), Color3.fromRGB(176, 186, 198) }
	},
	["GravelRadius"] = 165,
	["WallRadius"] = 167,
	["GrassRadius"] = 1000,
	["LookInStudio"] = "Forest",
	["LookLive"] = "Forest"
}
local v_1

if RunService:IsStudio() then
	v_1 = config.LookInStudio
else
	v_1 = config.LookLive
end

config.Look = v_1
local value = config.Look == "Forest"
local value_2 = value and 48 or 0

if value then
	config.GravelRadius = 117
	config.WallRadius = 119
end

config.Spawns = {
	["Bonfires"] = 32,
	["List"] = 8
}
local value_3 = value and 15 or 0
local v_2 = 196 - value_2
local vector3 = Vector3.new(-14, 0, v_2)
local v_3 = 245 - value_2
local vector3_2 = Vector3.new(-120, 0, v_3)
local value_4 = vector3_2 + (vector3 - vector3_2).Unit * value_3

local function nearBeginnersEdge(value_5: vector) --[[ Line: 162 ]]
	--[[
	Upvalues:
		[1] = value_3
		[2] = vector3_2
		[3] = value_4
	--]]
	if value_3 == 0 then
		return value_5
	end

	local Unit = value_5 - vector3_2
	return value_4 + Unit.Unit * (Unit.Magnitude - value_3)
end

local state_table = {
	["boxDistance"] = nil,
	["Bonfires"] = nil,
	["sqrt"] = nil,
	["segmentDistance"] = 10,
	["Radius"] = 30,
	["OuterWall"] = nil,
	["Vector3"] = nil,
	["new"] = nil,
	["insert"] = nil,
	["ClearPaths"] = nil,
	["flatDistance"] = nil,
	["Vector2"] = nil,
	["reachOfFlat"] = nil,
	["River"] = nil,
	["Bank"] = nil,
	["Centre"] = value_4,
	["Radius"] = 95 - value_3,
	["WallRadius"] = 97 - value_3,
	["Door"] = vector3
}
local v_4 = {}
local v_5 = {}
local v_6 = 236 - value_2
local vector3_3 = Vector3.new(-14, 0, v_6)
local v_7 = 236.7 - value_2
__set_list(v_5, 1, {vector3_3, (Vector3.new(-21.9, 0, v_7))})
__set_list(v_4, 1, {v_5})
state_table.Fence = v_4
state_table.Link = {
	["Water"] = 3.4
}
state_table.Spawns = {
	["Bonfires"] = 28,
	["List"] = 8
}
local stateTableState = {
	["channelAt"] = nil,
	["Stream"] = nil,
	["Water"] = 3.4
}
local v_8 = 206 - value_2
stateTableState.From = Vector3.new(-35.6, 0, v_8)
local v_9 = 192.1 - value_2
stateTableState.To = Vector3.new(-5.6, 0, v_9)
state_table.Path = stateTableState
local stateTableData = {
	["streamSetup"] = nil,
	["cliffX"] = nil
}
local v_10 = 176.5 - value_2
stateTableData.Position = Vector3.new(-48.2, 0, v_10)
local v_11 = {}
local v_12 = 170.8 - value_2
__set_list(v_11, 1, {(Vector3.new(-41.2, 0, v_12))})
stateTableData.Faces = v_11
state_table.Sign = stateTableData
local v_13

if value then
	v_13 = {}
else
	v_13 = {}
	local v_14 = 212.6 - value_2
	local vector3_4 = Vector3.new(-24.8, 0, v_14)
	local v_15 = 193.5 - value_2
	__set_list(v_13, 1, {vector3_4, (Vector3.new(-33.6, 0, v_15))})
end

state_table.Lanterns = v_13
state_table.Trees = {
	["mountainBackEdge"] = 104,
	["at"] = 150,
	["List"] = 36,
	["Water"] = 9,
	["Crest"] = 0.45,
	["heightAt"] = 0.85,
	["pointAt"] = 1.35,
	["spur"] = 61
}
local v_16 = {}
local stateTableTable = {
	["Seed"] = "Sakura",
	["streamSetup"] = nil,
	["NextNumber"] = 1.3,
	["clear"] = 40
}
local v_17 = 323.9 - value_2
local vector3_5 = Vector3.new(-91.3, 0, v_17)

if value_3 ~= 0 then
	local Unit_2 = vector3_5 - vector3_2
	local v_18 = value_4 + Unit_2.Unit * (Unit_2.Magnitude - value_3)
end

stateTableTable.Position = vector3_5
local state_table_2 = {
	["Seed"] = "Pine",
	["streamSetup"] = nil,
	["NextNumber"] = 1.1,
	["clear"] = 210
}
local v_19 = 293.2 - value_2
local vector3_6 = Vector3.new(-188.8, 0, v_19)

if value_3 ~= 0 then
	local Unit_3 = vector3_6 - vector3_2
	local v_20 = value_4 + Unit_3.Unit * (Unit_3.Magnitude - value_3)
end

state_table_2.Position = vector3_6
local state_table_3 = {
	["Seed"] = "Sakura",
	["streamSetup"] = nil,
	["NextNumber"] = 1.2,
	["clear"] = 120
}
local v_21 = 209.5 - value_2
local vector3_7 = Vector3.new(-196.1, 0, v_21)

if value_3 ~= 0 then
	local Unit_4 = vector3_7 - vector3_2
	local v_22 = value_4 + Unit_4.Unit * (Unit_4.Magnitude - value_3)
end

state_table_3.Position = vector3_7
local state_table_4 = {
	["Seed"] = "Sakura",
	["streamSetup"] = nil,
	["NextNumber"] = 1.15,
	["clear"] = 300
}
local v_23 = 161.1 - value_2
local vector3_8 = Vector3.new(-122.9, 0, v_23)

if value_3 ~= 0 then
	local Unit_5 = vector3_8 - vector3_2
	local v_24 = value_4 + Unit_5.Unit * (Unit_5.Magnitude - value_3)
end

state_table_4.Position = vector3_8
__set_list(v_16, 1, {stateTableTable, state_table_2, state_table_3, state_table_4})
state_table.FeatureTrees = v_16
local configTable = {
	["mountainBackEdge"] = nil,
	["at"] = nil,
	["List"] = 26,
	["mountainSetup"] = nil,
	["spur"] = 67,
	["mountainBounds"] = nil,
	["Inner"] = 100.5 - value_3,
	["Outer"] = 104 - value_3,
	["Size"] = { 0.8, 1.3 }
}
local v_25 = {}
local v_26 = 215.3 - value_2
local vector3_9 = Vector3.new(-23.6, 0, v_26)
local v_27 = 215.9 - value_2
local vector3_10 = Vector3.new(-20, 0, v_27)
local v_28 = 190.8 - value_2
__set_list(v_25, 1, {vector3_9, vector3_10, (Vector3.new(-34.9, 0, v_28))})
configTable.Entrance = v_25
state_table.Shrubs = configTable
config.Beginners = state_table
config.Gardens = {
	{
		["streamSetup"] = Vector3.new(58, 0, 38),
		["Soft"] = 8,
		["Valley"] = nil,
		["Rocks"] = {
			{
				["mountainSetup"] = Vector3.new(4.6, 3.6, 3.8),
				["Gorge"] = Vector3.new(0, 0, 0),
				["clear"] = 20
			},
			{
				["mountainSetup"] = Vector3.new(2.4, 1.7, 2.2),
				["Gorge"] = Vector3.new(3.4, 0, 1.6),
				["clear"] = 62
			}
		}
	},
	{
		["streamSetup"] = Vector3.new(-72, 0, -34),
		["Soft"] = 9,
		["Valley"] = nil,
		["Rocks"] = {
			{
				["mountainSetup"] = Vector3.new(3.2, 5.2, 3),
				["Gorge"] = Vector3.new(0, 0, 0),
				["clear"] = -12
			},
			{
				["mountainSetup"] = Vector3.new(3.6, 2, 3.2),
				["Gorge"] = Vector3.new(-3.2, 0, -1.2),
				["clear"] = 35
			},
			{
				["mountainSetup"] = Vector3.new(1.6, 1.1, 1.8),
				["Gorge"] = Vector3.new(2.6, 0, 2.4),
				["clear"] = 80
			}
		}
	},
	{
		["streamSetup"] = Vector3.new(26, 0, -92),
		["Soft"] = 6,
		["Valley"] = nil,
		["Rocks"] = {
			{
				["mountainSetup"] = Vector3.new(3.8, 2.6, 3.4),
				["Gorge"] = Vector3.new(0, 0, 0),
				["clear"] = 48
			}
		}
	},
	{
		["streamSetup"] = Vector3.new(-44, 0, 96),
		["Soft"] = 7,
		["Valley"] = nil,
		["Rocks"] = {
			{
				["mountainSetup"] = Vector3.new(5, 2.8, 4.2),
				["Gorge"] = Vector3.new(0, 0, 0),
				["clear"] = 5
			},
			{
				["mountainSetup"] = Vector3.new(2, 2.6, 2),
				["Gorge"] = Vector3.new(-3.6, 0, 0.8),
				["clear"] = 40
			}
		}
	},
	{
		["streamSetup"] = Vector3.new(112, 0, -54),
		["Soft"] = 6,
		["Valley"] = nil,
		["Rocks"] = {
			{
				["mountainSetup"] = Vector3.new(3, 3.2, 3),
				["Gorge"] = Vector3.new(0, 0, 0),
				["clear"] = 70
			},
			{
				["mountainSetup"] = Vector3.new(1.8, 1.2, 1.6),
				["Gorge"] = Vector3.new(2.6, 0, -1.4),
				["clear"] = 15
			}
		}
	}
}

if value then
	table.remove(config.Gardens, 5)
	table.remove(config.Gardens, 4)
end

local state_table_5 = {
	["streamSetup"] = nil,
	["hillGap"] = 20,
	["Overhang"] = 24
}
local v_29 = value_2 + -150
state_table_5.Position = Vector3.new(0, 0, v_29)
config.Torii = state_table_5
local state_table_6 = {
	["channelAt"] = nil,
	["Stream"] = nil,
	["Water"] = 3.4
}
local v_30 = value_2 + -140
state_table_6.From = Vector3.new(0, 0, v_30)
local v_31 = value_2 + -96
state_table_6.To = Vector3.new(0, 0, v_31)
config.Path = state_table_6
local state_table_7 = {
	["boxDistance"] = nil,
	["Bonfires"] = 95,
	["sqrt"] = 97,
	["ChannelFloor"] = nil,
	["cliffUnderside"] = nil,
	["inTemple"] = nil,
	["Road"] = 7,
	["Pieces"] = 24,
	["roadAt"] = 101,
	["BossArena"] = 12,
	["Gate"] = 74,
	["Dot"] = 5,
	["groundAt"] = 34,
	["onGatehouse"] = nil,
	["onBossGround"] = 115,
	["BossArenaTrees"] = 190,
	["inBossArenaClearing"] = nil,
	["Vector2"] = nil,
	["ToriiPath"] = nil,
	["toriiPathAt"] = nil,
	["Shrine"] = nil,
	["shrineBuilt"] = 5
}
local v_32 = value_2 + -330
state_table_7.Centre = Vector3.new(0, 0, v_32)
state_table_7.Way = {
	["shrinePath"] = 12,
	["Water"] = 3.4
}
state_table_7.MistFrom = 172 - value_2
state_table_7.MistTo = 236 - value_2
state_table_7.Air = {
	["climbShoots"] = 0.52,
	["Gorge"] = 0,
	["A"] = 3,
	["X1"] = nil,
	["Z1"] = nil,
	["Color"] = Color3.fromRGB(206, 204, 214),
	["Decay"] = Color3.fromRGB(150, 146, 160)
}
local v_33 = {}
local v_34 = -146.6 + value_2
local vector3_11 = Vector3.new(-11.4, 0, v_34)
local v_35 = -151.6 + value_2
local vector3_12 = Vector3.new(-12.6, 0, v_35)
local v_36 = -153.4 + value_2
local vector3_13 = Vector3.new(-9.9, 0, v_36)
local v_37 = -146.6 + value_2
local vector3_14 = Vector3.new(11.4, 0, v_37)
local v_38 = -151.6 + value_2
local vector3_15 = Vector3.new(12.6, 0, v_38)
local v_39 = -153.4 + value_2
__set_list(v_33, 1, {vector3_11, vector3_12, vector3_13, vector3_14, vector3_15, (Vector3.new(9.9, 0, v_39))})
state_table_7.Decor = v_33
local v_40 = {}
local v_41 = -238 + value_2
local vector3_16 = Vector3.new(-15, 0, v_41)
local v_42 = -238 + value_2
__set_list(v_40, 1, {vector3_16, (Vector3.new(15, 0, v_42))})
state_table_7.Lanterns = v_40
local v_43 = value_2 + -330
state_table_7.Spawn = Vector3.new(0, 0, v_43)
local v_44 = {}
local v_45 = -134 + value_2
local vector3_17 = Vector3.new(-6, 0, v_45)
local v_46 = -134 + value_2
local vector3_18 = Vector3.new(6, 0, v_46)
local v_47 = -126 + value_2
__set_list(v_44, 1, {vector3_17, vector3_18, (Vector3.new(0, 0, v_47))})
state_table_7.Respawns = v_44
state_table_7.DeadTrees = {
	["List"] = 28,
	["mountainBackEdge"] = 106,
	["at"] = 146,
	["Grave"] = 8,
	["Clearing"] = nil,
	["Position"] = nil,
	["PathWide"] = 22,
	["TreesOff"] = 38,
	["Water"] = 10,
	["NextNumber"] = nil,
	["spur"] = 31,
	["WayFrom"] = -172 + value_2,
	["WayTo"] = -232 + value_2,
	["Scale"] = { 1.2, 1.8 }
}
config.Boss = state_table_7
local Boss = config.Boss
local v_48 = (config.WallRadius + 1) ^ 2 - config.Boss.Way.Half ^ 2
Boss.GateZ = -math.sqrt(v_48)
local Boss_2 = config.Boss
local value_6 = (config.Boss.WallRadius + 1) ^ 2 - config.Boss.Way.Half ^ 2
Boss_2.MouthZ = config.Boss.Centre.Z + math.sqrt(value_6)

if value then
	local Boss_3 = config.Boss
	Boss_3.Centre = Vector3.new(MapPlan.Boss.X, 0, MapPlan.Boss.Y)
	Boss_3.Spawn = Boss_3.Centre
	Boss_3.OuterWall = 144
	Boss_3.WayOut = 6
	local value_7 = (Boss_3.WallRadius + 1) ^ 2 - Boss_3.Way.Half ^ 2
	Boss_3.MouthZ = Boss_3.Centre.Z + math.sqrt(value_7)
	local value_8 = (Boss_3.OuterWall + 1) ^ 2 - Boss_3.Way.Half ^ 2
	Boss_3.GateZ = Boss_3.Centre.Z + math.sqrt(value_8)
	Boss_3.Lanterns = { Boss_3.Centre + Vector3.new(-15, 0, 92), Boss_3.Centre + Vector3.new(15, 0, 92) }
	local vector3_19 = Vector3.new(Boss_3.Centre.X, 0, Boss_3.GateZ)
	Boss_3.Respawns = { vector3_19 + Vector3.new(-6, 0, 14), vector3_19 + Vector3.new(6, 0, 14), vector3_19 + Vector3.new(0, 0, 22) }
	Boss_3.DeadTrees.WayCount = 0
	Boss_3.Fog = {
		["Gravel"] = nil,
		["RakeLight"] = 10,
		["RakeDark"] = nil,
		["Footprint"] = 14,
		["Rows"] = {
			{
				["List"] = 30,
				["Bonfires"] = 106,
				["onRaised"] = 4,
				["Stone"] = Vector3.new(10, 8, 20),
				["channelAt"] = 12,
				["Stream"] = 20,
				["Rock"] = 0.28,
				["Bark"] = 2.2,
				["clear"] = 0
			},
			{
				["List"] = 34,
				["Bonfires"] = 118,
				["onRaised"] = 9,
				["Stone"] = Vector3.new(10, 14, 20),
				["channelAt"] = 11,
				["Stream"] = 17,
				["Rock"] = 0.32,
				["Bark"] = 2,
				["clear"] = 0.09
			}
		},
		["Columns"] = {
			{
				["List"] = 36,
				["Bonfires"] = 110,
				["Overhang"] = 40,
				["channelAt"] = -6,
				["Stream"] = 44,
				["Rock"] = 0.3,
				["clear"] = 0
			},
			{
				["List"] = 40,
				["Bonfires"] = 124,
				["Overhang"] = 40,
				["channelAt"] = -6,
				["Stream"] = 40,
				["Rock"] = 0.35,
				["clear"] = 0.08
			}
		}
	}
	Boss_3.Air = {
		["climbShoots"] = 0.62,
		["Gorge"] = 0.22,
		["A"] = 3,
		["X1"] = nil,
		["Z1"] = nil,
		["Color"] = Boss_3.Air.Color,
		["Decay"] = Boss_3.Air.Decay
	}
	Boss_3.AirFull = 160
	Boss_3.AirNone = 240
	Boss_3.AirMainEase = 28
	Boss_3.DeadTrees.Always = true
	Boss_3.DeadTrees.Band = {
		["mountainBackEdge"] = 104,
		["at"] = 138,
		["Water"] = 13,
		["NextNumber"] = nil,
		["Scale"] = { 1.6, 2.4 }
	}
end

config.Boss.Built = false

local function inBossZone(self: vector) --[[ Line: 452 ]]
	--[[
	Upvalues:
		[1] = config
		[2] = value
	--]]
	local Boss_4 = config.Boss

	if not Boss_4.Built then
		return false
	end

	local value_9 = Boss_4.Way.Half + (value and 0 or 2)

	if self.Z < Boss_4.GateZ - 2 and self.Z > Boss_4.MouthZ - 4 then
		local value_10 = self.X - Boss_4.Centre.X

		if math.abs(value_10) < value_9 then
			return true
		end
	end

	local value_10 = self.X - Boss_4.Centre.X
	value_9 = self.Z - Boss_4.Centre.Z
	return value_10 * value_10 + value_9 * value_9 <= (Boss_4.WallRadius + 2) ^ 2
end
config.inBossZone = inBossZone

local value_11 = value and 192 or 214 - value_2
local state_table_8 = {
	["streamSetup"] = nil,
	["Trees"] = 14,
	["FeatureTrees"] = nil,
	["ClearPaths"] = nil,
	["Shrubs"] = nil,
	["Spacing"] = nil,
	["Position"] = Vector3.new(0, 0, value_11),
	["YardBack"] = 236 - value_2
}
local state_table_9 = {
	["channelAt"] = nil,
	["Stream"] = nil,
	["Water"] = 3.4
}
local v_49 = 171 - value_2
state_table_9.From = Vector3.new(0, 0, v_49)
local v_50 = value_11 - 10
state_table_9.To = Vector3.new(0, 0, v_50)
state_table_8.Path = state_table_9
state_table_8.WallSwords = {
	{
		["Outer"] = 9,
		["SakuraShare"] = Vector3.new(0.6, 8.35, 6.98)
	},
	{
		["Outer"] = 7,
		["SakuraShare"] = Vector3.new(0.6, 6.65, 6.98)
	}
}
state_table_8.WallHats = {
	{
		["Rings"] = "Kitsune",
		["boxDistance"] = Vector3.new(7.44, 7.34, 6.98)
	},
	{
		["Rings"] = "Kabuto",
		["MistFrom"] = nil,
		["boxDistance"] = Vector3.new(7.44, 2.69, 6.25),
		["MistCount"] = 1.65,
		["Paint"] = Color3.fromRGB(200, 34, 34)
	}
}
config.Forge = state_table_8
local state_table_10 = {
	["boxDistance"] = nil,
	["InnerRadius"] = 20,
	["InnerMiddle"] = nil,
	["MiddleRadius"] = nil,
	["Air"] = nil,
	["AirFull"] = nil,
	["AirNone"] = 88,
	["ClearPaths"] = nil,
	["Spawn"] = nil
}
local v_51 = 214 - value_2
state_table_10.Centre = Vector3.new(46, 0, v_51)
state_table_10.Boards = {
	["Bonfires"] = 14,
	["DeadTrees"] = nil,
	["Angles"] = { -5, 45, 95 }
}
local v_52 = 233 - value_2
state_table_10.Tree = Vector3.new(65, 0, v_52)
state_table_10.Front = 178 - value_2
state_table_10.Back = 250 - value_2
local state_table_11 = {
	["channelAt"] = nil,
	["Stream"] = nil,
	["Water"] = 3.4
}
local v_53 = 175 - value_2
state_table_11.From = Vector3.new(7, 0, v_53)
local v_54 = 199 - value_2
state_table_11.To = Vector3.new(31, 0, v_54)
state_table_10.Path = state_table_11
local state_table_12 = {
	["ClearPaths"] = nil,
	["WayInner"] = 77,
	["RowGap"] = nil,
	["ColumnGap"] = nil
}
local v_55 = {}
local v_56 = 236.5 - value_2
local vector3_20 = Vector3.new(68.5, 0, v_56)
local v_57 = 249.5 - value_2
local vector3_21 = Vector3.new(81.5, 0, v_57)
local v_58 = 260 - value_2
__set_list(v_55, 1, {vector3_20, vector3_21, (Vector3.new(89, 0, v_58))})
state_table_12.Path = v_55
state_table_12.Far = Vector2.new(105, 280 - value_2)
local state_table_13 = {
	["streamSetup"] = nil,
	["cliffX"] = nil,
	["WallSwords"] = nil,
	["WallHats"] = "RetroBiscuit1",
	["Accessory"] = "The first to fall\nin Akayuki",
	["Kabuto"] = Vector3.new(6.2, 0.35, 6),
	["Peg"] = nil,
	["key"] = Vector3.new(1.7, 3.4, 1.4),
	["AirFull"] = 0.9,
	["Boards"] = 0.35,
	["Tree"] = Vector3.new(1.3, 0, -1),
	["Angles"] = Vector3.new(0, 0, -1.3),
	["Vector2"] = Vector3.new(4.4, 0, -1.4),
	["RetroBiscuit1"] = 0.8,
	["SunRays"] = nil,
	["Epitaph"] = nil,
	["max"] = nil
}
local vector3_22

if value then
	vector3_22 = Vector3.new(119, 0, 234)
else
	local v_59 = 262.4 - value_2
	vector3_22 = Vector3.new(90.7, 0, v_59)
end

state_table_13.Position = vector3_22
state_table_13.Faces = value and Vector3.new(65, 0, 185) or nil
local vector2

if value then
	vector2 = Vector2.new(7, 7)
else
	vector2 = nil
end

state_table_13.Clearing = vector2
state_table_13.Bases = { Vector3.new(3.4, 0.55, 3), Vector3.new(2.7, 0.5, 2.2), Vector3.new(2.2, 0.4, 1.8) }
state_table_13.Roof = {
	["Eaves"] = nil,
	["Rise"] = 6.1,
	["Speed"] = 1.15,
	["Transparency"] = nil,
	["Posts"] = Vector2.new(2.8, 2.7),
	["Overhang"] = Vector2.new(0.5, 0.9)
}
state_table_13.Smoke = {
	["Bark"] = 3,
	["KeepClear"] = 4.5,
	["OuterTrees"] = 0.45,
	["mountainSetup"] = 0.55,
	["Groves"] = 0.75
}
state_table_13.Colors = {
	["key"] = nil,
	["TreesTo"] = nil,
	["Kabuto"] = nil,
	["math"] = nil,
	["Kinds"] = nil,
	["Normal"] = nil,
	["Big"] = nil,
	["Angles"] = nil,
	["Epitaph"] = nil,
	["Stone"] = Color3.fromRGB(46, 47, 51),
	["Base"] = Color3.fromRGB(118, 116, 110),
	["Plinth"] = Color3.fromRGB(136, 133, 126),
	["Gravel"] = Color3.fromRGB(226, 223, 214),
	["Carving"] = Color3.fromRGB(220, 217, 208),
	["Flower"] = Color3.fromRGB(246, 244, 236),
	["Leaf"] = Color3.fromRGB(62, 90, 58),
	["Incense"] = Color3.fromRGB(84, 98, 70),
	["Smoke"] = Color3.fromRGB(222, 224, 228)
}
state_table_12.Grave = state_table_13
state_table_10.Secret = state_table_12
config.Records = state_table_10
config.LanternScale = 1.3
local v_60 = {}
local v_61 = -134 + value_2
local vector3_23 = Vector3.new(-9, 0, v_61)
local v_62 = -134 + value_2
local vector3_24 = Vector3.new(9, 0, v_62)
local v_63 = -112 + value_2
local vector3_25 = Vector3.new(-9, 0, v_63)
local v_64 = -112 + value_2
local vector3_26 = Vector3.new(9, 0, v_64)
local v_65 = 169 - value_2
local vector3_27 = Vector3.new(-10.5, 0, v_65)
local v_66 = 169 - value_2
local vector3_28 = Vector3.new(10.5, 0, v_66)
local v_67 = 192.8 - value_2
local vector3_29 = Vector3.new(33.2, 0, v_67)
local v_68 = 201.2 - value_2
__set_list(v_60, 1, {vector3_23, vector3_24, vector3_25, vector3_26, Vector3.new(68, 0, 30), Vector3.new(-82, 0, -24), Vector3.new(-36, 0, 106), vector3_27, vector3_28, vector3_29, (Vector3.new(24.8, 0, v_68))})
config.Lanterns = v_60

if value then
	table.remove(config.Lanterns, 7)
	local Boards = config.Records.Boards
	table.remove(config.Lanterns)
	table.remove(config.Lanterns)

	for index, entry in { Boards.Angles[1] - 37, Boards.Angles[#Boards.Angles] + 37 } do
		local v_69 = math.rad(entry)
		local value_12 = math.cos(v_69)
		local value_13 = math.sin(v_69)
		local v_70 = config.Records.Centre + Vector3.new(value_12, 0, value_13) * Boards.Radius
		table.insert(config.Lanterns, v_70)
	end
end

local function nearEdge(value_14: vector) --[[ Line: 627 ]]
	--[[
	Upvalues:
		[1] = config
	--]]
	return value_14 * (config.GravelRadius / 165)
end

local v_71 = {}
local state_table_14 = {
	["Seed"] = "Sakura",
	["streamSetup"] = nil,
	["NextNumber"] = 1.35,
	["clear"] = 30,
	["Position"] = Vector3.new(-128, 0, 74) * (config.GravelRadius / 165)
}
local state_table_15 = {
	["Seed"] = "Sakura",
	["streamSetup"] = nil,
	["NextNumber"] = 1.2,
	["clear"] = 200,
	["Position"] = Vector3.new(134, 0, 62) * (config.GravelRadius / 165)
}
local state_table_16 = {
	["Seed"] = "Sakura",
	["streamSetup"] = nil,
	["NextNumber"] = 1.15,
	["clear"] = 120,
	["Position"] = Vector3.new(-96, 0, -118) * (config.GravelRadius / 165)
}
local state_table_17 = {
	["Seed"] = "Pine",
	["streamSetup"] = nil,
	["NextNumber"] = 1.1,
	["clear"] = 260,
	["Position"] = Vector3.new(92, 0, -122) * (config.GravelRadius / 165)
}
local state_table_18 = {
	["Seed"] = "Sakura",
	["streamSetup"] = nil,
	["NextNumber"] = 3,
	["clear"] = 15
}
local v_72 = 233 - value_2
state_table_18.Position = Vector3.new(65, 0, v_72)
local state_table_19 = {
	["Seed"] = "Pine",
	["streamSetup"] = nil,
	["NextNumber"] = 1,
	["clear"] = 40
}
local v_73 = 259 - value_2
state_table_19.Position = Vector3.new(72, 0, v_73)
local state_table_20 = {
	["Seed"] = "Sakura",
	["streamSetup"] = nil,
	["NextNumber"] = 0.9,
	["clear"] = 300
}
local v_74 = 274 - value_2
state_table_20.Position = Vector3.new(99, 0, v_74)
__set_list(v_71, 1, {state_table_14, state_table_15, state_table_16, state_table_17, state_table_18, state_table_19, state_table_20})
config.FeatureTrees = v_71
local state_table_21 = {
	["mountainBackEdge"] = 182,
	["at"] = 330,
	["List"] = 104,
	["heightAt"] = 0.85,
	["pointAt"] = 1.35,
	["Crest"] = 0.35,
	["spur"] = 7,
	["Tilt"] = nil
}
local v_75 = {}
local state_table_22 = {
	["streamSetup"] = nil,
	["Bonfires"] = 34
}
local v_76 = -160 + value_2
state_table_22.Position = Vector3.new(0, 0, v_76)
local state_table_23 = {
	["streamSetup"] = nil,
	["Bonfires"] = 40
}
local v_77 = 214 - value_2
state_table_23.Position = Vector3.new(0, 0, v_77)
local state_table_24 = {
	["streamSetup"] = nil,
	["Bonfires"] = 54
}
local v_78 = 214 - value_2
state_table_24.Position = Vector3.new(51, 0, v_78)
local state_table_25 = {
	["streamSetup"] = nil,
	["Bonfires"] = 20
}
local v_79 = 265 - value_2
state_table_25.Position = Vector3.new(91, 0, v_79)
local state_table_26 = {
	["streamSetup"] = nil,
	["Bonfires"] = 16
}
local v_80 = 176 - value_2
state_table_26.Position = Vector3.new(0, 0, v_80)
local state_table_27 = {
	["streamSetup"] = nil,
	["Bonfires"] = 103
}
local v_81 = 245 - value_2
state_table_27.Position = Vector3.new(-120, 0, v_81)
local state_table_28 = {
	["streamSetup"] = nil,
	["Bonfires"] = 25
}
local v_82 = 198 - value_2
state_table_28.Position = Vector3.new(-26, 0, v_82)
local state_table_29 = {
	["streamSetup"] = nil,
	["Bonfires"] = 22
}
local v_83 = -210 + value_2
state_table_29.Position = Vector3.new(0, 0, v_83)
local state_table_30 = {
	["streamSetup"] = nil,
	["Bonfires"] = 150
}
local v_84 = value_2 + -330
state_table_30.Position = Vector3.new(0, 0, v_84)
__set_list(v_75, 1, {state_table_22, state_table_23, state_table_24, state_table_25, state_table_26, state_table_27, state_table_28, state_table_29, state_table_30})
state_table_21.KeepClear = v_75
config.TreeRing = state_table_21
config.OuterTrees = {
	["mountainBackEdge"] = 345,
	["at"] = 540,
	["List"] = 44,
	["heightAt"] = 0.9,
	["pointAt"] = 1.45,
	["Crest"] = 0.3,
	["spur"] = 19
}
config.Rocks = {
	["mountainBackEdge"] = 184,
	["at"] = 540,
	["List"] = 52,
	["mountainSetup"] = nil,
	["spur"] = 5,
	["Wall"] = 0.4,
	["Size"] = { 1.6, 6.5 }
}
config.Groves = {
	{
		["boxDistance"] = Vector3.new(20, 0, 292),
		["Bonfires"] = 62,
		["reachOfFlat"] = 24,
		["Valley"] = 12,
		["spur"] = 41
	},
	{
		["boxDistance"] = Vector3.new(-72, 0, 222),
		["Bonfires"] = 46,
		["reachOfFlat"] = 0,
		["Valley"] = 0,
		["spur"] = 43
	},
	{
		["boxDistance"] = Vector3.new(128, 0, 212),
		["Bonfires"] = 40,
		["reachOfFlat"] = 10,
		["Valley"] = 6,
		["spur"] = 47
	}
}
config.GroveSpacing = 9
config.GroveScale = { 0.95, 1.45 }
config.Forest = {
	["boxDistance"] = nil,
	["Bonfires"] = nil,
	["MainAir"] = nil,
	["spur"] = 83,
	["mountainSetup"] = 0.86,
	["Up"] = nil,
	["SnowFrom"] = nil,
	["SnowJitter"] = nil,
	["SnowScale"] = 0.42,
	["Beam"] = nil,
	["CliffSteep"] = nil,
	["Ladder"] = 8,
	["LadderBuilt"] = 0.78,
	["WayInner"] = 0.1,
	["FaceRocks"] = nil,
	["F"] = nil,
	["Pair"] = nil,
	["Sink"] = nil,
	["MinDrop"] = nil,
	["Tall"] = nil,
	["Wedges"] = nil,
	["Plot"] = 6,
	["Grounds"] = nil,
	["PlotRise"] = nil,
	["Middle"] = nil,
	["Bridges"] = 90,
	["HallDoorsShut"] = 0.5,
	["HallsEmpty"] = 6,
	["Courtyard"] = nil,
	["Yard"] = nil,
	["Rampart"] = nil,
	["Thick"] = nil,
	["Centre"] = MapPlan.Forest.Centre,
	["Radius"] = MapPlan.Forest.Radius,
	["TreesTo"] = MapPlan.Forest.Radius - 30,
	["Kinds"] = {
		["Shoulders"] = nil,
		["Ambient"] = nil,
		["Colours"] = nil,
		["Sakura"] = {
			["Platform"] = 2,
			["Balcony"] = 8.5,
			["Room"] = 10,
			["Walk"] = 31,
			["Walks"] = 21
		},
		["Pine"] = {
			["Platform"] = 3.2,
			["Balcony"] = 11,
			["Room"] = 13,
			["Walk"] = 32,
			["Walks"] = 23
		},
		["Dead"] = {
			["Walk"] = 16,
			["NextNumber"] = nil,
			["Scale"] = { 1.4, 2 }
		}
	},
	["Normal"] = { 0.9, 1.1 },
	["Big"] = { 1.3, 1.5 },
	["Groves"] = {
		["NextNumber"] = 138,
		["Hearth"] = 58,
		["Stands"] = 0.25,
		["Patch"] = 0.9,
		["Fine"] = 0.06,
		["EdgeIn"] = 0.5,
		["Ice"] = 16,
		["spur"] = 3.7
	},
	["Species"] = {
		["NextNumber"] = 123,
		["Patch"] = 0.45,
		["IceColour"] = 12,
		["spur"] = 9.1
	},
	["Clumps"] = {
		["Stage"] = 5,
		["new"] = 50
	},
	["Copses"] = {
		["Looks"] = 100,
		["Pines"] = 25,
		["Bonfires"] = 60,
		["Woodpiles"] = 40,
		["Stage"] = 5
	},
	["Outliers"] = {
		["Charms"] = 0.13,
		["Lantern"] = 30,
		["Arena"] = 15,
		["RowGap"] = 35,
		["Well"] = 0.5,
		["LadderBuilt"] = 0.85,
		["Woodpiles"] = 4
	},
	["Twins"] = {
		["Charms"] = 0.025,
		["Arena"] = 6,
		["RowGap"] = 10,
		["NextNumber"] = nil,
		["LadderBuilt"] = 0.6,
		["Scale"] = { 0.75, 0.85 }
	},
	["BossWood"] = {
		["Talismans"] = 75,
		["Regrow"] = 20,
		["Lowest"] = 70,
		["Shortest"] = 30,
		["Padding"] = 1.5,
		["LadderBuilt"] = 0.85,
		["spur"] = 8.17
	},
	["Glades"] = {
		["List"] = 0,
		["Bonfires"] = nil,
		["MiddleUnder"] = nil,
		["Fine"] = 20,
		["Rooms"] = 4,
		["Storey"] = 60,
		["A downstairs"] = 0.9,
		["Regrow"] = 0.3,
		["Lowest"] = 55,
		["Spots"] = 11.61,
		["spur"] = 91,
		["Radius"] = { 70, 90 },
		["Out"] = { 560, 880 }
	},
	["Keep"] = {
		["Storey"] = 8,
		["ChannelFloor"] = 8,
		["ClearPaths"] = 8,
		["Tiles"] = 3
	},
	["ClearPaths"] = {
		{ config.Beginners.Path.From, config.Beginners.Path.To }
	},
	["Hills"] = {
		["hillGap"] = 16,
		["NextNumber"] = 189,
		["Hearth"] = 65,
		["Stands"] = 0.35,
		["Padding"] = 0.3,
		["PaleStone"] = 10,
		["Gold"] = 40,
		["spur"] = 5.3
	},
	["Valley"] = {
		["channelAt"] = 150,
		["hillGap"] = 90,
		["Cloth"] = 1.6,
		["Gold"] = 150
	},
	["EdgeRocks"] = {
		["mountainSetup"] = nil,
		["hillGap"] = nil,
		["Talismans"] = nil,
		["Noren"] = 0.85,
		["spur"] = 89,
		["Size"] = { 20, 32 },
		["Height"] = { 16, 30 },
		["Depth"] = { 12, 20 }
	},
	["Belt"] = {
		["channelAt"] = 20,
		["Stream"] = 70,
		["Padding"] = 0.6
	},
	["Safe"] = {
		["Segments"] = nil,
		["Layers"] = 8,
		["Ripple"] = nil,
		["Corners"] = {
			Vector2.new(-106.7, 110.7),
			Vector2.new(-84.7, 85.5),
			Vector2.new(62.3, 101),
			Vector2.new(65.6, 168.9),
			Vector2.new(62.4, 175.3),
			Vector2.new(54.4, 183.3),
			Vector2.new(43, 191.1),
			Vector2.new(25.3, 198.5),
			Vector2.new(1.6, 205.2),
			Vector2.new(-25.9, 205.2)
		},
		["Stones"] = {
			["Water"] = 2.5,
			["Embers"] = nil,
			["ToriiWay"] = nil,
			["Speed"] = nil,
			["clear"] = 0.3,
			["Bonfire"] = 0.06,
			["Bamboo"] = 0.15,
			["Below"] = 1.4,
			["Shown"] = 3,
			["Slabs"] = 1.2,
			["Carpet"] = 3.5,
			["spur"] = 101,
			["Long"] = { 1.5, 2.1 },
			["Wide"] = { 1, 1.35 },
			["Rise"] = { 0.28, 0.42 }
		}
	},
	["Grey"] = {
		["Platform"] = nil,
		["Shoulders"] = nil,
		["Ambient"] = nil,
		["clone"] = nil,
		["Variants"] = nil,
		["Branchy"] = nil,
		["Trunk"] = Color3.fromRGB(78, 72, 70),
		["Sakura"] = Color3.fromRGB(214, 190, 200),
		["Pine"] = Color3.fromRGB(112, 128, 118),
		["Rock"] = Color3.fromRGB(104, 106, 110),
		["Floor"] = Color3.fromRGB(236, 238, 242),
		["Mud"] = Color3.fromRGB(58, 50, 44)
	}
}

if value then
	local Forest = config.Forest
	Forest.River = {
		["Feature"] = nil,
		["shrinePath"] = 22,
		["Safe"] = 12,
		["DeadVariants"] = 26,
		["Sakura2"] = 6,
		["Pine2"] = nil,
		["Valley"] = nil,
		["Ground"] = nil,
		["Slate"] = nil,
		["Petals"] = 6,
		["Parent"] = nil,
		["Line"] = MapPlan.River,
		["Boulders"] = {
			["mountainSetup"] = nil,
			["hillGap"] = nil,
			["Passes"] = 5,
			["MiddleUnder"] = 2,
			["spur"] = 113,
			["Size"] = { 6, 11 },
			["Height"] = { 5, 10 }
		},
		["Rocks"] = {
			["Passes"] = 75,
			["LayerLift"] = 0.6,
			["mountainSetup"] = nil,
			["LayerShift"] = nil,
			["spur"] = 131,
			["Size"] = { 4, 8 },
			["Above"] = { 1, 3 }
		},
		["Foam"] = {
			["mountainSetup"] = nil,
			["Bark"] = 26,
			["SlateIn"] = 4,
			["Size"] = { 1.8, 4.8 }
		},
		["Flow"] = {
			["Passes"] = 16,
			["NearChance"] = 22,
			["Most"] = 0.7,
			["Layers"] = 15,
			["OuterTrees"] = nil,
			["Bark"] = 7,
			["mountainSetup"] = 0.9,
			["Speed"] = { 7, 11 }
		},
		["Look"] = {
			["X1"] = nil,
			["Groves"] = 0.35,
			["HideFrom"] = 0.25,
			["PerFrame"] = 0.06,
			["Build"] = 9,
			["Color"] = Color3.fromRGB(30, 52, 58)
		}
	}
	Forest.Bridge = {
		["SakuraShare"] = nil,
		["Overhang"] = 62,
		["Weather"] = 14,
		["ShakePace"] = 2,
		["Lean"] = 3,
		["Period"] = 3,
		["BushPeriod"] = 5,
		["BushMost"] = nil,
		["Rain"] = nil,
		["At"] = MapPlan.Bridge,
		["Approach"] = {
			["Water"] = 3.4,
			["Rock"] = 10
		},
		["Village"] = {
			["Pace"] = 109
		}
	}
	Forest.East = {
		["PlotRise"] = 0.3,
		["SnowAbove"] = nil,
		["Fuji"] = 30,
		["Rock"] = 8,
		["ClockTime"] = nil,
		["GeographicLatitude"] = nil,
		["key"] = nil,
		["Dirt"] = Color3.fromRGB(56, 46, 38),
		["Ruins"] = {
			["List"] = 12,
			["mountainSetup"] = nil,
			["Bloom"] = 1.6,
			["hillGap"] = nil,
			["Glare"] = 26,
			["spur"] = 127,
			["Size"] = {
				{ 22, 40 },
				{ 18, 30 }
			},
			["Height"] = { 4, 14 }
		},
		["Plots"] = {
			["List"] = 8,
			["mountainSetup"] = nil,
			["Lighting"] = 5,
			["Glare"] = 18,
			["spur"] = 131,
			["Size"] = {
				{ 26, 40 },
				{ 18, 28 }
			}
		},
		["Stone"] = Color3.fromRGB(112, 104, 96)
	}
	Forest.Mountain = {
		["AlwaysFogLive"] = nil,
		["Keys"] = nil,
		["Sky"] = nil,
		["Impact"] = 600,
		["StarCount"] = nil,
		["SunAngularSize"] = 60,
		["Boards"] = nil,
		["MoonAngularSize"] = 2.8,
		["BrightnessRange"] = 12,
		["SkyLightRange"] = 1.2,
		["DeckDensity"] = 24,
		["DensityRange"] = 1.5,
		["DayNight"] = 0.35,
		["Breeze"] = 70,
		["Bloom"] = 260,
		["Pines"] = 8,
		["Gust"] = nil,
		["Foot"] = MapPlan.Mountain.Foot,
		["Slopes"] = MapPlan.Mountain.Slopes,
		["TopArea"] = MapPlan.Mountain.TopArea,
		["Ridge"] = {
			["MiddleUnder"] = nil,
			["Wind"] = nil,
			["Length"] = nil,
			["Variants"] = 170,
			["Darken"] = 40,
			["Exposure"] = 220,
			["AirNone"] = 2,
			["Whiteout"] = 2.6,
			["NearSize"] = 0.75,
			["FarFlakes"] = 2.6,
			["FarSize"] = 24,
			["WindSpeed"] = 34,
			["spur"] = 7,
			["Out"] = { 10, 50 },
			["Peaks"] = {
				{ 0.12, 300 },
				{ 0.27, 360 },
				{ 0.45, 600 },
				{ 0.56, 540 },
				{ 0.72, 400 },
				{ 0.88, 330 }
			},
			["Shoulders"] = { 0.9, 1.6 }
		},
		["Ledge"] = {
			["hillGap"] = 200,
			["Room"] = 3,
			["Embers"] = 110,
			["GustVolume"] = 50,
			["AirFull"] = 40
		},
		["Cloud"] = {
			["BedSound"] = true,
			["MoveOutAfter"] = false,
			["Passes"] = 40,
			["channelAt"] = 15,
			["Impact"] = nil,
			["AirLight"] = 200,
			["Night"] = 30,
			["Patch"] = 0.6,
			["EnvDiffuse"] = 200,
			["Stage"] = 40,
			["EnvSpecular"] = nil,
			["AirLead"] = nil,
			["LowClouds"] = 0.5,
			["Mist"] = nil,
			["PuffsFrom"] = 0.76,
			["spur"] = 19,
			["Top"] = { 120, 220 },
			["Beam"] = {
				["ShelterCells"] = -15,
				["Overhang"] = 190,
				["Rock"] = 0
			},
			["Puffs"] = {
				["Gravel"] = nil,
				["Stone"] = nil,
				["mountainSetup"] = nil,
				["NearBox"] = nil,
				["Bark"] = 0.3,
				["OuterTrees"] = nil,
				["Rock"] = 0.1,
				["Rows"] = {
					{
						["ShelterCells"] = -10,
						["SakuraShare"] = 0.25
					},
					{
						["ShelterCells"] = -20,
						["SakuraShare"] = 0.55
					},
					{
						["ShelterCells"] = -30,
						["SakuraShare"] = 0.85
					}
				},
				["Box"] = {
					["GustVolume"] = 20,
					["SplashBox"] = 20
				},
				["Size"] = { 34, 52 },
				["Life"] = { 26, 40 },
				["Speed"] = { 0.3, 1 }
			},
			["Colour"] = Color3.fromRGB(255, 255, 255)
		}
	}
	Forest.Range = {
		["Feature"] = nil,
		["SplashDrops"] = 6,
		["MiddleUnder"] = 80,
		["WetDarken"] = 30,
		["AirLight"] = 600,
		["WetShine"] = nil,
		["WetIn"] = 750,
		["AirFull"] = 150,
		["Sound"] = 1.3,
		["Volume"] = nil,
		["LowCloudColor"] = nil,
		["Stands"] = nil,
		["Strikes"] = nil,
		["CloudBase"] = 1.7,
		["AlwaysFogLive"] = 850,
		["GlowColor"] = 185,
		["GlowClear"] = 40,
		["Jag"] = 60,
		["Branches"] = 4.5,
		["BranchLength"] = 8,
		["Pines"] = 8,
		["spur"] = 23,
		["Line"] = {
			{ 2, 1010 },
			{ 16, 1000 },
			{ 30, 990 },
			{ 44, 978 },
			{ 55, 960 },
			{ 65, 956 },
			{ 75, 950 },
			{ 85, 950 },
			{ 95, 953 },
			{ 105, 974 },
			{ 115, 1002 },
			{ 125, 1012 },
			{ 135, 1002 },
			{ 145, 978 },
			{ 155, 975 },
			{ 170, 980 },
			{ 185, 985 },
			{ 200, 1010 },
			{ 215, 1035 },
			{ 225, 1050 },
			{ 235, 995 },
			{ 245, 970 },
			{ 260, 965 },
			{ 275, 965 },
			{ 288, 970 },
			{ 302, 985 },
			{ 318, 1000 }
		},
		["High"] = { 250, 420 },
		["Ridges"] = {
			["LightRange"] = 130,
			["Most"] = 200,
			["LightColor"] = 4,
			["BoltTime"] = 0.3,
			["Impact"] = 1,
			["Fine"] = 0.35,
			["Flash"] = 0.7
		},
		["Warp"] = {
			["mountainSetup"] = 70,
			["NextNumber"] = 450
		},
		["Detail"] = {
			["mountainSetup"] = 3,
			["NextNumber"] = 28
		},
		["Gorge"] = {
			["shrinePath"] = 34,
			["Gold"] = 60,
			["FarSpeed"] = 120,
			["Variants"] = 3,
			["OnsetLoudness"] = 150
		}
	}
	Forest.Hill = {
		["Impact"] = 85,
		["Orbit"] = 2,
		["Rock"] = 8,
		["Pull"] = nil,
		["PullIn"] = false,
		["PullAround"] = nil,
		["Catch"] = 20,
		["Regrow"] = 4,
		["Lowest"] = 40,
		["Transparency"] = 0.245,
		["DeadCatch"] = 0.14,
		["RideSpin"] = 140,
		["WindSpeed"] = 4,
		["MaxRide"] = 22,
		["Peak"] = 8,
		["KillHeight"] = 9,
		["Throw"] = nil,
		["ThrowUp"] = nil,
		["Recatch"] = nil,
		["BaseRadius"] = nil,
		["Edge"] = {
			Vector2.new(-344.9, -390.2),
			Vector2.new(-339.4, -360.2),
			Vector2.new(-314.9, -330.2),
			Vector2.new(-308.9, -320.2),
			Vector2.new(-306.4, -310.2),
			Vector2.new(-325.7, -230.2),
			Vector2.new(-344.8, -190.2),
			Vector2.new(-350.8, -170.2),
			Vector2.new(-352.2, -150.2),
			Vector2.new(-350.4, -120.2),
			Vector2.new(-346, -90.2),
			Vector2.new(-339.8, -70.2),
			Vector2.new(-338.8, -40.2),
			Vector2.new(-342.8, -20.2),
			Vector2.new(-357, 9.8),
			Vector2.new(-357.2, 39.8),
			Vector2.new(-364.6, 89.8),
			Vector2.new(-362.5, 99.8),
			Vector2.new(-356.8, 109.8),
			Vector2.new(-330.4, 139.8),
			Vector2.new(-312.1, 169.8),
			Vector2.new(-300.9, 229.8),
			Vector2.new(-299.3, 249.8),
			Vector2.new(-299.9, 259.8),
			Vector2.new(-306.4, 269.8),
			Vector2.new(-345.3, 299.8),
			Vector2.new(-353.6, 309.8),
			Vector2.new(-356.5, 319.8),
			Vector2.new(-354.5, 349.8),
			Vector2.new(-360.6, 369.8),
			Vector2.new(-361, 389.8)
		},
		["LadderAt"] = Vector2.new(-320, 175),
		["UnderBuildings"] = {
			[913] = 12
		},
		["Pad"] = {
			["Fuji"] = 4,
			["Gold"] = 14,
			[915] = nil,
			["For"] = {
				[913] = true
			}
		},
		["LipSnow"] = {
			["mountainSetup"] = nil,
			["Passes"] = 5,
			[918] = 0.5,
			["ShelterCells"] = 7,
			["MiddleUnder"] = 1,
			[919] = 0.3,
			[920] = 10,
			["Orbit"] = 16,
			["spur"] = 41,
			["Size"] = { 6, 13 }
		},
		["FaceRocks"] = {
			["ToriiWay"] = nil,
			[922] = nil,
			["GustVolume"] = nil,
			[923] = 0.4,
			["LightRange"] = 7,
			["SplashBox"] = 8,
			["Bonfire"] = 0.6,
			[919] = 0.4,
			["Rock"] = 16,
			["Orbit"] = 14,
			["spur"] = 43,
			["Wide"] = { 8, 20 },
			["Tall"] = { 6, 15 },
			["Deep"] = { 6, 13 }
		}
	}
	Forest.Temple = {
		[926] = nil,
		[927] = nil,
		[928] = 0,
		["Rock"] = 16,
		[929] = nil,
		[930] = nil,
		[931] = nil,
		[932] = nil,
		[933] = nil,
		[934] = nil,
		[935] = 50,
		[936] = nil,
		[937] = true,
		[938] = nil,
		[939] = nil,
		[940] = nil,
		[941] = nil,
		[942] = nil,
		[943] = nil,
		[944] = 1.6,
		[945] = nil,
		["insert"] = nil,
		[946] = nil,
		["Variants"] = nil,
		[947] = nil,
		["Plot"] = MapPlan.Temple.Plot,
		["Grounds"] = MapPlan.Temple.Grounds,
		["Middle"] = Vector2.new(-525, -30),
		["Buildings"] = {
			{
				["WallHats"] = "A",
				["boxDistance"] = nil,
				["mountainSetup"] = nil,
				["clear"] = 90,
				["Seed"] = "Main",
				["cliffX"] = nil,
				["hillGap"] = 30,
				["TreesTo"] = 10,
				[952] = 20,
				["Speed"] = 28,
				[953] = nil,
				[954] = nil,
				[955] = nil,
				[956] = nil,
				["Centre"] = Vector2.new(-366.5, -48),
				["Size"] = Vector2.new(150, 131),
				["Faces"] = Vector2.new(-250, -48),
				["Doors"] = {
					{
						["AirNone"] = 2,
						[959] = 21
					}
				},
				["Platform"] = {
					["GustVolume"] = 46,
					["ToriiWay"] = 60,
					[961] = 14,
					[962] = nil,
					["Walks"] = { 1, -1 }
				},
				["Balcony"] = {
					["MiddleUnder"] = 16,
					["ToriiWay"] = 60
				},
				["Stair"] = {
					["ToriiWay"] = 8,
					["forestGround"] = 48,
					[965] = -26,
					[967] = 22.4,
					["CloudBase"] = 0.75
				}
			},
			{
				["WallHats"] = "B",
				["boxDistance"] = nil,
				["mountainSetup"] = nil,
				["clear"] = 0,
				["Seed"] = "Hall",
				["hillGap"] = 20,
				["TreesTo"] = 4,
				["Speed"] = 20,
				[972] = "Armoury",
				[974] = nil,
				["Centre"] = Vector2.new(-382.3, -201),
				["Size"] = Vector2.new(143, 94),
				["Bare"] = { 4 }
			},
			{
				["WallHats"] = "C",
				["boxDistance"] = nil,
				["mountainSetup"] = nil,
				["clear"] = -8.7,
				["Seed"] = "Hall",
				["hillGap"] = 20,
				["TreesTo"] = 4,
				["Speed"] = 18,
				[972] = "Library",
				["Centre"] = Vector2.new(-548, -189.8),
				["Size"] = Vector2.new(130.2, 76.5)
			},
			{
				["WallHats"] = "D",
				["boxDistance"] = nil,
				["mountainSetup"] = nil,
				["clear"] = -81.1,
				["Seed"] = "Hall",
				["hillGap"] = 20,
				["TreesTo"] = 4,
				["Speed"] = 20,
				["OuterWall"] = nil,
				[972] = "Hearth",
				["Centre"] = Vector2.new(-674.8, -27.1),
				["Size"] = Vector2.new(184.1, 85),
				["Door"] = {
					["SakuraShare"] = 6
				}
			},
			{
				["WallHats"] = "F",
				["boxDistance"] = nil,
				["mountainSetup"] = nil,
				["clear"] = -4.1,
				["Seed"] = "Hall",
				["hillGap"] = 20,
				["TreesTo"] = 4,
				["Speed"] = 18,
				[972] = "Tea",
				[974] = nil,
				["Centre"] = Vector2.new(-406.6, 106.4),
				["Size"] = Vector2.new(146.8, 93.3),
				["Bare"] = { 3 }
			}
		},
		["Walls"] = {
			{
				Vector2.new(-662, -118),
				Vector2.new(-640, -145),
				Vector2.new(-615, -168),
				Vector2.new(-603, -180)
			},
			{ Vector2.new(-495, -198.3), Vector2.new(-440, -201) },
			{
				Vector2.new(-603.9, 123.1),
				Vector2.new(-626.8, 113.8),
				Vector2.new(-648.8, 89.8),
				Vector2.new(-654.8, 86.8),
				Vector2.new(-662.5, 76.8),
				Vector2.new(-666.4, 69.8),
				Vector2.new(-669.5, 55.4)
			},
			{
				Vector2.new(-561.7, 134.1),
				Vector2.new(-519.1, 138.6),
				Vector2.new(-505, 140),
				Vector2.new(-479.5, 136)
			}
		},
		["Bridges"] = {},
		["Paths"] = {},
		["Gate"] = { Vector2.new(-603.9, 123.1), Vector2.new(-561.7, 134.1) },
		["HallDoorsShut"] = { "D" },
		["BossArena"] = {
			Vector2.new(-489.3, 181.8),
			Vector2.new(-488.8, 199.8),
			Vector2.new(-492.8, 217.3),
			Vector2.new(-499.6, 234),
			Vector2.new(-508, 250),
			Vector2.new(-516.2, 266),
			Vector2.new(-524.7, 281.9),
			Vector2.new(-535, 296.6),
			Vector2.new(-549.7, 306.8),
			Vector2.new(-566.9, 312.3),
			Vector2.new(-584.8, 313.5),
			Vector2.new(-602.7, 311.5),
			Vector2.new(-620.1, 306.8),
			Vector2.new(-636.9, 300.3),
			Vector2.new(-653, 292.2),
			Vector2.new(-667.9, 282.1),
			Vector2.new(-681.6, 270.4),
			Vector2.new(-693.8, 257.1),
			Vector2.new(-704.5, 242.6),
			Vector2.new(-713.6, 227.1),
			Vector2.new(-719.7, 210.1),
			Vector2.new(-722.2, 192.3),
			Vector2.new(-720.2, 174.4),
			Vector2.new(-713, 158),
			Vector2.new(-701.4, 144.2),
			Vector2.new(-687, 133.5),
			Vector2.new(-672.5, 123.3),
			Vector2.new(-655, 122.3),
			Vector2.new(-635.7, 113.3),
			Vector2.new(-611.2, 122.7),
			Vector2.new(-594.1, 130.5),
			Vector2.new(-580.4, 134),
			Vector2.new(-566, 136.3),
			Vector2.new(-547.9, 139),
			Vector2.new(-519.9, 142.9),
			Vector2.new(-503.3, 149.1),
			Vector2.new(-494.9, 164.7)
		},
		["BossArenaTrees"] = {
			[1078] = nil,
			["Pull"] = 20,
			[1079] = 12,
			["Grown"] = {
				Vector2.new(-502.2, 183.5),
				Vector2.new(-510.5, 205.9),
				Vector2.new(-522.9, 224.5),
				Vector2.new(-539.3, 238),
				Vector2.new(-557.8, 245.6),
				Vector2.new(-576.5, 247.8),
				Vector2.new(-593.8, 247.9),
				Vector2.new(-611.3, 248),
				Vector2.new(-629.6, 245.2),
				Vector2.new(-647.5, 237.1),
				Vector2.new(-663, 223.5),
				Vector2.new(-672.9, 204.9),
				Vector2.new(-679.8, 183.3),
				Vector2.new(-678.6, 161.5),
				Vector2.new(-666.8, 141.7),
				Vector2.new(-655, 122.3),
				Vector2.new(-635.7, 113.3),
				Vector2.new(-611.2, 122.7),
				Vector2.new(-594.1, 130.5),
				Vector2.new(-580.4, 134),
				Vector2.new(-566, 136.3),
				Vector2.new(-547.9, 139),
				Vector2.new(-519.9, 142.9),
				Vector2.new(-500.6, 158.7)
			}
		},
		["Road"] = {
			[1109] = nil,
			["Vector2"] = nil,
			[1079] = nil,
			[1110] = 3,
			["Mist"] = nil,
			["Corners"] = nil,
			["Pieces"] = {
				{
					{ -579, 245, 15.5 },
					{ -580.9, 259, 15.5 },
					{ -578.6, 265.1, 15.5 },
					{ -576, 273.2, 11.9 },
					{ -575.1, 280.1, 11.9 },
					{ -575, 287.6, 11.9 },
					{ -573.7, 295.4, 10.9 },
					{ -571.7, 302.8, 9.9 },
					{ -571.5, 310.8, 9.4 },
					{ -569.4, 318.5, 9.2 },
					{ -565.5, 325.4, 9.2 },
					{ -562, 332.5, 9.2 },
					{ -557, 339, 9.1 },
					{ -553.8, 346.4, 9 },
					{ -552, 354.4, 8.9 },
					{ -549, 361.8, 9 },
					{ -546.7, 369.6, 9 },
					{ -544.6, 377.6, 8.8 },
					{ -540.3, 384.5, 9 },
					{ -535.8, 391.2, 9 },
					{ -532.2, 398.9, 9.1 },
					{ -526.7, 405, 9.1 },
					{ -520.5, 410.4, 9 },
					{ -514.5, 415.9, 8.8 },
					{ -508.2, 421, 9 },
					{ -502.3, 426.7, 9 },
					{ -495.6, 431.5, 9 },
					{ -487.9, 435.1, 9 },
					{ -480.2, 438.2, 9 },
					{ -472.5, 441.3, 8.9 },
					{ -464.5, 443.1, 8.6 },
					{ -456.1, 442.5, 6.6 },
					{ -448.5, 445.1, 6.8 },
					{ -440.8, 447.7, 7.1 },
					{ -433.2, 450.2, 7.3 },
					{ -425.6, 452.8, 7.5 },
					{ -417.9, 455.4, 7.8 },
					{ -410.3, 458, 8 },
					{ -402, 459, 8.9 },
					{ -393.8, 459, 8.9 },
					{ -385.8, 459.1, 8.9 },
					{ -377.7, 459.1, 8.9 },
					{ -369.7, 459.1, 8.9 },
					{ -361.7, 458.6, 8.9 },
					{ -353.6, 457.9, 8.9 },
					{ -345.6, 457, 8.9 },
					{ -337.5, 456.5, 8.8 },
					{ -329.5, 455.2, 8.9 },
					{ -321.5, 454, 9 },
					{ -313.7, 452.2, 8.9 },
					{ -306, 449.9, 8.9 },
					{ -298.1, 448, 8.9 },
					{ -290.1, 445.7, 8.9 },
					{ -282.5, 442.8, 8.9 },
					{ -275.2, 439.2, 8.8 },
					{ -268.2, 435.2, 8.8 },
					{ -261.2, 431.3, 8.9 },
					{ -254.2, 427.6, 8.9 },
					{ -247.3, 423.8, 8.9 },
					{ -240.4, 420.5, 9 },
					{ -233.4, 417.2, 9.4 },
					{ -225.1, 416, 9.4 },
					{ -218.3, 418.4, 7.8 },
					{ -219.7, 410, 7 }
				},
				{
					{ -190.3, 380, 7 },
					{ -185.4, 374, 9.5 },
					{ -181.2, 367, 9.5 },
					{ -177.5, 360.2, 10 },
					{ -173.3, 353.5, 10.1 },
					{ -168.4, 347, 10.2 },
					{ -164, 340, 10.8 },
					{ -159.8, 332.6, 12.9 },
					{ -154.5, 325.4, 15.6 },
					{ -150.1, 317.6, 18.4 },
					{ -145.2, 309.7, 22 },
					{ -140.7, 302.3, 25.5 },
					{ -137.4, 296, 27.8 },
					{ -135.5, 287.7, 29.8 },
					{ -133, 281.3, 31.6 },
					{ -128.5, 274.5, 32.8 },
					{ -127.1, 273, 30 }
				}
			},
			["Lanterns"] = {
				{ Vector2.new(-227.5, 429.4), Vector2.new(-229.3, 416.6) },
				{ Vector2.new(-264.4, 447.2), Vector2.new(-270.5, 436.5) },
				{ Vector2.new(-310, 464), Vector2.new(-313.6, 452.2) },
				{ Vector2.new(-358, 470.7), Vector2.new(-359.1, 458.4) },
				{ Vector2.new(-497.8, 444.3), Vector2.new(-492.5, 432.9) },
				{ Vector2.new(-537.2, 412.2), Vector2.new(-527.8, 403.7) },
				{ Vector2.new(-560.5, 366.9), Vector2.new(-548.5, 363.3) },
				{ Vector2.new(-578.5, 328.1), Vector2.new(-567.5, 321.9) }
			},
			["Stands"] = {
				Vector2.new(-598.4, 250.4),
				Vector2.new(-561.7, 255.4),
				Vector2.new(-590.7, 276),
				Vector2.new(-561.1, 272.1),
				Vector2.new(-586.9, 299.5),
				Vector2.new(-560.2, 292.3)
			},
			["Colour"] = Color3.fromRGB(50, 47, 48),
			["Snow"] = {
				[1303] = 9,
				[1304] = 4.5,
				[1305] = 0.5,
				[929] = -0.32,
				["Pull"] = 0.02,
				[1308] = 5,
				[1309] = 7,
				[1310] = 0.34,
				[1312] = 3,
				[1313] = 0.6,
				[1314] = nil,
				["IceColour"] = Color3.fromRGB(150, 160, 170)
			}
		},
		["Courtyard"] = {
			[1316] = "Bridge",
			["boxDistance"] = nil,
			[1317] = 8,
			["Padding"] = 0.6,
			[1318] = nil,
			["Storey"] = nil,
			[1319] = nil,
			["Thunder"] = nil,
			["Centre"] = Vector2.new(-562, -40),
			["Stage"] = {
				["ToriiWay"] = 84,
				["Embers"] = 108,
				["Speed"] = 2.5,
				[956] = 30
			},
			["Ring"] = {
				["Bonfires"] = 54
			},
			["Noh"] = {
				["mountainSetup"] = 64,
				["Thunder"] = 14,
				["Sakura2"] = 8,
				["hillGap"] = 18,
				["Speed"] = 13,
				[1326] = 8
			},
			["Bridge"] = {
				["boxDistance"] = nil,
				["ToriiWay"] = 84,
				[1328] = 6,
				["Noren"] = 8,
				["FarSpeed"] = 120,
				["Vector2"] = false,
				["Centre"] = Vector2.new(-549, -40)
			}
		},
		["Yard"] = {
			[1330] = nil,
			[929] = nil,
			[933] = nil,
			["Vector2"] = nil,
			[1331] = nil,
			[1332] = nil,
			[1333] = nil,
			[1334] = nil,
			[1335] = nil,
			["boxDistance"] = nil,
			[1336] = false,
			[1337] = nil,
			["Looks"] = {
				[1339] = "Arena",
				[1341] = "Pulley",
				["ClearPaths"] = "Flag",
				["Ambient"] = "Forest",
				[1344] = "Bush",
				[1336] = "Talismans",
				["boxDistance"] = "Bell"
			},
			["Middle"] = Vector2.new(-549, -40),
			["Paths"] = {},
			["Lanterns"] = {
				Vector2.new(-489.7, -156.2),
				Vector2.new(-385.4, -145.9),
				Vector2.new(-589.5, -142.1),
				Vector2.new(-434, -132.2),
				Vector2.new(-510.6, -115),
				Vector2.new(-586, -99.3),
				Vector2.new(-631.2, 2.7),
				Vector2.new(-588, 9),
				Vector2.new(-512, 38.7),
				Vector2.new(-422.8, 52.2),
				Vector2.new(-380.6, 53.5),
				Vector2.new(-641.2, 57.6),
				Vector2.new(-607.1, 88.1),
				Vector2.new(-546.6, 105)
			},
			["Wells"] = {
				{
					["SakuraShare"] = nil,
					["cliffX"] = nil,
					["At"] = Vector2.new(-616, -126.6),
					["Faces"] = Vector2.new(-622.2, -118.7)
				}
			},
			["Pines"] = {
				Vector2.new(-468, -182.7),
				Vector2.new(-490, -117.9),
				Vector2.new(-607.1, -96.2),
				Vector2.new(-611.5, -5.1),
				Vector2.new(-492, 37.2),
				Vector2.new(-494.3, 122),
				Vector2.new(-521.5, 122.7)
			},
			["Camellias"] = {
				Vector2.new(-619.4, -149.6),
				Vector2.new(-641.8, -127.6),
				Vector2.new(-625.2, -14.4),
				Vector2.new(-600.5, -1),
				Vector2.new(-476.9, 41),
				Vector2.new(-644.8, 81),
				Vector2.new(-634.9, 87.1),
				Vector2.new(-626.3, 93.3),
				Vector2.new(-509.7, 123.1)
			},
			["Woodpiles"] = {
				{
					["SakuraShare"] = nil,
					["cliffX"] = nil,
					["At"] = Vector2.new(-509.4, 99.6),
					["Faces"] = Vector2.new(-514.8, 91.2)
				}
			},
			["Targets"] = {
				Vector2.new(-523.1, -146.7),
				Vector2.new(-510.8, -148.4),
				Vector2.new(-503.1, -151.6),
				Vector2.new(-502.3, 42.7),
				Vector2.new(-491.2, 45.8),
				Vector2.new(-479.7, 48.7)
			},
			["Centre"] = {
				["SakuraShare"] = nil,
				["cliffX"] = nil,
				["At"] = Vector2.new(-628, 71),
				["Faces"] = Vector2.new(-617.4, 54)
			},
			["Cut"] = {
				[1409] = 60,
				[1410] = 0.4,
				[1411] = 0.35,
				[1412] = 0.1
			}
		},
		["Rampart"] = {
			["hillGap"] = 10,
			[961] = 5,
			["Lean"] = 4,
			[1414] = 8,
			[1415] = 5
		},
		["Gatehouse"] = {
			["GustVolume"] = 32,
			["hillGap"] = 27,
			["ChannelFloor"] = 25,
			[1418] = 10,
			[1326] = 10,
			[952] = 15,
			["Speed"] = 18,
			["Impact"] = nil,
			["Top"] = {
				["LightRange"] = 44,
				["Most"] = 28,
				["LayerShift"] = 18
			}
		},
		["Spawns"] = {
			{
				["SakuraShare"] = nil,
				["cliffX"] = nil,
				["At"] = Vector2.new(-585, -128),
				["Faces"] = Vector2.new(-549, -40)
			},
			{
				["SakuraShare"] = nil,
				["cliffX"] = nil,
				["At"] = Vector2.new(-540, -140),
				["Faces"] = Vector2.new(-549, -40)
			},
			{
				["SakuraShare"] = nil,
				["cliffX"] = nil,
				["At"] = Vector2.new(-428, -140),
				["Faces"] = Vector2.new(-549, -40)
			},
			{
				["SakuraShare"] = nil,
				["cliffX"] = nil,
				["At"] = Vector2.new(-616, 24),
				["Faces"] = Vector2.new(-549, -40)
			},
			{
				["SakuraShare"] = nil,
				["cliffX"] = nil,
				["At"] = Vector2.new(-548, 36),
				["Faces"] = Vector2.new(-549, -40)
			},
			{
				["SakuraShare"] = nil,
				["cliffX"] = nil,
				["At"] = Vector2.new(-600, 80),
				["Faces"] = Vector2.new(-549, -40)
			},
			{
				["SakuraShare"] = nil,
				["cliffX"] = nil,
				["At"] = Vector2.new(-525, 85),
				["Faces"] = Vector2.new(-549, -40)
			}
		},
		["RoomSpawns"] = {
			[1421] = 3,
			[1422] = nil,
			["Rooms"] = {
				{
					[1424] = "A",
					[1425] = "Storey",
					["WallHats"] = "A downstairs",
					["hillGap"] = 43,
					[1427] = nil,
					[1428] = nil,
					["Also"] = { "FrontBalcony" },
					["Spots"] = {
						{
							["SakuraShare"] = nil,
							["cliffX"] = nil,
							[929] = true,
							["At"] = Vector2.new(-366, -49),
							["Faces"] = Vector2.new(-418, -48)
						},
						{
							["SakuraShare"] = nil,
							["cliffX"] = nil,
							["At"] = Vector2.new(-408, -99),
							["Faces"] = Vector2.new(-366, -49)
						},
						{
							["SakuraShare"] = nil,
							["cliffX"] = nil,
							["At"] = Vector2.new(-366, -99),
							["Faces"] = Vector2.new(-366, -49)
						},
						{
							["SakuraShare"] = nil,
							["cliffX"] = nil,
							["At"] = Vector2.new(-336, -99),
							["Faces"] = Vector2.new(-366, -49)
						},
						{
							["SakuraShare"] = nil,
							["cliffX"] = nil,
							["At"] = Vector2.new(-408, 3),
							["Faces"] = Vector2.new(-366, -49)
						},
						{
							["SakuraShare"] = nil,
							["cliffX"] = nil,
							["At"] = Vector2.new(-328, -47),
							["Faces"] = Vector2.new(-366, -49)
						},
						{
							["SakuraShare"] = nil,
							["cliffX"] = nil,
							["At"] = Vector2.new(-301, -70),
							["Faces"] = Vector2.new(-301, -26)
						},
						{
							["SakuraShare"] = nil,
							["cliffX"] = nil,
							["At"] = Vector2.new(-301, -26),
							["Faces"] = Vector2.new(-301, -70)
						}
					}
				},
				{
					[1424] = "A",
					[1425] = "UpperStorey",
					["WallHats"] = "A upstairs",
					["hillGap"] = 22,
					[1427] = nil,
					[1428] = nil,
					["Also"] = { "Balcony" },
					["Spots"] = {
						{
							["SakuraShare"] = nil,
							["cliffX"] = nil,
							[929] = true,
							["At"] = Vector2.new(-367, -49),
							["Faces"] = Vector2.new(-340, -20)
						},
						{
							["SakuraShare"] = nil,
							["cliffX"] = nil,
							["At"] = Vector2.new(-389, -81),
							["Faces"] = Vector2.new(-367, -49)
						},
						{
							["SakuraShare"] = nil,
							["cliffX"] = nil,
							["At"] = Vector2.new(-343, -81),
							["Faces"] = Vector2.new(-367, -49)
						},
						{
							["SakuraShare"] = nil,
							["cliffX"] = nil,
							["At"] = Vector2.new(-393, -15),
							["Faces"] = Vector2.new(-367, -49)
						},
						{
							["SakuraShare"] = nil,
							["cliffX"] = nil,
							["At"] = Vector2.new(-367, -17),
							["Faces"] = Vector2.new(-367, -49)
						}
					}
				},
				{
					[1424] = "B",
					[1425] = "Storey",
					["WallHats"] = "B",
					["hillGap"] = 20,
					[1428] = nil,
					["Spots"] = {
						{
							["SakuraShare"] = nil,
							["cliffX"] = nil,
							[929] = true,
							["At"] = Vector2.new(-382, -201),
							["Faces"] = Vector2.new(-382, -166)
						},
						{
							["SakuraShare"] = nil,
							["cliffX"] = nil,
							["At"] = Vector2.new(-427, -225),
							["Faces"] = Vector2.new(-382, -201)
						},
						{
							["SakuraShare"] = nil,
							["cliffX"] = nil,
							["At"] = Vector2.new(-338, -225),
							["Faces"] = Vector2.new(-382, -201)
						},
						{
							["SakuraShare"] = nil,
							["cliffX"] = nil,
							["At"] = Vector2.new(-427, -177),
							["Faces"] = Vector2.new(-382, -201)
						},
						{
							["SakuraShare"] = nil,
							["cliffX"] = nil,
							["At"] = Vector2.new(-338, -177),
							["Faces"] = Vector2.new(-382, -201)
						}
					}
				},
				{
					[1424] = "C",
					[1425] = "Storey",
					["WallHats"] = "C",
					["hillGap"] = 20,
					[1428] = nil,
					["Spots"] = {
						{
							["SakuraShare"] = nil,
							["cliffX"] = nil,
							[929] = true,
							["At"] = Vector2.new(-548, -190),
							["Faces"] = Vector2.new(-544, -162)
						},
						{
							["SakuraShare"] = nil,
							["cliffX"] = nil,
							["At"] = Vector2.new(-590, -201),
							["Faces"] = Vector2.new(-548, -190)
						},
						{
							["SakuraShare"] = nil,
							["cliffX"] = nil,
							["At"] = Vector2.new(-511, -213),
							["Faces"] = Vector2.new(-548, -190)
						},
						{
							["SakuraShare"] = nil,
							["cliffX"] = nil,
							["At"] = Vector2.new(-585, -167),
							["Faces"] = Vector2.new(-548, -190)
						},
						{
							["SakuraShare"] = nil,
							["cliffX"] = nil,
							["At"] = Vector2.new(-506, -179),
							["Faces"] = Vector2.new(-548, -190)
						}
					}
				},
				{
					[1424] = "F",
					[1425] = "Storey",
					["WallHats"] = "F",
					["hillGap"] = 20,
					[1428] = nil,
					["Spots"] = {
						{
							["SakuraShare"] = nil,
							["cliffX"] = nil,
							[929] = true,
							["At"] = Vector2.new(-407, 106),
							["Faces"] = Vector2.new(-409, 71)
						},
						{
							["SakuraShare"] = nil,
							["cliffX"] = nil,
							["At"] = Vector2.new(-455, 86),
							["Faces"] = Vector2.new(-407, 106)
						},
						{
							["SakuraShare"] = nil,
							["cliffX"] = nil,
							["At"] = Vector2.new(-362, 80),
							["Faces"] = Vector2.new(-407, 106)
						},
						{
							["SakuraShare"] = nil,
							["cliffX"] = nil,
							["At"] = Vector2.new(-451, 133),
							["Faces"] = Vector2.new(-407, 106)
						},
						{
							["SakuraShare"] = nil,
							["cliffX"] = nil,
							["At"] = Vector2.new(-359, 127),
							["Faces"] = Vector2.new(-407, 106)
						}
					}
				}
			}
		},
		["Floor"] = {
			Vector2.new(-697.6, -117),
			Vector2.new(-662, -118),
			Vector2.new(-640, -145),
			Vector2.new(-616, -170),
			Vector2.new(-624, -228),
			Vector2.new(-482, -249),
			Vector2.new(-482, -204),
			Vector2.new(-456, -204),
			Vector2.new(-456, -256),
			Vector2.new(-290, -256),
			Vector2.new(-290, 165),
			Vector2.new(-330, 162),
			Vector2.new(-479, 162),
			Vector2.new(-479.5, 136),
			Vector2.new(-505, 140),
			Vector2.new(-519.1, 138.6),
			Vector2.new(-561.7, 134.1),
			Vector2.new(-603.9, 123.1),
			Vector2.new(-626.8, 113.8),
			Vector2.new(-648.8, 89.8),
			Vector2.new(-654.8, 86.8),
			Vector2.new(-662.5, 76.8),
			Vector2.new(-669.5, 55.4),
			Vector2.new(-722.2, 52.4)
		},
		["Colours"] = {
			[1440] = nil,
			[1441] = nil,
			["Clouds"] = nil,
			[1442] = nil,
			[1443] = nil,
			["Lanterns"] = nil,
			["key"] = nil,
			[1444] = nil,
			[1445] = nil,
			[1446] = nil,
			[1447] = nil,
			[1448] = nil,
			[1339] = nil,
			["Cover"] = nil,
			["Atmosphere"] = nil,
			[1449] = nil,
			[1450] = nil,
			[1451] = nil,
			[1452] = nil,
			["night"] = nil,
			["OutdoorAmbient"] = nil,
			["Corners"] = nil,
			["Tiles"] = Color3.fromRGB(84, 84, 86),
			["TileEnds"] = Color3.fromRGB(162, 162, 160),
			["Wood"] = Color3.fromRGB(72, 50, 38),
			["DarkWood"] = Color3.fromRGB(46, 34, 28),
			["Bars"] = Color3.fromRGB(150, 118, 86),
			["Plaster"] = Color3.fromRGB(230, 225, 212),
			["Stone"] = Color3.fromRGB(150, 147, 140),
			["PaleStone"] = Color3.fromRGB(204, 202, 196),
			["Gold"] = Color3.fromRGB(186, 152, 82),
			["Bronze"] = Color3.fromRGB(86, 74, 58),
			["Tatami"] = Color3.fromRGB(198, 188, 146),
			["Cloth"] = Color3.fromRGB(238, 234, 224),
			["Lantern"] = Color3.fromRGB(170, 48, 38),
			["Iron"] = Color3.fromRGB(52, 52, 56),
			["Paper"] = Color3.fromRGB(246, 240, 224),
			["Heri"] = Color3.fromRGB(56, 66, 50),
			["Noren"] = Color3.fromRGB(36, 48, 88),
			["Mount"] = Color3.fromRGB(64, 78, 66),
			["Coal"] = Color3.fromRGB(255, 118, 38),
			["Lacquer"] = Color3.fromRGB(28, 22, 22),
			["Blossom"] = Color3.fromRGB(240, 172, 198),
			["Snow"] = Color3.fromRGB(232, 236, 242)
		}
	}
	Forest.Stream = {
		[952] = nil,
		[1454] = nil,
		["Petals"] = 6,
		[1455] = nil,
		["Thunder"] = nil,
		[1456] = nil,
		["Upper"] = {
			[1458] = 76,
			["Talismans"] = 4,
			[1460] = 2,
			["Sakura2"] = 3,
			["Feature"] = nil,
			["Line"] = {
				{ -925, -124.7, 23.5 },
				{ -910, -124.7, 23.5 },
				{ -895, -124.7, 23.5 },
				{ -880, -124.7, 23.5 },
				{ -865, -123, 22.6 },
				{ -850, -118.9, 22.2 },
				{ -835, -115.7, 21.2 },
				{ -820, -112.1, 20.2 },
				{ -805, -108.1, 20.4 },
				{ -790, -104.3, 20.7 },
				{ -775, -101.1, 20.9 },
				{ -760, -98, 20.4 },
				{ -745, -94.4, 20.2 },
				{ -730, -90.1, 17.6 },
				{ -715, -86.2, 17.3 },
				{ -700, -81.2, 18.2 },
				{ -685, -76.9, 19.4 },
				{ -670, -72.1, 21.8 },
				{ -655, -67.3, 24.3 },
				{ -640, -63.6, 26.1 },
				{ -625, -58.9, 28.3 },
				{ -610, -54.9, 31.3 },
				{ -595, -50.9, 34.1 },
				{ -580, -45.4, 38.2 },
				{ -565, -41.3, 43.3 },
				{ -550, -39.7, 45.9 },
				{ -535, -38.2, 50.2 },
				{ -520, -37.6, 55.1 },
				{ -505, -37.2, 59.6 },
				{ -490, -38.3, 65 },
				{ -475, -39.1, 69.8 },
				{ -460, -40.7, 72 },
				{ -445, -42.5, 75.2 },
				{ -430, -43.1, 78.9 },
				{ -415, -42.9, 82.9 },
				{ -400, -43.9, 86.9 },
				{ -385, -44.6, 89.6 },
				{ -370, -45.8, 91.3 },
				{ -355, -47.4, 94.5 },
				{ -345, -46.5, 97.7 },
				{ -320, -47.4, 99.6 },
				{ -300, -47.4, 99.6 }
			}
		},
		["Lower"] = {
			[1458] = -1.5,
			["Talismans"] = 2.5,
			["Sakura2"] = 6,
			["Feature"] = nil,
			["Line"] = {
				{
					-300.9,
					-183,
					12,
					-1.5,
					6
				},
				{
					-303,
					-168,
					27,
					-1.5,
					6
				},
				{
					-309.6,
					-153,
					42,
					-1.5,
					6
				},
				{
					-318.8,
					-138,
					57,
					-1.5,
					6
				},
				{
					-319,
					-123,
					62,
					-1.5,
					6
				},
				{
					-313.5,
					-100,
					62,
					-1.5,
					6
				},
				{
					-308.2,
					-70,
					62,
					-1.5,
					6
				},
				{
					-309.7,
					-40,
					62,
					-1.5,
					6
				},
				{
					-311.5,
					-10,
					62,
					-1.5,
					6
				},
				{
					-314,
					20,
					62,
					-1.5,
					6
				},
				{
					-323.6,
					50,
					62,
					-1.5,
					6
				},
				{
					-328.5,
					80,
					62,
					-1.5,
					5
				},
				{
					-327.7,
					110,
					62,
					-1.5,
					4
				},
				{
					-325.4,
					140,
					62,
					-1.5,
					3.5
				},
				{ -307.4, 160, 45 },
				{ -286.5, 175, 28 },
				{ -267, 188, 16 },
				{ -266.6, 199.8, 10 },
				{ -264.8, 289.8, 10 },
				{ -244.5, 339.8, 10 },
				{ -240.9, 359.8, 10 },
				{ -205, 395, 10 },
				{ -149.8, 427.2, 10 },
				{ -137.8, 436.3, 10 },
				{ -53.8, 441.6, 10 },
				{ -41.8, 448.3, 10 },
				{ 6.2, 449.3, 10 },
				{ 42.2, 456.3, 10 },
				{ 78.2, 455.5, 10 },
				{ 186.2, 425, 10 },
				{ 222.2, 405.9, 10 },
				{
					270.2,
					393.5,
					10,
					-4
				},
				{
					330.2,
					395.7,
					10,
					-10
				},
				{
					354.2,
					404.8,
					10,
					-12
				}
			}
		},
		["Falls"] = {
			["channelAt"] = -147.6,
			["Stream"] = 47.4,
			["Noren"] = 15,
			["Pull"] = nil,
			[1575] = 4,
			["Edge"] = {
				-335.2,
				-329.7,
				-325,
				-321.4,
				-317.9,
				-314.8,
				-313.1,
				-313.9,
				-315,
				-318,
				-324.1,
				-331.2,
				-338.3,
				-344.2
			}
		},
		["Bridge"] = {
			["SakuraShare"] = nil,
			["Overhang"] = 12,
			["At"] = Vector2.new(-205, 395)
		},
		["Ripples"] = {
			["Layers"] = 9,
			["ToriiWay"] = 1.05,
			[1590] = 6,
			[1591] = nil,
			["Layers"] = {
				{
					["WallHats"] = "Ripple",
					[1594] = "rbxassetid://76860732242492",
					[1596] = 32,
					["Padding"] = 0.14,
					["OuterTrees"] = 7,
					["Rock"] = 0.91,
					["Mist"] = nil,
					["Colour"] = Color3.fromRGB(120, 200, 250)
				},
				{
					["WallHats"] = "RippleFine",
					[1594] = "rbxassetid://114744494685268",
					[1596] = 24,
					["Padding"] = 0.18,
					["OuterTrees"] = 10,
					["Rock"] = 0.95,
					["Mist"] = nil,
					["Colour"] = Color3.fromRGB(170, 225, 250)
				}
			}
		}
	}
	Forest.River.Ripples = {
		["Layers"] = 15,
		["ToriiWay"] = 1.05,
		[1590] = 6,
		[1604] = 2,
		[1605] = 1.3,
		[1591] = nil,
		["Layers"] = {}
	}

	for index_2, Piece in Forest.Stream.Ripples.Layers do
		local v_85 = table.clone(Piece)
		v_85.Piece = Piece.Piece * Forest.River.Ripples.PieceScale
		table.insert(Forest.River.Ripples.Layers, v_85)
	end

	Forest.Fence = {
		["Feature"] = nil,
		[1609] = 10,
		[1610] = 4.2,
		["flatDistance"] = nil,
		[1612] = 90,
		["Bloom"] = 60,
		["Petals"] = 6,
		[1613] = nil,
		["Line"] = {
			Vector2.new(-58.8, -856.8),
			Vector2.new(-39.8, -857.1),
			Vector2.new(-26.4, -854.4),
			Vector2.new(-7.9, -842),
			Vector2.new(23.5, -809.4),
			Vector2.new(45.9, -773.2),
			Vector2.new(67, -718.2),
			Vector2.new(87.8, -678.8),
			Vector2.new(99.1, -625.2),
			Vector2.new(100.3, -538.2),
			Vector2.new(104.6, -509.2),
			Vector2.new(108.1, -499.2),
			Vector2.new(108.2, -470.2),
			Vector2.new(110.4, -452.2),
			Vector2.new(126, -383.2),
			Vector2.new(134.1, -312.2),
			Vector2.new(136.2, -278.2),
			Vector2.new(136.3, -145.2),
			Vector2.new(147.2, -88.2),
			Vector2.new(147.1, -56.2),
			Vector2.new(143.2, -45.2),
			Vector2.new(143.2, 82.8),
			Vector2.new(145.5, 107.8),
			Vector2.new(154.1, 136.8),
			Vector2.new(148.8, 222.8),
			Vector2.new(146.9, 246.8),
			Vector2.new(122.7, 330.8),
			Vector2.new(113, 354.8),
			Vector2.new(75.4, 426.8),
			Vector2.new(58.5, 450.8),
			Vector2.new(-17.1, 582.8),
			Vector2.new(-48.8, 630.8),
			Vector2.new(-107.5, 738.8),
			Vector2.new(-130.9, 774.8),
			Vector2.new(-160, 815),
			Vector2.new(-440, 800),
			Vector2.new(-632.6, 693.4),
			Vector2.new(-813.6, 491.1),
			Vector2.new(-924.5, 243.3),
			Vector2.new(-954.8, -26.5),
			Vector2.new(-901.7, -292.8),
			Vector2.new(-770, -530.2),
			Vector2.new(-572.4, -716.4),
			Vector2.new(-327.5, -833.7)
		},
		["Sign"] = Vector2.new(9, 4),
		["OldInner"] = {
			[1686] = 26,
			["Feature"] = nil,
			["Line"] = {
				Vector2.new(141.5, 265.5),
				Vector2.new(117.6, 287),
				Vector2.new(82.2, 298.4),
				Vector2.new(41.2, 303.8),
				Vector2.new(-20.8, 303.9),
				Vector2.new(-51.8, 306.8),
				Vector2.new(-108.8, 306.8),
				Vector2.new(-133.8, 304.1),
				Vector2.new(-159.4, 290.4),
				Vector2.new(-186.7, 266.4),
				Vector2.new(-200.9, 247.8),
				Vector2.new(-205.7, 229.8),
				Vector2.new(-205.6, 198.8),
				Vector2.new(-193.9, 153.8),
				Vector2.new(-193.7, 123.8),
				Vector2.new(-187.9, 62.8),
				Vector2.new(-187.6, 38.8),
				Vector2.new(-178.6, -20.2),
				Vector2.new(-171, -49.4),
				Vector2.new(-167.6, -84.2),
				Vector2.new(-155, -140.2),
				Vector2.new(-155.9, -182.2),
				Vector2.new(-158.5, -199.1),
				Vector2.new(-178.1, -238.9),
				Vector2.new(-186.6, -265.2),
				Vector2.new(-191.6, -288.2),
				Vector2.new(-196.2, -342.2),
				Vector2.new(-221.2, -425.8),
				Vector2.new(-251.6, -511.4),
				Vector2.new(-257, -539.2),
				Vector2.new(-263.6, -560.2),
				Vector2.new(-264.6, -593.2),
				Vector2.new(-256.3, -635.2),
				Vector2.new(-233.2, -690.2),
				Vector2.new(-216.8, -740.1),
				Vector2.new(-206.4, -759.7),
				Vector2.new(-196.5, -772.7),
				Vector2.new(-181.6, -789.4),
				Vector2.new(-148, -807.9),
				Vector2.new(-118.6, -828.4),
				Vector2.new(-98.6, -839.4),
				Vector2.new(-78, -847),
				Vector2.new(-65.7, -854.9)
			}
		}
	}
	Forest.ToriiPath = {
		["Feature"] = nil,
		[1761] = 2,
		["Padding"] = 0.1,
		["Petals"] = 4,
		[1762] = 1.5,
		[1763] = 3.5,
		[1079] = nil,
		[1764] = 1.5,
		[1765] = nil,
		["spur"] = 17,
		["Line"] = {
			Vector2.new(config.Path.From.X, config.Path.From.Z),
			Vector2.new(0, -123.7),
			Vector2.new(-0.5, -136.7),
			Vector2.new(-1.5, -140.9),
			Vector2.new(-6.8, -157.4),
			Vector2.new(-7.5, -163.8),
			Vector2.new(-7.3, -187.7),
			Vector2.new(-8.4, -191.9),
			Vector2.new(-10.4, -195.7),
			Vector2.new(-15.3, -200.1),
			Vector2.new(-17.2, -201.3),
			Vector2.new(-23.3, -203.5),
			Vector2.new(-29.6, -205.1),
			Vector2.new(-31.2, -206.6),
			Vector2.new(-33.8, -210.3),
			Vector2.new(-38.1, -215.2),
			Vector2.new(-41.3, -220.8),
			Vector2.new(-42.6, -224.9),
			Vector2.new(-43.3, -231.4),
			Vector2.new(-46.1, -234.9),
			Vector2.new(-46.6, -237.1),
			Vector2.new(-47.9, -238.8)
		},
		["Stands"] = { Vector2.new(-44.1, -247.7), Vector2.new(-55.9, -240.3) },
		["Glow"] = {
			[1810] = 0.75,
			["Arena"] = 420,
			[1812] = 7
		}
	}
	Forest.Shrine = {
		["Parent"] = "ToriiWay",
		["ClearPaths"] = nil,
		[1816] = 3.2,
		["RoughScale"] = nil,
		[1817] = nil,
		[1818] = nil,
		["OnsetLoudness"] = nil,
		["Path"] = {
			Vector2.new(-83.8, -458),
			Vector2.new(-80.5, -490),
			Vector2.new(-87.5, -525),
			Vector2.new(-85, -560),
			Vector2.new(-83.8, -601.5),
			Vector2.new(-83.8, -615)
		},
		["Torii"] = {
			["hillGap"] = 11,
			["Overhang"] = 8,
			["Passes"] = 6.8,
			["channelAt"] = 4,
			["Stream"] = 143,
			["WayInner"] = nil,
			["Gap"] = { 62, 78 }
		},
		["Bonfire"] = {
			["SakuraShare"] = nil,
			["cliffX"] = nil,
			["At"] = Vector2.new(-73.5, -598),
			["Faces"] = Vector2.new(-73.5, -612)
		},
		["Grove"] = {
			["boxDistance"] = nil,
			["Bonfires"] = 30,
			[1827] = 28,
			[1828] = 55,
			[922] = nil,
			[944] = nil,
			[959] = 1.6,
			["spur"] = 23,
			["Centre"] = Vector2.new(-83.8, -646),
			["Tall"] = { 26, 58 },
			["Thick"] = { 0.55, 0.8 }
		},
		["Climb"] = {
			[1830] = nil,
			[1831] = nil,
			["Shoots"] = {
				{
					0,
					24,
					3,
					2.6
				},
				{
					4.89,
					22.99,
					6,
					2.55
				},
				{
					9.57,
					20.91,
					9,
					2.51
				},
				{
					13.57,
					17.95,
					12,
					2.46
				},
				{
					16.6,
					14.43,
					15,
					2.42
				},
				{
					18.71,
					10.59,
					17.5,
					2.37
				},
				{
					20.05,
					6.24,
					20.5,
					2.33
				},
				{
					19.84,
					-6.87,
					21,
					2.28
				},
				{
					17.75,
					-10.25,
					24,
					2.24
				},
				{
					14.89,
					-13.36,
					27,
					2.19
				},
				{
					11.57,
					-15.7,
					30,
					2.15
				},
				{
					7.97,
					-17.25,
					33,
					2.1
				},
				{
					2.19,
					-18.37,
					30.5,
					2.06
				},
				{
					-1.13,
					-17.96,
					34,
					2.01
				},
				{
					-4.56,
					-16.9,
					37,
					1.97
				},
				{
					-7.74,
					-15.13,
					40,
					1.92
				},
				{
					-10.61,
					-12.64,
					43,
					1.88
				},
				{
					-15.78,
					-2.64,
					43.5,
					1.83
				},
				{
					-15.48,
					0.76,
					46.5,
					1.79
				},
				{
					-14.41,
					4.16,
					49.5,
					1.74
				},
				{
					-12.54,
					7.27,
					52.5,
					1.7
				},
				{
					-10.07,
					9.73,
					55.5,
					1.65
				},
				{
					-7.03,
					11.52,
					58.5,
					1.61
				},
				{
					2.48,
					12.76,
					59,
					1.56
				},
				{
					5.01,
					10.9,
					62,
					1.52
				},
				{
					7.06,
					8.44,
					65,
					1.47
				},
				{
					8.26,
					5.64,
					68,
					1.43
				},
				{
					8.63,
					2.56,
					71.5,
					1.38
				},
				{
					7.99,
					-0.34,
					75,
					1.34
				},
				{
					6.34,
					-2.97,
					78.5,
					1.29
				},
				{
					3.62,
					-1.7,
					81.5,
					1.25
				},
				{
					0,
					0,
					85,
					1.2
				}
			},
			["Prize"] = {
				["MiddleUnder"] = 1,
				[1927] = 0.3,
				[1928] = 0.5
			}
		}
	}
end

config.Forest.Style = {
	["reachOfFlat"] = nil,
	[947] = nil,
	[1931] = nil,
	[1932] = nil,
	[1933] = nil,
	[1934] = nil,
	[1935] = nil,
	["Trees"] = {
		[1937] = 8,
		[922] = 1.35,
		["hillGap"] = nil,
		[1938] = 0.35,
		[1939] = 1.55,
		["NextNumber"] = nil,
		[1941] = nil,
		[1942] = 6,
		["spur"] = 211,
		["Height"] = { 0.8, 1.15 },
		["Scale"] = {
			["Shoulders"] = 1.15,
			["Ambient"] = 1.56
		},
		["Feature"] = {
			["Shoulders"] = 0.56,
			["Ambient"] = 0.57
		}
	},
	["Colours"] = {
		["Brightness"] = nil,
		["Shoulders"] = nil,
		[1948] = nil,
		["Ambient"] = nil,
		[1949] = nil,
		["Corners"] = nil,
		[1950] = nil,
		[1951] = nil,
		[1952] = nil,
		["Bark"] = Color3.fromRGB(58, 50, 46),
		["Sakura"] = Color3.fromRGB(236, 176, 202),
		["Sakura2"] = Color3.fromRGB(246, 206, 220),
		["Pine"] = Color3.fromRGB(44, 62, 52),
		["Pine2"] = Color3.fromRGB(56, 76, 62),
		["Snow"] = Color3.fromRGB(244, 246, 250),
		["Ground"] = Color3.fromRGB(232, 236, 242),
		["Slate"] = Color3.fromRGB(128, 132, 138),
		["Petals"] = Color3.fromRGB(234, 172, 198)
	},
	["Slabs"] = {
		["mountainSetup"] = nil,
		[944] = nil,
		["Bonfire"] = 16,
		[1954] = 0.06,
		["Size"] = { 3, 6.5 },
		["Thick"] = { 1.2, 2.4 }
	},
	["Carpet"] = {
		[1956] = nil,
		[1304] = nil,
		[1937] = 4,
		[1957] = nil,
		[1326] = 1.5,
		["WayInner"] = 0.25,
		["Padding"] = nil,
		[1958] = 0.15,
		[1959] = 1,
		[1591] = 2,
		[1960] = 0.12,
		[1961] = 1,
		[1962] = 60,
		[1963] = 32,
		[1308] = 14,
		["Shown"] = 3.5,
		[1964] = 0.08,
		[1965] = 0.7,
		[1966] = 20,
		["spur"] = 223,
		["Sizes"] = { 32, 16, 8 },
		["Fine"] = {
			["mountainSetup"] = 4,
			["Arena"] = 30,
			["BoltTime"] = 6,
			["Rock"] = 0.5,
			["Noren"] = 3
		},
		["Passes"] = {
			{
				["mountainSetup"] = nil,
				["Woodpiles"] = 1500,
				["Size"] = { 3.5, 6.5 }
			},
			{
				["mountainSetup"] = nil,
				["Woodpiles"] = 1500,
				["Size"] = { 2.4, 4 }
			},
			{
				["mountainSetup"] = nil,
				["Woodpiles"] = 2500,
				["Size"] = { 1.6, 2.6 }
			}
		},
		["Lift"] = { 0.05, 0.5 }
	},
	["Bushes"] = {
		["Glare"] = 16,
		["Night"] = 7,
		["FaceRocks"] = nil,
		["Charms"] = 0.3,
		["Arena"] = 40,
		[1975] = 0.55,
		[1976] = 3,
		["Well"] = 9,
		["mountainSetup"] = nil,
		[1977] = 2.5,
		["spur"] = 239,
		["Clumps"] = {
			["NextNumber"] = 90,
			["channelAt"] = -0.15
		},
		["Size"] = { 1.25, 1.85 }
	},
	["LOD"] = {
		["reachOfFlat"] = 300,
		[1983] = nil,
		["Colours"] = 260,
		[1933] = 240,
		[1950] = 200,
		[1952] = 300,
		[1985] = 1300,
		["Night"] = 0.12,
		["Fuji"] = 10,
		[1987] = 800,
		[1989] = 60,
		["Treeline"] = {
			["GustVolume"] = 2,
			["Looks"] = 60,
			[1991] = 8,
			[1992] = 0.8,
			["RowGap"] = 1300
		}
	},
	["Sway"] = {
		["BoomFlashes"] = 120,
		[1994] = 0.020943951023931952,
		[1996] = nil,
		[1997] = 15,
		[1998] = 0.35,
		["Most"] = 0.4,
		[1999] = 3.2,
		[2000] = 2.2,
		[1345] = 2.5,
		[2001] = 0.20943951023931956,
		[1987] = 600,
		["Weather"] = {
			[2004] = nil,
			[2005] = nil,
			[2006] = nil,
			[2007] = nil,
			["Rain"] = {
				[1935] = 0.04537856055185257,
				[2010] = 1.3,
				[2011] = 0.006108652381980153
			},
			["Storm"] = {
				[1935] = 0.12217304763960307,
				[2010] = 1.9,
				[2011] = 0.022689280275926284
			},
			["Thunder"] = {
				[1935] = 0.12217304763960307,
				[2010] = 1.9,
				[2011] = 0.022689280275926284
			},
			["Tornado"] = {
				[1935] = 0.15707963267948966,
				[2010] = 2.3,
				[2011] = 0.031415926535897934
			}
		}
	}
}
config.Mountains = {
	["Gravel"] = nil,
	["Well"] = nil,
	[2023] = 170,
	[2024] = nil,
	["Tilt"] = 0.3,
	["Rock"] = nil,
	["Rows"] = {
		{
			["Bonfires"] = 640,
			["List"] = 16,
			["hillGap"] = nil,
			["X1"] = 1,
			["spur"] = 11,
			["Height"] = { 60, 130 }
		},
		{
			["Bonfires"] = 820,
			["List"] = 14,
			["hillGap"] = nil,
			["X1"] = 2,
			["spur"] = 23,
			["Height"] = { 110, 210 }
		},
		{
			["Bonfires"] = 1050,
			["List"] = 12,
			["hillGap"] = nil,
			["X1"] = 3,
			["spur"] = 37,
			["Height"] = { 160, 280 }
		}
	},
	["Spread"] = { 1.3, 1.9 },
	["Fuji"] = {
		["streamSetup"] = Vector3.new(0, 0, -1150),
		["hillGap"] = 380,
		["shrinePath"] = 470
	},
	["Clear"] = {
		{
			["boxDistance"] = nil,
			["Bonfires"] = 200,
			["Noren"] = 5,
			["Centre"] = config.Beginners.Centre
		},
		{
			["boxDistance"] = nil,
			["Bonfires"] = 160,
			["Noren"] = 5,
			["Centre"] = config.Boss.Centre
		}
	}
}
config.Lighting = {
	[2039] = 15.6,
	[2040] = 35,
	[2041] = 2.4,
	[2042] = nil,
	[2043] = nil,
	[2044] = nil,
	[2045] = 0.35,
	[2046] = 0.1,
	[2047] = nil,
	[2048] = nil,
	[2049] = nil,
	["Ambient"] = Color3.fromRGB(88, 86, 92),
	["OutdoorAmbient"] = Color3.fromRGB(138, 136, 142),
	["ColorShift_Top"] = Color3.fromRGB(0, 0, 0),
	["Atmosphere"] = {
		["climbShoots"] = 0.33,
		["Gorge"] = 0.12,
		["X1"] = nil,
		["Z1"] = nil,
		[2052] = 0.12,
		["A"] = 1.8,
		["Color"] = Color3.fromRGB(228, 224, 216),
		["Decay"] = Color3.fromRGB(186, 182, 178)
	},
	["Clouds"] = {
		[1992] = 0.42,
		["climbShoots"] = 0.32
	},
	["Bloom"] = {
		[2055] = 0.5,
		["mountainSetup"] = 24,
		[2056] = 1.7
	}
}
local Lighting = config.Lighting

local function key(param: number, param_2) --[[ Line: 2350 ]]
	param_2.Hour = param
	return param_2
end

local configState = {
	[2041] = 2.2,
	[2046] = 0.55,
	[2042] = nil,
	[2043] = nil,
	[2044] = nil,
	[2047] = nil,
	[2048] = nil,
	[2060] = 0,
	["Vector2"] = 1.8,
	[2061] = nil,
	["Ambient"] = Color3.fromRGB(46, 54, 78),
	["OutdoorAmbient"] = Color3.fromRGB(78, 94, 132),
	["ColorShift_Top"] = Color3.fromRGB(150, 178, 235),
	["Atmosphere"] = {
		["climbShoots"] = 0.36,
		["Gorge"] = 0,
		["X1"] = nil,
		["Z1"] = nil,
		[2052] = 0,
		["A"] = 1.2,
		["Color"] = Color3.fromRGB(46, 60, 96),
		["Decay"] = Color3.fromRGB(20, 28, 52)
	},
	["Clouds"] = {
		[1992] = 0.36,
		["climbShoots"] = 0.3,
		["X1"] = nil,
		["Color"] = Color3.fromRGB(70, 82, 112)
	},
	["Grade"] = {
		[2066] = -0.12,
		[2068] = 0.1,
		[2069] = nil,
		["Tint"] = Color3.fromRGB(222, 232, 255)
	}
}

local function night(param_3: number) --[[ Line: 2363 ]]
	--[[
	Upvalues:
		[1] = configState
	--]]
	local v_86 = table.clone(configState)
	v_86.Hour = param_3
	return v_86
end

local function day(param_4: number) --[[ Line: 2366 ]]
	--[[
	Upvalues:
		[1] = Lighting
	--]]
	local configData = {
		nil,
		["Unit"] = nil,
		["Magnitude"] = nil,
		["nearBeginnersEdge"] = nil,
		["Boss"] = nil,
		["Built"] = nil,
		["Way"] = nil,
		["Half"] = 0.04,
		["GateZ"] = 0.3,
		["X"] = nil,
		["Brightness"] = Lighting.Brightness,
		["ExposureCompensation"] = Lighting.ExposureCompensation,
		["Ambient"] = Lighting.Ambient,
		["OutdoorAmbient"] = Lighting.OutdoorAmbient,
		["ColorShift_Top"] = Lighting.ColorShift_Top,
		["Atmosphere"] = Lighting.Atmosphere,
		["Clouds"] = {
			["math"] = nil,
			["abs"] = nil,
			["WallRadius"] = nil,
			["Cover"] = Lighting.Clouds.Cover,
			["Density"] = Lighting.Clouds.Density,
			["Color"] = Color3.fromRGB(255, 255, 255)
		},
		["Grade"] = {
			["key"] = 0.04,
			["table"] = 0.06,
			["night"] = nil,
			["Tint"] = Color3.fromRGB(255, 255, 255)
		},
		["Hour"] = param_4
	}
	return configData
end

local v_87 = {
	[2073] = 600,
	[2074] = 600,
	[2075] = 1,
	[2076] = true,
	[2077] = nil,
	[2078] = nil,
	[2079] = nil,
	[2080] = nil
}
local v_88 = {}
local v_89 = table.clone(configState)
v_89.Hour = 0
local v_90 = table.clone(configState)
v_90.Hour = 5
local config_2 = {
	[2041] = 1.6,
	[2046] = 0.3,
	[2042] = nil,
	[2043] = nil,
	[2044] = nil,
	[2047] = nil,
	[2048] = nil,
	[2060] = 0.16,
	["Vector2"] = 1.4,
	[2061] = nil,
	["Ambient"] = Color3.fromRGB(78, 70, 92),
	["OutdoorAmbient"] = Color3.fromRGB(116, 102, 126),
	["ColorShift_Top"] = Color3.fromRGB(255, 160, 140),
	["Atmosphere"] = {
		["climbShoots"] = 0.4,
		["Gorge"] = 0.05,
		["X1"] = nil,
		["Z1"] = nil,
		[2052] = 0.7,
		["A"] = 2.6,
		["Color"] = Color3.fromRGB(250, 182, 170),
		["Decay"] = Color3.fromRGB(140, 100, 130)
	},
	["Clouds"] = {
		[1992] = 0.42,
		["climbShoots"] = 0.38,
		["X1"] = nil,
		["Color"] = Color3.fromRGB(255, 192, 186)
	},
	["Grade"] = {
		[2066] = 0.12,
		[2068] = 0.1,
		[2069] = nil,
		["Tint"] = Color3.fromRGB(255, 240, 235)
	},
	["Hour"] = 6
}
local config_3 = {
	[2041] = 2.1,
	[2046] = 0.12,
	[2042] = nil,
	[2043] = nil,
	[2044] = nil,
	[2047] = nil,
	[2048] = nil,
	[2060] = 0.08,
	["Vector2"] = 0.3,
	[2061] = nil,
	["Ambient"] = Color3.fromRGB(86, 84, 92),
	["OutdoorAmbient"] = Color3.fromRGB(134, 131, 140),
	["ColorShift_Top"] = Color3.fromRGB(255, 222, 192),
	["Atmosphere"] = {
		["climbShoots"] = 0.34,
		["Gorge"] = 0.1,
		["X1"] = nil,
		["Z1"] = nil,
		[2052] = 0.3,
		["A"] = 1.9,
		["Color"] = Color3.fromRGB(240, 226, 210),
		["Decay"] = Color3.fromRGB(190, 176, 170)
	},
	["Clouds"] = {
		[1992] = 0.42,
		["climbShoots"] = 0.33,
		["X1"] = nil,
		["Color"] = Color3.fromRGB(255, 242, 232)
	},
	["Grade"] = {
		[2066] = 0.06,
		[2068] = 0.07,
		[2069] = nil,
		["Tint"] = Color3.fromRGB(255, 250, 245)
	},
	["Hour"] = 7.5
}
local v_91 = day(10)
local v_92 = day(15.6)
local config_4 = {
	[2041] = 2.2,
	[2046] = 0.15,
	[2042] = nil,
	[2043] = nil,
	[2044] = nil,
	[2047] = nil,
	[2048] = nil,
	[2060] = 0.12,
	["Vector2"] = 0.5,
	[2061] = nil,
	["Ambient"] = Color3.fromRGB(100, 86, 82),
	["OutdoorAmbient"] = Color3.fromRGB(150, 126, 112),
	["ColorShift_Top"] = Color3.fromRGB(255, 190, 130),
	["Atmosphere"] = {
		["climbShoots"] = 0.36,
		["Gorge"] = 0.1,
		["X1"] = nil,
		["Z1"] = nil,
		[2052] = 0.5,
		["A"] = 2.2,
		["Color"] = Color3.fromRGB(255, 206, 166),
		["Decay"] = Color3.fromRGB(200, 140, 120)
	},
	["Clouds"] = {
		[1992] = 0.45,
		["climbShoots"] = 0.35,
		["X1"] = nil,
		["Color"] = Color3.fromRGB(255, 220, 198)
	},
	["Grade"] = {
		[2066] = 0.12,
		[2068] = 0.1,
		[2069] = nil,
		["Tint"] = Color3.fromRGB(255, 244, 230)
	},
	["Hour"] = 17
}
local config_5 = {
	[2041] = 1.7,
	[2046] = 0.25,
	[2042] = nil,
	[2043] = nil,
	[2044] = nil,
	[2047] = nil,
	[2048] = nil,
	[2060] = 0.18,
	["Vector2"] = 1.4,
	[2061] = nil,
	["Ambient"] = Color3.fromRGB(86, 70, 80),
	["OutdoorAmbient"] = Color3.fromRGB(122, 96, 110),
	["ColorShift_Top"] = Color3.fromRGB(255, 140, 92),
	["Atmosphere"] = {
		["climbShoots"] = 0.38,
		["Gorge"] = 0.05,
		["X1"] = nil,
		["Z1"] = nil,
		[2052] = 0.9,
		["A"] = 2.6,
		["Color"] = Color3.fromRGB(255, 170, 140),
		["Decay"] = Color3.fromRGB(150, 90, 100)
	},
	["Clouds"] = {
		[1992] = 0.48,
		["climbShoots"] = 0.4,
		["X1"] = nil,
		["Color"] = Color3.fromRGB(255, 168, 150)
	},
	["Grade"] = {
		[2066] = 0.16,
		[2068] = 0.12,
		[2069] = nil,
		["Tint"] = Color3.fromRGB(255, 236, 225)
	},
	["Hour"] = 18
}
local config_6 = {
	[2041] = 1.6,
	[2046] = 0.4,
	[2042] = nil,
	[2043] = nil,
	[2044] = nil,
	[2047] = nil,
	[2048] = nil,
	[2060] = 0.04,
	["Vector2"] = 1.6,
	[2061] = nil,
	["Ambient"] = Color3.fromRGB(56, 60, 86),
	["OutdoorAmbient"] = Color3.fromRGB(84, 92, 128),
	["ColorShift_Top"] = Color3.fromRGB(130, 150, 210),
	["Atmosphere"] = {
		["climbShoots"] = 0.38,
		["Gorge"] = 0,
		["X1"] = nil,
		["Z1"] = nil,
		[2052] = 0.1,
		["A"] = 1.8,
		["Color"] = Color3.fromRGB(90, 106, 152),
		["Decay"] = Color3.fromRGB(50, 56, 92)
	},
	["Clouds"] = {
		[1992] = 0.4,
		["climbShoots"] = 0.33,
		["X1"] = nil,
		["Color"] = Color3.fromRGB(112, 122, 162)
	},
	["Grade"] = {
		[2066] = -0.04,
		[2068] = 0.1,
		[2069] = nil,
		["Tint"] = Color3.fromRGB(232, 238, 255)
	},
	["Hour"] = 19
}
local v_93 = table.clone(configState)
v_93.Hour = 20
local v_94 = table.clone(configState)
v_94.Hour = 24
__set_list(v_88, 1, {v_89, v_90, config_2, config_3, v_91, v_92, config_4, config_5, config_6, v_93, v_94})
v_87.Keys = v_88
v_87.Sky = {
	[2108] = 4000,
	[2110] = 16,
	[2111] = 18
}
v_87.Impact = {
	{ 0, -0.17 },
	{ 3, 0.12 },
	{ 5, 1.28 },
	{ 6, 0.93 },
	{ 6.75, -0.6 },
	{ 7.5, -1.05 },
	{ 10, -1.85 },
	{ 12, -1.98 },
	{ 14, -1.86 },
	{ 15.6, -1.47 },
	{ 17, -0.95 },
	{ 17.5, -0.6 },
	{ 18, 1 },
	{ 19, 1.42 },
	{ 20, 0.46 },
	{ 24, -0.17 }
}
v_87.HazeUnderSky = {
	["ShakePace"] = nil,
	[2126] = nil,
	[2127] = nil,
	[1992] = nil,
	[2128] = 0.92,
	[1313] = 0.3,
	[2130] = nil,
	["Deck"] = {
		{
			0,
			0.32,
			0.02,
			0.03
		},
		{
			4,
			0.31,
			0.02,
			0.04
		},
		{
			5.5,
			0.37,
			0.01,
			0.04
		},
		{
			5.75,
			0.41,
			0,
			0.05
		},
		{
			6,
			0.43,
			0,
			0.05
		},
		{
			6.25,
			0.53,
			0.09,
			0
		},
		{
			6.5,
			0.64,
			0.11,
			0.45
		},
		{
			6.75,
			0.69,
			0.13,
			0.34
		},
		{
			7,
			0.74,
			0.13,
			0.29
		},
		{
			7.5,
			0.81,
			0.11,
			0.15
		},
		{
			10,
			0.86,
			0.11,
			0.01
		},
		{
			13,
			0.85,
			0.13,
			0
		},
		{
			15.6,
			0.85,
			0.1,
			0.06
		},
		{
			16.5,
			0.82,
			0.12,
			0.19
		},
		{
			17,
			0.8,
			0.11,
			0.28
		},
		{
			17.25,
			0.76,
			0.11,
			0.36
		},
		{
			17.5,
			0.67,
			0.11,
			0.47
		},
		{
			17.75,
			0.45,
			0,
			0.02
		},
		{
			18,
			0.4,
			0,
			0.04
		},
		{
			18.25,
			0.4,
			0,
			0.02
		},
		{
			18.5,
			0.36,
			0.01,
			0.04
		},
		{
			19,
			0.31,
			0.02,
			0.03
		},
		{
			20,
			0.31,
			0.02,
			0.05
		},
		{
			22,
			0.31,
			0.02,
			0.04
		}
	},
	["BrightnessRange"] = { 0.6, 2.4 },
	["SkyLightRange"] = { 0.3, 1 },
	["Cover"] = { 0.3, 0.7 },
	["DensityRange"] = { 0.7, 0.95 }
}
config.DayNight = v_87
config.Wind = {
	[2157] = Vector3.new(1.4, 0, 0.7),
	[2159] = 0.6,
	[2160] = 0.3,
	[2161] = 7
}
config.Weather = {
	["Passes"] = 300,
	["spur"] = 1907,
	["WayInner"] = 120,
	["Up"] = nil,
	["Kinds"] = {
		"Storm",
		"Rain",
		"Thunder",
		"Tornado",
		"Fog"
	}
}
config.Storm = {
	["Charms"] = 0.25,
	[2166] = nil,
	[2167] = 14,
	[2168] = 0.55,
	[2169] = -0.35,
	[2171] = 0.95,
	["Thick"] = 0.6,
	[2079] = 1.38,
	[2047] = nil,
	[2048] = nil,
	[2172] = 0.2,
	[2174] = 300,
	[2175] = 12,
	[2176] = 380,
	[2177] = 38,
	[2178] = 26,
	[2179] = 7,
	[2180] = 4175285709,
	[2182] = 0.75,
	[2183] = 4,
	[2184] = 71284123166666,
	[2186] = nil,
	[2187] = 0.6,
	[2188] = nil,
	[2189] = 125714322692964,
	[2191] = 0.5,
	[2192] = 3,
	[2061] = nil,
	["Length"] = { 110, 135 },
	["Atmosphere"] = {
		["climbShoots"] = 0.66,
		["Gorge"] = 0,
		["X1"] = nil,
		["Z1"] = nil,
		[2052] = 0,
		["A"] = 3.2,
		["Color"] = Color3.fromRGB(178, 184, 194),
		["Decay"] = Color3.fromRGB(118, 124, 136)
	},
	["Clouds"] = {
		[1992] = 0.96,
		["climbShoots"] = 0.9,
		["X1"] = nil,
		["Color"] = Color3.fromRGB(150, 154, 164)
	},
	["GustEvery"] = { 6, 14 },
	["GustFade"] = { 1.5, 2.5 },
	["Grade"] = {
		[2066] = -0.3,
		[2041] = -0.04,
		[2069] = nil,
		["Tint"] = Color3.fromRGB(214, 224, 240)
	}
}
config.Rain = {
	["Chance"] = 0.125,
	["Length"] = { 100, 140 },
	["Ramp"] = 12,
	["Darken"] = 0.6,
	["Exposure"] = -0.1,
	["Grey"] = 0.5,
	["Night"] = {
		[2168] = 0.36,
		[2169] = 0.35,
		[2202] = 0.5,
		["Gorge"] = 0.35
	},
	["HideSunMoon"] = 0.95,
	["Impact"] = 1.2,
	["Atmosphere"] = {
		["climbShoots"] = 0.52,
		["Gorge"] = 0,
		["X1"] = nil,
		["Z1"] = nil,
		[2052] = 0,
		["A"] = 3.2,
		["Color"] = Color3.fromRGB(204, 188, 170),
		["Decay"] = Color3.fromRGB(132, 122, 110)
	},
	["Clouds"] = {
		[1992] = 1,
		["climbShoots"] = 0.92,
		["X1"] = nil,
		["Color"] = Color3.fromRGB(116, 114, 112)
	},
	["Grade"] = {
		[2066] = -0.42,
		[2041] = -0.02,
		[2068] = 0.08,
		[2069] = nil,
		["Tint"] = Color3.fromRGB(252, 252, 252)
	},
	["EnvDiffuse"] = 0.3,
	["EnvSpecular"] = 0.4,
	["AirLead"] = 2.5,
	["LowClouds"] = {
		["hillGap"] = 85,
		["Stone"] = 800,
		["mountainSetup"] = nil,
		["NearBox"] = nil,
		["Bark"] = 6,
		["Rock"] = 0.05,
		["Mist"] = nil,
		["LowClouds"] = 0,
		["SlateIn"] = 0.5,
		["Size"] = { 70, 110 },
		["Life"] = { 20, 28 },
		["Colour"] = Color3.fromRGB(44, 48, 58)
	},
	["Mist"] = {
		["hillGap"] = 5,
		["Stone"] = 360,
		["mountainSetup"] = nil,
		["NearBox"] = nil,
		["Bark"] = 5,
		["Rock"] = 0.82,
		["Mist"] = nil,
		["LowClouds"] = 0.8,
		["SlateIn"] = 0.3,
		["Size"] = { 30, 50 },
		["Life"] = { 14, 20 },
		["Colour"] = Color3.fromRGB(200, 204, 210)
	},
	["PuffsFrom"] = 0.6,
	["Whiteout"] = 0.05,
	["WindSpeed"] = 26,
	["Howl"] = 1,
	["WindSound"] = 5113213873,
	["WindVolume"] = 0.4,
	["WindFade"] = 0.6,
	["GustSounds"] = {},
	["GustEvery"] = { 8, 16 },
	["GustVolume"] = 0.4,
	["GustFade"] = { 0.5, 1 },
	["ShelterCells"] = 8,
	["ShelterCellsLow"] = 4,
	["NearRate"] = 2000,
	["NearBox"] = 34,
	["StreakNear"] = 0.22,
	["FarRate"] = 3500,
	["FarBox"] = 110,
	["StreakFar"] = 0.55,
	["StreakColor"] = Color3.fromRGB(170, 178, 188),
	["StreakClear"] = {
		["Arena"] = 0.6,
		["RowGap"] = 0.68
	},
	["StreakLight"] = 0.45,
	["FallSpeed"] = { 125, 150 },
	["SplashBox"] = 48,
	["Splashes"] = 0,
	["SplashDrops"] = { 3, 5 },
	["WetDarken"] = 0.62,
	["WetShine"] = 0.06,
	["WetIn"] = 20,
	["WetOut"] = 60,
	["Sound"] = 6657181480,
	["Volume"] = 0.45,
	["Fade"] = 3
}
config.Thunder = {
	["Chance"] = 0.125,
	["Length"] = { 100, 135 },
	["Ramp"] = 14,
	["Rain"] = 1.3,
	["Darken"] = 0.7,
	["Exposure"] = -0.3,
	["Grey"] = 0.65,
	["Night"] = {
		[2168] = 0.36,
		[2169] = 0.35,
		[2202] = 0.5
	},
	["HideSunMoon"] = 0.95,
	["Impact"] = 1.5,
	["Atmosphere"] = {
		["climbShoots"] = 0.5,
		["Gorge"] = 0,
		["X1"] = nil,
		["Z1"] = nil,
		[2052] = 0,
		["A"] = 3,
		["Color"] = Color3.fromRGB(170, 146, 120),
		["Decay"] = Color3.fromRGB(106, 94, 80)
	},
	["Clouds"] = {
		[1992] = 1,
		["climbShoots"] = 0.95,
		["X1"] = nil,
		["Color"] = Color3.fromRGB(74, 74, 76)
	},
	["Grade"] = {
		[2066] = -0.5,
		[2041] = -0.04,
		[2068] = 0.1,
		[2069] = nil,
		["Tint"] = Color3.fromRGB(250, 246, 240)
	},
	["EnvDiffuse"] = 0.3,
	["EnvSpecular"] = 0.4,
	["AirLead"] = 2.5,
	["LowCloudColor"] = Color3.fromRGB(36, 40, 46),
	["LowClouds"] = {
		["hillGap"] = 140,
		["Stone"] = 800,
		["mountainSetup"] = nil,
		["NearBox"] = nil,
		["Bark"] = 3,
		["Rock"] = 0.25,
		["Mist"] = nil,
		["LowClouds"] = 0.3,
		["SlateIn"] = 0.5,
		["Size"] = { 90, 140 },
		["Life"] = { 20, 28 },
		["Colour"] = Color3.fromRGB(36, 40, 46)
	},
	["Whiteout"] = 0.04,
	["WindSpeed"] = 32,
	["Howl"] = 1,
	["WindSound"] = 105643759850907,
	["WindVolume"] = 0.55,
	["WindFade"] = 1.5,
	["GustSounds"] = { 224339308 },
	["GustEvery"] = { 6, 12 },
	["GustVolume"] = 0.5,
	["GustFade"] = { 0.5, 1 },
	["Strikes"] = { 4, 11 },
	["Near"] = 150,
	["Far"] = 900,
	["CloudBase"] = 420,
	["BoltWidth"] = 0.9,
	["BoltColor"] = Color3.fromRGB(240, 244, 255),
	["GlowColor"] = Color3.fromRGB(120, 140, 255),
	["GlowWidth"] = 3.5,
	["GlowClear"] = 0.86,
	["Depth"] = 5,
	["Jag"] = 0.22,
	["Branches"] = { 3, 5 },
	["BranchLength"] = { 50, 130 },
	["LightWithin"] = 450,
	["LightRange"] = 60,
	["LightBrightness"] = 6,
	["LightColor"] = Color3.fromRGB(200, 210, 255),
	["BoltTime"] = 0.32,
	["Flash"] = 1.6,
	["FlashTime"] = 0.45,
	["FlashFlicker"] = 0,
	["Sounds"] = { 139319051979882, 140089926923698, 130457325001606 },
	["Volume"] = 0.9,
	["FarVolume"] = 0.45,
	["FarSpeed"] = 0.85,
	["OnsetLoudness"] = 80,
	["MaxOnset"] = 0.8,
	["BoomFlashes"] = false,
	["PulseLoudness"] = 500
}
config.Tornado = {
	["Chance"] = 0,
	["Length"] = { 100, 130 },
	["Ramp"] = 16,
	["Darken"] = 0.58,
	["Exposure"] = -0.35,
	["Grey"] = 0.55,
	["Impact"] = 1.4,
	["Atmosphere"] = {
		["climbShoots"] = 0.63,
		["Gorge"] = 0.12,
		["X1"] = nil,
		["Z1"] = nil,
		[2052] = 0,
		["A"] = 3,
		["Color"] = Color3.fromRGB(134, 144, 128),
		["Decay"] = Color3.fromRGB(84, 94, 80)
	},
	["Clouds"] = {
		[1992] = 1,
		["climbShoots"] = 0.92,
		["X1"] = nil,
		["Color"] = Color3.fromRGB(98, 106, 96)
	},
	["Grade"] = {
		[2066] = -0.25,
		[2041] = -0.04,
		[2069] = nil,
		["Tint"] = Color3.fromRGB(226, 234, 220)
	},
	["Whiteout"] = 0.06,
	["WindSpeed"] = 18,
	["Howl"] = 0.7,
	["Orbit"] = value and { 40, 85 } or { 60, 115 },
	["Turn"] = 0.055,
	["Sway"] = 0.11,
	["Pull"] = 40,
	["PullIn"] = 9,
	["PullAround"] = 12,
	["Catch"] = 11,
	["CatchHeight"] = 14,
	["DeadCatch"] = 14,
	["Ride"] = 15,
	["RideSpin"] = 2.4,
	["Rise"] = 30,
	["Follow"] = 6,
	["MaxRide"] = 5,
	["Peak"] = { 35, 95 },
	["KillHeight"] = 65,
	["Throw"] = 32,
	["ThrowUp"] = 12,
	["Recatch"] = 3,
	["Top"] = 320,
	["BaseRadius"] = 12,
	["TopRadius"] = 120,
	["Lean"] = 40,
	["Levels"] = 16,
	["Debris"] = 110,
	["SkirtRadius"] = 30,
	["Color"] = Color3.fromRGB(56, 60, 58),
	["EdgeColor"] = Color3.fromRGB(112, 118, 116),
	["Sound"] = 123731555496199,
	["Volume"] = 1,
	["Hear"] = 700
}
config.Fog = {
	["Charms"] = 0,
	[2166] = nil,
	[2167] = 16,
	[2168] = 0.12,
	[2169] = 0.2,
	["Thick"] = 0.3,
	[2079] = 0,
	[2047] = nil,
	[2312] = 0.35,
	[2212] = 1.5,
	[2048] = nil,
	[2210] = 0.3,
	[2172] = 0,
	[2178] = 2,
	[2219] = 0,
	[2061] = nil,
	[2313] = true,
	[2078] = nil,
	[2314] = nil,
	["Length"] = { 110, 140 },
	["Atmosphere"] = {
		["climbShoots"] = 0.56,
		["Gorge"] = 0.22,
		["X1"] = nil,
		["Z1"] = nil,
		[2052] = 0,
		["A"] = 2.4,
		["Color"] = Color3.fromRGB(228, 229, 232),
		["Decay"] = Color3.fromRGB(198, 200, 206)
	},
	["Clouds"] = {
		[1992] = 0.92,
		["climbShoots"] = 0.7,
		["X1"] = nil,
		["Color"] = Color3.fromRGB(240, 241, 244)
	},
	["Grade"] = {
		[2066] = -0.04,
		[2041] = 0,
		[2068] = 0.05,
		[2069] = nil,
		["Tint"] = Color3.fromRGB(255, 252, 248)
	},
	["Sky"] = {
		["Passes"] = 420,
		[2167] = 120,
		["Up"] = nil,
		[2319] = 0.15,
		["spur"] = 71,
		["onGatehouse"] = nil,
		["Kinds"] = {
			{
				["Gust"] = 0,
				[2322] = 0.4
			},
			{
				["Gust"] = 0.5,
				[2322] = 0.3
			},
			{
				["Gust"] = 1,
				[2322] = 0.3
			}
		},
		["Air"] = {
			["Patch"] = 0.6,
			["A"] = 3,
			[2326] = Vector3.new(1.04, 1, 0.92)
		}
	},
	["Place"] = {
		[951] = nil,
		[2329] = nil,
		["clamp"] = nil,
		["channelAt"] = 4,
		[1326] = 45,
		[2331] = 0.9,
		["Gold"] = 2.5,
		["Main"] = { 0.2, 0.5 },
		["MainFar"] = { 0.6, 1 },
		["Forest"] = { 0.8, 1 }
	}
}
config.BloodMoon = {
	["Charms"] = 0,
	["channelAt"] = nil,
	[2333] = nil,
	[2069] = nil,
	[2334] = 0.24,
	[2336] = 1.4,
	[2337] = 0.74,
	[2338] = nil,
	[2079] = 0,
	[2044] = nil,
	[2042] = nil,
	[2043] = nil,
	[2047] = nil,
	[2048] = nil,
	[2061] = nil,
	["From"] = { 19, 20.5 },
	["Until"] = { 4.5, 5.5 },
	["Tint"] = Color3.fromRGB(235, 14, 4),
	["HaloColor"] = Color3.fromRGB(255, 30, 16),
	["ColorShift_Top"] = Color3.fromRGB(210, 56, 44),
	["Ambient"] = Color3.fromRGB(46, 20, 24),
	["OutdoorAmbient"] = Color3.fromRGB(88, 36, 40),
	["Atmosphere"] = {
		["X1"] = nil,
		["Z1"] = nil,
		["A"] = 1.9,
		["Color"] = Color3.fromRGB(116, 28, 26),
		["Decay"] = Color3.fromRGB(30, 6, 8)
	},
	["Clouds"] = {
		["X1"] = nil,
		["Color"] = Color3.fromRGB(112, 42, 40)
	},
	["Grade"] = {
		[2066] = 0.1,
		[2068] = 0.14,
		[2069] = nil,
		["Tint"] = Color3.fromRGB(255, 212, 204)
	}
}
config.Eclipse = {
	["Charms"] = 0,
	[2166] = 150,
	[2344] = 30,
	["mountainSetup"] = nil,
	[2345] = 1.7,
	[2346] = 0.1,
	[2347] = nil,
	[2336] = 2.8,
	[2337] = 0.6,
	[2079] = 0,
	[2041] = 0.35,
	[2046] = -1.8,
	[2044] = nil,
	[2042] = nil,
	[2043] = nil,
	[2047] = nil,
	[2048] = nil,
	[2061] = nil,
	[2349] = 0.9,
	[2350] = 0.6,
	[2351] = nil,
	[2352] = 16,
	[2353] = 700,
	["Vector2"] = 1.4,
	["Size"] = config.DayNight.Sky.SunAngularSize,
	["CoronaColor"] = Color3.fromRGB(255, 244, 226),
	["ColorShift_Top"] = Color3.fromRGB(0, 0, 0),
	["Ambient"] = Color3.fromRGB(20, 18, 24),
	["OutdoorAmbient"] = Color3.fromRGB(48, 36, 32),
	["Atmosphere"] = {
		["climbShoots"] = 0.32,
		["Gorge"] = 0,
		["X1"] = nil,
		["Z1"] = nil,
		[2052] = 0,
		["A"] = 2.4,
		["Color"] = Color3.fromRGB(255, 150, 60),
		["Decay"] = Color3.fromRGB(8, 8, 16)
	},
	["Clouds"] = {
		["X1"] = nil,
		["Color"] = Color3.fromRGB(40, 34, 36)
	},
	["Grade"] = {
		[2066] = 0.1,
		[2068] = 0.12,
		[2069] = nil,
		["Tint"] = Color3.fromRGB(255, 226, 204)
	},
	["HorizonGlow"] = Color3.fromRGB(255, 130, 40)
}
local entryTable = nil

local function safeDistance(self_2: number, value_15: number) --[[ Line: 3145 ]]
	--[[
	Upvalues:
		[1] = config
		[2] = entryTable
	--]]
	local Safe = config.Forest.Safe
	local entryState = entryTable
	local X

	if entryState == nil then
		entryState = {
			(1 / 0),
			(-1 / 0),
			(1 / 0),
			(-1 / 0)
		}

		for index_3, collection in v_112 do
			X = math.min(entryState[1], collection.X)
			local value_16 = math.max(entryState[2], collection.X)
			entryState[1] = X
			entryState[2] = value_16
			local v_95 = math.min(entryState[3], collection.Y)
			local v_96 = math.max(entryState[4], collection.Y)
			entryState[3] = v_95
			entryState[4] = v_96
		end

		entryTable = entryState
	end

	local v_97 = entryState[1] - self_2
	local v_98 = self_2 - entryState[2]
	local value_16 = math.max(v_97, 0, v_98)
	v_98 = entryState[3] - value_15
	v_97 = value_15 - entryState[4]
	entryState = math.max(v_98, 0, v_97)
	v_98 = value_16 * value_16 + entryState * entryState
	value_16 = math.sqrt(v_98)

	if Safe.Round + 60 < value_16 then
		return value_16 - Safe.Round
	end

	value_16 = #Safe.Corners
	entryState = 0

	for index_4 = 1, value_16 do
		X = v_112[index_4]
		local X_2 = v_112[index_4 % value_16 + 1]
		local value_17 = X_2.X - X.X
		local value_18 = X_2.Y - X.Y
		local value_19 = value_17 * (value_15 - X.Y) - value_18 * (self_2 - X.X)

		if value_19 ~= 0 then
			local value_20 = value_19 > 0 and 1 or -1

			if entryState == 0 then
				entryState = value_20
			elseif value_20 ~= entryState then
				local flag = false
			end
		end

		local value_20 = (self_2 - X.X) * value_17 + (value_15 - X.Y) * value_18
		value_19 = value_17 * value_17 + value_18 * value_18
		local value_21 = value_20 / math.max(value_19, 0.001)
		value_20 = math.clamp(value_21, 0, 1)
		value_21 = X.X + value_17 * value_20 - self_2
		value_17 = X.Y + value_18 * value_20 - value_15
		value_20 = value_21 * value_21 + value_17 * value_17
		value_21 = math.sqrt(value_20)
		v_98 = math.min(v_98, value_21)
	end

	if true then
		v_98 = -v_98
	end

	return (1 / 0) - Safe.Round
end
config.safeDistance = safeDistance

local flagTable = nil
local amount = 0

local function nearBonfire(value_22: number, value_23: number) --[[ Line: 3205 ]]
	--[[
	Upvalues:
		[1] = flagTable
		[2] = amount
	--]]
	local flagState = flagTable
	local Bonfires, value_24

	if flagState == nil then
		Bonfires = require(script.Parent.Bonfires)
		flagState = {}

		if Bonfires.noFightOn() then
			for index_5, OnSafeGround in Bonfires.List do
				if OnSafeGround.OnSafeGround then
					continue
				end

				table.insert(flagState, OnSafeGround.At)
			end

			amount = Bonfires.NoFight * Bonfires.NoFight
		end

		flagTable = flagState
	end

	for index_6, collection_2 in flagState do
		Bonfires = value_22 - collection_2.X
		value_24 = value_23 - collection_2.Y

		if Bonfires * Bonfires + value_24 * value_24 > amount then
			continue
		end

		return true
	end

	return false
end

local function inNoFight(self_3: vector) --[[ Line: 3229 ]]
	--[[
	Upvalues:
		[1] = config
		[2] = nearBonfire
	--]]
	return config.safeDistance(self_3.X, self_3.Z) <= 0 and true or (config.inShrineGrove(self_3.X, self_3.Z, 0) or nearBonfire(self_3.X, self_3.Z))
end
config.inNoFight = inNoFight

local function inBossWay(self_4: vector) --[[ Line: 3235 ]]
	--[[
	Upvalues:
		[1] = config
		[2] = value
	--]]
	local Boss_5 = config.Boss

	if not Boss_5.Built then
		return false
	end

	local flag_2 = Boss_5.Way.Half + (value and 0 or 2)
	local flag_3

	if value then
		flag_3 = Boss_5.GateZ + 2
	else
		flag_3 = -config.GravelRadius
	end

	local flag_4 = self_4.X - Boss_5.Centre.X

	if math.abs(flag_4) < flag_2 and self_4.Z < flag_3 then
		local v_99 = self_4.Z > Boss_5.MouthZ - 4
	else
		local flag_5 = false
	end

	return flag_4
end
config.inBossWay = inBossWay

local function wayEnd() --[[ Line: 3247 ]]
	--[[
	Upvalues:
		[1] = config
	--]]
	local Boss_6 = config.Boss
	return not Boss_6.WayOut and 0 or Boss_6.GateZ + Boss_6.WayOut
end

local function segmentDistance(value_25: number, value_26: number, X_3: vector, X_4: vector) --[[ Line: 3264 ]]
	local value_27 = X_4.X - X_3.X
	local value_28 = X_4.Z - X_3.Z
	local value_29 = (value_25 - X_3.X) * value_27 + (value_26 - X_3.Z) * value_28
	local value_30 = value_27 * value_27 + value_28 * value_28
	local value_31 = value_29 / math.max(value_30, 0.001)
	value_30 = math.clamp(value_31, 0, 1)
	value_31 = X_3.X + value_27 * value_30 - value_25
	value_27 = X_3.Z + value_28 * value_30 - value_26
	value_30 = value_31 * value_31 + value_27 * value_27
	return math.sqrt(value_30)
end

local function boxDistance(self_5: number, value_32: number, value_33: number, value_34: number, value_35: number, value_36: number) --[[ Line: 3259 ]]
	local v_100 = value_33 - self_5
	local v_101 = self_5 - value_34
	local value_37 = math.max(v_100, 0, v_101)
	v_101 = value_35 - value_32
	v_100 = value_32 - value_36
	local value_38 = math.max(v_101, 0, v_100)
	v_101 = value_37 * value_37 + value_38 * value_38
	return math.sqrt(v_101)
end
config.boxDistance = boxDistance

config.segmentDistance = segmentDistance

local function flatDistance(self_6: number, value_39: number, flag_6: boolean?) --[[ Line: 3272 ]]
	--[[
	Upvalues:
		[1] = config
		[2] = segmentDistance
	--]]
	local Forest_2 = config.Forest
	local Boss_7 = config.Boss
	local Beginners = config.Beginners
	local value_40 = self_6 * self_6 + value_39 * value_39
	local value_41 = math.sqrt(value_40) - config.WallRadius

	if not flag_6 then
		value_40 = self_6 - Forest_2.Centre.X
		local value_42 = value_39 - Forest_2.Centre.Y
		local value_43 = Forest_2.Radius + Forest_2.TerrainTo
		local value_44 = value_40 * value_40 + value_42 * value_42
		value_42 = value_43 - math.sqrt(value_44)
		value_41 = math.min(value_41, value_42)
	end

	local value_42 = self_6 - Beginners.Centre.X
	local value_44 = value_39 - Beginners.Centre.Z
	local value_43 = value_42 * value_42 + value_44 * value_44
	value_44 = math.sqrt(value_43) - Beginners.WallRadius
	value_43 = math.min(value_41, value_44)
	value_44 = self_6 - Boss_7.Centre.X
	value_41 = value_39 - Boss_7.Centre.Z
	value_42 = value_44 * value_44 + value_41 * value_41
	value_44 = math.sqrt(value_42) - (Boss_7.OuterWall or Boss_7.WallRadius)
	value_42 = math.min(value_43, value_44)
	value_43 = math.min(value_42, config.safeDistance(self_6, value_39))
	local value_45 = Boss_7.Centre.X - Boss_7.Way.Half
	value_42 = Boss_7.Centre.X + Boss_7.Way.Half
	local MouthZ = Boss_7.MouthZ
	Boss_7 = config.Boss
	local value_46 = not Boss_7.WayOut and 0 or Boss_7.GateZ + Boss_7.WayOut
	local v_102 = value_45 - self_6
	value_45 = self_6 - value_42
	value_42 = math.max(v_102, 0, value_45)
	value_45 = MouthZ - value_39
	local v_103 = value_39 - value_46
	local value_47 = math.max(value_45, 0, v_103)
	value_45 = value_42 * value_42 + value_47 * value_47
	value_42 = math.sqrt(value_45)
	value_45 = math.min(value_43, value_42)
	local vector3_30 = Vector3.new(Beginners.Centre.X, 0, Beginners.Centre.Z)
	local v_104 = segmentDistance(self_6, value_39, vector3_30.Unit * config.GravelRadius, vector3_30 - vector3_30.Unit * Beginners.Radius)
	local v_105 = math.min(value_45, v_104)

	for index_7, entryData in Forest_2.ClearPaths do
		value_45 = segmentDistance(self_6, value_39, entryData[1], entryData[2])
		v_105 = math.min(v_105, value_45)
	end

	return v_105
end
config.flatDistance = flatDistance

local flag_7 = nil

local function reachOfFlat() --[[ Line: 3298 ]]
	--[[
	Upvalues:
		[1] = flag_7
		[2] = config
	--]]
	if flag_7 then
		return flag_7
	end

	local Boss_8 = config.Boss
	local Beginners_2 = config.Beginners
	local v_106 = config.Forest.Safe
	local v_107 = Vector2.new(Beginners_2.Centre.X, Beginners_2.Centre.Z).Magnitude + Beginners_2.WallRadius
	local v_108 = math.max(config.WallRadius, v_107)
	v_107 = Vector2.new(Boss_8.Centre.X, Boss_8.Centre.Z).Magnitude + (Boss_8.OuterWall or Boss_8.WallRadius)
	local v_109 = math.max(v_108, v_107)
	local Magnitude = Vector2.new(math.abs(Boss_8.Centre.X) + Boss_8.Way.Half, Boss_8.MouthZ).Magnitude
	local v_110 = math.max(v_109, Magnitude)

	for index_8, position in v_106.Corners do
		local v_111 = position.Magnitude + v_106.Round
		v_110 = math.max(v_110, v_111)
	end

	for index_9, entry_2 in config.Forest.ClearPaths do
		Magnitude = Vector2.new(entry_2[1].X, entry_2[1].Z).Magnitude
		v_106 = Vector2.new(entry_2[2].X, entry_2[2].Z).Magnitude
		v_110 = math.max(v_110, Magnitude, v_106)
	end

	flag_7 = v_110
	return v_110
end

local capturedVar_u_112 = nil
local entry_3 = {}

local function riverSetup() --[[ Line: 3324 ]]
	--[[
	Upvalues:
		[1] = config
		[2] = entry_3
		[3] = capturedVar_u_112
	--]]
	local River = config.Forest.River
	local value_48 = River.Half + River.Bank + 70
	local v_113 = {}

	for index_10 = 1, #River.Line - 1 do
		local X_5 = River.Line[index_10]
		local X_6 = River.Line[index_10 + 1]
		local v_114 = {
			X_5.X,
			X_5.Y,
			X_6.X,
			X_6.Y
		}
		table.insert(v_113, v_114)
		local v_115 = (math.min(X_5.X, X_6.X) - value_48) / 64
		local v_116 = math.floor(v_115)
		local v_117 = (math.max(X_5.X, X_6.X) + value_48) / 64

		for index_11 = v_116, math.floor(v_117) do
			local v_118 = (math.min(X_5.Y, X_6.Y) - value_48) / 64
			local v_119 = math.floor(v_118)
			local v_120 = (math.max(X_5.Y, X_6.Y) + value_48) / 64

			for index_12 = v_119, math.floor(v_120) do
				local v_121 = index_11 * 4096 + index_12
				local flag_8 = entry_3[v_121]

				if flag_8 == nil then
					local v_122 = {}
					entry_3[v_121] = v_122
				end

				v_121 = #v_113
				table.insert(flag_8, v_121)
			end
		end
	end

	capturedVar_u_112 = v_113
	return v_113
end

local function riverAt(self_7: number, value_49: number) --[[ Line: 3349 ]]
	--[[
	Upvalues:
		[1] = value
		[2] = config
		[3] = capturedVar_u_112
		[4] = riverSetup
		[5] = entry_3
	--]]
	if not value or config.Forest.River == nil then
		return (1 / 0)
	end

	local entry_4 = capturedVar_u_112 or riverSetup()
	local value_50 = self_7 / 64
	local value_51 = math.floor(value_50) * 4096
	value_50 = value_49 / 64
	local collection_3 = entry_3[value_51 + math.floor(value_50)]

	if collection_3 == nil then
		return (1 / 0)
	end

	for index_13, collection_4 in collection_3 do
		local entry_5 = entry_4[collection_4]
		local value_52 = entry_5[3] - entry_5[1]
		local value_53 = entry_5[4] - entry_5[2]
		local value_54 = (self_7 - entry_5[1]) * value_52 + (value_49 - entry_5[2]) * value_53
		local value_55 = value_52 * value_52 + value_53 * value_53
		local value_56 = value_54 / math.max(value_55, 0.001)
		value_55 = math.clamp(value_56, 0, 1)
		value_56 = entry_5[1] + value_52 * value_55 - self_7
		value_52 = entry_5[2] + value_53 * value_55 - value_49
		value_55 = value_56 * value_56 + value_52 * value_52
		value_51 = math.min(value_51, value_55)
	end

	return math.sqrt((1 / 0))
end
config.riverAt = riverAt

local function riverX(self_8: number) --[[ Line: 3371 ]]
	--[[
	Upvalues:
		[1] = config
	--]]
	local Line = config.Forest.River.Line
	local flag_9 = #Line

	if self_8 < Line[1].Y or Line[flag_9].Y < self_8 then
		return nil
	end

	local flag_10 = 1

	while flag_9 - flag_10 > 1 do
		local X_7 = (flag_10 + flag_9) // 2

		if Line[X_7].Y <= self_8 then
			flag_10 = X_7
		else
			flag_9 = X_7
		end
	end

	local X_7 = Line[flag_10]
	local X_8 = Line[flag_9]
	local value_57 = (X_8.X - X_7.X) * (self_8 - X_7.Y)
	local value_58 = X_8.Y - X_7.Y
	return X_7.X + value_57 / math.max(value_58, 0.001)
end
config.riverX = riverX

local function farSide(self_9: number, param_5: number) --[[ Line: 3391 ]]
	--[[
	Upvalues:
		[1] = value
		[2] = config
	--]]
	if not value or config.Forest.River == nil then
		return false
	end

	local flag_11 = config.riverX(param_5)
	local flag_12

	if flag_11 == nil then
		flag_12 = false
	else
		flag_12 = flag_11 < self_9
	end

	return flag_12
end
config.farSide = farSide

local function riverWater() --[[ Line: 3400 ]]
	--[[
	Upvalues:
		[1] = config
	--]]
	local Forest_3 = config.Forest
	return -(Forest_3.River.Water + Forest_3.Raised)
end
config.riverWater = riverWater

local function inForestRiver(self_10: vector) --[[ Line: 3407 ]]
	--[[
	Upvalues:
		[1] = value
		[2] = config
	--]]
	local River_2

	if value then
		River_2 = config.Forest.River
	else
		River_2 = nil
	end

	if River_2 == nil or self_10.Y > config.riverWater() + 1 then
		return false
	else
		return config.riverAt(self_10.X, self_10.Z) < River_2.Half + River_2.Bank
	end
end
config.inForestRiver = inForestRiver

local function channelAt(value_59: number) --[[ Line: 3418 ]]
	--[[
	Upvalues:
		[1] = config
	--]]
	local River_3 = config.Forest.River

	if value_59 > River_3.Half then
		return -(River_3.Water + 2) * (1 - (value_59 - River_3.Half) / River_3.Bank)
	end

	local value_60 = value_59 / River_3.Half
	return -River_3.Bed + (River_3.Bed - River_3.Water - 2) * value_60 * value_60
end

local capturedVar_u_123 = nil
local entry_6 = {}

local function streamSetup() --[[ Line: 3432 ]]
	--[[
	Upvalues:
		[1] = config
		[2] = entry_6
		[3] = capturedVar_u_123
	--]]
	local Stream = config.Forest.Stream
	local v_124 = {}

	for index_14, Depth in { Stream.Upper, Stream.Lower } do
		local LineTable = Depth.Line

		for index_15 = 1, #LineTable - 1 do
			local entry_7 = LineTable[index_15]
			local entry_8 = LineTable[index_15 + 1]
			local v_125 = {
				entry_7[1],
				entry_7[2],
				entry_8[1],
				entry_8[2],
				entry_7[3],
				entry_8[3],
				entry_7[4] or Depth.Level,
				entry_8[4] or Depth.Level,
				entry_7[5] or Depth.Depth,
				entry_8[5] or Depth.Depth,
				Depth.Bank,
				Depth == Stream.Lower,
				Depth.Brim or 0.6
			}
			table.insert(v_124, v_125)
			local value_61 = math.max(entry_7[3], entry_8[3]) + Depth.Bank + 70
			local v_126 = (math.min(entry_7[1], entry_8[1]) - value_61) / 64
			local v_127 = math.floor(v_126)
			local v_128 = (math.max(entry_7[1], entry_8[1]) + value_61) / 64

			for index_16 = v_127, math.floor(v_128) do
				local v_129 = (math.min(entry_7[2], entry_8[2]) - value_61) / 64
				local v_130 = math.floor(v_129)
				local v_131 = (math.max(entry_7[2], entry_8[2]) + value_61) / 64

				for index_17 = v_130, math.floor(v_131) do
					local v_132 = index_16 * 4096 + index_17
					local flag_13 = entry_6[v_132]

					if flag_13 == nil then
						local v_133 = {}
						entry_6[v_132] = v_133
					end

					v_132 = #v_124
					table.insert(flag_13, v_132)
				end
			end
		end
	end

	capturedVar_u_123 = v_124
	return v_124
end

local function streamAt(self_11: number, value_62: number, flag_14: boolean?) --[[ Line: 3470 ]]
	--[[
	Upvalues:
		[1] = value
		[2] = config
		[3] = capturedVar_u_123
		[4] = streamSetup
		[5] = entry_6
	--]]
	if not value or config.Forest.Stream == nil then
		return (1 / 0), 0, 0, 0, 0, false, 0.6
	end

	local entry_9 = capturedVar_u_123 or streamSetup()
	local flag_15 = self_11 / 64
	local value_63 = math.floor(flag_15) * 4096
	flag_15 = value_62 / 64
	local collection_5 = entry_6[value_63 + math.floor(flag_15)]

	if collection_5 == nil then
		return (1 / 0), 0, 0, 0, 0, false, 0.6
	end

	value_63 = config.cliffX(value_62)
	flag_15 = (1 / 0)
	local value_64 = 0
	local value_65 = (1 / 0)

	for index_18, collection_6 in collection_5 do
		local entry_10 = entry_9[collection_6]
		local value_66, value_67, value_68, value_69, v_134, value_70, value_71, value_72, v_135, value_73, flag_16

		if flag_14 then
			if entry_10[12] then
				value_66 = entry_10[3] - entry_10[1]
				value_67 = entry_10[4] - entry_10[2]
				value_68 = (self_11 - entry_10[1]) * value_66 + (value_62 - entry_10[2]) * value_67
				value_69 = value_66 * value_66 + value_67 * value_67
				v_134 = value_68 / math.max(value_69, 0.001)
				value_70 = math.clamp(v_134, 0, 1)
				value_71 = entry_10[1] + value_66 * value_70 - self_11
				value_72 = entry_10[2] + value_67 * value_70 - value_62
				v_135 = value_71 * value_71 + value_72 * value_72
				value_73 = math.sqrt(v_135)
				flag_16 = value_73 - (entry_10[5] + (entry_10[6] - entry_10[5]) * value_70)

				if flag_16 < flag_15 then
					value_65 = value_73
					value_64 = value_70
					local entry_11 = entry_10
					flag_15 = flag_16
				end
			end
		elseif value_63 then
			local flag_17

			if entry_10[12] then
				flag_17 = self_11 < value_63
			else
				flag_17 = value_63 < self_11
			end

			if not flag_17 then
				value_66 = entry_10[3] - entry_10[1]
				value_67 = entry_10[4] - entry_10[2]
				value_68 = (self_11 - entry_10[1]) * value_66 + (value_62 - entry_10[2]) * value_67
				value_69 = value_66 * value_66 + value_67 * value_67
				v_134 = value_68 / math.max(value_69, 0.001)
				value_70 = math.clamp(v_134, 0, 1)
				value_71 = entry_10[1] + value_66 * value_70 - self_11
				value_72 = entry_10[2] + value_67 * value_70 - value_62
				v_135 = value_71 * value_71 + value_72 * value_72
				value_73 = math.sqrt(v_135)
				flag_16 = value_73 - (entry_10[5] + (entry_10[6] - entry_10[5]) * value_70)

				if flag_16 < flag_15 then
					value_65 = value_73
					value_64 = value_70
					local entry_11 = entry_10
					flag_15 = flag_16
				end
			end
		else
			value_66 = entry_10[3] - entry_10[1]
			value_67 = entry_10[4] - entry_10[2]
			value_68 = (self_11 - entry_10[1]) * value_66 + (value_62 - entry_10[2]) * value_67
			value_69 = value_66 * value_66 + value_67 * value_67
			v_134 = value_68 / math.max(value_69, 0.001)
			value_70 = math.clamp(v_134, 0, 1)
			value_71 = entry_10[1] + value_66 * value_70 - self_11
			value_72 = entry_10[2] + value_67 * value_70 - value_62
			v_135 = value_71 * value_71 + value_72 * value_72
			value_73 = math.sqrt(v_135)
			flag_16 = value_73 - (entry_10[5] + (entry_10[6] - entry_10[5]) * value_70)

			if flag_16 < flag_15 then
				value_65 = value_73
				value_64 = value_70
				local entry_11 = entry_10
				flag_15 = flag_16
			end
		end
	end

	if nil == nil then
		return (1 / 0), 0, 0, 0, 0, false, 0.6
	else
		return value_65, entry_11[5] + (entry_11[6] - entry_11[5]) * value_64, entry_11[7] + (entry_11[8] - entry_11[7]) * value_64, entry_11[9] + (entry_11[10] - entry_11[9]) * value_64, entry_11[11], entry_11[12], entry_11[13]
	end
end
config.streamAt = streamAt

local function streamWater(self_12: number, param_6: number, flag_18: number, param_7: boolean?) --[[ Line: 3511 ]]
	--[[
	Upvalues:
		[1] = config
	--]]
	local flag_19, value_74, value_368, value_369 = config.streamAt(self_12, param_6, param_7)

	if value_74 <= flag_19 then
		return nil
	else
		value_74 = value_368 - config.Forest.Raised

		if value_74 <= flag_18 or flag_18 < value_74 - value_369 - 2 then
			return nil
		else
			return value_74
		end
	end
end
config.streamWater = streamWater

local function inside(flag_20: number, value_75: number, entityState) --[[ Line: 3524 ]]
	local index_19 = #entityState

	for index_20 = 1, #entityState do
		local X_9 = entityState[index_20]
		local X_10 = entityState[index_19]

		if value_75 < X_9.Y ~= (value_75 < X_10.Y) and flag_20 < (X_10.X - X_9.X) * (value_75 - X_9.Y) / (X_10.Y - X_9.Y) + X_9.X then
			local v_138 = not v_138
		end

		index_19 = index_20
	end

	return false
end

local function lineDistance(value_76: number, value_77: number, entityStateTable, flag_21: boolean) --[[ Line: 3539 ]]
	local value_78 = #entityStateTable
	local value_79

	if flag_21 then
		value_79 = value_78
	else
		value_79 = value_78 - 1
	end

	for index_21 = 1, value_79 do
		local X_11 = entityStateTable[index_21]
		local X_12 = entityStateTable[index_21 % value_78 + 1]
		local value_80 = X_12.X - X_11.X
		local value_81 = X_12.Y - X_11.Y
		local value_82 = (value_76 - X_11.X) * value_80 + (value_77 - X_11.Y) * value_81
		local value_83 = value_80 * value_80 + value_81 * value_81
		local value_84 = value_82 / math.max(value_83, 0.001)
		value_83 = math.clamp(value_84, 0, 1)
		value_84 = X_11.X + value_80 * value_83 - value_76
		value_80 = X_11.Y + value_81 * value_83 - value_77
		value_83 = value_84 * value_84 + value_80 * value_80
		local v_139 = math.min(v_139, value_83)
	end

	return math.sqrt((1 / 0))
end

local function smooth(param_8: number) --[[ Line: 3553 ]]
	local value_85 = math.clamp(param_8, 0, 1)
	return value_85 * value_85 * (3 - value_85 * 2)
end

local entry_12 = nil
local capturedVar_u_140 = {
	0,
	0,
	0,
	0
}
local entry_13 = {}
local amount_2 = nil

local function mountainBackEdge(TopArea) --[[ Line: 3571 ]]
	--[[
	Upvalues:
		[1] = lineDistance
	--]]
	local TopAreaTable = TopArea.TopArea
	local entry_14 = {}
	local entry_15 = {}
	local X_13

	for index_22, TopArea_2 in TopAreaTable do
		local value_86 = (TopAreaTable[index_22 % #TopAreaTable + 1] - TopArea_2).Magnitude / 4
		X_13 = math.floor(value_86)
		value_86 = math.max(1, X_13)

		for index_23 = 0, value_86 - 1 do
			X_13 = TopArea_2:Lerp(flagData, index_23 / value_86)
			table.insert(entry_14, X_13)
			local value_87 = lineDistance(X_13.X, X_13.Y, TopArea.Slopes, true) > 8
			table.insert(entry_15, value_87)
		end
	end

	local value_87 = #entry_14
	local value_86 = table.find(entry_15, false) or value_87
	local flagData = {}
	local flag_22 = {}

	for index_24 = 1, value_87 do
		X_13 = (value_86 + index_24 - 1) % value_87 + 1

		if entry_15[X_13] then
			table.insert(flag_22, entry_14[X_13])
		else
			if #flag_22 <= #flagData then
				flag_22 = flagData
			end

			flagData = flag_22
			flag_22 = {}
		end
	end

	if #flag_22 <= #flagData then
		flag_22 = flagData
	end

	return flag_22
end

local function nearestOnLine(value_88: number, value_89: number, entityStateState) --[[ Line: 3604 ]]
	local value_90 = (1 / 0)

	for index_25 = 1, #entityStateState - 1 do
		local X_14 = entityStateState[index_25]
		local X_15 = entityStateState[index_25 + 1]
		local value_91 = X_15.X - X_14.X
		local value_92 = X_15.Y - X_14.Y
		local value_93 = (value_88 - X_14.X) * value_91 + (value_89 - X_14.Y) * value_92
		local value_94 = value_91 * value_91 + value_92 * value_92
		local value_95 = value_93 / math.max(value_94, 0.001)
		value_94 = math.clamp(value_95, 0, 1)
		value_95 = X_14.X + value_91 * value_94
		value_91 = X_14.Y + value_92 * value_94
		value_94 = (value_95 - value_88) ^ 2 + (value_91 - value_89) ^ 2

		if value_94 >= value_90 then
			continue
		end

		local vector2_2 = Vector2.new(value_95, value_91)
		value_90 = value_94
	end

	return entityStateState[1]
end

local function mountainRidge(TopArea_3, stateMap) --[[ Line: 3623 ]]
	--[[
	Upvalues:
		[1] = inside
		[2] = nearestOnLine
		[3] = entry_13
	--]]
	local Ridge = TopArea_3.Ridge
	local random = Random.new(Ridge.Seed)
	local entry_16 = { 0 }

	for index_26 = 2, #stateMap do
		entry_16[index_26] = entry_16[index_26 - 1] + (stateMap[index_26] - stateMap[index_26 - 1]).Magnitude
	end

	local value_96 = entry_16[#stateMap]

	local function at(value_97: number) --[[ Line: 3632 ]]
		--[[
		Upvalues:
			[1] = stateMap
			[2] = entry_16
			[3] = inside
			[4] = TopArea_3
		--]]
		local amount_3 = 1

		while amount_3 < #stateMap do
			local Unit_6 = entry_16[amount_3 + 1] - value_97
			local entry_17 = math.abs(Unit_6)
			Unit_6 = entry_16[amount_3] - value_97

			if entry_17 >= math.abs(Unit_6) then
				break
			end

			amount_3 = amount_3 + 1
		end

		local entry_17 = stateMap
		local Unit_6 = #stateMap
		local v_141 = amount_3 + 6
		local value_98 = entry_17[math.min(Unit_6, v_141)]
		entry_17 = amount_3 - 6
		Unit_6 = (value_98 - stateMap[math.max(1, entry_17)]).Unit
		local vector2_3 = Vector2.new(Unit_6.Y, -Unit_6.X)
		Unit_6 = stateMap[amount_3]

		if inside(Unit_6.X + vector2_3.X * 6, Unit_6.Y + vector2_3.Y * 6, TopArea_3.TopArea) then
			local v_142 = -vector2_3
		end

		return Unit_6, vector2_3
	end

	local entry_18 = {}

	for index_27 in Ridge.Peaks do
		local v_143 = { random:NextNumber(Ridge.Shoulders[1], Ridge.Shoulders[2]), random:NextNumber(Ridge.Shoulders[1], Ridge.Shoulders[2]) }
		table.insert(entry_18, v_143)
	end

	local value_99 = random:NextNumber(0, (math.pi * 2))

	local function heightAt(value_100: number) --[[ Line: 3651 ]]
		--[[
		Upvalues:
			[1] = Ridge
			[2] = value_96
			[3] = entry_18
		--]]
		local Floor = Ridge.Floor

		for index_28, entry_19 in Ridge.Peaks do
			local value_101 = value_100 - entry_19[1] * value_96

			if value_101 > 0 then
				local value_102 = entry_18[index_28][2]
			else
				local value_102 = entry_18[index_28][1]
			end

			local value_103 = entry_19[2] - value_102 * math.abs(value_101)
			local v_144 = math.max(Floor, value_103)
		end

		local value_103 = value_100 / 37 + 1.3
		local value_102 = math.sin(value_103) * 0.5
		value_103 = value_100 / 17 + 4.1
		local value_104 = value_102 + math.sin(value_103) * 0.3
		value_103 = value_100 / 71 + 0.7
		value_102 = (value_104 + math.sin(value_103) * 0.6) / 1.4
		value_103 = Ridge.Crest * value_102
		value_102 = Floor / 400
		value_104 = Floor + value_103 * math.min(1, value_102)
		value_103 = value_96 - value_100
		value_102 = math.min(value_100, value_103) / Ridge.EndTaper
		value_103 = math.clamp(value_102, 0, 1)
		return value_104 * (value_103 * value_103 * (3 - value_103 * 2) * 0.65 + 0.35)
	end

	local entry_20 = {}

	while 0 <= value_96 do
		local X_16, v_145 = at(value_108)
		local value_105 = Ridge.Out[2] - Ridge.Out[1]
		local value_106 = value_108 / 140 + value_99
		local value_107 = Ridge.Out[1] + value_105 * (math.sin(value_106) * 0.5 + 0.5)
		local v_146 = {
			X_16.X + v_145.X * value_107,
			X_16.Y + v_145.Y * value_107,
			heightAt(value_108),
			v_145.X,
			v_145.Y
		}
		table.insert(entry_20, v_146)
		local value_108 = value_108 + 16
	end

	local function pointAt(value_109: number) --[[ Line: 3670 ]]
		--[[
		Upvalues:
			[1] = entry_20
		--]]
		local value_110 = value_109 / 16
		local v_147 = math.round(value_110) + 1
		value_110 = #entry_20
		return entry_20[math.clamp(v_147, 1, value_110)]
	end

	local capturedVar_u_148 = {}

	local function spur(entityStateData, value_111: number, value_112: number, value_113: number) --[[ Line: 3675 ]]
		--[[
		Upvalues:
			[1] = nearestOnLine
			[2] = TopArea_3
			[3] = capturedVar_u_148
		--]]
		local X_17 = nearestOnLine(entityStateData[1], entityStateData[2], TopArea_3.Foot)
		local v_149 = {
			entityStateData[1],
			entityStateData[2],
			entityStateData[3] * value_112,
			entityStateData[1] + (X_17.X - entityStateData[1]) * value_111,
			entityStateData[2] + (X_17.Y - entityStateData[2]) * value_111,
			entityStateData[3] * value_113
		}
		table.insert(capturedVar_u_148, v_149)
	end

	table.clear(entry_13)

	for index_29, entry_21 in Ridge.Peaks do
		local value_114 = entry_21[1] * value_96 / 16
		local v_150 = math.round(value_114) + 1
		local v_151 = #entry_20
		local entry_22 = entry_20[math.clamp(v_150, 1, v_151)]
		local vector3_31 = Vector3.new(entry_22[1], entry_22[3], entry_22[2])
		table.insert(entry_13, vector3_31)
		spur(entry_22, Ridge.Spur, 0.92, 0.3)
	end

	for index_30 = 1, Ridge.Buttresses do
		local value_115 = random:NextNumber(0.04, 0.96) * value_96 / 16
		local v_152 = math.round(value_115) + 1
		local v_153 = #entry_20
		spur(entry_20[math.clamp(v_152, 1, v_153)], random:NextNumber(0.35, 0.65), random:NextNumber(0.7, 0.88), random:NextNumber(0.25, 0.4))
	end

	return entry_20, capturedVar_u_148
end

local function mountainSetup() --[[ Line: 3692 ]]
	--[[
	Upvalues:
		[1] = config
		[2] = mountainRidge
		[3] = mountainBackEdge
		[4] = inside
		[5] = lineDistance
		[6] = entry_13
		[7] = nearestOnLine
		[8] = capturedVar_u_140
		[9] = entry_12
	--]]
	local Forest_4 = config.Forest
	local Mountain = Forest_4.Mountain
	local Ridge_2 = Mountain.Ridge
	local Grid = Mountain.Grid
	local Slopes = Mountain.Slopes
	local TopArea_4 = Mountain.TopArea
	local Foot = Mountain.Foot
	local collectionTable, collection_18 = mountainRidge(Mountain, (mountainBackEdge(Mountain)))

	for index_31, collection_7 in { Slopes, TopArea_4 } do
		for index_32, collection_8 in collection_7 do
			local flag_23 = math.min(flag_23, collection_8.X)
			local flag_24 = math.max(flag_24, collection_8.X)
			local flag_25 = math.min(flag_25, collection_8.Y)
			local flag_26 = math.max(flag_26, collection_8.Y)
		end
	end

	local amount_4 = (1 / 0)
	local amount_5 = (1 / 0)

	for index_33, collectionState in collectionTable do
		local value_116 = collectionState[3] / Ridge_2.Side
		local v_155 = collectionState[1] - value_116
		local amount_6 = amount_5
		amount_5 = math.min(amount_6, v_155)
		local v_156 = collectionState[1] + value_116
		local v_157 = math.max(v_157, v_156)
		local v_158 = collectionState[2] - value_116
		local amount_7 = amount_4
		amount_4 = math.min(amount_7, v_158)
		local v_159 = collectionState[2] + value_116
		local v_160 = math.max(v_160, v_159)
	end

	local value_117 = ((-1 / 0) - amount_5) / Grid
	local value_118 = math.ceil(value_117) + 2
	local value_119 = ((-1 / 0) - amount_4) / Grid
	local value_120 = math.ceil(value_119) + 2
	local v_161 = value_118 * value_120
	local entry_23 = table.create(v_161, 0)

	local function splat(value_121: number, value_122: number, value_123: number, value_124: number, value_125: number, value_126: number, value_127: number, value_128: number, value_129: number, value_130: number) --[[ Line: 3721 ]]
		--[[
		Upvalues:
			[1] = amount_5
			[2] = Grid
			[3] = value_118
			[4] = amount_4
			[5] = value_120
			[6] = entry_23
		--]]
		local value_131 = math.max(value_123, value_126) / math.min(value_129, value_130)
		local v_162 = (math.min(value_121, value_124) - value_131 - amount_5) / Grid
		local value_132 = math.floor(v_162)
		v_162 = math.max(0, value_132)
		value_132 = value_118 - 1
		local v_163 = (math.max(value_121, value_124) + value_131 - amount_5) / Grid
		local v_164 = math.ceil(v_163)
		v_163 = math.min(value_132, v_164)
		v_164 = (math.min(value_122, value_125) - value_131 - amount_4) / Grid
		value_132 = math.floor(v_164)
		v_164 = math.max(0, value_132)
		value_132 = value_120 - 1
		local v_165 = (math.max(value_122, value_125) + value_131 - amount_4) / Grid
		value_131 = math.ceil(v_165)
		v_165 = math.min(value_132, value_131)
		value_132 = value_124 - value_121
		value_131 = value_125 - value_122
		local value_133 = value_132 * value_132 + value_131 * value_131
		local value_134 = math.max(value_133, 0.001)

		for index_34 = v_162, v_163 do
			value_133 = amount_5 + index_34 * Grid

			for index_35 = v_164, v_165 do
				local value_135 = amount_4 + index_35 * Grid
				local value_136 = ((value_133 - value_121) * value_132 + (value_135 - value_122) * value_131) / value_134
				local value_137 = math.clamp(value_136, 0, 1)
				value_136 = value_133 - (value_121 + value_132 * value_137)
				local value_138 = value_135 - (value_122 + value_131 * value_137)
				value_135 = value_136 * value_136 + value_138 * value_138
				local value_139 = math.sqrt(value_135)
				local value_140 = value_139 <= 0.001 and 0 or (value_136 * value_127 + value_138 * value_128) / value_139
				value_138 = value_123 + (value_126 - value_123) * value_137
				value_137 = value_130 - value_129
				value_136 = (value_140 + 1) / 2
				local value_141 = math.clamp(value_136, 0, 1)
				value_136 = value_138 - (value_129 + value_137 * (value_141 * value_141 * (3 - value_141 * 2))) * value_139
				value_139 = index_34 * value_120 + index_35 + 1

				if entry_23[value_139] >= value_136 then
					continue
				end

				entry_23[value_139] = value_136
			end
		end
	end

	for index_36 = 1, #collectionTable - 1 do
		local entry_24 = collectionTable[index_36]
		local entry_25 = collectionTable[index_36 + 1]
		splat(entry_24[1], entry_24[2], entry_24[3], entry_25[1], entry_25[2], entry_25[3], entry_24[4], entry_24[5], Ridge_2.Side, Ridge_2.BackSide)
	end

	for index_37, collectionData in collection_18 do
		splat(collectionData[1], collectionData[2], collectionData[3], collectionData[4], collectionData[5], collectionData[6], 0, 0, Ridge_2.SpurSide, Ridge_2.SpurSide)
	end

	local Centre = Forest_4.Centre
	local Radius = Forest_4.Radius
	local amount_8 = (1 / 0)
	local amount_9 = (-1 / 0)
	local amount_10 = (1 / 0)
	local amount_11 = (-1 / 0)

	for index_38, TopArea_5 in TopArea_4 do
		local v_166 = TopArea_5.X - 10
		amount_8 = math.min(amount_8, v_166)
		local v_167 = TopArea_5.X + 10
		amount_9 = math.max(amount_9, v_167)
		local v_168 = TopArea_5.Y - 10
		amount_10 = math.min(amount_10, v_168)
		local v_169 = TopArea_5.Y + 10
		amount_11 = math.max(amount_11, v_169)
	end

	local entry_26 = table.create(v_161, 0)

	for index_39 = 0, value_118 - 1 do
		local value_142 = amount_5 + index_39 * Grid

		for index_40 = 0, value_120 - 1 do
			local value_143 = amount_4 + index_40 * Grid
			local v_170 = index_39 * value_120 + index_40 + 1
			local value_144 = entry_23[v_170]

			if value_144 > 0 then
				local flag_27

				if flag_23 <= value_142 and (value_142 <= flag_24 and (flag_25 <= value_143 and value_143 <= flag_26)) then
					flag_27 = inside(value_142, value_143, Slopes) or inside(value_142, value_143, TopArea_4)
				else
					flag_27 = false
				end

				if not flag_27 and (amount_8 <= value_142 and (value_142 <= amount_9 and (amount_10 <= value_143 and value_143 <= amount_11))) then
					if lineDistance(value_142, value_143, TopArea_4, true) < 10 then
						flag_27 = lineDistance(value_142, value_143, Slopes, true) < 10
					else
						flag_27 = false
					end
				end

				if flag_27 then
					local v_171 = lineDistance(value_142, value_143, Foot, false) / Mountain.FootRun
					local value_145 = math.clamp(v_171, 0, 1)
					local v_172 = value_144 * (value_145 * value_145 * (3 - value_145 * 2))
				else
					local value_146 = ((value_142 - Centre.X) ^ 2 + (value_143 - Centre.Y) ^ 2 < Radius * Radius or lineDistance(value_142, value_143, TopArea_4, true) >= lineDistance(value_142, value_143, Slopes, true)) and 0 or value_144
				end

				if value_144 > 0 then
					local amount_12 = 90
					local amount_13 = 1

					for index_41 = 1, 4 do
						local value_147 = math.noise(value_142 / amount_12, value_143 / amount_12, Ridge_2.Seed + index_41 * 3.7)
						local value_148 = value_148 + amount_13 * (0.5 - math.abs(value_147))
						amount_13 = amount_13 * 0.5
						amount_12 = amount_12 * 0.45
					end

					local value_149 = Ridge_2.Rough * 0
					local value_150 = value_144 / 250
					local v_173 = value_144 + value_149 * math.min(1, value_150)
					local v_174 = math.clamp(v_173, 0, Mountain.Top)
				end
			end

			entry_26[v_170] = value_144
		end
	end

	local X_18 = entry_13[Mountain.Ledge.Under]

	if X_18 then
		local function sampled(value_151: number, value_152: number) --[[ Line: 3801 ]]
			--[[
			Upvalues:
				[1] = amount_5
				[2] = Grid
				[3] = amount_4
				[4] = value_118
				[5] = value_120
				[6] = entry_26
			--]]
			local value_153 = (value_151 - amount_5) / Grid
			local value_154 = (value_152 - amount_4) / Grid
			local v_175 = math.floor(value_153)
			local v_176 = value_118 - 2
			local value_155 = math.clamp(v_175, 0, v_176)
			v_176 = math.floor(value_154)
			v_175 = value_120 - 2
			local value_156 = math.clamp(v_176, 0, v_175)
			v_176 = value_153 - value_155
			value_153 = math.clamp(v_176, 0, 1)
			v_176 = value_154 - value_156
			value_154 = math.clamp(v_176, 0, 1)
			return (entry_26[value_155 * value_120 + value_156 + 1] * (1 - value_153) + entry_26[(value_155 + 1) * value_120 + value_156 + 1] * value_153) * (1 - value_154) + (entry_26[value_155 * value_120 + value_156 + 2] * (1 - value_153) + entry_26[(value_155 + 1) * value_120 + value_156 + 2] * value_153) * value_154
		end

		local X_19 = nearestOnLine(X_18.X, X_18.Z, Foot)
		local vector2_4 = Vector2.new(X_19.X - X_18.X, X_19.Y - X_18.Z)
		local Magnitude_2 = vector2_4.Magnitude
		local Unit_7 = vector2_4.Unit

		for index_42 = 0, Magnitude_2, 4 do
			if sampled(X_18.X + Unit_7.X * index_42, X_18.Z + Unit_7.Y * index_42) >= v_123.Height then
				continue
			end

			local vector2_5 = Vector2.new(X_18.X + Unit_7.X * index_42, X_18.Z + Unit_7.Y * index_42)
			break
		end

		if nil then
			local X_20 = vector2_5 - Unit_7 * v_123.Back
			local value_157 = math.max(v_123.Long, v_123.Deep)
			local v_177 = (X_20.X - value_157 - amount_5) / Grid
			local v_178 = math.floor(v_177)
			local v_179 = math.max(0, v_178)
			local v_180 = value_118 - 1
			local v_181 = (X_20.X + value_157 - amount_5) / Grid
			local v_182 = math.ceil(v_181)

			for index_43 = v_179, math.min(v_180, v_182) do
				local value_158 = amount_5 + index_43 * Grid
				local v_183 = (X_20.Y - value_157 - amount_4) / Grid
				local v_184 = math.floor(v_183)
				local v_185 = math.max(0, v_184)
				local v_186 = value_120 - 1
				local v_187 = (X_20.Y + value_157 - amount_4) / Grid
				local v_188 = math.ceil(v_187)

				for index_44 = v_185, math.min(v_186, v_188) do
					local v_189 = index_43 * value_120 + index_44 + 1
					local value_159 = entry_26[v_189]

					if v_123.Height >= value_159 then
						continue
					end

					local value_160 = value_158 - X_20.X
					local value_161 = amount_4 + index_44 * Grid - X_20.Y
					local value_162 = value_160 * Unit_7.X + value_161 * Unit_7.Y
					local value_163 = ((-value_160 * Unit_7.Y + value_161 * Unit_7.X) / v_123.Long) ^ 2 + (value_162 / v_123.Deep) ^ 2
					local v_190 = (1 - math.sqrt(value_163)) / 0.18
					local value_164 = math.clamp(v_190, 0, 1)
					local value_165 = value_164 * value_164 * (3 - value_164 * 2)
					entry_26[v_189] = value_159 + (v_123.Height - value_159) * value_165
				end
			end
		end
	end

	capturedVar_u_140 = {
		amount_5,
		amount_4,
		value_118,
		value_120
	}
	entry_12 = entry_26
	return entry_26
end

local function mountainAt(self_13: number, value_166: number) --[[ Line: 3844 ]]
	--[[
	Upvalues:
		[1] = value
		[2] = config
		[3] = amount_2
		[4] = entry_12
		[5] = mountainSetup
		[6] = capturedVar_u_140
	--]]
	if not value or config.Forest.Mountain == nil then
		return 0
	end

	local amountTable = amount_2

	if amountTable == nil then
		for index_45, collection_9 in { config.Forest.Mountain.Slopes, config.Forest.Mountain.TopArea } do
			for index_46, collection_10 in collection_9 do
				local entry_27 = collection_10.X - 80
				amountTable = math.min(amountTable, entry_27)
			end
		end

		amount_2 = (1 / 0)
	end

	if self_13 < amountTable then
		return 0
	end

	amountTable = entry_12 or mountainSetup()
	local entry_27 = capturedVar_u_140
	local Grid_2 = config.Forest.Mountain.Grid
	local value_167 = (self_13 - entry_27[1]) / Grid_2
	local value_168 = (value_166 - entry_27[2]) / Grid_2

	if value_167 < 0 or (value_168 < 0 or (entry_27[3] - 1 <= value_167 or entry_27[4] - 1 <= value_168)) then
		return 0
	end

	local value_169 = math.floor(value_167)
	local value_170 = math.floor(value_168)
	local value_171 = value_167 - value_169
	value_167 = value_168 - value_170
	local value_172 = entry_27[4]
	return (amountTable[value_169 * value_172 + value_170 + 1] * (1 - value_171) + amountTable[(value_169 + 1) * value_172 + value_170 + 1] * value_171) * (1 - value_167) + (amountTable[value_169 * value_172 + value_170 + 2] * (1 - value_171) + amountTable[(value_169 + 1) * value_172 + value_170 + 2] * value_171) * value_167
end
config.mountainAt = mountainAt

local function mountainBounds() --[[ Line: 3880 ]]
	--[[
	Upvalues:
		[1] = entry_12
		[2] = mountainSetup
		[3] = capturedVar_u_140
		[4] = config
	--]]
	if entry_12 == nil then
		mountainSetup()
	end

	local entry_28 = capturedVar_u_140
	local Grid_3 = config.Forest.Mountain.Grid
	return entry_28[1], entry_28[1] + (entry_28[3] - 1) * Grid_3, entry_28[2], entry_28[2] + (entry_28[4] - 1) * Grid_3
end
config.mountainBounds = mountainBounds

local function mountainPeaks() --[[ Line: 3889 ]]
	--[[
	Upvalues:
		[1] = entry_12
		[2] = mountainSetup
		[3] = entry_13
	--]]
	if entry_12 == nil then
		mountainSetup()
	end

	return entry_13
end
config.mountainPeaks = mountainPeaks

local flag_28 = nil
local capturedVar_u_191 = { 0, 0, 0 }

local function rangeSetup() --[[ Line: 3901 ]]
	--[[
	Upvalues:
		[1] = config
		[2] = capturedVar_u_191
		[3] = flag_28
	--]]
	local Forest_5 = config.Forest
	local Range = Forest_5.Range
	local Centre_2 = Forest_5.Centre
	local LineState = Range.Line
	local value_173 = LineState[1][1]
	local value_174 = LineState[#LineState][1]
	local Seed = Range.Seed

	local function crestAt(value_175: number) --[[ Line: 3911 ]]
		--[[
		Upvalues:
			[1] = LineState
			[2] = Range
			[3] = Seed
		--]]
		for index_47 = 1, #LineState - 1 do
			local entry_29 = LineState[index_47]
			local entry_30 = LineState[index_47 + 1]

			if value_175 > entry_30[1] then
				continue
			end

			local value_176 = entry_30[2] - entry_29[2]
			local value_177 = (value_175 - entry_29[1]) / (entry_30[1] - entry_29[1])
			local v_192 = entry_29[2] + value_176 * math.clamp(value_177, 0, 1)
			break
		end

		return LineState[#LineState][2] + Range.Out + Range.Wander * math.noise(math.rad(value_175) * 1000 / Range.Wave, Seed + 0.5)
	end

	local Soft = Range.Ridges.Soft or 0

	local function ridged(value_178: number, value_179: number) --[[ Line: 3927 ]]
		--[[
		Upvalues:
			[1] = CrestLow
			[2] = Seed
			[3] = Soft
		--]]
		local amount_14 = 1
		local amount_15 = 1

		for index_48 = 1, CrestLow.Octaves do
			local value_180 = math.noise(value_178 * amount_14, value_179 * amount_14, Seed + index_48 * 7.31)
			local value_181 = value_180 * value_180 + Soft * Soft
			value_180 = 1 - 1.6 * (math.sqrt(value_181) - Soft)
			value_181 = math.max(0, value_180)
			value_180 = value_181 * value_181 * amount_15
			value_181 = value_180 * 1.5
			amount_15 = math.clamp(value_181, 0, 1)
			local value_182 = value_182 + value_180 / amount_14
			local value_183 = value_183 + 1 / amount_14
			amount_14 = amount_14 * 2.07
		end

		return 0 / 0
	end

	for index_49, LineData in LineState do
		local v_193 = math.max(v_193, LineData[2])
	end

	local value_184 = 0 + (Range.Out + Range.Wander + Range.Back + Range.Grid)
	local value_185 = Centre_2.X - value_184
	local value_186 = Centre_2.Y - value_184
	local value_187 = value_184 * 2 / Range.Grid
	local value_188 = math.ceil(value_187) + 1
	local v_194 = table.create(value_188 * value_188, 0)
	local Height = not Forest_5.Valley and 0 or Forest_5.Valley.Height
	local value_189 = Forest_5.Radius + Forest_5.TerrainTo
	local Warp = Range.Warp
	local Detail = Range.Detail
	local Gorge = Range.Gorge
	local collection_11 = {}
	local v_195 = Forest_5.River

	if v_195 then
		v_195 = Forest_5.River.Line
	end

	if Gorge and (v_195 and #v_195 >= 2) then
		for index_50, entry_31 in {
			{ v_195[1], v_195[2] },
			{ v_195[#v_195], v_195[#v_195 - 1] }
		} do
			local Unit_8 = (entry_31[1] - entry_31[2]).Unit
			local v_196 = { entry_31[1] - Unit_8 * 30, entry_31[1] + Unit_8 * Gorge.Reach }
			table.insert(collection_11, v_196)
		end
	end

	local function fromRavine(value_190: number, value_191: number) --[[ Line: 3964 ]]
		--[[
		Upvalues:
			[1] = collection_11
		--]]
		for index_51, collection_12 in collection_11 do
			local X_21 = collection_12[1]
			local X_22 = collection_12[2]
			local value_192 = X_22.X - X_21.X
			local value_193 = X_22.Y - X_21.Y
			local v_197 = ((value_190 - X_21.X) * value_192 + (value_191 - X_21.Y) * value_193) / (value_192 * value_192 + value_193 * value_193)
			local value_194 = math.clamp(v_197, 0, 1)
			v_197 = (X_21.X + value_192 * value_194 - value_190) ^ 2 + (X_21.Y + value_193 * value_194 - value_191) ^ 2
			value_194 = math.sqrt(v_197)
			local v_198 = math.min(v_198, value_194)
		end

		return (1 / 0)
	end

	for index_52 = 0, value_188 - 1 do
		local value_195 = value_185 + index_52 * v_136

		for index_53 = 0, value_188 - 1 do
			local value_196 = value_186 + index_53 * v_136
			local value_197 = value_195 - Centre_2.X
			local value_198 = value_196 - Centre_2.Y
			local v_199 = value_197 * value_197 + value_198 * value_198
			local value_199 = math.sqrt(v_199)
			local value_200 = math.atan2(value_198, value_197)
			local value_201 = math.deg(value_200) % 360
			local flag_29

			if Range.Foot < value_199 and (value_199 < value_184 and value_173 <= value_201) then
				flag_29 = value_201 <= value_174
			else
				flag_29 = false
			end

			local value_202 = not flag_29 and 0 or crestAt(value_201)
			local value_203 = value_199 - value_202

			if not flag_29 or value_203 >= Range.Back then
				continue
			end

			local value_206

			if value_203 <= 0 then
				local value_204 = value_199 - value_189
				local value_205 = value_202 - value_189
				local v_200 = value_204 / math.max(value_205, 1)
				value_206 = math.clamp(v_200, 0, 1)
			else
				value_206 = 1 - value_203 / Range.Back
			end

			local value_207 = value_206 ^ Range.Curve
			local value_208 = value_207 * value_207 * (3 - 2 * value_207)
			local Height_2

			if value_203 <= 0 then
				Height_2 = Height
			else
				Height_2 = Height * value_206
			end

			local value_209 = math.rad(value_201) * 1000
			local value_210 = value_209 + Warp.Size * math.noise(value_209 / Warp.Scale, value_199 / Warp.Scale, Seed + 1.5)
			local value_211 = value_199 + Warp.Size * math.noise(value_209 / Warp.Scale + 37.7, value_199 / Warp.Scale, Seed + 2.5)
			local value_212 = 1 - CrestLow.Low
			local value_213 = ridged(value_210 / CrestLow.Along, value_211 / CrestLow.Across) / CrestLow.Top
			local value_214 = CrestLow.Low + value_212 * math.min(1, value_213)

			if CrestLow.CrestLow then
				local value_215 = CrestLow.Low + (CrestLow.CrestLow - CrestLow.Low) * value_208
				local value_216 = value_214 + value_215
				local value_217 = (value_214 - value_215) ^ 2 + 0.01
				value_214 = (value_216 + math.sqrt(value_217)) / 2
			end

			local value_218 = Range.High[2] - Range.High[1]
			local value_219 = 0.5 + math.noise(value_209 / Range.Swell, Seed + 4.5)
			local value_220 = Range.High[1] + value_218 * math.clamp(value_219, 0, 1) - Height
			local value_221 = Height_2 + math.max(value_220, 0) * value_208 * value_214 + Detail.Size * value_208 * math.noise(value_195 / Detail.Scale, value_196 / Detail.Scale, Seed + 6.5)
			local value_222 = value_201 - value_173
			local value_223 = value_174 - value_201
			local v_201 = math.min(value_222, value_223) / Range.Ends
			local value_224 = math.clamp(v_201, 0, 1)
			local value_225 = value_221 * (value_224 * value_224 * (3 - value_224 * 2))

			if value_199 < value_189 then
				local v_202 = (value_199 - Range.Foot) * Range.Slope
				value_225 = math.min(value_225, v_202)
			end

			if #collection_11 > 0 then
				local value_226 = fromRavine(value_195, value_196)

				if value_226 < Gorge.Half + Gorge.Ease then
					local v_203 = (value_226 - Gorge.Half) / Gorge.Ease
					local value_227 = math.clamp(v_203, 0, 1)
					local amount_16

					if Gorge.Climb then
						local v_204 = (value_202 - value_199) / Gorge.Climb
						amount_16 = math.clamp(v_204, 0, 1)
					else
						amount_16 = 1
					end

					local v_205 = value_225 - (value_225 - Gorge.Floor) * (1 - value_227 * value_227 * (3 - value_227 * 2)) * amount_16 * amount_16 * (3 - amount_16 * 2)
					value_225 = math.min(value_225, v_205)
				end
			end

			v_194[index_52 * value_188 + index_53 + 1] = math.max(0, value_225)
		end
	end

	capturedVar_u_191 = { value_185, value_186, value_188 }
	flag_28 = v_194
	return v_194
end

local function rangeAt(self_14: number, value_228: number) --[[ Line: 4036 ]]
	--[[
	Upvalues:
		[1] = value
		[2] = config
		[3] = flag_28
		[4] = rangeSetup
		[5] = capturedVar_u_191
	--]]
	if value then
		local Range_2 = config.Forest.Range
	else
		local Range_2 = nil
	end

	if Range_2 == nil then
		return 0
	end

	local v_206 = config.Forest.Centre
	local entry_32 = self_14 - v_206.X
	local value_229 = value_228 - v_206.Y

	if entry_32 * entry_32 + value_229 * value_229 <= Range_2.Foot * Range_2.Foot then
		return 0
	end

	local flag_30 = flag_28 or rangeSetup()
	entry_32 = capturedVar_u_191
	v_206 = Range_2.Grid
	local Range_2 = entry_32[3]
	local value_230 = (self_14 - entry_32[1]) / v_206
	local value_231 = (value_228 - entry_32[2]) / v_206

	if value_230 < 0 or (value_231 < 0 or (Range_2 - 1 <= value_230 or Range_2 - 1 <= value_231)) then
		return 0
	end

	entry_32 = math.floor(value_230)
	local value_232 = math.floor(value_231)
	local value_233 = value_230 - entry_32
	value_230 = value_231 - value_232
	return (flag_30[entry_32 * Range_2 + value_232 + 1] * (1 - value_233) + flag_30[(entry_32 + 1) * Range_2 + value_232 + 1] * value_233) * (1 - value_230) + (flag_30[entry_32 * Range_2 + value_232 + 2] * (1 - value_233) + flag_30[(entry_32 + 1) * Range_2 + value_232 + 2] * value_233) * value_230
end
config.rangeAt = rangeAt

local function rangeBounds() --[[ Line: 4065 ]]
	--[[
	Upvalues:
		[1] = flag_28
		[2] = rangeSetup
		[3] = capturedVar_u_191
		[4] = config
	--]]
	if flag_28 == nil then
		rangeSetup()
	end

	local entry_33 = capturedVar_u_191
	local Grid_4 = config.Forest.Range.Grid
	return entry_33[1], entry_33[1] + (entry_33[3] - 1) * Grid_4, entry_33[2], entry_33[2] + (entry_33[3] - 1) * Grid_4
end
config.rangeBounds = rangeBounds

local function drawnEdgeX(value_234: number) --[[ Line: 4081 ]]
	--[[
	Upvalues:
		[1] = value
		[2] = config
	--]]
	local v_207

	if value then
		v_207 = config.Forest.Hill
	else
		v_207 = nil
	end

	if v_207 then
		v_207 = v_207.Edge
	end

	if v_207 == nil or (value_234 < v_207[1].Y or v_207[#v_207].Y < value_234) then
		return nil
	end

	for index_54 = 1, #v_207 - 1 do
		local X_23 = v_207[index_54]
		local X_24 = v_207[index_54 + 1]

		if value_234 > X_24.Y then
			continue
		end

		local value_235 = (X_24.X - X_23.X) * (value_234 - X_23.Y)
		local value_236 = X_24.Y - X_23.Y
		return X_23.X + value_235 / math.max(value_236, 1e-6)
	end

	return nil
end

local function fallsEdge(value_237: number, value_238: number) --[[ Line: 4100 ]]
	--[[
	Upvalues:
		[1] = config
	--]]
	local v_208 = config.Forest.Stream

	if v_208 then
		v_208 = v_208.Falls
	end

	local v_u_209

	if v_208 then
		v_u_209 = v_208.Edge
	else
		v_u_209 = v_208
	end

	if v_u_209 == nil then
		return value_238
	end

	local From = v_208.From
	local value_239 = v_208.From + v_208.Step * (#v_u_209 - 1)
	local Blend = v_208.Blend or 0

	if value_237 < From - Blend or value_239 + Blend < value_237 then
		return value_238
	end

	local value_240 = (math.clamp(value_237, From, value_239) - From) / v_208.Step
	local v_210 = math.floor(value_240)
	local v_211 = #v_u_209 - 2
	local value_241 = math.clamp(v_210, 0, v_211)
	local value_242 = value_240 - value_241

	local function x(value_243: number) --[[ Line: 4115 ]]
		--[[
		Upvalues:
			[1] = v_u_209
		--]]
		local value_244 = #v_u_209 - 1
		return v_u_209[math.clamp(value_243, 0, value_244) + 1]
	end

	local value_245 = value_241 - 1
	local value_246 = #v_u_209 - 1
	local value_247 = v_u_209[math.clamp(value_245, 0, value_246) + 1]
	local value_248 = #v_u_209 - 1
	local value_249 = v_u_209[math.clamp(value_241, 0, value_248) + 1]
	local value_250 = value_241 + 1
	local value_251 = #v_u_209 - 1
	local value_252 = v_u_209[math.clamp(value_250, 0, value_251) + 1]
	local value_253 = value_241 + 2
	local value_254 = #v_u_209 - 1
	local value_255 = v_u_209[math.clamp(value_253, 0, value_254) + 1]
	local value_256 = 0.5 * (value_249 * 2 + (value_252 - value_247) * value_242 + (value_247 * 2 - value_249 * 5 + value_252 * 4 - value_255) * value_242 * value_242 + (value_249 * 3 - value_247 - value_252 * 3 + value_255) * value_242 * value_242 * value_242)

	if value_237 >= From and value_239 >= value_237 then
		return value_256
	end

	local value_257

	if value_237 < From then
		value_257 = From - value_237
	else
		value_257 = value_237 - value_239
	end

	local value_258 = 1 - value_257 / Blend
	return value_238 + (value_256 - value_238) * value_258 * value_258 * (3 - 2 * value_258)
end

local entry_34 = {}

local function cliffX(self_15: number) --[[ Line: 4133 ]]
	--[[
	Upvalues:
		[1] = entry_34
		[2] = drawnEdgeX
		[3] = config
		[4] = fallsEdge
	--]]
	if self_15 ~= self_15 then
		return nil
	end

	local value_259 = self_15 * 2 + 0.5
	local value_260 = math.floor(value_259) / 2
	local Temple = entry_34[value_260]

	if Temple ~= nil then
		return Temple or nil
	end

	Temple = drawnEdgeX(value_260)
	local X_26

	if Temple then
		local Hill = config.Forest.Hill
		local value_261 = Temple + (Hill.LipOut or 0) + (Hill.Wobble or 0) * math.noise(value_260 / (Hill.WobbleScale or 1), 3.7, 11.5)
		Temple = config.Forest.Temple

		for index_55, entry_35 in Hill.UnderBuildings or {} do
			for index_56, Centre_3 in not Temple and {} or Temple.Buildings do
				if Centre_3.Name ~= index_55 then
					continue
				end

				local value_262 = math.rad(Centre_3.Turn)
				local value_263 = math.cos(value_262) * Centre_3.Size.X / 2
				local value_264 = math.sin(value_262) * Centre_3.Size.X / 2
				local value_265 = -math.sin(value_262) * Centre_3.Size.Y / 2
				local value_266 = math.cos(value_262) * Centre_3.Size.Y / 2
				local entry_36 = {}

				for index_57, entry_37 in {
					{ 1, 1 },
					{ 1, -1 },
					{ -1, 1 },
					{ -1, -1 }
				} do
					local X_25 = Centre_3.Centre.X + entry_37[1] * value_263 + entry_37[2] * value_265
					X_26 = Centre_3.Centre.Y + entry_37[1] * value_264 + entry_37[2] * value_266
					table.insert(entry_36, Vector2.new(X_25, X_26))
				end

				table.sort(entry_36, function(X_27, X_28) --[[ Line: 4159 ]]
					return X_27.X > X_28.X
				end)
				X_26 = entry_36[1]
				local X_25 = entry_36[2]

				if X_26.Y <= X_25.Y then
					X_25, X_26 = X_26, X_25 -- parallel
				end

				local value_267 = (X_26.X - X_25.X) * (value_260 - X_25.Y)
				value_266 = X_26.Y - X_25.Y
				value_265 = X_25.X + value_267 / math.max(value_266, 1e-6)
				value_267 = X_25.Y - value_260
				local value_268 = value_260 - X_26.Y
				local value_269 = 1 - math.max(value_267, value_268, 0) / 12
				value_268 = math.clamp(value_269, 0, 1)
				value_269 = value_265 - entry_35
				value_261 = value_261 + (math.min(value_261, value_269) - value_261) * value_268 * value_268 * (3 - value_268 * 2)
			end
		end

		X_26 = fallsEdge(value_260, value_261)
	else
		X_26 = nil
	end

	entry_34[value_260] = X_26 or false
	return X_26
end
config.cliffX = cliffX

local entry_38 = nil
local amountState = {}
local capturedVar_u_212 = {
	0,
	0,
	0,
	0,
	0
}

local function hillSetup() --[[ Line: 4182 ]]
	--[[
	Upvalues:
		[1] = MapPlan
		[2] = drawnEdgeX
		[3] = config
		[4] = amountState
		[5] = capturedVar_u_212
		[6] = entry_38
	--]]
	local Hill_2 = MapPlan.Hill
	local Columns = Hill_2.Columns
	local value_270 = #Hill_2.Rows
	local Cell = Hill_2.Cell
	local entry_39 = {}

	for index_58 = 1, 64 do
		entry_39[string.byte("ABCDEFGHIJKLMNOPQRSTUVWXYZabcdefghijklmnopqrstuvwxyz0123456789+/", index_58)] = index_58 - 1
	end

	local entry_40 = table.create(Columns * value_270, -1)
	local value_271, flag_31, v_213, value_274, value_276

	for index_59 = 1, value_270 do
		value_271 = Hill_2.Rows[index_59]
		local amountData = Hill_2.Z0 + (index_59 - 0.5) * Cell
		local value_272 = drawnEdgeX(amountData)
		local value_273 = config.cliffX(amountData)
		amountData = -1

		for index_60 = 1, Columns do
			flag_31 = Hill_2.X0 + (index_60 - 0.5) * Cell
			v_213 = index_60 * 2 - 1
			value_274 = index_60 * 2
			local value_275
			value_275, value_276 = string.byte(value_271, v_213, value_274)
			value_274 = entry_39[value_275] * 64 + entry_39[value_276]
			value_275 = (index_59 - 1) * Columns + index_60

			if value_273 and value_273 < flag_31 then
				continue
			end

			if value_272 == nil or flag_31 <= value_272 then
				if value_274 > 0 then
					entry_40[value_275] = (value_274 - 1) / 4094
				end

				local v_214 = entry_40[value_275]
			else
				entry_40[value_275] = amountData
			end
		end
	end

	local value_275 = Columns + 32
	local value_273 = value_270 + 32
	local value_272 = 60 / Cell
	local amountData = table.create(value_275 * value_273, value_272)

	for index_61 = 1, value_270 do
		for index_62 = 1, Columns do
			if entry_40[(index_61 - 1) * Columns + index_62] < 0 then
				continue
			end

			amountData[(index_61 - 1 + 16) * value_275 + index_62 + 16] = 0
		end
	end

	for index_63 = 1, value_273 - 1 do
		for index_64 = 1, value_275 - 2 do
			value_271 = index_63 * value_275 + index_64 + 1
			value_274 = amountData[value_271 - 1] + 1
			flag_31 = amountData[value_271 - value_275] + 1
			value_276 = amountData[value_271 - value_275 - 1] + 1.4142135623730951
			v_213 = amountData[value_271 - value_275 + 1] + 1.4142135623730951
			amountData[value_271] = math.min(amountData[value_271], value_274, flag_31, value_276, v_213)
		end
	end

	for index_65 = value_273 - 2, 0, -1 do
		for index_66 = value_275 - 2, 1, -1 do
			value_276 = index_65 * value_275 + index_66 + 1
			v_213 = amountData[value_276 + 1] + 1
			flag_31 = amountData[value_276 + value_275] + 1
			value_271 = amountData[value_276 + value_275 + 1] + 1.4142135623730951
			local v_215 = amountData[value_276 + value_275 - 1] + 1.4142135623730951
			amountData[value_276] = math.min(amountData[value_276], v_213, flag_31, value_271, v_215)
		end
	end

	for index_67 = 1, value_275 * value_273 do
		amountData[index_67] = math.min(amountData[index_67], value_272) * Cell
	end

	amountState = amountData
	capturedVar_u_212 = {
		Hill_2.X0,
		Hill_2.Z0,
		Columns,
		value_270,
		Cell
	}
	entry_38 = entry_40
	return entry_40
end

local function hillAt(self_16: number, value_277: number) --[[ Line: 4251 ]]
	--[[
	Upvalues:
		[1] = value
		[2] = config
		[3] = entry_38
		[4] = hillSetup
		[5] = capturedVar_u_212
	--]]
	local Hill_3

	if value then
		Hill_3 = config.Forest.Hill
	else
		Hill_3 = nil
	end

	if Hill_3 == nil then
		return 0
	end

	local entry_41 = entry_38 or hillSetup()
	local entry_42 = capturedVar_u_212
	local value_278 = entry_42[3]
	local flag_32 = entry_42[4]
	local value_279 = entry_42[5]
	local value_280 = (self_16 - entry_42[1]) / value_279 - 0.5
	local value_281 = (value_277 - entry_42[2]) / value_279 - 0.5
	local value_282 = math.floor(value_280)
	entry_42 = math.floor(value_281)

	if value_282 < -1 or (entry_42 < -1 or (value_278 <= value_282 or flag_32 <= entry_42)) then
		return 0
	end

	local value_283 = value_280 - value_282
	value_280 = value_281 - entry_42

	if entry_42 >= 0 then
		local _

		if value_282 >= 0 then
			value_281 = math.max(entry_41[entry_42 * value_278 + value_282 + 1], 0)
		end

		if value_282 + 1 < value_278 then
			local v_216 = math.max(entry_41[entry_42 * value_278 + value_282 + 2], 0)
		end
	end

	if entry_42 + 1 < flag_32 then
		if value_282 >= 0 then
			local v_217 = math.max(entry_41[(entry_42 + 1) * value_278 + value_282 + 1], 0)
		end

		if value_282 + 1 < value_278 then
			local v_218 = math.max(entry_41[(entry_42 + 1) * value_278 + value_282 + 2], 0)
		end
	end

	return ((0 * (1 - value_283) + 0 * value_283) * (1 - value_280) + (0 * (1 - value_283) + 0 * value_283) * value_280) * Hill_3.Top
end
config.hillAt = hillAt

local function hillGap(self_17: number, value_284: number) --[[ Line: 4288 ]]
	--[[
	Upvalues:
		[1] = value
		[2] = config
		[3] = entry_38
		[4] = hillSetup
		[5] = capturedVar_u_212
		[6] = amountState
	--]]
	if not value or config.Forest.Hill == nil then
		return (1 / 0)
	end

	if entry_38 == nil then
		hillSetup()
	end

	local entry_43 = capturedVar_u_212
	local value_285 = entry_43[3] + 32
	local v_219 = entry_43[4] + 32
	local value_286 = entry_43[5]
	local value_287 = (self_17 - entry_43[1]) / value_286
	local value_288 = math.floor(value_287) + 16
	value_287 = (value_284 - entry_43[2]) / value_286
	local value_289 = math.floor(value_287) + 16
	return (value_288 < 0 or (value_289 < 0 or (value_285 <= value_288 or v_219 <= value_289))) and 60 or amountState[value_289 * value_285 + value_288 + 1]
end
config.hillGap = hillGap

local function cliffUnderside(self_18: number, value_290: number) --[[ Line: 4314 ]]
	--[[
	Upvalues:
		[1] = value
		[2] = config
	--]]
	local Hill_4

	if value then
		Hill_4 = config.Forest.Hill
	else
		Hill_4 = nil
	end

	if Hill_4 == nil or not Hill_4.Overhang then
		return nil
	else
		local value_291 = config.cliffX(value_290)

		if value_291 == nil or (value_291 <= self_18 or value_291 - self_18 > Hill_4.Top * 1.75 / 2.0794415416798357 * Hill_4.Overhang * (1 + Hill_4.Vary) + Hill_4.Rough) then
			return nil
		else
			local value_292 = config.hillAt(value_291 - 6, value_290)
			local value_293 = config.forestFloor(value_291 + 6, value_290)
			local value_294 = math.max(value_293, 0)
			value_293 = value_292 - value_294

			if value_293 < 4 then
				return nil
			else
				local value_295 = value_293 / 2.0794415416798357 * Hill_4.Overhang * (1 + Hill_4.Vary * math.noise(value_290 / Hill_4.VaryScale, 7.3, 2.9))
				local value_296 = value_293 / Hill_4.Top
				local value_297 = Hill_4.Rough * math.min(value_296, 1) * math.noise(self_18 / Hill_4.RoughScale, value_290 / Hill_4.RoughScale, 5.1)
				value_296 = 2 - (value_291 - self_18 + value_297) / value_295

				if value_296 <= 0.25 then
					return nil
				else
					value_297 = math.min(value_296, 2) / 0.25
					value_296 = value_294 + value_293 * math.log(value_297) / 2.0794415416798357
					value_297 = value_292 - Hill_4.MinThick
					value_292 = math.min(value_296, value_297)

					if config.Forest.Stream then
						local v_220
						value_293, value_297, value_291, v_220, value_296, value_295 = config.streamAt(self_18, value_290)

						if not value_295 and value_293 < value_297 + value_296 then
							value_297 = value_291 - v_220 - Hill_4.ChannelFloor
							value_292 = math.min(value_292, value_297)
						end
					end

					if value_294 + 2 < value_292 then
						return value_292
					else
						return nil
					end
				end
			end
		end
	end
end
config.cliffUnderside = cliffUnderside

local function inTemple(self_19: number, flag_33: number, value_298: number) --[[ Line: 4351 ]]
	--[[
	Upvalues:
		[1] = value
		[2] = config
		[3] = inside
		[4] = segmentDistance
	--]]
	local v_221

	if value then
		v_221 = config.Forest.Temple
	else
		v_221 = nil
	end

	if v_221 then
		v_221 = v_221.Floor
	end

	if v_221 == nil then
		return false
	end

	local X_29 = config.cliffX(flag_33)

	if X_29 and X_29 + value_298 < self_19 then
		return false
	end

	if inside(self_19, flag_33, v_221) then
		return true
	end

	if value_298 <= 0 then
		return false
	end

	for index_68 = 1, #v_221 do
		X_29 = v_221[index_68]
		local X_30 = v_221[index_68 % #v_221 + 1]
		local vector3_32 = Vector3.new(X_29.X, 0, X_29.Y)
		local X_31 = X_30.X
		local Y = X_30.Y

		if segmentDistance(self_19, flag_33, vector3_32, (Vector3.new(X_31, 0, Y))) > value_298 then
			continue
		end

		return true
	end

	return false
end
config.inTemple = inTemple

local collection_13 = nil
local entry_44 = nil

local function roadAt(self_20: number, value_299: number) --[[ Line: 4386 ]]
	--[[
	Upvalues:
		[1] = value
		[2] = config
		[3] = collection_13
		[4] = entry_44
	--]]
	local v_222

	if value then
		v_222 = config.Forest.Temple
	else
		v_222 = nil
	end

	if v_222 then
		v_222 = v_222.Road
	end

	if v_222 == nil then
		return (1 / 0), 0
	end

	local value_304, value_301, value_303, value_302, v_223, v_224

	if collection_13 == nil then
		local valueTable = {}
		local v_238 = {
			(1 / 0),
			(1 / 0),
			(-1 / 0),
			(-1 / 0)
		}

		for index_69, entry_45 in v_222.Pieces do
			for index_70 = 1, #entry_45 - 1 do
				local entry_46 = entry_45[index_70]
				local entry_47 = entry_45[index_70 + 1]
				local value_300 = math.max(entry_46[3], entry_47[3])
				local v_226 = {}
				local v_227 = entry_46[1]
				local v_228 = entry_46[2]
				local v_229 = entry_47[1]
				local v_230 = entry_47[2]
				local v_231 = entry_46[3]
				value_301 = entry_47[3]
				local v_232 = math.min(entry_46[1], entry_47[1]) - value_300
				v_223 = math.max(entry_46[1], entry_47[1]) + value_300
				v_224 = math.min(entry_46[2], entry_47[2]) - value_300
				value_302 = entry_46[2]
				value_303 = entry_47[2]
				__set_list(v_226, 1, {v_227, v_228, v_229, v_230, v_231, value_301, v_232, v_223, v_224, math.max(value_302, value_303) + value_300})
				table.insert(valueTable, v_226)
				v_226 = {}
				v_223 = entry_46[1] - value_300
				v_232 = entry_47[1] - value_300
				local v_233 = math.min(v_238[1], v_223, v_232)
				v_223 = entry_46[2] - value_300
				v_232 = entry_47[2] - value_300
				local v_234 = math.min(v_238[2], v_223, v_232)
				v_223 = entry_46[1] + value_300
				v_232 = entry_47[1] + value_300
				local v_235 = math.max(v_238[3], v_223, v_232)
				local v_236 = v_238[4]
				v_223 = entry_46[2] + value_300
				local v_237 = entry_47[2] + value_300
				__set_list(v_226, 1, {v_233, v_234, v_235, (math.max(v_236, v_223, v_237))})
				v_238 = v_226
			end
		end

		collection_13 = valueTable
		entry_44 = v_238
	end

	local v_238 = entry_44

	if self_20 < v_238[1] or (value_299 < v_238[2] or (v_238[3] < self_20 or v_238[4] < value_299)) then
		return (1 / 0), 0
	end

	for index_71, collection_14 in collection_13 do
		if collection_14[7] > self_20 or (self_20 > collection_14[8] or (collection_14[9] > value_299 or value_299 > collection_14[10])) then
			continue
		end

		value_304 = collection_14[1]
		v_222 = collection_14[2]
		value_302 = collection_14[3] - value_304
		local value_305 = collection_14[4] - v_222
		local value_306 = (self_20 - value_304) * value_302 + (value_299 - v_222) * value_305
		value_303 = value_302 * value_302 + value_305 * value_305
		value_301 = value_306 / math.max(value_303, 0.001)
		value_306 = math.clamp(value_301, 0, 1)
		value_301 = value_304 + value_302 * value_306 - self_20
		value_302 = v_222 + value_305 * value_306 - value_299
		value_305 = collection_14[5] + (collection_14[6] - collection_14[5]) * value_306
		value_306 = value_301 * value_301 + value_302 * value_302
		value_302 = math.sqrt(value_306) - value_305

		if value_302 < v_238 then
			local valueTable = value_305
			v_238 = value_302
		end
	end

	return (1 / 0), 0
end
config.roadAt = roadAt

local function nearOutline(entityState_2, flag_34: number, flag_35: number, flag_36: number) --[[ Line: 4427 ]]
	--[[
	Upvalues:
		[1] = inside
		[2] = segmentDistance
	--]]
	if inside(flag_34, flag_35, entityState_2) then
		return true
	end

	if flag_36 <= 0 then
		return false
	end

	for index_72 = 1, #entityState_2 do
		local X_32 = entityState_2[index_72]
		local X_33 = entityState_2[index_72 % #entityState_2 + 1]
		local vector3_33 = Vector3.new(X_32.X, 0, X_32.Y)
		local X_34 = X_33.X
		local Y_2 = X_33.Y

		if segmentDistance(flag_34, flag_35, vector3_33, (Vector3.new(X_34, 0, Y_2))) > flag_36 then
			continue
		end

		return true
	end

	return false
end

local function inBossArena(self_21: number, param_9: number, param_10: number) --[[ Line: 4446 ]]
	--[[
	Upvalues:
		[1] = value
		[2] = config
		[3] = nearOutline
	--]]
	local v_239

	if value then
		v_239 = config.Forest.Temple
	else
		v_239 = nil
	end

	if v_239 then
		v_239 = v_239.BossArena
	end

	local flag_37

	if v_239 == nil then
		flag_37 = false
	else
		flag_37 = nearOutline(v_239, self_21, param_9, param_10)
	end

	return flag_37
end
config.inBossArena = inBossArena

local function onGatehouse(self_22: vector) --[[ Line: 4455 ]]
	--[[
	Upvalues:
		[1] = value
		[2] = config
	--]]
	if value then
		local Temple_2 = config.Forest.Temple
	else
		local Temple_2 = nil
	end

	if Temple_2 then
		local v_242 = Temple_2.Gate
	else
		local v_242 = Temple_2
	end

	local Across = Temple_2 and Temple_2.Gatehouse

	if Across then
		local Top = Temple_2.Gatehouse.Top
	end

	if v_242 == nil or Across == nil then
		return false
	end

	local Temple_2 = (v_242[1] + v_242[2]) / 2
	local Unit_9 = (v_242[2] - v_242[1]).Unit
	local v_242 = Vector2.new(self_22.X, self_22.Z) - Temple_2
	local flag_38 = v_242:Dot(Unit_9)

	if math.abs(flag_38) <= Across.Along then
		flag_38 = v_242:Dot(Vector2.new(-Unit_9.Y, Unit_9.X))

		if math.abs(flag_38) <= Across.Across then
			return self_22.Y - config.groundAt(Temple_2.X, Temple_2.Y) >= Across.Above
		end
	end

	return false
end
config.onGatehouse = onGatehouse

local function onBossGround(self_23: vector, param_11: number?) --[[ Line: 4474 ]]
	--[[
	Upvalues:
		[1] = config
	--]]
	local flag_39 = config.inBossArena(self_23.X, self_23.Z, param_11 or 0)

	if flag_39 then
		flag_39 = not config.onGatehouse(self_23)
	end

	return flag_39
end
config.onBossGround = onBossGround

local function bossArenaDepth(self_24: number, flag_40: number) --[[ Line: 4480 ]]
	--[[
	Upvalues:
		[1] = value
		[2] = config
		[3] = segmentDistance
		[4] = inside
	--]]
	local v_243

	if value then
		v_243 = config.Forest.Temple
	else
		v_243 = nil
	end

	if v_243 then
		v_243 = v_243.BossArena
	end

	if v_243 == nil then
		return (-1 / 0)
	else
		local amount_17 = (1 / 0)

		for index_73 = 1, #v_243 do
			local X_35 = v_243[index_73]
			local X_36 = v_243[index_73 % #v_243 + 1]
			local vector3_34 = Vector3.new(X_35.X, 0, X_35.Y)
			local X_37 = X_36.X
			local Y_3 = X_36.Y
			X_36 = segmentDistance(self_24, flag_40, vector3_34, (Vector3.new(X_37, 0, Y_3)))
			amount_17 = math.min(amount_17, X_36)
		end

		if inside(self_24, flag_40, v_243) then
			return amount_17
		else
			return -amount_17
		end
	end
end
config.bossArenaDepth = bossArenaDepth

local function inBossArenaClearing(self_25: number, param_12: number, param_13: number) --[[ Line: 4499 ]]
	--[[
	Upvalues:
		[1] = value
		[2] = config
		[3] = nearOutline
	--]]
	local v_244

	if value then
		v_244 = config.Forest.Temple
	else
		v_244 = nil
	end

	local v_245

	if v_244 then
		v_245 = v_244.BossArenaTrees
	else
		v_245 = v_244
	end

	local flag_41 = v_245 and v_245.Grown

	if flag_41 then
		v_244 = flag_41
	elseif v_244 then
		v_244 = v_244.BossArena
	end

	if v_244 == nil then
		flag_41 = false
	else
		flag_41 = nearOutline(v_244, self_25, param_12, param_13)
	end

	return flag_41
end
config.inBossArenaClearing = inBossArenaClearing

local function toriiPathAt(self_26: number, value_307: number) --[[ Line: 4508 ]]
	--[[
	Upvalues:
		[1] = value
		[2] = config
	--]]
	if value then
		local ToriiPath = config.Forest.ToriiPath
	else
		local ToriiPath = nil
	end

	if ToriiPath == nil then
		return (1 / 0)
	end

	local Line_2 = ToriiPath.Line

	for index_74 = 1, #Line_2 - 1 do
		local X_38 = Line_2[index_74]
		local X_39 = Line_2[index_74 + 1]
		local value_308 = X_39.X - X_38.X
		local value_309 = X_39.Y - X_38.Y
		local value_310 = (self_26 - X_38.X) * value_308 + (value_307 - X_38.Y) * value_309
		local value_311 = value_308 * value_308 + value_309 * value_309
		local value_312 = value_310 / math.max(value_311, 0.001)
		value_311 = math.clamp(value_312, 0, 1)
		value_312 = X_38.X + value_308 * value_311 - self_26
		value_308 = X_38.Y + value_309 * value_311 - value_307
		value_311 = value_312 * value_312 + value_308 * value_308
		local ToriiPath = math.min(ToriiPath, value_311)
	end

	return math.sqrt((1 / 0))
end
config.toriiPathAt = toriiPathAt

local function shrineBuilt() --[[ Line: 4527 ]]
	--[[
	Upvalues:
		[1] = value
		[2] = config
	--]]
	local flag_42 = value and not config.Boss.Built

	if flag_42 then
		flag_42 = config.Forest.Shrine ~= nil
	end

	return flag_42
end
config.shrineBuilt = shrineBuilt

local function inShrineGrove(self_27: number, value_313: number, value_314: number) --[[ Line: 4533 ]]
	--[[
	Upvalues:
		[1] = config
	--]]
	if not config.shrineBuilt() then
		return false
	end

	local Grove = config.Forest.Shrine.Grove
	local value_315 = self_27 - Grove.Centre.X
	local value_316 = value_313 - Grove.Centre.Y
	return value_315 * value_315 + value_316 * value_316 <= (Grove.Radius + value_314) ^ 2
end
config.inShrineGrove = inShrineGrove

local function shrinePath(self_28: number) --[[ Line: 4545 ]]
	--[[
	Upvalues:
		[1] = config
	--]]
	local Path = config.Forest.Shrine.Path
	local entry_48 = {}
	local Magnitude_3, value_317, value_319, value_321, amount_19

	for index_75 = 1, #Path - 1 do
		Magnitude_3 = index_75 - 1
		value_317 = Path[math.max(Magnitude_3, 1)]
		local value_318 = Path[index_75]
		value_319 = Path[index_75 + 1]
		local value_320 = index_75 + 2
		value_321 = #Path
		local amount_18 = Path[math.min(value_320, value_321)]

		for index_76 = 0, 19 do
			value_321 = index_76 / 20
			value_320 = value_321 * value_321
			amount_19 = value_321 * value_321 * value_321
			local v_246 = 0.5 * (2 * value_318 + (-value_317 + value_319) * value_321 + (2 * value_317 - 5 * value_318 + 4 * value_319 - amount_18) * value_320 + (-value_317 + 3 * value_318 - 3 * value_319 + amount_18) * amount_19)
			table.insert(entry_48, v_246)
		end
	end

	table.insert(entry_48, Path[#Path])
	local entry_49 = { entry_48[1] }
	local amount_18 = 0

	for index_77 = 2, #entry_48 do
		Magnitude_3 = (entry_48[index_77] - entry_48[index_77 - 1]).Magnitude
		amount_19 = 0

		while self_28 <= amount_18 + (Magnitude_3 - amount_19) do
			amount_19 = amount_19 + (self_28 - amount_18)
			value_321 = amount_19 / Magnitude_3
			table.insert(entry_49, value_319:Lerp(value_317, value_321))
			amount_18 = 0
		end

		amount_18 = amount_18 + (Magnitude_3 - amount_19)
	end

	if (entry_49[#entry_49] - Path[#Path]).Magnitude > self_28 * 0.3 then
		table.insert(entry_49, Path[#Path])
	end

	return entry_49
end
config.shrinePath = shrinePath

local flag_43 = nil

local function climbShoots() --[[ Line: 4582 ]]
	--[[
	Upvalues:
		[1] = flag_43
		[2] = config
	--]]
	if flag_43 then
		return flag_43
	end

	local v_247 = {}

	if config.shrineBuilt() then
		local Shrine = config.Forest.Shrine
		local Centre_4 = Shrine.Grove.Centre

		for index_78, entry_50 in Shrine.Climb.Shoots do
			local value_322 = Centre_4.X + entry_50[1]
			local value_323 = Centre_4.Y + entry_50[2]
			local state_table_31 = {
				["GateZ"] = nil,
				["MouthZ"] = nil
			}
			local v_248 = config.groundAt(value_322, value_323) + entry_50[3]
			state_table_31.At = Vector3.new(value_322, v_248, value_323)
			state_table_31.Width = entry_50[4]
			table.insert(v_247, state_table_31)
		end
	end

	flag_43 = v_247
	return v_247
end
config.climbShoots = climbShoots

local function overStream(self_29: number, param_14: number) --[[ Line: 4604 ]]
	--[[
	Upvalues:
		[1] = value
		[2] = config
	--]]
	if not value or config.Forest.Stream == nil then
		return false
	end

	local flag_44, flag_52, _, flag_45, _, v_250 = config.streamAt(self_29, param_14)
	flag_45 = not v_250

	if flag_45 then
		if flag_44 < flag_52 then
			flag_45 = config.inTemple(self_29, param_14, 0)
		else
			flag_45 = false
		end
	end

	return flag_45
end
config.overStream = overStream

local function forestKeepOff(self_30: number, flag_46: boolean?, flag_47: boolean?) --[[ Line: 4622 ]]
	--[[
	Upvalues:
		[1] = value
		[2] = config
	--]]
	local capturedVar_u_251 = {}

	if not value then
		return capturedVar_u_251
	end

	local Temple_3 = config.Forest.Temple
	local Line_3

	if flag_46 and config.Forest.Fence then
		Line_3 = config.Forest.Fence.Line
	else
		Line_3 = nil
	end

	local function addLine(X_40: userdata, X_41: userdata, value_324: number) --[[ Line: 4628 ]]
		--[[
		Upvalues:
			[1] = capturedVar_u_251
		--]]
		local state_table_32 = {
			nil,
			["Unit"] = nil,
			["Magnitude"] = nil,
			["nearBeginnersEdge"] = nil,
			["Boss"] = nil,
			["Built"] = nil,
			["Way"] = nil,
			["A"] = X_40,
			["B"] = X_41,
			["Reach"] = value_324
		}
		state_table_32.X0 = math.min(X_40.X, X_41.X) - value_324
		state_table_32.X1 = math.max(X_40.X, X_41.X) + value_324
		state_table_32.Z0 = math.min(X_40.Y, X_41.Y) - value_324
		state_table_32.Z1 = math.max(X_40.Y, X_41.Y) + value_324
		table.insert(capturedVar_u_251, state_table_32)
	end

	if Temple_3 and Temple_3.Buildings then
		for index_79, Centre_5 in Temple_3.Buildings do
			local v_252 = math.rad(Centre_5.Turn)
			local value_325 = Centre_5.Size.Magnitude / 2 + self_30
			local Centre_6 = Centre_5.Centre
			local state_table_33 = {
				["math"] = true,
				["Centre"] = nil,
				["WallRadius"] = nil,
				["inBossZone"] = nil,
				["GravelRadius"] = nil,
				["nearEdge"] = nil,
				["Hour"] = nil,
				["key"] = nil,
				["table"] = nil,
				["clone"] = nil,
				["Centre"] = Centre_6,
				["Cos"] = math.cos(v_252),
				["Sin"] = math.sin(v_252),
				["Half"] = Centre_5.Size / 2,
				["Reach"] = self_30,
				["X0"] = Centre_6.X - value_325,
				["X1"] = Centre_6.X + value_325,
				["Z0"] = Centre_6.Y - value_325,
				["Z1"] = Centre_6.Y + value_325
			}
			table.insert(capturedVar_u_251, state_table_33)
		end

		for index_80, collection_15 in { Temple_3.Walls, Temple_3.Paths } do
			for index_81, collection_16 in collection_15 do
				for index_82 = 1, #collection_16 - 1 do
					addLine(collection_16[index_82], collection_16[index_82 + 1], self_30)
				end
			end
		end

		local Gate = Temple_3.Gate
		local Gatehouse = Temple_3.Gatehouse

		if Gate and Gatehouse then
			local X_42 = Gate[2] - Gate[1]
			local X_43 = (Gate[1] + Gate[2]) / 2
			local vector2_6 = Vector2.new(X_42.Magnitude / 2 + (Gatehouse.Beyond or 0) + Gatehouse.Over, Gatehouse.Deep / 2 + Gatehouse.Over)
			local v_253 = math.atan2(X_42.Y, X_42.X)
			local value_326 = vector2_6.Magnitude + self_30
			local state_table_34 = {
				["math"] = true,
				["max"] = nil,
				["Centre"] = nil,
				["WallRadius"] = nil,
				["inBossZone"] = nil,
				["GravelRadius"] = nil,
				["nearEdge"] = nil,
				["Hour"] = nil,
				["key"] = nil,
				["table"] = nil,
				["clone"] = nil,
				["Way"] = Vector2.new(X_42.Magnitude / 2, vector2_6.Y),
				["Centre"] = X_43,
				["Cos"] = math.cos(v_253),
				["Sin"] = math.sin(v_253),
				["Half"] = vector2_6,
				["Reach"] = self_30,
				["X0"] = X_43.X - value_326,
				["X1"] = X_43.X + value_326,
				["Z0"] = X_43.Y - value_326,
				["Z1"] = X_43.Y + value_326
			}
			table.insert(capturedVar_u_251, state_table_34)
		end

		if Temple_3.Road then
			for index_83, entry_51 in Temple_3.Road.Pieces do
				for index_84 = 1, #entry_51 - 1 do
					local entry_52 = entry_51[index_84]
					local entry_53 = entry_51[index_84 + 1]
					local vector2_7 = Vector2.new(entry_52[1], entry_52[2])
					local vector2_8 = Vector2.new(entry_53[1], entry_53[2])
					addLine(vector2_7, vector2_8, math.max(entry_52[3], entry_53[3]) + self_30)
				end
			end
		end
	end

	local Bonfires_2 = require(script.Parent.Bonfires)

	for index_85, ArenaAt in Bonfires_2.List do
		local v_254

		if flag_47 then
			v_254 = ArenaAt.ArenaAt or ArenaAt.At
		else
			v_254 = ArenaAt.At
		end

		local value_327 = Bonfires_2.Pit * 1.4142135623730951 + self_30
		local state_table_35 = {
			["Centre"] = nil,
			["WallRadius"] = 1,
			["inBossZone"] = 0,
			["GravelRadius"] = nil,
			["nearEdge"] = nil,
			["Hour"] = nil,
			["key"] = nil,
			["table"] = nil,
			["clone"] = nil,
			["Centre"] = v_254,
			["Half"] = Vector2.new(Bonfires_2.Pit, Bonfires_2.Pit),
			["Reach"] = self_30,
			["X0"] = v_254.X - value_327,
			["X1"] = v_254.X + value_327,
			["Z0"] = v_254.Y - value_327,
			["Z1"] = v_254.Y + value_327
		}
		table.insert(capturedVar_u_251, state_table_35)
	end

	if Line_3 then
		for index_86 = 1, #Line_3 do
			addLine(Line_3[index_86], Line_3[index_86 % #Line_3 + 1], config.Forest.Fence.TreeClear)
		end

		local Inner = config.Forest.Fence.Inner

		if Inner then
			for index_87 = 1, #Inner.Line - 1 do
				addLine(Inner.Line[index_87], Inner.Line[index_87 + 1], config.Forest.Fence.TreeClear)
			end
		end
	end

	local Grave = config.Records.Secret.Grave

	if Grave.Clearing then
		local vector2_9 = Vector2.new(Grave.Position.X, Grave.Position.Z)
		local value_328 = Grave.Clearing.Magnitude + self_30
		local state_table_36 = {
			["Centre"] = nil,
			["WallRadius"] = 1,
			["inBossZone"] = 0,
			["GravelRadius"] = nil,
			["nearEdge"] = nil,
			["Hour"] = nil,
			["key"] = nil,
			["table"] = nil,
			["clone"] = nil,
			["Centre"] = vector2_9,
			["Half"] = Grave.Clearing,
			["Reach"] = self_30,
			["X0"] = vector2_9.X - value_328,
			["X1"] = vector2_9.X + value_328,
			["Z0"] = vector2_9.Y - value_328,
			["Z1"] = vector2_9.Y + value_328
		}
		table.insert(capturedVar_u_251, state_table_36)
	end

	if config.shrineBuilt() and not flag_47 then
		local Shrine_2 = config.Forest.Shrine
		local entry_54 = config.shrinePath(4)
		local v_255 = Shrine_2.PathWide / 2
		local v_256 = Shrine_2.Torii.Width * 0.36 + 0.5
		local value_329 = math.max(v_255, v_256)

		for index_88 = 1, #entry_54 - 1 do
			addLine(entry_54[index_88], entry_54[index_88 + 1], value_329 + self_30)
		end

		if flag_46 then
			local Grove_2 = Shrine_2.Grove
			local value_330 = Grove_2.TreesOff + self_30
			local state_table_37 = {
				["Centre"] = nil,
				["Line"] = nil,
				["nearEdge"] = nil,
				["Hour"] = nil,
				["key"] = nil,
				["table"] = nil,
				["clone"] = nil,
				["Centre"] = Grove_2.Centre,
				["Radius"] = Grove_2.TreesOff,
				["Reach"] = self_30,
				["X0"] = Grove_2.Centre.X - value_330,
				["X1"] = Grove_2.Centre.X + value_330,
				["Z0"] = Grove_2.Centre.Y - value_330,
				["Z1"] = Grove_2.Centre.Y + value_330
			}
			table.insert(capturedVar_u_251, state_table_37)
		end
	end

	return capturedVar_u_251
end
config.forestKeepOff = forestKeepOff

local function nearKeepOff(self_31, value_331: number, value_332: number, value_333: number) --[[ Line: 4720 ]]
	for index_89, collection_17 in self_31 do
		if collection_17.X0 - value_333 > value_331 or (value_331 > collection_17.X1 + value_333 or (collection_17.Z0 - value_333 > value_332 or value_332 > collection_17.Z1 + value_333)) then
			continue
		end

		local value_334, flag_48

		if collection_17.Radius then
			value_334 = Vector2.new(value_331 - collection_17.Centre.X, value_332 - collection_17.Centre.Y).Magnitude - collection_17.Radius
			flag_48 = math.max(value_334, 0)
		else
			local A, value_335, B

			if collection_17.Centre then
				value_334 = value_331 - collection_17.Centre.X
				A = value_332 - collection_17.Centre.Y
				value_335 = value_334 * collection_17.Cos + A * collection_17.Sin
				B = math.abs(value_335) - collection_17.Half.X
				value_335 = math.max(B, 0)
				B = -value_334 * collection_17.Sin + A * collection_17.Cos
				A = math.abs(B) - collection_17.Half.Y
				B = math.max(A, 0)
				A = value_335 * value_335 + B * B
				flag_48 = math.sqrt(A)
			else
				A = collection_17.A
				B = collection_17.B
				value_335 = B.X - A.X
				value_334 = B.Y - A.Y
				local value_336 = (value_331 - A.X) * value_335 + (value_332 - A.Y) * value_334
				local value_337 = value_335 * value_335 + value_334 * value_334
				local value_338 = value_336 / math.max(value_337, 0.001)
				value_337 = math.clamp(value_338, 0, 1)
				value_338 = A.X + value_335 * value_337 - value_331
				value_335 = A.Y + value_334 * value_337 - value_332
				value_337 = value_338 * value_338 + value_335 * value_335
				flag_48 = math.sqrt(value_337)
			end
		end

		if flag_48 < collection_17.Reach + value_333 then
			return true
		end
	end

	return false
end
config.nearKeepOff = nearKeepOff

local entry_55 = nil

local function padded(value_339: number, value_340: number, value_341: number) --[[ Line: 4761 ]]
	--[[
	Upvalues:
		[1] = config
		[2] = entry_55
	--]]
	local v_257 = config.Forest
	local Hill_5 = v_257.Hill
	local Temple_4 = v_257.Temple

	if Hill_5 then
		v_257 = Hill_5.Pad
	else
		v_257 = Hill_5
	end

	if v_257 == nil or (Temple_4 == nil or Hill_5.Top <= value_341) then
		return value_341
	end

	local value_342 = v_257.Margin + v_257.Ease
	local v_258, value_344, value_345, value_346, value_347

	if entry_55 == nil then
		local entry_56 = {
			(1 / 0),
			(1 / 0),
			(-1 / 0),
			(-1 / 0)
		}

		for index_90, Centre_7 in Temple_4.Buildings do
			local value_343 = Centre_7.Size.Magnitude / 2 + value_342
			v_258 = {}
			value_344 = Centre_7.Centre.X - value_343
			value_345 = math.min(entry_56[1], value_344)
			local v_259 = Centre_7.Centre.Y - value_343
			value_346 = math.min(entry_56[2], v_259)
			v_259 = Centre_7.Centre.X + value_343
			value_347 = math.max(entry_56[3], v_259)
			local v_260 = entry_56[4]
			v_259 = Centre_7.Centre.Y + value_343
			__set_list(v_258, 1, {value_345, value_346, value_347, (math.max(v_260, v_259))})
			entry_56 = v_258
		end

		entry_55 = entry_56
	end

	local entry_56 = entry_55

	if value_339 < entry_56[1] or (value_340 < entry_56[2] or (entry_56[3] < value_339 or entry_56[4] < value_340)) then
		return value_341
	end

	entry_56 = config.cliffX(value_340)

	if entry_56 == nil or entry_56 <= value_339 then
		return value_341
	end

	for index_91, Centre_8 in Temple_4.Buildings do
		if Centre_8.Kind ~= "Hall" or v_257.For ~= nil and not v_257.For[Centre_8.Name] then
			continue
		end

		value_347 = math.rad(Centre_8.Turn)
		local value_348 = value_339 - Centre_8.Centre.X
		value_346 = value_340 - Centre_8.Centre.Y
		value_345 = value_348 * math.cos(value_347) + value_346 * math.sin(value_347)
		value_344 = math.abs(value_345) - Centre_8.Size.X / 2
		value_345 = -value_348 * math.sin(value_347) + value_346 * math.cos(value_347)
		value_347 = math.abs(value_345) - Centre_8.Size.Y / 2
		value_345 = math.max(value_344, 0) ^ 2 + math.max(value_347, 0) ^ 2
		value_347 = math.sqrt(value_345)

		if value_347 < value_342 then
			value_345 = 1 - (value_347 - v_257.Margin) / v_257.Ease
			value_347 = math.clamp(value_345, 0, 1)
			value_345 = value_347 * value_347 * (3 - value_347 * 2)
			entry_56 = math.max(entry_56, value_345)
		end
	end

	return value_341 + (Hill_5.Top - value_341) * 0
end

local function groundOf(value_349: number, value_350: number, flag_49: boolean) --[[ Line: 4802 ]]
	--[[
	Upvalues:
		[1] = value
		[2] = config
		[3] = reachOfFlat
		[4] = padded
	--]]
	if not value then
		return 0
	end

	local Forest_6 = config.Forest
	local Hills = Forest_6.Hills
	local Valley = Forest_6.Valley
	local River_4 = Forest_6.River
	local Mountain_2 = Forest_6.Mountain
	local amount_20 = math.noise(value_349 / Hills.Scale, value_350 / Hills.Scale, Hills.Seed) + Hills.Detail * math.noise(value_349 / Hills.DetailScale, value_350 / Hills.DetailScale, Hills.Seed + 11.7) + Hills.Lift
	local value_351 = math.max(0, amount_20) * Hills.Height

	if Forest_6.East == nil then
		local flag_50 = false
	else
		amount_20 = config.farSide(value_349, value_350)
	end

	if value_351 > 0 and amount_20 then
		value_351 = value_351 * Forest_6.East.Hills
	end

	local value_352 = value_349 - Forest_6.Centre.X
	local value_353 = value_350 - Forest_6.Centre.Y
	local value_354 = value_352 * value_352 + value_353 * value_353
	value_353 = math.sqrt(value_354)
	value_354 = Forest_6.Radius + Forest_6.TerrainTo

	if Valley and not amount_20 then
		amount_20 = (value_353 - Valley.From) / (value_354 - Valley.From)
		value_352 = math.clamp(amount_20, 0, 1)
		amount_20 = Valley.Height * value_352 ^ Valley.Power
	else
		amount_20 = 0
	end

	local value_355 = not River_4 and (1 / 0) or config.riverAt(value_349, value_350)
	local value_356, value_370, value_360, value_359, value_371, flag_51, value_372 = config.streamAt(value_349, value_350, flag_49)
	local amount_21 = 0
	local amount_22 = 0
	local value_357

	if value_351 > 0 or amount_20 > 0 then
		local Ease = not Valley and 0 or Valley.Ease
		value_357 = Hills.FlatWithin + math.max(Hills.Ease, Ease)
		local value_358 = value_349 * value_349 + value_350 * value_350

		if value_357 > math.sqrt(value_358) - reachOfFlat() then
			value_357 = config.flatDistance(value_349, value_350, true)
		end

		if River_4 then
			value_358 = value_355 - (River_4.Half + River_4.Bank)
			value_357 = math.min(value_357, value_358)
		end

		if flag_51 then
			flag_51 = value_356 - (value_370 + value_371)
			value_357 = math.min(value_357, flag_51)
		end

		if value_351 > 0 then
			flag_51 = value_354 - value_353
			value_354 = math.min(value_357, flag_51)

			if Forest_6.Hill then
				value_354 = math.min(value_354, config.hillGap(value_349, value_350))
			end

			flag_51 = (value_354 - Hills.FlatWithin) / Hills.Ease
			value_354 = math.clamp(flag_51, 0, 1)
			amount_21 = value_351 * value_354 * value_354 * (3 - value_354 * 2)
		end

		if amount_20 > 0 then
			value_354 = (value_357 - Hills.FlatWithin) / Valley.Ease
			value_357 = math.clamp(value_354, 0, 1)
			amount_22 = amount_20 * value_357 * value_357 * (3 - value_357 * 2)
		end
	end

	if Forest_6.Hill and not flag_49 then
		amount_20 = config.hillAt(value_349, value_350)
		value_354 = padded(value_349, value_350, amount_21 + math.max(amount_20, amount_22))
	else
		value_354 = amount_21 + amount_22
	end

	if River_4 and value_355 < River_4.Half + River_4.Bank then
		River_4 = config.Forest.River

		if value_355 <= River_4.Half then
			amount_22 = value_355 / River_4.Half
			amount_21 = -River_4.Bed + (River_4.Bed - River_4.Water - 2) * amount_22 * amount_22
		else
			amount_21 = -(River_4.Water + 2) * (1 - (value_355 - River_4.Half) / River_4.Bank)
		end

		value_354 = math.min(value_354, amount_21)
	end

	if value_356 < value_370 + value_371 then
		amount_21 = value_360 - value_359
		value_359 = value_360 - value_372

		if value_356 <= value_370 then
			value_360 = amount_21 + (value_359 - amount_21) * (value_356 / math.max(value_370, 0.01)) ^ 2
		else
			value_360 = value_359 + (value_354 - value_359) * ((value_356 - value_370) / value_371)
		end

		value_354 = math.min(value_354, value_360)
	end

	if Mountain_2 then
		Mountain_2 = config.mountainAt(value_349, value_350)

		if Mountain_2 > 0 then
			value_354 = math.max(value_354, Mountain_2)
		end
	end

	if Forest_6.Range then
		Forest_6 = config.rangeAt(value_349, value_350)

		if Forest_6 > 0 then
			value_354 = math.max(value_354, Forest_6)
		end
	end

	return value_354
end

local function forestGround(self_32: number, param_15: number) --[[ Line: 4888 ]]
	--[[
	Upvalues:
		[1] = groundOf
	--]]
	return groundOf(self_32, param_15, false)
end
config.forestGround = forestGround

local function forestFloor(self_33: number, param_16: number) --[[ Line: 4895 ]]
	--[[
	Upvalues:
		[1] = groundOf
	--]]
	return groundOf(self_33, param_16, true)
end
config.forestFloor = forestFloor

local function onRaised(self_34: number, value_361: number, param_17: number?) --[[ Line: 4904 ]]
	--[[
	Upvalues:
		[1] = config
	--]]
	local param_18 = param_17 or 0
	local Boss_9 = config.Boss
	local Beginners_3 = config.Beginners

	if self_34 * self_34 + value_361 * value_361 <= (config.GravelRadius + param_18) ^ 2 then
		return true
	end

	local value_362 = self_34 - Beginners_3.Centre.X
	local value_363 = value_361 - Beginners_3.Centre.Z

	if value_362 * value_362 + value_363 * value_363 <= (Beginners_3.Radius + param_18) ^ 2 then
		return true
	end

	if Boss_9.Built then
		value_363 = self_34 - Boss_9.Centre.X
		value_362 = value_361 - Boss_9.Centre.Z

		if value_363 * value_363 + value_362 * value_362 <= (Boss_9.Radius + param_18) ^ 2 then
			return true
		end

		value_363 = self_34 - Boss_9.Centre.X

		if math.abs(value_363) <= Boss_9.Way.Half + param_18 then
			local Boss_10 = config.Boss

			if value_361 < (not Boss_10.WayOut and 0 or Boss_10.GateZ + Boss_10.WayOut) + param_18 and Boss_9.MouthZ - param_18 < value_361 then
				return true
			end
		end
	end

	return config.safeDistance(self_34, value_361) <= param_18
end
config.onRaised = onRaised

local function groundAt(self_35: number, value_364: number) --[[ Line: 4930 ]]
	--[[
	Upvalues:
		[1] = value
		[2] = config
	--]]
	return (not value or config.onRaised(self_35, value_364)) and 0 or config.forestGround(self_35, value_364) - config.Forest.Raised
end
config.groundAt = groundAt

local function ringOf(self_36: vector) --[[ Line: 4941 ]]
	--[[
	Upvalues:
		[1] = config
		[2] = value
	--]]
	if self_36.X * self_36.X + self_36.Z * self_36.Z <= config.GravelRadius * config.GravelRadius then
		return "Main"
	end

	local Beginners_4 = config.Beginners
	local value_365 = self_36.X - Beginners_4.Centre.X
	local value_366 = self_36.Z - Beginners_4.Centre.Z

	if value_365 * value_365 + value_366 * value_366 <= Beginners_4.Radius * Beginners_4.Radius then
		return "Beginners"
	end

	local v_264 = config.Boss
	value_365 = self_36.X - v_264.Centre.X
	local value_367 = self_36.Z - v_264.Centre.Z

	if v_264.Built and value_365 * value_365 + value_367 * value_367 <= (v_264.WallRadius + 2) ^ 2 then
		return "Boss"
	end

	if value then
		v_264 = config.Forest
		value_365 = self_36.X - v_264.Centre.X
		value_367 = self_36.Z - v_264.Centre.Y

		if value_365 * value_365 + value_367 * value_367 <= v_264.Radius * v_264.Radius and not (config.inNoFight(self_36) or config.inBossWay(self_36)) then
			return "Forest"
		end
	end

	return nil
end
config.ringOf = ringOf

local function inRing(self_37: vector) --[[ Line: 4970 ]]
	--[[
	Upvalues:
		[1] = config
	--]]
	return config.ringOf(self_37) ~= nil
end
config.inRing = inRing

return config
