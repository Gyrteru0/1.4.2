-- [[ game.ReplicatedStorage.Shared.WaxWipe ]]
-- Decompiled with x2125.xyz
local Body = require(script.Parent.Body)
local Pose = require(script.Parent.Pose)
local rubLengthTable = {}
local Wipe = require(script.Parent.SwordConfig).Sheath.Wipe
rubLengthTable.Steps = {
	{ "Lift", 0.35 },
	{ "Slide", 0.45 },
	{ "Raise", 0.4 },
	{ "Fetch", Wipe.FetchTime },
	{ "First", Wipe.PassTime },
	{ "Turn", Wipe.TurnTime },
	{ "Second", Wipe.PassTime },
	{ "Stow", Wipe.StowTime },
	{ "Bring", 0.4 },
	{ "In", 0.5 }
}
local amount = 0

for index, entry in rubLengthTable.Steps do
	amount = amount + entry[2]
end

local function length() --[[ Line: 50 ]]
	--[[
	Upvalues:
		[1] = amount
	--]]
	return amount
end
rubLengthTable.length = length

local capturedVar_u_1 = math.rad(Wipe.Pose[1])
local capturedVar_u_2 = math.rad(Wipe.Pose[2])
local v_3 = math.cos(capturedVar_u_1)
local v_4 = math.sin(capturedVar_u_1)
local vector3 = Vector3.new(v_3, 0, v_4)
local value = Body.rollForMotion(capturedVar_u_1, capturedVar_u_2, vector3)
local value_2 = Body.rollForMotion(capturedVar_u_1, capturedVar_u_2, -vector3)

local function drawn(param: number, param_2: number) --[[ Line: 59 ]]
	--[[
	Upvalues:
		[1] = Pose
		[2] = capturedVar_u_1
		[3] = capturedVar_u_2
	--]]
	local pose = Pose.new(capturedVar_u_1, capturedVar_u_2, param, 0, false)
	pose.Wipe = param_2
	return pose
end

local function at(self: number) --[[ Line: 65 ]]
	--[[
	Upvalues:
		[1] = amount
		[2] = Body
		[3] = rubLengthTable
		[4] = Pose
		[5] = value
		[6] = capturedVar_u_1
		[7] = capturedVar_u_2
		[8] = value_2
	--]]
	if self < 0 or amount <= self then
		return nil, 0
	end

	local X = Body.calmHand()

	for index_2, entryTable in rubLengthTable.Steps do
		local flag = entryTable[1]
		local value_3 = entryTable[2]

		if self < value_3 then
			local v_5 = self / value_3
			local value_4 = math.clamp(v_5, 0, 1)

			if flag == "Lift" then
				return Pose.sheathed(true, X.X, X.Y, 0), 1
			elseif flag == "Slide" then
				return Pose.sheathed(true, X.X, X.Y, value_4), 1
			else
				local pose_2

				if flag == "Raise" then
					pose_2 = Pose.new(capturedVar_u_1, capturedVar_u_2, value, 0, false)
					pose_2.Wipe = 0
					return pose_2, 1
				else
					local pose_3

					if flag == "Fetch" then
						v_5 = math.max(0.001, value_4)
						pose_3 = Pose.new(capturedVar_u_1, capturedVar_u_2, value, 0, false)
						pose_3.Wipe = v_5
						return pose_3, 1
					elseif flag == "First" then
						v_5 = value_4 + 1
						pose_2 = Pose.new(capturedVar_u_1, capturedVar_u_2, value, 0, false)
						pose_2.Wipe = v_5
						return pose_2, 1
					elseif flag == "Turn" then
						pose_2 = Pose.wrap(value + Pose.wrap(value_2 - value) * value_4)
						v_5 = value_4 + 2
						pose_3 = Pose.new(capturedVar_u_1, capturedVar_u_2, pose_2, 0, false)
						pose_3.Wipe = v_5
						return pose_3, 1
					elseif flag == "Second" then
						v_5 = value_4 + 3
						pose_2 = Pose.new(capturedVar_u_1, capturedVar_u_2, value_2, 0, false)
						pose_2.Wipe = v_5
						return pose_2, 1
					elseif flag == "Stow" then
						v_5 = value_4 + 4
						pose_3 = Pose.new(capturedVar_u_1, capturedVar_u_2, value_2, 0, false)
						pose_3.Wipe = v_5
						return pose_3, 1
					elseif flag == "Bring" then
						return Pose.sheathed(false, 0, 0, 1, value_4), 1
					else
						return Pose.sheathed(false, 0, 0, 1 - value_4, 1), 1
					end
				end
			end
		end

		self = self - value_3
	end

	return nil, 0
end
rubLengthTable.at = at

local entryState = {
	{ 0.12, -55, -10 },
	{ 0.3, -55, -7 },
	{ 0.5, -60, -7 },
	{ 0.7, -70, -8 },
	{ 0.92, -80, -7 }
}
local entryData = { -40, -20 }
rubLengthTable.RubSteps = {
	{ "Set", 0.45 },
	{ "Stroke", 0.8 },
	{ "Over", 0.4 },
	{ "Stroke2", 0.8 },
	{ "Done", 0.3 }
}
local amount_2 = 0

for index_3, entry_2 in rubLengthTable.RubSteps do
	amount_2 = amount_2 + entry_2[2]
end

local function rubLength() --[[ Line: 140 ]]
	--[[
	Upvalues:
		[1] = amount_2
	--]]
	return amount_2 * 2 + 0.35 + 0.35
end
rubLengthTable.rubLength = rubLength

local function ease(value_5: number) --[[ Line: 144 ]]
	return value_5 * value_5 * (3 - value_5 * 2)
end

local function rubHeld(value_6: number) --[[ Line: 148 ]]
	--[[
	Upvalues:
		[1] = entryState
	--]]
	for index_4 = 2, #entryState do
		local entry_3 = entryState[index_4 - 1]
		local entry_4 = entryState[index_4]

		if value_6 > entry_4[1] and index_4 ~= #entryState then
			continue
		end

		local v_6 = (value_6 - entry_3[1]) / (entry_4[1] - entry_3[1])
		local value_7 = math.clamp(v_6, 0, 1)
		return entry_3[2] + (entry_4[2] - entry_3[2]) * value_7, entry_3[3] + (entry_4[3] - entry_3[3]) * value_7
	end

	return entryState[1][2], entryState[1][3]
end

local function rubAt(self_2: number) --[[ Line: 163 ]]
	--[[
	Upvalues:
		[1] = rubLengthTable
		[2] = amount_2
		[3] = rubHeld
		[4] = entryData
		[5] = Pose
	--]]
	if self_2 < 0 or rubLengthTable.rubLength() <= self_2 then
		return nil, 0, 0, 0, 0
	end

	local amount_3 = 1
	local amount_4 = 0.12
	local value_9

	if self_2 < 0.35 then
		amount_3 = 1
	elseif amount_2 * 2 + 0.35 <= self_2 then
		amount_4 = 0.92
		amount_3 = 2
		local amount_5 = math.pi
	else
		local value_8 = self_2 - 0.35

		if amount_2 <= value_8 then
			value_8 = value_8 - amount_2
			amount_3 = 2
		end

		for index_5, entry_5 in rubLengthTable.RubSteps do
			local pose_4 = entry_5[1]
			local entry_6 = entry_5[2]

			if value_8 < entry_6 then
				local entry_7 = value_8 / entry_6
				value_9 = math.clamp(entry_7, 0, 1)
				entry_7 = value_9 * value_9 * (3 - value_9 * 2)

				if pose_4 == "Set" then
					local amount_6 = (1 - entry_7) * 0.35
				elseif pose_4 == "Stroke" then
					amount_4 = entry_7 * 0.8 + 0.12
					local amount_6 = 0
				elseif pose_4 == "Over" then
					amount_4 = entry_7 * -0.8 + 0.92
					local amount_5 = math.pi * entry_7
					value_9 = math.pi * entry_7
					local amount_6 = math.sin(value_9) * 0.21
				elseif pose_4 == "Stroke2" then
					amount_4 = entry_7 * 0.8 + 0.12
					local amount_5 = math.pi
					local amount_6 = 0
				else
					local amount_6 = entry_7 * 0.35
					amount_4 = 0.92
					local amount_5 = math.pi
				end

				break
			end

			value_8 = value_8 - entry_6
		end
	end

	local entry_6, value_8 = rubHeld(amount_4)
	local entry_7 = { math.rad(entry_6), math.rad(value_8), (math.pi / 2) }
	entry_6 = {}
	local pose_4 = math.rad(entryData[1])
	value_8 = entryData[2]
	__set_list(entry_6, 1, {pose_4, (math.rad(value_8))})

	if amount_3 == 1 then
		pose_4 = Pose.new(entry_7[1], entry_7[2], entry_7[3], 0, false)
		pose_4.Dual = true
		pose_4.Yaw2 = entry_6[1]
		pose_4.Pitch2 = entry_6[2]
		pose_4.Roll2 = 0
	else
		pose_4 = Pose.new(entry_6[1], entry_6[2], 0, 0, false)
		pose_4.Dual = true
		pose_4.Yaw2 = entry_7[1]
		pose_4.Pitch2 = entry_7[2]
		pose_4.Roll2 = entry_7[3]
	end

	return pose_4, amount_3, amount_4, 0, 0.35
end
rubLengthTable.rubAt = rubAt

local function rub(self_3, flag_2: number, value_10: number, value_11: number, value_12: number) --[[ Line: 215 ]]
	--[[
	Upvalues:
		[1] = Body
	--]]
	local Second = self_3.Second

	if Second == nil then
		return self_3
	end

	local BladeBase = table.clone(self_3)
	local v_7 = table.clone(self_3.Hands)
	BladeBase.Hands = v_7
	local BladeBase_2, BladeTip

	if flag_2 == 1 then
		BladeBase_2 = self_3.BladeBase
		BladeTip = self_3.BladeTip
		local Grip = self_3.Grip
	else
		BladeBase_2 = Second.BladeBase
		BladeTip = Second.BladeTip
		local Grip = Second.Grip
	end

	local ZVector = Grip.ZVector

	if ZVector.Y < 0 then
		local v_8 = -ZVector
	end

	local value_13 = ZVector * math.cos(value_11) - Grip.XVector * math.sin(value_11)
	local value_14 = BladeBase_2:Lerp(BladeTip, value_10) + value_13 * (value_12 + 0.1)
	local Grip = flag_2 == 1 and "LeftArm" or "RightArm"
	local Forward = self_3.Hands[Grip]
	local YVector = Body.reachArm(self_3.Torso, Grip, value_14 + value_13 * 0.12, Forward.Slide, Forward.Pivot, Forward.Stretch, Forward.Gap, Forward.Forward)
	value_14 = YVector.Position - YVector.YVector * (1 + (Forward.Gap or 0))
	local v_9 = value_14 - value_13 * 0.12
	local value_15 = value_14 - (Forward.At or value_14)
	local v_10 = table.clone(Forward)
	v_10.At = value_14
	v_7[Grip] = v_10

	if flag_2 == 1 then
		BladeBase.LeftArm = YVector
		v_10 = table.clone(Second)
		v_10.Grip = Second.Grip + value_15
		v_10.BladeBase = Second.BladeBase + value_15
		v_10.BladeTip = Second.BladeTip + value_15
		BladeBase.Second = v_10
	else
		BladeBase.RightArm = YVector
		BladeBase.Grip = BladeBase.Grip + value_15
		BladeBase.BladeBase = BladeBase.BladeBase + value_15
		BladeBase.BladeTip = BladeBase.BladeTip + value_15
	end

	BladeBase.Cloth = CFrame.fromMatrix(v_9, (BladeTip - BladeBase_2).Unit, value_13)
	return BladeBase
end
rubLengthTable.rub = rub

return rubLengthTable
