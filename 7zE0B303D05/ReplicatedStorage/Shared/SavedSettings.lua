-- [[ game.ReplicatedStorage.Shared.SavedSettings ]]
-- Decompiled with x2125.xyz
local Parent = script.Parent
local GraphicsLevels = require(Parent.GraphicsLevels)
local PlayerNames = require(Parent.PlayerNames)
local Shamisen = require(Parent.Shamisen)
local SwordConfig = require(Parent.SwordConfig)
local RULESTable = {}

local function keysOf(collection) --[[ Line: 54 ]]
	local v_1 = {}

	for index, collection_2 in collection do
		table.insert(v_1, collection_2.Key)
	end

	return v_1
end

local config = {
	["Volume"] = {
		["boolean"] = "Number",
		["find"] = 0,
		["Colour"] = 1,
		["match"] = 0.01
	},
	["MusicVolume"] = {
		["boolean"] = "Number",
		["find"] = 0,
		["Colour"] = 1,
		["match"] = 0.01
	},
	["Sensitivity"] = {
		["boolean"] = "Number",
		["find"] = 0.3,
		["Colour"] = 2,
		["match"] = 0.01
	},
	["SensitivitySide"] = {
		["boolean"] = "Number",
		["find"] = 0.3,
		["Colour"] = 2,
		["match"] = 0.01
	},
	["SensitivityUp"] = {
		["boolean"] = "Number",
		["find"] = 0.3,
		["Colour"] = 2,
		["match"] = 0.01
	},
	["TouchSensitivity"] = {
		["boolean"] = "Number",
		["find"] = 0.3,
		["Colour"] = 2,
		["match"] = 0.01
	},
	["PadLookSensitivity"] = {
		["boolean"] = "Number",
		["find"] = 0.3,
		["Colour"] = 4,
		["match"] = 0.01
	},
	["PadBladeSensitivity"] = {
		["boolean"] = "Number",
		["find"] = 0.3,
		["Colour"] = 4,
		["match"] = 0.01
	},
	["DrawSensitivity"] = {
		["boolean"] = "Number",
		["find"] = 0.5,
		["Colour"] = 2,
		["match"] = 0.01
	},
	["BossMusic"] = {
		["boolean"] = "Boolean"
	},
	["AimDot"] = {
		["boolean"] = "Boolean"
	},
	["AimDotColour"] = {
		["boolean"] = "Colour",
		["SwordConfig"] = "Default"
	},
	["AimDotOutline"] = {
		["boolean"] = "Colour",
		["SwordConfig"] = "Off"
	},
	["Shake"] = {
		["boolean"] = "Boolean"
	},
	["SeeThroughBody"] = {
		["boolean"] = "Boolean"
	},
	["ImpactFrames"] = {
		["boolean"] = "Boolean"
	},
	["Blood"] = {
		["boolean"] = "Boolean"
	},
	["SkipNameRoll"] = {
		["boolean"] = "Boolean"
	},
	["LockTarget"] = {
		["boolean"] = "Choice",
		["Default"] = nil,
		["Options"] = SwordConfig.Camera.LockTargets
	},
	["PlayerNames"] = {
		["boolean"] = "Choice",
		["Default"] = nil,
		["Options"] = PlayerNames.STYLES
	},
	["DefaultDash"] = {
		["boolean"] = "Choice",
		["Default"] = nil,
		["Options"] = SwordConfig.Dash.Defaults
	},
	["PlayerPing"] = {
		["boolean"] = "Boolean"
	},
	["SpinWarnRarer"] = {
		["boolean"] = "Boolean"
	},
	["SpinWarnLegendary"] = {
		["boolean"] = "Boolean"
	},
	["SpinWarnExotic"] = {
		["boolean"] = "Boolean"
	}
}
local state_table = {
	["boolean"] = "Choice",
	["Default"] = nil
}
local v_2 = {}

for index_2, Key in Shamisen.TUNINGS do
	table.insert(v_2, Key.Key)
end

state_table.Options = v_2
config.ShamisenTuning = state_table
local stateTableState = {
	["boolean"] = "Choice",
	["Default"] = nil
}
local v_3 = {}

for index_3, Key_2 in Shamisen.SCALES do
	table.insert(v_3, Key_2.Key)
end

stateTableState.Options = v_3
config.ShamisenScale = stateTableState
config.ShamisenPluckKeys = {
	["boolean"] = "Boolean"
}
config.ShamisenToggleKeys = {
	["boolean"] = "Boolean"
}
config.ChatHidden = {
	["boolean"] = "Boolean"
}
config.ChatNameColours = {
	["boolean"] = "Choice",
	["Default"] = nil,
	["Options"] = PlayerNames.CHAT_COLOURS
}
config.ChatSize = {
	["boolean"] = "Number",
	["find"] = 0.7,
	["Colour"] = 1.5,
	["match"] = 0.05
}
config.ChatTextSize = {
	["boolean"] = "Number",
	["find"] = 0.7,
	["Colour"] = 1.5,
	["match"] = 0.05
}
config.TextSize = {
	["boolean"] = "Number",
	["find"] = 1,
	["Colour"] = 1.3,
	["match"] = 0.05
}
config.OthersShamisen = {
	["boolean"] = "Boolean"
}
config.DuelRequests = {
	["boolean"] = "Boolean"
}
config.Brightness = {
	["boolean"] = "Number",
	["find"] = 0.5,
	["Colour"] = 2,
	["match"] = 0.01
}
config.Graphics = {
	["boolean"] = "Choice",
	["Default"] = nil,
	["Options"] = GraphicsLevels.LEVELS
}
config.Shadows = {
	["boolean"] = "Choice",
	["Default"] = nil,
	["Options"] = GraphicsLevels.SHADOWS
}
config.RenderDistance = {
	["boolean"] = "Number",
	["find"] = 250,
	["Colour"] = 1300,
	["match"] = 10
}
config.SceneryShadows = {
	["boolean"] = "Number",
	["find"] = 0,
	["Colour"] = nil,
	["match"] = 25,
	["Max"] = GraphicsLevels.SCENERY_SHADOWS_ALL
}
config.Weather = {
	["boolean"] = "Number",
	["find"] = 0,
	["Colour"] = 1,
	["match"] = 0.05
}
RULESTable.RULES = config

local function value(self, value_2) --[[ Line: 118 ]]
	--[[
	Upvalues:
		[1] = RULESTable
	--]]
	local Options

	if type(self) == "string" then
		Options = RULESTable.RULES[self]
	else
		Options = nil
	end

	if Options == nil then
		return nil
	elseif Options.Kind == "Boolean" then
		if type(value_2) == "boolean" then
			return value_2
		else
			return nil
		end
	elseif Options.Kind == "Choice" then
		if type(value_2) == "string" and table.find(Options.Options, value_2) then
			return value_2
		else
			return nil
		end
	elseif Options.Kind == "Colour" then
		if value_2 == Options.Off then
			return value_2
		elseif type(value_2) == "string" and string.match(value_2, "^%x%x%x%x%x%x$") then
			return string.upper(value_2)
		else
			return nil
		end
	else
		if Options.Kind ~= "Number" then
			return nil
		end

		if type(value_2) ~= "number" or (value_2 ~= value_2 or (value_2 == (1 / 0) or value_2 == (-1 / 0))) then
			return nil
		end

		local Min = Options.Min
		local Max = Options.Max
		local Step = Options.Step

		if value_2 < Min - 1e-6 or Max + 1e-6 < value_2 then
			return nil
		end

		Options = value_2 / Step + 0.5
		local value_3 = math.floor(Options) * Step * 1000 + 0.5
		local v_4 = math.floor(value_3) / 1000
		return math.clamp(v_4, Min, Max)
	end
end
RULESTable.value = value

local function clean(entityState) --[[ Line: 145 ]]
	--[[
	Upvalues:
		[1] = RULESTable
	--]]
	local v_5 = {}

	if type(entityState) ~= "table" then
		return v_5
	end

	for index_4 in RULESTable.RULES do
		local flag = RULESTable.value(index_4, entityState[index_4])

		if flag == nil then
			continue
		end

		v_5[index_4] = flag
	end

	return v_5
end
RULESTable.clean = clean

local function colourOf(self_2) --[[ Line: 159 ]]
	if type(self_2) == "string" and string.match(self_2, "^%x%x%x%x%x%x$") then
		return Color3.fromHex(self_2)
	else
		return nil
	end
end
RULESTable.colourOf = colourOf

local function hexOf(self_3: userdata) --[[ Line: 166 ]]
	return string.upper(self_3:ToHex())
end
RULESTable.hexOf = hexOf

return RULESTable
