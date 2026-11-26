-- [[ game.ReplicatedStorage.Shared.Ghost ]]
-- Decompiled with x2125.xyz
local RunService = game:GetService("RunService")
local mark = require(script.Parent.Lang).mark
local ArenaLayout = require(script.Parent.ArenaLayout)
local config = {
	["Live"] = true,
	["released"] = function() --[[ Line: 43 ]]
		--[[
		Upvalues:
			[1] = config
			[2] = RunService
		--]]
		return config.Live or RunService:IsStudio()
	end,
	["FightLive"] = true,
	["fightReleased"] = function() --[[ Line: 51 ]]
		--[[
		Upvalues:
			[1] = config
			[2] = RunService
		--]]
		return config.FightLive or RunService:IsStudio()
	end,
	["switchedOff"] = function() --[[ Line: 59 ]]
		return game:GetService("ReplicatedStorage"):GetAttribute("BossOff") == true
	end,
	["Camp"] = {
		["Music"] = "HillFoot",
		["NightVolume"] = 20,
		["MusicVolume"] = 149,
		["fightTrack"] = 15,
		["Item"] = "Wagon",
		["dropOf"] = "Leathers"
	},
	["Wax"] = {
		["standSpots"] = "Item.Wax",
		["Glide"] = nil,
		["Magnitude"] = nil,
		["GlideFrom"] = 20,
		["math"] = nil,
		["max"] = 1.8,
		["groundAt"] = 0.5,
		["Arena"] = 134455519890791,
		["Terrain"] = 0.6,
		["NightVolume"] = 1509941164,
		["Temple"] = 6,
		["RaycastParams"] = 5,
		["Enum"] = 1800,
		["Include"] = 500,
		["Name"] = mark("FLAMMABLE WAX"),
		["Use"] = mark("Wax obtained from the old merchant at the foot of the hill."),
		["Lump"] = Color3.fromRGB(108, 44, 12)
	},
	["TempleBonfire"] = "Temple"
}
local collection = {
	{
		["X"] = nil,
		["Z"] = "Item",
		["standSpots"] = "Wax",
		["Glide"] = nil,
		["Magnitude"] = nil,
		["lifted"] = nil,
		["clamp"] = nil,
		["Owned"] = config.Wax.Key,
		["Name"] = config.Wax.Name,
		["Use"] = config.Wax.Use,
		["More"] = mark("Consumable, can be applied to your blades to make them flammable temporarily."),
		["Tag"] = mark("QUEST ITEM")
	}
}
local entry = {}

for index, collection_2 in collection do
	entry[collection_2.Owned] = collection_2
end

local function item(self: string) --[[ Line: 145 ]]
	--[[
	Upvalues:
		[1] = entry
	--]]
	return entry[self]
end
config.item = item

local function items() --[[ Line: 148 ]]
	--[[
	Upvalues:
		[1] = collection
	--]]
	return collection
end
config.items = items

config.TempleNight = {
	["Lerp"] = nil,
	["velocity"] = "rbxasset://sounds/temple_of_night.mp3",
	["Tip"] = 0.3,
	["CFrame"] = 3
}

local function nightTrack() --[[ Line: 185 ]]
	--[[
	Upvalues:
		[1] = config
		[2] = RunService
	--]]
	local TempleNight = config.TempleNight

	if TempleNight.Id then
		return "rbxassetid://" .. TempleNight.Id
	elseif RunService:IsStudio() then
		return TempleNight.StudioFile
	else
		return nil
	end
end
config.nightTrack = nightTrack

local function fightTrack() --[[ Line: 196 ]]
	--[[
	Upvalues:
		[1] = config
	--]]
	local Fight = config.Fight
	local flag

	if Fight.Music == "Night" then
		flag = config.nightTrack()

		if flag then
			return flag, Fight.NightVolume
		else
			return "rbxassetid://" .. Fight.OldMusic, Fight.MusicVolume
		end
	else
		return "rbxassetid://" .. tostring(Fight.Music), Fight.MusicVolume
	end
end
config.fightTrack = fightTrack

local configTable = {
	["Name"] = mark("VENGEFUL EMPRESS: IZANAMI"),
	["Drops"] = {
		{
			["Floor"] = "Sword.IzanamisWoe",
			["clawLine"] = 0.2
		}
	},
	["Ryo"] = 3000,
	["Bonus"] = {
		["Cock"] = 2000,
		["End"] = 60
	},
	["XP"] = 2000,
	["Blood"] = 2000,
	["PerPlayer"] = 0.5,
	["HitLoss"] = 100,
	["HitGap"] = 0.35,
	["HitRadius"] = 2.4,
	["HitTall"] = 6,
	["WakeAfter"] = 2.5,
	["Again"] = 120,
	["EmptyFor"] = 6,
	["ExitWait"] = 30,
	["Seal"] = 3,
	["PullIn"] = 8,
	["FogEvery"] = 10,
	["FogHeight"] = 16,
	["Wall"] = 40,
	["Dark"] = {
		["Hits"] = 0.32,
		["FlameReach"] = 0.36,
		["Catch"] = 0.4,
		["OutVolume"] = 0.44,
		["Lasts"] = 0.12,
		["FLAMMABLE WAX"] = 0.48,
		["Color3"] = 0.32,
		["fromRGB"] = 2
	},
	["Claws"] = {
		["Kind"] = "rbxassetid://134730028852014",
		["Glide"] = "GhostClaws",
		["QUEST ITEM"] = Vector3.new(1.727, -2.05, -0.035),
		["Volume"] = 180,
		["VENGEFUL EMPRESS: IZANAMI"] = 1.5
	},
	["Cape"] = {
		["Bonus"] = false,
		["Blood"] = nil,
		["Glide"] = "GhostCape",
		["VENGEFUL EMPRESS: IZANAMI"] = Vector3.new(4.098, 4.905, 2.507),
		["QUEST ITEM"] = Vector3.new(-0.119, -1.046, 0.875),
		["HitRadius"] = 0.45,
		["Meshes"] = { "rbxassetid://7738521523", "rbxassetid://7738521530" }
	},
	["Cloth"] = {
		["Seal"] = "rbxassetid://88050004137578",
		["FogEvery"] = 1.7,
		["Wall"] = nil,
		["HitRadius"] = 0.84,
		["Colour"] = Color3.fromRGB(235, 255, 240)
	}
}
local configState = {
	["Kind"] = "rbxassetid://121112841789756",
	["Glide"] = "GhostClawSlash",
	["Edges"] = 0,
	["Ease"] = 0.12,
	["Dark"] = 1.06,
	["Within"] = nil,
	["rbxassetid://134730028852014"] = 0.36,
	["GhostClaws"] = 0.07,
	["Worn"] = 0.14,
	["GhostCape"] = 0.16,
	["rbxassetid://7738521523"] = 0.24,
	["Cape"] = 0.22,
	["rbxassetid://88050004137578"] = 0.36,
	["Tile"] = nil,
	["Colour"] = nil,
	["Cloth"] = nil,
	["Owned"] = 0.85,
	["GhostClawSlash"] = 24,
	["Back"] = nil,
	["Grow"] = 1.5,
	["Time"] = 1.3,
	["Cool"] = nil,
	["RedHold"] = nil,
	["Hits"] = nil,
	["RedGone"] = nil,
	["Claws"] = {
		{
			["QUEST ITEM"] = nil,
			["BlackGone"] = 2.1,
			["At"] = CFrame.new(-2, 0, -1, 0, 1, 0, -1, 0, 0, 0, 0, 1)
		},
		{
			["QUEST ITEM"] = nil,
			["BlackGone"] = 2.52,
			["At"] = CFrame.new(0, 0, -1, 0, 1, 0, -1, 0, 0, 0, 0, 1)
		},
		{
			["QUEST ITEM"] = nil,
			["BlackGone"] = 2.1,
			["At"] = CFrame.new(2, 0, -1, 0, 1, 0, -1, 0, 0, 0, 0, 1)
		}
	},
	["Hot"] = Color3.fromRGB(205, 26, 36),
	["Red"] = Color3.fromRGB(150, 10, 18),
	["Deep"] = Color3.fromRGB(80, 4, 10),
	["Stroke"] = {
		["Burst"] = 0.45,
		["Haze"] = nil,
		["Smoke"] = nil,
		["Glow"] = {
			["Burst"] = 1,
			["Glow"] = 2.5,
			["HitRadius"] = 0.25
		},
		["Core"] = {
			["Burst"] = 0.45,
			["Glow"] = 3,
			["HitRadius"] = 0
		}
	},
	["Burst"] = {
		["QUEST ITEM"] = 0.03,
		["Speed"] = 48,
		["Gravity"] = 1.7,
		["Stretch"] = nil,
		["Life"] = 4,
		["Gone"] = 16,
		["VENGEFUL EMPRESS: IZANAMI"] = 0.28,
		["PerClaw"] = -3,
		["Glow"] = 3,
		["Wall"] = nil,
		["CFrame"] = nil,
		["Vector2"] = nil,
		["Speed"] = { 14, 39 },
		["Colour"] = Color3.fromRGB(230, 40, 48),
		["Fade"] = Color3.fromRGB(150, 10, 18),
		["Life"] = { 0.4, 0.9 }
	},
	["Haze"] = {
		["QUEST ITEM"] = 0.02,
		["Speed"] = 3,
		["VENGEFUL EMPRESS: IZANAMI"] = 7.7,
		["HitRadius"] = 0.25,
		["Vector2"] = 0.3,
		["Glow"] = 2.5,
		["Wall"] = nil,
		["Colour"] = Color3.fromRGB(150, 10, 18)
	},
	["Light"] = {
		["Glow"] = 4,
		["Height"] = 0.05,
		["In"] = 0.24,
		["Show"] = 22,
		["Wall"] = nil,
		["Colour"] = Color3.fromRGB(200, 16, 26)
	},
	["Smoke"] = {
		["QUEST ITEM"] = 0.12,
		["Cruise"] = 0.5,
		["Step"] = 4,
		["Keep"] = 4.2,
		["VENGEFUL EMPRESS: IZANAMI"] = nil,
		["Vector2"] = nil,
		["HitRadius"] = 0.2,
		["Wall"] = nil,
		["Size"] = { 1.7, 3.9 },
		["Life"] = { 0.45, 0.7 },
		["Colour"] = Color3.fromRGB(16, 12, 14)
	}
}
configTable.Slash = configState
configTable.Stands = {
	Vector2.new(-530, 190),
	Vector2.new(-662, 244),
	Vector2.new(-680, 178),
	Vector2.new(-614, 148)
}
configTable.Music = 103951531167313
configTable.OldMusic = 103951531167313
configTable.MusicVolume = 0.6
configTable.NightVolume = 2.4
configTable.Serene = {
	["Hand"] = 3.5,
	["Body"] = 2,
	["SwoopReach"] = 0.8,
	["Front"] = 0.25,
	["Within"] = 0.5,
	["ParryEarly"] = 4,
	["ParryReach"] = 2.5,
	["ParrySpeed"] = 24
}
configTable.Blink = {
	["NightVolume"] = 0.3,
	["In"] = nil,
	["Push"] = 0.35,
	["ReelLevel"] = 0.4,
	["QUEST ITEM"] = nil,
	["ReelFloor"] = 1.25,
	["Gone"] = { 0.7, 1.3 },
	["At"] = { 14, 22 }
}
configTable.Fly = {
	["ParrySpeed"] = 10.5,
	["Arc"] = 5.5,
	["NightVolume"] = nil,
	["Slow"] = 24,
	["Follow"] = 35,
	["rbxassetid://134730028852014"] = nil,
	["Pull"] = 0.15,
	["Jinks"] = 3,
	["DiveLead"] = 20,
	["AwayTime"] = 0.45,
	["AgainTime"] = 5,
	["SwoopReach"] = 1.1,
	["Wide"] = 6,
	["Narrow"] = 2,
	["Out"] = { 12, 18 },
	["Time"] = { 1, 1.7 }
}
configTable.Fade = {
	["PastKeep"] = nil,
	["PrepareFloor"] = nil,
	["NightVolume"] = 0.5,
	["DescendFrom"] = nil,
	["Push"] = 0.7,
	["Every"] = { 3, 7 },
	["Depth"] = { 0.45, 0.8 },
	["Hold"] = { 0.2, 0.7 }
}
local configData = {
	["require"] = 0.3333333333333333,
	["Hug"] = 0.25,
	["Mark"] = nil,
	["Spin"] = nil,
	["Dashes"] = nil,
	["DarkFor"] = nil,
	["Early"] = nil,
	["OpeningEarly"] = nil,
	["Stretch"] = 46,
	["Poise"] = 5.1,
	["ShakeMost"] = 0.4,
	["Scream"] = 0.18,
	["Hide"] = Vector3.new(2.33, -4.65, 0),
	["Tell"] = 0.6,
	["Recoil"] = 1.08,
	["Steer"] = nil,
	["Jinks"] = nil,
	["Commit"] = nil,
	["GlideKeep"] = 1.08,
	["Cycloid"] = 1.5,
	["Drop"] = 3,
	["Over"] = 0.35,
	["Sneak"] = 1.08,
	["Loom"] = 22,
	["Drain"] = 1.9,
	["Radius"] = 0.55,
	["Above"] = 6,
	["Contact"] = 1.5,
	["Delay"] = 3,
	["LeadMost"] = 0.45,
	["Track"] = 1.4,
	["Pick"] = 1.5,
	["Builds"] = {
		["Spin"] = 1,
		["Dashes"] = 0,
		["DarkFor"] = 0
	},
	["High"] = {
		["Sooner"] = 12,
		["NightVolume"] = 19,
		["Share"] = nil,
		["Players"] = 32,
		["Faster"] = 24,
		["Follow"] = 20,
		["Recoil"] = 0.45,
		["Pale"] = 7,
		["Wake"] = 0.5,
		["Onset"] = 0.5,
		["Arc"] = { 180, 260 }
	},
	["Side"] = {
		["Screech"] = 2,
		["NightVolume"] = 12,
		["rbxassetid://134730028852014"] = 0.6
	},
	["Weave"] = {
		["NightVolume"] = 17,
		["Push"] = 11,
		["Fall"] = 2,
		["Burst"] = 6,
		["rbxassetid://134730028852014"] = 0.3
	},
	["Swoop"] = {
		["Sounds"] = 0.45
	},
	["Cut"] = {
		["Sooner"] = 2,
		["LightsAt"] = 0,
		["LightsOver"] = 0,
		["Ghostly"] = 25,
		["SoundsAt"] = 9,
		["Fog"] = 6,
		["Wide"] = 12,
		["FogAt"] = 8,
		["Stretch"] = 52,
		["SilenceOver"] = 10,
		["DeathHold"] = 0.5,
		["ScreamAt"] = 14,
		["Sky"] = 0.6
	},
	["Body"] = { 2.6, 2 },
	["Glide"] = {
		["SwoopReach"] = 110,
		["NightVolume"] = 15,
		["Sooner"] = 4,
		["AwayTime"] = 0.45,
		["Follow"] = 36
	},
	["Box"] = {
		["FogSize"] = 3.14,
		["lifted"] = 0
	}
}
configTable.Claw = configData
local config_2 = {
	["Early"] = nil,
	["Ahead"] = nil,
	["On"] = nil,
	["WakeAt"] = nil,
	["Swoop"] = {
		["TurnAt"] = nil,
		["DiveAt"] = nil,
		["Power"] = 0.45,
		["Cock"] = {
			["Scream"] = 0.15,
			["SwoopReach"] = -1,
			["NightVolume"] = 1.3
		},
		["End"] = {
			["Scream"] = 0.35,
			["SwoopReach"] = 1.35,
			["NightVolume"] = 1.05
		}
	},
	["Jumpscare"] = {
		["TurnAt"] = nil,
		["DiveAt"] = nil,
		["Power"] = 0.72,
		["Cock"] = {
			["Scream"] = 2.8,
			["SwoopReach"] = 0.2,
			["NightVolume"] = 1.1
		},
		["End"] = {
			["Scream"] = 0.5,
			["SwoopReach"] = 2.6,
			["NightVolume"] = 0.5
		}
	},
	["Overhead"] = {
		["TurnAt"] = nil,
		["DiveAt"] = nil,
		["Power"] = 0.5,
		["Haunt"] = -1.57,
		["Cock"] = {
			["Scream"] = -0.5,
			["SwoopReach"] = 0,
			["NightVolume"] = -0.42
		},
		["End"] = {
			["Scream"] = 0.5,
			["SwoopReach"] = 0,
			["NightVolume"] = -0.42
		}
	},
	["Hug"] = {
		["TurnAt"] = nil,
		["DiveAt"] = nil,
		["Power"] = 0.62,
		["Haunt"] = -1.57,
		["Cock"] = {
			["Scream"] = 0.3,
			["SwoopReach"] = -1,
			["NightVolume"] = 1.57
		},
		["End"] = {
			["Scream"] = -0.6,
			["SwoopReach"] = 1.9,
			["NightVolume"] = 1.57
		}
	}
}
configTable.Chops = config_2
configTable.Scream = {
	[416] = true,
	["Owned"] = 0.28,
	[418] = 2.2,
	[420] = 0,
	[421] = 0,
	[422] = 0.8,
	["DescendFrom"] = 2.2,
	["Recoil"] = 35,
	[423] = 45,
	[425] = 60,
	[426] = 0.8
}
configTable.Sneak = {
	[429] = 0.45,
	["AwayTime"] = 0.08,
	[431] = 1.2,
	[433] = 60,
	["ParrySpeed"] = 4.8,
	[435] = 0.45,
	[436] = 2,
	["Stretch"] = 130,
	["SilenceOver"] = 12,
	["Recoil"] = 3.2,
	[439] = 50,
	[441] = 0.05,
	[442] = 12,
	["Jinks"] = 0.45,
	[443] = 0.15,
	["Poise"] = 6.6,
	[445] = nil,
	["Cycloid"] = {
		[447] = 32,
		["rbxassetid://134730028852014"] = 1.2,
		["FogAt"] = 16,
		[448] = 5.4
	}
}
configTable.Jumpscare = {
	[431] = nil,
	["Drop"] = 6,
	["ShakeMost"] = 0.2,
	[452] = 1.5,
	[435] = 0.42,
	["Scream"] = 0.28,
	[425] = 0.9,
	["Hide"] = { 0.7, 1.2 }
}
configTable.Contact = {
	[455] = 20,
	[456] = 60,
	[457] = 2.6,
	[458] = 3.6,
	[460] = 1.6
}
configTable.Track = {
	[464] = 0,
	["Wake"] = 0.25,
	[465] = 18,
	["Stretch"] = 45
}
configTable.Pick = {
	["None"] = 0.35,
	[428] = 0.15,
	[451] = 0.2,
	["Ahead"] = 0.15,
	[469] = 0.15
}
configTable.Unlit = {
	[472] = 30,
	[474] = 0.75,
	[476] = 0.55,
	[471] = nil,
	["Pick"] = {
		["None"] = 0.35,
		[428] = 0.1,
		[451] = 0.2,
		["Ahead"] = 0.2,
		[469] = 0.15
	}
}
configTable.Rounds = {
	["Poise"] = nil,
	["Grow"] = 4.5,
	[452] = 1,
	[435] = 0.28,
	["NightVolume"] = 0.25,
	["Gap"] = { 0.35, 0.85 }
}
configTable.Switch = { 2, 3 }
configTable.Enrage = {
	[484] = 0.5,
	[485] = 3,
	["DescendFrom"] = 1.4,
	[486] = 0.8,
	[487] = 0.75,
	[476] = 0.6,
	["SwoopReach"] = 0.6,
	["Haze"] = nil,
	["Smoke"] = nil,
	[488] = nil,
	["Hits"] = nil,
	["Glow"] = Color3.fromRGB(110, 185, 255),
	["Core"] = Color3.fromRGB(105, 165, 245),
	["Pale"] = Color3.fromRGB(140, 180, 235),
	["Light"] = Color3.fromRGB(150, 205, 255)
}
local config_3 = {
	[491] = 84864462000645,
	[435] = nil,
	[493] = nil,
	[494] = 9114571613,
	[496] = 6695868929,
	[490] = 84864462000645,
	[498] = nil,
	["None"] = 119649752030605,
	[500] = 128346939874929,
	[502] = 101359410446176,
	[504] = 133955573194661,
	[506] = 5748255473,
	["Tell"] = {
		["None"] = 5748255473,
		[428] = 84864462000645,
		[451] = 133955573194661,
		[509] = 6905186559,
		["Ahead"] = 131858408278304
	},
	["Onset"] = {
		[84864462000645] = 0.75,
		[6905186559] = 0.04,
		[133955573194661] = 0.5
	},
	["Laugh"] = { 91272160888434, 138509108279317, 9114571613 }
}
configTable.Sounds = config_3
configTable.Hear = 200
config.Fight = configTable
local config_4 = {
	["Item"] = nil,
	[519] = 5,
	[520] = 2.5,
	[521] = false,
	[522] = false,
	[523] = 10,
	[524] = 11.5,
	[526] = false,
	[527] = 12,
	[528] = 4,
	[529] = 18,
	[530] = 2,
	[531] = false,
	["Depth"] = nil,
	[532] = 1,
	[533] = 24.25,
	[535] = 25,
	[536] = nil,
	["PastKeep"] = 2,
	[516] = nil,
	["Look"] = {
		[538] = nil,
		[539] = -0.35,
		["Hits"] = 0,
		["FlameReach"] = 0.72,
		["Lasts"] = 0.48,
		["RedHold"] = 2.4,
		[541] = 0,
		[542] = nil,
		[543] = nil,
		[544] = Vector3.new(70, 22, 70),
		[546] = 20,
		["Dusk"] = {
			[539] = -1.1,
			["FlameReach"] = 1.18,
			[550] = 18.5,
			[552] = 19.6
		},
		["FogColour"] = Color3.fromRGB(111, 122, 119),
		["UnlitColour"] = Color3.fromRGB(44, 42, 40)
	},
	["Slash"] = {
		[555] = 3,
		["Sooner"] = 3
	},
	["Sky"] = {
		[557] = true,
		[558] = 19.5,
		[560] = 19.7,
		[562] = 21,
		[564] = 21.5,
		[566] = 2,
		[567] = 1000,
		["ParrySpeed"] = 350,
		[555] = -1,
		[448] = 5,
		[570] = 70,
		[572] = 1.1,
		[573] = 0.1,
		[574] = nil,
		[428] = nil,
		["After"] = {
			["AwayTime"] = 0.2,
			["Sooner"] = 40,
			["Faster"] = 6
		},
		["Scream"] = {
			["QUEST ITEM"] = 22.25,
			["Tip"] = 1.6,
			["AgainTime"] = 0.06,
			[580] = 5
		}
	},
	["Sounds"] = {
		[582] = nil,
		[583] = nil,
		[584] = 5748255473,
		[585] = 72900530111998,
		[587] = 5748255473,
		[428] = 84864462000645,
		["None"] = 119649752030605,
		["Whispers"] = { 79028898635420, 77944375052598 },
		["Hum"] = { 139090255801447, 128403319571587 }
	}
}
config.Haunt = config_4

local function dropOf(self_2: string) --[[ Line: 1194 ]]
	--[[
	Upvalues:
		[1] = config
	--]]
	for index_2, Chance in config.Fight.Drops do
		if Chance.Item ~= self_2 then
			continue
		end

		return config.Fight, Chance.Chance
	end

	return nil, nil
end
config.dropOf = dropOf

local function standSpots() --[[ Line: 1205 ]]
	--[[
	Upvalues:
		[1] = config
	--]]
	return table.clone(config.Fight.Stands)
end
config.standSpots = standSpots

local function glideOf(param: string, value: vector, value_2: vector, value_3: number, param_2: vector?) --[[ Line: 1222 ]]
	--[[
	Upvalues:
		[1] = config
	--]]
	local position = param == "Fly" and (param_2 or Vector3.new(0, 0, 0)) or (value_3 <= 0 and Vector3.new(0, 0, 0) or (value_2 - value) / value_3)
	local Fly = config.Fight.Fly
	local value_4 = position.Magnitude / Fly.GlideFrom
	return position, Fly.Glide * math.max(1, value_4)
end

local entryTable = {}
local raycastParams = nil

local function groundCell(value_5: number, value_6: number) --[[ Line: 1242 ]]
	--[[
	Upvalues:
		[1] = entryTable
		[2] = ArenaLayout
		[3] = raycastParams
	--]]
	local v_1 = value_5 * 100003 + value_6
	local flag_2 = entryTable[v_1]

	if flag_2 then
		return flag_2
	end

	local v_2 = (value_5 + 0.5) * 3
	local v_3 = (value_6 + 0.5) * 3
	local value_7 = ArenaLayout.groundAt(v_2, v_3)
	local v_4 = workspace:FindFirstChild("Arena")

	if v_4 == nil then
		return value_7
	end

	if raycastParams == nil then
		local v_6 = { workspace.Terrain }

		for index_3, Name in v_4:GetChildren() do
			if Name.Name == "Temple" then
				continue
			end

			table.insert(v_6, Name)
		end

		v_4 = RaycastParams.new()
		v_4.FilterType = Enum.RaycastFilterType.Include
		v_4.FilterDescendantsInstances = v_6
		v_4.RespectCanCollide = true
		raycastParams = v_4
	end

	local v_6 = value_7 + 90
	local position_2 = workspace:Raycast(Vector3.new(v_2, v_6, v_3), Vector3.new(0, -94, 0), raycastParams)

	if position_2 then
		value_7 = math.max(value_7, position_2.Position.Y)
	end

	entryTable[v_1] = value_7
	return value_7
end

local function groundUnder(value_8: number, value_9: number) --[[ Line: 1280 ]]
	--[[
	Upvalues:
		[1] = groundCell
	--]]
	local value_10 = value_8 / 3 - 0.5
	local value_11 = value_9 / 3 - 0.5
	local value_12 = math.floor(value_10)
	local value_13 = math.floor(value_11)
	local value_14 = value_10 - value_12
	value_10 = value_11 - value_13
	value_11 = groundCell(value_12, value_13)
	local value_15 = groundCell(value_12 + 1, value_13)
	local value_16 = groundCell(value_12, value_13 + 1)
	local value_17 = groundCell(value_12 + 1, value_13 + 1)
	return (value_11 * (1 - value_14) + value_15 * value_14) * (1 - value_10) + (value_16 * (1 - value_14) + value_17 * value_14) * value_10
end

config.groundUnder = groundUnder

local function lifted(X: vector, value_18: number?) --[[ Line: 1292 ]]
	--[[
	Upvalues:
		[1] = groundUnder
		[2] = config
	--]]
	local flag_3 = groundUnder(X.X, X.Z) + (value_18 or config.Fight.Fly.Floor)

	if X.Y >= flag_3 then
		return X
	end

	return Vector3.new(X.X, flag_3, X.Z)
end

local onPath = nil

local function at(self_3: string, param_3: vector, param_4: vector, value_19: number, value_20: number, value_21: number, param_5: vector?, param_6: vector?, param_7: number?, value_22: number?) --[[ Line: 1299 ]]
	--[[
	Upvalues:
		[1] = onPath
		[2] = config
		[3] = groundUnder
	--]]
	local X_2 = onPath(self_3, param_3, param_4, value_19, value_20, value_21, param_5, param_6)

	if value_20 > 0 then
		local param_8 = (value_21 - value_19) / value_20
		local amount = math.clamp(param_8, 0, 1)
	else
		local amount = 1
	end

	local param_8 = param_7 or config.Fight.Fly.Floor
	local value_23 = param_8 + ((value_22 or config.Fight.Fly.Floor) - param_8) * amount * amount * (3 - amount * 2)

	if self_3 ~= "Fly" and self_3 ~= "Charge" then
		return X_2
	end

	local amount = groundUnder(X_2.X, X_2.Z) + (value_23 or config.Fight.Fly.Floor)

	if X_2.Y >= amount then
		return X_2
	end

	return Vector3.new(X_2.X, amount, X_2.Z)
end
config.at = at

onPath = function(flag_4: string, value_24: vector, value_25: vector, value_26: number, value_27: number, value_28: number, value_29: vector?, value_30: vector?) --[[ Line: 1307 ]]
	--[[
	Upvalues:
		[1] = config
	--]]
	local value_31 = value_28 - value_26 - value_27

	if value_31 <= 0 or (value_27 <= 0 or flag_4 ~= "Fly" and flag_4 ~= "Charge") then
		if value_27 > 0 then
			local value_32 = (value_28 - value_26) / value_27
			local amount_2 = math.clamp(value_32, 0, 1)
		else
			local amount_2 = 1
		end

		if flag_4 == "Hold" then
			return value_24
		end

		if flag_4 ~= "Fly" then
			if flag_4 == "Rise" or flag_4 == "Float" then
				local amount_2 = amount_2 * amount_2 * (3 - amount_2 * 2)
			end

			return value_24:Lerp(value_25, amount_2)
		end

		local value_32 = (value_29 or Vector3.new(0, 0, 0)) * value_27
		local Coast = (value_30 or Vector3.new(0, 0, 0)) * value_27
		local Fly_2 = amount_2 * amount_2
		local position_3 = amount_2 * amount_2 * amount_2
		return value_24 * (position_3 * 2 - Fly_2 * 3 + 1) + value_32 * (position_3 - Fly_2 * 2 + amount_2) + value_25 * (Fly_2 * 3 - position_3 * 2) + Coast * (position_3 - Fly_2)
	end

	local position_3 = flag_4 == "Fly" and (value_30 or Vector3.new(0, 0, 0)) or (value_27 <= 0 and Vector3.new(0, 0, 0) or (value_25 - value_24) / value_27)
	local Fly_2 = config.Fight.Fly
	local amount_2 = position_3.Magnitude / Fly_2.GlideFrom
	local value_33 = Fly_2.Glide * math.max(1, amount_2)
	local Coast = config.Fight.Fly.Coast

	if value_31 <= Coast then
		return value_25 + position_3 * value_31
	end

	amount_2 = -value_33 * (value_31 - Coast)
	return value_25 + position_3 * (Coast + (1 - math.exp(amount_2)) / value_33)
end

local function velocity(self_4: string, value_34: vector, value_35: vector, value_36: number, value_37: number, value_38: number, value_39: vector?, value_40: vector?) --[[ Line: 1332 ]]
	--[[
	Upvalues:
		[1] = config
	--]]
	if self_4 == "Hold" or value_37 <= 0 then
		return Vector3.new(0, 0, 0)
	else
		local value_41 = value_38 - value_36 - value_37
		local position_4, Fly_3, value_45, value_42

		if value_41 > 0 and (self_4 == "Fly" or self_4 == "Charge") then
			position_4 = self_4 == "Fly" and (value_40 or Vector3.new(0, 0, 0)) or (value_37 <= 0 and Vector3.new(0, 0, 0) or (value_35 - value_34) / value_37)
			Fly_3 = config.Fight.Fly
			value_42 = position_4.Magnitude / Fly_3.GlideFrom
			local value_43 = Fly_3.Glide * math.max(1, value_42)
			local Coast_2 = config.Fight.Fly.Coast

			if value_41 <= Coast_2 then
				return position_4
			end

			local value_44 = -value_43 * (value_41 - Coast_2)
			return position_4 * math.exp(value_44)
		else
			value_45 = (value_38 - value_36) / value_37
			position_4 = math.clamp(value_45, 0, 1)

			if self_4 == "Fly" then
				value_45 = (value_39 or Vector3.new(0, 0, 0)) * value_37
				value_42 = (value_40 or Vector3.new(0, 0, 0)) * value_37
				Fly_3 = position_4 * position_4
				return (value_34 * (Fly_3 * 6 - position_4 * 6) + value_45 * (Fly_3 * 3 - position_4 * 4 + 1) + value_35 * (position_4 * 6 - Fly_3 * 6) + value_42 * (Fly_3 * 3 - position_4 * 2)) / value_37
			elseif self_4 == "Rise" or self_4 == "Float" then
				return (value_35 - value_34) * (position_4 * 6 - position_4 * 6 * position_4) / value_37
			else
				return (value_35 - value_34) / value_37
			end
		end
	end
end
config.velocity = velocity

config.Shoulder = Vector3.new(1.5, 0.75, 0)

local function clawPoint(self_5: number, value_46: number, value_47: number, value_48: number, value_49: number) --[[ Line: 1363 ]]
	--[[
	Upvalues:
		[1] = config
	--]]
	local Tip = config.Fight.Claw.Tip
	local v_7 = self_5 * config.Shoulder.X
	local vector3 = Vector3.new(v_7, config.Shoulder.Y, config.Shoulder.Z)
	local value_50 = self_5 * Tip.X
	local value_51 = Vector3.new(value_50, Tip.Y, Tip.Z) - vector3
	return vector3 + CFrame.Angles(value_46, self_5 * value_47, self_5 * value_48):VectorToWorldSpace(value_51 * value_49)
end
config.clawPoint = clawPoint

local function clawLine(self_6: number, value_52: number, value_53: number, value_54: number, value_55: number?) --[[ Line: 1376 ]]
	--[[
	Upvalues:
		[1] = config
	--]]
	local Claws = config.Fight.Claws
	local Box = config.Fight.Claw.Box
	local v_8 = self_6 * config.Shoulder.X
	local vector3_2 = Vector3.new(v_8, config.Shoulder.Y, config.Shoulder.Z)
	local value_56 = self_6 * Claws.At.X
	local value_57 = Vector3.new(value_56, Claws.At.Y, Claws.At.Z) * Claws.Size - vector3_2
	value_56 = Box.Length / 2
	local value_58 = CFrame.Angles(value_52, self_6 * value_53, self_6 * value_54) * CFrame.Angles(0, self_6 * (value_55 or 0), 0)
	local v_9 = vector3_2 + value_58:VectorToWorldSpace(value_57 + Vector3.new(0, value_56, 0))
	local value_59 = value_56 + Box.More
	return v_9, vector3_2 + value_58:VectorToWorldSpace(value_57 - Vector3.new(0, value_59, 0))
end
config.clawLine = clawLine

local function spin(self_7: number) --[[ Line: 1395 ]]
	local value_60 = math.clamp(self_7, 0, 1)
	return 1 - (1 - value_60) ^ 3 * (value_60 * 3 + 1)
end
config.spin = spin

local function chop(self_8: string, param_9: number) --[[ Line: 1402 ]]
	--[[
	Upvalues:
		[1] = config
	--]]
	local Cock = config.Fight.Chops[self_8] or config.Fight.Chops.Swoop
	local value_61 = math.clamp(param_9, 0, 1)
	local value_62 = value_61 * value_61 * (3 - value_61 * 2)
	return Cock.Cock.Swing + (Cock.End.Swing - Cock.Cock.Swing) * value_62, Cock.Cock.Turn + (Cock.End.Turn - Cock.Cock.Turn) * value_62, Cock.Cock.Out + (Cock.End.Out - Cock.Cock.Out) * value_62
end
config.chop = chop

return config
