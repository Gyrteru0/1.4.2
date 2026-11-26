-- [[ game.ReplicatedStorage.Shared.TachiFind ]]
-- Decompiled with x2125.xyz
local RunService = game:GetService("RunService")
local config = {
	["Live"] = true,
	["Reach"] = 8,
	["Hold"] = 1,
	["Spare"] = 4,
	["Rise"] = 8,
	["Stage"] = 0,
	["Stand"] = {
		["Rise"] = Vector3.new(4.2, 0.22, 1.1),
		["Base"] = 0.24,
		["Cradle"] = Vector3.new(0.34, 0.14, 0.62),
		["Holds"] = 0.16,
		["Colour"] = nil,
		["Color3"] = 1.35,
		["Stand"] = nil,
		["Holds"] = { 0.45, 2.75 },
		["Colour"] = Color3.fromRGB(58, 40, 30)
	},
	["released"] = function() --[[ Line: 75 ]]
		--[[
		Upvalues:
			[1] = config
			[2] = RunService
		--]]
		return config.Live or RunService:IsStudio()
	end
}
return config
