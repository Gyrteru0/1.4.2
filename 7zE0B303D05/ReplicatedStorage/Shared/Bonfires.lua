-- [[ game.ReplicatedStorage.Shared.Bonfires ]]
-- Decompiled with x2125.xyz
local mark = require(script.Parent.Lang).mark
local ArenaLayout = require(script.Parent.ArenaLayout)
local NoFightLiveTable = {}
local Bonfire

if ArenaLayout.shrineBuilt() then
	Bonfire = ArenaLayout.Forest.Shrine.Bonfire
else
	Bonfire = nil
end

NoFightLiveTable.Look = "Campfire"
NoFightLiveTable.RestWithin = 9
NoFightLiveTable.RestHold = 0.6
NoFightLiveTable.FightGap = 10
NoFightLiveTable.Clear = 14
NoFightLiveTable.Pit = 3.4
NoFightLiveTable.SpawnOut = 7
NoFightLiveTable.NoFight = 14
NoFightLiveTable.NoFightLive = true
NoFightLiveTable.BlowOutAfter = 0.7
NoFightLiveTable.LightGap = 2
NoFightLiveTable.Sounds = {
	["BlowOutAfter"] = 9112780561,
	["Light"] = 1509941164,
	["BlowOutVolume"] = 10,
	["BurnVolume"] = 138900882365643,
	["BurnHear"] = 0.5,
	["BurnClose"] = 16,
	["BurnCloseNear"] = 56,
	["Sounds"] = nil,
	["Key"] = nil,
	["Arena"] = 0.3,
	["At"] = 12,
	["OnSafeGround"] = 28,
	["BurnLoop"] = { 5, 137 },
	["BurnClose"] = { 134868242817030, 78977014679422 }
}
local v_1 = {}
local state_table = {
	["FogGate"] = "Arena",
	["ArenaAt"] = nil,
	["THE BAMBOO SHRINE"] = nil,
	["THE FOG GATE"] = true,
	["THE NORTH WOOD"] = true,
	["Name"] = mark("THE ARENA"),
	["At"] = Vector2.new(-20.8, 136.3)
}
local stateTableState = {
	["FogGate"] = "CherryGrove",
	["ArenaAt"] = nil,
	["THE BAMBOO SHRINE"] = nil,
	["Name"] = mark("THE CHERRY GROVE"),
	["At"] = Vector2.new(-50, -244)
}
local stateTableData

if Bonfire then
	stateTableData = {
		["FogGate"] = "FogGate",
		["ArenaAt"] = nil,
		["THE BAMBOO SHRINE"] = nil,
		["Mountain"] = nil,
		["Campfire"] = 5,
		["SouthWood"] = nil,
		["Name"] = mark("THE BAMBOO SHRINE"),
		["At"] = Bonfire.At,
		["Faces"] = Bonfire.Faces,
		["ArenaAt"] = Vector2.new(-93.8, -443.2)
	}
else
	stateTableData = {
		["FogGate"] = "FogGate",
		["ArenaAt"] = nil,
		["THE BAMBOO SHRINE"] = nil,
		["Mountain"] = nil,
		["Name"] = mark("THE FOG GATE"),
		["At"] = Vector2.new(-93.8, -443.2),
		["Faces"] = Vector2.new(-83, -460)
	}
end

__set_list(v_1, 1, {state_table, stateTableState, stateTableData, {
	["FogGate"] = "NorthWood",
	["ArenaAt"] = nil,
	["THE BAMBOO SHRINE"] = nil,
	["Name"] = mark("THE NORTH WOOD"),
	["At"] = Vector2.new(-511.4, -526.2)
}, {
	["FogGate"] = "Temple",
	["ArenaAt"] = nil,
	["THE BAMBOO SHRINE"] = nil,
	["Mountain"] = nil,
	[86] = true,
	[87] = true,
	[88] = true,
	["Name"] = mark("THE TEMPLE"),
	["At"] = Vector2.new(-556, 94),
	["Faces"] = Vector2.new(-583, 128)
}, {
	["FogGate"] = "HillFoot",
	["ArenaAt"] = nil,
	["THE BAMBOO SHRINE"] = nil,
	["Mountain"] = nil,
	["Campfire"] = 31,
	[87] = true,
	["Name"] = mark("THE FOOT OF THE HILL"),
	["At"] = Vector2.new(-440.5, 478.1),
	["Faces"] = Vector2.new(-440, 448)
}, {
	["FogGate"] = "RiverBridge",
	["ArenaAt"] = nil,
	["THE BAMBOO SHRINE"] = nil,
	["Name"] = mark("THE RIVER BRIDGE"),
	["At"] = Vector2.new(183.4, -217.3)
}, {
	["FogGate"] = "Outskirts",
	["ArenaAt"] = nil,
	["THE BAMBOO SHRINE"] = nil,
	["Name"] = mark("THE RUINED OUTSKIRTS"),
	["At"] = Vector2.new(419.6, 28.3)
}, {
	["FogGate"] = "Mountain",
	["ArenaAt"] = nil,
	["THE BAMBOO SHRINE"] = nil,
	["Name"] = mark("THE MOUNTAIN\'S FOOT"),
	["At"] = Vector2.new(703.6, -89.5)
}, {
	["FogGate"] = "SouthWood",
	["ArenaAt"] = nil,
	["THE BAMBOO SHRINE"] = nil,
	["Name"] = mark("THE SOUTH WOOD"),
	["At"] = Vector2.new(122, 626.8)
}})
NoFightLiveTable.List = v_1
local entry = {}

for index, Key in NoFightLiveTable.List do
	entry[Key.Key] = Key
end

local function get(self: string?) --[[ Line: 182 ]]
	--[[
	Upvalues:
		[1] = entry
	--]]
	if self then
		return entry[self]
	else
		return nil
	end
end
NoFightLiveTable.get = get

local function noFightOn() --[[ Line: 188 ]]
	--[[
	Upvalues:
		[1] = NoFightLiveTable
	--]]
	return NoFightLiveTable.NoFightLive or game:GetService("RunService"):IsStudio()
end
NoFightLiveTable.noFightOn = noFightOn

return NoFightLiveTable
