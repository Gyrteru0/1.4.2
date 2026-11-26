-- [[ game.StarterPlayer.PlayerModule.CameraModule.VRCameraTeleportDetector ]]
-- Decompiled with x2125.xyz
local state_table = {
	["JUMP_STUDS"] = 4,
	["SETTLED_STUDS"] = 1,
	["DEBOUNCE_SECONDS"] = 0.25,
	["shouldRecenter"] = function(flag: number?, flag_2: number, value: number?, value_2: number) --[[ Line: 29 ]]
		--[[
		Upvalues:
			[1] = state_table
		--]]
		if flag_2 <= state_table.JUMP_STUDS then
			return false
		elseif flag == nil or state_table.SETTLED_STUDS > flag then
			return value == nil or value_2 - value >= state_table.DEBOUNCE_SECONDS
		else
			return false
		end
	end
}
return state_table
