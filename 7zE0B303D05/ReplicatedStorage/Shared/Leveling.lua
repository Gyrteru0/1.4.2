-- [[ game.ReplicatedStorage.Shared.Leveling ]]
-- Decompiled with x2125.xyz
local BountyTable = {
	["XP"] = {
		8,
		["DummyKillByRarity"] = 25,
		["dummyKillXP"] = 100,
		["StreakFrom"] = 50,
		["Spins"] = 50,
		["dailySpins"] = 200
	}
}
BountyTable.XP.DummyKillByRarity = {
	["need"] = 50,
	["DoubleXP"] = 55,
	["xpScale"] = 60,
	["type"] = 70,
	["From"] = 85,
	["bounty"] = 100,
	["Wound"] = 150
}

local function dummyKillXP(self: string?) --[[ Line: 45 ]]
	--[[
	Upvalues:
		[1] = BountyTable
	--]]
	local v_1

	if self then
		v_1 = BountyTable.XP.DummyKillByRarity[self]
	else
		v_1 = nil
	end

	return v_1 or BountyTable.XP.DummyKill
end
BountyTable.dummyKillXP = dummyKillXP

BountyTable.KillCredit = 20
BountyTable.SpinsPerLevel = 4
BountyTable.WoundsPerLife = 6
BountyTable.Daily = {
	["Legendary"] = 1,
	["Exotic"] = 2,
	["SpinsPerLevel"] = 5
}

local function dailySpins(self_2: number) --[[ Line: 61 ]]
	--[[
	Upvalues:
		[1] = BountyTable
	--]]
	local Daily = BountyTable.Daily

	if Daily.StreakFrom <= self_2 then
		return Daily.StreakSpins
	else
		return Daily.Spins
	end
end
BountyTable.dailySpins = dailySpins

BountyTable.Higher = {
	[42] = 0.05,
	[44] = 1
}

local function need(self_3: number) --[[ Line: 74 ]]
	local v_2 = 1.1 ^ (math.max(self_3, 1) - 1) * 300 + 0.5
	return math.floor(v_2)
end
BountyTable.need = need

local function xpScale(self_4: (...any) -> ...any) --[[ Line: 81 ]]
	if self_4("DoubleXP") then
		local value = value * 2
	end

	if self_4("XPBoost") then
		local value = value * 1.5
	end

	return 1
end
BountyTable.xpScale = xpScale

BountyTable.Bounty = {
	[51] = 0.1,
	[53] = 2
}

local function bounty(self_5, value_2: number) --[[ Line: 107 ]]
	--[[
	Upvalues:
		[1] = BountyTable
	--]]
	local Bounty = BountyTable.Bounty

	if type(self_5) ~= "number" or (self_5 ~= self_5 or (self_5 < Bounty.From or (value_2 ~= value_2 or value_2 <= 0))) then
		return 0
	end

	local v_3 = self_5 * value_2 * Bounty.PerKill + 1e-6
	return math.floor(v_3)
end
BountyTable.bounty = bounty

return BountyTable
