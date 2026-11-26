-- [[ game.ReplicatedStorage.Shared.Story ]]
-- Decompiled with x2125.xyz
local mark = require(script.Parent.Lang).mark
local LINESTable = {}
local v_1 = {}
local config = {
	["unlocked"] = "BurningBlade",
	["step"] = nil,
	["table"] = 10,
	["at"] = nil,
	["Name"] = mark("THE BURNING BLADE"),
	["Steps"] = {
		{
			["unlocked"] = "Rest",
			["Parent"] = nil,
			["Lang"] = 1000,
			["Text"] = mark("Take the road by the beginners\' ring and rest at THE FOOT OF THE HILL bonfire")
		},
		{
			["unlocked"] = "Merchant",
			["Parent"] = nil,
			["Lang"] = 1000,
			["Text"] = mark("Talk to the merchant by THE FOOT OF THE HILL")
		},
		{
			["unlocked"] = "Wax",
			["Parent"] = nil,
			["Lang"] = 1000,
			["Text"] = mark("Apply FLAMMABLE WAX from the ITEMS menu")
		},
		{
			["unlocked"] = "Light",
			["Parent"] = nil,
			["Lang"] = 1000,
			["Text"] = mark("Light the waxed blade in a flame stand outside the temple gate (Iai: X to show blade)")
		}
	}
}
__set_list(v_1, 1, {config})
LINESTable.LINES = v_1

local function line(self: string?) --[[ Line: 52 ]]
	--[[
	Upvalues:
		[1] = LINESTable
	--]]
	for index, Key in LINESTable.LINES do
		if Key.Key ~= self then
			continue
		end

		return Key
	end

	return nil
end
LINESTable.line = line

local function unlocked(self_2, flag) --[[ Line: 62 ]]
	local flag_2

	if type(flag) == "number" then
		flag_2 = (self_2.Level or 0) <= flag
	else
		flag_2 = false
	end

	return flag_2
end
LINESTable.unlocked = unlocked

local function step(self_3, flag_3: number?) --[[ Line: 67 ]]
	if type(flag_3) == "number" then
		return self_3.Steps[flag_3]
	else
		return nil
	end
end
LINESTable.step = step

local function at(self_4) --[[ Line: 72 ]]
	if type(self_4) == "table" then
		local Step = self_4.Step

		if type(Step) == "number" then
			return self_4.Step
		end
	end

	return 1
end
LINESTable.at = at

local function done(self_5, param) --[[ Line: 77 ]]
	--[[
	Upvalues:
		[1] = LINESTable
	--]]
	return LINESTable.at(param) > #self_5.Steps
end
LINESTable.done = done

return LINESTable
