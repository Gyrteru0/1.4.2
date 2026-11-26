-- [[ game.StarterPlayer.StarterPlayerScripts.Client.BodyMotion ]]
-- Decompiled with x2125.xyz
local ReplicatedStorage = game:GetService("ReplicatedStorage")
require(ReplicatedStorage:WaitForChild("Shared"):WaitForChild("Body"))
local v_1 = {}
local entry = setmetatable({}, {
	["ArmsLeft"] = "k"
})

local function set(self: userdata, param: number, param_2: number, param_3: number, param_4: number, param_5: number, param_6: number, param_7: number, param_8: number, param_9: number) --[[ Line: 31 ]]
	--[[
	Upvalues:
		[1] = entry
	--]]
	local flag = entry[self]

	if flag == nil then
		entry[self] = {
			nil,
			["Dash"] = nil,
			["Run"] = nil,
			["Body"] = nil,
			["Ahead"] = nil,
			["Across"] = nil,
			["Swing"] = nil,
			["Phase"] = nil,
			["Arms"] = nil,
			["Dash"] = param,
			["Run"] = param_2,
			["Body"] = param_3,
			["Ahead"] = param_4,
			["Across"] = param_5,
			["Swing"] = param_6,
			["Phase"] = param_7,
			["Arms"] = param_8,
			["ArmsLeft"] = param_9
		}
	else
		flag.Dash = param
		flag.Run = param_2
		flag.Body = param_3
		flag.Ahead = param_4
		flag.Across = param_5
		flag.Swing = param_6
		flag.Phase = param_7
		flag.Arms = param_8
		flag.ArmsLeft = param_9
	end
end
v_1.set = set

local function of(self_2: userdata) --[[ Line: 42 ]]
	--[[
	Upvalues:
		[1] = entry
	--]]
	return entry[self_2]
end
v_1.of = of

return v_1
