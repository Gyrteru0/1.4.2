-- [[ game.ReplicatedStorage.Shared.Tutorial ]]
-- Decompiled with x2125.xyz
local mark = require(script.Parent.Lang).mark
local v_1 = {}

local function drawGuide(param: string, param_2: string, param_3: string, param_4: string) --[[ Line: 92 ]]
	--[[
	Upvalues:
		[1] = mark
	--]]
	return {
		{
			nil,
			["Label"] = nil,
			["Label"] = param_2,
			["Move"] = param
		},
		{
			nil,
			["Hold"] = true,
			["Label"] = mark("HOLD {Draw}")
		},
		{
			nil,
			["Tap"] = nil,
			["Label"] = param_4,
			["Swipe"] = param_3
		}
	}
end

local function pressGuide(param_5: string, param_6: string) --[[ Line: 101 ]]
	return {
		{
			nil,
			["Label"] = nil,
			["Label"] = param_6,
			["Tap"] = { "{" .. param_5 .. "}" }
		}
	}
end

local function tapGuide(param_7: string, param_8: string) --[[ Line: 106 ]]
	return {
		{
			nil,
			["Label"] = nil,
			["Label"] = param_8,
			["Tap"] = { param_7 }
		}
	}
end

local v_2 = utf8.char(57344) .. "Thumbstick1" .. utf8.char(57345)
local capturedVar_u_3 = utf8.char(57344) .. "Thumbstick2" .. utf8.char(57345)
v_1.LeftStick = v_2
v_1.RightStick = capturedVar_u_3

local function padDrawGuide(param_9: string) --[[ Line: 121 ]]
	--[[
	Upvalues:
		[1] = capturedVar_u_3
		[2] = mark
	--]]
	return {
		{
			nil,
			["Label"] = nil,
			["Label"] = param_9,
			["Keys"] = { capturedVar_u_3 }
		},
		{
			nil,
			["Hold"] = nil,
			["Label"] = mark("PRESS {Draw}"),
			["Tap"] = { "{Draw}" }
		}
	}
end

local v_4 = {}
local config = {
	["mark"] = "Walk",
	["char"] = nil,
	["Thumbstick1"] = nil,
	["Thumbstick2"] = nil,
	["LeftStick"] = nil,
	["RightStick"] = nil,
	["Key"] = nil,
	["Title"] = mark("Walk onto the mat"),
	["Text"] = mark("Walk onto the straw mat with **WASD**."),
	["Caps"] = {
		"W",
		"A",
		"S",
		"D"
	},
	["Guide"] = {
		{
			["Walk onto the mat"] = nil,
			["Walk onto the straw mat with **WASD**."] = nil,
			["Label"] = mark("WALK ONTO THE MAT"),
			["Keys"] = { "W" }
		}
	}
}
local configTable = {
	["Thumbstick1"] = nil,
	["LeftStick"] = nil,
	["Text"] = mark("Walk onto the straw mat with the **thumbstick**."),
	["Guide"] = {
		{
			["Walk onto the mat"] = nil,
			["Walk onto the straw mat with **WASD**."] = nil,
			["Label"] = mark("WALK ONTO THE MAT"),
			["Keys"] = { "STICK" }
		}
	}
}
config.Touch = configTable
local configState = {
	["Thumbstick1"] = nil,
	["LeftStick"] = nil,
	["Text"] = mark("Walk onto the straw mat with the **left stick**."),
	["Guide"] = {
		{
			["Walk onto the mat"] = nil,
			["Walk onto the straw mat with **WASD**."] = nil,
			["Label"] = mark("WALK ONTO THE MAT"),
			["Keys"] = { v_2 }
		}
	}
}
config.Pad = configState
local state_table = {
	["mark"] = "Horizontal",
	["char"] = nil,
	["Thumbstick1"] = nil,
	["LeftStick"] = nil,
	["RightStick"] = nil,
	["Key"] = nil,
	["Walk onto the straw mat with the **left stick**."] = nil,
	["Horizontal"] = "Side",
	["Draw"] = true,
	["NeedsSheathed"] = true,
	["NeedsHold"] = true,
	["NeedsLock"] = 5.5,
	["Title"] = mark("Horizontal slice"),
	["Text"] = mark("Walk up to the watermelon. Move the mouse **left**. Then **hold {Draw}** and **swipe right**."),
	["Guide"] = drawGuide("Left", mark("MOVE LEFT"), "Right", mark("SWIPE RIGHT"))
}
local configData = {
	["Thumbstick1"] = nil,
	["LeftStick"] = nil,
	["Text"] = mark("Walk up to the watermelon. Then **flick right** on the right side of the screen."),
	["Guide"] = {
		{
			["Walk onto the mat"] = nil,
			["FLICK RIGHT"] = "Right",
			["Label"] = mark("FLICK RIGHT")
		}
	}
}
state_table.Touch = configData
state_table.Pad = {
	["Thumbstick1"] = nil,
	["LeftStick"] = nil,
	["Text"] = mark("Walk up to the watermelon. Push the right stick **left**, then press **{Draw}**."),
	["Guide"] = padDrawGuide(mark("PUSH LEFT"))
}
state_table.Stands = { "A" }
local config_2 = {
	["mark"] = "Sheathe",
	["char"] = nil,
	["Thumbstick1"] = nil,
	["LeftStick"] = nil,
	["RightStick"] = nil,
	["Walk onto the straw mat with the **left stick**."] = nil,
	["Title"] = mark("Sheathe the sword"),
	["Text"] = mark("Press **{Equip}** to sheathe the blade. Every draw starts from the sheath."),
	["Guide"] = pressGuide("Equip", mark("PRESS {Equip}")),
	["Touch"] = {
		["Thumbstick1"] = nil,
		["LeftStick"] = nil,
		["Text"] = mark("Tap **SHEATHE** to sheathe the blade. Every draw starts from the sheath."),
		["Guide"] = tapGuide("SHEATHE", mark("TAP SHEATHE"))
	},
	["Stands"] = { "C" }
}
local stateTableState = {
	["mark"] = "Vertical",
	["char"] = nil,
	["Thumbstick1"] = nil,
	["LeftStick"] = nil,
	["RightStick"] = nil,
	["Key"] = nil,
	["Walk onto the straw mat with the **left stick**."] = nil,
	["Horizontal"] = "High",
	["Draw"] = true,
	["NeedsSheathed"] = true,
	["NeedsHold"] = true,
	["NeedsLock"] = 5.5,
	["Title"] = mark("Vertical slice"),
	["Text"] = mark("Walk up to the watermelon. Move the mouse **up**. Then **hold {Draw}** and **swipe down**."),
	["Guide"] = drawGuide("Up", mark("MOVE UP"), "Down", mark("SWIPE DOWN"))
}
local config_3 = {
	["Thumbstick1"] = nil,
	["LeftStick"] = nil,
	["Text"] = mark("Walk up to the watermelon. Then **flick down** on the right side of the screen."),
	["Guide"] = {
		{
			["Walk onto the mat"] = nil,
			["FLICK RIGHT"] = "Down",
			["Label"] = mark("FLICK DOWN")
		}
	}
}
stateTableState.Touch = config_3
stateTableState.Pad = {
	["Thumbstick1"] = nil,
	["LeftStick"] = nil,
	["Text"] = mark("Walk up to the watermelon. Push the right stick **up**, then press **{Draw}**."),
	["Guide"] = padDrawGuide(mark("PUSH UP"))
}
stateTableState.Stands = { "C" }
local config_4 = {
	["mark"] = "Wipe",
	["char"] = nil,
	["Thumbstick1"] = nil,
	["LeftStick"] = nil,
	["RightStick"] = nil,
	["Walk onto the straw mat with the **left stick**."] = nil,
	["Poise broken: **weakened** (slow, no jumping). Tap **WIPE** to wipe the blade and recover."] = true,
	["WIPE"] = true,
	["Title"] = mark("Weakened: wipe the blade"),
	["Text"] = mark("Poise broken: **weakened** (slow, no jumping). Press **{Wipe}** to wipe the blade and recover."),
	["Guide"] = pressGuide("Wipe", mark("PRESS {Wipe}")),
	["Touch"] = {
		["Thumbstick1"] = nil,
		["LeftStick"] = nil,
		["Text"] = mark("Poise broken: **weakened** (slow, no jumping). Tap **WIPE** to wipe the blade and recover."),
		["Guide"] = tapGuide("WIPE", mark("TAP WIPE"))
	},
	["Stands"] = { "A" }
}
local config_5 = {
	["mark"] = "Dash",
	["char"] = nil,
	["Thumbstick1"] = nil,
	["LeftStick"] = nil,
	["RightStick"] = nil,
	["Key"] = nil,
	["Walk onto the straw mat with the **left stick**."] = nil,
	["WIPE"] = true,
	["NeedsHold"] = true,
	["NeedsLock"] = 8,
	["Title"] = mark("Dash attack"),
	["Text"] = mark("Blade out, walk up close. Hold **W + A** to walk past the watermelon, then press **{Dash}** to dash through it."),
	["Guide"] = {
		{
			["Walk onto the mat"] = nil,
			["Walk onto the straw mat with **WASD**."] = nil,
			["Label"] = mark("HOLD W + A"),
			["Keys"] = { "W", "A" }
		},
		{
			["Walk onto the mat"] = nil,
			["Walk onto the straw mat with **WASD**."] = nil,
			["Low"] = nil,
			["Label"] = mark("PRESS {Dash}"),
			["Keys"] = { "W", "A" },
			["Tap"] = { "{Dash}" }
		}
	}
}
local config_6 = {
	["Thumbstick1"] = nil,
	["LeftStick"] = nil,
	["Text"] = mark("Blade out, walk up close. Walk past the watermelon, then tap **DASH** to dash through it."),
	["Guide"] = {
		{
			["Walk onto the mat"] = nil,
			["Walk onto the straw mat with **WASD**."] = nil,
			["Label"] = mark("WALK PAST IT"),
			["Keys"] = { "STICK" }
		},
		{
			["Walk onto the mat"] = nil,
			["Walk onto the straw mat with **WASD**."] = nil,
			["Low"] = nil,
			["Label"] = mark("TAP DASH"),
			["Keys"] = { "STICK" },
			["Tap"] = { "DASH" }
		}
	}
}
config_5.Touch = config_6
local config_7 = {
	["Thumbstick1"] = nil,
	["LeftStick"] = nil,
	["Text"] = mark("Blade out, walk up close. Walk past the watermelon, then press **{Dash}** to dash through it."),
	["Guide"] = {
		{
			["Walk onto the mat"] = nil,
			["Walk onto the straw mat with **WASD**."] = nil,
			["Label"] = mark("WALK PAST IT"),
			["Keys"] = { v_2 }
		},
		{
			["Walk onto the mat"] = nil,
			["Walk onto the straw mat with **WASD**."] = nil,
			["Low"] = nil,
			["Label"] = mark("PRESS {Dash}"),
			["Keys"] = { v_2 },
			["Tap"] = { "{Dash}" }
		}
	}
}
config_5.Pad = config_7
config_5.Stands = { "A" }
__set_list(v_4, 1, {config, state_table, config_2, stateTableState, config_4, config_5})
v_1.Steps = v_4
v_1.DrawWas = {
	["DrawWas"] = nil,
	["Stands"] = nil,
	["move the mouse **left**, then **hold {Draw}** and **swipe right**"] = nil,
	["Up"] = nil,
	["move the mouse **up**, then **hold {Draw}** and **swipe down**"] = nil,
	["draw again"] = nil,
	["Low"] = mark("That was the low cut"),
	["Side"] = mark("That was the horizontal slice"),
	["Diagonal"] = mark("That was a diagonal cut"),
	["High"] = mark("That was the vertical slice"),
	["Other"] = mark("That was another draw"),
	["Swing"] = mark("That was a swing")
}
v_1.DrawHow = {
	["Stands"] = nil,
	["Up"] = nil,
	["move the mouse **up**, then **hold {Draw}** and **swipe down**"] = nil,
	["Side"] = mark("move the mouse **left**, then **hold {Draw}** and **swipe right**"),
	["High"] = mark("move the mouse **up**, then **hold {Draw}** and **swipe down**"),
	["Other"] = mark("draw again")
}
v_1.DrawHowPad = {
	["Stands"] = nil,
	["Up"] = nil,
	["move the mouse **up**, then **hold {Draw}** and **swipe down**"] = nil,
	["Side"] = mark("push the right stick **left**, then press **{Draw}**"),
	["High"] = mark("push the right stick **up**, then press **{Draw}**"),
	["Other"] = mark("draw again")
}
v_1.DrawHowTouch = {
	["Stands"] = nil,
	["Up"] = nil,
	["move the mouse **up**, then **hold {Draw}** and **swipe down**"] = nil,
	["Side"] = mark("**flick right** on the right side of the screen"),
	["High"] = mark("**flick down** on the right side of the screen"),
	["Other"] = mark("draw again")
}
v_1.StepPause = 1.4
v_1.RewardXP = 100
v_1.FightCooldown = 10
v_1.RefillAfter = 3
v_1.Melon = {
	["SmashBy"] = 11,
	["Melon"] = 0.45,
	["NeedsLock"] = nil,
	[148] = nil,
	[149] = 7,
	[151] = 0.2,
	[153] = 0.75,
	[155] = 0.8,
	[157] = 3,
	[159] = 4,
	[161] = 0.5,
	[163] = 38,
	[165] = 16,
	[167] = 0.2,
	[168] = 2.5,
	[170] = 1.5,
	["Close"] = { 0.15, 0.45, 0.8 },
	["Forearm"] = { 0.9, 0.35 }
}
return v_1
