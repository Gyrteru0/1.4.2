-- [[ game.ReplicatedStorage.Shared.Quests ]]
-- Decompiled with x2125.xyz
local Christmas = require(script.Parent.Christmas)
local Lang = require(script.Parent.Lang)
local mark = require(script.Parent.Lang).mark
local config = {
	["OFFERED"] = 6,
	["ACTIVE"] = 3,
	["PLAYERS_MOST"] = 2,
	["BONUS"] = {
		["lifetimeCount"] = 10,
		["fromUniversalTime"] = 500,
		["at"] = 1000
	},
	["MAX_EVENTS"] = {
		["long"] = true,
		["max"] = true
	},
	["DAILY"] = {
		{
			["string"] = "Bots",
			["gsub"] = nil,
			["(%d%d%d)"] = "BotKill",
			["^,"] = 10,
			["fromUniversalTime"] = 60,
			["at"] = 150,
			["Text"] = mark("Defeat {goal} bots")
		},
		{
			["string"] = "ManyBots",
			["gsub"] = nil,
			["(%d%d%d)"] = "BotKill",
			["^,"] = 25,
			["fromUniversalTime"] = 120,
			["at"] = 350,
			["Text"] = mark("Defeat {goal} bots")
		},
		{
			["string"] = "Limbs",
			["gsub"] = nil,
			["(%d%d%d)"] = "Sever",
			["^,"] = 12,
			["fromUniversalTime"] = 70,
			["at"] = 200,
			["Text"] = mark("Cut off {goal} limbs")
		},
		{
			["string"] = "Wounds",
			["gsub"] = nil,
			["(%d%d%d)"] = "Wound",
			["^,"] = 30,
			["fromUniversalTime"] = 50,
			["at"] = 150,
			["Text"] = mark("Wound fighters {goal} times")
		},
		{
			["string"] = "DrawKills",
			["gsub"] = nil,
			["(%d%d%d)"] = "DrawKill",
			["^,"] = 3,
			["fromUniversalTime"] = 80,
			["at"] = 250,
			["Text"] = mark("Finish {goal} fighters with a draw-cut")
		},
		{
			["string"] = "Heads",
			["gsub"] = nil,
			["(%d%d%d)"] = "HeadKill",
			["^,"] = 3,
			["fromUniversalTime"] = 80,
			["at"] = 250,
			["Text"] = mark("Kill {goal} with a cut to the head")
		},
		{
			["string"] = "Kicks",
			["gsub"] = nil,
			["(%d%d%d)"] = "Kick",
			["^,"] = 8,
			["fromUniversalTime"] = 50,
			["at"] = 150,
			["Text"] = mark("Land {goal} kicks")
		},
		{
			["string"] = "Wipes",
			["gsub"] = nil,
			["(%d%d%d)"] = "Wipe",
			["^,"] = 6,
			["fromUniversalTime"] = 40,
			["at"] = 120,
			["Text"] = mark("Wipe your blade clean {goal} times")
		},
		{
			["string"] = "Streak",
			["gsub"] = nil,
			["(%d%d%d)"] = "Streak",
			["^,"] = 5,
			["fromUniversalTime"] = 90,
			["at"] = 250,
			["Text"] = mark("Reach a kill streak of {goal}")
		},
		{
			["string"] = "Players",
			["gsub"] = nil,
			["(%d%d%d)"] = "Kill",
			["^,"] = 3,
			["fromUniversalTime"] = 100,
			["at"] = 300,
			["BONUS"] = true,
			["Text"] = mark("Defeat {goal} players")
		},
		{
			["string"] = "Assists",
			["gsub"] = nil,
			["(%d%d%d)"] = "Assist",
			["^,"] = 3,
			["fromUniversalTime"] = 60,
			["at"] = 200,
			["BONUS"] = true,
			["Text"] = mark("Get {goal} assists")
		},
		{
			["string"] = "Duel",
			["gsub"] = nil,
			["(%d%d%d)"] = "DuelWin",
			["^,"] = 1,
			["fromUniversalTime"] = 120,
			["at"] = 300,
			["BONUS"] = true,
			["Text"] = mark("Win a 1v1")
		}
	}
}
local state_table = {
	["lifetimeCount"] = 50,
	["fromUniversalTime"] = 15000,
	["at"] = 37500
}
local stateTableState = {
	["lifetimeCount"] = 100,
	["fromUniversalTime"] = 25000,
	["at"] = 62500
}

local function tier(param: number, Spins) --[[ Line: 124 ]]
	return {
		nil,
		["Goal"] = nil,
		["Ryo"] = nil,
		["XP"] = nil,
		["Goal"] = param,
		["Ryo"] = Spins.Ryo,
		["XP"] = Spins.XP,
		["Spins"] = Spins.Spins
	}
end

local v_1 = {}
local configTable = {
	["string"] = "BotSlayer",
	["Land {goal} kicks"] = nil,
	["gsub"] = nil,
	["(%d%d%d)"] = "BotKill",
	["Wipes"] = nil,
	["Name"] = mark("BOT SLAYER"),
	["Text"] = mark("Defeat {goal} bots"),
	["Tiers"] = {
		{
			["^,"] = 50,
			["fromUniversalTime"] = 300,
			["at"] = 500
		},
		{
			["^,"] = 250,
			["fromUniversalTime"] = 800,
			["at"] = 1500,
			["Assists"] = "Accessory.Oni"
		},
		{
			["^,"] = 1000,
			["fromUniversalTime"] = 2500,
			["at"] = 5000
		},
		{
			["^,"] = 2500,
			["fromUniversalTime"] = 4000,
			["at"] = 10000
		},
		{
			["^,"] = 6000,
			["fromUniversalTime"] = 7000,
			["at"] = 17500
		},
		{
			["^,"] = 15000,
			["fromUniversalTime"] = nil,
			["at"] = nil,
			["lifetimeCount"] = nil,
			["Ryo"] = state_table.Ryo,
			["XP"] = state_table.XP,
			["Spins"] = state_table.Spins
		},
		{
			["^,"] = 30000,
			["fromUniversalTime"] = nil,
			["at"] = nil,
			["lifetimeCount"] = nil,
			["Ryo"] = stateTableState.Ryo,
			["XP"] = stateTableState.XP,
			["Spins"] = stateTableState.Spins
		}
	}
}
local configState = {
	["string"] = "Hitokiri",
	["Land {goal} kicks"] = nil,
	["gsub"] = nil,
	["(%d%d%d)"] = "Kill",
	["Wipes"] = nil,
	["Name"] = mark("HITOKIRI"),
	["Text"] = mark("Defeat {goal} players"),
	["Tiers"] = {
		{
			["^,"] = 25,
			["fromUniversalTime"] = 400,
			["at"] = 800
		},
		{
			["^,"] = 100,
			["fromUniversalTime"] = 1000,
			["at"] = 2500
		},
		{
			["^,"] = 500,
			["fromUniversalTime"] = 3000,
			["at"] = 8000,
			["Assists"] = "Accessory.Tengu"
		},
		{
			["^,"] = 1000,
			["fromUniversalTime"] = 5000,
			["at"] = 12500
		},
		{
			["^,"] = 2000,
			["fromUniversalTime"] = 8000,
			["at"] = 20000
		},
		{
			["^,"] = 4000,
			["fromUniversalTime"] = nil,
			["at"] = nil,
			["lifetimeCount"] = nil,
			["Ryo"] = state_table.Ryo,
			["XP"] = state_table.XP,
			["Spins"] = state_table.Spins
		},
		{
			["^,"] = 7500,
			["fromUniversalTime"] = nil,
			["at"] = nil,
			["lifetimeCount"] = nil,
			["Ryo"] = stateTableState.Ryo,
			["XP"] = stateTableState.XP,
			["Spins"] = stateTableState.Spins
		}
	}
}
local configData = {
	["string"] = "Severer",
	["Land {goal} kicks"] = nil,
	["gsub"] = nil,
	["(%d%d%d)"] = "Sever",
	["Wipes"] = nil,
	["Name"] = mark("SEVERER"),
	["Text"] = mark("Cut off {goal} limbs"),
	["Tiers"] = {
		{
			["^,"] = 100,
			["fromUniversalTime"] = 300,
			["at"] = 600
		},
		{
			["^,"] = 500,
			["fromUniversalTime"] = 900,
			["at"] = 2000,
			["Assists"] = "HairColour.Sakura"
		},
		{
			["^,"] = 2000,
			["fromUniversalTime"] = 2500,
			["at"] = 6000
		},
		{
			["^,"] = 5000,
			["fromUniversalTime"] = 4000,
			["at"] = 10000
		},
		{
			["^,"] = 12000,
			["fromUniversalTime"] = 7000,
			["at"] = 17500
		},
		{
			["^,"] = 30000,
			["fromUniversalTime"] = nil,
			["at"] = nil,
			["lifetimeCount"] = nil,
			["Ryo"] = state_table.Ryo,
			["XP"] = state_table.XP,
			["Spins"] = state_table.Spins
		},
		{
			["^,"] = 60000,
			["fromUniversalTime"] = nil,
			["at"] = nil,
			["lifetimeCount"] = nil,
			["Ryo"] = stateTableState.Ryo,
			["XP"] = stateTableState.XP,
			["Spins"] = stateTableState.Spins
		}
	}
}
local config_2 = {
	["string"] = "Headhunter",
	["Land {goal} kicks"] = nil,
	["gsub"] = nil,
	["(%d%d%d)"] = "HeadKill",
	["Wipes"] = nil,
	["Name"] = mark("HEADHUNTER"),
	["Text"] = mark("Kill {goal} with a cut to the head"),
	["Tiers"] = {
		{
			["^,"] = 25,
			["fromUniversalTime"] = 300,
			["at"] = 600
		},
		{
			["^,"] = 150,
			["fromUniversalTime"] = 900,
			["at"] = 2000
		},
		{
			["^,"] = 500,
			["fromUniversalTime"] = 2500,
			["at"] = 6000
		},
		{
			["^,"] = 1200,
			["fromUniversalTime"] = 4000,
			["at"] = 10000
		},
		{
			["^,"] = 3000,
			["fromUniversalTime"] = 7000,
			["at"] = 17500
		},
		{
			["^,"] = 7500,
			["fromUniversalTime"] = nil,
			["at"] = nil,
			["lifetimeCount"] = nil,
			["Ryo"] = state_table.Ryo,
			["XP"] = state_table.XP,
			["Spins"] = state_table.Spins
		},
		{
			["^,"] = 15000,
			["fromUniversalTime"] = nil,
			["at"] = nil,
			["lifetimeCount"] = nil,
			["Ryo"] = stateTableState.Ryo,
			["XP"] = stateTableState.XP,
			["Spins"] = stateTableState.Spins
		}
	}
}
local config_3 = {
	["string"] = "Iaido",
	["Land {goal} kicks"] = nil,
	["gsub"] = nil,
	["(%d%d%d)"] = "DrawKill",
	["Wipes"] = nil,
	["Name"] = mark("IAIDO"),
	["Text"] = mark("Finish {goal} fighters with a draw-cut"),
	["Tiers"] = {
		{
			["^,"] = 25,
			["fromUniversalTime"] = 300,
			["at"] = 600
		},
		{
			["^,"] = 150,
			["fromUniversalTime"] = 900,
			["at"] = 2000
		},
		{
			["^,"] = 500,
			["fromUniversalTime"] = 2500,
			["at"] = 6000
		},
		{
			["^,"] = 1200,
			["fromUniversalTime"] = 4000,
			["at"] = 10000
		},
		{
			["^,"] = 3000,
			["fromUniversalTime"] = 7000,
			["at"] = 17500
		},
		{
			["^,"] = 7500,
			["fromUniversalTime"] = nil,
			["at"] = nil,
			["lifetimeCount"] = nil,
			["Ryo"] = state_table.Ryo,
			["XP"] = state_table.XP,
			["Spins"] = state_table.Spins
		},
		{
			["^,"] = 15000,
			["fromUniversalTime"] = nil,
			["at"] = nil,
			["lifetimeCount"] = nil,
			["Ryo"] = stateTableState.Ryo,
			["XP"] = stateTableState.XP,
			["Spins"] = stateTableState.Spins
		}
	}
}
local config_4 = {
	["string"] = "Duelist",
	["Land {goal} kicks"] = nil,
	["gsub"] = nil,
	["(%d%d%d)"] = "DuelWin",
	["Wipes"] = nil,
	["Name"] = mark("DUELIST"),
	["Text"] = mark("Win {goal} 1v1s"),
	["Tiers"] = {
		{
			["^,"] = 5,
			["fromUniversalTime"] = 400,
			["at"] = 1000
		},
		{
			["^,"] = 25,
			["fromUniversalTime"] = 1200,
			["at"] = 3000
		},
		{
			["^,"] = 100,
			["fromUniversalTime"] = 4000,
			["at"] = 10000
		},
		{
			["^,"] = 250,
			["fromUniversalTime"] = 6000,
			["at"] = 15000
		},
		{
			["^,"] = 500,
			["fromUniversalTime"] = 10000,
			["at"] = 25000
		},
		{
			["^,"] = 1000,
			["fromUniversalTime"] = nil,
			["at"] = nil,
			["lifetimeCount"] = nil,
			["Ryo"] = state_table.Ryo,
			["XP"] = state_table.XP,
			["Spins"] = state_table.Spins
		},
		{
			["^,"] = 2000,
			["fromUniversalTime"] = nil,
			["at"] = nil,
			["lifetimeCount"] = nil,
			["Ryo"] = stateTableState.Ryo,
			["XP"] = stateTableState.XP,
			["Spins"] = stateTableState.Spins
		}
	}
}
local config_5 = {
	["string"] = "Unbroken",
	["Land {goal} kicks"] = nil,
	["gsub"] = nil,
	["(%d%d%d)"] = "Streak",
	["Wipes"] = nil,
	["Name"] = mark("UNBROKEN"),
	["Text"] = mark("Reach a kill streak of {goal}"),
	["Tiers"] = {
		{
			["^,"] = 10,
			["fromUniversalTime"] = 300,
			["at"] = 800
		},
		{
			["^,"] = 20,
			["fromUniversalTime"] = 1000,
			["at"] = 2500
		},
		{
			["^,"] = 30,
			["fromUniversalTime"] = 3000,
			["at"] = 6000,
			["Assists"] = "HairColour.Gold"
		},
		{
			["^,"] = 50,
			["fromUniversalTime"] = 5000,
			["at"] = 12500
		},
		{
			["^,"] = 100,
			["fromUniversalTime"] = 8000,
			["at"] = 20000
		},
		{
			["^,"] = 150,
			["fromUniversalTime"] = nil,
			["at"] = nil,
			["lifetimeCount"] = nil,
			["Ryo"] = state_table.Ryo,
			["XP"] = state_table.XP,
			["Spins"] = state_table.Spins
		},
		{
			["^,"] = 200,
			["fromUniversalTime"] = nil,
			["at"] = nil,
			["lifetimeCount"] = nil,
			["Ryo"] = stateTableState.Ryo,
			["XP"] = stateTableState.XP,
			["Spins"] = stateTableState.Spins
		}
	}
}
local config_6 = {
	["string"] = "Devoted",
	["Land {goal} kicks"] = nil,
	["gsub"] = nil,
	["(%d%d%d)"] = "Daily",
	["Wipes"] = nil,
	["Name"] = mark("DEVOTED"),
	["Text"] = mark("Finish {goal} daily quests"),
	["Tiers"] = {
		{
			["^,"] = 10,
			["fromUniversalTime"] = 300,
			["at"] = 800
		},
		{
			["^,"] = 50,
			["fromUniversalTime"] = 1200,
			["at"] = 3000
		},
		{
			["^,"] = 200,
			["fromUniversalTime"] = 4000,
			["at"] = 10000
		},
		{
			["^,"] = 500,
			["fromUniversalTime"] = 6000,
			["at"] = 15000
		},
		{
			["^,"] = 1000,
			["fromUniversalTime"] = 10000,
			["at"] = 25000
		},
		{
			["^,"] = 2000,
			["fromUniversalTime"] = nil,
			["at"] = nil,
			["lifetimeCount"] = nil,
			["Ryo"] = state_table.Ryo,
			["XP"] = state_table.XP,
			["Spins"] = state_table.Spins
		},
		{
			["^,"] = 3000,
			["fromUniversalTime"] = nil,
			["at"] = nil,
			["lifetimeCount"] = nil,
			["Ryo"] = stateTableState.Ryo,
			["XP"] = stateTableState.XP,
			["Spins"] = stateTableState.Spins
		}
	}
}
local config_7 = {
	["string"] = "Comrade",
	["Land {goal} kicks"] = nil,
	["gsub"] = nil,
	["(%d%d%d)"] = "Assist",
	["Wipes"] = nil,
	["Name"] = mark("COMRADE"),
	["Text"] = mark("Get {goal} assists"),
	["Tiers"] = {
		{
			["^,"] = 25,
			["fromUniversalTime"] = 300,
			["at"] = 750
		},
		{
			["^,"] = 100,
			["fromUniversalTime"] = 800,
			["at"] = 2000
		},
		{
			["^,"] = 300,
			["fromUniversalTime"] = 2000,
			["at"] = 5000
		},
		{
			["^,"] = 750,
			["fromUniversalTime"] = 4000,
			["at"] = 10000
		},
		{
			["^,"] = 1500,
			["fromUniversalTime"] = 6000,
			["at"] = 15000
		},
		{
			["^,"] = 4000,
			["fromUniversalTime"] = nil,
			["at"] = nil,
			["lifetimeCount"] = nil,
			["Ryo"] = state_table.Ryo,
			["XP"] = state_table.XP,
			["Spins"] = state_table.Spins
		},
		{
			["^,"] = 10000,
			["fromUniversalTime"] = nil,
			["at"] = nil,
			["lifetimeCount"] = nil,
			["Ryo"] = stateTableState.Ryo,
			["XP"] = stateTableState.XP,
			["Spins"] = stateTableState.Spins
		}
	}
}
local config_8 = {
	["string"] = "Godslayer",
	["Land {goal} kicks"] = nil,
	["gsub"] = nil,
	["(%d%d%d)"] = "ExoticKill",
	["Wipes"] = nil,
	["Name"] = mark("GODSLAYER"),
	["Text"] = mark("Defeat {goal} Exotic bots"),
	["Tiers"] = {
		{
			["^,"] = 3,
			["fromUniversalTime"] = 600,
			["at"] = 1500
		},
		{
			["^,"] = 10,
			["fromUniversalTime"] = 1500,
			["at"] = 3750
		},
		{
			["^,"] = 25,
			["fromUniversalTime"] = 3000,
			["at"] = 7500
		},
		{
			["^,"] = 50,
			["fromUniversalTime"] = 5000,
			["at"] = 12500
		},
		{
			["^,"] = 100,
			["fromUniversalTime"] = 8000,
			["at"] = 20000
		},
		{
			["^,"] = 250,
			["fromUniversalTime"] = nil,
			["at"] = nil,
			["lifetimeCount"] = nil,
			["Ryo"] = state_table.Ryo,
			["XP"] = state_table.XP,
			["Spins"] = state_table.Spins
		},
		{
			["^,"] = 500,
			["fromUniversalTime"] = nil,
			["at"] = nil,
			["lifetimeCount"] = nil,
			["Ryo"] = stateTableState.Ryo,
			["XP"] = stateTableState.XP,
			["Spins"] = stateTableState.Spins
		}
	}
}
local config_9 = {
	["string"] = "Steadfast",
	["Land {goal} kicks"] = nil,
	["gsub"] = nil,
	["(%d%d%d)"] = "DailyBonus",
	["Wipes"] = nil,
	["Name"] = mark("STEADFAST"),
	["Text"] = mark("Complete the daily bonus {goal} times"),
	["Tiers"] = {
		{
			["^,"] = 3,
			["fromUniversalTime"] = 300,
			["at"] = 750
		},
		{
			["^,"] = 7,
			["fromUniversalTime"] = 800,
			["at"] = 2000
		},
		{
			["^,"] = 30,
			["fromUniversalTime"] = 2000,
			["at"] = 5000
		},
		{
			["^,"] = 60,
			["fromUniversalTime"] = 4000,
			["at"] = 10000
		},
		{
			["^,"] = 100,
			["fromUniversalTime"] = 6000,
			["at"] = 15000
		},
		{
			["^,"] = 200,
			["fromUniversalTime"] = nil,
			["at"] = nil,
			["lifetimeCount"] = nil,
			["Ryo"] = state_table.Ryo,
			["XP"] = state_table.XP,
			["Spins"] = state_table.Spins
		},
		{
			["^,"] = 365,
			["fromUniversalTime"] = nil,
			["at"] = nil,
			["lifetimeCount"] = nil,
			["Ryo"] = stateTableState.Ryo,
			["XP"] = stateTableState.XP,
			["Spins"] = stateTableState.Spins
		}
	}
}
local config_10 = {
	["string"] = "Bloodletter",
	["Land {goal} kicks"] = nil,
	["gsub"] = nil,
	["(%d%d%d)"] = "Wound",
	["Wipes"] = nil,
	["Name"] = mark("BLOODLETTER"),
	["Text"] = mark("Wound fighters {goal} times"),
	["Tiers"] = {
		{
			["^,"] = 250,
			["fromUniversalTime"] = 300,
			["at"] = 750
		},
		{
			["^,"] = 1000,
			["fromUniversalTime"] = 800,
			["at"] = 2000
		},
		{
			["^,"] = 3000,
			["fromUniversalTime"] = 2000,
			["at"] = 5000
		},
		{
			["^,"] = 7500,
			["fromUniversalTime"] = 4000,
			["at"] = 10000
		},
		{
			["^,"] = 15000,
			["fromUniversalTime"] = 6000,
			["at"] = 15000
		},
		{
			["^,"] = 40000,
			["fromUniversalTime"] = nil,
			["at"] = nil,
			["lifetimeCount"] = nil,
			["Ryo"] = state_table.Ryo,
			["XP"] = state_table.XP,
			["Spins"] = state_table.Spins
		},
		{
			["^,"] = 100000,
			["fromUniversalTime"] = nil,
			["at"] = nil,
			["lifetimeCount"] = nil,
			["Ryo"] = stateTableState.Ryo,
			["XP"] = stateTableState.XP,
			["Spins"] = stateTableState.Spins
		}
	}
}
__set_list(v_1, 1, {configTable, configState, configData, config_2, config_3, config_4, config_5, config_6, config_7, config_8, config_9, config_10})
config.LONG = v_1

local function lifetimeCount(entityState, flag: string, param_2) --[[ Line: 251 ]]
	--[[
	Upvalues:
		[1] = config
	--]]
	if flag == "DailyBonus" then
		return config.bonusesEarned(entityState, param_2)
	end

	local v_2

	if type(entityState) == "table" then
		v_2 = entityState[flag]
	else
		v_2 = nil
	end

	return type(v_2) ~= "number" and 0 or v_2
end
config.lifetimeCount = lifetimeCount

local function at(self: number, param_3: number, param_4: number, param_5: number?) --[[ Line: 260 ]]
	return DateTime.fromUniversalTime(self, param_3, param_4, param_5 or 0).UnixTimestamp
end
config.at = at

local v_3 = {}
local config_11 = {
	["string"] = "Halloween2026",
	["Land {goal} kicks"] = nil,
	[254] = nil,
	[255] = nil,
	[256] = nil,
	[257] = nil,
	["Name"] = mark("HALLOWEEN"),
	["Starts"] = DateTime.fromUniversalTime(2026, 10, 24, 0).UnixTimestamp,
	["Ends"] = DateTime.fromUniversalTime(2026, 11, 3, 0).UnixTimestamp,
	["Colour"] = Color3.fromRGB(150, 70, 235),
	["Quests"] = {
		{
			["string"] = "Bots",
			["gsub"] = nil,
			["(%d%d%d)"] = "BotKill",
			["^,"] = 31,
			["fromUniversalTime"] = 200,
			["at"] = 500,
			["Text"] = mark("Defeat {goal} bots")
		},
		{
			["string"] = "PumpkinSamurai",
			["gsub"] = nil,
			["(%d%d%d)"] = "PumpkinSamurai",
			["^,"] = 1,
			["fromUniversalTime"] = 250,
			["at"] = 600,
			["Assists"] = "Accessory.Pumpkin",
			[271] = 10,
			["Text"] = mark("Defeat the pumpkin samurai")
		},
		{
			["string"] = "Limbs",
			["gsub"] = nil,
			["(%d%d%d)"] = "Sever",
			["^,"] = 66,
			["fromUniversalTime"] = 250,
			["at"] = 600,
			["Text"] = mark("Cut off {goal} limbs")
		},
		{
			["string"] = "DrawKills",
			["gsub"] = nil,
			["(%d%d%d)"] = "DrawKill",
			["^,"] = 13,
			["fromUniversalTime"] = 300,
			["at"] = 800,
			["Text"] = mark("Finish {goal} fighters with a draw-cut")
		},
		{
			["string"] = "Streak",
			["gsub"] = nil,
			["(%d%d%d)"] = "Streak",
			["^,"] = 13,
			["fromUniversalTime"] = 300,
			["at"] = 800,
			["Text"] = mark("Reach a kill streak of {goal}")
		},
		{
			["string"] = "Dailies",
			["gsub"] = nil,
			["(%d%d%d)"] = "Daily",
			["^,"] = 6,
			["fromUniversalTime"] = 300,
			["at"] = 800,
			["Text"] = mark("Finish {goal} daily quests")
		}
	}
}
local config_12 = {
	["string"] = "Christmas2026",
	["Land {goal} kicks"] = nil,
	[282] = nil,
	[254] = nil,
	[255] = nil,
	[256] = nil,
	[257] = nil,
	["Name"] = mark("CHRISTMAS"),
	["Released"] = function(param_6: number) --[[ Line: 293 ]]
		--[[
		Upvalues:
			[1] = Christmas
		--]]
		return Christmas.released(param_6)
	end,
	["Starts"] = DateTime.fromUniversalTime(2026, 12, 1, 0).UnixTimestamp,
	["Ends"] = DateTime.fromUniversalTime(2027, 1, 1, 0).UnixTimestamp,
	["Colour"] = Color3.fromRGB(40, 165, 90),
	["Quests"] = {
		{
			["string"] = "Bots",
			["gsub"] = nil,
			["(%d%d%d)"] = "BotKill",
			["^,"] = 250,
			["lifetimeCount"] = 10,
			["fromUniversalTime"] = 1000,
			["at"] = 2500,
			["Text"] = mark("Defeat {goal} bots")
		},
		{
			["string"] = "Limbs",
			["gsub"] = nil,
			["(%d%d%d)"] = "Sever",
			["^,"] = 500,
			["lifetimeCount"] = 10,
			["fromUniversalTime"] = 1000,
			["at"] = 2500,
			["Text"] = mark("Cut off {goal} limbs")
		},
		{
			["string"] = "Heads",
			["gsub"] = nil,
			["(%d%d%d)"] = "HeadKill",
			["^,"] = 125,
			["lifetimeCount"] = 15,
			["fromUniversalTime"] = 1500,
			["at"] = 3750,
			["Text"] = mark("Kill {goal} with a cut to the head")
		},
		{
			["string"] = "DrawKills",
			["gsub"] = nil,
			["(%d%d%d)"] = "DrawKill",
			["^,"] = 125,
			["lifetimeCount"] = 15,
			["fromUniversalTime"] = 1500,
			["at"] = 3750,
			["Text"] = mark("Finish {goal} fighters with a draw-cut")
		},
		{
			["string"] = "Streak",
			["gsub"] = nil,
			["(%d%d%d)"] = "Streak",
			["^,"] = 25,
			["lifetimeCount"] = 20,
			["fromUniversalTime"] = 2000,
			["at"] = 5000,
			["Text"] = mark("Reach a kill streak of {goal}")
		},
		{
			["string"] = "Players",
			["gsub"] = nil,
			["(%d%d%d)"] = "Kill",
			["^,"] = 25,
			["lifetimeCount"] = 20,
			["fromUniversalTime"] = 2000,
			["at"] = 5000,
			["Text"] = mark("Defeat {goal} players")
		},
		{
			["string"] = "Dailies",
			["gsub"] = nil,
			["(%d%d%d)"] = "Daily",
			["^,"] = 50,
			["lifetimeCount"] = 25,
			["fromUniversalTime"] = 2500,
			["at"] = 6250,
			["Text"] = mark("Finish {goal} daily quests")
		},
		{
			["string"] = "Exotic",
			["gsub"] = nil,
			["(%d%d%d)"] = "ExoticKill",
			["^,"] = 12,
			["lifetimeCount"] = 30,
			["fromUniversalTime"] = 3000,
			["at"] = 7500,
			["Assists"] = "Effect.FallingSnow",
			["Text"] = mark("Defeat {goal} Exotic bots")
		}
	}
}
__set_list(v_3, 1, {config_11, config_12})
config.SEASONAL = v_3
local entry = {}

for index, Key in config.DAILY do
	entry[Key.Key] = Key
end

local entryTable = {}

for index_2, Key_2 in config.LONG do
	entryTable[Key_2.Key] = Key_2
end

local function daily(self_2: string?) --[[ Line: 316 ]]
	--[[
	Upvalues:
		[1] = entry
	--]]
	if self_2 then
		return entry[self_2]
	else
		return nil
	end
end
config.daily = daily

local function long(self_3: string?) --[[ Line: 320 ]]
	--[[
	Upvalues:
		[1] = entryTable
	--]]
	if self_3 then
		return entryTable[self_3]
	else
		return nil
	end
end
config.long = long

local function number(self_4: number) --[[ Line: 327 ]]
	local v_4 = math.max(self_4, 0) + 0.5
	local v_5 = math.floor(v_4)
	local v_6 = tostring(v_5)
	v_5 = string.reverse((string.gsub(string.reverse(v_6), "(%d%d%d)", "%1,")))
	return string.gsub(v_5, "^,", "")
end
config.number = number

local function describe(self_5: string, param_7: number, param_8: string?) --[[ Line: 334 ]]
	--[[
	Upvalues:
		[1] = Lang
		[2] = config
	--]]
	return Lang.text(param_8, self_5, {
		["Goal"] = nil,
		["goal"] = config.number(param_7)
	})
end
config.describe = describe

local entryState = {
	"I",
	"II",
	"III",
	"IV",
	"V",
	"VI",
	"VII"
}

local function tierName(self_6, param_9: number, param_10: string?) --[[ Line: 341 ]]
	--[[
	Upvalues:
		[1] = Lang
		[2] = entryState
	--]]
	return Lang.text(param_10, self_6.Name) .. " " .. (entryState[param_9] or tostring(param_9))
end
config.tierName = tierName

local function today() --[[ Line: 346 ]]
	local v_7 = os.time() / 86400
	return math.floor(v_7)
end
config.today = today

local function offerFor(self_7: number, value: number) --[[ Line: 353 ]]
	--[[
	Upvalues:
		[1] = config
	--]]
	local random = Random.new(self_7 * 4099 + value * 7)
	local collection = table.clone(config.DAILY)

	for index_3 = #collection, 2, -1 do
		local amount = random:NextInteger(1, index_3)
		collection[index_3] = collection[amount]
		collection[amount] = collection[index_3]
	end

	local flagTable = {}
	local amount = 0

	for index_4, collection_2 in collection do
		if #flagTable >= config.OFFERED then
			break
		end

		if collection_2.Players then
			if config.PLAYERS_MOST > amount then
				amount = amount + 1
				table.insert(flagTable, collection_2.Key)
			end
		else
			table.insert(flagTable, collection_2.Key)
		end
	end

	return flagTable
end
config.offerFor = offerFor

local function bonusProgress(self_8) --[[ Line: 379 ]]
	--[[
	Upvalues:
		[1] = entry
	--]]
	local _, Offered

	if type(self_8) == "table" then
		Offered = type(self_8.Offered) ~= "table" and {} or self_8.Offered
	else
		Offered = {}
	end

	local Done

	if type(self_8) == "table" then
		Done = type(self_8.Done) ~= "table" and {} or self_8.Done
	else
		Done = {}
	end

	for index_5, Offered_2 in Offered do
		if not entry[Offered_2] then
			continue
		end

		local value_2 = value_2 + 1

		if Done[Offered_2] == true then
			local value_3 = value_3 + 1
		end
	end

	return 0, 0
end
config.bonusProgress = bonusProgress

local function bonusesEarned(self_9, param_11) --[[ Line: 400 ]]
	local DailyBonus

	if type(self_9) == "table" then
		DailyBonus = type(self_9.DailyBonus) ~= "number" and 0 or self_9.DailyBonus
	else
		DailyBonus = 0
	end

	local v_8 = type(param_11) == "number" and param_11 > 0 and 1 or 0
	return math.max(DailyBonus, v_8)
end
config.bonusesEarned = bonusesEarned

local function shows(self_10, param_12: number) --[[ Line: 408 ]]
	local flag_2

	if self_10.Live == false then
		flag_2 = false
	else
		flag_2 = self_10.Released == nil and true or self_10.Released(param_12)
	end

	return flag_2
end
config.shows = shows

local function current(self_11: number) --[[ Line: 413 ]]
	--[[
	Upvalues:
		[1] = config
	--]]
	for index_6, Starts in config.SEASONAL do
		if not config.shows(Starts, self_11) or (Starts.Starts > self_11 or self_11 >= Starts.Ends) then
			continue
		end

		return Starts
	end

	return nil
end
config.current = current

local function nextEvent(self_12: number) --[[ Line: 424 ]]
	--[[
	Upvalues:
		[1] = config
	--]]
	for index_7, Starts_2 in config.SEASONAL do
		if not config.shows(Starts_2, self_12) or (self_12 >= Starts_2.Starts or Starts_3 ~= nil and Starts_2.Starts >= Starts_3.Starts) then
			continue
		end

		local Starts_3 = Starts_2
	end

	return nil
end
config.nextEvent = nextEvent

local function seasonal(self_13: string?) --[[ Line: 434 ]]
	--[[
	Upvalues:
		[1] = config
	--]]
	for index_8, Key_3 in config.SEASONAL do
		if Key_3.Key ~= self_13 then
			continue
		end

		return Key_3
	end

	return nil
end
config.seasonal = seasonal

local function unlockedBy(self_14: string, param_13: string?) --[[ Line: 445 ]]
	--[[
	Upvalues:
		[1] = config
		[2] = Lang
	--]]
	for index_9, Tiers in config.LONG do
		for index_10, Unlock in Tiers.Tiers do
			if Unlock.Unlock ~= self_14 then
				continue
			end

			return Lang.text(param_13, "permanent quest {name}", {
				["tier"] = nil,
				["name"] = config.tierName(Tiers, index_10, param_13)
			})
		end
	end

	for index_11, Quests in config.SEASONAL do
		for index_12, Unlock_2 in Quests.Quests do
			if Unlock_2.Unlock ~= self_14 then
				continue
			end

			return Lang.text(param_13, "{event} event quest", {
				["lifetimeCount"] = nil,
				["event"] = Lang.text(param_13, Quests.Name)
			})
		end
	end

	return nil
end
config.unlockedBy = unlockedBy

return config
