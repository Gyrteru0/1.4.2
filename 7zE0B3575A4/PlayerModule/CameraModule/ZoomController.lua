-- [[ game.StarterPlayer.PlayerModule.CameraModule.ZoomController ]]
-- Decompiled with x2125.xyz
local Popper = require(script:WaitForChild("Popper"))
local clamp = math.clamp
local exp = math.exp
local min = math.min
local max = math.max
local CameraMinZoomDistance = nil
local CameraMaxZoomDistance = nil
local localPlayer = game:GetService("Players").LocalPlayer
assert(localPlayer)

local function updateBounds() --[[ Line: 24 ]]
	--[[
	Upvalues:
		[1] = CameraMinZoomDistance
		[2] = localPlayer
		[3] = CameraMaxZoomDistance
	--]]
	CameraMinZoomDistance = localPlayer.CameraMinZoomDistance
	CameraMaxZoomDistance = localPlayer.CameraMaxZoomDistance
end

CameraMinZoomDistance = localPlayer.CameraMinZoomDistance
localPlayer:GetPropertyChangedSignal("CameraMinZoomDistance"):Connect(updateBounds)
localPlayer:GetPropertyChangedSignal("CameraMaxZoomDistance"):Connect(updateBounds)
local newTable = {}
newTable.__index = newTable

local function new(self: number, param: number, param_2: number, param_3: number) --[[ Line: 39 ]]
	--[[
	Upvalues:
		[1] = clamp
		[2] = newTable
	--]]
	local v_1 = clamp(param, param_2, param_3)
	return setmetatable({
		nil,
		["CameraMinZoomDistance"] = nil,
		["CameraMaxZoomDistance"] = 0,
		["freq"] = nil,
		["x"] = nil,
		["v"] = nil,
		["freq"] = self,
		["x"] = v_1,
		["minValue"] = param_2,
		["maxValue"] = param_3,
		["goal"] = v_1
	}, newTable)
end
newTable.new = new

local function Step(self_2, value: number) --[[ Line: 51 ]]
	--[[
	Upvalues:
		[1] = exp
	--]]
	local value_2 = self_2.freq * 2 * math.pi
	local v = self_2.v
	local minValue = self_2.minValue
	local v_2 = self_2.maxValue
	local goal = self_2.goal
	local value_3 = goal - self_2.x
	local value_4 = value_2 * value
	local value_5 = exp(-value_4)
	local flag = goal + (v * value - value_3 * (value_4 + 1)) * value_5
	local amount = ((value_3 * value_2 - v) * value_4 + v) * value_5

	if flag < minValue then
		v_2 = minValue
		amount = 0
	elseif v_2 < flag then
		amount = 0
	else
		v_2 = flag
	end

	self_2.x = v_2
	self_2.v = amount
	return v_2
end
newTable.Step = Step

local newTable_2 = newTable.new(4.5, 12.5, 0.5, localPlayer.CameraMaxZoomDistance)

local function stepTargetZoom(value_6: number, value_7: number, param_4: number, param_5: number) --[[ Line: 89 ]]
	--[[
	Upvalues:
		[1] = clamp
	--]]
	local v_3 = clamp(value_6 + value_7 * (value_6 * 0.0375 + 1), param_4, param_5)
	return v_3 < 1 and (value_7 <= 0 and param_4 and param_4 or 1) or v_3
end

local param_6 = 0
return {
	["Update"] = function(param_7: number, value_8: userdata, value_9) --[[ Line: 101 ]]
		--[[
		Upvalues:
			[1] = newTable_2
			[2] = param_6
			[3] = CameraMinZoomDistance
			[4] = CameraMaxZoomDistance
			[5] = clamp
			[6] = max
			[7] = Popper
			[8] = min
		--]]
		local amount_3

		if newTable_2.goal > 1 then
			local goal_2 = newTable_2.goal
			local amount_2 = param_6
			local CameraMinZoomDistance_2 = CameraMinZoomDistance
			local CameraMaxZoomDistance_2 = CameraMaxZoomDistance
			amount_3 = clamp(goal_2 + amount_2 * (goal_2 * 0.0375 + 1), CameraMinZoomDistance_2, CameraMaxZoomDistance_2)
			CameraMaxZoomDistance_2 = max(newTable_2.x, amount_3 < 1 and (amount_2 <= 0 and CameraMinZoomDistance_2 and CameraMinZoomDistance_2 or 1) or amount_3)
			amount_3 = Popper(value_8 * CFrame.new(0, 0, 0.5), CameraMaxZoomDistance_2 - 0.5, value_9) + 0.5
		else
			amount_3 = (1 / 0)
		end

		newTable_2.minValue = 0.5
		newTable_2.maxValue = min(CameraMaxZoomDistance, amount_3)
		return newTable_2:Step(param_7)
	end,
	["GetZoomRadius"] = function() --[[ Line: 125 ]]
		--[[
		Upvalues:
			[1] = newTable_2
		--]]
		return newTable_2.x
	end,
	["SetZoomParameters"] = function(param_8, param_9) --[[ Line: 129 ]]
		--[[
		Upvalues:
			[1] = newTable_2
			[2] = param_6
		--]]
		newTable_2.goal = param_8
		param_6 = param_9
	end,
	["ReleaseSpring"] = function() --[[ Line: 134 ]]
		--[[
		Upvalues:
			[1] = newTable_2
		--]]
		newTable_2.x = newTable_2.goal
		newTable_2.v = 0
	end
}
