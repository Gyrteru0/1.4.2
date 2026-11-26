-- [[ game.ReplicatedStorage.Shared.PeaceMark ]]
-- Decompiled with x2125.xyz
local DuelMark = require(script.Parent.DuelMark)
local Fighting = require(script.Parent.Fighting)
local state_table = {
	["WHITE"] = Color3.fromRGB(246, 244, 238),
	["OUTLINE"] = Color3.fromRGB(24, 24, 22),
	["ASPECT"] = 1.2
}

local function bottom(value: number) --[[ Line: 44 ]]
	local value_2 = value / 0.5
	return math.clamp(value_2, 0, 1) ^ 0.6 * 0.5800000000000001 + 0.42
end

local function strips(self: number?) --[[ Line: 49 ]]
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
		local v_2 = math.clamp(value_6, 0, 1) ^ 0.6 * 0.5800000000000001 + 0.42
		local size_data = {
			["insert"] = nil,
			["strips"] = nil,
			["protects"] = 0,
			["Peaceful"] = nil,
			["GetAttribute"] = nil,
			["Color"] = state_table.WHITE,
			["X"] = value_4,
			["Width"] = value_5 - value_4,
			["Height"] = v_2
		}
		table.insert(v_1, size_data)
		size_data = {
			["insert"] = nil,
			["strips"] = nil,
			["protects"] = 0,
			["Peaceful"] = nil,
			["GetAttribute"] = nil,
			["Color"] = state_table.WHITE,
			["X"] = 1 - value_5,
			["Width"] = value_5 - value_4,
			["Height"] = v_2
		}
		table.insert(v_1, size_data)
	end

	return v_1
end
state_table.strips = strips

local function protects(self_2: userdata) --[[ Line: 62 ]]
	--[[
	Upvalues:
		[1] = Fighting
	--]]
	return Fighting.protects(Fighting.of(self_2))
end
state_table.protects = protects

local function isPeaceful(self_3: userdata) --[[ Line: 67 ]]
	--[[
	Upvalues:
		[1] = DuelMark
	--]]
	local flag

	if self_3:GetAttribute("Peaceful") == true then
		flag = not DuelMark.isDueling(self_3)
	else
		flag = false
	end

	return flag
end
state_table.isPeaceful = isPeaceful

return state_table
