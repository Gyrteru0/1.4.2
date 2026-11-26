-- [[ game.StarterPlayer.StarterPlayerScripts.Client.AimChart ]]
-- Decompiled with x2125.xyz
local Shared = game:GetService("ReplicatedStorage"):WaitForChild("Shared")
local Body = require(Shared.Body)
local Pose = require(Shared.Pose)
local drawPointTable = {
	["CENTRE"] = Vector3.new(0.32, 0.22, -1.24)
}
local entry = {}

for index = 0, 16 do
	local v_1 = {}

	for index_2 = 0, 36 do
		local v_2 = index_2 * 10 + -180
		local v_3 = math.rad(v_2)
		local v_4 = index * 10 + -80
		local pose = Pose.new(v_3, math.rad(v_4), 0, 0, false)
		v_1[index_2] = Body.solve(pose, "Both").BladeTip - drawPointTable.CENTRE
	end

	entry[index] = v_1
end

for index_3 = 1, 2 do
	for index_4 = 0, 16 do
		local entryTable = entry[index_4]
		local v_5 = {}

		for index_5 = 0, 36 do
			local value = index_5 - 1
			local value_2 = entryTable[math.max(value, 0)] + entryTable[index_5] * 2
			local value_3 = index_5 + 1
			v_5[index_5] = (value_2 + entryTable[math.min(value_3, 36)]) / 4
		end

		entry[index_4] = v_5
	end
end

local function weights(value_4: number) --[[ Line: 97 ]]
	local value_5 = value_4 * value_4
	local value_6 = value_4 * value_4 * value_4
	return (-value_6 + value_5 * 2 - value_4) * 0.5, (value_6 * 3 - value_5 * 5 + 2) * 0.5, (value_6 * -3 + value_5 * 4 + value_4) * 0.5, (value_6 - value_5) * 0.5
end

local entryState = {}

local function forSeat(self) --[[ Line: 105 ]]
	--[[
	Upvalues:
		[1] = entryState
	--]]
	local v_6 = string.format("%.3f %.3f %.3f %.3f", self.Distance, self.Height, self.Side, self.LookAt)
	local flag = entryState[v_6]

	if flag == nil then
		local value_7 = self.Height - 1.6
		local v_7 = Vector3.new(0, 1.6, 0) + Vector3.new(self.Side, value_7, self.Distance)
		local state_table = {
			["lookAt"] = nil,
			["Eye"] = CFrame.lookAt(v_7, (Vector3.new(0, 1.6, 0)):Lerp(Vector3.new(0, 1, -8), self.LookAt))
		}
		entryState[v_6] = state_table
	end

	return flag
end
drawPointTable.forSeat = forSeat

local function drawPoint(self_2, value_8: number, value_9: number) --[[ Line: 119 ]]
	--[[
	Upvalues:
		[1] = weights
		[2] = entry
		[3] = drawPointTable
	--]]
	local value_10 = (math.deg(value_8) - -180) / 10
	local value_11 = (math.deg(value_9) - -80) / 10
	local X = math.clamp(value_11, 0, 16)
	value_11 = math.floor(value_10)
	local v_8 = math.floor(X)
	local value_12 = math.min(v_8, 15)
	local entryData = { weights(value_10 - value_11) }
	local entry_2 = { weights(X - value_12) }
	X = Vector3.new(0, 0, 0)

	for index_6 = 0, 3 do
		local value_13 = value_12 - 1 + index_6
		local entry_3 = entry[math.clamp(value_13, 0, 16)]

		for index_7 = 0, 3 do
			value_13 = value_11 - 1 + index_7
			X = X + entry_3[math.clamp(value_13, 0, 36)] * (entryData[index_7 + 1] * entry_2[index_6 + 1])
		end
	end

	local vector3 = Vector3.new(X.X, 0, X.Z)
	local vector3_2 = Vector3.new(0, X.Y, 0)
	local value_14 = math.cos(value_9)
	local value_15 = vector3_2 + vector3 * math.max(value_14, 0.05) ^ (-0.25)
	return drawPointTable.CENTRE + value_15
end
drawPointTable.drawPoint = drawPoint

local function point(self_3, param: number, param_2: number) --[[ Line: 139 ]]
	--[[
	Upvalues:
		[1] = drawPointTable
	--]]
	local X_2 = self_3.Eye:PointToObjectSpace(drawPointTable.drawPoint(self_3, param, param_2))
	local value_16 = -X_2.Z
	return Vector2.new(X_2.X / value_16, X_2.Y / value_16)
end
drawPointTable.point = point

local function rates(self_4, value_17: number, value_18: number) --[[ Line: 147 ]]
	--[[
	Upvalues:
		[1] = drawPointTable
	--]]
	local v_9 = math.cos(value_18)
	local value_19 = math.max(v_9, 0.05)
	return (drawPointTable.point(self_4, value_17 + 0.001 / value_19, value_18) - drawPointTable.point(self_4, value_17 - 0.001 / value_19, value_18)) / 0.002, (drawPointTable.point(self_4, value_17, value_18 + 0.001) - drawPointTable.point(self_4, value_17, value_18 - 0.001)) / 0.002
end
drawPointTable.rates = rates

local function pace(self_5, value_20: number, value_21: number, value_22: number, value_23: number, value_24: number) --[[ Line: 161 ]]
	--[[
	Upvalues:
		[1] = drawPointTable
	--]]
	local value_25 = math.cos(value_21)
	local value_26 = math.max(value_25, 0.05)
	value_25 = drawPointTable.drawPoint(self_5, value_20, value_21)
	local value_27 = (drawPointTable.drawPoint(self_5, value_20 + 0.001 / value_26, value_21) - drawPointTable.drawPoint(self_5, value_20 - 0.001 / value_26, value_21)) / 0.002
	value_26 = (drawPointTable.drawPoint(self_5, value_20, value_21 + 0.001) - drawPointTable.drawPoint(self_5, value_20, value_21 - 0.001)) / 0.002
	local position = value_27 * value_22 + value_26 * value_23
	local Magnitude = position.Magnitude

	if Magnitude < 1e-9 then
		return 1e-9
	end

	local Unit = (value_25 - self_5.Eye.Position).Unit
	local value_28 = (position - Unit * position:Dot(Unit)).Magnitude / Magnitude
	return Magnitude / (value_25 - self_5.Eye.Position).Magnitude * math.max(value_28, 0.05) ^ value_24
end
drawPointTable.pace = pace

local function facing(self_6, value_29: number, value_30: number) --[[ Line: 179 ]]
	--[[
	Upvalues:
		[1] = drawPointTable
	--]]
	local value_31 = math.cos(value_30)
	local value_32 = math.max(value_31, 0.05)
	value_31 = drawPointTable.drawPoint(self_6, value_29, value_30)
	local Unit_2 = (drawPointTable.drawPoint(self_6, value_29 + 0.001 / value_32, value_30) - drawPointTable.drawPoint(self_6, value_29 - 0.001 / value_32, value_30)):Cross(drawPointTable.drawPoint(self_6, value_29, value_30 + 0.001) - drawPointTable.drawPoint(self_6, value_29, value_30 - 0.001)).Unit

	if Unit_2:Dot(value_31 - drawPointTable.CENTRE) < 0 then
		local v_10 = -Unit_2
	end

	return Unit_2:Dot((value_31 - self_6.Eye.Position).Unit)
end
drawPointTable.facing = facing

return drawPointTable
