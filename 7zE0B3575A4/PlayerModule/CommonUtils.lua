-- [[ game.StarterPlayer.PlayerModule.CommonUtils ]]
-- Decompiled with x2125.xyz
local config = {
	["_mocks"] = {},
	["mock"] = function(param, param_2) --[[ Line: 16 ]]
		--[[
		Upvalues:
			[1] = config
		--]]
		config._mocks[param] = param_2
	end,
	["get"] = function(flag: string) --[[ Line: 20 ]]
		--[[
		Upvalues:
			[1] = config
		--]]
		if config._mocks[flag] then
			return require(config._mocks[flag])
		end

		if script:FindFirstChild(flag) then
			return require(script:FindFirstChild(flag))
		end

		local v_1 = "Util does not exist: " .. flag
		assert(false, v_1)
	end
}
return config
