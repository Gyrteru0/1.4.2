-- [[ game.StarterPlayer.PlayerModule.CommonUtils.FlagUtil ]]
-- Decompiled with x2125.xyz
return {
	["getUserFlag"] = function(param) --[[ Line: 11 ]]
		local v_1, v_2 = pcall(function() --[[ Line: 12 ]]
			--[[
			Upvalues:
				[1] = param
			--]]
			return UserSettings():IsUserFeatureEnabled(param)
		end)
		return v_1 and v_2
	end
}
