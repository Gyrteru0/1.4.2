-- [[ game.ReplicatedStorage.Shared.Path ]]
-- Decompiled with x2125.xyz
local Names = require(script.Parent.Names)
local Lang = require(script.Parent.Lang)
local mark = require(script.Parent.Lang).mark
local config = {
	["STATE"] = {
		["Best"] = true,
		["kindOf"] = true,
		["Event"] = true,
		["BotTier"] = true
	},
	["BEST"] = {
		["text"] = true,
		["Text"] = true
	}
}
local v_1 = {}
local configTable = {
	["rare"] = "Novice",
	["describe"] = nil,
	["reached"] = nil,
	[""] = nil,
	["Rarest so far: {rarity}"] = nil,
	["Name"] = mark("NOVICE"),
	["Line"] = mark("The first cuts."),
	["Reward"] = {
		["%d / %d"] = nil,
		["math"] = 300,
		["clamp"] = 5,
		["Unlocks"] = { "Outfit.GreenSamurai" }
	},
	["Steps"] = {
		{
			["rare"] = "Dojo",
			["CHAPTERS"] = nil,
			["table"] = "Tutorial",
			["find"] = 1,
			["math"] = 25,
			["unlockedBy"] = 50,
			["Text"] = mark("Finish the dojo tutorial")
		},
		{
			["rare"] = "FirstBot",
			["CHAPTERS"] = nil,
			["table"] = "BotKill",
			["find"] = 1,
			["math"] = 25,
			["unlockedBy"] = 50,
			["Text"] = mark("Defeat a bot")
		},
		{
			["rare"] = "FirstLimb",
			["CHAPTERS"] = nil,
			["table"] = "Sever",
			["find"] = 1,
			["math"] = 25,
			["unlockedBy"] = 50,
			["Text"] = mark("Cut off a limb")
		},
		{
			["rare"] = "FirstKick",
			["CHAPTERS"] = nil,
			["table"] = "Kick",
			["find"] = 1,
			["math"] = 25,
			["unlockedBy"] = 50,
			["Text"] = mark("Land a kick")
		},
		{
			["rare"] = "FirstWipe",
			["CHAPTERS"] = nil,
			["table"] = "Wipe",
			["find"] = 1,
			["math"] = 25,
			["unlockedBy"] = 50,
			["Text"] = mark("Wipe your blade clean")
		},
		{
			["rare"] = "FirstDraw",
			["CHAPTERS"] = nil,
			["table"] = "DrawKill",
			["find"] = 1,
			["math"] = 40,
			["unlockedBy"] = 100,
			["Text"] = mark("Finish a fighter with a draw-cut")
		},
		{
			["rare"] = "Bots5",
			["CHAPTERS"] = nil,
			["table"] = "BotKill",
			["find"] = 5,
			["math"] = 40,
			["unlockedBy"] = 100,
			["Text"] = mark("Defeat {goal} bots")
		},
		{
			["rare"] = "Level3",
			["CHAPTERS"] = nil,
			["table"] = "Level",
			["find"] = 3,
			["math"] = 50,
			["unlockedBy"] = 100,
			["Text"] = mark("Reach level {goal}")
		}
	}
}
local configState = {
	["rare"] = "Apprentice",
	["describe"] = nil,
	["reached"] = nil,
	[""] = nil,
	["Rarest so far: {rarity}"] = nil,
	["Name"] = mark("APPRENTICE"),
	["Line"] = mark("Learning to stay standing."),
	["Reward"] = {
		["%d / %d"] = nil,
		["math"] = 500,
		["clamp"] = 5,
		["Unlocks"] = { "Accessory.Tokugawa" }
	},
	["Steps"] = {
		{
			["rare"] = "Streak2",
			["CHAPTERS"] = nil,
			["table"] = "Streak",
			["find"] = 2,
			["math"] = 50,
			["unlockedBy"] = 150,
			["Text"] = mark("Reach a kill streak of {goal}")
		},
		{
			["rare"] = "Uncommon",
			["CHAPTERS"] = nil,
			["table"] = "BotTier",
			["find"] = 2,
			["math"] = 50,
			["unlockedBy"] = 150,
			["Text"] = mark("Defeat an {rarity} bot or rarer")
		},
		{
			["rare"] = "Limbs10",
			["CHAPTERS"] = nil,
			["table"] = "Sever",
			["find"] = 10,
			["math"] = 60,
			["unlockedBy"] = 150,
			["Text"] = mark("Cut off {goal} limbs")
		},
		{
			["rare"] = "FirstHead",
			["CHAPTERS"] = nil,
			["table"] = "HeadKill",
			["find"] = 1,
			["math"] = 60,
			["unlockedBy"] = 150,
			["Text"] = mark("Kill with a cut to the head")
		},
		{
			["rare"] = "Bonfires2",
			["CHAPTERS"] = nil,
			["table"] = "Bonfire",
			["find"] = 2,
			["math"] = 60,
			["unlockedBy"] = 150,
			["Text"] = mark("Light {goal} bonfires around the map")
		},
		{
			["rare"] = "Bots15",
			["CHAPTERS"] = nil,
			["table"] = "BotKill",
			["find"] = 15,
			["math"] = 80,
			["unlockedBy"] = 200,
			["Text"] = mark("Defeat {goal} bots")
		},
		{
			["rare"] = "Level5",
			["CHAPTERS"] = nil,
			["table"] = "Level",
			["find"] = 5,
			["math"] = 80,
			["unlockedBy"] = 200,
			["Text"] = mark("Reach level {goal}")
		},
		{
			["rare"] = "Forge1",
			["CHAPTERS"] = nil,
			["table"] = "ForgeRank",
			["find"] = 1,
			["math"] = 100,
			["unlockedBy"] = 250,
			["Text"] = mark("Forge your blade to rank {goal} at the forge")
		}
	}
}
local configData = {
	["rare"] = "Swordsman",
	["describe"] = nil,
	["reached"] = nil,
	[""] = nil,
	["Rarest so far: {rarity}"] = nil,
	["Name"] = mark("SWORDSMAN"),
	["Line"] = mark("A blade that others fear."),
	["Reward"] = {
		["%d / %d"] = nil,
		["math"] = 800,
		["clamp"] = 5,
		["Unlocks"] = { "Effect.FallingSakura" }
	},
	["Steps"] = {
		{
			["rare"] = "Streak3",
			["CHAPTERS"] = nil,
			["table"] = "Streak",
			["find"] = 3,
			["math"] = 80,
			["unlockedBy"] = 250,
			["Text"] = mark("Reach a kill streak of {goal}")
		},
		{
			["rare"] = "Rare",
			["CHAPTERS"] = nil,
			["table"] = "BotTier",
			["find"] = 3,
			["math"] = 80,
			["unlockedBy"] = 250,
			["Text"] = mark("Defeat a {rarity} bot or rarer")
		},
		{
			["rare"] = "Draws5",
			["CHAPTERS"] = nil,
			["table"] = "DrawKill",
			["find"] = 5,
			["math"] = 100,
			["unlockedBy"] = 300,
			["Text"] = mark("Finish {goal} fighters with a draw-cut")
		},
		{
			["rare"] = "Kicks10",
			["CHAPTERS"] = nil,
			["table"] = "Kick",
			["find"] = 10,
			["math"] = 80,
			["unlockedBy"] = 250,
			["Text"] = mark("Land {goal} kicks")
		},
		{
			["rare"] = "Wounds40",
			["CHAPTERS"] = nil,
			["table"] = "Wound",
			["find"] = 40,
			["math"] = 80,
			["unlockedBy"] = 250,
			["Text"] = mark("Wound fighters {goal} times")
		},
		{
			["rare"] = "Bonfires3",
			["CHAPTERS"] = nil,
			["table"] = "Bonfire",
			["find"] = 3,
			["math"] = 120,
			["unlockedBy"] = 350,
			["Text"] = mark("Light {goal} bonfires around the map")
		},
		{
			["rare"] = "Bots30",
			["CHAPTERS"] = nil,
			["table"] = "BotKill",
			["find"] = 30,
			["math"] = 120,
			["unlockedBy"] = 350,
			["Text"] = mark("Defeat {goal} bots")
		},
		{
			["rare"] = "Level10",
			["CHAPTERS"] = nil,
			["table"] = "Level",
			["find"] = 10,
			["math"] = 150,
			["unlockedBy"] = 400,
			["Text"] = mark("Reach level {goal}")
		}
	}
}
local config_2 = {
	["rare"] = "Samurai",
	["describe"] = nil,
	["reached"] = nil,
	[""] = nil,
	["Rarest so far: {rarity}"] = nil,
	["Name"] = mark("SAMURAI"),
	["Line"] = mark("The main ring is yours now."),
	["Reward"] = {
		["%d / %d"] = nil,
		["math"] = 1500,
		["clamp"] = 10,
		["Unlocks"] = { "Blood.Ink" }
	},
	["Steps"] = {
		{
			["rare"] = "Forge2",
			["CHAPTERS"] = nil,
			["table"] = "ForgeRank",
			["find"] = 2,
			["math"] = 150,
			["unlockedBy"] = 400,
			["Text"] = mark("Forge your blade to rank {goal}")
		},
		{
			["rare"] = "Streak5",
			["CHAPTERS"] = nil,
			["table"] = "Streak",
			["find"] = 5,
			["math"] = 150,
			["unlockedBy"] = 400,
			["Text"] = mark("Reach a kill streak of {goal}")
		},
		{
			["rare"] = "Epic",
			["CHAPTERS"] = nil,
			["table"] = "BotTier",
			["find"] = 4,
			["math"] = 150,
			["unlockedBy"] = 400,
			["Text"] = mark("Defeat an {rarity} bot or rarer")
		},
		{
			["rare"] = "Heads5",
			["CHAPTERS"] = nil,
			["table"] = "HeadKill",
			["find"] = 5,
			["math"] = 150,
			["unlockedBy"] = 400,
			["Text"] = mark("Kill {goal} with a cut to the head")
		},
		{
			["rare"] = "Limbs50",
			["CHAPTERS"] = nil,
			["table"] = "Sever",
			["find"] = 50,
			["math"] = 150,
			["unlockedBy"] = 400,
			["Text"] = mark("Cut off {goal} limbs")
		},
		{
			["rare"] = "Wipes20",
			["CHAPTERS"] = nil,
			["table"] = "Wipe",
			["find"] = 20,
			["math"] = 120,
			["unlockedBy"] = 350,
			["Text"] = mark("Wipe your blade clean {goal} times")
		},
		{
			["rare"] = "Bots60",
			["CHAPTERS"] = nil,
			["table"] = "BotKill",
			["find"] = 60,
			["math"] = 200,
			["unlockedBy"] = 500,
			["Text"] = mark("Defeat {goal} bots")
		},
		{
			["rare"] = "Level15",
			["CHAPTERS"] = nil,
			["table"] = "Level",
			["find"] = 15,
			["math"] = 200,
			["unlockedBy"] = 500,
			["Text"] = mark("Reach level {goal}")
		}
	}
}
local config_3 = {
	["rare"] = "Master",
	["describe"] = nil,
	["reached"] = nil,
	[""] = nil,
	["Rarest so far: {rarity}"] = nil,
	["Name"] = mark("MASTER"),
	["Line"] = mark("Few walk this far."),
	["Reward"] = {
		["%d / %d"] = nil,
		["math"] = 2000,
		["clamp"] = 10,
		["Unlocks"] = { "Effect.Blossom" }
	},
	["Steps"] = {
		{
			["rare"] = "Forge3",
			["CHAPTERS"] = nil,
			["table"] = "ForgeRank",
			["find"] = 3,
			["math"] = 250,
			["unlockedBy"] = 600,
			["Text"] = mark("Forge your blade to rank {goal}")
		},
		{
			["rare"] = "Streak7",
			["CHAPTERS"] = nil,
			["table"] = "Streak",
			["find"] = 7,
			["math"] = 250,
			["unlockedBy"] = 600,
			["Text"] = mark("Reach a kill streak of {goal}")
		},
		{
			["rare"] = "Legendary",
			["CHAPTERS"] = nil,
			["table"] = "BotTier",
			["find"] = 5,
			["math"] = 300,
			["unlockedBy"] = 800,
			["Text"] = mark("Defeat a {rarity} bot or rarer")
		},
		{
			["rare"] = "Draws20",
			["CHAPTERS"] = nil,
			["table"] = "DrawKill",
			["find"] = 20,
			["math"] = 250,
			["unlockedBy"] = 600,
			["Text"] = mark("Finish {goal} fighters with a draw-cut")
		},
		{
			["rare"] = "Bonfires4",
			["CHAPTERS"] = nil,
			["table"] = "Bonfire",
			["find"] = 4,
			["math"] = 250,
			["unlockedBy"] = 600,
			["Text"] = mark("Light {goal} bonfires around the map")
		},
		{
			["rare"] = "Bots100",
			["CHAPTERS"] = nil,
			["table"] = "BotKill",
			["find"] = 100,
			["math"] = 300,
			["unlockedBy"] = 800,
			["Text"] = mark("Defeat {goal} bots")
		},
		{
			["rare"] = "Level20",
			["CHAPTERS"] = nil,
			["table"] = "Level",
			["find"] = 20,
			["math"] = 300,
			["unlockedBy"] = 800,
			["Text"] = mark("Reach level {goal}")
		},
		{
			["rare"] = "Forge4",
			["CHAPTERS"] = nil,
			["table"] = "ForgeRank",
			["find"] = 4,
			["math"] = 400,
			["unlockedBy"] = 1000,
			["Text"] = mark("Forge your blade to rank {goal}")
		}
	}
}
local config_4 = {
	["rare"] = "Legend",
	["describe"] = nil,
	["reached"] = nil,
	[""] = nil,
	["Rarest so far: {rarity}"] = nil,
	["Name"] = mark("LEGEND"),
	["Line"] = mark("The end of the path."),
	["Reward"] = {
		["%d / %d"] = nil,
		["math"] = 5000,
		["clamp"] = 25,
		["Unlocks"] = { "Sword.Akayuki" }
	},
	["Steps"] = {
		{
			["rare"] = "Streak10",
			["CHAPTERS"] = nil,
			["table"] = "Streak",
			["find"] = 10,
			["math"] = 500,
			["unlockedBy"] = 1200,
			["Text"] = mark("Reach a kill streak of {goal}")
		},
		{
			["rare"] = "Heads25",
			["CHAPTERS"] = nil,
			["table"] = "HeadKill",
			["find"] = 25,
			["math"] = 400,
			["unlockedBy"] = 1000,
			["Text"] = mark("Kill {goal} with a cut to the head")
		},
		{
			["rare"] = "Limbs200",
			["CHAPTERS"] = nil,
			["table"] = "Sever",
			["find"] = 200,
			["math"] = 400,
			["unlockedBy"] = 1000,
			["Text"] = mark("Cut off {goal} limbs")
		},
		{
			["rare"] = "Level25",
			["CHAPTERS"] = nil,
			["table"] = "Level",
			["find"] = 25,
			["math"] = 500,
			["unlockedBy"] = 1200,
			["Text"] = mark("Reach level {goal}")
		},
		{
			["rare"] = "Forge5",
			["CHAPTERS"] = nil,
			["table"] = "ForgeRank",
			["find"] = 5,
			["math"] = 500,
			["unlockedBy"] = 1200,
			["Text"] = mark("Forge your blade to rank {goal}")
		},
		{
			["rare"] = "Mythic",
			["CHAPTERS"] = nil,
			["table"] = "BotTier",
			["find"] = 6,
			["math"] = 600,
			["unlockedBy"] = 1500,
			["Text"] = mark("Defeat a {rarity} bot or rarer")
		},
		{
			["rare"] = "Bots250",
			["CHAPTERS"] = nil,
			["table"] = "BotKill",
			["find"] = 250,
			["math"] = 600,
			["unlockedBy"] = 1500,
			["Text"] = mark("Defeat {goal} bots")
		},
		{
			["rare"] = "Streak15",
			["CHAPTERS"] = nil,
			["table"] = "Streak",
			["find"] = 15,
			["math"] = 800,
			["unlockedBy"] = 2000,
			["Text"] = mark("Reach a kill streak of {goal}")
		}
	}
}
__set_list(v_1, 1, {configTable, configState, configData, config_2, config_3, config_4})
config.CHAPTERS = v_1
config.STEPS = {}

for index, Steps in config.CHAPTERS do
	for index_2, entry in Steps.Steps do
		local v_2 = table.clone(entry)
		v_2.Number = #config.STEPS + 1
		v_2.Chapter = index
		v_2.Index = index_2
		table.insert(config.STEPS, v_2)
	end
end

config.TOTAL = #config.STEPS

local function step(self: number?) --[[ Line: 155 ]]
	--[[
	Upvalues:
		[1] = config
	--]]
	if type(self) == "number" then
		return config.STEPS[self]
	else
		return nil
	end
end
config.step = step

local function kindOf(self_2: string) --[[ Line: 160 ]]
	--[[
	Upvalues:
		[1] = config
	--]]
	return config.STATE[self_2] and "State" or (config.BEST[self_2] and "Best" or "Count")
end
config.kindOf = kindOf

local function describe(self_3, param: string?) --[[ Line: 167 ]]
	--[[
	Upvalues:
		[1] = Names
		[2] = Lang
		[3] = mark
	--]]
	if self_3.Event ~= "BotTier" then
		return Lang.text(param, self_3.Text, {
			["kindOf"] = nil,
			["goal"] = self_3.Goal
		})
	end

	local Name = Names.RARITIES[self_3.Goal]
	local v_3 = {
		["State"] = nil
	}
	local Name_2

	if Name then
		Name_2 = Name.Name
	else
		Name_2 = mark("rare")
	end

	v_3.rarity = Lang.text(param, Name_2)
	return Lang.text(param, self_3.Text, v_3)
end
config.describe = describe

local function reached(self_4, param_2: number) --[[ Line: 176 ]]
	return self_4.Goal <= param_2
end
config.reached = reached

local function progressText(self_5, value: number, flag: boolean?, param_3: string?) --[[ Line: 183 ]]
	--[[
	Upvalues:
		[1] = Names
		[2] = Lang
	--]]
	local Name_3, text

	if self_5.Event == "BotTier" then
		Name_3 = Names.RARITIES[value]
		text = not Name_3 and "" or Lang.text(param_3, Name_3.Name)

		if Name_3 == nil then
			local text_2 = ""
		elseif not flag then
			text = Lang.text(param_3, "Rarest so far: {rarity}", {
				["BEST"] = nil,
				["rarity"] = text
			})
		end

		if self_5.Goal <= value then
			return text, 1
		else
			return text, 0
		end
	elseif self_5.Event == "Tutorial" then
		text = ""

		if self_5.Goal <= value then
			return text, 1
		else
			return text, 0
		end
	else
		local v_4 = string.format("%d / %d", math.min(value, self_5.Goal), self_5.Goal)
		local v_5 = value / self_5.Goal
		return v_4, math.clamp(v_5, 0, 1)
	end
end
config.progressText = progressText

local function rarityOf(self_6: string?) --[[ Line: 197 ]]
	--[[
	Upvalues:
		[1] = Names
	--]]
	local Rarity

	if self_6 then
		Rarity = Names.get(self_6)
	else
		Rarity = nil
	end

	if Rarity == nil then
		return 0
	end

	for index_3, Name_4 in Names.RARITIES do
		if Name_4.Name ~= Rarity.Rarity then
			continue
		end

		return index_3
	end

	return 0
end
config.rarityOf = rarityOf

local function unlockedBy(self_7: string) --[[ Line: 212 ]]
	--[[
	Upvalues:
		[1] = config
	--]]
	for index_4, Reward in config.CHAPTERS do
		if not table.find(Reward.Reward.Unlocks or {}, self_7) then
			continue
		end

		return index_4, Reward.Name
	end

	return nil, nil
end
config.unlockedBy = unlockedBy

return config
