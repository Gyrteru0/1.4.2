-- [[ game.StarterPlayer.StarterPlayerScripts.Client.Ping ]]
-- Decompiled with x2125.xyz
local Players = game:GetService("Players")
local RunService = game:GetService("RunService")
local UIState = require(script.Parent.UIState)
local entry = {
	{ 80, Color3.fromRGB(88, 214, 92) },
	{ 150, Color3.fromRGB(255, 152, 40) },
	{ 250, Color3.fromRGB(236, 56, 48) }
}
local flag = RunService:IsStudio()
local ofTable = {}

local function blend(param: userdata, param_2: userdata, value: number) --[[ Line: 55 ]]
	local value_2, value_4, value_5 = param:ToHSV()
	local value_3, value_6, value_7 = param_2:ToHSV()
	return Color3.fromHSV(value_2 + (value_3 - value_2) * value, value_4 + (value_6 - value_4) * value, value_5 + (value_7 - value_5) * value)
end

local function colourOf(self: number) --[[ Line: 62 ]]
	--[[
	Upvalues:
		[1] = entry
		[2] = blend
	--]]
	if self <= entry[1][1] then
		return entry[1][2]
	end

	for index = 2, #entry do
		local entryTable = entry[index - 1]
		local entryState = entry[index]

		if self > entryState[1] then
			continue
		end

		return blend(entryTable[2], entryState[2], (self - entryTable[1]) / (entryState[1] - entryTable[1]))
	end

	return entry[#entry][2]
end
ofTable.colourOf = colourOf

local function of(self_2: userdata) --[[ Line: 76 ]]
	local Ping = self_2:GetAttribute("Ping")

	if type(Ping) == "number" then
		return Ping
	else
		return nil
	end
end
ofTable.of = of

local function ofBody(self_3: userdata) --[[ Line: 82 ]]
	--[[
	Upvalues:
		[1] = Players
		[2] = ofTable
		[3] = flag
	--]]
	local Ping_2 = Players:GetPlayerFromCharacter(self_3)

	if Ping_2 then
		return ofTable.of(Ping_2)
	elseif flag then
		Ping_2 = self_3:GetAttribute("Ping")

		if type(Ping_2) == "number" then
			return Ping_2
		else
			return nil
		end
	else
		return nil
	end
end
ofTable.ofBody = ofBody

local function shown() --[[ Line: 95 ]]
	--[[
	Upvalues:
		[1] = UIState
	--]]
	return UIState.Settings.PlayerPing ~= false
end
ofTable.shown = shown

local function changed(capCallback: (...any) -> ...any) --[[ Line: 100 ]]
	--[[
	Upvalues:
		[1] = UIState
	--]]
	UIState.changed(function(flag_2) --[[ Line: 101 ]]
		--[[
		Upvalues:
			[1] = capCallback
		--]]
		if flag_2 == "PlayerPing" then
			capCallback()
		end
	end)
end
ofTable.changed = changed

return ofTable
