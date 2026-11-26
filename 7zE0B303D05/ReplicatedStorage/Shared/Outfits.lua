-- [[ game.ReplicatedStorage.Shared.Outfits ]]
-- Decompiled with x2125.xyz
local Appearance = require(script.Parent.Appearance)
local Lang = require(script.Parent.Lang)
local mark = require(script.Parent.Lang).mark
local HAIRCOLOURSTable = {}

local function at(param: number, param_2: number, param_3: number) --[[ Line: 165 ]]
	return DateTime.fromUniversalTime(param, param_2, param_3).UnixTimestamp
end

local UnixTimestamp = DateTime.fromUniversalTime(2026, 11, 3).UnixTimestamp

local function mesh(param_4: number, param_5: vector, param_6: userdata, param_7, param_8: string?) --[[ Line: 220 ]]
	return {
		nil,
		["DateTime"] = Vector3.new(0.2, 0.2, 0.2),
		["UnixTimestamp"] = nil,
		["at"] = nil,
		["Part"] = "Mesh",
		["Size"] = nil,
		["At"] = nil,
		["Part"] = param_8 or "Head",
		["At"] = param_6,
		["Colour"] = param_7 or "Hair",
		["Mesh"] = "rbxassetid://" .. param_4,
		["Scale"] = param_5
	}
end

local function mask(param_9: number, param_10: number, param_11: vector, param_12: userdata) --[[ Line: 225 ]]
	return {
		"Head",
		["fromUniversalTime"] = Vector3.new(0.2, 0.2, 0.2),
		["at"] = nil,
		["Part"] = "Main",
		["At"] = "Mesh",
		["Colour"] = nil,
		["Shape"] = nil,
		["At"] = param_12,
		["Mesh"] = "rbxassetid://" .. param_9,
		["Scale"] = param_11,
		["Texture"] = "rbxassetid://" .. param_10
	}
end

local function flaming(param_13, param_14: vector) --[[ Line: 232 ]]
	param_13.Flame = param_14
	return param_13
end

HAIRCOLOURSTable.FLAME = {
	["Main"] = "rbxasset://textures/particles/fire_main.dds",
	["mask"] = nil,
	["Flame"] = nil,
	["flaming"] = nil,
	["CFrame"] = 1,
	["Tint"] = 0,
	["Inverse"] = nil,
	["worn"] = nil,
	["kabuto"] = nil,
	["rbxassetid://5747802029"] = Vector3.new(0, 6, 0),
	["BodyFrontAttachment"] = nil,
	["WaistCenterAttachment"] = nil,
	["LeftShoulderAttachment"] = nil,
	["RightShoulderAttachment"] = 40,
	["Color"] = ColorSequence.new({ ColorSequenceKeypoint.new(0, Color3.fromRGB(255, 236, 180)), ColorSequenceKeypoint.new(0.4, Color3.fromRGB(255, 130, 40)), ColorSequenceKeypoint.new(1, Color3.fromRGB(150, 24, 12)) }),
	["Size"] = NumberSequence.new({ NumberSequenceKeypoint.new(0, 0.9), NumberSequenceKeypoint.new(0.35, 1.4), NumberSequenceKeypoint.new(1, 0.4) }),
	["Transparency"] = NumberSequence.new({ NumberSequenceKeypoint.new(0, 0.15), NumberSequenceKeypoint.new(0.7, 0.5), NumberSequenceKeypoint.new(1, 1) }),
	["Lifetime"] = NumberRange.new(0.35, 0.7),
	["Speed"] = NumberRange.new(2, 3.5),
	["SpreadAngle"] = Vector2.new(22, 22),
	["RotSpeed"] = NumberRange.new(-90, 90),
	["Rotation"] = NumberRange.new(0, 360),
	["EmissionDirection"] = Enum.NormalId.Top
}

local function armour(param_15: number, param_16: number, param_17: string, param_18: vector) --[[ Line: 279 ]]
	return {
		["UnixTimestamp"] = nil,
		["at"] = Vector3.new(0.2, 0.2, 0.2),
		["Size"] = nil,
		["At"] = "Main",
		["Shape"] = "Mesh",
		["Mesh"] = nil,
		["Scale"] = Vector3.new(0.11266, 0.11266, 0.11266),
		["Part"] = param_17 or "Head",
		["At"] = CFrame.new(param_18),
		["Mesh"] = "rbxassetid://" .. param_15,
		["Texture"] = "rbxassetid://" .. param_16,
		["Tint"] = Vector3.new(1, 1.5, 1.25)
	}
end

local config = {
	["Cheek"] = nil,
	["Hinge"] = nil,
	["Back"] = nil,
	["Tuck"] = nil,
	["megane"] = nil,
	["face"] = nil,
	[""] = nil,
	["HatAttachment"] = { "Head", CFrame.new(0, 0.6, 0) },
	["HairAttachment"] = { "Head", CFrame.new(0, 0.6, 0) },
	["FaceFrontAttachment"] = { "Head", CFrame.new(0, 0, -0.6) },
	["BodyFrontAttachment"] = { "Torso", CFrame.new(0, 0, -0.5) },
	["WaistCenterAttachment"] = { "Torso", CFrame.new(0, -1, 0) },
	["LeftShoulderAttachment"] = { "Left Arm", CFrame.new(0, 1, 0) },
	["RightShoulderAttachment"] = { "Right Arm", CFrame.new(0, 1, 0) }
}

local function worn(param_19: number, flag: number?, param_20: string, value: vector, param_21: string?, param_22: vector?, value_2: vector?) --[[ Line: 306 ]]
	--[[
	Upvalues:
		[1] = config
	--]]
	local entry = config[param_20]
	local v_1 = entry[2] * CFrame.new(value):Inverse() * CFrame.new(value_2 or Vector3.new(0, 0, 0))
	local state_table = {
		["At"] = nil,
		["Colour"] = Vector3.new(0.2, 0.2, 0.2),
		["Mesh"] = nil,
		["Scale"] = nil,
		["Head"] = "Mesh",
		["Hair"] = nil,
		["rbxassetid://"] = nil,
		["Part"] = entry[1] or "Head",
		["At"] = v_1,
		["Colour"] = param_21 or "Main" or "Hair",
		["Mesh"] = "rbxassetid://" .. param_19,
		["Scale"] = param_22 or Vector3.new(1, 1, 1)
	}

	if flag then
		state_table.Texture = "rbxassetid://" .. flag
	end

	return state_table
end

local function kabuto(param_23: number) --[[ Line: 317 ]]
	return {
		["Part"] = "Head",
		["At"] = Vector3.new(0.2, 0.2, 0.2),
		["Shape"] = nil,
		["Mesh"] = "Main",
		["Head"] = "Mesh",
		["Hair"] = nil,
		["rbxassetid://"] = Vector3.new(1, 1, 1),
		["At"] = CFrame.new(0, 0.5, 0.08),
		["Mesh"] = "rbxassetid://" .. 84385433,
		["Texture"] = "rbxassetid://" .. param_23
	}
end

local function kage(param_24: number, param_25: string, param_26: vector) --[[ Line: 325 ]]
	return {
		["UnixTimestamp"] = nil,
		["at"] = Vector3.new(0.2, 0.2, 0.2),
		["Size"] = nil,
		["At"] = "Main",
		["Shape"] = "Mesh",
		["Mesh"] = nil,
		["Scale"] = Vector3.new(0.17426, 0.17426, 0.17426),
		["Part"] = param_25 or "Head",
		["At"] = CFrame.new(param_26),
		["Mesh"] = "rbxassetid://" .. param_24,
		["Texture"] = "rbxassetid://5747802029"
	}
end

local function royal(param_27: number, param_28: number, param_29: number) --[[ Line: 334 ]]
	--[[
	Upvalues:
		[1] = worn
	--]]
	return {
		worn(127861329740439, param_27, "BodyFrontAttachment", Vector3.new(0.00003, -0.2512, -0.5)),
		worn(135520415368462, param_28, "WaistCenterAttachment", Vector3.new(0.000019, 0.1606, 0.0504)),
		worn(102566439729538, param_29, "LeftShoulderAttachment", Vector3.new(0.1579, 0.149, 0)),
		(worn(73651771076937, param_29, "RightShoulderAttachment", Vector3.new(-0.1578, 0.149, 0)))
	}
end

local color = Color3.fromRGB(17, 17, 17)
local color_2 = Color3.fromRGB(58, 69, 47)

local function tokugawa(param_30: number, param_31: CFrame, param_32: vector, X: vector, param_33: vector) --[[ Line: 350 ]]
	local cFrame = CFrame.new(param_32)
	local value_3 = math.rad(X.X)
	local value_4 = math.rad(X.Y)
	return {
		["Scale"] = "Head",
		["Hair"] = Vector3.new(0.2, 0.2, 0.2),
		["mesh"] = nil,
		["Main"] = nil,
		["Texture"] = "Mesh",
		["mask"] = nil,
		["Flame"] = nil,
		["At"] = cFrame * CFrame.Angles(value_3, value_4, (math.rad(X.Z))),
		["Colour"] = param_31 or "Hair",
		["Mesh"] = "rbxassetid://" .. param_30,
		["Scale"] = param_33
	}
end

local v_2 = {}
local configTable = {
	["byKey"] = "None",
	["HAIR_COLOURS"] = nil,
	["OUTFITS"] = 0,
	["ACCESSORIES"] = nil,
	["Name"] = mark("BALD"),
	["Pieces"] = {}
}
local stateTableState = {
	["byKey"] = "Short",
	["HAIR_COLOURS"] = nil,
	["OUTFITS"] = 0,
	["ACCESSORIES"] = nil,
	["Name"] = mark("SWEPT")
}
local v_3 = {}
local cFrame_2, v_4, v_5 = CFrame.new(-0.0113, 0.4399, -0.1715)
__set_list(v_3, 1, {{
	["Product"] = nil,
	["Flame"] = Vector3.new(0.2, 0.2, 0.2),
	["ownable"] = nil,
	["Event"] = nil,
	["Limited"] = "Mesh",
	["specialOf"] = nil,
	["hair"] = Vector3.new(0.9472, 0.9472, 0.9472),
	["Part"] = v_5 or "Head",
	["At"] = cFrame_2,
	["Colour"] = v_4 or "Hair",
	["Mesh"] = "rbxassetid://" .. 10323131904
}})
stateTableState.Pieces = v_3
local stateTableData = {
	["byKey"] = "Topknot",
	["HAIR_COLOURS"] = nil,
	["OUTFITS"] = 0,
	["ACCESSORIES"] = nil,
	["Name"] = mark("TOPKNOT")
}
local v_6 = {}
local cFrame_3, v_7, v_8 = CFrame.new(0, 0.41, 0.191)
__set_list(v_6, 1, {{
	["Product"] = nil,
	["Flame"] = Vector3.new(0.2, 0.2, 0.2),
	["ownable"] = nil,
	["Event"] = nil,
	["Limited"] = "Mesh",
	["specialOf"] = nil,
	["hair"] = Vector3.new(1, 1, 1),
	["Part"] = v_8 or "Head",
	["At"] = cFrame_3,
	["Colour"] = v_7 or "Hair",
	["Mesh"] = "rbxassetid://" .. 343445310
}})
stateTableData.Pieces = v_6
local stateTableTable = {
	["byKey"] = "Messy",
	["HAIR_COLOURS"] = nil,
	["OUTFITS"] = 0,
	["ACCESSORIES"] = nil,
	["Name"] = mark("MESSY")
}
local v_9 = {}
local cFrame_4, v_10, v_11 = CFrame.new(-0.0019, 0.3338, 0.0454)
__set_list(v_9, 1, {{
	["Product"] = nil,
	["Flame"] = Vector3.new(0.2, 0.2, 0.2),
	["ownable"] = nil,
	["Event"] = nil,
	["Limited"] = "Mesh",
	["specialOf"] = nil,
	["hair"] = Vector3.new(0.9255, 0.942, 0.9255),
	["Part"] = v_11 or "Head",
	["At"] = cFrame_4,
	["Colour"] = v_10 or "Hair",
	["Mesh"] = "rbxassetid://" .. 15286858094
}})
stateTableTable.Pieces = v_9
local configState = {
	["byKey"] = "Fringe",
	["HAIR_COLOURS"] = nil,
	["OUTFITS"] = 5,
	["bloodColour"] = 50,
	["ACCESSORIES"] = nil,
	["Name"] = mark("FRINGE"),
	["Pieces"] = {
		{
			["Product"] = "Head",
			["Flame"] = Vector3.new(0.2, 0.2, 0.2),
			["ownable"] = nil,
			["Event"] = "Hair",
			["Limited"] = "Mesh",
			["specialOf"] = nil,
			["hair"] = Vector3.new(1.02, 1.02, 1.02),
			["At"] = CFrame.new(0.0102, 0.0597, 0.0971) * CFrame.Angles(0, math.pi, 0),
			["Mesh"] = "rbxassetid://" .. 6083609204
		}
	}
}
local state_table_2 = {
	["byKey"] = "Ponytail",
	["HAIR_COLOURS"] = nil,
	["OUTFITS"] = 5,
	["bloodColour"] = 50,
	["ACCESSORIES"] = nil,
	["Name"] = mark("PONYTAIL")
}
local v_12 = {}
local cFrame_5, v_13, v_14 = CFrame.new(0, -0.55, 0.8503)
__set_list(v_12, 1, {{
	["Product"] = nil,
	["Flame"] = Vector3.new(0.2, 0.2, 0.2),
	["ownable"] = nil,
	["Event"] = nil,
	["Limited"] = "Mesh",
	["specialOf"] = nil,
	["hair"] = Vector3.new(1, 1, 1.1),
	["Part"] = v_14 or "Head",
	["At"] = cFrame_5,
	["Colour"] = v_13 or "Hair",
	["Mesh"] = "rbxassetid://" .. 398618628
}})
state_table_2.Pieces = v_12
local configData = {
	["byKey"] = "Long",
	["HAIR_COLOURS"] = nil,
	["OUTFITS"] = 10,
	["bloodColour"] = 150,
	["ACCESSORIES"] = nil,
	["Name"] = mark("LONG"),
	["Pieces"] = {
		{
			["Product"] = "Head",
			["Flame"] = Vector3.new(0.2, 0.2, 0.2),
			["ownable"] = nil,
			["Event"] = "Hair",
			["Limited"] = "Mesh",
			["specialOf"] = nil,
			["hair"] = Vector3.new(1, 1, 1),
			["At"] = CFrame.new(0, -0.3955, -0.0893) * CFrame.Angles(0.09965830028887622, 0, 0),
			["Mesh"] = "rbxassetid://" .. 13070796
		}
	}
}
local state_table_3 = {
	["byKey"] = "Wild",
	["HAIR_COLOURS"] = nil,
	["OUTFITS"] = 15,
	["bloodColour"] = 250,
	["ACCESSORIES"] = nil,
	["Name"] = mark("WOLF")
}
local v_15 = {}
local cFrame_6, v_16, v_17 = CFrame.new(0, -0.0263, 0.1764)
__set_list(v_15, 1, {{
	["Product"] = nil,
	["Flame"] = Vector3.new(0.2, 0.2, 0.2),
	["ownable"] = nil,
	["Event"] = nil,
	["Limited"] = "Mesh",
	["specialOf"] = nil,
	["hair"] = Vector3.new(1, 1, 1),
	["Part"] = v_17 or "Head",
	["At"] = cFrame_6,
	["Colour"] = v_16 or "Hair",
	["Mesh"] = "rbxassetid://" .. 83821404881662
}})
state_table_3.Pieces = v_15
local state_table_4 = {
	["byKey"] = "Slicked",
	["HAIR_COLOURS"] = nil,
	["OUTFITS"] = 20,
	["bloodColour"] = 700,
	["ACCESSORIES"] = nil,
	["Name"] = mark("SLICKED")
}
local v_18 = {}
local cFrame_7, v_19, v_20 = CFrame.new(0, 0.6405, 0)
__set_list(v_18, 1, {{
	["Product"] = nil,
	["Flame"] = Vector3.new(0.2, 0.2, 0.2),
	["ownable"] = nil,
	["Event"] = nil,
	["Limited"] = "Mesh",
	["specialOf"] = nil,
	["hair"] = Vector3.new(1.4, 1.4, 1.4),
	["Part"] = v_20 or "Head",
	["At"] = cFrame_7,
	["Colour"] = v_19 or "Hair",
	["Mesh"] = "rbxassetid://" .. 1532186633
}})
state_table_4.Pieces = v_18
local config_2 = {
	["byKey"] = "Spiky",
	["HAIR_COLOURS"] = nil,
	["OUTFITS"] = 25,
	["bloodColour"] = 1500,
	["ACCESSORIES"] = nil,
	["Name"] = mark("SPIKY"),
	["Pieces"] = {
		{
			["Product"] = "Head",
			["Flame"] = Vector3.new(0.2, 0.2, 0.2),
			["ownable"] = nil,
			["Event"] = "Hair",
			["Limited"] = "Mesh",
			["specialOf"] = nil,
			["hair"] = Vector3.new(0.9971, 0.9971, 0.9971),
			["At"] = CFrame.new(-0.0032, 0.407, 0.186) * CFrame.Angles(0, math.pi, 0),
			["Mesh"] = "rbxassetid://" .. 7805064587
		}
	}
}
local config_3 = {
	["byKey"] = "Beard",
	["HAIR_COLOURS"] = nil,
	["OUTFITS"] = 35,
	["bloodColour"] = 5000,
	["ACCESSORIES"] = nil,
	["Name"] = mark("SENSEI BEARD"),
	["Pieces"] = {
		{
			["Product"] = "Head",
			["Flame"] = Vector3.new(0.2, 0.2, 0.2),
			["ownable"] = nil,
			["Event"] = "Main",
			["Limited"] = "Mesh",
			["specialOf"] = nil,
			["hair"] = Vector3.new(0.95, 0.95, 0.95),
			["At"] = CFrame.new(0, -1.5, 0),
			["Mesh"] = "rbxassetid://" .. 15856449,
			["Texture"] = "rbxassetid://" .. 15856443
		}
	}
}
local state_table_5 = {
	["byKey"] = "Ronin",
	["HAIR_COLOURS"] = nil,
	["OUTFITS"] = 20,
	["bloodColour"] = 3000,
	["ACCESSORIES"] = nil,
	["Name"] = mark("RONIN")
}
local v_21 = {}
local HairAttachment = config.HairAttachment
local v_22 = HairAttachment[2] * CFrame.new(Vector3.new(-0.0612, 2.1656, -0.8262)):Inverse() * CFrame.new(Vector3.new(0, 0.2, -0.07))
__set_list(v_21, 1, {{
	["Product"] = nil,
	["Flame"] = Vector3.new(0.2, 0.2, 0.2),
	["ownable"] = nil,
	["Event"] = "Hair",
	["Limited"] = "Mesh",
	["specialOf"] = nil,
	["hair"] = Vector3.new(6, 6, 6),
	["Part"] = HairAttachment[1] or "Head",
	["At"] = v_22,
	["Mesh"] = "rbxassetid://" .. 9374122150
}})
state_table_5.Pieces = v_21
local state_table_6 = {
	["byKey"] = "Mane",
	["HAIR_COLOURS"] = nil,
	["OUTFITS"] = 30,
	["bloodColour"] = 5000,
	["Enum"] = 0.3,
	["ACCESSORIES"] = nil,
	["Name"] = mark("MANE")
}
local v_23 = {}
local HairAttachmentTable = config.HairAttachment
local v_24 = HairAttachmentTable[2] * CFrame.new(Vector3.new(-0.008, 1.1975, -0.264)):Inverse() * CFrame.new(Vector3.new(0, 0, 0))
__set_list(v_23, 1, {{
	["Product"] = nil,
	["Flame"] = Vector3.new(0.2, 0.2, 0.2),
	["ownable"] = nil,
	["Event"] = "Hair",
	["Limited"] = "Mesh",
	["specialOf"] = nil,
	["hair"] = Vector3.new(1, 1, 1),
	["Part"] = HairAttachmentTable[1] or "Head",
	["At"] = v_24,
	["Mesh"] = "rbxassetid://" .. 5912145651
}})
state_table_6.Pieces = v_23
local config_4 = {
	["byKey"] = "LowBun",
	["HAIR_COLOURS"] = nil,
	["OUTFITS"] = 0,
	["ACCESSORIES"] = nil,
	["Name"] = mark("LOW BUN"),
	["Pieces"] = {
		{
			["Product"] = "Head",
			["Flame"] = Vector3.new(0.2, 0.2, 0.2),
			["ownable"] = nil,
			["Event"] = "Hair",
			["Limited"] = "Mesh",
			["specialOf"] = nil,
			["hair"] = Vector3.new(1, 1, 1),
			["At"] = CFrame.new(0, 0.6, 0) * (CFrame.new(0.0056, 1.0958, 0.2353) * CFrame.Angles(0, (-math.pi), 0)):Inverse(),
			["Mesh"] = "rbxassetid://" .. 5594139582
		}
	}
}
local config_5 = {
	["byKey"] = "ShortTail",
	["HAIR_COLOURS"] = nil,
	["OUTFITS"] = 5,
	["bloodColour"] = 50,
	["ACCESSORIES"] = nil,
	["Name"] = mark("SHORT TAIL"),
	["Pieces"] = {
		{
			["Product"] = "Head",
			["Flame"] = Vector3.new(0.2, 0.2, 0.2),
			["ownable"] = nil,
			["Event"] = "Hair",
			["Limited"] = "Mesh",
			["specialOf"] = nil,
			["hair"] = Vector3.new(1.12, 1.1, 1.05),
			["At"] = CFrame.new(0, 0.5, 0) * CFrame.new(0, 0.05, -0.06):Inverse(),
			["Mesh"] = "rbxassetid://" .. 81644781
		}
	}
}
local config_6 = {
	["byKey"] = "LowPonytail",
	["HAIR_COLOURS"] = nil,
	["OUTFITS"] = 5,
	["bloodColour"] = 50,
	["ACCESSORIES"] = nil,
	["Name"] = mark("LOW PONYTAIL"),
	["Pieces"] = {
		{
			["Product"] = "Head",
			["Flame"] = Vector3.new(0.2, 0.2, 0.2),
			["ownable"] = nil,
			["Event"] = "Hair",
			["Limited"] = "Mesh",
			["specialOf"] = nil,
			["hair"] = Vector3.new(1, 1, 1),
			["At"] = CFrame.new(0, 0.14, 0.06) * CFrame.new(0, 0.6, 0) * (CFrame.new(0.0452, 1.4812, 0.1059) * CFrame.Angles(0, math.pi, 0)):Inverse(),
			["Mesh"] = "rbxassetid://" .. 10345401210
		}
	}
}
__set_list(v_2, 1, {configTable, stateTableState, stateTableData, stateTableTable, configState, state_table_2, configData, state_table_3, state_table_4, config_2, config_3, state_table_5, state_table_6, config_4, config_5, config_6})
local config_7 = {
	["byKey"] = "FlowerBun",
	["HAIR_COLOURS"] = nil,
	["OUTFITS"] = 10,
	["bloodColour"] = 150,
	["ACCESSORIES"] = nil,
	["Name"] = mark("FLOWER BUN"),
	["Pieces"] = {
		{
			["Product"] = "Head",
			["Flame"] = Vector3.new(0.2, 0.2, 0.2),
			["ownable"] = nil,
			["Event"] = "Hair",
			["Limited"] = "Mesh",
			["specialOf"] = nil,
			["hair"] = Vector3.new(1, 1, 1),
			["At"] = CFrame.new(0, 0.6, 0) * CFrame.new(0.0566, -0.0316, -0.243):Inverse(),
			["Mesh"] = "rbxassetid://" .. 7059007051
		}
	}
}
local state_table_7 = {
	["byKey"] = "Kanzashi",
	["HAIR_COLOURS"] = nil,
	["OUTFITS"] = 15,
	["bloodColour"] = 250,
	["ACCESSORIES"] = nil,
	["Name"] = mark("KANZASHI")
}
local v_25 = {}
local cFrame_8, v_26, v_27 = CFrame.new(0, 0.3, 0.2494)
__set_list(v_25, 1, {{
	["Product"] = nil,
	["Flame"] = Vector3.new(0.2, 0.2, 0.2),
	["ownable"] = nil,
	["Event"] = nil,
	["Limited"] = "Mesh",
	["specialOf"] = nil,
	["hair"] = Vector3.new(1, 1, 1),
	["Part"] = v_27 or "Head",
	["At"] = cFrame_8,
	["Colour"] = v_26 or "Hair",
	["Mesh"] = "rbxassetid://" .. 6085872544
}})
state_table_7.Pieces = v_25
local state_table_8 = {
	["byKey"] = "Hime",
	["HAIR_COLOURS"] = nil,
	["OUTFITS"] = 20,
	["bloodColour"] = 700,
	["ACCESSORIES"] = nil,
	["Name"] = mark("HIME")
}
local v_28 = {}
local cFrame_9, v_29, v_30 = CFrame.new(-0.04, -0.52, 0.1)
__set_list(v_28, 1, {{
	["Product"] = nil,
	["Flame"] = Vector3.new(0.2, 0.2, 0.2),
	["ownable"] = nil,
	["Event"] = nil,
	["Limited"] = "Mesh",
	["specialOf"] = nil,
	["hair"] = Vector3.new(0.058824077, 0.058824077, 0.058824077),
	["Part"] = v_30 or "Head",
	["At"] = cFrame_9,
	["Colour"] = v_29 or "Hair",
	["Mesh"] = "rbxassetid://" .. 105197355072923
}})
state_table_8.Pieces = v_28
local state_table_9 = {
	["byKey"] = "Veiled",
	["HAIR_COLOURS"] = nil,
	["OUTFITS"] = 25,
	["bloodColour"] = 1500,
	["ACCESSORIES"] = nil,
	["Name"] = mark("VEILED")
}
local v_31 = {}
local cFrame_10, v_32, v_33 = CFrame.new(Vector3.new(0.000372, -0.70471805, 0.139856))
local state_table_10 = {
	["Product"] = nil,
	["Flame"] = Vector3.new(0.2, 0.2, 0.2),
	["ownable"] = nil,
	["Event"] = nil,
	["Limited"] = "Mesh",
	["specialOf"] = nil,
	["hair"] = Vector3.new(0.62, 0.62, 0.62),
	["Part"] = v_33 or "Head",
	["At"] = cFrame_10,
	["Colour"] = v_32 or "Hair",
	["Mesh"] = "rbxassetid://" .. 16011031472
}
local cFrame_11, v_34, v_35 = CFrame.new(Vector3.new(0, -0.17096001, 0.302854))
local state_table_11 = {
	["Product"] = nil,
	["Flame"] = Vector3.new(0.2, 0.2, 0.2),
	["ownable"] = nil,
	["Event"] = nil,
	["Limited"] = "Mesh",
	["specialOf"] = nil,
	["hair"] = Vector3.new(0.62, 0.62, 0.62),
	["Part"] = v_35 or "Head",
	["At"] = cFrame_11,
	["Colour"] = v_34 or "Hair",
	["Mesh"] = "rbxassetid://" .. 16011031344
}
local cFrame_12, v_36, v_37 = CFrame.new(Vector3.new(-0.001488, 0.097252, -0.38516))
__set_list(v_31, 1, {state_table_10, state_table_11, {
	["Product"] = nil,
	["Flame"] = Vector3.new(0.2, 0.2, 0.2),
	["ownable"] = nil,
	["Event"] = nil,
	["Limited"] = "Mesh",
	["specialOf"] = nil,
	["hair"] = Vector3.new(0.62, 0.62, 0.62),
	["Part"] = v_37 or "Head",
	["At"] = cFrame_12,
	["Colour"] = v_36 or "Hair",
	["Mesh"] = "rbxassetid://" .. 16011031434
}})
state_table_9.Pieces = v_31
__set_list(v_2, 17, {config_7, state_table_7, state_table_8, state_table_9})
HAIRCOLOURSTable.HAIR = v_2
HAIRCOLOURSTable.HAIR_COLOURS = {
	{
		["HAIR_COLOURS"] = nil,
		["Event"] = nil,
		["Name"] = mark("Black"),
		["Colour"] = Color3.fromRGB(26, 24, 24)
	},
	{
		["HAIR_COLOURS"] = nil,
		["Event"] = nil,
		["Name"] = mark("Blue black"),
		["Colour"] = Color3.fromRGB(28, 32, 48)
	},
	{
		["HAIR_COLOURS"] = nil,
		["Event"] = nil,
		["Name"] = mark("Dark brown"),
		["Colour"] = Color3.fromRGB(45, 32, 26)
	},
	{
		["HAIR_COLOURS"] = nil,
		["Event"] = nil,
		["Name"] = mark("Brown"),
		["Colour"] = Color3.fromRGB(64, 44, 32)
	},
	{
		["HAIR_COLOURS"] = nil,
		["Event"] = nil,
		["Name"] = mark("Chestnut"),
		["Colour"] = Color3.fromRGB(104, 66, 42)
	},
	{
		["HAIR_COLOURS"] = nil,
		["Event"] = nil,
		["Name"] = mark("Auburn"),
		["Colour"] = Color3.fromRGB(122, 50, 32)
	},
	{
		["HAIR_COLOURS"] = nil,
		["Event"] = nil,
		["Name"] = mark("Ginger"),
		["Colour"] = Color3.fromRGB(184, 92, 40)
	},
	{
		["HAIR_COLOURS"] = nil,
		["Event"] = nil,
		["Name"] = mark("Red"),
		["Colour"] = Color3.fromRGB(164, 34, 30)
	},
	{
		["HAIR_COLOURS"] = nil,
		["Event"] = nil,
		["Name"] = mark("Light brown"),
		["Colour"] = Color3.fromRGB(140, 100, 66)
	},
	{
		["HAIR_COLOURS"] = nil,
		["Event"] = nil,
		["Name"] = mark("Sandy"),
		["Colour"] = Color3.fromRGB(178, 148, 102)
	},
	{
		["HAIR_COLOURS"] = nil,
		["Event"] = nil,
		["Name"] = mark("Blonde"),
		["Colour"] = Color3.fromRGB(214, 184, 120)
	},
	{
		["HAIR_COLOURS"] = nil,
		["Event"] = nil,
		["Name"] = mark("Platinum"),
		["Colour"] = Color3.fromRGB(232, 224, 196)
	},
	{
		["HAIR_COLOURS"] = nil,
		["Event"] = nil,
		["Name"] = mark("White"),
		["Colour"] = Color3.fromRGB(222, 220, 214)
	},
	{
		["HAIR_COLOURS"] = nil,
		["Event"] = nil,
		["Name"] = mark("Silver"),
		["Colour"] = Color3.fromRGB(170, 174, 182)
	},
	{
		["HAIR_COLOURS"] = nil,
		["Event"] = nil,
		["Name"] = mark("Grey"),
		["Colour"] = Color3.fromRGB(122, 122, 126)
	},
	{
		["HAIR_COLOURS"] = nil,
		["Event"] = nil,
		["Name"] = mark("Ash"),
		["Colour"] = Color3.fromRGB(88, 86, 84)
	},
	{
		["HAIR_COLOURS"] = nil,
		["Event"] = nil,
		["Name"] = mark("Navy"),
		["Colour"] = Color3.fromRGB(30, 42, 84)
	},
	{
		["HAIR_COLOURS"] = nil,
		["Event"] = nil,
		["Name"] = mark("Blue"),
		["Colour"] = Color3.fromRGB(52, 88, 160)
	},
	{
		["HAIR_COLOURS"] = nil,
		["Event"] = nil,
		["Name"] = mark("Teal"),
		["Colour"] = Color3.fromRGB(36, 110, 110)
	},
	{
		["HAIR_COLOURS"] = nil,
		["Event"] = nil,
		["Name"] = mark("Forest"),
		["Colour"] = Color3.fromRGB(40, 76, 48)
	},
	{
		["HAIR_COLOURS"] = nil,
		["Event"] = nil,
		["Name"] = mark("Purple"),
		["Colour"] = Color3.fromRGB(82, 52, 120)
	},
	{
		["HAIR_COLOURS"] = nil,
		["Event"] = nil,
		["Name"] = mark("Plum"),
		["Colour"] = Color3.fromRGB(92, 36, 74)
	},
	{
		["HAIR_COLOURS"] = nil,
		["Event"] = nil,
		["Name"] = mark("Crimson"),
		["Colour"] = Color3.fromRGB(112, 16, 26)
	},
	{
		["HAIR_COLOURS"] = nil,
		["Event"] = nil,
		["rbxassetid://15431981914"] = "Quest",
		["Name"] = mark("Sakura"),
		["Colour"] = Color3.fromRGB(236, 170, 192)
	},
	{
		["HAIR_COLOURS"] = nil,
		["Event"] = nil,
		["rbxassetid://15431981914"] = "Quest",
		["Name"] = mark("Gold"),
		["Colour"] = Color3.fromRGB(214, 172, 64)
	},
	{
		["HAIR_COLOURS"] = nil,
		["Event"] = nil,
		["bloodColour"] = 4000,
		["Name"] = mark("Moonlight"),
		["Colour"] = Color3.fromRGB(196, 214, 240)
	}
}
local config_8 = {
	["rbxassetid://7051317040"] = nil,
	["rbxassetid://7051313755"] = nil,
	["ONI YOROI"] = nil,
	["AKA YOROI"] = nil,
	["rbxassetid://7173269233"] = nil,
	["rbxassetid://7173265922"] = nil,
	["KURO YOROI"] = nil,
	["Path"] = nil,
	["rbxassetid://7899539736"] = nil,
	["Kimono"] = {
		["match"] = nil,
		["GREEN SAMURAI"] = nil,
		["KAGE YOROI"] = nil,
		["Torso"] = Color3.fromRGB(49, 51, 48),
		["Arms"] = Color3.fromRGB(44, 46, 42),
		["Legs"] = Color3.fromRGB(42, 42, 38)
	},
	["Hakama"] = {
		["match"] = nil,
		["GREEN SAMURAI"] = nil,
		["KAGE YOROI"] = nil,
		["Torso"] = Color3.fromRGB(27, 26, 21),
		["Arms"] = Color3.fromRGB(22, 22, 17),
		["Legs"] = Color3.fromRGB(55, 56, 52)
	},
	["Shinobi"] = {
		["match"] = nil,
		["GREEN SAMURAI"] = nil,
		["KAGE YOROI"] = nil,
		["Torso"] = Color3.fromRGB(62, 50, 50),
		["Arms"] = Color3.fromRGB(18, 14, 9),
		["Legs"] = Color3.fromRGB(17, 12, 5)
	},
	["Yoroi"] = {
		["match"] = nil,
		["GREEN SAMURAI"] = nil,
		["KAGE YOROI"] = nil,
		["Torso"] = Color3.fromRGB(181, 12, 3),
		["Arms"] = Color3.fromRGB(182, 19, 12),
		["Legs"] = Color3.fromRGB(123, 24, 17)
	},
	["OniYoroi"] = {
		["match"] = nil,
		["GREEN SAMURAI"] = nil,
		["KAGE YOROI"] = nil,
		["Torso"] = Color3.fromRGB(129, 41, 38),
		["Arms"] = Color3.fromRGB(42, 38, 34),
		["Legs"] = Color3.fromRGB(118, 42, 36)
	},
	["AkaYoroi"] = {
		["match"] = nil,
		["GREEN SAMURAI"] = nil,
		["KAGE YOROI"] = nil,
		["Torso"] = Color3.fromRGB(63, 7, 0),
		["Arms"] = Color3.fromRGB(38, 36, 32),
		["Legs"] = Color3.fromRGB(93, 27, 21)
	},
	["KuroYoroi"] = {
		["match"] = nil,
		["GREEN SAMURAI"] = nil,
		["KAGE YOROI"] = nil,
		["Torso"] = Color3.fromRGB(13, 12, 5),
		["Arms"] = Color3.fromRGB(33, 33, 28),
		["Legs"] = Color3.fromRGB(26, 26, 22)
	},
	["GreenSamurai"] = {
		["match"] = nil,
		["GREEN SAMURAI"] = nil,
		["KAGE YOROI"] = nil,
		["Torso"] = Color3.fromRGB(21, 20, 13),
		["Arms"] = Color3.fromRGB(48, 64, 28),
		["Legs"] = Color3.fromRGB(20, 22, 7)
	},
	["KageYoroi"] = {
		["match"] = nil,
		["GREEN SAMURAI"] = nil,
		["KAGE YOROI"] = nil,
		["Torso"] = Color3.fromRGB(25, 26, 28),
		["Arms"] = Color3.fromRGB(24, 23, 19),
		["Legs"] = Color3.fromRGB(22, 20, 19)
	}
}
local v_38 = {}
local config_9 = {
	["byKey"] = "Gi",
	["HAIR_COLOURS"] = nil,
	["OUTFITS"] = 0,
	["ACCESSORIES"] = nil,
	["Name"] = mark("GI"),
	["Pieces"] = {}
}
local config_10 = {
	["byKey"] = "Kimono",
	["HAIR_COLOURS"] = nil,
	["OUTFITS"] = 0,
	["ACCESSORIES"] = nil,
	["SCARF"] = "rbxassetid://77775999961092",
	["STRAW HAT"] = "rbxassetid://77775999961092",
	["Ochre"] = nil,
	["Name"] = mark("KIMONO"),
	["Pieces"] = {},
	["Cut"] = config_8.Kimono
}
local config_11 = {
	["byKey"] = "Hakama",
	["HAIR_COLOURS"] = nil,
	["OUTFITS"] = 5,
	["bloodColour"] = 50,
	["ACCESSORIES"] = nil,
	["SCARF"] = "rbxassetid://15431981914",
	["STRAW HAT"] = "rbxassetid://15431997606",
	["Ochre"] = nil,
	["Name"] = mark("HAKAMA"),
	["Pieces"] = {},
	["Cut"] = config_8.Hakama
}
local config_12 = {
	["byKey"] = "Shinobi",
	["HAIR_COLOURS"] = nil,
	["OUTFITS"] = 15,
	["bloodColour"] = 250,
	["ACCESSORIES"] = nil,
	["SCARF"] = "rbxassetid://7144572",
	["STRAW HAT"] = "rbxassetid://7144521",
	["Ochre"] = nil,
	["Name"] = mark("SHINOBI"),
	["Pieces"] = {},
	["Cut"] = config_8.Shinobi
}
local config_13 = {
	["byKey"] = "Yoroi",
	["HAIR_COLOURS"] = nil,
	["OUTFITS"] = 40,
	["bloodColour"] = 8000,
	["Ochre"] = nil,
	["ACCESSORIES"] = nil,
	["Name"] = mark("YOROI"),
	["Cut"] = config_8.Yoroi,
	["Pieces"] = {
		{
			["Product"] = "Torso",
			["Flame"] = Vector3.new(0.2, 0.2, 0.2),
			["ownable"] = nil,
			["Event"] = "Main",
			["Limited"] = "Mesh",
			["specialOf"] = nil,
			["hair"] = Vector3.new(0.11266, 0.11266, 0.11266),
			["At"] = CFrame.new(Vector3.new(-0.0038, -0.5099, -0.0274)),
			["Mesh"] = "rbxassetid://" .. 5706544475,
			["Texture"] = "rbxassetid://" .. 5706544513,
			["Tint"] = Vector3.new(1, 1.5, 1.25)
		},
		{
			["Product"] = "Left Arm",
			["Flame"] = Vector3.new(0.2, 0.2, 0.2),
			["ownable"] = nil,
			["Event"] = "Main",
			["Limited"] = "Mesh",
			["specialOf"] = nil,
			["hair"] = Vector3.new(0.11266, 0.11266, 0.11266),
			["At"] = CFrame.new(Vector3.new(-0.0518, 0.175, 0.0016)),
			["Mesh"] = "rbxassetid://" .. 5706545043,
			["Texture"] = "rbxassetid://" .. 5706545085,
			["Tint"] = Vector3.new(1, 1.5, 1.25)
		},
		{
			["Product"] = "Right Arm",
			["Flame"] = Vector3.new(0.2, 0.2, 0.2),
			["ownable"] = nil,
			["Event"] = "Main",
			["Limited"] = "Mesh",
			["specialOf"] = nil,
			["hair"] = Vector3.new(0.11266, 0.11266, 0.11266),
			["At"] = CFrame.new(Vector3.new(0.0483, 0.175, -0.0077)),
			["Mesh"] = "rbxassetid://" .. 5706544611,
			["Texture"] = "rbxassetid://" .. 5706544654,
			["Tint"] = Vector3.new(1, 1.5, 1.25)
		},
		{
			["Product"] = "Left Leg",
			["Flame"] = Vector3.new(0.2, 0.2, 0.2),
			["ownable"] = nil,
			["Event"] = "Main",
			["Limited"] = "Mesh",
			["specialOf"] = nil,
			["hair"] = Vector3.new(0.11266, 0.11266, 0.11266),
			["At"] = CFrame.new(Vector3.new(-0.1799, 0.0294, 0.0089)),
			["Mesh"] = "rbxassetid://" .. 5706544884,
			["Texture"] = "rbxassetid://" .. 5706544930,
			["Tint"] = Vector3.new(1, 1.5, 1.25)
		},
		{
			["Product"] = "Right Leg",
			["Flame"] = Vector3.new(0.2, 0.2, 0.2),
			["ownable"] = nil,
			["Event"] = "Main",
			["Limited"] = "Mesh",
			["specialOf"] = nil,
			["hair"] = Vector3.new(0.11266, 0.11266, 0.11266),
			["At"] = CFrame.new(Vector3.new(0.1817, 0.0355, 0.0121)),
			["Mesh"] = "rbxassetid://" .. 5706544753,
			["Texture"] = "rbxassetid://" .. 5706544790,
			["Tint"] = Vector3.new(1, 1.5, 1.25)
		}
	}
}
local state_table_12 = {
	["byKey"] = "OniYoroi",
	["HAIR_COLOURS"] = nil,
	["OUTFITS"] = 40,
	["bloodColour"] = 15000,
	["SCARF"] = "rbxassetid://7051317040",
	["STRAW HAT"] = "rbxassetid://7051313755",
	["Ochre"] = nil,
	["ACCESSORIES"] = nil,
	["Name"] = mark("ONI YOROI"),
	["Cut"] = config_8.OniYoroi
}
local v_39 = {}
local WaistCenterAttachment = config.WaistCenterAttachment
local v_40 = WaistCenterAttachment[2] * CFrame.new(Vector3.new(0.0033, 0.365, -0.0217)):Inverse() * CFrame.new(Vector3.new(0, 0, 0))
local state_table_13 = {
	["Product"] = nil,
	["Flame"] = Vector3.new(0.2, 0.2, 0.2),
	["ownable"] = nil,
	["Event"] = "Main",
	["Limited"] = "Mesh",
	["specialOf"] = nil,
	["hair"] = Vector3.new(1, 1, 1),
	["Part"] = WaistCenterAttachment[1] or "Head",
	["At"] = v_40,
	["Mesh"] = "rbxassetid://" .. 7797294787,
	["Texture"] = "rbxassetid://" .. 7797140836
}
local LeftShoulderAttachment = config.LeftShoulderAttachment
local v_41 = LeftShoulderAttachment[2] * CFrame.new(Vector3.new(0.4795, 0.3565, -0.0019)):Inverse() * CFrame.new(Vector3.new(0, 0, 0))
local state_table_14 = {
	["Product"] = nil,
	["Flame"] = Vector3.new(0.2, 0.2, 0.2),
	["ownable"] = nil,
	["Event"] = "Main",
	["Limited"] = "Mesh",
	["specialOf"] = nil,
	["hair"] = Vector3.new(1, 1, 1),
	["Part"] = LeftShoulderAttachment[1] or "Head",
	["At"] = v_41,
	["Mesh"] = "rbxassetid://" .. 7796761177,
	["Texture"] = "rbxassetid://" .. 7797140836
}
local RightShoulderAttachment = config.RightShoulderAttachment
local v_42 = RightShoulderAttachment[2] * CFrame.new(Vector3.new(-0.4757, 0.3565, -0.0019)):Inverse() * CFrame.new(Vector3.new(0, 0, 0))
__set_list(v_39, 1, {state_table_13, state_table_14, {
	["Product"] = nil,
	["Flame"] = Vector3.new(0.2, 0.2, 0.2),
	["ownable"] = nil,
	["Event"] = "Main",
	["Limited"] = "Mesh",
	["specialOf"] = nil,
	["hair"] = Vector3.new(1, 1, 1),
	["Part"] = RightShoulderAttachment[1] or "Head",
	["At"] = v_42,
	["Mesh"] = "rbxassetid://" .. 7796762572,
	["Texture"] = "rbxassetid://" .. 7797140836
}})
state_table_12.Pieces = v_39
local state_table_15 = {
	["byKey"] = "AkaYoroi",
	["HAIR_COLOURS"] = nil,
	["OUTFITS"] = 45,
	["bloodColour"] = 20000,
	["SCARF"] = "rbxassetid://7051317040",
	["STRAW HAT"] = "rbxassetid://7051313755",
	["Ochre"] = nil,
	["ACCESSORIES"] = nil,
	["Name"] = mark("AKA YOROI"),
	["Cut"] = config_8.AkaYoroi,
	["Pieces"] = royal(102852525304208, 101497068064800, 108850375509160)
}
local state_table_16 = {
	["byKey"] = "KuroYoroi",
	["HAIR_COLOURS"] = nil,
	["OUTFITS"] = 45,
	["bloodColour"] = 20000,
	["SCARF"] = "rbxassetid://7173269233",
	["STRAW HAT"] = "rbxassetid://7173265922",
	["Ochre"] = nil,
	["ACCESSORIES"] = nil,
	["Name"] = mark("KURO YOROI"),
	["Cut"] = config_8.KuroYoroi,
	["Pieces"] = royal(118933072080750, 102328914071849, 93641877717102)
}
local config_14 = {
	["byKey"] = "GreenSamurai",
	["HAIR_COLOURS"] = nil,
	["OUTFITS"] = 0,
	["rbxassetid://15431981914"] = "Path",
	["ACCESSORIES"] = nil,
	["SCARF"] = "rbxassetid://7899539736",
	["STRAW HAT"] = "rbxassetid://7899541479",
	["Ochre"] = nil,
	["Name"] = mark("GREEN SAMURAI"),
	["Pieces"] = {},
	["Cut"] = config_8.GreenSamurai
}
local config_15 = {
	["byKey"] = "KageYoroi",
	["HAIR_COLOURS"] = nil,
	["OUTFITS"] = 50,
	["bloodColour"] = 30000,
	["Ochre"] = nil,
	["ACCESSORIES"] = nil,
	["Name"] = mark("KAGE YOROI"),
	["Cut"] = config_8.KageYoroi,
	["Pieces"] = {
		{
			["Product"] = "Torso",
			["Flame"] = Vector3.new(0.2, 0.2, 0.2),
			["ownable"] = nil,
			["Event"] = "Main",
			["Limited"] = "Mesh",
			["specialOf"] = nil,
			["hair"] = Vector3.new(0.17426, 0.17426, 0.17426),
			["At"] = CFrame.new(Vector3.new(0, -0.21, 0)),
			["Mesh"] = "rbxassetid://" .. 5747782764,
			["Texture"] = "rbxassetid://5747802029"
		},
		{
			["Product"] = "Torso",
			["Flame"] = Vector3.new(0.2, 0.2, 0.2),
			["ownable"] = nil,
			["Event"] = "Main",
			["Limited"] = "Mesh",
			["specialOf"] = nil,
			["hair"] = Vector3.new(0.17426, 0.17426, 0.17426),
			["At"] = CFrame.new(Vector3.new(0.002, 0.609, -0.034)),
			["Mesh"] = "rbxassetid://" .. 5747783924,
			["Texture"] = "rbxassetid://5747802029"
		},
		{
			["Product"] = "Left Arm",
			["Flame"] = Vector3.new(0.2, 0.2, 0.2),
			["ownable"] = nil,
			["Event"] = "Main",
			["Limited"] = "Mesh",
			["specialOf"] = nil,
			["hair"] = Vector3.new(0.17426, 0.17426, 0.17426),
			["At"] = CFrame.new(Vector3.new(-0.071, 0.003, 0.012)),
			["Mesh"] = "rbxassetid://" .. 5747784790,
			["Texture"] = "rbxassetid://5747802029"
		},
		{
			["Product"] = "Right Arm",
			["Flame"] = Vector3.new(0.2, 0.2, 0.2),
			["ownable"] = nil,
			["Event"] = "Main",
			["Limited"] = "Mesh",
			["specialOf"] = nil,
			["hair"] = Vector3.new(0.17426, 0.17426, 0.17426),
			["At"] = CFrame.new(Vector3.new(0.071, 0.003, 0.012)),
			["Mesh"] = "rbxassetid://" .. 5747783094,
			["Texture"] = "rbxassetid://5747802029"
		},
		{
			["Product"] = "Left Leg",
			["Flame"] = Vector3.new(0.2, 0.2, 0.2),
			["ownable"] = nil,
			["Event"] = "Main",
			["Limited"] = "Mesh",
			["specialOf"] = nil,
			["hair"] = Vector3.new(0.17426, 0.17426, 0.17426),
			["At"] = CFrame.new(Vector3.new(-0.098, 0.004, -0.002)),
			["Mesh"] = "rbxassetid://" .. 5747783443,
			["Texture"] = "rbxassetid://5747802029"
		},
		{
			["Product"] = "Right Leg",
			["Flame"] = Vector3.new(0.2, 0.2, 0.2),
			["ownable"] = nil,
			["Event"] = "Main",
			["Limited"] = "Mesh",
			["specialOf"] = nil,
			["hair"] = Vector3.new(0.17426, 0.17426, 0.17426),
			["At"] = CFrame.new(Vector3.new(0.097, 0.004, -0.002)),
			["Mesh"] = "rbxassetid://" .. 5747782545,
			["Texture"] = "rbxassetid://5747802029"
		}
	}
}
__set_list(v_38, 1, {config_9, config_10, config_11, config_12, config_13, state_table_12, state_table_15, state_table_16, config_14, config_15})
HAIRCOLOURSTable.OUTFITS = v_38
local state_table_17 = {
	["CodeLine"] = 0.227,
	["Only from a community code (CODES, in the menu)."] = 0.03,
	["Advent"] = nil,
	["AdventDay"] = 0.03,
	["Christmas2026"] = -0.64,
	["Groove"] = 6,
	["TachiForged"] = 0.03,
	["IzanamisWoe"] = 0.016,
	["IZANAMI\'S WOE"] = nil,
	["Ochre"] = nil,
	["Blaze"] = "rbxassetid://7807491825",
	["LeatherCord"] = Vector3.new(2, 3.482, 2),
	["BlackFittings"] = nil,
	["Evergreen"] = 0.65,
	["ChristmasTree"] = Vector3.new(0.45, 0, -0.52),
	["Trail"] = Vector3.new(0.625, 0, -0.22),
	["FallingSakura"] = Vector3.new(0.625, -0.02, 0.12),
	["FALLING SAKURA"] = Vector3.new(0.58, -0.13, 0.24),
	["Lens"] = Vector2.new(0.28, 0.14),
	["EdgeColour"] = Color3.fromRGB(20, 20, 22),
	["Cut"] = Vector2.new(0.03, 0.02),
	["Glass"] = Color3.fromRGB(215, 228, 240)
}

local function wire(value_5: vector, value_6: vector, value_7: number, param_34) --[[ Line: 630 ]]
	local Unit = value_6 - value_5
	local v_43 = math.abs(Unit.Unit.Y) > 0.95 and Vector3.new(0, 0, 1) or Vector3.new(0, 1, 0)
	local state_table_18 = {
		["Colour"] = "Head",
		["Mesh"] = nil,
		["Scale"] = nil,
		["Head"] = nil
	}
	local v_44 = Unit.Magnitude + value_7 * 0.6
	state_table_18.Size = Vector3.new(value_7, value_7, v_44)
	state_table_18.At = CFrame.lookAt((value_5 + value_6) / 2, value_6, v_43)
	state_table_18.Colour = param_34
	return state_table_18
end

local v_45 = CFrame.fromMatrix(Vector3.new(0.45, -0.45, 0.726), (Vector3.new(1, 1, 0)).Unit, (Vector3.new(-1, 1, 0)).Unit, Vector3.new(0, 0, 1))
local v_46 = {}
local config_16 = {
	["byKey"] = "None",
	["HAIR_COLOURS"] = nil,
	["OUTFITS"] = 0,
	["ACCESSORIES"] = nil,
	["Name"] = mark("NONE"),
	["Pieces"] = {}
}
local config_17 = {
	["byKey"] = "Scarf",
	["HAIR_COLOURS"] = nil,
	["OUTFITS"] = 10,
	["bloodColour"] = 150,
	["Ember"] = true,
	["ACCESSORIES"] = nil,
	["Name"] = mark("SCARF"),
	["Pieces"] = {
		{
			["Product"] = "Torso",
			["Flame"] = Vector3.new(0.2, 0.2, 0.2),
			["ownable"] = nil,
			["Event"] = "Main",
			["Limited"] = "Mesh",
			["specialOf"] = nil,
			["hair"] = Vector3.new(1, 1, 1),
			["At"] = CFrame.new(0, -0.15, -0.1) * CFrame.Angles(0, math.pi, 0),
			["Mesh"] = "rbxassetid://" .. 17068583763
		}
	}
}
local config_18 = {
	["byKey"] = "StrawHat",
	["HAIR_COLOURS"] = nil,
	["OUTFITS"] = 15,
	["bloodColour"] = 250,
	["Ember"] = true,
	["ACCESSORIES"] = nil,
	["Name"] = mark("STRAW HAT"),
	["Pieces"] = {
		{
			["Product"] = "Head",
			["Flame"] = Vector3.new(0.2, 0.2, 0.2),
			["ownable"] = nil,
			["Event"] = "Ochre",
			["Limited"] = "Mesh",
			["specialOf"] = nil,
			["hair"] = Vector3.new(0.054, 0.054, 0.054),
			["At"] = CFrame.new(0, 0.65, 0),
			["Mesh"] = "rbxassetid://" .. 8656714591
		}
	}
}
local config_19 = {
	["byKey"] = "NinjaMask",
	["HAIR_COLOURS"] = nil,
	["OUTFITS"] = 20,
	["bloodColour"] = 700,
	[485] = "Face",
	["ACCESSORIES"] = nil,
	["Name"] = mark("NINJA MASK"),
	["Pieces"] = {
		{
			["Product"] = "Head",
			["Flame"] = Vector3.new(0.2, 0.2, 0.2),
			["ownable"] = nil,
			["Event"] = "Main",
			["Limited"] = "Mesh",
			["specialOf"] = nil,
			["hair"] = Vector3.new(1.1, 1.1, 1.1),
			["At"] = CFrame.new(0, 0.097, 0.01) * CFrame.Angles(0.09965830028887622, 0, 0),
			["Mesh"] = "rbxassetid://" .. 1286427
		}
	}
}
local state_table_20 = {
	["byKey"] = "Megane",
	["HAIR_COLOURS"] = nil,
	["OUTFITS"] = 20,
	["bloodColour"] = 700,
	[485] = "Eyes",
	["ACCESSORIES"] = nil,
	["Name"] = mark("MEGANE"),
	["Pieces"] = (function() --[[ Line: 638 ]]
		--[[
		Upvalues:
			[1] = state_table_17
			[2] = wire
		--]]
		local LensMeshSizeTable = state_table_17
		local X_2 = LensMeshSizeTable.Lens.X
		local Wire = LensMeshSizeTable.Wire
		local value_8 = LensMeshSizeTable.EyeY - LensMeshSizeTable.Low

		local function lens(value_9: number) --[[ Line: 643 ]]
			--[[
			Upvalues:
				[1] = LensMeshSizeTable
				[2] = X_2
				[3] = value_8
			--]]
			local cFrame_13 = CFrame.new(value_9 * (LensMeshSizeTable.Gap + X_2 / 2), value_8, LensMeshSizeTable.Front)
			local value_10 = -value_9
			return cFrame_13 * CFrame.Angles(0, value_10 * math.rad(LensMeshSizeTable.Wrap), 0)
		end

		local value_11 = LensMeshSizeTable.Lens.Y / 2 - Wire * 0.35
		local value_12 = value_8 + value_11
		local v_47 = {}

		for index, entry_2 in { 1, -1 } do
			local cFrame_14 = CFrame.new(entry_2 * (LensMeshSizeTable.Gap + X_2 / 2), value_8, LensMeshSizeTable.Front)
			local value_13 = -entry_2
			local value_14 = cFrame_14 * CFrame.Angles(0, value_13 * math.rad(LensMeshSizeTable.Wrap), 0)
			local state_table_19 = {
				["Flame"] = "Head",
				["CFrame"] = Vector3.new(0.2, 0.2, 0.2),
				["Tint"] = nil,
				["armour"] = nil,
				["Inverse"] = "Mesh",
				["worn"] = nil,
				["kabuto"] = nil,
				["rbxassetid://5747802029"] = nil,
				["At"] = value_14 * CFrame.new(0, 0, 0.006),
				["Colour"] = LensMeshSizeTable.Glass,
				["Mesh"] = LensMeshSizeTable.LensMesh
			}
			local v_48 = X_2 / LensMeshSizeTable.LensMeshSize.X
			local v_49 = v_107 / LensMeshSizeTable.LensMeshSize.Y
			local v_50 = 0.006 / LensMeshSizeTable.LensMeshSize.Z
			state_table_19.Scale = Vector3.new(v_48, v_49, v_50)
			state_table_19.Clear = LensMeshSizeTable.GlassClear
			table.insert(v_47, state_table_19)
			local value_15 = -X_2 / 2
			local v_51 = value_14 * Vector3.new(value_15, value_11, -0.004)
			local value_16 = X_2 / 2
			local v_52 = wire(v_51, value_14 * Vector3.new(value_16, value_11, -0.004), Wire, "Main")
			table.insert(v_47, v_52)
			local value_17 = X_2 / 2 - LensMeshSizeTable.Edge / 2
			local value_18 = value_11 - Wire / 2
			local value_19 = -v_107 / 2 + LensMeshSizeTable.Edge / 2

			for index_2, entry_3 in { 1, -1 } do
				local value_20 = entry_3 * value_17
				local v_53 = value_14 * Vector3.new(value_20, value_18, -0.001)
				local value_21 = entry_3 * value_17
				local value_22 = value_19 + LensMeshSizeTable.Cut.Y
				local v_54 = wire(v_53, value_14 * Vector3.new(value_21, value_22, -0.001), LensMeshSizeTable.Edge, LensMeshSizeTable.EdgeColour)
				table.insert(v_47, v_54)
				local value_23 = entry_3 * value_17
				local value_24 = value_19 + LensMeshSizeTable.Cut.Y
				local v_55 = value_14 * Vector3.new(value_23, value_24, -0.001)
				local value_25 = entry_3 * (value_17 - LensMeshSizeTable.Cut.X)
				local v_56 = wire(v_55, value_14 * Vector3.new(value_25, value_19, -0.001), LensMeshSizeTable.Edge, LensMeshSizeTable.EdgeColour)
				table.insert(v_47, v_56)
			end

			local value_26 = -(value_17 - LensMeshSizeTable.Cut.X)
			local v_57 = value_14 * Vector3.new(value_26, value_19, -0.001)
			local value_27 = value_17 - LensMeshSizeTable.Cut.X
			local v_58 = wire(v_57, value_14 * Vector3.new(value_27, value_19, -0.001), LensMeshSizeTable.Edge, LensMeshSizeTable.EdgeColour)
			table.insert(v_47, v_58)
			local value_28 = entry_2 * X_2 / 2
			local v_59 = value_14 * Vector3.new(value_28, value_11, -0.004)
			local v_60 = entry_2 * LensMeshSizeTable.Cheek.X
			local vector3 = Vector3.new(v_60, value_12, LensMeshSizeTable.Cheek.Z)
			local v_61 = entry_2 * LensMeshSizeTable.Hinge.X
			local vector3_2 = Vector3.new(v_61, value_12, LensMeshSizeTable.Hinge.Z)
			local v_62 = entry_2 * LensMeshSizeTable.Back.X
			local v_63 = value_12 + LensMeshSizeTable.Back.Y
			local vector3_3 = Vector3.new(v_62, v_63, LensMeshSizeTable.Back.Z)
			local v_64 = entry_2 * LensMeshSizeTable.Tuck.X
			local v_65 = value_12 + LensMeshSizeTable.Tuck.Y
			local vector3_4 = Vector3.new(v_64, v_65, LensMeshSizeTable.Tuck.Z)
			local v_66 = wire(v_59, vector3, Wire, "Main")
			table.insert(v_47, v_66)
			local v_67 = wire(vector3, vector3_2, Wire, "Main")
			table.insert(v_47, v_67)
			local v_68 = wire(vector3_2, vector3_3, Wire, "Main")
			table.insert(v_47, v_68)
			local v_69 = wire(vector3_3, vector3_4, Wire, "Main")
			table.insert(v_47, v_69)
		end

		local v_70 = value_12 + 0.012
		local v_71 = LensMeshSizeTable.Front - 0.012
		local vector3_5 = Vector3.new(0, v_70, v_71)
		local cFrame_15 = CFrame.new(-1 * (LensMeshSizeTable.Gap + X_2 / 2), value_8, LensMeshSizeTable.Front)
		local value_29 = cFrame_15 * CFrame.Angles(0, math.rad(LensMeshSizeTable.Wrap) * 1, 0)
		local value_30 = X_2 / 2
		local v_72 = wire(value_29 * Vector3.new(value_30, value_11, -0.004), vector3_5, Wire * 0.9, "Main")
		table.insert(v_47, v_72)
		local cFrame_16 = CFrame.new(1 * (LensMeshSizeTable.Gap + X_2 / 2), value_8, LensMeshSizeTable.Front)
		local value_31 = cFrame_16 * CFrame.Angles(0, math.rad(LensMeshSizeTable.Wrap) * -1, 0)
		local value_32 = -X_2 / 2
		local v_73 = wire(vector3_5, value_31 * Vector3.new(value_32, value_11, -0.004), Wire * 0.9, "Main")
		table.insert(v_47, v_73)
		return v_47
	end)()
}
local config_20 = {
	["byKey"] = "Kabuto",
	["HAIR_COLOURS"] = nil,
	["OUTFITS"] = 30,
	["bloodColour"] = 3000,
	["Ember"] = true,
	["ACCESSORIES"] = nil,
	["Name"] = mark("KABUTO"),
	["Pieces"] = {
		{
			["Product"] = "Head",
			["Flame"] = Vector3.new(0.2, 0.2, 0.2),
			["ownable"] = nil,
			["Event"] = "Main",
			["Limited"] = "Mesh",
			["specialOf"] = nil,
			["hair"] = Vector3.new(1, 1, 1),
			["At"] = CFrame.new(0, 0.5, 0.08),
			["Mesh"] = "rbxassetid://" .. 84385433
		}
	}
}
local state_table_21 = {
	["byKey"] = "Menpo",
	["HAIR_COLOURS"] = nil,
	["OUTFITS"] = 20,
	["bloodColour"] = 3000,
	[485] = "Face",
	[505] = true,
	["ACCESSORIES"] = nil,
	["Name"] = mark("MENPO")
}
local v_74 = {}
local FaceFrontAttachment = config.FaceFrontAttachment
local v_75 = FaceFrontAttachment[2] * CFrame.new(Vector3.new(-0.000049, 0.21, -0.5104)):Inverse() * CFrame.new(Vector3.new(0, 0, 0))
__set_list(v_74, 1, {{
	["Product"] = nil,
	["Flame"] = Vector3.new(0.2, 0.2, 0.2),
	["ownable"] = nil,
	["Event"] = "Main",
	["Limited"] = "Mesh",
	["specialOf"] = nil,
	["hair"] = Vector3.new(1, 1, 1),
	["Part"] = FaceFrontAttachment[1] or "Head",
	["At"] = v_75,
	["Mesh"] = "rbxassetid://" .. 5497962305,
	["Texture"] = "rbxassetid://" .. 5497962390
}})
state_table_21.Pieces = v_74
local state_table_22 = {
	["byKey"] = "KuroMenpo",
	["HAIR_COLOURS"] = nil,
	["OUTFITS"] = 20,
	["bloodColour"] = 3000,
	[485] = "Face",
	[505] = true,
	["ACCESSORIES"] = nil,
	["Name"] = mark("KURO MENPO")
}
local v_76 = {}
local FaceFrontAttachmentTable = config.FaceFrontAttachment
local v_77 = FaceFrontAttachmentTable[2] * CFrame.new(Vector3.new(-0.000049, 0.21, -0.5104)):Inverse() * CFrame.new(Vector3.new(0, 0, 0))
__set_list(v_76, 1, {{
	["Product"] = nil,
	["Flame"] = Vector3.new(0.2, 0.2, 0.2),
	["ownable"] = nil,
	["Event"] = "Main",
	["Limited"] = "Mesh",
	["specialOf"] = nil,
	["hair"] = Vector3.new(1, 1, 1),
	["Part"] = FaceFrontAttachmentTable[1] or "Head",
	["At"] = v_77,
	["Mesh"] = "rbxassetid://" .. 5497962305,
	["Texture"] = "rbxassetid://" .. 5552612429
}})
state_table_22.Pieces = v_76
local state_table_23 = {
	["byKey"] = "Noh",
	["HAIR_COLOURS"] = nil,
	["OUTFITS"] = 20,
	["bloodColour"] = 3750,
	[485] = "Face",
	["ACCESSORIES"] = nil,
	["Name"] = mark("NOH MASK")
}
local v_78 = {}
local FaceFrontAttachmentState = config.FaceFrontAttachment
local v_79 = FaceFrontAttachmentState[2] * CFrame.new(Vector3.new(0, -0.0838, -0.053)):Inverse() * CFrame.new(Vector3.new(0, 0, 0))
__set_list(v_78, 1, {{
	["Product"] = nil,
	["Flame"] = Vector3.new(0.2, 0.2, 0.2),
	["ownable"] = nil,
	["Event"] = "Main",
	["Limited"] = "Mesh",
	["specialOf"] = nil,
	["hair"] = Vector3.new(1, 1, 1),
	["Part"] = FaceFrontAttachmentState[1] or "Head",
	["At"] = v_79,
	["Mesh"] = "rbxassetid://" .. 6283836557,
	["Texture"] = "rbxassetid://" .. 6283836803
}})
state_table_23.Pieces = v_78
local state_table_24 = {
	["byKey"] = "HalfOni",
	["HAIR_COLOURS"] = nil,
	["OUTFITS"] = 25,
	["bloodColour"] = 4500,
	[485] = "Face",
	["ACCESSORIES"] = nil,
	["Name"] = mark("HALF ONI")
}
local v_80 = {}
local FaceFrontAttachmentData = config.FaceFrontAttachment
local v_81 = FaceFrontAttachmentData[2] * CFrame.new(Vector3.new(0.4661, -0.4047, -0.2392)):Inverse() * CFrame.new(Vector3.new(0, 0, 0))
__set_list(v_80, 1, {{
	["Product"] = nil,
	["Flame"] = Vector3.new(0.2, 0.2, 0.2),
	["ownable"] = nil,
	["Event"] = "Main",
	["Limited"] = "Mesh",
	["specialOf"] = nil,
	["hair"] = Vector3.new(1, 1, 1),
	["Part"] = FaceFrontAttachmentData[1] or "Head",
	["At"] = v_81,
	["Mesh"] = "rbxassetid://" .. 16469727573,
	["Texture"] = "rbxassetid://" .. 16469727620
}})
state_table_24.Pieces = v_80
local state_table_25 = {
	["byKey"] = "ShiroOni",
	["HAIR_COLOURS"] = nil,
	["OUTFITS"] = 25,
	["bloodColour"] = 4500,
	[485] = "Face",
	["ACCESSORIES"] = nil,
	["Name"] = mark("SHIRO ONI")
}
local v_82 = {}
local FaceFrontAttachment_2 = config.FaceFrontAttachment
local v_83 = FaceFrontAttachment_2[2] * CFrame.new(Vector3.new(0.4661, -0.4047, -0.2392)):Inverse() * CFrame.new(Vector3.new(0, 0, 0))
__set_list(v_82, 1, {{
	["Product"] = nil,
	["Flame"] = Vector3.new(0.2, 0.2, 0.2),
	["ownable"] = nil,
	["Event"] = "Main",
	["Limited"] = "Mesh",
	["specialOf"] = nil,
	["hair"] = Vector3.new(1, 1, 1),
	["Part"] = FaceFrontAttachment_2[1] or "Head",
	["At"] = v_83,
	["Mesh"] = "rbxassetid://" .. 16469223782,
	["Texture"] = "rbxassetid://" .. 16469223813
}})
state_table_25.Pieces = v_82
local config_21 = {
	["byKey"] = "RisingSun",
	["HAIR_COLOURS"] = nil,
	["OUTFITS"] = 25,
	["bloodColour"] = 4000,
	[535] = true,
	["Ember"] = true,
	["ACCESSORIES"] = nil,
	["Name"] = mark("RISING SUN"),
	["Pieces"] = {
		{
			["Product"] = "Head",
			["Flame"] = Vector3.new(0.2, 0.2, 0.2),
			["ownable"] = nil,
			["Event"] = "Main",
			["Limited"] = "Mesh",
			["specialOf"] = nil,
			["hair"] = Vector3.new(1, 1, 1),
			["At"] = CFrame.new(0, 0.5, 0.08),
			["Mesh"] = "rbxassetid://" .. 84385433,
			["Texture"] = "rbxassetid://" .. 84385405
		}
	}
}
local config_22 = {
	["byKey"] = "Sapphire",
	["HAIR_COLOURS"] = nil,
	["OUTFITS"] = 30,
	["bloodColour"] = 6000,
	[535] = true,
	["Ember"] = true,
	["ACCESSORIES"] = nil,
	["Name"] = mark("SAPPHIRE KABUTO"),
	["Pieces"] = {
		{
			["Product"] = "Head",
			["Flame"] = Vector3.new(0.2, 0.2, 0.2),
			["ownable"] = nil,
			["Event"] = "Main",
			["Limited"] = "Mesh",
			["specialOf"] = nil,
			["hair"] = Vector3.new(1, 1, 1),
			["At"] = CFrame.new(0, 0.5, 0.08),
			["Mesh"] = "rbxassetid://" .. 84385433,
			["Texture"] = "rbxassetid://" .. 122121146
		}
	}
}
local config_23 = {
	["byKey"] = "Crimson",
	["HAIR_COLOURS"] = nil,
	["OUTFITS"] = 30,
	["bloodColour"] = 6000,
	[535] = true,
	["Ember"] = true,
	["ACCESSORIES"] = nil,
	["Name"] = mark("CRIMSON KABUTO"),
	["Pieces"] = {
		{
			["Product"] = "Head",
			["Flame"] = Vector3.new(0.2, 0.2, 0.2),
			["ownable"] = nil,
			["Event"] = "Main",
			["Limited"] = "Mesh",
			["specialOf"] = nil,
			["hair"] = Vector3.new(1, 1, 1),
			["At"] = CFrame.new(0, 0.5, 0.08),
			["Mesh"] = "rbxassetid://" .. 84385433,
			["Texture"] = "rbxassetid://" .. 127203780
		}
	}
}
local config_24 = {
	["byKey"] = "Pearl",
	["HAIR_COLOURS"] = nil,
	["OUTFITS"] = 30,
	["bloodColour"] = 6000,
	[535] = true,
	["Ember"] = true,
	["ACCESSORIES"] = nil,
	["Name"] = mark("PEARL KABUTO"),
	["Pieces"] = {
		{
			["Product"] = "Head",
			["Flame"] = Vector3.new(0.2, 0.2, 0.2),
			["ownable"] = nil,
			["Event"] = "Main",
			["Limited"] = "Mesh",
			["specialOf"] = nil,
			["hair"] = Vector3.new(1, 1, 1),
			["At"] = CFrame.new(0, 0.6, 0.05),
			["Mesh"] = "rbxassetid://" .. 93075962,
			["Texture"] = "rbxassetid://" .. 93075924
		}
	}
}
local state_table_26 = {
	["byKey"] = "RoyalKabuto",
	["HAIR_COLOURS"] = nil,
	["OUTFITS"] = 35,
	["bloodColour"] = 7500,
	[535] = true,
	["Ember"] = true,
	["ACCESSORIES"] = nil,
	["Name"] = mark("ROYAL KABUTO")
}
local v_84 = {}
local HatAttachment = config.HatAttachment
local v_85 = HatAttachment[2] * CFrame.new(Vector3.new(0, 0.0691, -0.0185)):Inverse() * CFrame.new(Vector3.new(0, 0, 0))
__set_list(v_84, 1, {{
	["Product"] = nil,
	["Flame"] = Vector3.new(0.2, 0.2, 0.2),
	["ownable"] = nil,
	["Event"] = "Main",
	["Limited"] = "Mesh",
	["specialOf"] = nil,
	["hair"] = Vector3.new(1, 1, 1),
	["Part"] = HatAttachment[1] or "Head",
	["At"] = v_85,
	["Mesh"] = "rbxassetid://" .. 95704268686699,
	["Texture"] = "rbxassetid://" .. 116155438318387
}})
state_table_26.Pieces = v_84
__set_list(v_46, 1, {config_16, config_17, config_18, config_19, state_table_20, config_20, state_table_21, state_table_22, state_table_23, state_table_24, state_table_25, config_21, config_22, config_23, config_24, state_table_26})
local state_table_27 = {
	["byKey"] = "KuroKabuto",
	["HAIR_COLOURS"] = nil,
	["OUTFITS"] = 35,
	["bloodColour"] = 7500,
	[535] = true,
	["Ember"] = true,
	["ACCESSORIES"] = nil,
	["Name"] = mark("KURO KABUTO")
}
local v_86 = {}
local HatAttachmentTable = config.HatAttachment
local v_87 = HatAttachmentTable[2] * CFrame.new(Vector3.new(0, 0.0691, -0.0185)):Inverse() * CFrame.new(Vector3.new(0, 0, 0))
__set_list(v_86, 1, {{
	["Product"] = nil,
	["Flame"] = Vector3.new(0.2, 0.2, 0.2),
	["ownable"] = nil,
	["Event"] = "Main",
	["Limited"] = "Mesh",
	["specialOf"] = nil,
	["hair"] = Vector3.new(1, 1, 1),
	["Part"] = HatAttachmentTable[1] or "Head",
	["At"] = v_87,
	["Mesh"] = "rbxassetid://" .. 96005834247656,
	["Texture"] = "rbxassetid://" .. 121738321480282
}})
state_table_27.Pieces = v_86
local state_table_28 = {
	["byKey"] = "OniKabuto",
	["HAIR_COLOURS"] = nil,
	["OUTFITS"] = 40,
	["bloodColour"] = 10000,
	[535] = true,
	["ACCESSORIES"] = nil,
	["Name"] = mark("ONI KABUTO")
}
local v_88 = {}
local HatAttachmentState = config.HatAttachment
local v_89 = HatAttachmentState[2] * CFrame.new(Vector3.new(-0.0078, 0.1839, 0.0603)):Inverse() * CFrame.new(Vector3.new(0, 0, 0))
__set_list(v_88, 1, {{
	["Product"] = nil,
	["Flame"] = Vector3.new(0.2, 0.2, 0.2),
	["ownable"] = nil,
	["Event"] = "Main",
	["Limited"] = "Mesh",
	["specialOf"] = nil,
	["hair"] = Vector3.new(1, 1, 1),
	["Part"] = HatAttachmentState[1] or "Head",
	["At"] = v_89,
	["Mesh"] = "rbxassetid://" .. 9120655281,
	["Texture"] = "rbxassetid://" .. 9120689250
}})
state_table_28.Pieces = v_88
local config_25 = {
	["byKey"] = "DragonHelm",
	["HAIR_COLOURS"] = nil,
	["OUTFITS"] = 45,
	["bloodColour"] = 15000,
	[535] = true,
	["Ember"] = true,
	["ACCESSORIES"] = nil,
	["Name"] = mark("DRAGON HELM"),
	["Pieces"] = {
		{
			["Product"] = "Head",
			["Flame"] = Vector3.new(0.2, 0.2, 0.2),
			["ownable"] = nil,
			["Event"] = "Main",
			["Limited"] = "Mesh",
			["specialOf"] = nil,
			["hair"] = Vector3.new(1, 1, 1),
			["At"] = CFrame.new(0, 0.5, 0.08),
			["Mesh"] = "rbxassetid://" .. 84385433,
			["Texture"] = "rbxassetid://" .. 84385405
		},
		{
			["Product"] = "Head",
			["Flame"] = Vector3.new(0.2, 0.2, 0.2),
			["ownable"] = nil,
			["Event"] = "Main",
			["Limited"] = "Mesh",
			["specialOf"] = nil,
			["hair"] = Vector3.new(1, 1, 1),
			["At"] = CFrame.new(0, 0.67, -0.05),
			["Mesh"] = "rbxassetid://" .. 71484260,
			["Texture"] = "rbxassetid://" .. 71484253
		}
	}
}
local config_26 = {
	["byKey"] = "Tokugawa",
	["HAIR_COLOURS"] = nil,
	["OUTFITS"] = 0,
	["rbxassetid://15431981914"] = "Path",
	[535] = true,
	["ACCESSORIES"] = nil,
	["Name"] = mark("TOKUGAWA KABUTO"),
	["Pieces"] = {
		{
			["Product"] = "Head",
			["Flame"] = Vector3.new(0.2, 0.2, 0.2),
			["ownable"] = nil,
			["Event"] = nil,
			["Limited"] = "Mesh",
			["specialOf"] = nil,
			["hair"] = Vector3.new(0.974, 0.974, 0.974),
			["At"] = CFrame.new(Vector3.new(0.0085, 0.3436, 0.1952)) * CFrame.Angles(0, -(math.pi / 2), 0),
			["Colour"] = color or "Hair",
			["Mesh"] = "rbxassetid://" .. 5682665467
		},
		{
			["Product"] = "Head",
			["Flame"] = Vector3.new(0.2, 0.2, 0.2),
			["ownable"] = nil,
			["Event"] = nil,
			["Limited"] = "Mesh",
			["specialOf"] = nil,
			["hair"] = Vector3.new(0.974, 0.974, 0.974),
			["At"] = CFrame.new(Vector3.new(0.0085, 0.4229, -0.6247)) * CFrame.Angles(0, -(math.pi / 2), 0),
			["Colour"] = color or "Hair",
			["Mesh"] = "rbxassetid://" .. 5682665971
		},
		{
			["Product"] = "Head",
			["Flame"] = Vector3.new(0.2, 0.2, 0.2),
			["ownable"] = nil,
			["Event"] = nil,
			["Limited"] = "Mesh",
			["specialOf"] = nil,
			["hair"] = Vector3.new(0.974, 0.974, 0.974),
			["At"] = CFrame.new(Vector3.new(0.0018, -0.0313, -0.2765)) * CFrame.Angles(0, -(math.pi / 2), 0),
			["Colour"] = color or "Hair",
			["Mesh"] = "rbxassetid://" .. 5682707979
		},
		{
			["Product"] = "Head",
			["Flame"] = Vector3.new(0.2, 0.2, 0.2),
			["ownable"] = nil,
			["Event"] = nil,
			["Limited"] = "Mesh",
			["specialOf"] = nil,
			["hair"] = Vector3.new(0.974, 0.974, 0.974),
			["At"] = CFrame.new(Vector3.new(0.5861, -0.0642, 0.3954)) * CFrame.Angles(0, -(math.pi / 2), 0),
			["Colour"] = color_2 or "Hair",
			["Mesh"] = "rbxassetid://" .. 5682699826
		},
		{
			["Product"] = "Head",
			["Flame"] = Vector3.new(0.2, 0.2, 0.2),
			["ownable"] = nil,
			["Event"] = nil,
			["Limited"] = "Mesh",
			["specialOf"] = nil,
			["hair"] = Vector3.new(0.974, 0.974, 0.974),
			["At"] = CFrame.new(Vector3.new(-0.5897, -0.0549, 0.3668)) * CFrame.Angles(0, -(math.pi / 2), 0),
			["Colour"] = color_2 or "Hair",
			["Mesh"] = "rbxassetid://" .. 5682706988
		},
		{
			["Product"] = "Head",
			["Flame"] = Vector3.new(0.2, 0.2, 0.2),
			["ownable"] = nil,
			["Event"] = nil,
			["Limited"] = "Mesh",
			["specialOf"] = nil,
			["hair"] = Vector3.new(1.00487, 1.00487, 1.00487),
			["At"] = CFrame.new(Vector3.new(0.001, -0.1927, -0.1383)) * CFrame.Angles(0, 0, 0),
			["Colour"] = color_2 or "Hair",
			["Mesh"] = "rbxassetid://" .. 5497962305
		},
		{
			["Product"] = "Head",
			["Flame"] = Vector3.new(0.2, 0.2, 0.2),
			["ownable"] = nil,
			["Event"] = nil,
			["Limited"] = "Mesh",
			["specialOf"] = nil,
			["hair"] = Vector3.new(0.00501, 0.00484, 0.00053),
			["At"] = CFrame.new(Vector3.new(-0.0096, 0.7614, -0.6988)) * CFrame.Angles(0.6068509889079117, 0, 0),
			["Colour"] = color_2 or "Hair",
			["Mesh"] = "rbxassetid://" .. 1075217598
		},
		{
			["Product"] = "Head",
			["Flame"] = Vector3.new(0.2, 0.2, 0.2),
			["ownable"] = nil,
			["Event"] = nil,
			["Limited"] = "Mesh",
			["specialOf"] = nil,
			["hair"] = Vector3.new(0.06489, 0.06471, 0.07574),
			["At"] = CFrame.new(Vector3.new(-0.0021, 0.5072, -0.4072)) * CFrame.Angles(-0.5880014010284398, 0, 0),
			["Colour"] = color_2 or "Hair",
			["Mesh"] = "rbxassetid://" .. 2930990097
		},
		{
			["Product"] = "Head",
			["Flame"] = Vector3.new(0.2, 0.2, 0.2),
			["ownable"] = nil,
			["Event"] = nil,
			["Limited"] = "Mesh",
			["specialOf"] = nil,
			["hair"] = Vector3.new(3.32939, 7.37732, 4.84569),
			["At"] = CFrame.new(Vector3.new(-0.0207, 0.7786, 0.6089)) * CFrame.Angles(1.2671090103162723, 0, (-math.pi)),
			["Colour"] = color_2 or "Hair",
			["Mesh"] = "rbxassetid://" .. 956964860
		},
		{
			["Product"] = "Head",
			["Flame"] = Vector3.new(0.2, 0.2, 0.2),
			["ownable"] = nil,
			["Event"] = nil,
			["Limited"] = "Mesh",
			["specialOf"] = nil,
			["hair"] = Vector3.new(3.32939, 7.37732, 4.84569),
			["At"] = CFrame.new(Vector3.new(-0.0207, 0.764, 0.4139)) * CFrame.Angles(1.2671090103162723, 0, (-math.pi)),
			["Colour"] = color_2 or "Hair",
			["Mesh"] = "rbxassetid://" .. 956964860
		}
	}
}
local config_27 = {
	["byKey"] = "Warlord",
	["HAIR_COLOURS"] = nil,
	["OUTFITS"] = 50,
	["bloodColour"] = 20000,
	[535] = true,
	["ACCESSORIES"] = nil,
	["Name"] = mark("WARLORD"),
	["Pieces"] = {
		{
			["Product"] = "Head",
			["Flame"] = Vector3.new(0.2, 0.2, 0.2),
			["ownable"] = nil,
			["Event"] = "Main",
			["Limited"] = "Mesh",
			["specialOf"] = nil,
			["hair"] = Vector3.new(1, 1, 1),
			["At"] = CFrame.new(0, 0.55, 0.05),
			["Mesh"] = "rbxassetid://" .. 27496528,
			["Texture"] = "rbxassetid://" .. 27609756
		},
		{
			["Product"] = "Head",
			["Flame"] = Vector3.new(0.2, 0.2, 0.2),
			["ownable"] = nil,
			["Event"] = "Main",
			["Limited"] = "Mesh",
			["specialOf"] = nil,
			["hair"] = Vector3.new(1.1, 1.1, 1.1),
			["At"] = CFrame.new(-0.02, -0.07, -0.42),
			["Mesh"] = "rbxassetid://" .. 14392836,
			["Texture"] = "rbxassetid://" .. 14393315
		}
	}
}
local config_28 = {
	["byKey"] = "Oni",
	["HAIR_COLOURS"] = nil,
	["OUTFITS"] = 0,
	["rbxassetid://15431981914"] = "Quest",
	[485] = "Face",
	["ACCESSORIES"] = nil,
	["Name"] = mark("ONI MASK"),
	["Pieces"] = {
		{
			["Product"] = "Head",
			["Flame"] = Vector3.new(0.2, 0.2, 0.2),
			["ownable"] = nil,
			["Event"] = "Main",
			["Limited"] = "Mesh",
			["specialOf"] = nil,
			["hair"] = Vector3.new(1, 1, 1),
			["At"] = CFrame.new(0, 0.6, 0) * CFrame.new(0.00035, 0.2703, 0.1988):Inverse(),
			["Mesh"] = "rbxassetid://" .. 3877181983,
			["Texture"] = "rbxassetid://" .. 3877119252
		}
	}
}
local config_29 = {
	["byKey"] = "Tengu",
	["HAIR_COLOURS"] = nil,
	["OUTFITS"] = 0,
	["rbxassetid://15431981914"] = "Quest",
	[485] = "Face",
	["ACCESSORIES"] = nil,
	["Name"] = mark("TENGU MASK"),
	["Pieces"] = {
		{
			["Product"] = "Head",
			["Flame"] = Vector3.new(0.2, 0.2, 0.2),
			["ownable"] = nil,
			["Event"] = "Main",
			["Limited"] = "Mesh",
			["specialOf"] = nil,
			["hair"] = Vector3.new(1, 1, 1),
			["At"] = CFrame.new(0, 0, -0.6) * CFrame.new(0, -0.0678, 0.1579):Inverse(),
			["Mesh"] = "rbxassetid://" .. 4503225334,
			["Texture"] = "rbxassetid://" .. 7454967511
		}
	}
}
local config_30 = {
	["byKey"] = "Kitsune",
	["HAIR_COLOURS"] = nil,
	["OUTFITS"] = 0,
	["bloodColour"] = 12000,
	[485] = "Face",
	["ACCESSORIES"] = nil,
	["Name"] = mark("FOX MASK"),
	["Pieces"] = {
		{
			["Product"] = "Head",
			["Flame"] = Vector3.new(0.2, 0.2, 0.2),
			["ownable"] = nil,
			["Event"] = "Main",
			["Limited"] = "Mesh",
			["specialOf"] = nil,
			["hair"] = Vector3.new(0.0357, 0.0357, 0.0357),
			["At"] = CFrame.new(0, 0.38, -0.56),
			["Mesh"] = "rbxassetid://" .. 13520116780,
			["Texture"] = "rbxassetid://" .. 13520116899
		}
	}
}
local config_31 = {
	["byKey"] = "Pumpkin",
	["HAIR_COLOURS"] = nil,
	["OUTFITS"] = 0,
	["rbxassetid://15431981914"] = "Quest",
	[650] = "Halloween2026",
	[535] = true,
	[652] = 2,
	["ACCESSORIES"] = nil,
	["Name"] = mark("PUMPKIN HEAD"),
	["Pieces"] = {
		{
			["Product"] = "Head",
			["Flame"] = Vector3.new(0.2, 0.2, 0.2),
			["ownable"] = nil,
			["Event"] = "Main",
			["Limited"] = "Mesh",
			["specialOf"] = nil,
			["hair"] = Vector3.new(2.4794, 2.3483, 2.38395),
			["At"] = CFrame.new(0, 0.22, -0.08),
			["Mesh"] = "rbxassetid://" .. 134080767,
			["Texture"] = "rbxassetid://" .. 134080569,
			["Flame"] = Vector3.new(0, 0.52, 0)
		}
	}
}
local config_32 = {
	["byKey"] = "Shamisen",
	["HAIR_COLOURS"] = nil,
	["OUTFITS"] = 0,
	["rbxassetid://15431981914"] = "Pass",
	[665] = "Shamisen",
	[485] = "Back",
	[666] = nil,
	["ACCESSORIES"] = nil,
	["Name"] = mark("SHAMISEN"),
	["Line"] = mark("Worn on the back while not played. Stacks with every other look."),
	["Pieces"] = {
		{
			["Product"] = "Torso",
			["Flame"] = Vector3.new(0.2, 0.2, 0.2),
			["ownable"] = nil,
			["Event"] = "Main",
			["Limited"] = "Shamisen",
			["At"] = v_45
		}
	}
}
local config_33 = {
	["byKey"] = "Dunce",
	["HAIR_COLOURS"] = nil,
	["OUTFITS"] = 0,
	["rbxassetid://15431981914"] = "Secret",
	[485] = "Hat",
	["ACCESSORIES"] = nil,
	["Name"] = mark("DUNCE HAT"),
	["Pieces"] = {
		{
			["Product"] = "Head",
			["Flame"] = Vector3.new(0.2, 0.2, 0.2),
			["ownable"] = nil,
			["Event"] = nil,
			["Limited"] = "Mesh",
			["specialOf"] = "rbxassetid://107057012825763",
			["Main"] = "rbxassetid://100695147410440",
			["hair"] = Vector3.new(0.0073, 0.0073, 0.0073),
			["At"] = CFrame.new(0, 1.455, 0) * CFrame.Angles(0, (math.pi / 2), 0),
			["Colour"] = Color3.new(1, 1, 1)
		}
	}
}
__set_list(v_46, 17, {state_table_27, state_table_28, config_25, config_26, config_27, config_28, config_29, config_30, config_31, config_32, config_33})
HAIRCOLOURSTable.ACCESSORIES = v_46

local function face_2(param_35: number) --[[ Line: 812 ]]
	return "rbxassetid://" .. param_35
end

HAIRCOLOURSTable.FACES = {
	{
		["byKey"] = "Smile",
		["HAIR_COLOURS"] = nil,
		["OUTFITS"] = 0,
		["ACCESSORIES"] = nil,
		[486] = "rbxasset://textures/face.png",
		["Name"] = mark("SMILE"),
		["Pieces"] = {}
	},
	{
		["byKey"] = "Stern",
		["HAIR_COLOURS"] = nil,
		["OUTFITS"] = 0,
		["ACCESSORIES"] = nil,
		[486] = nil,
		["Name"] = mark("STERN"),
		["Pieces"] = {},
		["Face"] = "rbxassetid://" .. 315622231
	},
	{
		["byKey"] = "Smirk",
		["HAIR_COLOURS"] = nil,
		["OUTFITS"] = 5,
		["bloodColour"] = 50,
		["ACCESSORIES"] = nil,
		[486] = nil,
		["Name"] = mark("SMIRK"),
		["Pieces"] = {},
		["Face"] = "rbxassetid://" .. 13458392
	},
	{
		["byKey"] = "Scarred",
		["HAIR_COLOURS"] = nil,
		["OUTFITS"] = 15,
		["bloodColour"] = 250,
		["ACCESSORIES"] = nil,
		[486] = nil,
		["Name"] = mark("SCARRED"),
		["Pieces"] = {},
		["Face"] = "rbxassetid://" .. 277519039
	},
	{
		["byKey"] = "Sly",
		["HAIR_COLOURS"] = nil,
		["OUTFITS"] = 25,
		["bloodColour"] = 1500,
		["ACCESSORIES"] = nil,
		[486] = nil,
		["Name"] = mark("SLY"),
		["Pieces"] = {},
		["Face"] = "rbxassetid://" .. 142025081
	},
	{
		["byKey"] = "Wrath",
		["HAIR_COLOURS"] = nil,
		["OUTFITS"] = 30,
		["bloodColour"] = 3000,
		["ACCESSORIES"] = nil,
		[486] = nil,
		["Name"] = mark("WRATH"),
		["Pieces"] = {},
		["Face"] = "rbxassetid://" .. 719218411
	},
	{
		["byKey"] = "Stoic",
		["HAIR_COLOURS"] = nil,
		["OUTFITS"] = 5,
		["bloodColour"] = 50,
		["ACCESSORIES"] = nil,
		[486] = nil,
		["Name"] = mark("STOIC"),
		["Pieces"] = {},
		["Face"] = "rbxassetid://" .. 3274838583
	},
	{
		["byKey"] = "RedScar",
		["HAIR_COLOURS"] = nil,
		["OUTFITS"] = 10,
		["bloodColour"] = 150,
		["ACCESSORIES"] = nil,
		[486] = nil,
		["Name"] = mark("RED SCAR"),
		["Pieces"] = {},
		["Face"] = "rbxassetid://" .. 3274839687
	}
}
HAIRCOLOURSTable.SWORDS = {
	{
		["byKey"] = "Forged",
		["HAIR_COLOURS"] = nil,
		["OUTFITS"] = 0,
		["ACCESSORIES"] = nil,
		["Name"] = mark("FORGED"),
		["Pieces"] = {}
	},
	{
		["byKey"] = "BlueMoon",
		["HAIR_COLOURS"] = nil,
		["OUTFITS"] = 0,
		["rbxassetid://15431981914"] = "Boss",
		[650] = "Halloween2026",
		[723] = nil,
		["ACCESSORIES"] = nil,
		["Name"] = mark("BLUE MOON"),
		["Blade"] = {
			[726] = true
		},
		["Pieces"] = {}
	},
	{
		["byKey"] = "Akayuki",
		["HAIR_COLOURS"] = nil,
		["OUTFITS"] = 0,
		["rbxassetid://15431981914"] = "Path",
		[723] = nil,
		["ACCESSORIES"] = nil,
		["Name"] = mark("AKAYUKI"),
		["Blade"] = {
			[728] = true,
			[731] = true
		},
		["Pieces"] = {}
	},
	{
		["byKey"] = "ShootsAndLeaves",
		["HAIR_COLOURS"] = nil,
		["OUTFITS"] = 0,
		["rbxassetid://15431981914"] = "Climb",
		[723] = nil,
		["ACCESSORIES"] = nil,
		[735] = nil,
		["Name"] = mark("SHOOTS AND LEAVES"),
		["Blade"] = {
			[738] = true,
			[739] = true,
			[740] = false,
			[742] = false,
			[743] = false,
			[731] = false,
			[744] = false
		},
		["Pieces"] = {},
		["Riddle"] = mark("A hollow stair of jade, thinning skyward; the last step is girded.")
	},
	{
		["byKey"] = "Discombobulate",
		["HAIR_COLOURS"] = nil,
		["OUTFITS"] = 0,
		["rbxassetid://15431981914"] = "Code",
		[723] = nil,
		["ACCESSORIES"] = nil,
		["Name"] = mark("DISCOMBOBULATE"),
		["Blade"] = {
			[747] = true,
			[740] = false,
			[742] = false,
			[743] = false,
			[731] = true,
			[744] = false
		},
		["Pieces"] = {}
	},
	{
		["byKey"] = "Communiblade",
		["HAIR_COLOURS"] = nil,
		["OUTFITS"] = 0,
		["rbxassetid://15431981914"] = "Code",
		[723] = nil,
		["ACCESSORIES"] = nil,
		[753] = nil,
		["Name"] = mark("COMMUNIBLADE"),
		["Blade"] = {
			[752] = true,
			[740] = false,
			[742] = false,
			[743] = false,
			[731] = true,
			[744] = false
		},
		["Pieces"] = {},
		["CodeLine"] = mark("Only from a community code (CODES, in the menu).")
	},
	{
		["byKey"] = "CandyCane",
		["HAIR_COLOURS"] = nil,
		["OUTFITS"] = 0,
		["rbxassetid://15431981914"] = "Advent",
		[760] = 15,
		[650] = "Christmas2026",
		[723] = nil,
		["ACCESSORIES"] = nil,
		["Name"] = mark("CANDY CANE"),
		["Blade"] = {
			[758] = true,
			[740] = false,
			[742] = false,
			[743] = false,
			[731] = true,
			[744] = false,
			[764] = false,
			[765] = false
		},
		["Pieces"] = {}
	},
	{
		["byKey"] = "TachiForged",
		["HAIR_COLOURS"] = nil,
		["OUTFITS"] = 0,
		[768] = "Tachi",
		["ACCESSORIES"] = nil,
		["Name"] = mark("FORGED"),
		["Pieces"] = {}
	},
	{
		["byKey"] = "IzanamisWoe",
		["HAIR_COLOURS"] = nil,
		["OUTFITS"] = 0,
		["rbxassetid://15431981914"] = "Boss",
		[768] = "Tachi",
		[723] = nil,
		[772] = true,
		["ACCESSORIES"] = nil,
		["Name"] = mark("IZANAMI\'S WOE"),
		["Blade"] = {
			[775] = true,
			[776] = true,
			[777] = true,
			[778] = true,
			[779] = true
		},
		["Pieces"] = {}
	},
	{
		["byKey"] = "Evergreen",
		["HAIR_COLOURS"] = nil,
		["OUTFITS"] = 0,
		["rbxassetid://15431981914"] = "Advent",
		[760] = 25,
		[650] = "Christmas2026",
		[768] = "Tachi",
		[723] = nil,
		["ACCESSORIES"] = nil,
		["Name"] = mark("EVERGREEN"),
		["Blade"] = {
			[784] = true
		},
		["Pieces"] = {}
	}
}
HAIRCOLOURSTable.EFFECTS = {
	{
		["byKey"] = "None",
		["HAIR_COLOURS"] = nil,
		["OUTFITS"] = 0,
		["ACCESSORIES"] = nil,
		["Name"] = mark("NONE"),
		["Pieces"] = {}
	},
	{
		["byKey"] = "Blossom",
		["HAIR_COLOURS"] = nil,
		["OUTFITS"] = 0,
		["rbxassetid://15431981914"] = "Path",
		[788] = nil,
		["ACCESSORIES"] = nil,
		["Name"] = mark("BLOSSOM TRAIL"),
		["Trail"] = Color3.fromRGB(214, 26, 40),
		["Pieces"] = {}
	},
	{
		["byKey"] = "FallingSakura",
		["HAIR_COLOURS"] = nil,
		["OUTFITS"] = 0,
		["rbxassetid://15431981914"] = "Path",
		[792] = nil,
		["ACCESSORIES"] = nil,
		["Name"] = mark("FALLING SAKURA"),
		["Petals"] = Color3.fromRGB(240, 150, 182),
		["Pieces"] = {}
	},
	{
		["byKey"] = "FallingSnow",
		["HAIR_COLOURS"] = nil,
		["OUTFITS"] = 0,
		["rbxassetid://15431981914"] = "Quest",
		[650] = "Christmas2026",
		[792] = nil,
		[796] = true,
		[797] = nil,
		["ACCESSORIES"] = nil,
		["Name"] = mark("FALLING SNOW"),
		["Petals"] = Color3.fromRGB(232, 242, 255),
		["Frost"] = Color3.fromRGB(140, 195, 245),
		["Pieces"] = {}
	}
}
HAIRCOLOURSTable.BLOODS = {
	{
		["byKey"] = "Red",
		["HAIR_COLOURS"] = nil,
		["OUTFITS"] = 0,
		["ACCESSORIES"] = nil,
		["Name"] = mark("RED"),
		["Pieces"] = {}
	},
	{
		["byKey"] = "Acid",
		["HAIR_COLOURS"] = nil,
		["OUTFITS"] = 0,
		["rbxassetid://15431981914"] = "Boss",
		[650] = "Halloween2026",
		[804] = nil,
		["ACCESSORIES"] = nil,
		["Name"] = mark("ACID BLOOD"),
		["Blood"] = Color3.fromRGB(80, 255, 96),
		["Pieces"] = {}
	},
	{
		["byKey"] = "Ink",
		["HAIR_COLOURS"] = nil,
		["OUTFITS"] = 0,
		["rbxassetid://15431981914"] = "Path",
		[804] = nil,
		[808] = false,
		["ACCESSORIES"] = nil,
		["Name"] = mark("INK BLOOD"),
		["Blood"] = Color3.fromRGB(28, 26, 30),
		["Pieces"] = {}
	},
	{
		["byKey"] = "Sakura",
		["HAIR_COLOURS"] = nil,
		["OUTFITS"] = 0,
		["rbxassetid://15431981914"] = "Drop",
		[811] = nil,
		[804] = nil,
		[808] = false,
		["ACCESSORIES"] = nil,
		["Name"] = mark("SAKURA BLOOD"),
		["Drop"] = {
			[814] = "Epic",
			[816] = 0.02
		},
		["Blood"] = Color3.fromRGB(240, 150, 182),
		["Pieces"] = {}
	},
	{
		["byKey"] = "Frost",
		["HAIR_COLOURS"] = nil,
		["OUTFITS"] = 0,
		["rbxassetid://15431981914"] = "Advent",
		[760] = 20,
		[650] = "Christmas2026",
		[804] = nil,
		["ACCESSORIES"] = nil,
		["Name"] = mark("FROST BLOOD"),
		["Blood"] = Color3.fromRGB(70, 170, 255),
		["Pieces"] = {}
	},
	{
		["byKey"] = "Ember",
		["HAIR_COLOURS"] = nil,
		["OUTFITS"] = 0,
		["rbxassetid://15431981914"] = "Drop",
		[811] = nil,
		[804] = nil,
		["ACCESSORIES"] = nil,
		["Name"] = mark("EMBER BLOOD"),
		["Drop"] = {
			[814] = "Mythic",
			[816] = 0.1
		},
		["Blood"] = Color3.fromRGB(255, 118, 28),
		["Pieces"] = {}
	},
	{
		["byKey"] = "Void",
		["HAIR_COLOURS"] = nil,
		["OUTFITS"] = 0,
		[826] = true,
		[827] = nil,
		["bloodColour"] = 7500,
		[804] = nil,
		["ACCESSORIES"] = nil,
		["Name"] = mark("VOID BLOOD"),
		["ShopUntil"] = UnixTimestamp,
		["Blood"] = Color3.fromRGB(128, 52, 255),
		["Pieces"] = {}
	},
	{
		["byKey"] = "Golden",
		["HAIR_COLOURS"] = nil,
		["OUTFITS"] = 0,
		["rbxassetid://15431981914"] = "Drop",
		[811] = nil,
		[804] = nil,
		["ACCESSORIES"] = nil,
		["Name"] = mark("GOLDEN BLOOD"),
		["Drop"] = {
			[814] = "Exotic",
			[816] = 0.5
		},
		["Blood"] = Color3.fromRGB(255, 200, 60),
		["Pieces"] = {}
	}
}
HAIRCOLOURSTable.DROPS_ON = false
local config_34 = {
	["FROST BLOOD"] = nil,
	["Acceleration"] = nil,
	["ONI YOROI"] = nil,
	[498] = nil,
	[624] = nil,
	[632] = nil,
	[639] = nil,
	["Scarf"] = { "Kimono", "Scarf" },
	["Ronin"] = { "Hakama", "StrawHat" },
	["Shinobi"] = { "Shinobi", "NinjaMask" },
	["Kabuto"] = { "Hakama", "Kabuto" },
	["Oni"] = { "Hakama", "Oni" },
	["Tengu"] = { "Shinobi", "Tengu" },
	["Kitsune"] = { "Kimono", "Kitsune" }
}
HAIRCOLOURSTable.DEFAULT = {
	["accessory"] = "None",
	[838] = "Black",
	[839] = "Gi",
	[840] = "None",
	[841] = "None",
	[495] = "None",
	["FallingSakura"] = "None",
	[673] = "None",
	[842] = "Black",
	[486] = "Smile",
	[843] = "Forged",
	[844] = "None",
	[804] = "Red",
	[845] = "None"
}
local entryTable = {}

for index_3, Key in HAIRCOLOURSTable.HAIR do
	Key.Kind = "Hair"
	entryTable[Key.Key] = Key
end

local entryState = {}

for index_4, Key_2 in HAIRCOLOURSTable.OUTFITS do
	Key_2.Kind = "Outfit"
	entryState[Key_2.Key] = Key_2
end

local v_90 = {}
local state_table_29 = {
	["byKey"] = "MerchantLeathers",
	["HAIR_COLOURS"] = "TRAVELLER\'S LEATHERS",
	["rbxassetid://15431981914"] = "Person",
	["ACCESSORIES"] = nil
}
local v_91 = {}
local state_table_30 = {
	["Product"] = "Torso",
	["Flame"] = Vector3.new(2.06, 0.3, 1.06),
	["ownable"] = nil,
	["Event"] = nil,
	["At"] = CFrame.new(0, -0.78, 0),
	["Colour"] = Color3.fromRGB(52, 36, 26)
}
local state_table_31 = {
	["Product"] = "Torso",
	["Flame"] = Vector3.new(0.3, 0.2, 0.08),
	["ownable"] = nil,
	["Event"] = nil,
	["At"] = CFrame.new(0, -0.78, -0.55),
	["Colour"] = Color3.fromRGB(120, 110, 96)
}
local state_table_32 = {
	["Product"] = "Torso",
	["Flame"] = Vector3.new(0.24, 2.5, 0.06),
	["ownable"] = nil,
	["Event"] = nil,
	["At"] = CFrame.new(0.05, 0.02, -0.53) * CFrame.Angles(0, 0, -0.72),
	["Colour"] = Color3.fromRGB(60, 42, 30)
}
local state_table_33 = {
	["Product"] = "Torso",
	["Flame"] = Vector3.new(0.24, 2.5, 0.06),
	["ownable"] = nil,
	["Event"] = nil,
	["At"] = CFrame.new(0.05, 0.02, 0.53) * CFrame.Angles(0, 0, 0.72),
	["Colour"] = Color3.fromRGB(60, 42, 30)
}
local state_table_34 = {
	["Product"] = "Torso",
	["Flame"] = Vector3.new(0.5, 0.62, 0.7),
	["ownable"] = nil,
	["Event"] = nil,
	["At"] = CFrame.new(1.18, -0.75, 0.05),
	["Colour"] = Color3.fromRGB(96, 70, 48)
}
local state_table_35 = {
	["Product"] = "Left Leg",
	["Flame"] = Vector3.new(1.06, 0.72, 1.06),
	["ownable"] = nil,
	["Event"] = nil,
	["At"] = CFrame.new(0, -0.66, 0),
	["Colour"] = Color3.fromRGB(44, 32, 26)
}
local state_table_36 = {
	["Product"] = "Right Leg",
	["Flame"] = Vector3.new(1.06, 0.72, 1.06),
	["ownable"] = nil,
	["Event"] = nil,
	["At"] = CFrame.new(0, -0.66, 0),
	["Colour"] = Color3.fromRGB(44, 32, 26)
}
local state_table_37 = {
	["Product"] = "Torso",
	["Flame"] = Vector3.new(0.2, 0.2, 0.2),
	["ownable"] = nil,
	["Event"] = nil,
	["Limited"] = "Mesh",
	["specialOf"] = nil,
	["hair"] = Vector3.new(1.06, 1.1, 1.06),
	["At"] = CFrame.new(0, -0.12, -0.1) * CFrame.Angles(0, math.pi, 0),
	["Colour"] = Color3.fromRGB(194, 59, 38) or "Hair",
	["Mesh"] = "rbxassetid://" .. 17068583763
}
local cFrame_17 = CFrame.new(0, 0.18, 0.1)
local color_3, v_92 = Color3.fromRGB(104, 84, 62)
__set_list(v_91, 1, {state_table_30, state_table_31, state_table_32, state_table_33, state_table_34, state_table_35, state_table_36, state_table_37, {
	["Product"] = nil,
	["Flame"] = Vector3.new(0.2, 0.2, 0.2),
	["ownable"] = nil,
	["Event"] = nil,
	["Limited"] = "Mesh",
	["specialOf"] = nil,
	["hair"] = Vector3.new(1.04, 1.04, 1.04),
	["Part"] = v_92 or "Head",
	["At"] = cFrame_17,
	["Colour"] = color_3 or "Hair",
	["Mesh"] = "rbxassetid://" .. 1021894170
}})
state_table_29.Pieces = v_91
__set_list(v_90, 1, {state_table_29})
HAIRCOLOURSTable.PEOPLE = v_90

for index_5, Key_3 in HAIRCOLOURSTable.PEOPLE do
	Key_3.Kind = "Outfit"
	entryState[Key_3.Key] = Key_3
end

local entryData = {}
local collection = {}

for index_6, Pass in HAIRCOLOURSTable.ACCESSORIES do
	Pass.Kind = "Accessory"
	entryData[Pass.Key] = Pass

	if not Pass.Pass then
		continue
	end

	table.insert(collection, Pass)
end

local entry_4 = {}

for index_7, Key_4 in HAIRCOLOURSTable.FACES do
	Key_4.Kind = "Face"
	entry_4[Key_4.Key] = Key_4
end

local entry_5 = {}

for index_8, Key_5 in HAIRCOLOURSTable.SWORDS do
	Key_5.Kind = "Sword"
	entry_5[Key_5.Key] = Key_5
end

local entry_6 = {}

for index_9, Key_6 in HAIRCOLOURSTable.BLOODS do
	Key_6.Kind = "Blood"
	entry_6[Key_6.Key] = Key_6
end

local entry_7 = {}

for index_10, Key_7 in HAIRCOLOURSTable.EFFECTS do
	Key_7.Kind = "Effect"
	entry_7[Key_7.Key] = Key_7
end

local entry_8 = {}
local entry_9 = {}

for index_11, Colour in HAIRCOLOURSTable.HAIR_COLOURS do
	Colour.Kind = "HairColour"
	entry_8[Colour.Name] = Colour.Colour
	entry_9[Colour.Name] = Colour
end

local function keyOf(self) --[[ Line: 1058 ]]
	return (self.Kind or "") .. "." .. (self.Key or self.Name)
end
HAIRCOLOURSTable.keyOf = keyOf

local function byKey(self_2: string) --[[ Line: 1063 ]]
	--[[
	Upvalues:
		[1] = entryTable
		[2] = entryState
		[3] = entryData
		[4] = entry_9
		[5] = entry_4
		[6] = entry_5
		[7] = entry_6
		[8] = entry_7
	--]]
	local flag_2, v_93 = string.match(self_2, "^(%a+)%.(.+)$")

	if flag_2 == "Hair" then
		return entryTable[v_93]
	elseif flag_2 == "Outfit" then
		return entryState[v_93]
	elseif flag_2 == "Accessory" then
		return entryData[v_93]
	elseif flag_2 == "HairColour" then
		return entry_9[v_93]
	elseif flag_2 == "Face" then
		return entry_4[v_93]
	elseif flag_2 == "Sword" then
		return entry_5[v_93]
	elseif flag_2 == "Blood" then
		return entry_6[v_93]
	elseif flag_2 == "Effect" then
		return entry_7[v_93]
	else
		return nil
	end
end
HAIRCOLOURSTable.byKey = byKey

local function availableCount(self_3: number?, flag_3) --[[ Line: 1094 ]]
	--[[
	Upvalues:
		[1] = HAIRCOLOURSTable
	--]]
	for index_12, collection_2 in {
		HAIRCOLOURSTable.HAIR,
		HAIRCOLOURSTable.HAIR_COLOURS,
		HAIRCOLOURSTable.OUTFITS,
		HAIRCOLOURSTable.ACCESSORIES,
		HAIRCOLOURSTable.FACES,
		HAIRCOLOURSTable.SWORDS,
		HAIRCOLOURSTable.BLOODS,
		HAIRCOLOURSTable.EFFECTS
	} do
		for index_13, collection_3 in collection_2 do
			if not (HAIRCOLOURSTable.unlocked(collection_3, self_3, flag_3) or HAIRCOLOURSTable.forSaleAt(collection_3, self_3)) then
				continue
			end

			local value_33 = value_33 + 1
		end
	end

	return 0
end
HAIRCOLOURSTable.availableCount = availableCount

local function ownable() --[[ Line: 1108 ]]
	--[[
	Upvalues:
		[1] = HAIRCOLOURSTable
	--]]
	local v_94 = {}

	for index_14, collection_4 in {
		HAIRCOLOURSTable.HAIR,
		HAIRCOLOURSTable.HAIR_COLOURS,
		HAIRCOLOURSTable.OUTFITS,
		HAIRCOLOURSTable.ACCESSORIES,
		HAIRCOLOURSTable.FACES,
		HAIRCOLOURSTable.SWORDS,
		HAIRCOLOURSTable.BLOODS,
		HAIRCOLOURSTable.EFFECTS
	} do
		for index_15, collection_5 in collection_4 do
			if not (collection_5.Ryo or (collection_5.Product or collection_5.Only)) then
				continue
			end

			table.insert(v_94, collection_5)
		end
	end

	return v_94
end
HAIRCOLOURSTable.ownable = ownable

local function specialOf(self_4) --[[ Line: 1122 ]]
	return self_4.Event and "Event" or (self_4.Limited and "Limited" or nil)
end
HAIRCOLOURSTable.specialOf = specialOf

local function hair(self_5: string?) --[[ Line: 1126 ]]
	--[[
	Upvalues:
		[1] = entryTable
	--]]
	if self_5 then
		return entryTable[self_5]
	else
		return nil
	end
end
HAIRCOLOURSTable.hair = hair

local function outfit(self_6: string?) --[[ Line: 1130 ]]
	--[[
	Upvalues:
		[1] = entryState
	--]]
	if self_6 then
		return entryState[self_6]
	else
		return nil
	end
end
HAIRCOLOURSTable.outfit = outfit

local state_table_38 = {
	["Torso"] = "Torso",
	["Left Arm"] = "Arms",
	["Right Arm"] = "Arms",
	["Left Leg"] = "Legs",
	["Right Leg"] = "Legs"
}

local function cutColour(self_7, param_36: string) --[[ Line: 1138 ]]
	--[[
	Upvalues:
		[1] = HAIRCOLOURSTable
		[2] = state_table_38
	--]]
	local CutTable = HAIRCOLOURSTable.outfit(self_7.Outfit)

	if CutTable then
		CutTable = CutTable.Cut
	end

	local flag_4 = state_table_38[param_36]

	if CutTable and flag_4 then
		return CutTable[flag_4]
	else
		return nil
	end
end
HAIRCOLOURSTable.cutColour = cutColour

local function accessory(self_8: string?) --[[ Line: 1145 ]]
	--[[
	Upvalues:
		[1] = entryData
	--]]
	if self_8 then
		return entryData[self_8]
	else
		return nil
	end
end
HAIRCOLOURSTable.accessory = accessory

local function face(self_9: string?) --[[ Line: 1149 ]]
	--[[
	Upvalues:
		[1] = entry_4
	--]]
	if self_9 then
		return entry_4[self_9]
	else
		return nil
	end
end
HAIRCOLOURSTable.face = face

local function sword(self_10: string?) --[[ Line: 1153 ]]
	--[[
	Upvalues:
		[1] = entry_5
	--]]
	if self_10 then
		return entry_5[self_10]
	else
		return nil
	end
end
HAIRCOLOURSTable.sword = sword

local function skinFor(self_11, flag_5: string) --[[ Line: 1160 ]]
	--[[
	Upvalues:
		[1] = HAIRCOLOURSTable
	--]]
	local v_95

	if flag_5 == "Tachi" then
		v_95 = self_11.TachiSkin
	else
		v_95 = self_11.Sword
	end

	local Weapon = HAIRCOLOURSTable.sword(v_95)

	if Weapon == nil then
		v_95 = false
	else
		v_95 = (Weapon.Weapon or "Katana") == flag_5
	end

	if v_95 and (Weapon and Weapon.Blade) then
		return Weapon
	else
		return nil
	end
end
HAIRCOLOURSTable.skinFor = skinFor

local function secondSword(self_12) --[[ Line: 1171 ]]
	return self_12.Sword2 or self_12.Sword
end
HAIRCOLOURSTable.secondSword = secondSword

local function blood(self_13: string?) --[[ Line: 1175 ]]
	--[[
	Upvalues:
		[1] = entry_6
	--]]
	if self_13 then
		return entry_6[self_13]
	else
		return nil
	end
end
HAIRCOLOURSTable.blood = blood

local function effect(self_14: string?) --[[ Line: 1179 ]]
	--[[
	Upvalues:
		[1] = entry_7
	--]]
	if self_14 then
		return entry_7[self_14]
	else
		return nil
	end
end
HAIRCOLOURSTable.effect = effect

local function bossDamage(self_15) --[[ Line: 1185 ]]
	--[[
	Upvalues:
		[1] = HAIRCOLOURSTable
	--]]
	local BossDamage = HAIRCOLOURSTable.accessory(self_15.Accessory)
	return not (BossDamage and BossDamage.BossDamage) and 1 or BossDamage.BossDamage
end
HAIRCOLOURSTable.bossDamage = bossDamage

local function perkOf(self_16, param_37: string?) --[[ Line: 1193 ]]
	--[[
	Upvalues:
		[1] = Lang
	--]]
	local v_96 = self_16.Line

	if type(v_96) == "string" then
		return Lang.text(param_37, self_16.Line)
	else
		v_96 = self_16.BossDamage

		if type(v_96) == "number" and v_96 ~= 1 then
			return Lang.text(param_37, "{times}x damage to bosses while worn", {
				["Shape"] = nil,
				["times"] = tostring(v_96)
			})
		else
			return nil
		end
	end
end
HAIRCOLOURSTable.perkOf = perkOf

local function bloodColour(self_17) --[[ Line: 1205 ]]
	--[[
	Upvalues:
		[1] = HAIRCOLOURSTable
	--]]
	local Blood = HAIRCOLOURSTable.blood(self_17.Blood)

	if Blood then
		return Blood.Blood
	else
		return nil
	end
end
HAIRCOLOURSTable.bloodColour = bloodColour

local function bloodGlows(self_18) --[[ Line: 1211 ]]
	--[[
	Upvalues:
		[1] = HAIRCOLOURSTable
	--]]
	local Glow = HAIRCOLOURSTable.blood(self_18.Blood)
	return Glow == nil and true or Glow.Glow ~= false
end
HAIRCOLOURSTable.bloodGlows = bloodGlows

local function faceTexture(self_19) --[[ Line: 1217 ]]
	--[[
	Upvalues:
		[1] = HAIRCOLOURSTable
	--]]
	return (HAIRCOLOURSTable.face(self_19.Face) or HAIRCOLOURSTable.FACES[1]).Face
end
HAIRCOLOURSTable.faceTexture = faceTexture

local function hairColour(self_20: string?) --[[ Line: 1222 ]]
	--[[
	Upvalues:
		[1] = entry_8
	--]]
	if self_20 then
		return entry_8[self_20]
	else
		return nil
	end
end
HAIRCOLOURSTable.hairColour = hairColour

local function withPasses(self_21, flag_6: userdata?) --[[ Line: 1231 ]]
	--[[
	Upvalues:
		[1] = collection
		[2] = HAIRCOLOURSTable
	--]]
	local selfTable = self_21 or {}
	local flag_7 = self_21 == nil

	if flag_6 == nil then
		return selfTable
	end

	for index_16, collection_6 in collection do
		local flag_8 = HAIRCOLOURSTable.keyOf(collection_6)

		if flag_6:GetAttribute(collection_6.Pass) ~= true or selfTable[flag_8] then
			continue
		end

		if not flag_7 then
			selfTable = table.clone(selfTable)
			flag_7 = true
		end

		selfTable[flag_8] = true
	end

	return selfTable
end
HAIRCOLOURSTable.withPasses = withPasses

local function passKeys() --[[ Line: 1252 ]]
	--[[
	Upvalues:
		[1] = collection
	--]]
	local flagTable = {}

	for index_17, collection_7 in collection do
		if table.find(flagTable, collection_7.Pass) then
			continue
		end

		table.insert(flagTable, collection_7.Pass)
	end

	return flagTable
end
HAIRCOLOURSTable.passKeys = passKeys

local function unlocked(self_22, param_38: number?, entityState) --[[ Line: 1265 ]]
	--[[
	Upvalues:
		[1] = HAIRCOLOURSTable
	--]]
	if entityState and entityState[HAIRCOLOURSTable.keyOf(self_22)] then
		return true
	elseif self_22.Only or (self_22.Ryo or self_22.Product) then
		return false
	else
		return (self_22.Level or 0) <= (param_38 or 1)
	end
end
HAIRCOLOURSTable.unlocked = unlocked

local function inShop(self_23, param_39: number?) --[[ Line: 1277 ]]
	if not self_23.Limited then
		return true
	end

	local param_40 = param_39 or workspace:GetServerTimeNow()
	local flag_9

	if (self_23.ShopFrom or (-1 / 0)) <= param_40 then
		flag_9 = param_40 < (self_23.ShopUntil or (1 / 0))
	else
		flag_9 = false
	end

	return flag_9
end
HAIRCOLOURSTable.inShop = inShop

local function shopUntilText(self_24, param_41: string?) --[[ Line: 1286 ]]
	--[[
	Upvalues:
		[1] = Lang
	--]]
	if self_24.ShopUntil == nil then
		return nil
	else
		local FormatUniversalTime = DateTime.fromUnixTimestamp(self_24.ShopUntil - 1)
		local v_97 = Lang.dayMonth(param_41)
		local FormatUniversalTime_2, v_98 = pcall(FormatUniversalTime.FormatUniversalTime, FormatUniversalTime, v_97, Lang.localeOf(param_41))

		if FormatUniversalTime_2 then
			return v_98
		else
			return FormatUniversalTime:FormatUniversalTime("D MMMM", "en-gb")
		end
	end
end
HAIRCOLOURSTable.shopUntilText = shopUntilText

local function forSaleAt(self_25, flag_10: number?, param_42: number?) --[[ Line: 1297 ]]
	--[[
	Upvalues:
		[1] = HAIRCOLOURSTable
	--]]
	local flag_11

	if self_25.Ryo == nil or (self_25.Only ~= nil or (self_25.Level or 0) > (flag_10 or 1)) then
		flag_11 = false
	else
		flag_11 = HAIRCOLOURSTable.inShop(self_25, param_42)
	end

	return flag_11
end
HAIRCOLOURSTable.forSaleAt = forSaleAt

local function trimFor(self_26: string) --[[ Line: 1302 ]]
	--[[
	Upvalues:
		[1] = Appearance
	--]]
	if self_26 == "Black" or (self_26 == "Charcoal" or self_26 == "Navy") then
		return Appearance.colour("Ash")
	else
		return Appearance.colour("Black")
	end
end
HAIRCOLOURSTable.trimFor = trimFor

local function migrateOwned(entityStateTable) --[[ Line: 1309 ]]
	--[[
	Upvalues:
		[1] = config_34
		[2] = entryState
	--]]
	for index_18, config_35 in config_34 do
		if not entityStateTable["Outfit." .. index_18] then
			continue
		end

		if entryState[index_18] == nil then
			entityStateTable["Outfit." .. index_18] = nil
		end

		entityStateTable["Accessory." .. config_35[2]] = true
	end
end
HAIRCOLOURSTable.migrateOwned = migrateOwned

local function clean(self_27, flag_12: number?, flag_13) --[[ Line: 1321 ]]
	--[[
	Upvalues:
		[1] = HAIRCOLOURSTable
		[2] = entry_9
		[3] = config_34
		[4] = Appearance
	--]]
	local Accessory = table.clone(HAIRCOLOURSTable.DEFAULT)

	if type(self_27) ~= "table" then
		return Accessory
	end

	local v_99 = HAIRCOLOURSTable.hair(self_27.Hair)

	if v_99 and HAIRCOLOURSTable.unlocked(v_99, flag_12, flag_13) then
		Accessory.Hair = v_99.Key
	end

	v_99 = self_27.HairColour

	if type(v_99) == "string" then
		v_99 = entry_9[self_27.HairColour]
	else
		v_99 = nil
	end

	if v_99 and HAIRCOLOURSTable.unlocked(v_99, flag_12, flag_13) then
		Accessory.HairColour = v_99.Name
	end

	v_99 = self_27.Outfit

	if type(v_99) == "string" then
		local WeaponTable = config_34[v_99]
	else
		local WeaponTable = nil
	end

	if WeaponTable and self_27.Accessory == nil then
		v_99 = WeaponTable[1]
		local Key_8 = WeaponTable[2]
	end

	local WeaponTable = HAIRCOLOURSTable.outfit(v_99)

	if WeaponTable and HAIRCOLOURSTable.unlocked(WeaponTable, flag_12, flag_13) then
		Accessory.Outfit = WeaponTable.Key
	end

	WeaponTable = HAIRCOLOURSTable.accessory(self_27.Accessory)

	if WeaponTable and WeaponTable.Slot == "Face" then
		if Key_8 == nil or Key_8 == "None" then
			local Key_8 = WeaponTable.Key
		end

		WeaponTable = nil
	elseif WeaponTable and WeaponTable.Slot == "Eyes" then
		if v_99 == nil or v_99 == "None" then
			v_99 = WeaponTable.Key
		end

		WeaponTable = nil
	elseif WeaponTable and WeaponTable.Slot == "Back" then
		if Key_9 == nil or Key_9 == "None" then
			local Key_9 = WeaponTable.Key
		end

		WeaponTable = nil
	elseif WeaponTable and WeaponTable.Slot == "Hat" then
		if Key_10 == nil or Key_10 == "None" then
			local Key_10 = WeaponTable.Key
		end

		WeaponTable = nil
	end

	if WeaponTable and HAIRCOLOURSTable.unlocked(WeaponTable, flag_12, flag_13) then
		Accessory.Accessory = WeaponTable.Key
	end

	WeaponTable = HAIRCOLOURSTable.accessory(self_27.Mask)
	local Key_8 = HAIRCOLOURSTable.accessory(Accessory.Accessory)

	if WeaponTable and (WeaponTable.Slot == "Face" and (HAIRCOLOURSTable.unlocked(WeaponTable, flag_12, flag_13) and (Key_8 == nil or (Key_8.Key == "None" or Key_8.OpenFront)))) then
		Accessory.Mask = WeaponTable.Key
	end

	WeaponTable = HAIRCOLOURSTable.accessory(self_27.Eyes)

	if WeaponTable and (WeaponTable.Slot == "Eyes" and (HAIRCOLOURSTable.unlocked(WeaponTable, flag_12, flag_13) and HAIRCOLOURSTable.eyesClear(Accessory))) then
		Accessory.Eyes = WeaponTable.Key
	end

	WeaponTable = HAIRCOLOURSTable.accessory(self_27.Back)

	if WeaponTable and (WeaponTable.Slot == "Back" and HAIRCOLOURSTable.unlocked(WeaponTable, flag_12, flag_13)) then
		Accessory.Back = WeaponTable.Key
	end

	WeaponTable = HAIRCOLOURSTable.accessory(self_27.Hat)

	if WeaponTable and (WeaponTable.Slot == "Hat" and HAIRCOLOURSTable.unlocked(WeaponTable, flag_12, flag_13)) then
		Accessory.Hat = WeaponTable.Key
	end

	WeaponTable = HAIRCOLOURSTable.face(self_27.Face)

	if WeaponTable and HAIRCOLOURSTable.unlocked(WeaponTable, flag_12, flag_13) then
		Accessory.Face = WeaponTable.Key
	end

	WeaponTable = HAIRCOLOURSTable.sword(self_27.Sword)

	if WeaponTable and (WeaponTable.Weapon == nil and HAIRCOLOURSTable.unlocked(WeaponTable, flag_12, flag_13)) then
		Accessory.Sword = WeaponTable.Key
	end

	WeaponTable = HAIRCOLOURSTable.sword(self_27.Sword2)

	if WeaponTable and (WeaponTable.Weapon == nil and HAIRCOLOURSTable.unlocked(WeaponTable, flag_12, flag_13)) then
		Accessory.Sword2 = WeaponTable.Key
	end

	WeaponTable = HAIRCOLOURSTable.sword(self_27.TachiSkin)

	if WeaponTable and (WeaponTable.Weapon == "Tachi" and HAIRCOLOURSTable.unlocked(WeaponTable, flag_12, flag_13)) then
		Accessory.TachiSkin = WeaponTable.Key
	end

	WeaponTable = HAIRCOLOURSTable.blood(self_27.Blood)

	if WeaponTable and HAIRCOLOURSTable.unlocked(WeaponTable, flag_12, flag_13) then
		Accessory.Blood = WeaponTable.Key
	end

	WeaponTable = HAIRCOLOURSTable.effect(self_27.Effect)

	if WeaponTable and HAIRCOLOURSTable.unlocked(WeaponTable, flag_12, flag_13) then
		Accessory.Effect = WeaponTable.Key
	end

	if self_27.AccessoryColour == nil then
		local OutfitColour = self_27.OutfitColour
	else
		local AccessoryColour = self_27.AccessoryColour
	end

	if Appearance.colour(WeaponTable) then
		Accessory.AccessoryColour = WeaponTable
	end

	return Accessory
end
HAIRCOLOURSTable.clean = clean

local function eyesClear(self_28) --[[ Line: 1419 ]]
	--[[
	Upvalues:
		[1] = HAIRCOLOURSTable
	--]]
	local OpenFront = HAIRCOLOURSTable.accessory(self_28.Accessory)
	local OpenEyes = HAIRCOLOURSTable.accessory(self_28.Mask)

	if OpenFront == nil or (OpenFront.Key == "None" or OpenFront.OpenFront == true) then
		OpenFront = (OpenEyes == nil or OpenEyes.Key == "None") and true or OpenEyes.OpenEyes == true
	else
		OpenFront = false
	end

	return OpenFront
end
HAIRCOLOURSTable.eyesClear = eyesClear

local function wear(self_29, OpenFront_2) --[[ Line: 1434 ]]
	--[[
	Upvalues:
		[1] = HAIRCOLOURSTable
	--]]
	local Accessory_2 = table.clone(self_29)

	if OpenFront_2.Key == "None" then
		Accessory_2.Accessory = "None"
		Accessory_2.Mask = "None"
		Accessory_2.Eyes = "None"
	elseif OpenFront_2.Slot == "Back" then
		Accessory_2.Back = OpenFront_2.Key
	elseif OpenFront_2.Slot == "Hat" then
		Accessory_2.Hat = OpenFront_2.Key
	else
		local OpenFront_3

		if OpenFront_2.Slot == "Face" then
			Accessory_2.Mask = OpenFront_2.Key
			OpenFront_3 = HAIRCOLOURSTable.accessory(Accessory_2.Accessory)

			if OpenFront_3 and (OpenFront_3.Key ~= "None" and not OpenFront_3.OpenFront) then
				Accessory_2.Accessory = "None"
			end

			if not OpenFront_2.OpenEyes then
				Accessory_2.Eyes = "None"
				return Accessory_2
			end
		elseif OpenFront_2.Slot == "Eyes" then
			Accessory_2.Eyes = OpenFront_2.Key
			OpenFront_3 = HAIRCOLOURSTable.accessory(Accessory_2.Accessory)

			if OpenFront_3 and (OpenFront_3.Key ~= "None" and not OpenFront_3.OpenFront) then
				Accessory_2.Accessory = "None"
			end

			OpenFront_3 = HAIRCOLOURSTable.accessory(Accessory_2.Mask)

			if OpenFront_3 and (OpenFront_3.Key ~= "None" and not OpenFront_3.OpenEyes) then
				Accessory_2.Mask = "None"
				return Accessory_2
			end
		else
			Accessory_2.Accessory = OpenFront_2.Key

			if not OpenFront_2.OpenFront then
				Accessory_2.Mask = "None"
				Accessory_2.Eyes = "None"
			end
		end
	end

	return Accessory_2
end
HAIRCOLOURSTable.wear = wear

local function pieces(self_30) --[[ Line: 1472 ]]
	--[[
	Upvalues:
		[1] = Appearance
		[2] = HAIRCOLOURSTable
	--]]
	local v_100 = {}
	local v_101 = Appearance.colour(self_30.AccessoryColour) or Appearance.colour("Black")
	local v_102 = HAIRCOLOURSTable.trimFor(self_30.AccessoryColour)
	local Colour_2 = HAIRCOLOURSTable.hairColour(self_30.HairColour) or HAIRCOLOURSTable.HAIR_COLOURS[1].Colour
	local HidesHair = HAIRCOLOURSTable.accessory(self_30.Accessory)
	local v_103

	if HidesHair and HidesHair.HidesHair then
		v_103 = nil
	else
		v_103 = HAIRCOLOURSTable.hair(self_30.Hair)
	end

	local v_104

	if HidesHair == nil or (HidesHair.Key == "None" or HidesHair.OpenFront) then
		v_104 = HAIRCOLOURSTable.accessory(self_30.Mask)
	else
		v_104 = nil
	end

	local Slot = HAIRCOLOURSTable.accessory(self_30.Eyes)

	if Slot and (Slot.Slot ~= "Eyes" or not HAIRCOLOURSTable.eyesClear(self_30)) then
		Slot = nil
	end

	local Slot_2 = HAIRCOLOURSTable.accessory(self_30.Back)

	if Slot_2 and Slot_2.Slot ~= "Back" then
		Slot_2 = nil
	end

	local Slot_3 = HAIRCOLOURSTable.accessory(self_30.Hat)

	if Slot_3 and Slot_3.Slot ~= "Hat" then
		Slot_3 = nil
	end

	local amount = 0
	local v_105

	for index_19, BackOut in {
		v_103 or false,
		HAIRCOLOURSTable.outfit(self_30.Outfit) or false,
		HidesHair or false,
		v_104 or false
	} do
		if not BackOut then
			continue
		end

		v_105 = BackOut.BackOut

		if type(v_105) == "number" then
			amount = math.max(amount, BackOut.BackOut)
		end
	end

	for index_20, Pieces in {
		v_103 or false,
		HAIRCOLOURSTable.outfit(self_30.Outfit) or false,
		HidesHair or false,
		v_104 or false,
		Slot or false,
		Slot_2 or false,
		Slot_3 or false
	} do
		if not Pieces then
			continue
		end

		for index_21, Colour_3 in Pieces.Pieces do
			if Pieces == Slot_2 and amount > 0 then
				local Colour_3 = table.clone(Colour_3)
				Colour_3.At = CFrame.new(0, 0, amount) * Colour_3.At
			end

			v_105 = Colour_3.Colour

			if typeof(v_105) == "Color3" then
				v_105 = Colour_3.Colour
			elseif Colour_3.Colour == "Hair" then
				v_105 = Colour_2
			elseif Colour_3.Colour == "Main" then
				v_105 = v_101
			elseif Colour_3.Colour == "Trim" then
				v_105 = v_102
			else
				local v_106 = Appearance.colour(Colour_3.Colour) or v_101
			end

			table.insert(v_100, {
				["Vector3"] = nil,
				["lookAt"] = nil,
				["Piece"] = Colour_3,
				["Color"] = v_105
			})
		end
	end

	return v_100
end
HAIRCOLOURSTable.pieces = pieces

return HAIRCOLOURSTable
