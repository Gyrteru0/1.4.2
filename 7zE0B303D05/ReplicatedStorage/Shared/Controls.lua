-- [[ game.ReplicatedStorage.Shared.Controls ]]
-- Decompiled with x2125.xyz
local mark = require(script.Parent.Lang).mark
local config = {
	["Actions"] = {
		{
			["label"] = "Equip",
			["type"] = "E",
			["Default"] = nil,
			["Text"] = mark("Take hold of the sword, or sheathe it.")
		},
		{
			["label"] = "Unequip",
			["type"] = "Z",
			["Default"] = nil,
			["Text"] = mark("Unequip the sword (sheathes it first).")
		},
		{
			["label"] = "Draw",
			["type"] = "MouseButton1",
			["Default"] = nil,
			["Text"] = mark("Hold, swipe to draw. Blade out: thrust.")
		},
		{
			["label"] = "CalmDraw",
			["type"] = "X",
			["Default"] = nil,
			["Text"] = mark("Draw with no poise cost.")
		},
		{
			["label"] = "Wipe",
			["type"] = "R",
			["Default"] = nil,
			["Text"] = mark("Wipe the blood off your blade.")
		},
		{
			["label"] = "HipSwap",
			["type"] = "K",
			["Default"] = nil,
			["Text"] = mark("Hip swap, or swap sword hand one-handed.")
		},
		{
			["label"] = "Lock",
			["type"] = "Q",
			["Default"] = nil,
			["Text"] = mark("Lock on to who you\'re looking at, or off.")
		},
		{
			["label"] = "NextTarget",
			["type"] = "MouseButton2",
			["Default"] = nil,
			["Text"] = mark("Cycle lock on target.")
		},
		{
			["label"] = "Kick",
			["type"] = "F",
			["Default"] = nil,
			["Text"] = mark("Kick: knock back, send limbs flying.")
		},
		{
			["label"] = "Dash",
			["type"] = "LeftShift",
			["Default"] = nil,
			["Text"] = mark("Dash.")
		},
		{
			["label"] = "Jump",
			["type"] = "Space",
			["Default"] = nil,
			["Text"] = mark("Jump.")
		},
		{
			["label"] = "FrontView",
			["type"] = "L",
			["Default"] = nil,
			["Text"] = mark("Front view: watch your own draws.")
		},
		{
			["label"] = "Challenge",
			["type"] = "G",
			["Default"] = nil,
			["Text"] = mark("Bow. Locked on to each other: both bow, a 1v1.")
		},
		{
			["label"] = "Board",
			["type"] = "Tab",
			["Default"] = nil,
			["Text"] = mark("Leaderboard.")
		},
		{
			["label"] = "Menu",
			["type"] = "M",
			["Default"] = nil,
			["Text"] = mark("This menu.")
		},
		{
			["label"] = "SkipTutorial",
			["type"] = "P",
			["Default"] = nil,
			["Text"] = mark("In the dojo: skip to the arena.")
		},
		{
			["label"] = "HideUI",
			["type"] = "H",
			["Default"] = nil,
			["Text"] = mark("Hide the UI for clean shots. Again: show it.")
		},
		{
			["label"] = "Shamisen",
			["type"] = "J",
			["Default"] = nil,
			["Text"] = mark("Shamisen: take it out or put it away.")
		},
		{
			["label"] = "FreeCam",
			["type"] = "B",
			["Default"] = nil,
			["Text"] = mark("Free cam: fly the camera for clean shots. Again: back.")
		},
		{
			["label"] = "CameraSwitch",
			["type"] = "U",
			["Default"] = nil,
			["Text"] = mark("Next custom camera view.")
		}
	},
	["ShamisenKeys"] = {
		{
			["label"] = "Position1",
			["type"] = "Q",
			["Default"] = ""
		},
		{
			["label"] = "Position2",
			["type"] = "W",
			["Default"] = ""
		},
		{
			["label"] = "Position3",
			["type"] = "E",
			["Default"] = ""
		},
		{
			["label"] = "Position4",
			["type"] = "A",
			["Default"] = ""
		},
		{
			["label"] = "Position5",
			["type"] = "S",
			["Default"] = ""
		},
		{
			["label"] = "Position6",
			["type"] = "D",
			["Default"] = ""
		},
		{
			["label"] = "Position7",
			["type"] = "Z",
			["Default"] = ""
		},
		{
			["label"] = "Position8",
			["type"] = "X",
			["Default"] = ""
		},
		{
			["label"] = "Position9",
			["type"] = "C",
			["Default"] = ""
		},
		{
			["label"] = "Octave",
			["type"] = "LeftShift",
			["Default"] = ""
		},
		{
			["label"] = "Sustain",
			["type"] = "LeftControl",
			["Default"] = ""
		},
		{
			["label"] = "Pluck1",
			["type"] = "P",
			["Default"] = ""
		},
		{
			["label"] = "Pluck2",
			["type"] = "O",
			["Default"] = ""
		},
		{
			["label"] = "Pluck3",
			["type"] = "I",
			["Default"] = ""
		}
	},
	["WhilePlaying"] = {
		["Cycle lock on target."] = true,
		["Draw with no poise cost."] = true,
		["Draw"] = true,
		["Q"] = true
	}
}
local entry = {}

for index, Key in config.Actions do
	entry[Key.Key] = Key
end

local collection = {}

for index_2, Key_2 in config.ShamisenKeys do
	entry[Key_2.Key] = Key_2
	collection[Key_2.Key] = true
end

local state_table = {
	["MouseButton1"] = mark("left click"),
	["MouseButton2"] = mark("right click"),
	["MouseButton3"] = mark("middle click"),
	["LeftShift"] = "SHIFT",
	["RightShift"] = mark("RIGHT SHIFT"),
	["Space"] = "SPACE",
	["LeftControl"] = "CTRL",
	["RightControl"] = mark("RIGHT CTRL"),
	["LeftAlt"] = "ALT",
	["RightAlt"] = mark("RIGHT ALT"),
	["Tab"] = "TAB",
	["CapsLock"] = "CAPS LOCK",
	["Backquote"] = "`",
	["Insert"] = "INSERT",
	["Delete"] = "DELETE",
	["Home"] = "HOME",
	["End"] = "END",
	["PageUp"] = "PAGE UP",
	["PageDown"] = "PAGE DOWN",
	["KeypadZero"] = "NUM 0",
	["KeypadOne"] = "NUM 1",
	["KeypadTwo"] = "NUM 2",
	["KeypadThree"] = "NUM 3",
	["KeypadFour"] = "NUM 4",
	["KeypadFive"] = "NUM 5",
	["KeypadSix"] = "NUM 6",
	["KeypadSeven"] = "NUM 7",
	["KeypadEight"] = "NUM 8",
	["KeypadNine"] = "NUM 9",
	["LeftBracket"] = "[",
	["RightBracket"] = "]",
	["Semicolon"] = ";",
	["Quote"] = "\'",
	["Comma"] = ",",
	["Period"] = ".",
	["Minus"] = "-",
	["Equals"] = "=",
	["BackSlash"] = "\\",
	["Zero"] = "0",
	["One"] = "1",
	["Two"] = "2",
	["Three"] = "3",
	["Four"] = "4",
	["Five"] = "5",
	["Six"] = "6",
	["Seven"] = "7",
	["Eight"] = "8",
	["Nine"] = "9"
}
config.Allowed = {}

for index_3 = 65, 90 do
	local flag = string.char(index_3)

	if flag == "W" or (flag == "A" or (flag == "S" or flag == "D")) then
		continue
	end

	config.Allowed[flag] = true
end

for index_4 in state_table do
	config.Allowed[index_4] = true
end

config.ShamisenAllowed = {}

for index_5 in config.Allowed do
	if string.sub(index_5, 1, 11) == "MouseButton" then
		continue
	end

	config.ShamisenAllowed[index_5] = true
end

for index_6, entry_2 in {
	"W",
	"A",
	"S",
	"D"
} do
	config.ShamisenAllowed[entry_2] = true
end

config.PadActions = {
	"Equip",
	"Unequip",
	"Draw",
	"CalmDraw",
	"Wipe",
	"HipSwap",
	"Lock",
	"NextTarget",
	"Kick",
	"Dash",
	"FrontView",
	"Challenge",
	"Board",
	"Menu",
	"Chat",
	"SkipTutorial",
	"HideUI",
	"CameraSwitch"
}
config.PadDefaults = {
	["Key"] = "ButtonX",
	["reservedBy"] = "ButtonR2",
	["ShamisenAllowed"] = "ButtonL2",
	["bindings"] = "ButtonB",
	["Least"] = "DPadDown",
	["TouchButtons"] = "ButtonL1",
	["Step"] = "ButtonR1",
	["Sizes"] = "DPadUp",
	["Y"] = "ButtonL3",
	["mark"] = "ButtonY",
	["Take hold of the sword, or sheathe it."] = "DPadLeft",
	["Draw"] = "ButtonR3",
	["Draw with no poise cost."] = "ButtonSelect",
	["Chat"] = "DPadRight"
}
config.PadSkip = "ButtonY"
config.PadAllowed = {
	["ButtonX"] = true,
	["ButtonY"] = true,
	["ButtonB"] = true,
	["ButtonL1"] = true,
	["ButtonR1"] = true,
	["ButtonL2"] = true,
	["ButtonR2"] = true,
	["ButtonL3"] = true,
	["ButtonR3"] = true,
	["DPadUp"] = true,
	["DPadDown"] = true,
	["DPadLeft"] = true,
	["DPadRight"] = true,
	["ButtonSelect"] = true
}
config.PadOrder = {
	"ButtonX",
	"ButtonY",
	"ButtonB",
	"ButtonL1",
	"ButtonR1",
	"ButtonL2",
	"ButtonR2",
	"ButtonL3",
	"ButtonR3",
	"DPadUp",
	"DPadDown",
	"DPadLeft",
	"DPadRight",
	"ButtonSelect"
}
local capturedVar_u_1 = {}
local entryTable = {}

for index_7, entry_3 in config.PadActions do
	local stateTableState = {
		["label"] = nil,
		["type"] = nil,
		["Default"] = "",
		["Key"] = "Pad" .. entry_3,
		["Default"] = config.PadDefaults[entry_3] or ""
	}
	table.insert(capturedVar_u_1, stateTableState)
	entryTable["Pad" .. entry_3] = true
end

local function padKey(self: string) --[[ Line: 295 ]]
	return "Pad" .. self
end
config.padKey = padKey

local function isPadKey(self_2: string) --[[ Line: 300 ]]
	--[[
	Upvalues:
		[1] = entryTable
	--]]
	return entryTable[self_2] == true
end
config.isPadKey = isPadKey

local stateTableData = {
	["Thumbstick1"] = "A",
	["ButtonB"] = "B",
	["ButtonX"] = "X",
	["ButtonY"] = "Y",
	["ButtonL1"] = "LB",
	["ButtonR1"] = "RB",
	["ButtonL2"] = "LT",
	["ButtonR2"] = "RT",
	["ButtonL3"] = "LS",
	["ButtonR3"] = "RS",
	["DPadUp"] = "D-PAD UP",
	["DPadDown"] = "D-PAD DOWN",
	["DPadLeft"] = "D-PAD LEFT",
	["DPadRight"] = "D-PAD RIGHT",
	["ButtonSelect"] = "VIEW",
	["R3"] = nil,
	["TOUCH PAD"] = nil,
	["Thumbstick1"] = mark("LEFT STICK"),
	["Thumbstick2"] = mark("RIGHT STICK")
}
local stateTableTable = {
	["Thumbstick1"] = "CROSS",
	["ButtonB"] = "CIRCLE",
	["ButtonX"] = "SQUARE",
	["ButtonY"] = "TRIANGLE",
	["ButtonL1"] = "L1",
	["ButtonR1"] = "R1",
	["ButtonL2"] = "L2",
	["ButtonR2"] = "R2",
	["ButtonL3"] = "L3",
	["ButtonR3"] = "R3",
	["ButtonSelect"] = "TOUCH PAD"
}

local function padLabel(self_3: string, param: boolean?) --[[ Line: 319 ]]
	--[[
	Upvalues:
		[1] = stateTableTable
		[2] = stateTableData
	--]]
	return param and stateTableTable[self_3] or (stateTableData[self_3] or self_3)
end
config.padLabel = padLabel

local function action(self_4: string) --[[ Line: 323 ]]
	--[[
	Upvalues:
		[1] = entry
	--]]
	return entry[self_4]
end
config.action = action

local function isShamisenKey(self_5: string) --[[ Line: 328 ]]
	--[[
	Upvalues:
		[1] = collection
	--]]
	return collection[self_5] == true
end
config.isShamisenKey = isShamisenKey

local function label(self_6: string) --[[ Line: 333 ]]
	--[[
	Upvalues:
		[1] = state_table
	--]]
	return state_table[self_6] or self_6
end
config.label = label

local function cleanGroup(collection_2, entityState, entityStateTable, entityStateState, param_2) --[[ Line: 339 ]]
	local entryState = {}

	for index_8, collection_3 in collection_2 do
		local flag_2 = entityState[collection_3.Key]

		if type(flag_2) ~= "string" or (not entityStateTable[flag_2] or (flag_2 == collection_3.Default or (entryState[flag_2] or entityStateState[flag_2]))) then
			continue
		end

		param_2[collection_3.Key] = flag_2
		entryState[flag_2] = true
	end
end

local function bindGroup(collection_4, entityStateData, param_3, entityState_2, collection_5) --[[ Line: 359 ]]
	local entryData = table.clone(param_3)

	for index_9, collection_6 in collection_4 do
		local flag_3 = entityStateData[collection_6.Key]

		if not flag_3 then
			continue
		end

		entityState_2[collection_6.Key] = flag_3
		entryData[flag_3] = true
	end

	for index_10, collection_7 in collection_4 do
		if entityState_2[collection_7.Key] ~= nil then
			continue
		end

		entityState_2[collection_7.Key] = entryData[collection_7.Default] and "" or collection_7.Default
		entryData[collection_7.Default] = true
	end

	if collection_5 then
		for index_11, collection_8 in collection_4 do
			if entityState_2[collection_8.Key] ~= "" or collection_8.Default == "" then
				continue
			end

			for index_12, collection_9 in collection_5 do
				if entryData[collection_9] then
					continue
				end

				entityState_2[collection_8.Key] = collection_9
				entryData[collection_9] = true
				break
			end
		end
	end
end

local function reservedBy(entityState_3) --[[ Line: 390 ]]
	--[[
	Upvalues:
		[1] = config
	--]]
	local v_2 = {}

	for index_13 in config.WhilePlaying do
		local flag_4 = entityState_3[index_13]

		if not flag_4 or flag_4 == "" then
			continue
		end

		v_2[flag_4] = true
	end

	return v_2
end

local function clean(self_7) --[[ Line: 404 ]]
	--[[
	Upvalues:
		[1] = cleanGroup
		[2] = config
		[3] = bindGroup
		[4] = reservedBy
		[5] = capturedVar_u_1
	--]]
	local v_3 = {}

	if type(self_7) ~= "table" then
		return v_3
	end

	cleanGroup(config.Actions, self_7, config.Allowed, {}, v_3)
	local v_4 = {}
	bindGroup(config.Actions, v_3, {}, v_4)
	cleanGroup(config.ShamisenKeys, self_7, config.ShamisenAllowed, reservedBy(v_4), v_3)
	cleanGroup(capturedVar_u_1, self_7, config.PadAllowed, {}, v_3)
	return v_3
end
config.clean = clean

local function bindings(self_8) --[[ Line: 421 ]]
	--[[
	Upvalues:
		[1] = config
		[2] = bindGroup
		[3] = reservedBy
		[4] = capturedVar_u_1
	--]]
	local v_5 = config.clean(self_8)
	local v_6 = {}
	bindGroup(config.Actions, v_5, {}, v_6)
	bindGroup(config.ShamisenKeys, v_5, reservedBy(v_6), v_6)
	bindGroup(capturedVar_u_1, v_5, {}, v_6, config.PadOrder)
	return v_6
end
config.bindings = bindings

local function canSet(self_9: string, flag_5: string, entityState_4) --[[ Line: 435 ]]
	--[[
	Upvalues:
		[1] = entryTable
		[2] = config
		[3] = entry
		[4] = collection
	--]]
	if entryTable[self_9] then
		return config.PadAllowed[flag_5] == true
	elseif entry[self_9] == nil then
		return false
	else
		if collection[self_9] then
			if not config.ShamisenAllowed[flag_5] then
				return false
			end

			for index_14 in config.WhilePlaying do
				if entityState_4[index_14] ~= flag_5 then
					continue
				end

				return false
			end
		else
			if not config.Allowed[flag_5] then
				return false
			end

			if config.WhilePlaying[self_9] then
				for index_15 in collection do
					if entityState_4[index_15] ~= flag_5 then
						continue
					end

					return false
				end
			end
		end

		return true
	end
end
config.canSet = canSet

config.TouchButtons = {
	"DASH",
	"SHEATH",
	"KICK",
	"SECOND",
	"DUEL",
	"LOCK",
	"WIPE",
	"SWAP",
	"CHAT"
}
config.TouchGrid = Vector2.new(8, 5)
local v_7 = {
	[322] = 0.75,
	[324] = 1.75,
	[326] = 0.05,
	[328] = nil,
	["Buttons"] = {
		[313] = nil,
		[316] = nil,
		["LOCK"] = {
			[322] = 0.75,
			[324] = 1.5
		},
		["CHAT"] = {
			[322] = 1,
			[324] = 1.5
		}
	}
}
config.TouchSizes = v_7

local function touchSizeRange(self_10: string) --[[ Line: 486 ]]
	--[[
	Upvalues:
		[1] = config
	--]]
	local Least = config.TouchSizes.Buttons[self_10]

	if Least then
		return Least.Least, Least.Most
	else
		return config.TouchSizes.Least, config.TouchSizes.Most
	end
end
config.touchSizeRange = touchSizeRange

local function touchSize(self_11: string, value) --[[ Line: 497 ]]
	--[[
	Upvalues:
		[1] = config
	--]]
	if table.find(config.TouchButtons, self_11) == nil then
		return 1
	end

	if type(value) ~= "number" or (value ~= value or math.abs(value) == (1 / 0)) then
		return 1
	end

	local value_2, value_4 = config.touchSizeRange(self_11)
	local Step = config.TouchSizes.Step
	local value_3 = math.clamp(value, value_2, value_4) / Step + 0.5
	value_4 = math.floor(value_3) * Step * 100 + 0.5
	return math.floor(value_4) / 100
end
config.touchSize = touchSize

local function cleanTouch(entityState_5) --[[ Line: 516 ]]
	--[[
	Upvalues:
		[1] = config
	--]]
	local v_8 = {}

	if type(entityState_5) ~= "table" then
		return v_8
	end

	local Sizes = entityState_5.Sizes
	local flag_6

	if type(Sizes) == "table" then
		for index_16, entry_4 in config.TouchButtons do
			flag_6 = config.touchSize(entry_4, entityState_5.Sizes[entry_4])

			if flag_6 == 1 then
				continue
			end

			local Sizes_2 = Sizes or {}
			Sizes_2[entry_4] = flag_6
		end

		v_8.Sizes = nil
	end

	for index_17, entry_5 in config.TouchButtons do
		Sizes = entityState_5[entry_5]

		if type(Sizes) ~= "table" then
			continue
		end

		flag_6 = Sizes[1]

		if type(flag_6) == "number" then
			flag_6 = Sizes[2]

			if type(flag_6) == "number" and (Sizes[1] == Sizes[1] and Sizes[2] == Sizes[2]) then
				local v_9 = {}
				local value_5 = math.clamp(Sizes[1], 0.02, 0.98) * 1000 + 0.5
				local v_10 = math.floor(value_5) / 1000
				local value_6 = math.clamp(Sizes[2], 0.02, 0.98) * 1000 + 0.5
				__set_list(v_9, 1, {v_10, math.floor(value_6) / 1000})
				v_8[entry_5] = v_9
			end
		end
	end

	return v_8
end
config.cleanTouch = cleanTouch

local function spotOf(entityState_6) --[[ Line: 547 ]]
	--[[
	Upvalues:
		[1] = config
	--]]
	local X = config.TouchGrid.X
	local Y = config.TouchGrid.Y
	local value_7 = entityState_6[1] * X
	local value_8 = math.floor(value_7) + 1
	value_7 = math.clamp(value_8, 1, X)
	value_8 = entityState_6[2] * Y
	local v_11 = math.floor(value_8) + 1
	value_8 = math.clamp(v_11, 1, Y)
	return string.format("Column %d of %d / row %d of %d", value_7, X, value_8, Y)
end
config.spotOf = spotOf

return config
