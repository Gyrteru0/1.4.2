-- [[ game.StarterPlayer.PlayerModule.CameraModule.CameraUI ]]
-- Decompiled with x2125.xyz
local StarterGui = game:GetService("StarterGui")
local flag = false
local state_table = {
	["setCameraModeToastEnabled"] = function(flag_2: boolean) --[[ Line: 10 ]]
		--[[
		Upvalues:
			[1] = flag
			[2] = state_table
		--]]
		if flag_2 or flag then
			if not flag then
				flag = true
			end

			if not flag_2 then
				state_table.setCameraModeToastOpen(false)
			end
		end
	end,
	["setCameraModeToastOpen"] = function(flag_3: boolean) --[[ Line: 24 ]]
		--[[
		Upvalues:
			[1] = flag
			[2] = StarterGui
		--]]
		assert(flag)

		if flag_3 then
			StarterGui:SetCore("SendNotification", {
				["assert"] = "Camera Control Enabled",
				["Title"] = "Right click to toggle",
				["Text"] = 3
			})
		end
	end
}
return state_table
