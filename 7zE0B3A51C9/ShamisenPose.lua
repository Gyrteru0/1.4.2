-- [[ game.StarterPlayer.StarterPlayerScripts.Client.ShamisenPose ]]
-- Decompiled with x2125.xyz
local ReplicatedStorage = game:GetService("ReplicatedStorage")
local Shamisen = require(ReplicatedStorage:WaitForChild("Shared"):WaitForChild("Shamisen"))
local playingTable = {}
local entry = setmetatable({}, {
	["stateOf"] = "k"
})

local function stateOf(param: userdata) --[[ Line: 33 ]]
	--[[
	Upvalues:
		[1] = entry
		[2] = Shamisen
	--]]
	local flag = entry[param]

	if flag == nil then
		local state_table = {
			0,
			["Along"] = nil,
			["Goal"] = nil,
			["StrikeAt"] = (-1 / 0),
			["Posed"] = true,
			["Open"] = nil,
			["Along"] = Shamisen.Hold.Open,
			["Goal"] = Shamisen.Hold.Open
		}
		entry[param] = state_table
	end

	return flag
end

local function strikeOf(value: number) --[[ Line: 43 ]]
	if value < 0 then
		return 0
	end

	if value < 0.04 then
		return 1
	end

	local v_1 = 1 - (value - 0.04) / 0.16
	return math.max(0, v_1)
end

local function playing(self: userdata) --[[ Line: 53 ]]
	--[[
	Upvalues:
		[1] = Shamisen
	--]]
	return self:GetAttribute(Shamisen.PLAYING) == true
end
playingTable.playing = playing

local function step(self_2: userdata, value_2: number) --[[ Line: 59 ]]
	--[[
	Upvalues:
		[1] = playingTable
		[2] = entry
		[3] = Shamisen
	--]]
	local flag_2 = playingTable.playing(self_2)
	local StrikeAt = entry[self_2]

	if StrikeAt == nil then
		if not flag_2 then
			return 0, nil
		end

		StrikeAt = entry[self_2]

		if StrikeAt == nil then
			local stateTableState = {
				["Share"] = 0,
				["Goal"] = nil,
				["StrikeAt"] = nil,
				["Down"] = (-1 / 0),
				["Hold"] = true,
				["stateOf"] = nil,
				["Along"] = Shamisen.Hold.Open,
				["Goal"] = Shamisen.Hold.Open
			}
			entry[self_2] = stateTableState
		end
	end

	if flag_2 then
		local value_3 = StrikeAt.Share + value_2 / v_2
		local value_4 = math.min(1, value_3)
	else
		local value_3 = StrikeAt.Share - value_2 / v_2
		local value_4 = math.max(0, value_3)
	end

	StrikeAt.Share = value_4

	if StrikeAt.Share <= 0 and not flag_2 then
		entry[self_2] = nil
		return 0, nil
	end

	local value_4 = StrikeAt.Goal - StrikeAt.Along
	local value_3 = value_2 * 22
	StrikeAt.Along = StrikeAt.Along + value_4 * math.min(1, value_3)
	local value_5 = os.clock() - StrikeAt.StrikeAt

	if value_5 < 0 then
		local amount = 0
	elseif value_5 < 0.04 then
		local amount_2 = 1
	else
		local v_4 = 1 - (value_5 - 0.04) / 0.16
		local v_3 = math.max(0, v_4)
	end

	local v_4 = Shamisen.pose(StrikeAt.Along, Shamisen.Kneel.Ease, StrikeAt.Down)
	StrikeAt.Posed = v_4
	local Share = StrikeAt.Share
	return Share * Share * (3 - Share * 2), v_4
end
playingTable.step = step

local function note(self_3: userdata, param_2: number, param_3: boolean) --[[ Line: 82 ]]
	--[[
	Upvalues:
		[1] = entry
		[2] = Shamisen
	--]]
	local flag_3 = entry[self_3]

	if flag_3 == nil then
		local stateTableData = {
			0,
			["Along"] = nil,
			["Goal"] = nil,
			["StrikeAt"] = (-1 / 0),
			["Posed"] = true,
			["Open"] = nil,
			["Along"] = Shamisen.Hold.Open,
			["Goal"] = Shamisen.Hold.Open
		}
		entry[self_3] = stateTableData
	end

	flag_3.Goal = param_2
	flag_3.StrikeAt = os.clock()
	flag_3.Down = param_3
end
playingTable.note = note

local function hold(self_4: userdata, param_4: number) --[[ Line: 90 ]]
	--[[
	Upvalues:
		[1] = entry
		[2] = Shamisen
	--]]
	local flag_4 = entry[self_4]

	if flag_4 == nil then
		local stateTableTable = {
			0,
			["Along"] = nil,
			["Goal"] = nil,
			["StrikeAt"] = (-1 / 0),
			["Posed"] = true,
			["Open"] = nil,
			["Along"] = Shamisen.Hold.Open,
			["Goal"] = Shamisen.Hold.Open
		}
		entry[self_4] = stateTableTable
	end

	flag_4.Goal = param_4
end
playingTable.hold = hold

local function posed(self_5: userdata) --[[ Line: 95 ]]
	--[[
	Upvalues:
		[1] = entry
	--]]
	local Posed = entry[self_5]

	if Posed then
		return Posed.Posed
	else
		return nil
	end
end
playingTable.posed = posed

local function share(self_6: userdata) --[[ Line: 101 ]]
	--[[
	Upvalues:
		[1] = entry
	--]]
	local Share_2 = entry[self_6]
	return not Share_2 and 0 or Share_2.Share
end
playingTable.share = share

return playingTable
