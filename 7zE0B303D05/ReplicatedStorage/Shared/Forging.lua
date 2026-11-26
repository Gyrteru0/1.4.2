-- [[ game.ReplicatedStorage.Shared.Forging ]]
-- Decompiled with x2125.xyz
local mark = require(script.Parent.Lang).mark
local config = {
	["Looks"] = {
		"Hamon",
		"CleanWrap",
		"BlackCord",
		"GoldCollar",
		"Lacquered",
		"Sageo",
		"Groove",
		"Kuro",
		"Gold",
		"Openwork",
		"WhiteCord",
		"Gleaming",
		"WhiteSaya",
		"RedSaya",
		"RedCord",
		"WhiteFittings",
		"Menuki",
		"Tassel",
		"SayaMetal",
		"Mokko",
		"EdgeGlow",
		"PaleGold",
		"Lightning",
		"CrimsonEdge",
		"Muramasa"
	},
	["LevelsPerRank"] = 5,
	["LengthStep"] = 0.1
}
config.Ranks = {
	{
		["Mokko"] = "Tamahagane",
		["WhiteSaya"] = nil,
		["WhiteFittings"] = nil,
		["RedSaya"] = 0.025,
		["Ranks"] = true,
		[""] = true,
		["Upgrade"] = mark("+2.5% walk speed"),
		["Text"] = mark("Mirror polish, wavy temper line, clean bandages.")
	},
	{
		["Mokko"] = "Karasu",
		["WhiteSaya"] = nil,
		["WhiteFittings"] = nil,
		["math"] = 2,
		["Rank "] = true,
		["reward"] = true,
		["LevelsPerRank"] = true,
		["Upgrade"] = mark("Store 2 dashes"),
		["Text"] = mark("Black cord, gold collar, lacquered sheath.")
	},
	{
		["Mokko"] = "Nagare",
		["WhiteSaya"] = nil,
		["WhiteFittings"] = nil,
		["tostring"] = nil,
		["DashCharges"] = true,
		["levelFor"] = true,
		["Upgrade"] = mark("Blade length 2.9 studs"),
		["Text"] = mark("A groove down each side, red cord on the sheath."),
		["ExtraLength"] = config.LengthStep
	},
	{
		["Mokko"] = "Kuro",
		["WhiteSaya"] = nil,
		["WhiteFittings"] = nil,
		["RedSaya"] = 0.025,
		["ExtraLength"] = true,
		["Upgrade"] = mark("+2.5% walk speed"),
		["Text"] = mark("Dark forged steel, black sheath.")
	},
	{
		["Mokko"] = "Kogane",
		["WhiteSaya"] = nil,
		["WhiteFittings"] = nil,
		["SkinBase"] = true,
		["WalkBonus"] = true,
		["Upgrade"] = mark("Quick wipe: both sides at once"),
		["Text"] = mark("Gold guard, collar and pommel.")
	},
	{
		["Mokko"] = "Mikazuki",
		["WhiteSaya"] = nil,
		["WhiteFittings"] = nil,
		["tostring"] = nil,
		["PoiseRegenBonus"] = true,
		["QuickWipe"] = true,
		["HealOnHit"] = true,
		["DrawStyles"] = true,
		["Upgrade"] = mark("Blade length 3.0 studs"),
		["Text"] = mark("Gleaming silver, crescent-moon guard, white cord and sheath."),
		["ExtraLength"] = config.LengthStep
	},
	{
		["Mokko"] = "Hayate",
		["WhiteSaya"] = nil,
		["WhiteFittings"] = nil,
		["math"] = 3,
		["CleanWrap"] = true,
		["Upgrade"] = mark("Store 3 dashes"),
		["Text"] = mark("White metal fittings.")
	},
	{
		["Mokko"] = "Sakura",
		["WhiteSaya"] = nil,
		["WhiteFittings"] = nil,
		["RedSaya"] = 0.025,
		["strikesFor"] = 0.25,
		["QuickWipe"] = false,
		["Hamon"] = true,
		["BlackCord"] = true,
		["GoldCollar"] = true,
		["HealOnHit"] = false,
		["PoiseOnHit"] = true,
		["Lacquered"] = true,
		["Upgrade"] = mark("+2.5% walk speed, 25% faster poise recovery"),
		["Text"] = mark("Red cord, cherry-blossom ornaments, black tassel, red sheath with metal bands.")
	},
	{
		["Mokko"] = "Meito",
		["WhiteSaya"] = nil,
		["WhiteFittings"] = nil,
		["tostring"] = nil,
		["CleanWrap"] = false,
		["Kuro"] = true,
		["Sageo"] = true,
		["Groove"] = true,
		["Upgrade"] = mark("Blade length 3.1 studs"),
		["Text"] = mark("Pale gold fittings, four-lobed guard, faint red glow on the edge."),
		["ExtraLength"] = config.LengthStep
	},
	{
		["Mokko"] = "Muramasa",
		["WhiteSaya"] = nil,
		["WhiteFittings"] = nil,
		["Store 2 dashes"] = 15,
		["Nagare"] = 6,
		["Openwork"] = true,
		["Gold"] = true,
		["Hamon"] = false,
		["WhiteCord"] = true,
		["Upgrade"] = mark("Each hit that draws blood: +15 blood, +6 poise"),
		["Text"] = mark("Dark blade, crimson edge, red lightning.")
	}
}
config.MaxRank = #config.Ranks

local function reward(self: number) --[[ Line: 191 ]]
	--[[
	Upvalues:
		[1] = mark
		[2] = config
	--]]
	return self <= 0 and {
		"Nanashi",
		["Nanashi"] = nil,
		["Upgrade"] = nil,
		["Upgrade"] = mark("No upgrades"),
		["Text"] = mark("Old bandages, a plain brown sheath.")
	} or (config.Ranks[self] or {
		nil,
		["Nanashi"] = "",
		["Upgrade"] = "",
		["Name"] = "Rank " .. self
	})
end
config.reward = reward

local function levelFor(self_2: number) --[[ Line: 199 ]]
	--[[
	Upvalues:
		[1] = config
	--]]
	return self_2 * config.LevelsPerRank
end
config.levelFor = levelFor

local function upTo(self_3: number) --[[ Line: 204 ]]
	--[[
	Upvalues:
		[1] = config
	--]]
	local MaxRank = config.MaxRank
	local state_table = {
		["DashCharges"] = 0,
		["ExtraLength"] = 0,
		["WalkBonus"] = 0,
		["PoiseRegenBonus"] = 0,
		["QuickWipe"] = false,
		["DrawStyles"] = false,
		["HealOnHit"] = 0,
		["PoiseOnHit"] = 0,
		["Hamon"] = false,
		["CleanWrap"] = false,
		["BlackCord"] = false,
		["GoldCollar"] = false,
		["Lacquered"] = false,
		["Sageo"] = false,
		["Groove"] = false,
		["Kuro"] = false,
		["Gold"] = false,
		["Openwork"] = false,
		["WhiteCord"] = false,
		["RedCord"] = false,
		["Menuki"] = false,
		["Tassel"] = false,
		["SayaMetal"] = false,
		["Mokko"] = false,
		["Gleaming"] = false,
		["WhiteSaya"] = false,
		["WhiteFittings"] = false,
		["RedSaya"] = false,
		["EdgeGlow"] = false,
		["CrimsonEdge"] = false,
		["PaleGold"] = false,
		["Lightning"] = false,
		["Muramasa"] = false
	}

	for index = 1, math.min(self_3, MaxRank) do
		local PoiseRegenBonusTable = config.reward(index)
		local DashCharges = PoiseRegenBonusTable.DashCharges or 0
		state_table.DashCharges = math.max(state_table.DashCharges, DashCharges)
		state_table.ExtraLength = state_table.ExtraLength + (PoiseRegenBonusTable.ExtraLength or 0)
		state_table.WalkBonus = state_table.WalkBonus + (PoiseRegenBonusTable.WalkBonus or 0)
		state_table.PoiseRegenBonus = state_table.PoiseRegenBonus + (PoiseRegenBonusTable.PoiseRegenBonus or 0)
		state_table.QuickWipe = state_table.QuickWipe or PoiseRegenBonusTable.QuickWipe == true
		state_table.DrawStyles = state_table.DrawStyles or PoiseRegenBonusTable.DrawStyles == true
		local v_1 = PoiseRegenBonusTable.HealOnHit or 0
		state_table.HealOnHit = math.max(state_table.HealOnHit, v_1)
		v_1 = PoiseRegenBonusTable.PoiseOnHit or 0
		state_table.PoiseOnHit = math.max(state_table.PoiseOnHit, v_1)

		for index_2, entry in config.Looks do
			local flag = PoiseRegenBonusTable[entry]

			if flag == true then
				state_table[entry] = true
			elseif flag == false then
				state_table[entry] = false
			end
		end
	end

	return state_table
end
config.upTo = upTo

local function lookKey(self_4: number) --[[ Line: 264 ]]
	return "R" .. tostring(self_4)
end
config.lookKey = lookKey

config.SkinBase = config.MaxRank

local function lengthStep(self_5: number) --[[ Line: 280 ]]
	--[[
	Upvalues:
		[1] = config
	--]]
	local v_2 = config.upTo(self_5).ExtraLength / config.LengthStep + 0.5
	return math.floor(v_2)
end
config.lengthStep = lengthStep

local function skinLooks(self_6, flag_2: number?) --[[ Line: 292 ]]
	--[[
	Upvalues:
		[1] = config
	--]]
	local v_3 = table.clone(config.upTo(config.SkinBase))

	for index_3, collection in self_6 do
		v_3[index_3] = collection
	end

	if flag_2 then
		v_3.Lightning = config.upTo(flag_2).Lightning
	end

	return v_3
end
config.skinLooks = skinLooks

local function skinKey(self_7, flag_3: number) --[[ Line: 308 ]]
	--[[
	Upvalues:
		[1] = config
	--]]
	local collectionTable = {}

	for index_4, collection_2 in self_7 do
		if not collection_2 then
			continue
		end

		table.insert(collectionTable, index_4)
	end

	table.sort(collectionTable)
	local v_4 = "L" .. tostring(config.lengthStep(flag_3))

	for index_5, collection_3 in collectionTable do
		v_4 = v_4 .. "+" .. collection_3
	end

	if config.upTo(flag_3).Lightning and not table.find(collectionTable, "Lightning") then
		v_4 = v_4 .. "+Lightning"
	end

	return v_4
end
config.skinKey = skinKey

local function keyFits(self_8: string, flag_4: number) --[[ Line: 329 ]]
	--[[
	Upvalues:
		[1] = config
	--]]
	if self_8 == config.lookKey(flag_4) then
		return true
	else
		local flag_5 = string.match(self_8, "^L(%d+)%+")

		if flag_5 == nil or tonumber(flag_5) ~= config.lengthStep(flag_4) then
			return false
		else
			return string.find(self_8, "+Lightning", 1, true) ~= nil == (config.upTo(flag_4).Lightning == true)
		end
	end
end
config.keyFits = keyFits

local function strikesFor(self_9: number) --[[ Line: 341 ]]
	return self_9 * 2 + 6
end
config.strikesFor = strikesFor

config.Heat = {
	["Cold"] = 0.11,
	["MarkWidth"] = 0.025,
	["GoodSpeed"] = 0.045,
	["MinGap"] = 0.62,
	["AnvilRange"] = 0.95,
	[121] = 0.42
}
config.Strike = {
	[125] = 0.38,
	[127] = 7,
	[129] = 13,
	[131] = 0.22
}
config.AnvilRange = 12
return config
