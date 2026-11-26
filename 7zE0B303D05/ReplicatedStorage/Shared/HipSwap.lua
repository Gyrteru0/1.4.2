-- [[ game.ReplicatedStorage.Shared.HipSwap ]]
-- Decompiled with x2125.xyz
local Players = game:GetService("Players")
local RunService = game:GetService("RunService")
local DrawStyles = require(script.Parent.DrawStyles)
local SwordConfig = require(script.Parent.SwordConfig)
local state_table = {
	["ATTRIBUTE"] = "HipSide",
	["STARTED"] = "HipSwapAt",
	["released"] = function() --[[ Line: 41 ]]
		--[[
		Upvalues:
			[1] = SwordConfig
			[2] = RunService
		--]]
		return SwordConfig.HipSwap.Live == true and true or RunService:IsStudio()
	end
}

local function oneArmed(param: userdata) --[[ Line: 46 ]]
	return param:GetAttribute("Cut_RightArm") ~= nil and true or param:GetAttribute("Cut_LeftArm") ~= nil
end

local function inDojo(param_2: userdata) --[[ Line: 51 ]]
	--[[
	Upvalues:
		[1] = Players
	--]]
	local flag = Players:GetPlayerFromCharacter(param_2)
	local flag_2

	if flag == nil then
		flag_2 = false
	else
		flag_2 = flag:GetAttribute("InDojo") == true
	end

	return flag_2
end

local function mirrored(self: userdata?) --[[ Line: 56 ]]
	--[[
	Upvalues:
		[1] = state_table
		[2] = Players
	--]]
	local flag_3 = self ~= nil and state_table.released()

	if flag_3 then
		if self:GetAttribute(state_table.ATTRIBUTE) == "Right" and self:GetAttribute("DrawStyle") ~= "Dual" then
			local flag_4 = Players:GetPlayerFromCharacter(self)
			local flag_5

			if flag_4 == nil then
				flag_5 = false
			else
				flag_5 = flag_4:GetAttribute("InDojo") == true
			end

			flag_3 = not flag_5
		else
			flag_3 = false
		end
	end

	return flag_3
end
state_table.mirrored = mirrored

local function handSwap(self_2: userdata?) --[[ Line: 71 ]]
	--[[
	Upvalues:
		[1] = DrawStyles
	--]]
	local flag_6

	if self_2 == nil then
		flag_6 = false
	else
		flag_6 = DrawStyles.oneHanded(self_2:GetAttribute("DrawStyle"))
	end

	return flag_6
end
state_table.handSwap = handSwap

local function timeFor(self_3: userdata?) --[[ Line: 78 ]]
	--[[
	Upvalues:
		[1] = state_table
		[2] = SwordConfig
	--]]
	if state_table.handSwap(self_3) then
		return SwordConfig.TachiOne.SheathedSwapTime
	else
		return SwordConfig.HipSwap.Time
	end
end
state_table.timeFor = timeFor

local function blocked(self_4: userdata?) --[[ Line: 85 ]]
	--[[
	Upvalues:
		[1] = state_table
		[2] = Players
	--]]
	if not state_table.released() then
		return "Off"
	end

	if self_4 == nil then
		return "NoBody"
	end

	if self_4:GetAttribute("DrawStyle") == "Dual" then
		return "Dual"
	end

	if self_4:GetAttribute("Cut_RightArm") ~= nil and true or self_4:GetAttribute("Cut_LeftArm") ~= nil then
		return "OneHand"
	end

	if self_4:GetAttribute(state_table.STARTED) ~= nil then
		return "Swapping"
	end

	local flag_7 = Players:GetPlayerFromCharacter(self_4)

	if flag_7 == nil then
		local humanoid = false
	else
		local humanoid = flag_7:GetAttribute("InDojo") == true
	end

	if humanoid then
		return "Dojo"
	end

	local humanoid = self_4:FindFirstChildOfClass("Humanoid")
	return (humanoid == nil or humanoid.Health <= 0) and "Dead" or nil
end
state_table.blocked = blocked

return state_table
