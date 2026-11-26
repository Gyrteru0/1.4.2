-- [[ game.StarterPlayer.PlayerModule.EngineInterface ]]
-- Decompiled with x2125.xyz
local Players = game:GetService("Players")
require(script.Parent:WaitForChild("CommonUtils"))
require(script.Parent.Types)
return {
	["update"] = function(engineInterface) --[[ Line: 20 ]]
		--[[
		Upvalues:
			[1] = Players
		--]]
		local engineInterface_2 = engineInterface.engineInterface
		local localPlayer = Players.LocalPlayer
		local character

		if localPlayer then
			character = localPlayer.Character
		else
			character = nil
		end

		local humanoid

		if character then
			humanoid = character:FindFirstChildOfClass("Humanoid")
		else
			humanoid = nil
		end

		if localPlayer ~= engineInterface_2.player or (character ~= engineInterface_2.character or humanoid ~= engineInterface_2.humanoid) then
			engineInterface_2.player = localPlayer
			engineInterface_2.character = character
			engineInterface_2.humanoid = humanoid
			engineInterface_2.characterChanged = true
		end
	end,
	["cleanDirty"] = function(engineInterface_3) --[[ Line: 39 ]]
		engineInterface_3.engineInterface.characterChanged = false
	end
}
