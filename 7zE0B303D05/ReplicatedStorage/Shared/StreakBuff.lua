-- [[ game.ReplicatedStorage.Shared.StreakBuff ]]
-- Decompiled with x2125.xyz
local Names = require(script.Parent.Names)
local SwordConfig = require(script.Parent.SwordConfig)
local handlers = {
	["steps"] = function(value) --[[ Line: 30 ]]
		--[[
		Upvalues:
			[1] = SwordConfig
		--]]
		local StreakBuff = SwordConfig.StreakBuff

		if type(value) ~= "number" or value < StreakBuff.Every then
			return 0
		end

		local v_1 = value / StreakBuff.Every
		local v_2 = math.floor(v_1)
		return math.min(v_2, StreakBuff.Steps)
	end,
	["stepShare"] = function(flag) --[[ Line: 40 ]]
		--[[
		Upvalues:
			[1] = SwordConfig
			[2] = Names
		--]]
		local StreakBuff_2 = SwordConfig.StreakBuff
		local Rarity

		if type(flag) == "string" then
			Rarity = Names.get(flag)
		else
			Rarity = nil
		end

		return Rarity and StreakBuff_2.Rarity[Rarity.Rarity] or StreakBuff_2.Share
	end,
	["share"] = function(value_2, value_3) --[[ Line: 48 ]]
		--[[
		Upvalues:
			[1] = handlers
		--]]
		return handlers.steps(value_2) * handlers.stepShare(value_3)
	end
}
return handlers
