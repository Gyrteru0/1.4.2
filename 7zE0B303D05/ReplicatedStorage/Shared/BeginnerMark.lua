-- [[ game.ReplicatedStorage.Shared.BeginnerMark ]]
-- Decompiled with x2125.xyz
local ArenaLayout = require(script.Parent.ArenaLayout)
local state_table = {
	["YELLOW"] = Color3.fromRGB(255, 205, 0),
	["GREEN"] = Color3.fromRGB(0, 150, 70),
	["OUTLINE"] = Color3.fromRGB(24, 24, 22),
	["ASPECT"] = 1.3
}

local function edges(value: number) --[[ Line: 37 ]]
	local value_2 = value / 0.5
	return value_2 * 0.25, value_2 * 0.38 + 0.62
end

local function strips(self: number?) --[[ Line: 42 ]]
	--[[
	Upvalues:
		[1] = state_table
	--]]
	local value_3 = math.max(2, self or 12)
	local v_1 = {}

	for index = 0, value_3 - 1 do
		local value_4 = index / value_3 * 0.5
		local value_5 = (index + 1) / value_3 * 0.5
		local value_6 = (value_4 + value_5) / 2 / 0.5
		local value_7 = value_6 * 0.25
		local value_8 = value_6 * 0.38 + 0.62
		local size_data = {
			["table"] = nil,
			["insert"] = nil,
			["GREEN"] = nil,
			["strips"] = nil,
			["type"] = nil,
			["Color"] = state_table.YELLOW,
			["X"] = value_4,
			["Y"] = value_7,
			["Width"] = value_5 - value_4,
			["Height"] = value_8 - value_7
		}
		table.insert(v_1, size_data)
		size_data = {
			["table"] = nil,
			["insert"] = nil,
			["GREEN"] = nil,
			["strips"] = nil,
			["type"] = nil,
			["Color"] = state_table.GREEN,
			["X"] = 1 - value_5,
			["Y"] = value_7,
			["Width"] = value_5 - value_4,
			["Height"] = value_8 - value_7
		}
		table.insert(v_1, size_data)
	end

	return v_1
end
state_table.strips = strips

local function isBeginner(self_2: number?) --[[ Line: 57 ]]
	--[[
	Upvalues:
		[1] = ArenaLayout
	--]]
	local flag

	if type(self_2) == "number" then
		flag = self_2 < ArenaLayout.Beginners.UnderLevel
	else
		flag = false
	end

	return flag
end
state_table.isBeginner = isBeginner

return state_table
