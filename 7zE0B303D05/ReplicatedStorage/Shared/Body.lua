-- [[ game.ReplicatedStorage.Shared.Body ]]
-- Decompiled with x2125.xyz
local SwordConfig = require(script.Parent.SwordConfig)
local DrawStyles = require(script.Parent.DrawStyles)
local HipSwap = require(script.Parent.HipSwap)
local Pose = require(script.Parent.Pose)
local Weapons = require(script.Parent.Weapons)
local Blade = SwordConfig.Blade
local Steer = SwordConfig.Steer
local config = {
	["LIMBS"] = {
		"Head",
		"Torso",
		"RightArm",
		"LeftArm",
		"RightLeg",
		"LeftLeg"
	},
	["CUTTABLE"] = {
		"RightArm",
		"LeftArm",
		"RightLeg",
		"LeftLeg"
	},
	["PART_NAMES"] = {
		["sayaFrame"] = "Head",
		["Position"] = "Torso",
		["UpVector"] = "Right Arm",
		["Rotation"] = "Left Arm",
		["carriedSaya"] = "Right Leg",
		["TachiOne"] = "Left Leg"
	},
	["IS_ARM"] = {
		["UpVector"] = true,
		["Rotation"] = true
	},
	["IS_LEG"] = {
		["carriedSaya"] = true,
		["TachiOne"] = true
	},
	["HEAD_HALF"] = Vector3.new(0.62, 0.62, 0.62)
}
config.HIT_HALF = {
	["sayaFrame"] = nil,
	["Position"] = Vector3.new(1, 1, 0.5),
	["UpVector"] = Vector3.new(0.5, 1, 0.5),
	["Rotation"] = Vector3.new(0.5, 1, 0.5),
	["carriedSaya"] = Vector3.new(0.5, 1, 0.5),
	["TachiOne"] = Vector3.new(0.5, 1, 0.5),
	["Head"] = config.HEAD_HALF - Vector3.new(0.16, 0.16, 0.16)
}
config.SHOULDERS = {
	["UpVector"] = Vector3.new(1.5, 0.75, 0),
	["Rotation"] = Vector3.new(-1.5, 0.75, 0)
}
config.HOLD_SHOULDERS = {
	["UpVector"] = Vector3.new(1.5, 0.6, -0.35),
	["Rotation"] = Vector3.new(-1.5, 0.6, -0.35)
}
config.DRAW_SHOULDERS = {
	["UpVector"] = Vector3.new(1.5, 0.7, -0.1),
	["Rotation"] = nil,
	["LeftArm"] = config.HOLD_SHOULDERS.LeftArm
}

local function drawShoulders(flag: boolean?) --[[ Line: 195 ]]
	--[[
	Upvalues:
		[1] = config
	--]]
	if flag then
		return config.HOLD_SHOULDERS
	else
		return config.DRAW_SHOULDERS
	end
end

config.DRAW_ARM = {
	["alongRolls"] = 0,
	["X"] = 0.1
}
config.HAND_GAP = 0.1
config.HIPS = {
	["carriedSaya"] = Vector3.new(0.5, -1, 0),
	["TachiOne"] = Vector3.new(-0.5, -1, 0)
}
config.NECK = Vector3.new(0, 1, 0)
config.HEAD_OFFSET = Vector3.new(0, 1.5, 0)
config.HANDLE_OFFSET = CFrame.new(0, 0.1 - Blade.HandleLength / 2, 0)
config.HILT_BACK = Blade.GuardOffset + Blade.HandleLength - 0.1 + 0.075

local function hiltEnd(self: vector, value: vector) --[[ Line: 218 ]]
	--[[
	Upvalues:
		[1] = config
	--]]
	local Unit = self - value

	if Unit.Magnitude > 1e-6 then
		return self + Unit.Unit * config.HILT_BACK
	else
		return self
	end
end
config.hiltEnd = hiltEnd

local configTable = {
	["CutDrop"] = nil,
	["cutRoll"] = nil,
	["Worn"] = {
		["min"] = Vector3.new(-0.55, -0.85, -0.9),
		["stanceShares"] = Vector3.new(0.6, 0.25, -0.75),
		["calmHand"] = Vector3.new(0, 1, 0),
		["Sweep"] = 0,
		["Wrist"] = 0.05,
		["Name"] = 0.6
	},
	["Front"] = {
		["min"] = Vector3.new(0.15, 1.25, -1.2),
		["stanceShares"] = Vector3.new(1, 0, 0),
		["calmHand"] = Vector3.new(0, 1, 0),
		["Sweep"] = 0,
		["Wrist"] = 0,
		["Name"] = 1.2
	}
}
local capturedVar_u_1 = {
	{
		["NoneFrom"] = 40,
		["min"] = Vector3.new(-0.9, -0.85, -1.1),
		["Low"] = 1,
		["Diagonal"] = -3,
		["Sweep"] = 1.2,
		["Wrist"] = 0.12,
		["Name"] = 1.6
	},
	{
		["NoneFrom"] = 90,
		["min"] = Vector3.new(-1.4, 0.3, -1.1),
		["Low"] = 0,
		["Diagonal"] = -20,
		["Sweep"] = 1.5,
		["Wrist"] = 0.1,
		["Name"] = 2
	},
	{
		["NoneFrom"] = 135,
		["min"] = Vector3.new(-0.95, 0.3, -0.97),
		["Low"] = 45,
		["Diagonal"] = 10,
		["Sweep"] = 1.12,
		["Wrist"] = 0.09,
		["Name"] = 1.75
	},
	{
		["NoneFrom"] = 180,
		["min"] = Vector3.new(-1, 0.3, -0.85),
		["Low"] = 75,
		["Diagonal"] = 15,
		["Sweep"] = 1.05,
		["Wrist"] = 0.08,
		["Name"] = 1.5
	},
	{
		["NoneFrom"] = 190,
		["min"] = Vector3.new(-1.25, 0.3, -0.55),
		["Low"] = 80,
		["Diagonal"] = 40,
		["Sweep"] = 0.9,
		["Wrist"] = 0.06,
		["Name"] = 0.9
	}
}
local state_table = {
	["NoneFrom"] = 90,
	["min"] = Vector3.new(-0.7, -0.55, -1.1),
	["Low"] = 9,
	["Diagonal"] = 29,
	["Sweep"] = 0.95,
	["Wrist"] = 0.1,
	["Name"] = 1.8
}
config.CUT_SETUPS = capturedVar_u_1
config.CENTER_SETUP = state_table
local stateTableState = {
	["NoneFrom"] = 180,
	["min"] = Vector3.new(-0.5, -0.85, -1.15),
	["Low"] = 10,
	["Diagonal"] = 64,
	["Sweep"] = 0.8,
	["Wrist"] = 0.06,
	["Name"] = 0.2
}
config.SHEATHE_SETUP = stateTableState

local function sayaFrame(param: vector, Unit_2: vector, value_2: vector) --[[ Line: 312 ]]
	local Unit_3 = Unit_2.Unit
	local Unit_4 = value_2 - Unit_3 * value_2:Dot(Unit_3)
	local Unit_5

	if Unit_4.Magnitude > 0.05 then
		Unit_5 = Unit_4.Unit
	else
		Unit_5 = Unit_3:Cross(Vector3.new(0, 0, 1)).Unit
	end

	return CFrame.fromMatrix(param, Unit_5, Unit_3)
end

local function carriedSaya(delta: Vector2, Rotation: Vector2, value_3: number) --[[ Line: 338 ]]
	local value_4 = delta.Position - delta.UpVector * 1.1
	local Rotation_2 = Rotation.Rotation
	return Rotation_2 + (value_4 + Rotation_2.UpVector * value_3)
end
config.carriedSaya = carriedSaya

config.HAND_BELOW_ARM = 1.1

local function carryGrip(self_2: number) --[[ Line: 350 ]]
	--[[
	Upvalues:
		[1] = SwordConfig
	--]]
	local Carry = SwordConfig.TachiOne.Carry
	return Carry.Share * (self_2 + Carry.Tail)
end
config.carryGrip = carryGrip

local entry = {}

local function weaponShape(param_2: string?) --[[ Line: 366 ]]
	--[[
	Upvalues:
		[1] = Weapons
		[2] = entry
		[3] = configTable
	--]]
	local param_3 = param_2 or Weapons.DEFAULT
	local SheatheEdgeDown = entry[param_3]

	if SheatheEdgeDown then
		return SheatheEdgeDown
	end

	SheatheEdgeDown = Weapons.get(param_3)
	local Mouth = SheatheEdgeDown.Worn or configTable.Worn
	local stateTableData = {
		["drawShoulders"] = nil,
		["Magnitude"] = nil,
		["DRAW_SHOULDERS"] = nil,
		["Unit"] = nil,
		["HILT_BACK"] = nil,
		["hiltEnd"] = nil,
		["Dot"] = nil,
		["Cross"] = nil,
		["CFrame"] = nil,
		["Key"] = SheatheEdgeDown.Key,
		["Bend"] = SheatheEdgeDown.Curve / SheatheEdgeDown.Length
	}
	local v_2 = Mouth.Edge
	local Unit_6 = Mouth.Out.Unit
	local Unit_7 = v_2 - Unit_6 * v_2:Dot(Unit_6)

	if Unit_7.Magnitude > 0.05 then
		v_2 = Unit_7.Unit
	else
		v_2 = Unit_6:Cross(Vector3.new(0, 0, 1)).Unit
	end

	stateTableData.Worn = CFrame.fromMatrix(Mouth.Mouth, v_2, Unit_6)
	stateTableData.WornPull = Mouth.Pull
	stateTableData.WornLean = Mouth.Lean
	stateTableData.Front = SheatheEdgeDown.Front or configTable.Front
	stateTableData.TipOnCurve = SheatheEdgeDown.TipOnCurve == true
	stateTableData.EdgeDownIn = SheatheEdgeDown.SheatheEdgeDown == true
	stateTableData.TwoStep = SheatheEdgeDown.TwoStep
	entry[param_3] = stateTableData
	return stateTableData
end

local function blendSetup(Mouth_2, Mouth_3, value_5: number) --[[ Line: 392 ]]
	return {
		nil,
		["HOLD_SHOULDERS"] = nil,
		["DRAW_SHOULDERS"] = nil,
		["drawShoulders"] = nil,
		["Magnitude"] = nil,
		["Unit"] = nil,
		["HILT_BACK"] = nil,
		["Roll"] = Mouth_2.Roll + (Mouth_3.Roll - Mouth_2.Roll) * value_5,
		["Mouth"] = Mouth_2.Mouth:Lerp(Mouth_3.Mouth, value_5),
		["Pitch"] = Mouth_2.Pitch + (Mouth_3.Pitch - Mouth_2.Pitch) * value_5,
		["Yaw"] = Mouth_2.Yaw + (Mouth_3.Yaw - Mouth_2.Yaw) * value_5,
		["Turn"] = Mouth_2.Turn + (Mouth_3.Turn - Mouth_2.Turn) * value_5,
		["Lean"] = Mouth_2.Lean + (Mouth_3.Lean - Mouth_2.Lean) * value_5,
		["Pull"] = Mouth_2.Pull + (Mouth_3.Pull - Mouth_2.Pull) * value_5
	}
end

local function smoothThrough(stateMap, entityState, value_6: number) --[[ Line: 408 ]]
	local value_7 = #stateMap

	if value_7 == 1 or value_6 <= stateMap[1] then
		return entityState[1]
	end

	if stateMap[value_7] <= value_6 then
		return entityState[value_7]
	end

	local entryTable = {}

	for index = 1, value_7 - 1 do
		entryTable[index] = (entityState[index + 1] - entityState[index]) / (stateMap[index + 1] - stateMap[index])
	end

	local function tangent(value_8: number) --[[ Line: 419 ]]
		--[[
		Upvalues:
			[1] = entryTable
			[2] = value_7
			[3] = stateMap
		--]]
		if value_8 == 1 then
			return entryTable[1]
		end

		if value_8 == value_7 then
			return entryTable[value_7 - 1]
		end

		local value_9 = entryTable[value_8 - 1]
		local value_10 = entryTable[value_8]

		if value_9 * value_10 <= 0 then
			return 0
		end

		local value_11 = stateMap[value_8] - stateMap[value_8 - 1]
		local value_12 = stateMap[value_8 + 1] - stateMap[value_8]
		local value_13 = value_12 * 2 + value_11
		local value_14 = value_12 + value_11 * 2
		return (value_13 + value_14) / (value_13 / value_9 + value_14 / value_10)
	end

	local amount = 1

	while stateMap[amount + 1] < value_6 do
		amount = amount + 1
	end

	local value_15 = stateMap[amount + 1] - stateMap[amount]
	local value_16 = (value_6 - stateMap[amount]) / value_15
	local value_17 = value_16 * value_16
	local value_18 = value_16 * value_16 * value_16
	return (value_18 * 2 - value_17 * 3 + 1) * entityState[amount] + (value_18 - value_17 * 2 + value_16) * value_15 * tangent(amount) + (value_18 * -2 + value_17 * 3) * entityState[amount + 1] + (value_18 - value_17) * value_15 * tangent(amount + 1)
end

local function alongRolls(collection, param_4: number, param_5: (...any) -> ...any) --[[ Line: 445 ]]
	--[[
	Upvalues:
		[1] = smoothThrough
	--]]
	local v_3 = {}
	local v_4 = {}

	for index_2, collection_2 in collection do
		local v_5 = param_5(collection_2)
		v_3[index_2] = collection_2.Roll
		v_4[index_2] = v_5
	end

	return smoothThrough(v_3, v_4, param_4)
end

local function setupAt(param_6: number) --[[ Line: 454 ]]
	--[[
	Upvalues:
		[1] = alongRolls
		[2] = capturedVar_u_1
	--]]
	local function curve(param_7: string) --[[ Line: 455 ]]
		--[[
		Upvalues:
			[1] = alongRolls
			[2] = capturedVar_u_1
			[3] = param_6
		--]]
		return alongRolls(capturedVar_u_1, param_6, function(entityStateTable) --[[ Line: 456 ]]
			--[[
			Upvalues:
				[1] = param_7
			--]]
			return entityStateTable[param_7]
		end)
	end

	local stateTableTable = {
		nil,
		["HOLD_SHOULDERS"] = nil,
		["DRAW_SHOULDERS"] = nil,
		["drawShoulders"] = nil,
		["Magnitude"] = nil,
		["Unit"] = nil,
		["HILT_BACK"] = nil,
		["Roll"] = param_6
	}
	local v_6 = alongRolls(capturedVar_u_1, param_6, function(Mouth_4) --[[ Line: 463 ]]
		return Mouth_4.Mouth.X
	end)
	local v_7 = alongRolls(capturedVar_u_1, param_6, function(Mouth_5) --[[ Line: 464 ]]
		return Mouth_5.Mouth.Y
	end)
	local v_8 = alongRolls(capturedVar_u_1, param_6, function(Mouth_6) --[[ Line: 465 ]]
		return Mouth_6.Mouth.Z
	end)
	stateTableTable.Mouth = Vector3.new(v_6, v_7, v_8)
	local text = "Pitch"
	stateTableTable.Pitch = alongRolls(capturedVar_u_1, param_6, function(entityStateState) --[[ Line: 456 ]]
		--[[
		Upvalues:
			[1] = text
		--]]
		return entityStateState[text]
	end)
	local text_2 = "Yaw"
	stateTableTable.Yaw = alongRolls(capturedVar_u_1, param_6, function(entityStateData) --[[ Line: 456 ]]
		--[[
		Upvalues:
			[1] = text_2
		--]]
		return entityStateData[text_2]
	end)
	local text_3 = "Turn"
	stateTableTable.Turn = alongRolls(capturedVar_u_1, param_6, function(entityState_2) --[[ Line: 456 ]]
		--[[
		Upvalues:
			[1] = text_3
		--]]
		return entityState_2[text_3]
	end)
	local text_4 = "Lean"
	stateTableTable.Lean = alongRolls(capturedVar_u_1, param_6, function(entityState_3) --[[ Line: 456 ]]
		--[[
		Upvalues:
			[1] = text_4
		--]]
		return entityState_3[text_4]
	end)
	local text_5 = "Pull"
	stateTableTable.Pull = alongRolls(capturedVar_u_1, param_6, function(entityState_4) --[[ Line: 456 ]]
		--[[
		Upvalues:
			[1] = text_5
		--]]
		return entityState_4[text_5]
	end)
	return stateTableTable
end

local function setupVectors(Mouth_7) --[[ Line: 477 ]]
	local value_19 = CFrame.Angles(0, -math.rad(Mouth_7.Yaw), 0)
	local v_9 = value_19 * CFrame.Angles(math.rad(Mouth_7.Pitch), 0, 0)
	local v_10 = math.rad(Mouth_7.Roll)
	local v_11 = -math.sin(v_10)
	local v_12 = -math.cos(v_10)
	v_10 = v_9:VectorToWorldSpace((Vector3.new(v_11, v_12, 0)))
	return Mouth_7.Mouth, v_9:VectorToWorldSpace(Vector3.new(0, 0, -1)), v_10
end

local function inReach(delta_2: userdata) --[[ Line: 486 ]]
	--[[
	Upvalues:
		[1] = SwordConfig
	--]]
	local HandRange = SwordConfig.Sheath.HandRange

	if HandRange < delta_2.Magnitude then
		return delta_2.Unit * HandRange
	else
		return delta_2
	end
end
config.inReach = inReach

local function cutRoll(self_3: number, param_8: number, flag_2: boolean?) --[[ Line: 500 ]]
	--[[
	Upvalues:
		[1] = SwordConfig
	--]]
	local Cut = SwordConfig.Sheath.Cut
	local value_20 = math.atan2(param_8, self_3)
	local v_13 = (270 - math.deg(value_20) + 45) % 360 - 45
	local value_21 = math.clamp(v_13, Cut.Lowest, Cut.Highest)

	if flag_2 then
		local Dual = SwordConfig.Dual

		if value_21 < 90 then
			return 90 - Dual.CutTilt * (90 - value_21) / (90 - Cut.Lowest)
		else
			return 90 + Dual.CutDrop * (value_21 - 90) / (Cut.Highest - 90)
		end
	else
		return value_21
	end
end
config.cutRoll = cutRoll

local function stanceShares(self_4: number, value_22: number, param_9: boolean?) --[[ Line: 523 ]]
	--[[
	Upvalues:
		[1] = SwordConfig
		[2] = config
	--]]
	local HandRange_2 = SwordConfig.Sheath.HandRange
	local value_23 = self_4 / HandRange_2
	local value_24 = value_22 / HandRange_2
	local value_25 = value_23 * value_23 + value_24 * value_24
	local value_26 = math.sqrt(value_25)
	value_25 = math.min(value_26, 1)

	if value_25 < 0.001 then
		return 0, 0, 90
	end

	local value_27 = math.atan2(value_24, value_23)
	value_24 = (math.deg(value_27) - -45 + 180) % 360 - 180
	value_27 = (1 - math.abs(value_24) / 22) * 2
	value_24 = math.clamp(value_27, 0, 1)
	value_27 = (value_25 - 0.6) / 0.25
	value_23 = value_24 * math.clamp(value_27, 0, 1)
	value_27 = (value_26 - 1) / 0.15
	value_26 = value_23 * math.clamp(value_27, 0, 1)
	return value_25 * (1 - value_23), value_25 * value_26, config.cutRoll(self_4, value_22, param_9)
end
config.stanceShares = stanceShares

local function calmHand() --[[ Line: 539 ]]
	--[[
	Upvalues:
		[1] = SwordConfig
	--]]
	return Vector2.new(0.7071067811865476, -0.7071067811865475) * SwordConfig.Sheath.HandRange * 1.2
end
config.calmHand = calmHand

local function drawPlan(self_5: number, param_10: number, flag_3: boolean?, flag_4: boolean?) --[[ Line: 558 ]]
	--[[
	Upvalues:
		[1] = SwordConfig
		[2] = config
		[3] = state_table
		[4] = alongRolls
	--]]
	local v_14 = SwordConfig.Sheath
	local state_table_2, Front, value_28 = config.stanceShares(self_5, param_10, flag_3)

	if state_table_2 < Front and state_table_2 + Front >= 0.2 then
		Front = v_14.Draws.Front
		return {
			["Unit"] = "Front",
			["HILT_BACK"] = nil,
			["hiltEnd"] = nil,
			["Swipe"] = Front.Swipe,
			["From"] = Front.From
		}
	end

	Front = state_table.Roll + (value_28 - state_table.Roll) * state_table_2
	state_table_2 = {
		["CFrame"] = nil,
		["fromMatrix"] = nil,
		["Sweep"] = alongRolls(v_14.Cuts, Front, function(Sweep) --[[ Line: 567 ]]
			return Sweep.Sweep
		end),
		["Wrist"] = alongRolls(v_14.Cuts, Front, function(Wrist) --[[ Line: 568 ]]
			return Wrist.Wrist
		end)
	}
	local Sweep_2

	if flag_4 and not flag_3 then
		v_14 = SwordConfig.Iai.Further
		value_28 = Front - v_14.FullTo
		local value_29 = v_14.NoneFrom - v_14.FullTo
		Sweep_2 = value_28 / math.max(value_29, 0.001)
		value_29 = math.clamp(Sweep_2, 0, 1)
		state_table_2.Sweep = state_table_2.Sweep + v_14.Degrees * (1 - value_29 * value_29 * (3 - value_29 * 2))
	end

	local value_29 = math.rad(Front)
	local state_table_3 = {
		["Unit"] = nil,
		["Cross"] = nil,
		["HILT_BACK"] = nil,
		["CFrame"] = nil,
		["fromMatrix"] = nil,
		["Name"] = Front < 65 and "Low" or (Front < 115 and "Side" or (Front < 155 and "Diagonal" or "High")),
		["Roll"] = Front,
		["Swipe"] = Vector2.new(math.sin(value_29), -math.cos(value_29))
	}

	if flag_3 then
		Sweep_2 = math.min(state_table_2.Sweep, SwordConfig.Dual.Sweep)
	else
		Sweep_2 = state_table_2.Sweep
	end

	state_table_3.Sweep = Sweep_2
	state_table_3.Wrist = state_table_2.Wrist
	return state_table_3
end
config.drawPlan = drawPlan

local function drawStance(self_6: number, param_11: number, param_12: boolean?) --[[ Line: 586 ]]
	--[[
	Upvalues:
		[1] = config
	--]]
	return config.drawPlan(self_6, param_11, param_12).Name
end
config.drawStance = drawStance

local function twoStep(self_7: userdata?) --[[ Line: 594 ]]
	--[[
	Upvalues:
		[1] = Weapons
	--]]
	if self_7 == nil then
		return nil
	else
		local DrawStyle = self_7:GetAttribute("DrawStyle")

		if DrawStyle == "Dual" or DrawStyle == "Iai" then
			return nil
		else
			return Weapons.twoStepAt(Weapons.of(self_7), Weapons.stageOf(self_7))
		end
	end
end
config.twoStep = twoStep

local function readyOf(BackMost, Sweep_3) --[[ Line: 616 ]]
	local v_15 = (Sweep_3.Wrist or 0) * BackMost.Ready
	local Sweep_4 = Sweep_3.Sweep or 0
	local v_16 = math.clamp(v_15, 0, Sweep_4)
	local value_30 = math.rad(v_16)
	local Back = BackMost.Back or 0
	v_15 = math.rad(Back)
	local v_17 = value_30 * (BackMost.BackMost or 0)
	local value_31 = math.clamp(v_15, 0, v_17)
	return value_30 - value_31, value_31
end

local function twoStepCuts(self_8) --[[ Line: 626 ]]
	return (self_8.Cut or 0) > 0
end
config.twoStepCuts = twoStepCuts

local function drawCuts(self_9: userdata?) --[[ Line: 633 ]]
	--[[
	Upvalues:
		[1] = config
	--]]
	local v_18 = config.twoStep(self_9)
	return v_18 == nil and true or config.twoStepCuts(v_18)
end
config.drawCuts = drawCuts

local function readyArc(self_10: number, param_13: number, param_14: string?) --[[ Line: 644 ]]
	--[[
	Upvalues:
		[1] = weaponShape
		[2] = config
		[3] = readyOf
	--]]
	local TwoStep = weaponShape(param_14).TwoStep

	if TwoStep == nil then
		return 0, 0
	else
		local Sweep_5 = config.drawPlan(self_10, param_13)

		if Sweep_5.Sweep == nil then
			return 0, 0
		else
			return readyOf(TwoStep, Sweep_5)
		end
	end
end
config.readyArc = readyArc

local function twoStepDraw(self_11, value_32: number, value_33: number) --[[ Line: 674 ]]
	--[[
	Upvalues:
		[1] = config
	--]]
	if value_33 < value_32 then
		local amount_2 = value_33 / value_32
		return 1.7 * amount_2 * amount_2 + -0.7 * amount_2 * amount_2 * amount_2, false
	end

	local amount_2 = value_33 - value_32

	if amount_2 >= self_11.Turn then
		return 2, true
	end

	local value_34 = amount_2 / self_11.Turn
	amount_2 = 0.5
	local value_35 = config.twoStepCuts(self_11) and 2.2 or 0
	return 1 + amount_2 * value_34 + (2 - value_35) * value_34 * value_34 + (amount_2 + value_35 - 2) * value_34 * value_34 * value_34, false
end
config.twoStepDraw = twoStepDraw

local function twoStepPace(self_12, value_36: number) --[[ Line: 693 ]]
	return self_12.Turn <= 0 and (1 / 0) or 2.2 * value_36 / self_12.Turn
end
config.twoStepPace = twoStepPace

local function twoStepCutAverage(self_13: number) --[[ Line: 705 ]]
	return 1 - 0.6 * (1 - math.clamp(self_13, 0, 1)) / 2
end
config.twoStepCutAverage = twoStepCutAverage

local function twoStepCut(self_14: number, param_15: number) --[[ Line: 709 ]]
	--[[
	Upvalues:
		[1] = config
	--]]
	local value_37 = math.clamp(self_14, 0, 1)
	local value_38 = math.clamp(param_15, 0, 1)
	local value_40

	if value_37 < 0.6 then
		local value_39 = value_37 / 0.6
		value_40 = value_38 * value_37 + (1 - value_38) * 0.6 * (value_39 * value_39 * value_39 - value_39 * value_39 * value_39 * value_39 / 2)
	else
		value_40 = v_1 * (value_38 + 1) / 2 + (value_37 - 0.6)
	end

	return value_40 / config.twoStepCutAverage(value_38)
end
config.twoStepCut = twoStepCut

local function dualBelt() --[[ Line: 725 ]]
	--[[
	Upvalues:
		[1] = SwordConfig
	--]]
	local Dual_2 = SwordConfig.Dual
	return Dual_2.Mouth - Dual_2.Hilt.Unit * Dual_2.Belt
end

local function dualPlane(Pitch) --[[ Line: 735 ]]
	--[[
	Upvalues:
		[1] = config
	--]]
	local value_41, v_19, value_42 = config.stanceShares(Pitch.Yaw, Pitch.Pitch, true)
	v_19 = (90 - value_42) * value_41
	value_42 = math.rad(v_19)
	v_19 = -math.sin(value_42)
	value_41 = math.cos(value_42)
	return Vector3.new(v_19, value_41, 0)
end

local function saya(self_15, flag_5: boolean?, param_16: string?) --[[ Line: 761 ]]
	--[[
	Upvalues:
		[1] = weaponShape
		[2] = SwordConfig
		[3] = stateTableState
		[4] = setupVectors
		[5] = sayaFrame
		[6] = state_table
		[7] = config
		[8] = blendSetup
		[9] = setupAt
	--]]
	local EdgeDownIn = weaponShape(param_16)

	if self_15.Sheathed and (not self_15.Ready and (self_15.Draw > 0 or self_15.Align < 1)) then
		if flag_5 then
			local Unit_8 = SwordConfig.Dual.Hilt.Unit
			local Unit_9 = Vector3.new(0, 1, 0) - Unit_8 * (Vector3.new(0, 1, 0)):Dot(Unit_8)
			local Unit_10

			if Unit_9.Magnitude > 0.05 then
				Unit_10 = Unit_9.Unit
			else
				Unit_10 = Unit_8:Cross(Vector3.new(0, 0, 1)).Unit
			end

			return CFrame.fromMatrix(SwordConfig.Dual.Mouth, Unit_10, Unit_8), 0, stateTableState.Pull, SwordConfig.Dual.ReadyLean
		end

		local v_20, v_21, value_43 = setupVectors(stateTableState)

		if EdgeDownIn.EdgeDownIn then
			value_43 = -value_43
		end

		local Unit_11 = v_21.Unit
		local Unit_12 = value_43 - Unit_11 * value_43:Dot(Unit_11)
		local Unit_13

		if Unit_12.Magnitude > 0.05 then
			Unit_13 = Unit_12.Unit
		else
			Unit_13 = Unit_11:Cross(Vector3.new(0, 0, 1)).Unit
		end

		return CFrame.fromMatrix(v_20, Unit_13, Unit_11), stateTableState.Turn, stateTableState.Pull, stateTableState.Lean
	end

	local function dualSheath(value_44: vector) --[[ Line: 779 ]]
		--[[
		Upvalues:
			[1] = SwordConfig
			[2] = sayaFrame
		--]]
		local Dual_3 = SwordConfig.Dual
		local Unit_14 = Dual_3.Hilt.Unit
		local Unit_15 = (Unit_14 - value_44 * Unit_14:Dot(value_44)).Unit
		Unit_14 = value_44:Cross(Unit_15)

		if Unit_14.Z > 0 then
			local v_22 = -Unit_14
		end

		local Dual_4 = SwordConfig.Dual
		return sayaFrame(Dual_4.Mouth - Dual_4.Hilt.Unit * Dual_4.Belt + Unit_15 * Dual_3.Belt, Unit_15, Unit_14)
	end

	if not (self_15.Sheathed and self_15.Ready) then
		if not flag_5 then
			return EdgeDownIn.Worn, 0, EdgeDownIn.WornPull, EdgeDownIn.WornLean
		end

		local v_23 = math.rad(SwordConfig.Dual.CutTilt)
		local v_24 = -math.sin(v_23)
		local v_25 = math.cos(v_23)
		local value_45 = dualSheath((Vector3.new(v_24, v_25, 0)))
		local value_46 = -SwordConfig.Dual.LetGoForward
		return value_45 + Vector3.new(0, 0, value_46), 0, SwordConfig.Dual.Pull, SwordConfig.Dual.ReadyLean
	end

	if flag_5 then
		local Dual_5 = SwordConfig.Dual
		local value_47 = math.clamp(self_15.Draw, 0, 1)
		local v_26 = Dual_5.ReadyLean + (state_table.Lean + Dual_5.Lean - Dual_5.ReadyLean) * value_47 * value_47 * (3 - value_47 * 2)
		local value_48, _, v_27 = config.stanceShares(self_15.Yaw, self_15.Pitch, true)
		local v_28 = (90 - v_27) * value_48
		local v_29 = math.rad(v_28)
		local v_30 = -math.sin(v_29)
		local v_31 = math.cos(v_29)
		return dualSheath((Vector3.new(v_30, v_31, 0))), 0, Dual_5.Pull, v_26
	end

	local v_32, value_448, v_34 = config.stanceShares(self_15.Yaw, self_15.Pitch)
	local LeanTable = blendSetup(state_table, setupAt(v_34), v_32)
	local v_35, v_36, v_37 = setupVectors(LeanTable)
	local FrontTable = EdgeDownIn.Front

	local function mix(value_49: string) --[[ Line: 812 ]]
		--[[
		Upvalues:
			[1] = LeanTable
			[2] = FrontTable
			[3] = value_448
		--]]
		return LeanTable[value_49] + (FrontTable[value_49] - LeanTable[value_49]) * value_448
	end

	local amount_3

	if flag_5 then
		amount_3 = 0
	else
		local value_50 = LeanTable.Turn + (FrontTable.Turn - LeanTable.Turn) * value_448
		amount_3 = value_50 + math.clamp(self_15.Draw, 0, 1) * 0.25 * (1 - value_448)
	end

	local v_38 = v_35:Lerp(FrontTable.Mouth, value_448)
	local Unit_16 = v_36:Lerp(FrontTable.Out, value_448)
	local value_51 = v_37:Lerp(FrontTable.Edge, value_448)
	local Unit_17 = Unit_16.Unit
	local Unit_18 = value_51 - Unit_17 * value_51:Dot(Unit_17)
	local Unit_19

	if Unit_18.Magnitude > 0.05 then
		Unit_19 = Unit_18.Unit
	else
		Unit_19 = Unit_17:Cross(Vector3.new(0, 0, 1)).Unit
	end

	return CFrame.fromMatrix(v_38, Unit_19, Unit_17), amount_3, LeanTable.Pull + (FrontTable.Pull - LeanTable.Pull) * value_448, LeanTable.Lean + (FrontTable.Lean - LeanTable.Lean) * value_448
end
config.saya = saya

local function bladeDirection(self_16: number, param_17: number) --[[ Line: 820 ]]
	local value_52 = math.cos(param_17)
	local v_39 = math.sin(self_16) * value_52
	local v_40 = math.sin(param_17)
	local v_41 = -math.cos(self_16) * value_52
	return Vector3.new(v_39, v_40, v_41)
end
config.bladeDirection = bladeDirection

local function across(self_17: number, param_18: number) --[[ Line: 828 ]]
	local value_53 = math.sin(self_17)
	local value_54 = math.cos(self_17)
	local value_55 = math.sin(param_18)
	local value_56 = math.cos(param_18)
	local v_42 = value_53 * value_55
	local v_43 = -value_56
	local v_44 = -value_54 * value_55
	local vector3 = Vector3.new(v_42, v_43, v_44)
	v_44 = value_53 * value_56
	value_53 = -value_54 * value_56
	return vector3, Vector3.new(v_44, value_55, value_53):Cross(vector3)
end
config.across = across

local function aimFrame(self_18: number, param_19: number) --[[ Line: 841 ]]
	local value_57 = math.sin(self_18)
	local value_58 = math.cos(self_18)
	local value_59 = math.sin(param_19)
	local v_45 = math.cos(param_19)
	local vector3_2 = Vector3.new(value_58, 0, value_57)
	local v_46 = -value_57 * value_59
	value_57 = value_58 * value_59
	return vector3_2, Vector3.new(v_46, v_45, value_57)
end
config.aimFrame = aimFrame

local function anglesOf(self_19: vector, value_60: number) --[[ Line: 850 ]]
	local value_61 = -self_19.Z
	local value_62 = math.atan2(self_19.X, value_61)
	value_61 = (value_60 - value_62) / (math.pi * 2)
	local v_47 = value_62 + math.round(value_61) * 2 * math.pi
	value_61 = math.clamp(self_19.Y, -1, 1)
	return v_47, math.asin(value_61)
end
config.anglesOf = anglesOf

local function leavesReach(Y: vector, Y_2: vector, value_63: number, flag_6: number, PitchMax) --[[ Line: 880 ]]
	--[[
	Upvalues:
		[1] = config
	--]]
	local v_48 = Y.Y * Y.Y + Y_2.Y * Y_2.Y
	local v_49 = math.sqrt(v_48)
	local value_64 = math.atan2(Y_2.Y, Y.Y)

	if value_64 % (math.pi * 2) < value_63 then
		local flag_7 = math.min(v_49, 1)

		if math.asin(flag_7) > PitchMax.PitchMax + 0.001 then
			return true
		end
	end

	if (value_64 + math.pi) % (math.pi * 2) < value_63 then
		value_64 = math.min(v_49, 1)

		if -math.asin(value_64) < PitchMax.PitchMin - 0.001 then
			return true
		end
	end

	for index_3 = 1, 7 do
		value_64 = value_63 * index_3 / 8
		flag_6 = config.anglesOf(Y * math.cos(value_64) + Y_2 * math.sin(value_64), flag_6)

		if flag_6 >= PitchMax.YawMin - 0.001 and PitchMax.YawMax + 0.001 >= flag_6 then
			continue
		end

		return true
	end

	return false
end

local function aimWay(self_20: number, value_65: number, value_66: number, value_67: number, flag_8) --[[ Line: 902 ]]
	--[[
	Upvalues:
		[1] = config
		[2] = leavesReach
	--]]
	local value_68 = math.cos(value_65)
	local value_69 = math.max(value_68, 0.3)
	value_68 = (value_66 - self_20) * value_69
	value_69 = value_67 - value_65
	local X = config.bladeDirection(self_20, value_65)
	local Magnitude = config.bladeDirection(value_66, value_67)
	local position = X:Dot(Magnitude)
	local value_70 = math.clamp(position, -1, 1)
	position = Magnitude - X * value_70
	Magnitude = position.Magnitude

	if Magnitude < 1e-6 then
		return value_68, value_69
	end

	local X_2 = position / Magnitude
	position = math.atan2(Magnitude, value_70)
	value_70 = -X.X
	local value_71 = math.atan2(value_70, X_2.X) % math.pi

	if value_71 > 0.0001 and (value_71 < position - 0.0001 and (X * math.cos(value_71) + X_2 * math.sin(value_71)).Z > 0) then
		return value_68, value_69
	end

	if flag_8 and leavesReach(X, X_2, position, self_20, flag_8) then
		return value_68, value_69
	end

	value_69, value_68 = config.aimFrame(self_20, value_65)
	return X_2:Dot(value_69) * position, X_2:Dot(value_68) * position
end
config.aimWay = aimWay

local function armOf(self_21: number, param_20: number, value_72: number, value_73: number) --[[ Line: 940 ]]
	--[[
	Upvalues:
		[1] = config
	--]]
	local value_74, value_76 = config.aimFrame(self_21, param_20)
	local value_75 = math.cos(param_20)
	local position_2 = value_74 * (value_72 * math.max(value_75, 0.3)) + value_76 * value_73
	local Magnitude_2 = position_2.Magnitude

	if Magnitude_2 < 1e-6 then
		return self_21, param_20, 0, 0
	end

	value_76 = config.bladeDirection(self_21, param_20)
	value_74 = CFrame.fromAxisAngle(value_76:Cross(position_2 / Magnitude_2), -Magnitude_2)
	local v_50
	Magnitude_2, v_50 = config.anglesOf(value_74 * value_76, self_21 - value_72)
	local v_51
	v_51, value_76 = config.aimFrame(Magnitude_2, v_50)
	local v_52 = value_74 * position_2
	return Magnitude_2, v_50, v_52:Dot(v_51), v_52:Dot(value_76)
end
config.armOf = armOf

local function bladeOf(self_22: number, param_21: number, value_77: number, value_78: number) --[[ Line: 958 ]]
	--[[
	Upvalues:
		[1] = config
	--]]
	local value_79 = value_77 * value_77 + value_78 * value_78
	local value_80 = math.sqrt(value_79)

	if value_80 < 1e-6 then
		return self_22, param_21, 0, 0
	end

	local value_82
	value_79, value_82 = config.aimFrame(self_22, param_21)
	local value_81 = value_79 * value_77 + value_82 * value_78
	value_82 = config.bladeDirection(self_22, param_21)
	local value_83 = CFrame.fromAxisAngle(value_82:Cross(value_81 / value_80), value_80)
	local value_84 = value_83 * value_82
	value_82 = math.cos(param_21)
	local v_53, v_54 = config.anglesOf(value_84, self_22 + value_77 / math.max(value_82, 0.3))
	value_84, value_82 = config.aimFrame(v_53, v_54)
	local v_55 = value_83 * value_81
	value_81 = v_55:Dot(value_84)
	value_84 = math.cos(v_54)
	return v_53, v_54, value_81 / math.max(value_84, 0.3), v_55:Dot(value_82)
end
config.bladeOf = bladeOf

local function edgeDirection(self_23: number, param_22: number, value_85: number) --[[ Line: 974 ]]
	--[[
	Upvalues:
		[1] = config
	--]]
	local value_86, value_449 = config.across(self_23, param_22)
	return value_86 * math.cos(value_85) + value_449 * math.sin(value_85)
end
config.edgeDirection = edgeDirection

local function rollForMotion(self_24: number, param_23: number, param_24: vector) --[[ Line: 981 ]]
	--[[
	Upvalues:
		[1] = config
	--]]
	local v_57, v_58 = config.across(self_24, param_23)
	local v_59 = param_24:Dot(v_58)
	v_58 = param_24:Dot(v_57)
	return math.atan2(v_59, v_58)
end
config.rollForMotion = rollForMotion

local function twist(self_25: number, flag_9: boolean?) --[[ Line: 996 ]]
	local value_87 = self_25 * 0.35
	local value_88 = math.clamp(value_87, -0.55, 0.55)
	value_87 = math.abs(self_25) - (math.pi / 2)

	if not flag_9 and value_87 > 0 then
		value_88 = value_88 + math.sign(self_25) * value_87 * 0.8
	end

	return value_88
end
config.twist = twist

local function stanceTurn(self_26: number) --[[ Line: 1013 ]]
	--[[
	Upvalues:
		[1] = SwordConfig
	--]]
	local Stance = SwordConfig.TachiOne.Stance
	local value_89 = Stance.Until - self_26
	local value_90 = Stance.Until - Stance.From
	local v_60 = value_89 / math.max(value_90, 0.001)
	value_90 = math.clamp(v_60, 0, 1)
	return Stance.Turn * value_90 * value_90 * (3 - value_90 * 2)
end
config.stanceTurn = stanceTurn

local function hands(self_27) --[[ Line: 1021 ]]
	local v_61 = self_27.RightArm == nil
	local v_62 = self_27.LeftArm == nil
	return v_61 and v_62 and "Both" or (v_61 and "Right" or (v_62 and "Left" or "None"))
end
config.hands = hands

local function holding(self_28: userdata?, param_25) --[[ Line: 1055 ]]
	--[[
	Upvalues:
		[1] = config
		[2] = DrawStyles
		[3] = HipSwap
	--]]
	local v_63 = config.hands(param_25)
	return self_28 ~= nil and (v_63 == "Both" and DrawStyles.oneHanded(self_28:GetAttribute("DrawStyle"))) and (HipSwap.mirrored(self_28) and "Left" or "Right") or v_63
end
config.holding = holding

local function loneByInjury(self_29) --[[ Line: 1068 ]]
	--[[
	Upvalues:
		[1] = config
	--]]
	return config.oneHanded(config.hands(self_29))
end
config.loneByInjury = loneByInjury

local function readCuts(self_30: userdata) --[[ Line: 1073 ]]
	--[[
	Upvalues:
		[1] = config
	--]]
	local v_64 = {}

	for index_4, entry_2 in config.CUTTABLE do
		local flag_10 = self_30:GetAttribute("Cut_" .. entry_2)

		if type(flag_10) ~= "number" then
			continue
		end

		v_64[entry_2] = flag_10
	end

	return v_64
end
config.readCuts = readCuts

local function reachArm(self_31: Vector2, flag_11: string, value_91: vector?, param_26: number, value_92: vector, value_93: number, value_94: number?, flag_12: boolean?) --[[ Line: 1096 ]]
	local value_95 = self_31 * value_92
	local amount_4 = 1.75 + (value_94 or 0)
	local UpVector, Unit_21

	if value_91 and value_93 > 0 then
		UpVector = value_91 - value_95

		if UpVector.Magnitude > 0.001 then
			local Unit_20 = (UpVector.Magnitude - amount_4) * 0.5
			value_95 = value_95 + UpVector.Unit * math.clamp(Unit_20, 0, value_93)
		end
	end

	if value_91 then
		local Unit_20 = value_91 - value_95

		if Unit_20.Magnitude > 0.05 then
			Unit_21 = Unit_20.Unit
		else
			Unit_21 = -self_31.UpVector
		end
	else
		local Unit_20 = flag_11 == "RightArm" and 0.12 or -0.12
		Unit_21 = self_31:VectorToWorldSpace((Vector3.new(Unit_20, -1, -0.15))).Unit
	end

	local Unit_20 = -Unit_21

	if flag_12 == true or flag_11 == "RightArm" and flag_12 ~= false then
		UpVector = -self_31.LookVector
	else
		UpVector = self_31.UpVector
	end

	local Unit_22 = UpVector:Cross(Unit_20)
	local Magnitude_3

	if Unit_22.Magnitude > 0.0001 then
		local Unit_23 = Unit_22.Unit
		Magnitude_3 = Unit_22.Magnitude
		Unit_22 = UpVector:Dot(Unit_20)
		local v_65 = CFrame.fromAxisAngle(Unit_23, (math.atan2(Magnitude_3, Unit_22))):VectorToWorldSpace(v_33)
	end

	if value_91 then
		Magnitude_3 = (value_91 - value_95).Magnitude - amount_4
		amount_4 = math.clamp(Magnitude_3, -0.3, param_26)
	else
		amount_4 = 0
	end

	return CFrame.fromMatrix(value_95 + Unit_21 * (amount_4 + 0.75), self_31.RightVector.Unit, Unit_20)
end
config.reachArm = reachArm

local function hold(param_27: string, flag_13: vector?, param_28: string, param_29: number, param_30, param_31: number?, param_32: number?) --[[ Line: 1147 ]]
	--[[
	Upvalues:
		[1] = config
	--]]
	local paramTable = param_30 or config.SHOULDERS
	local param_33 = param_32 or (paramTable == config.HOLD_SHOULDERS and 0.5 or 0)
	local state_table_4 = {
		["drawShoulders"] = nil,
		["Magnitude"] = nil,
		["Unit"] = nil,
		["HILT_BACK"] = nil,
		["hiltEnd"] = nil,
		["Dot"] = nil,
		["At"] = flag_13
	}

	if not flag_13 then
		param_28 = nil
	end

	state_table_4.On = param_28
	state_table_4.Pivot = paramTable[param_27]
	state_table_4.Stretch = param_33
	state_table_4.Slide = param_29
	state_table_4.Gap = flag_13 and (param_31 or 0) or 0
	return state_table_4
end

local function armFor(param_34: Vector2, param_35: string, Forward) --[[ Line: 1154 ]]
	--[[
	Upvalues:
		[1] = config
	--]]
	return config.reachArm(param_34, param_35, Forward.At, Forward.Slide, Forward.Pivot, Forward.Stretch, Forward.Gap, Forward.Forward)
end

local function kickingLeg(self_32) --[[ Line: 1160 ]]
	return self_32.RightLeg == nil and "RightLeg" or (self_32.LeftLeg == nil and "LeftLeg" or nil)
end
config.kickingLeg = kickingLeg

local function kickReaches(delta_3: Vector2, value_96: vector, flag_14: number, param_36: number) --[[ Line: 1174 ]]
	local X_3 = value_96 - delta_3.Position
	local vector3_3 = Vector3.new(X_3.X, 0, X_3.Z)
	local Magnitude_4 = vector3_3.Magnitude

	if X_3.Y < -3.5 or (X_3.Y > 2 or flag_14 < Magnitude_4) then
		return false, Magnitude_4
	end

	if Magnitude_4 < 0.6 then
		return true, Magnitude_4
	end

	local LookVector = delta_3.LookVector
	local vector3_4 = Vector3.new(LookVector.X, 0, LookVector.Z)

	if vector3_4.Magnitude < 0.01 then
		return false, Magnitude_4
	end

	local v_66 = vector3_3.Unit:Dot(vector3_4.Unit)
	local v_67 = math.rad(param_36)
	return math.cos(v_67) <= v_66, Magnitude_4
end
config.kickReaches = kickReaches

local function leg(self_33: string, value_97: number, value_98: number) --[[ Line: 1193 ]]
	--[[
	Upvalues:
		[1] = config
	--]]
	return CFrame.new(config.HIPS[self_33]) * CFrame.Angles(value_97, 0, value_98) * CFrame.new(0, -1, 0)
end
config.leg = leg

local function turnedLegs(self_34: number) --[[ Line: 1202 ]]
	--[[
	Upvalues:
		[1] = config
	--]]
	local value_99 = CFrame.Angles(0, self_34, 0)
	return {
		["drawShoulders"] = nil,
		["Magnitude"] = nil,
		["RightLeg"] = value_99 * config.leg("RightLeg", 0, 0),
		["LeftLeg"] = value_99 * config.leg("LeftLeg", 0, 0)
	}
end
config.turnedLegs = turnedLegs

local function wipeShown(self_35) --[[ Line: 1247 ]]
	return self_35.WipeBoth and (self_35.Wipe > 2 and self_35.Wipe < 4) and 2 or self_35.Wipe
end
config.wipeShown = wipeShown

local function wipeAlong(self_36: number) --[[ Line: 1254 ]]
	local amount_5

	if self_36 <= 1 then
		amount_5 = 0
	elseif self_36 <= 2 then
		amount_5 = self_36 - 1
	elseif self_36 <= 3 then
		amount_5 = 3 - self_36
	else
		amount_5 = self_36 > 4 and 1 or self_36 - 3
	end

	return math.clamp(amount_5, 0, 1) * 0.87 + 0.08
end
config.wipeAlong = wipeAlong

config.BEND = Blade.Curve / Blade.Length

local function bladeLength(self_37: userdata?) --[[ Line: 1267 ]]
	--[[
	Upvalues:
		[1] = Weapons
	--]]
	local v_68

	if self_37 then
		v_68 = self_37:GetAttribute("BladeLength")
	else
		v_68 = self_37
	end

	if type(v_68) == "number" then
		return v_68
	else
		return Weapons.get(Weapons.of(self_37)).Length
	end
end
config.bladeLength = bladeLength

local function isSingleKatana(self_38: userdata?) --[[ Line: 1277 ]]
	--[[
	Upvalues:
		[1] = Weapons
	--]]
	if self_38 == nil then
		return false
	end

	local DrawStyle_2 = self_38:GetAttribute("DrawStyle")

	if DrawStyle_2 == "Dual" or DrawStyle_2 == "Iai" then
		DrawStyle_2 = false
	else
		DrawStyle_2 = Weapons.of(self_38) == "Katana"
	end

	return DrawStyle_2
end
config.isSingleKatana = isSingleKatana

local function isIai(self_39: userdata?) --[[ Line: 1285 ]]
	--[[
	Upvalues:
		[1] = config
	--]]
	local flag_15

	if self_39 == nil or self_39:GetAttribute("DrawStyle") ~= "Iai" then
		flag_15 = false
	else
		flag_15 = config.hands(config.readCuts(self_39)) == "Both"
	end

	return flag_15
end
config.isIai = isIai

local function isOneHandStyle(self_40: userdata?) --[[ Line: 1292 ]]
	--[[
	Upvalues:
		[1] = DrawStyles
	--]]
	local flag_16

	if self_40 == nil then
		flag_16 = false
	else
		flag_16 = DrawStyles.oneHanded(self_40:GetAttribute("DrawStyle"))
	end

	return flag_16
end
config.isOneHandStyle = isOneHandStyle

local function clashFirm(self_41: userdata?) --[[ Line: 1308 ]]
	--[[
	Upvalues:
		[1] = Weapons
		[2] = config
		[3] = SwordConfig
	--]]
	local value_100 = Weapons.of(self_41)
	local value_101 = Weapons.feel(value_100, "Firm")

	if config.isOneHandStyle(self_41) then
		value_101 = value_101 * SwordConfig.TachiOne.Firm
	end

	return value_101 + Weapons.firmAt(value_100, Weapons.stageOf(self_41))
end
config.clashFirm = clashFirm

local function dashScale(self_42: userdata?) --[[ Line: 1322 ]]
	--[[
	Upvalues:
		[1] = config
		[2] = SwordConfig
	--]]
	if config.isIai(self_42) then
		return SwordConfig.Iai.DashLonger
	else
		return not config.isOneHandStyle(self_42) and 1 or SwordConfig.TachiOne.Dash
	end
end
config.dashScale = dashScale

local function iaiLunge(self_43) --[[ Line: 1335 ]]
	--[[
	Upvalues:
		[1] = SwordConfig
	--]]
	if not self_43.Cutting then
		return 0
	end

	local amount_6 = math.rad(SwordConfig.Iai.Lunge.In)

	if amount_6 > 0 then
		local v_69 = self_43.Arc / amount_6
		amount_6 = math.clamp(v_69, 0, 1)
	else
		amount_6 = 1
	end

	return amount_6 * amount_6 * (3 - amount_6 * 2)
end
config.iaiLunge = iaiLunge

local function bendOf(self_44: string?) --[[ Line: 1347 ]]
	--[[
	Upvalues:
		[1] = weaponShape
	--]]
	return weaponShape(self_44).Bend
end
config.bendOf = bendOf

local function wornSaya(self_45: string?, flag_17: boolean?) --[[ Line: 1355 ]]
	--[[
	Upvalues:
		[1] = weaponShape
	--]]
	local Worn = weaponShape(self_45).Worn

	if not flag_17 then
		return Worn
	end

	local position_3 = Worn.Position
	local XVector = Worn.XVector
	local YVector = Worn.YVector
	local v_70 = -position_3.X
	local vector3_5 = Vector3.new(v_70, position_3.Y, position_3.Z)
	local v_71 = -XVector.X
	local vector3_6 = Vector3.new(v_71, XVector.Y, XVector.Z)
	v_71 = -YVector.X
	return CFrame.fromMatrix(vector3_5, vector3_6, (Vector3.new(v_71, YVector.Y, YVector.Z)))
end
config.wornSaya = wornSaya

local function alongSaya(delta_4: Vector2, value_102: number, value_103: number?) --[[ Line: 1368 ]]
	--[[
	Upvalues:
		[1] = config
	--]]
	local value_104 = 1 / (value_103 or config.BEND)
	local value_105 = value_102 / value_104
	return delta_4.Position - delta_4.UpVector * (value_104 * math.sin(value_105)) - delta_4.RightVector * (value_104 * (1 - math.cos(value_105)))
end
config.alongSaya = alongSaya

local function tipOf(delta_5: Vector2, value_106: number, TipOnCurve) --[[ Line: 1380 ]]
	--[[
	Upvalues:
		[1] = Blade
	--]]
	local value_107 = delta_5.Position + delta_5.UpVector * Blade.GuardOffset

	if not TipOnCurve.TipOnCurve then
		return value_107 + delta_5.UpVector * value_106
	end

	local value_108 = 1 / TipOnCurve.Bend
	local value_109 = value_106 * TipOnCurve.Bend
	return value_107 + delta_5.UpVector * (value_108 * math.sin(value_109)) - delta_5.RightVector * (value_108 * (1 - math.cos(value_109)))
end

local function downwardAim(Sheathed, delta_6: Vector2) --[[ Line: 1397 ]]
	--[[
	Upvalues:
		[1] = config
	--]]
	if not Sheathed.Sheathed or not Sheathed.Ready and Sheathed.Draw <= 0 or Sheathed.Align < 1 then
		return 0
	end

	local Roll = config.drawPlan(Sheathed.Yaw, Sheathed.Pitch)

	if Roll.Roll == nil then
		return 0
	end

	local X_4 = (Roll.Roll - 150) / 15
	Roll = math.clamp(X_4, 0, 1)

	if Roll <= 0 then
		return 0
	end

	X_4 = delta_6.UpVector:Cross(delta_6.RightVector)
	local vector2 = Vector2.new(X_4.X, X_4.Z)

	if vector2.Magnitude < 0.2 then
		return 0
	end

	local value_110 = X_4:Dot(delta_6.Position) - X_4.Y * 0.8
	X_4 = math.abs(value_110) / vector2.Magnitude

	if X_4 >= 4.5 then
		return 0
	end

	local value_111 = vector2 * (value_110 / (vector2.Magnitude * vector2.Magnitude))
	local Unit_24 = Vector2.new(-vector2.Y, vector2.X).Unit
	local X_5 = 20.25 - X_4 * X_4
	X_4 = Unit_24 * math.sqrt(X_5)
	local Y_3 = value_111 + X_4
	X_5 = value_111 - X_4

	if Y_3.Y < X_5.Y then
		X_5 = Y_3
	end

	Y_3 = -X_5.X
	value_111 = -X_5.Y
	X_5 = -math.atan2(Y_3, value_111)
	return math.clamp(X_5, -0.4363323129985824, 0.4363323129985824) * Roll
end

local function solveSheathed(LeftRest, flag_18: string, value_112: number, flag_19: boolean?, value_113: vector?, param_37) --[[ Line: 1431 ]]
	--[[
	Upvalues:
		[1] = weaponShape
		[2] = config
		[3] = Blade
		[4] = SwordConfig
		[5] = downwardAim
		[6] = tipOf
	--]]
	local EdgeDownIn_2 = param_37 or weaponShape(nil)
	local value_114 = math.clamp(LeftRest.Draw, 0, 1)
	local value_115 = EdgeDownIn_2.TwoStep and (LeftRest.Ready and not flag_19) and (EdgeDownIn_2.TwoStep.Clear or 0) or 0
	local value_116 = (value_112 + value_115) * value_114
	local Ready = LeftRest.Ready or value_114 > 0
	local value_117, value_147, value_450, value_451 = config.saya(LeftRest, flag_19, EdgeDownIn_2.Key)
	local value_118 = CFrame.Angles(-value_451, 0, 0) * CFrame.Angles(0, value_147, 0)
	local RightVector = value_117 * CFrame.new(0, -value_450 * value_114, 0)

	if value_113 then
		local v_74 = RightVector + value_113
	end

	local Slide = config.DRAW_ARM.Slide
	local Stretch = config.DRAW_ARM.Stretch
	local value_119

	if Slide <= Stretch then
		value_119 = 2 * Slide
	else
		value_119 = Stretch + Slide
	end

	local function keepRight() --[[ Line: 1463 ]]
		--[[
		Upvalues:
			[1] = Ready
			[2] = flag_18
			[3] = value_118
			[4] = flag_19
			[5] = config
			[6] = RightVector
			[7] = Blade
			[8] = value_116
			[9] = value_119
		--]]
		if Ready and (flag_18 == "Both" or flag_18 == "Right") then
			local value_120 = value_118

			if flag_19 then
				local v_77 = config.HOLD_SHOULDERS
			else
				local v_77 = config.DRAW_SHOULDERS
			end

			local value_121 = value_120 * v_77.RightArm
			local v_77 = RightVector.Position + RightVector.UpVector * (Blade.GuardOffset + value_116) - value_121
			value_120 = 1.85 + value_119
			local value_122 = math.clamp(v_77.Magnitude, 1.55, value_120)

			if v_77.Magnitude > 0.001 and value_122 ~= v_77.Magnitude then
				local v_78 = RightVector + v_77.Unit * (value_122 - v_77.Magnitude)
			end
		end
	end

	local function keepLeft() --[[ Line: 1474 ]]
		--[[
		Upvalues:
			[1] = Ready
			[2] = flag_18
			[3] = value_118
			[4] = config
			[5] = RightVector
			[6] = value_115
		--]]
		if Ready and flag_18 == "Both" then
			local value_123 = value_118 * config.HOLD_SHOULDERS.LeftArm
			local value_124 = RightVector.Position - RightVector.UpVector * 0.28
			local Unit_25 = value_124 - value_123
			local v_79 = 2.45 + value_115
			local value_125 = math.clamp(Unit_25.Magnitude, 1.8, v_79)

			if value_125 ~= Unit_25.Magnitude then
				local v_80 = RightVector + (value_123 + Unit_25.Unit * value_125 - value_124)
			end
		end
	end

	if flag_19 and (Ready and (flag_18 == "Both" or flag_18 == "Right")) then
		local Dual_6 = SwordConfig.Dual
		local value_126 = Dual_6.Mouth - Dual_6.Hilt.Unit * Dual_6.Belt + (value_113 or Vector3.new(0, 0, 0))
		local v_81

		if flag_19 then
			v_81 = config.HOLD_SHOULDERS
		else
			v_81 = config.DRAW_SHOULDERS
		end

		local value_127 = value_118 * v_81.RightArm
		local Unit_26 = RightVector.UpVector:Cross(RightVector.RightVector).Unit

		for index_5 = 1, 6 do
			local value_128 = RightVector.Position + RightVector.UpVector * (Blade.GuardOffset + value_112 * value_114)
			local value_129 = (value_128 - value_127).Magnitude - (1.85 + value_119)
			local value_130 = value_128 - value_126
			local value_131 = value_127 - value_126
			local position_4 = value_130 - Unit_26 * value_130:Dot(Unit_26)
			local position_5 = value_131 - Unit_26 * value_131:Dot(Unit_26)

			if value_129 <= 0.001 or (position_4.Magnitude < 0.001 or position_5.Magnitude < 0.001) then
				break
			end

			local v_82 = position_4:Cross(position_5):Dot(Unit_26)
			local v_83 = position_4:Dot(position_5)
			local v_84 = math.atan2(v_82, v_83)
			local value_132 = math.sign(v_84)
			local value_133 = math.abs(v_84)
			local value_134 = value_129 / position_4.Magnitude
			local value_135 = value_132 * math.min(value_133, value_134)

			if math.abs(value_135) < 0.0001 then
				break
			end

			RightVector = CFrame.new(value_126) * CFrame.fromAxisAngle(Unit_26, value_135) * CFrame.new(-value_126) * RightVector
		end
	end

	keepRight()

	if Ready and flag_18 == "Both" then
		local value_136 = value_118 * config.HOLD_SHOULDERS.LeftArm
		local value_137 = RightVector.Position - RightVector.UpVector * 0.28
		local Unit_27 = value_137 - value_136
		local v_85 = 2.45 + value_115
		local value_138 = math.clamp(Unit_27.Magnitude, 1.8, v_85)

		if value_138 ~= Unit_27.Magnitude then
			local v_86 = RightVector + (value_136 + Unit_27.Unit * value_138 - value_137)
		end
	end

	keepRight()

	if Ready and flag_18 == "Both" then
		local value_139 = value_118 * config.HOLD_SHOULDERS.LeftArm
		local value_140 = RightVector.Position - RightVector.UpVector * 0.28
		local Unit_28 = value_140 - value_139
		local v_87 = 2.45 + value_115
		local value_141 = math.clamp(Unit_28.Magnitude, 1.8, v_87)

		if value_141 ~= Unit_28.Magnitude then
			local v_88 = RightVector + (value_139 + Unit_28.Unit * value_141 - value_140)
		end
	end

	keepRight()

	if Ready and flag_18 == "Both" then
		local value_142 = value_118 * config.HOLD_SHOULDERS.LeftArm
		local value_143 = RightVector.Position - RightVector.UpVector * 0.28
		local Unit_29 = value_143 - value_142
		local v_89 = 2.45 + value_115
		local value_144 = math.clamp(Unit_29.Magnitude, 1.8, v_89)

		if value_144 ~= Unit_29.Magnitude then
			local v_90 = RightVector + (value_142 + Unit_29.Unit * value_144 - value_143)
		end
	end

	keepRight()
	local value_145 = flag_19 and 0 or downwardAim(LeftRest, RightVector)

	if value_145 ~= 0 then
		local value_146 = CFrame.Angles(0, value_145, 0)
		local v_91 = value_146 * value_118
		local v_92 = value_146 * RightVector
		value_147 = value_147 + value_145
	end

	local UpVector_2 = RightVector.UpVector
	local value_148 = EdgeDownIn_2.Bend * value_116
	local value_149 = -UpVector_2 * math.cos(value_148) + RightVector.RightVector * math.sin(value_148)
	local v_93 = RightVector.RightVector * math.cos(value_148) + UpVector_2 * math.sin(value_148)
	local value_150 = config.alongSaya(RightVector, -value_116, EdgeDownIn_2.Bend) - value_149 * Blade.GuardOffset
	local RightVector_2 = CFrame.fromMatrix(value_150, v_93, value_149)
	local value_151 = math.clamp(LeftRest.Align, 0, 1)

	if value_151 < 1 then
		local value_152 = config.alongSaya(RightVector, value_112 - value_116, EdgeDownIn_2.Bend)
		local value_153 = CFrame.fromAxisAngle(RightVector.ZVector, (EdgeDownIn_2.EdgeDownIn and 0.6 or -0.6) * (1 - value_151))
		RightVector_2 = CFrame.new(value_152) * value_153 * CFrame.new(-value_152) * RightVector_2
		local position_6 = RightVector_2.Position
		local UpVector_3 = RightVector_2.UpVector
	end

	local flag_20 = flag_18 == "Both" and true or flag_18 == "Right"
	local flag_21 = flag_18 == "Both" and true or flag_18 == "Left"
	local flag_22 = RightVector.Position - UpVector_2 * 0.28
	local value_154 = nil
	local v_94 = nil

	if Ready and flag_20 then
		if flag_21 then
			value_154 = value_150
		else
			value_154 = value_150
			flag_22 = nil
		end
	elseif Ready and flag_21 then
		flag_22 = value_150
		local text_6 = "Katana"
	elseif flag_21 and LeftRest.LeftRest then
		if flag_19 then
			flag_22 = v_94
		end
	else
		flag_22 = v_94
	end

	local HOLD_SHOULDERS

	if Ready then
		HOLD_SHOULDERS = config.HOLD_SHOULDERS
	else
		HOLD_SHOULDERS = nil
	end

	local state_table_5 = {
		["WornLean"] = nil,
		["smoothThrough"] = nil
	}
	local state_table_6

	if Ready then
		local v_95

		if flag_19 then
			v_95 = config.HOLD_SHOULDERS
		else
			v_95 = config.DRAW_SHOULDERS
		end

		local RightArm = v_95 or config.SHOULDERS
		local Stretch_2 = config.DRAW_ARM.Stretch or (RightArm == config.HOLD_SHOULDERS and 0.5 or 0)
		state_table_6 = {
			["Dual"] = nil,
			["CutTilt"] = nil,
			["CutDrop"] = nil,
			["TachiOne"] = nil,
			["carriedSaya"] = nil,
			["cutRoll"] = nil,
			["At"] = value_154,
			["On"] = value_154 and "Katana" or nil,
			["Pivot"] = RightArm.RightArm,
			["Stretch"] = Stretch_2,
			["Slide"] = config.DRAW_ARM.Slide,
			["Gap"] = value_154 and 0.1 or 0
		}
	else
		local SHOULDERS = config.SHOULDERS
		local v_96 = SHOULDERS == config.HOLD_SHOULDERS and 0.5 or 0
		state_table_6 = {
			["Dual"] = nil,
			["CutTilt"] = nil,
			["CutDrop"] = nil,
			["TachiOne"] = nil,
			["carriedSaya"] = 0.5,
			["cutRoll"] = nil,
			["At"] = value_154,
			["On"] = value_154 and "Katana" or nil,
			["Pivot"] = SHOULDERS.RightArm,
			["Stretch"] = v_96,
			["Gap"] = value_154 and 0.1 or 0
		}
	end

	state_table_5.RightArm = state_table_6
	local v_97 = 0.35 + value_115
	local LeftArm = HOLD_SHOULDERS or config.SHOULDERS
	local v_98 = LeftArm == config.HOLD_SHOULDERS and 0.5 or 0
	local state_table_7 = {
		["Dual"] = nil,
		["CutTilt"] = nil,
		["CutDrop"] = nil,
		["TachiOne"] = nil,
		["carriedSaya"] = nil,
		["cutRoll"] = nil,
		["At"] = flag_22
	}

	if not flag_22 then
		local text_6 = nil
	end

	state_table_7.On = "Saya"
	state_table_7.Pivot = LeftArm.LeftArm
	state_table_7.Stretch = v_98
	state_table_7.Slide = v_97
	state_table_7.Gap = flag_22 and 0.1 or 0
	state_table_5.LeftArm = state_table_7
	local state_table_8 = {
		["Vector2"] = nil,
		["calmHand"] = nil,
		["Sweep"] = nil,
		["Wrist"] = nil,
		["Draws"] = nil,
		["Name"] = nil,
		["Swipe"] = nil,
		["WornLean"] = nil,
		["smoothThrough"] = nil,
		["From"] = nil,
		["Cuts"] = nil,
		["Cut"] = nil,
		["Iai"] = true,
		["Torso"] = value_118,
		["Head"] = CFrame.new(value_118 * config.HEAD_OFFSET) * CFrame.Angles(0, value_147 * 0.2, 0),
		["Grip"] = RightVector_2,
		["Dir"] = value_149,
		["Edge"] = RightVector_2.RightVector,
		["BladeBase"] = value_150 + value_149 * Blade.GuardOffset,
		["BladeTip"] = tipOf(RightVector_2, value_112, EdgeDownIn_2)
	}
	local RightArm_2 = state_table_5.RightArm
	state_table_8.RightArm = config.reachArm(value_118, "RightArm", RightArm_2.At, RightArm_2.Slide, RightArm_2.Pivot, RightArm_2.Stretch, RightArm_2.Gap, RightArm_2.Forward)
	local LeftArm_2 = state_table_5.LeftArm
	state_table_8.LeftArm = config.reachArm(value_118, "LeftArm", LeftArm_2.At, LeftArm_2.Slide, LeftArm_2.Pivot, LeftArm_2.Stretch, LeftArm_2.Gap, LeftArm_2.Forward)
	state_table_8.Hands = state_table_5
	state_table_8.HasSword = flag_18 ~= "None"
	state_table_8.Saya = RightVector
	return state_table_8
end

local function armRoom(Unit_30: vector, flag_23: vector) --[[ Line: 1598 ]]
	--[[
	Upvalues:
		[1] = SwordConfig
	--]]
	local Cut_2 = SwordConfig.Sheath.Cut
	local v_99 = math.rad(Cut_2.ArmFront)
	local value_155 = -math.sin(v_99)
	local v_100 = math.rad(Cut_2.ArmLow)
	local value_156 = -math.sin(v_100)
	local flag_24 = CFrame.fromAxisAngle(flag_23, 0.05235987755982989)

	local function first(flag_25: (...any) -> ...any) --[[ Line: 1605 ]]
		--[[
		Upvalues:
			[1] = Unit_30
			[2] = flag_24
			[3] = flag_23
		--]]
		local Unit_31 = Unit_30.Unit
		local flag_26 = flag_25(Unit_31)

		if flag_26 <= 0 and flag_25(flag_24:VectorToWorldSpace(Unit_31)) <= flag_26 then
			return 0
		end

		for index_6 = 1, 120 do
			local v_101 = flag_24:VectorToWorldSpace(Unit_31)
			local flag_27 = flag_25(v_101)

			if flag_26 > 0 and flag_27 <= 0 then
				local flag_28 = 0.05235987755982989

				for index_7 = 1, 10 do
					local flag_29 = (flag_30 + flag_28) / 2

					if flag_25(CFrame.fromAxisAngle(flag_23, flag_29):VectorToWorldSpace(Unit_31)) > 0 then
						local flag_30 = flag_29
					else
						flag_28 = flag_29
					end
				end

				return (index_6 - 1) * 0.05235987755982989 + 0
			end

			flag_26 = flag_27
			Unit_31 = v_101
		end

		return (1 / 0)
	end

	local v_102 = first(function(Z) --[[ Line: 1631 ]]
		--[[
		Upvalues:
			[1] = value_155
		--]]
		return value_155 - Z.Z
	end)
	local v_103 = first(function(Y_4) --[[ Line: 1633 ]]
		--[[
		Upvalues:
			[1] = value_156
		--]]
		return Y_4.Y - value_156
	end)
	return math.min(v_102, v_103)
end

local function solveCut(Pitch_2, flag_31: string, param_38: number, flag_32: boolean?, param_39: vector?, param_40, flag_33: boolean?, flag_34: number?) --[[ Line: 1666 ]]
	--[[
	Upvalues:
		[1] = weaponShape
		[2] = solveSheathed
		[3] = Pose
		[4] = config
		[5] = armRoom
		[6] = SwordConfig
		[7] = Blade
		[8] = tipOf
	--]]
	local TwoStep_2 = param_40 or weaponShape(nil)
	local HasSword = solveSheathed(Pose.sheathed(true, Pitch_2.Yaw, Pitch_2.Pitch, 1), flag_31, param_38, flag_32, param_39, TwoStep_2)
	local Unit_32 = HasSword.Dir:Cross(HasSword.Edge)
	local Y_5 = Unit_32.Magnitude <= 0.001 and Vector3.new(0, 1, 0) or Unit_32.Unit
	local Sweep_6 = config.drawPlan(Pitch_2.Yaw, Pitch_2.Pitch, flag_32)
	local Wrist_2 = Sweep_6.Wrist or 0
	local value_157 = math.rad(Wrist_2)
	local v_104 = CFrame.fromAxisAngle(Y_5, Pitch_2.Arc)
	local v_105

	if flag_32 then
		v_105 = config.HOLD_SHOULDERS
	else
		v_105 = config.DRAW_SHOULDERS
	end

	local RightArm_3 = v_105.RightArm
	local value_158 = HasSword.Torso:PointToObjectSpace(HasSword.Grip.Position)
	local amount_7

	if TwoStep_2.TwoStep and (Sweep_6.Sweep and not (flag_32 or flag_33)) then
		local TwoStep_3 = TwoStep_2.TwoStep
		local v_106 = (Sweep_6.Wrist or 0) * TwoStep_3.Ready
		local Sweep_7 = Sweep_6.Sweep or 0
		local v_107 = math.clamp(v_106, 0, Sweep_7)
		local value_159 = math.rad(v_107)
		local Back_2 = TwoStep_3.Back or 0
		local v_108 = math.rad(Back_2)
		local v_109 = value_159 * (TwoStep_3.BackMost or 0)
		amount_7 = math.clamp(v_108, 0, v_109)
		local v_110 = value_159 - amount_7
	else
		amount_7 = 0
	end

	local flag_35

	if flag_34 then
		flag_35 = flag_34
	else
		local v_111 = Pitch_2.Arc - value_157
		local v_112 = amount_7 <= 0 and 0 or -amount_7
		flag_35 = math.max(v_111, v_112)
	end

	local value_160 = armRoom(value_158 - RightArm_3, HasSword.Torso:VectorToObjectSpace(Y_5))

	if flag_32 then
		flag_35 = math.min(flag_35, value_160)
	end

	local amount_8 = flag_35 - value_160

	if amount_8 <= -0.2617993877991494 then
		amount_8 = 0
	elseif amount_8 < 0.2617993877991494 then
		amount_8 = (amount_8 + 0.2617993877991494) ^ 2 / 1.0471975511965976
	end

	local amount_9

	if flag_32 then
		amount_9 = 0
	else
		local v_113 = math.rad(SwordConfig.Sheath.Cut.BodyTurn)
		amount_9 = math.min(amount_8, v_113)
	end

	local value_161 = amount_9 * Y_5.Y
	local value_162 = CFrame.Angles(0, value_161, 0)
	local value_163 = value_162 * HasSword.Torso

	if flag_32 then
		local Dual_7 = SwordConfig.Dual
		local v_114 = Pitch_2.Arc / math.rad(Dual_7.CutIn)
		local value_164 = math.clamp(v_114, 0, 1)
		local value_165 = value_164 * value_164 * (3 - value_164 * 2)
		local value_166 = value_163 + (Vector3.new(0, -1, 0) - value_163 * Vector3.new(0, -1, 0)) * value_165
		local v_115 = CFrame.new(Vector3.new(0, -1, 0)) * CFrame.Angles(-Dual_7.CutLean * value_165, 0, 0) * CFrame.new(Vector3.new(-0, 1, -0)) * value_166
	end

	local amount_10

	if flag_33 and (not flag_32 and flag_31 == "Both") then
		local Lunge = SwordConfig.Iai.Lunge
		local value_167 = config.iaiLunge(Pitch_2)
		local value_168 = CFrame.new(0, -Lunge.Drop * value_167, -Lunge.Forward * value_167) * CFrame.new(Vector3.new(0, -1, 0))
		local value_169 = value_168 * CFrame.Angles(-math.rad(Lunge.Lean) * value_167, 0, 0) * CFrame.new(Vector3.new(-0, 1, -0))
		value_163 = value_169 * value_163
		amount_10 = Lunge.Reach * value_167
	else
		amount_10 = 0
	end

	local position_7 = HasSword.Grip.Position

	local function onPlane(value_170: vector) --[[ Line: 1722 ]]
		--[[
		Upvalues:
			[1] = Y_5
			[2] = position_7
		--]]
		return value_170 - Y_5 * (value_170 - position_7):Dot(Y_5)
	end

	local value_171 = HasSword.Torso * RightArm_3
	local value_172 = value_163 * RightArm_3
	local value_173 = (position_7 - value_171).Magnitude + amount_10
	local value_174 = value_171 - Y_5 * (value_171 - position_7):Dot(Y_5)
	local value_175 = value_172 - Y_5 * (value_172 - position_7):Dot(Y_5)
	local Magnitude_5 = (value_172 - value_175).Magnitude
	local v_116 = value_173 * value_173 - Magnitude_5 * Magnitude_5
	local v_117 = math.max(v_116, 0.04)
	local value_176 = math.sqrt(v_117)
	local Unit_33 = position_7 - value_174
	local v_u_118

	if Unit_33.Magnitude > 0.001 then
		v_u_118 = Unit_33.Unit
	else
		v_u_118 = HasSword.Dir
	end

	local function handAt(value_177: number) --[[ Line: 1732 ]]
		--[[
		Upvalues:
			[1] = value_175
			[2] = Y_5
			[3] = v_u_118
			[4] = value_176
		--]]
		return value_175 + CFrame.fromAxisAngle(Y_5, value_177):VectorToWorldSpace(v_u_118) * value_176
	end

	if amount_7 > 0 then
		local value_178 = value_163 * config.HEAD_OFFSET

		local function clear(value_179: number) --[[ Line: 1743 ]]
			--[[
			Upvalues:
				[1] = value_175
				[2] = Y_5
				[3] = v_u_118
				[4] = value_176
				[5] = value_172
				[6] = value_178
			--]]
			local value_180 = value_175 + CFrame.fromAxisAngle(Y_5, value_179):VectorToWorldSpace(v_u_118) * value_176 - value_172
			local value_181 = (value_178 - value_172):Dot(value_180)
			local value_182 = value_180:Dot(value_180)
			local value_183 = value_181 / math.max(value_182, 1e-6)
			return (value_172 + value_180 * math.clamp(value_183, 0, 1) - value_178).Magnitude >= 1.2
		end

		local value_184 = -amount_7
		local value_185 = value_175 + CFrame.fromAxisAngle(Y_5, value_184):VectorToWorldSpace(v_u_118) * value_176 - value_172
		local value_186 = (value_178 - value_172):Dot(value_185)
		local value_187 = value_185:Dot(value_185)
		local value_188 = value_186 / math.max(value_187, 1e-6)

		if (value_172 + value_185 * math.clamp(value_188, 0, 1) - value_178).Magnitude < 1.2 then
			local value_189 = -amount_7

			for index_8 = 1, 10 do
				local value_190 = (value_195 + value_189) / 2
				local value_191 = value_175 + CFrame.fromAxisAngle(Y_5, value_190):VectorToWorldSpace(v_u_118) * value_176 - value_172
				local value_192 = (value_178 - value_172):Dot(value_191)
				local value_193 = value_191:Dot(value_191)
				local value_194 = value_192 / math.max(value_193, 1e-6)

				if (value_172 + value_191 * math.clamp(value_194, 0, 1) - value_178).Magnitude >= 1.2 then
					local value_195 = value_190
				else
					value_189 = value_190
				end
			end

			amount_7 = -0
		end

		if flag_34 then
			local v_119 = -amount_7
			flag_35 = math.max(flag_34, v_119)
		elseif Pitch_2.Arc < value_157 then
			local v_120 = (Pitch_2.Arc - (value_157 - amount_7)) / math.max(amount_7, 1e-6)
			local value_196 = math.clamp(v_120, 0, 1)
			flag_35 = -amount_7 * (1 - (value_196 * 2 * value_196 - value_196 * value_196 * value_196))
		end
	end

	local value_197 = value_175 + CFrame.fromAxisAngle(Y_5, flag_35):VectorToWorldSpace(v_u_118) * value_176
	local value_198 = v_104:VectorToWorldSpace(HasSword.Dir)
	local v_121 = v_104:VectorToWorldSpace(HasSword.Edge)
	local flag_36 = flag_31 == "Left"
	local v_122 = CFrame.identity * value_162 * HasSword.Saya
	local state_table_9 = table.clone(HasSword.Hands.LeftArm)

	if state_table_9.At then
		state_table_9.At = v_56 * (value_162 * state_table_9.At)
	end

	local state_table_10 = {
		["DEFAULT"] = nil,
		["Vector2"] = nil
	}
	local v_123

	if flag_36 then
		v_123 = HasSword.Hands.RightArm
	else
		local v_124 = config.DRAW_ARM.Slide + amount_10
		local v_125

		if flag_32 then
			v_125 = config.HOLD_SHOULDERS
		else
			v_125 = config.DRAW_SHOULDERS
		end

		local v_126 = config.DRAW_ARM.Stretch + amount_10
		local RightArm_4 = v_125 or config.SHOULDERS
		local v_127 = v_126 or (RightArm_4 == config.HOLD_SHOULDERS and 0.5 or 0)
		v_123 = {
			["calmHand"] = nil,
			["Cuts"] = nil,
			["Iai"] = nil,
			["Name"] = nil,
			["Draws"] = nil,
			["Further"] = nil,
			["At"] = value_197,
			["On"] = value_197 and "Katana" or nil,
			["Pivot"] = RightArm_4.RightArm,
			["Stretch"] = v_127,
			["Slide"] = v_124,
			["Gap"] = value_197 and 0.1 or 0
		}
	end

	state_table_10.RightArm = v_123

	if flag_36 then
		local LeftArm_3 = config.HOLD_SHOULDERS or config.SHOULDERS
		local v_128 = LeftArm_3 == config.HOLD_SHOULDERS and 0.5 or 0
		state_table_9 = {
			["calmHand"] = nil,
			["Cuts"] = nil,
			["Iai"] = nil,
			["Name"] = nil,
			["Draws"] = 0.75,
			["Further"] = nil,
			["At"] = value_197,
			["On"] = value_197 and "Katana" or nil,
			["Pivot"] = LeftArm_3.LeftArm,
			["Stretch"] = v_128,
			["Gap"] = value_197 and 0.1 or 0
		}
	end

	state_table_10.LeftArm = state_table_9
	local v_129 = CFrame.fromMatrix(value_197, v_121, value_198)
	local state_table_11 = {
		["get"] = nil,
		["High"] = nil,
		["Worn"] = nil,
		["drawShoulders"] = nil,
		["Magnitude"] = nil,
		["drawPlan"] = nil,
		["drawStance"] = nil,
		["DEFAULT"] = nil,
		["Vector2"] = nil,
		["stanceShares"] = nil,
		["DrawStyle"] = nil,
		["cutRoll"] = nil,
		["GetAttribute"] = false,
		["of"] = nil,
		["twoStep"] = nil,
		["Torso"] = value_163,
		["Head"] = CFrame.Angles(0, value_161 * 0.3, 0) * HasSword.Head.Rotation + value_163 * config.HEAD_OFFSET,
		["Grip"] = v_129,
		["Dir"] = value_198,
		["Edge"] = v_121,
		["BladeBase"] = value_197 + value_198 * Blade.GuardOffset,
		["BladeTip"] = tipOf(v_129, param_38, TwoStep_2)
	}
	local RightArm_5 = state_table_10.RightArm
	state_table_11.RightArm = config.reachArm(value_163, "RightArm", RightArm_5.At, RightArm_5.Slide, RightArm_5.Pivot, RightArm_5.Stretch, RightArm_5.Gap, RightArm_5.Forward)
	local LeftArm_4 = state_table_10.LeftArm
	state_table_11.LeftArm = config.reachArm(value_163, "LeftArm", LeftArm_4.At, LeftArm_4.Slide, LeftArm_4.Pivot, LeftArm_4.Stretch, LeftArm_4.Gap, LeftArm_4.Forward)
	state_table_11.Hands = state_table_10
	state_table_11.HasSword = HasSword.HasSword
	state_table_11.Saya = v_122
	local v_130

	if flag_35 < 0 then
		v_130 = -flag_35
	else
		v_130 = nil
	end

	state_table_11.ArmBack = v_130
	return state_table_11
end

local collectionTable = {
	0.45,
	0.6,
	0.75,
	0.9
}

local function forearmDepth(param_41: vector, param_42: vector) --[[ Line: 1817 ]]
	--[[
	Upvalues:
		[1] = collectionTable
	--]]
	for index_9, collection_3 in collectionTable do
		local X_6 = param_41:Lerp(param_42, collection_3)
		local v_131 = math.abs(X_6.X) - 1
		local value_199 = math.abs(X_6.Y) - 1
		local Z_2 = X_6.Z
		X_6 = math.abs(Z_2) - 0.5
		local v_132 = math.max(v_131, 0)
		local v_133 = math.max(value_199, 0)
		local v_134 = math.max(X_6, 0)
		local Magnitude_6 = Vector3.new(v_132, v_133, v_134).Magnitude
		v_134 = math.max(v_131, value_199, X_6)
		value_199 = math.min(v_134, 0)
		v_134 = 0.45 - Magnitude_6 - value_199
		local v_135 = math.max(v_135, v_134)
	end

	return 0
end

config.forearmDepth = forearmDepth

local function clearOfBody(self_46: vector, value_200: vector, value_201: number) --[[ Line: 1834 ]]
	--[[
	Upvalues:
		[1] = forearmDepth
	--]]
	for index_10 = 1, 3 do
		local flag_37 = forearmDepth(self_46, value_200) - value_201

		if flag_37 <= 0.001 then
			break
		end

		local value_202 = -flag_37
		value_200 = value_200 + Vector3.new(0, 0, value_202)
	end

	return value_200
end
config.clearOfBody = clearOfBody

local function guardGrip(value_203: vector, value_204: number, flag_38: string) --[[ Line: 1869 ]]
	--[[
	Upvalues:
		[1] = Steer
		[2] = config
		[3] = Blade
		[4] = forearmDepth
	--]]
	local Unit_34 = value_203 + Vector3.new(0, -0.35, -0.15)
	local value_205 = Vector3.new(0.4, 0.5, -0.35) + (Unit_34.Magnitude <= 0.001 and Vector3.new(0, 0, -1) or Unit_34.Unit) * 1.55 + value_203 * (value_204 * Steer.ThrustDistance)
	local v_136

	if flag_38 == "Left" then
		v_136 = config.HOLD_SHOULDERS.LeftArm
	else
		v_136 = config.HOLD_SHOULDERS.RightArm
	end

	local LeftArm_5

	if flag_38 == "Both" then
		LeftArm_5 = config.HOLD_SHOULDERS.LeftArm
	else
		LeftArm_5 = nil
	end

	local value_206 = value_203 * Blade.LeftHandBack
	local value_207 = value_204 * 0.8 + 2.2

	local function reach(value_208: vector, value_209: vector) --[[ Line: 1878 ]]
		--[[
		Upvalues:
			[1] = value_207
		--]]
		local Unit_35 = value_208 - value_209
		return value_209 + Unit_35.Unit * math.clamp(Unit_35.Magnitude, 1.85, value_207) - value_208
	end

	for index_11 = 1, 5 do
		local v_137 = forearmDepth(v_136, value_205)
		local value_211

		if LeftArm_5 then
			local v_138 = forearmDepth(LeftArm_5, value_205 - value_206)
			v_137 = math.max(v_137, v_138)
			local value_210 = value_205 - value_206
			local Unit_36 = value_210 - LeftArm_5
			value_211 = value_205 + (LeftArm_5 + Unit_36.Unit * math.clamp(Unit_36.Magnitude, 1.85, value_207) - value_210)
		else
			value_211 = value_205
		end

		local value_212 = -v_137
		local value_213 = value_211 + Vector3.new(0, 0, value_212)
		local Unit_37 = value_213 - v_136
		local value_214 = value_213 + (v_136 + Unit_37.Unit * math.clamp(Unit_37.Magnitude, 1.85, value_207) - value_213)

		if (value_214 - value_205).Magnitude < 0.0001 then
			value_205 = value_214
			break
		end

		value_205 = value_214
	end

	return value_205
end

local function stanceGrip(value_215: vector, value_216: number, param_43: vector, param_44: number) --[[ Line: 1907 ]]
	--[[
	Upvalues:
		[1] = SwordConfig
		[2] = config
	--]]
	local Arm = SwordConfig.TachiOne.Stance.Arm
	local value_217 = -Arm.Down
	local value_218 = -Arm.Forward
	local Unit_38 = value_215 + Vector3.new(Arm.Out, value_217, value_218)
	local Unit_39 = Unit_38.Magnitude <= 0.001 and Vector3.new(0, 0, -1) or Unit_38.Unit
	local RightArm_6 = config.HOLD_SHOULDERS.RightArm
	value_217 = param_43:Lerp(RightArm_6 + Unit_39 * (value_216 * 0.45 + 1.85), param_44)
	local Unit_40 = value_217 - RightArm_6

	if Unit_40.Magnitude < 1.85 and Unit_40.Magnitude > 0.001 then
		value_217 = RightArm_6 + Unit_40.Unit * 1.85
	end

	return value_217
end

local function dualGrip(value_219: vector) --[[ Line: 1930 ]]
	--[[
	Upvalues:
		[1] = SwordConfig
		[2] = config
	--]]
	local Arm_2 = SwordConfig.Dual.Arm
	local value_220 = -Arm_2.Down
	local value_221 = -Arm_2.Forward
	local Unit_41 = value_219 + Vector3.new(Arm_2.Out, value_220, value_221)
	local Unit_42 = Unit_41.Magnitude <= 0.001 and Vector3.new(0, -1, 0) or Unit_41.Unit
	return config.HOLD_SHOULDERS.RightArm + Unit_42 * 1.85
end

local function smooth(param_45: number) --[[ Line: 1973 ]]
	local value_222 = math.clamp(param_45, 0, 1)
	return value_222 * value_222 * (3 - value_222 * 2)
end

local function wipeEase(value_223: number) --[[ Line: 1982 ]]
	local value_224 = 5 - value_223
	local v_139 = math.min(value_223, value_224)
	value_224 = math.clamp(v_139, 0, 1)
	return value_224 * value_224 * (3 - value_224 * 2)
end

local function bend(value_225: vector, value_226: vector, value_227: vector, value_228: number) --[[ Line: 1987 ]]
	local value_229 = 1 - value_228
	return value_225 * (value_229 * value_229) + value_226 * (value_229 * 2 * value_228) + value_227 * (value_228 * value_228)
end

local function wipeLeftHand(value_230: number, value_231: vector, value_232: vector, value_233: vector, value_234: vector) --[[ Line: 1998 ]]
	if value_230 >= 1 then
		if value_230 <= 4 then
			return value_234, 1
		end

		local value_235 = value_230 - 4

		if value_235 < 0.4 then
			local value_236 = value_235 / 0.4
			local value_237 = math.clamp(value_236, 0, 1)
			value_236 = value_237 * value_237 * (3 - value_237 * 2)
			value_237 = 1 - value_236
			return value_234 * (value_237 * value_237) + value_233 * (value_237 * 2 * value_236) + value_232 * (value_236 * value_236), 1
		end

		if value_235 < 0.55 then
			local value_237 = (value_235 - 0.4) / 0.15
			local value_236 = math.clamp(value_237, 0, 1)
			return value_232, 1 - value_236 * value_236 * (3 - value_236 * 2)
		end

		local value_236 = (value_235 - 0.55) / 0.45
		value_235 = math.clamp(value_236, 0, 1)
		value_236 = value_235 * value_235 * (3 - value_235 * 2)
		value_235 = 1 - value_236
		return value_232 * (value_235 * value_235) + value_233 * (value_235 * 2 * value_236) + value_231 * (value_236 * value_236), nil
	end

	if value_230 < 0.4 then
		local value_236 = value_230 / 0.4
		local value_235 = math.clamp(value_236, 0, 1)
		value_236 = value_235 * value_235 * (3 - value_235 * 2)
		value_235 = 1 - value_236
		return value_231 * (value_235 * value_235) + value_233 * (value_235 * 2 * value_236) + value_232 * (value_236 * value_236), nil
	end

	if value_230 < 0.52 then
		return value_232, 0
	end

	local value_236 = (value_230 - 0.52) / 0.48
	local value_235 = math.clamp(value_236, 0, 1)
	local value_237 = value_235 * value_235 * (3 - value_235 * 2)
	value_235 = 1 - value_237
	local v_140 = value_232 * (value_235 * value_235) + value_233 * (value_235 * 2 * value_237) + value_234 * (value_237 * value_237)
	value_237 = value_236 / 0.3
	value_236 = math.clamp(value_237, 0, 1)
	return v_140, value_236 * value_236 * (3 - value_236 * 2)
end

local function wipeMiddle(LookVector_2: Vector2, value_238: vector) --[[ Line: 2020 ]]
	--[[
	Upvalues:
		[1] = config
	--]]
	local value_239 = LookVector_2 * config.HOLD_SHOULDERS.RightArm
	local v_141 = LookVector_2:VectorToWorldSpace(Vector3.new(0, -0.26, -0.97))
	local Unit_43 = v_141 - value_238 * v_141:Dot(value_238)

	if Unit_43.Magnitude > 0.001 then
		v_141 = Unit_43.Unit
	else
		v_141 = LookVector_2.LookVector
	end

	return value_239 + v_141 * 1.55 + value_238 * 0.6
end

local function wipeGrip(LookVector_3: Vector2, value_240: vector, value_241: number, value_242: number, param_46: vector) --[[ Line: 2030 ]]
	--[[
	Upvalues:
		[1] = config
	--]]
	local value_243 = LookVector_3 * config.HOLD_SHOULDERS.RightArm
	local v_142 = LookVector_3:VectorToWorldSpace(Vector3.new(0, -0.26, -0.97))
	local Unit_44 = v_142 - value_240 * v_142:Dot(value_240)

	if Unit_44.Magnitude > 0.001 then
		v_142 = Unit_44.Unit
	else
		v_142 = LookVector_3.LookVector
	end

	Unit_44 = value_243 + v_142 * 1.55 + value_240 * 0.6 + value_240 * (value_241 * (config.wipeAlong(1.5) - config.wipeAlong(value_242)))
	v_142 = 5 - value_242
	value_243 = math.min(value_242, v_142)
	v_142 = math.clamp(value_243, 0, 1)
	return param_46:Lerp(Unit_44, v_142 * v_142 * (3 - v_142 * 2))
end

local function wipeCloth(LookVector_4: Vector2, value_244: vector, value_245: number) --[[ Line: 2036 ]]
	--[[
	Upvalues:
		[1] = config
		[2] = Blade
	--]]
	local value_246 = LookVector_4 * config.HOLD_SHOULDERS.RightArm
	local v_143 = LookVector_4:VectorToWorldSpace(Vector3.new(0, -0.26, -0.97))
	local Unit_45 = v_143 - value_244 * v_143:Dot(value_244)

	if Unit_45.Magnitude > 0.001 then
		v_143 = Unit_45.Unit
	else
		v_143 = LookVector_4.LookVector
	end

	return value_246 + v_143 * 1.55 + value_244 * 0.6 + value_244 * (Blade.GuardOffset + value_245 * config.wipeAlong(1.5))
end

local function wipeDip(value_247: Vector2, value_248: vector, value_249: number) --[[ Line: 2042 ]]
	--[[
	Upvalues:
		[1] = config
	--]]
	if value_249 <= 2 or value_249 >= 3 then
		return value_248
	end

	local value_250 = value_247 * config.HOLD_SHOULDERS.RightArm
	local value_251 = value_248 - value_250
	local Unit_46 = value_251:Cross(Vector3.new(0, 1, 0))

	if Unit_46.Magnitude < 0.001 then
		return value_248
	end

	local value_252 = math.pi * (value_249 - 2)
	local value_253 = math.sin(value_252) * -0.3141592653589793
	return value_250 + CFrame.fromAxisAngle(Unit_46.Unit, value_253):VectorToWorldSpace(value_251)
end

local function solveDrawn(BendPitch, flag_39: string, value_254: number, flag_40: number?, flag_41: boolean?, Share, param_47, flag_42) --[[ Line: 2071 ]]
	--[[
	Upvalues:
		[1] = weaponShape
		[2] = config
		[3] = Steer
		[4] = SwordConfig
		[5] = guardGrip
		[6] = stanceGrip
		[7] = wipeDip
		[8] = wipeGrip
		[9] = Blade
		[10] = wipeLeftHand
		[11] = tipOf
	--]]
	local Worn_2 = param_47 or weaponShape(nil)
	local value_255 = BendPitch.OneHand and 0 or config.wipeShown(BendPitch)

	if flag_39 == "Both" and value_255 > 0 then
		local amount_11 = 5 - value_255
		local amount_12 = math.min(value_255, amount_11)
		amount_11 = math.clamp(amount_12, 0, 1)
		amount_12 = amount_11 * amount_11 * (3 - amount_11 * 2)
	else
		local amount_12 = 0
	end

	local amount_11, Unit_47 = config.armOf(BendPitch.Yaw, BendPitch.Pitch, BendPitch.BendYaw or 0, BendPitch.BendPitch or 0)
	local param_48 = flag_40 or config.twist(amount_11) * (1 - amount_12)

	if flag_42 and (not flag_41 and flag_40 == nil) then
		local amount_12 = config.stanceTurn(amount_11)
		local LookVector_5 = param_48 - amount_12
		local Y_6 = -config.twist(Steer.YawLimit)
		local v_144 = math.max(LookVector_5, Y_6)
		Y_6 = (amount_11 + 2.9670597283903604) / 0.6981317007977318
		LookVector_5 = math.clamp(Y_6, 0, 1)
		local v_163 = amount_12 / math.max(SwordConfig.TachiOne.Stance.Turn, 0.001) * LookVector_5 * LookVector_5 * (3 - LookVector_5 * 2)
	else
		local v_163 = 0
	end

	local Y_6 = 0.07 + 0.22 * BendPitch.Thrust
	local LookVector_5 = CFrame.new(0, -0.15 * BendPitch.Thrust, -Steer.ThrustLunge * BendPitch.Thrust) * CFrame.Angles(0, -param_48, 0) * CFrame.Angles(-Y_6, 0, 0)

	if flag_41 and BendPitch.Thrust > 0 then
		local cFrame = CFrame.new(0, -1, 0)
		LookVector_5 = LookVector_5 * cFrame * CFrame.Angles(-SwordConfig.Dual.ThrustLean * BendPitch.Thrust, 0, 0) * cFrame:Inverse()
	end

	Y_6 = config.bladeDirection(BendPitch.Yaw, BendPitch.Pitch)
	local amount_12 = config.edgeDirection(BendPitch.Yaw, BendPitch.Pitch, BendPitch.Roll)

	if amount_11 == BendPitch.Yaw and Unit_47 == BendPitch.Pitch then
		local v_162 = Y_6
	else
		local v_162 = config.bladeDirection(amount_11, Unit_47)
	end

	Unit_47 = LookVector_5:VectorToObjectSpace(v_162)

	if flag_41 then
		local v_162 = SwordConfig.Dual.Arm
		local v_164 = -v_162.Down
		local v_159 = -v_162.Forward
		local Unit_48 = Unit_47 + Vector3.new(v_162.Out, v_164, v_159)
		local Unit_49 = Unit_48.Magnitude <= 0.001 and Vector3.new(0, -1, 0) or Unit_48.Unit
		local v_152 = config.HOLD_SHOULDERS.RightArm + Unit_49 * 1.85
	else
		local v_162 = guardGrip(Unit_47, BendPitch.Thrust, flag_39)
	end

	if v_163 > 0 then
		local v_162 = stanceGrip(Unit_47, BendPitch.Thrust, v_162, v_163)
	end

	if Share and Share.Share > 0 then
		local v_163 = config.HOLD_SHOULDERS.RightArm
		Unit_47 = (v_162 - v_163).Unit:Lerp(Share.Way, Share.Share)

		if Unit_47.Magnitude > 0.001 then
			local v_159 = Unit_47.Unit
		else
			local v_159 = Share.Way
		end

		local v_162 = v_163 + v_159 * 1.85
	end

	local v_159 = LookVector_5 * v_162

	if flag_39 == "Both" and value_255 > 0 then
		v_159 = wipeDip(LookVector_5, wipeGrip(LookVector_5, Y_6, value_254, value_255, v_159), value_255)
		local v_162 = LookVector_5 * config.HOLD_SHOULDERS.RightArm
		local v_163 = LookVector_5:VectorToWorldSpace(Vector3.new(0, -0.26, -0.97))
		Unit_47 = v_163 - Y_6 * v_163:Dot(Y_6)

		if Unit_47.Magnitude > 0.001 then
			v_163 = Unit_47.Unit
		else
			v_163 = LookVector_5.LookVector
		end

		Unit_47 = v_162 + v_163 * 1.55 + Y_6 * 0.6 + Y_6 * (Blade.GuardOffset + value_254 * config.wipeAlong(1.5))
	else
		Unit_47 = nil
	end

	local v_162 = v_159 + Y_6 * Blade.GuardOffset
	local v_163 = nil
	local v_164 = nil
	amount_11 = 0.1
	local WipeBoth = nil

	if Unit_47 then
		local RightArm_7 = Vector3.new(0, 1, 0) - Y_6 * Y_6.Y
		local v_166 = RightArm_7.Magnitude <= 0.001 and Vector3.new(0, 0, 1) or RightArm_7.Unit
		local value_256 = BendPitch.WipeBoth and 0 or 0.04
		local UpVector_4 = (BendPitch.WipeBoth and 0.07 or 0) + 0.05
		local LeftArm_6 = Unit_47 + v_166 * (value_256 + UpVector_4)
		v_164, value_256 = wipeLeftHand(value_255, v_159 - Y_6 * Blade.LeftHandBack, LookVector_5 * Vector3.new(-0.95, -0.85, 0.62), LookVector_5 * Vector3.new(-2.2, -1.3, -0.3), LeftArm_6)

		if value_256 then
			WipeBoth = CFrame.fromMatrix((LookVector_5 * Vector3.new(-0.75, -0.85, 0.25)):Lerp(v_164 - v_166 * UpVector_4, value_256), Y_6, v_166)
		end

		v_163 = v_159
		amount_11 = 0
	elseif flag_39 == "Both" and BendPitch.OneHand then
		local UpVector_4 = LookVector_5 * Worn_2.Worn
		v_164 = UpVector_4.Position - UpVector_4.UpVector * 0.28
		v_163 = v_159
		local text_7 = "Saya"
	elseif flag_39 == "Both" then
		v_164 = v_159 - Y_6 * Blade.LeftHandBack
		v_163 = v_159
	elseif flag_39 == "Right" then
		v_163 = v_159
	elseif flag_39 == "Left" then
		v_164 = v_159
	end

	local UpVector_4 = 0.25 + 0.45 * BendPitch.Thrust
	local v_166 = {
		["new"] = nil,
		["FullTo"] = nil
	}
	local RightArm_7 = config.HOLD_SHOULDERS or config.SHOULDERS
	local LeftArm_6 = RightArm_7 == config.HOLD_SHOULDERS and 0.5 or 0
	v_166.RightArm = {
		["Low"] = nil,
		["Side"] = nil,
		["Diagonal"] = nil,
		["High"] = nil,
		["drawPlan"] = nil,
		["drawStance"] = nil,
		["At"] = v_163,
		["On"] = v_163 and "Katana" or nil,
		["Pivot"] = RightArm_7.RightArm,
		["Stretch"] = LeftArm_6,
		["Slide"] = UpVector_4,
		["Gap"] = v_163 and 0.1 or 0
	}
	LeftArm_6 = config.HOLD_SHOULDERS or config.SHOULDERS
	RightArm_7 = LeftArm_6 == config.HOLD_SHOULDERS and 0.5 or 0
	v_163 = {
		["Low"] = nil,
		["Side"] = nil,
		["Diagonal"] = nil,
		["High"] = nil,
		["drawPlan"] = nil,
		["drawStance"] = nil,
		["At"] = v_164
	}

	if not v_164 then
		local text_7 = nil
	end

	v_163.On = "Katana"
	v_163.Pivot = LeftArm_6.LeftArm
	v_163.Stretch = RightArm_7
	v_163.Slide = UpVector_4
	v_163.Gap = v_164 and (amount_11 or 0) or 0
	v_166.LeftArm = v_163
	local v_167 = CFrame.fromMatrix(v_159, amount_12, Y_6)
	local v_168 = v_166.RightArm
	v_164 = config.reachArm(LookVector_5, "RightArm", v_168.At, v_168.Slide, v_168.Pivot, v_168.Stretch, v_168.Gap, v_168.Forward)
	v_168 = v_166.LeftArm
	amount_11 = config.reachArm(LookVector_5, "LeftArm", v_168.At, v_168.Slide, v_168.Pivot, v_168.Stretch, v_168.Gap, v_168.Forward)
	local gui = LookVector_5 * Worn_2.Worn
	local state_table_12 = {
		["twoStepAt"] = nil,
		["of"] = nil,
		["stageOf"] = nil,
		["twoStep"] = nil,
		["Ready"] = nil,
		["Back"] = nil,
		["BackMost"] = nil,
		["new"] = nil,
		["FullTo"] = nil,
		["readyOf"] = nil,
		["twoStepCuts"] = nil,
		["Swipe"] = nil,
		["drawCuts"] = false,
		["twoStepDraw"] = nil,
		["twoStepPace"] = nil,
		["twoStepCutAverage"] = nil,
		["Torso"] = LookVector_5,
		["Head"] = CFrame.new(LookVector_5 * config.HEAD_OFFSET) * CFrame.Angles(0, -param_48 * 0.2, 0),
		["Grip"] = v_167,
		["Dir"] = Y_6,
		["Edge"] = amount_12,
		["BladeBase"] = v_162,
		["BladeTip"] = tipOf(v_167, value_254, Worn_2),
		["RightArm"] = v_164,
		["LeftArm"] = amount_11,
		["Hands"] = v_166,
		["HasSword"] = flag_39 ~= "None"
	}

	if flag_42 then
		if flag_39 == "Right" then
			v_164 = amount_11
		end

		amount_11 = config.carryGrip(value_254)
		local value_257 = v_164.Position - v_164.UpVector * 1.1
		v_164 = gui.Rotation
		gui = v_164 + (value_257 + v_164.UpVector * amount_11)
	end

	state_table_12.Saya = gui
	state_table_12.Cloth = WipeBoth

	if WipeBoth then
		WipeBoth = BendPitch.WipeBoth
	else
		WipeBoth = nil
	end

	state_table_12.ClothBoth = WipeBoth

	if flag_42 and (not flag_41 and flag_40 == nil) then
		WipeBoth = config.turnedLegs(SwordConfig.TachiOne.Stance.Legs)
	else
		WipeBoth = nil
	end

	state_table_12.Legs = WipeBoth
	return state_table_12
end

local function mirrorPoint(X_7: vector) --[[ Line: 2217 ]]
	local v_169 = -X_7.X
	return Vector3.new(v_169, X_7.Y, X_7.Z)
end

local function mirrorBlade(XVector_2: Vector2) --[[ Line: 2224 ]]
	local position_8 = XVector_2.Position
	local v_170 = -position_8.X
	local vector3_7 = Vector3.new(v_170, position_8.Y, position_8.Z)
	local XVector_3 = XVector_2.XVector
	local v_171 = -XVector_3.X
	local vector3_8 = Vector3.new(v_171, XVector_3.Y, XVector_3.Z)
	local YVector_2 = XVector_2.YVector
	v_171 = -YVector_2.X
	return CFrame.fromMatrix(vector3_7, vector3_8, (Vector3.new(v_171, YVector_2.Y, YVector_2.Z)))
end

local function mirrorHold(Stretch_3) --[[ Line: 2228 ]]
	local state_table_13 = {
		nil,
		["HOLD_SHOULDERS"] = nil,
		["DRAW_SHOULDERS"] = nil,
		["drawShoulders"] = nil,
		["Magnitude"] = nil,
		["Unit"] = nil,
		["HILT_BACK"] = true
	}

	if Stretch_3.At then
		local v_175 = Stretch_3.At
		local v_173 = -v_175.X
		local vector3_9 = Vector3.new(v_173, v_175.Y, v_175.Z)
	else
		local v_175 = nil
	end

	state_table_13.At = v_175
	state_table_13.On = Stretch_3.On == "Katana" and "Katana2" or Stretch_3.On
	local v_175 = Stretch_3.Pivot
	local v_176 = -v_175.X
	state_table_13.Pivot = Vector3.new(v_176, v_175.Y, v_175.Z)
	state_table_13.Stretch = Stretch_3.Stretch
	state_table_13.Slide = Stretch_3.Slide
	state_table_13.Gap = Stretch_3.Gap
	return state_table_13
end

local function dualThrust(self_47) --[[ Line: 2256 ]]
	--[[
	Upvalues:
		[1] = Pose
		[2] = SwordConfig
	--]]
	if self_47.Sheathed or self_47.Cutting then
		return self_47, self_47
	end

	local pose = Pose.new(self_47.Yaw2, self_47.Pitch2, self_47.Roll2, self_47.Thrust, self_47.Guard)
	pose.Wipe = self_47.Wipe
	local BendYaw2 = self_47.BendYaw2 or 0
	local BendPitch2 = self_47.BendPitch2 or 0
	pose.BendYaw = BendYaw2
	pose.BendPitch = BendPitch2
	local value_258 = math.clamp(self_47.Thrust, 0, 1)

	if value_258 > 0 then
		local value_259 = value_258 * value_258 * (3 - value_258 * 2)
		local Dual_8 = SwordConfig.Dual
		local value_260 = (self_47.Yaw - self_47.Yaw2) / 2
		local v_177 = (self_47.Pitch + self_47.Pitch2) / 2
		local value_261 = math.rad(Dual_8.ThrustLowest)
		local value_262 = math.max(v_177, value_261)
		self_47 = Pose.copy(self_47)
		value_261 = -Dual_8.ThrustAcross
		local value_263 = value_260 - Dual_8.ThrustInward
		self_47.Yaw = self_47.Yaw + (math.max(value_263, value_261) - self_47.Yaw) * value_259
		self_47.Pitch = self_47.Pitch + (value_262 - self_47.Pitch) * value_259
		local value_264 = -value_260 - Dual_8.ThrustInward
		pose.Yaw = pose.Yaw + (math.max(value_264, value_261) - pose.Yaw) * value_259
		pose.Pitch = pose.Pitch + (value_262 - pose.Pitch) * value_259
	end

	return self_47, pose
end
config.dualThrust = dualThrust

local function flickShare(value_265: number) --[[ Line: 2287 ]]
	local value_266 = value_265 - 2
	return 1 - (1 - math.clamp(value_266, 0, 1)) ^ 3
end

local function flickAngles(self_48: number) --[[ Line: 2292 ]]
	--[[
	Upvalues:
		[1] = SwordConfig
		[2] = config
	--]]
	local Flick = SwordConfig.Dual.Flick
	local Cross = Flick.Cross
	local Rest = Flick.Rest
	local value_267 = self_48 - 2
	local value_268 = 1 - (1 - math.clamp(value_267, 0, 1)) ^ 3
	value_267 = Cross.Yaw + (Rest.Yaw - Cross.Yaw) * value_268
	local v_178 = math.rad(value_267)
	value_267 = Cross.Pitch + (Rest.Pitch - Cross.Pitch) * value_268
	value_268 = math.rad(value_267)
	local v_179 = math.rad(Rest.Yaw)
	local Pitch_3 = Rest.Pitch
	Rest = config.bladeDirection(v_179, (math.rad(Pitch_3)))
	local value_269 = math.rad(Cross.Yaw)
	local v_180 = Rest - config.bladeDirection(value_269, (math.rad(Cross.Pitch)))
	return v_178, value_268, config.rollForMotion(v_178, value_268, v_180)
end
config.flickAngles = flickAngles

local function flickArm(self_49: number) --[[ Line: 2307 ]]
	--[[
	Upvalues:
		[1] = SwordConfig
	--]]
	local Flick_2 = SwordConfig.Dual.Flick
	local Unit_50 = Flick_2.Rest.Arm.Unit
	local value_270 = self_49 - 2
	local Unit_51 = Flick_2.Cross.Arm.Unit:Lerp(Unit_50, 1 - (1 - math.clamp(value_270, 0, 1)) ^ 3)

	if self_49 <= 1 then
		value_270 = math.clamp(self_49, 0, 1)
		local v_181 = value_270 * value_270 * (3 - value_270 * 2)
	elseif self_49 <= 4.5 then
		local amount_13 = 1
	else
		value_270 = (self_49 - 4.5) / 0.5
		local value_271 = math.clamp(value_270, 0, 1)
		local v_182 = 1 - value_271 * value_271 * (3 - value_271 * 2)
	end

	local state_table_14 = {
		["Rotation"] = nil,
		["carriedSaya"] = nil
	}

	if Unit_51.Magnitude > 0.001 then
		local Unit_52 = Unit_51.Unit
	else
		local Unit_53 = Flick_2.Rest.Arm.Unit
	end

	state_table_14.Way = value_270
	state_table_14.Share = Unit_50
	return state_table_14
end
config.flickArm = flickArm

local function iaiFlickAngles(self_50: number) --[[ Line: 2322 ]]
	--[[
	Upvalues:
		[1] = SwordConfig
		[2] = config
	--]]
	local Flick_3 = SwordConfig.Iai.Flick
	local Top = Flick_3.Top
	local Rest_2 = Flick_3.Rest
	local value_272 = self_50 - 2
	local value_273 = 1 - (1 - math.clamp(value_272, 0, 1)) ^ 3
	value_272 = Top.Yaw + (Rest_2.Yaw - Top.Yaw) * value_273
	local v_183 = math.rad(value_272)
	value_272 = Top.Pitch + (Rest_2.Pitch - Top.Pitch) * value_273
	value_273 = math.rad(value_272)
	local v_184 = math.rad(Rest_2.Yaw)
	local Pitch_4 = Rest_2.Pitch
	Rest_2 = config.bladeDirection(v_184, (math.rad(Pitch_4)))
	local value_274 = math.rad(Top.Yaw)
	local v_185 = Rest_2 - config.bladeDirection(value_274, (math.rad(Top.Pitch)))
	return v_183, value_273, config.rollForMotion(v_183, value_273, v_185)
end
config.iaiFlickAngles = iaiFlickAngles

local function iaiFlickArm(self_51: number) --[[ Line: 2335 ]]
	--[[
	Upvalues:
		[1] = SwordConfig
	--]]
	local Flick_4 = SwordConfig.Iai.Flick
	local Unit_54 = Flick_4.Rest.Arm.Unit
	local value_275 = self_51 - 2
	local Unit_55 = Flick_4.Top.Arm.Unit:Lerp(Unit_54, 1 - (1 - math.clamp(value_275, 0, 1)) ^ 3)

	if self_51 <= 1 then
		value_275 = math.clamp(self_51, 0, 1)
		local v_186 = value_275 * value_275 * (3 - value_275 * 2)
	elseif self_51 <= 4.5 then
		local amount_14 = 1
	else
		value_275 = (self_51 - 4.5) / 0.5
		local value_276 = math.clamp(value_275, 0, 1)
		local v_187 = 1 - value_276 * value_276 * (3 - value_276 * 2)
	end

	local state_table_15 = {
		["Rotation"] = nil,
		["carriedSaya"] = nil
	}

	if Unit_55.Magnitude > 0.001 then
		local Unit_56 = Unit_55.Unit
	else
		local Unit_57 = Flick_4.Rest.Arm.Unit
	end

	state_table_15.Way = value_275
	state_table_15.Share = Unit_54
	return state_table_15
end
config.iaiFlickArm = iaiFlickArm

local function solveDual(BendPitch2_2, param_49: string, param_50: number) --[[ Line: 2342 ]]
	--[[
	Upvalues:
		[1] = Pose
		[2] = config
		[3] = SwordConfig
		[4] = solveSheathed
		[5] = solveCut
		[6] = solveDrawn
		[7] = mirrorHold
	--]]
	local v_188 = (param_49 == "Both" or param_49 == "Right") and "Right" or "None"
	local v_189 = (param_49 == "Both" or param_49 == "Left") and "Right" or "None"

	if BendPitch2_2.Wipe > 0 and not (BendPitch2_2.Sheathed or BendPitch2_2.Cutting) then
		BendPitch2_2 = Pose.copy(BendPitch2_2)
		BendPitch2_2.Thrust = 0

		if BendPitch2_2.Wipe >= 1 then
			local v_193, v_192, state_table_16 = config.flickAngles(BendPitch2_2.Wipe)
			BendPitch2_2.Yaw = v_193
			BendPitch2_2.Pitch = v_192
			BendPitch2_2.Roll = state_table_16
			BendPitch2_2.Yaw2 = v_193
			BendPitch2_2.Pitch2 = v_192
			BendPitch2_2.Roll2 = state_table_16
		end

		local state_table_16 = config.flickArm(BendPitch2_2.Wipe)
	else
		local state_table_16 = nil
	end

	local v_192, v_193 = config.dualThrust(BendPitch2_2)
	local v_194 = SwordConfig.Dual.Cross

	if BendPitch2_2.Sheathed then
		local position_9 = solveSheathed(BendPitch2_2, v_188, param_50, true, v_194)
		local BladeBase = solveSheathed(v_193, v_189, param_50, true, -v_194)
	elseif BendPitch2_2.Cutting then
		local position_9 = solveCut(BendPitch2_2, v_188, param_50, true, v_194)
		local BladeBase = solveCut(v_193, v_189, param_50, true, -v_194)
	else
		v_194 = config.armOf(BendPitch2_2.Yaw, BendPitch2_2.Pitch, BendPitch2_2.BendYaw or 0, BendPitch2_2.BendPitch or 0)
		local state_table_17 = config.armOf(BendPitch2_2.Yaw2, BendPitch2_2.Pitch2, BendPitch2_2.BendYaw2 or 0, BendPitch2_2.BendPitch2 or 0)
		local Grip = config.twist((v_194 - state_table_17) / 2, true)

		if state_table_16 then
			local vector3_10 = Vector3.new(0, 0, SwordConfig.Dual.Flick.Pass)
			local state_table_18 = {
				["Curve"] = nil,
				["Length"] = nil,
				["Way"] = (state_table_16.Way - vector3_10).Unit,
				["Share"] = state_table_16.Share
			}
			local state_table_16 = {
				["Curve"] = nil,
				["Length"] = nil,
				["Way"] = (state_table_16.Way + vector3_10).Unit,
				["Share"] = state_table_16.Share
			}
		else
			state_table_17 = state_table_16
		end

		local position_9 = solveDrawn(v_192, v_188, param_50, Grip, true, state_table_17)
		local BladeBase = solveDrawn(v_193, v_189, param_50, -Grip, true, state_table_16)
	end

	local Grip = mirrorHold(BladeBase.Hands.RightArm)
	local state_table_16 = {
		["Pull"] = nil,
		["Lean"] = nil,
		["RightArm"] = position_9.Hands.RightArm,
		["LeftArm"] = Grip
	}
	v_193 = table.clone(position_9)
	v_193.LeftArm = config.reachArm(position_9.Torso, "LeftArm", Grip.At, Grip.Slide, Grip.Pivot, Grip.Stretch, Grip.Gap, Grip.Forward)
	v_193.Hands = state_table_16
	v_193.Cloth = nil
	v_193.ClothBoth = nil
	state_table_16 = {
		["Z"] = nil,
		["Vector3"] = nil,
		["new"] = nil,
		["setupAt"] = nil,
		["Angles"] = nil,
		["math"] = nil,
		["rad"] = nil
	}
	Grip = BladeBase.Grip
	local position_9 = Grip.Position
	v_192 = -position_9.X
	local vector3_11 = Vector3.new(v_192, position_9.Y, position_9.Z)
	v_194 = Grip.XVector
	v_192 = -v_194.X
	local vector3_12 = Vector3.new(v_192, v_194.Y, v_194.Z)
	local YVector_3 = Grip.YVector
	local v_195 = -YVector_3.X
	state_table_16.Grip = CFrame.fromMatrix(vector3_11, vector3_12, (Vector3.new(v_195, YVector_3.Y, YVector_3.Z)))
	local v_196 = BladeBase.Dir
	local v_197 = -v_196.X
	state_table_16.Dir = Vector3.new(v_197, v_196.Y, v_196.Z)
	local v_198 = BladeBase.Edge
	local v_199 = -v_198.X
	state_table_16.Edge = Vector3.new(v_199, v_198.Y, v_198.Z)
	v_196 = BladeBase.BladeBase
	v_199 = -v_196.X
	state_table_16.BladeBase = Vector3.new(v_199, v_196.Y, v_196.Z)
	v_198 = BladeBase.BladeTip
	v_199 = -v_198.X
	state_table_16.BladeTip = Vector3.new(v_199, v_198.Y, v_198.Z)
	state_table_16.HasSword = v_189 ~= "None"
	local Saya = BladeBase.Saya
	v_196 = Saya.Position
	v_199 = -v_196.X
	local vector3_13 = Vector3.new(v_199, v_196.Y, v_196.Z)
	v_198 = Saya.XVector
	v_199 = -v_198.X
	local vector3_14 = Vector3.new(v_199, v_198.Y, v_198.Z)
	local YVector_4 = Saya.YVector
	local v_200 = -YVector_4.X
	state_table_16.Saya = CFrame.fromMatrix(vector3_13, vector3_14, (Vector3.new(v_200, YVector_4.Y, YVector_4.Z)))
	v_193.Second = state_table_16
	return v_193
end

local function oneHanded(self_52: string) --[[ Line: 2408 ]]
	return self_52 == "Right" and true or self_52 == "Left"
end
config.oneHanded = oneHanded

local function mirrorPose(self_53) --[[ Line: 2415 ]]
	--[[
	Upvalues:
		[1] = Pose
	--]]
	local v_201 = Pose.copy(self_53)
	local v_202 = -self_53.Yaw
	local v_203 = -self_53.Roll
	v_201.Yaw = v_202
	v_201.Roll = v_203
	v_201.BendYaw = -(self_53.BendYaw or 0)
	return v_201
end
config.mirrorPose = mirrorPose

local function mirrorFrame(XVector_4: Vector2) --[[ Line: 2423 ]]
	local position_10 = XVector_4.Position
	local v_204 = -position_10.X
	local vector3_15 = Vector3.new(v_204, position_10.Y, position_10.Z)
	local XVector_5 = XVector_4.XVector
	local v_205 = -XVector_5.X
	local v_206 = -Vector3.new(v_205, XVector_5.Y, XVector_5.Z)
	local YVector_5 = XVector_4.YVector
	v_205 = -YVector_5.X
	local vector3_16 = Vector3.new(v_205, YVector_5.Y, YVector_5.Z)
	local ZVector = XVector_4.ZVector
	v_205 = -ZVector.X
	return CFrame.fromMatrix(vector3_15, v_206, vector3_16, (Vector3.new(v_205, ZVector.Y, ZVector.Z)))
end

local function mirrorHand(Stretch_4, param_51: boolean?) --[[ Line: 2429 ]]
	local state_table_19 = {
		nil,
		["HOLD_SHOULDERS"] = nil,
		["DRAW_SHOULDERS"] = nil,
		["drawShoulders"] = nil,
		["Magnitude"] = nil,
		["Unit"] = nil,
		["HILT_BACK"] = nil
	}

	if Stretch_4.At then
		local v_210 = Stretch_4.At
		local v_208 = -v_210.X
		local vector3_17 = Vector3.new(v_208, v_210.Y, v_210.Z)
	else
		local v_210 = nil
	end

	state_table_19.At = v_210
	state_table_19.On = Stretch_4.On
	local v_210 = Stretch_4.Pivot
	local v_211 = -v_210.X
	state_table_19.Pivot = Vector3.new(v_211, v_210.Y, v_210.Z)
	state_table_19.Stretch = Stretch_4.Stretch
	state_table_19.Slide = Stretch_4.Slide
	state_table_19.Gap = Stretch_4.Gap
	state_table_19.Forward = param_51
	return state_table_19
end

local function mirrorSolved(BladeBase_2, Worn_3, flag_43: boolean?) --[[ Line: 2441 ]]
	--[[
	Upvalues:
		[1] = mirrorHand
	--]]
	local Torso = BladeBase_2.Torso
	local position_11 = Torso.Position
	local v_212 = -position_11.X
	local vector3_18 = Vector3.new(v_212, position_11.Y, position_11.Z)
	local XVector_6 = Torso.XVector
	local v_213 = -XVector_6.X
	local v_214 = -Vector3.new(v_213, XVector_6.Y, XVector_6.Z)
	local YVector_6 = Torso.YVector
	v_213 = -YVector_6.X
	local vector3_19 = Vector3.new(v_213, YVector_6.Y, YVector_6.Z)
	local ZVector_2 = Torso.ZVector
	local v_215 = -ZVector_2.X
	local v_216 = ZVector_2.Y
	local v_217 = ZVector_2.Z
	local value_277 = CFrame.fromMatrix(vector3_18, v_214, vector3_19, (Vector3.new(v_215, v_216, v_217)))
	local state_table_20 = {
		nil,
		["UpVector"] = nil,
		["Rotation"] = nil,
		["carriedSaya"] = nil,
		["TachiOne"] = nil,
		["Carry"] = nil,
		["Share"] = nil,
		["Tail"] = nil,
		["carryGrip"] = nil,
		["DEFAULT"] = nil,
		["get"] = nil,
		["Worn"] = nil,
		["Key"] = nil,
		["Bend"] = nil,
		["Torso"] = value_277
	}
	local Head = BladeBase_2.Head
	v_217 = Head.Position
	local v_218 = -v_217.X
	local vector3_20 = Vector3.new(v_218, v_217.Y, v_217.Z)
	local XVector_7 = Head.XVector
	local v_219 = -XVector_7.X
	local v_220 = -Vector3.new(v_219, XVector_7.Y, XVector_7.Z)
	local YVector_7 = Head.YVector
	v_219 = -YVector_7.X
	local vector3_21 = Vector3.new(v_219, YVector_7.Y, YVector_7.Z)
	local ZVector_3 = Head.ZVector
	local v_221 = -ZVector_3.X
	state_table_20.Head = CFrame.fromMatrix(vector3_20, v_220, vector3_21, (Vector3.new(v_221, ZVector_3.Y, ZVector_3.Z)))
	local Grip_2 = BladeBase_2.Grip
	v_216 = Grip_2.Position
	local v_222 = -v_216.X
	local vector3_22 = Vector3.new(v_222, v_216.Y, v_216.Z)
	local XVector_8 = Grip_2.XVector
	local v_223 = -XVector_8.X
	local vector3_23 = Vector3.new(v_223, XVector_8.Y, XVector_8.Z)
	local YVector_8 = Grip_2.YVector
	local v_224 = -YVector_8.X
	state_table_20.Grip = CFrame.fromMatrix(vector3_22, vector3_23, (Vector3.new(v_224, YVector_8.Y, YVector_8.Z)))
	local v_225 = BladeBase_2.Dir
	local v_226 = -v_225.X
	state_table_20.Dir = Vector3.new(v_226, v_225.Y, v_225.Z)
	local v_227 = BladeBase_2.Edge
	local v_228 = -v_227.X
	state_table_20.Edge = Vector3.new(v_228, v_227.Y, v_227.Z)
	v_225 = BladeBase_2.BladeBase
	v_228 = -v_225.X
	state_table_20.BladeBase = Vector3.new(v_228, v_225.Y, v_225.Z)
	v_227 = BladeBase_2.BladeTip
	v_228 = -v_227.X
	state_table_20.BladeTip = Vector3.new(v_228, v_227.Y, v_227.Z)
	v_225 = BladeBase_2.LeftArm
	local position_12 = v_225.Position
	local v_229 = -position_12.X
	local vector3_24 = Vector3.new(v_229, position_12.Y, position_12.Z)
	local XVector_9 = v_225.XVector
	local v_230 = -XVector_9.X
	local v_231 = -Vector3.new(v_230, XVector_9.Y, XVector_9.Z)
	YVector_8 = v_225.YVector
	v_230 = -YVector_8.X
	local vector3_25 = Vector3.new(v_230, YVector_8.Y, YVector_8.Z)
	ZVector_3 = v_225.ZVector
	local v_232 = -ZVector_3.X
	state_table_20.RightArm = CFrame.fromMatrix(vector3_24, v_231, vector3_25, (Vector3.new(v_232, ZVector_3.Y, ZVector_3.Z)))
	local RightArm_8 = BladeBase_2.RightArm
	local position_13 = RightArm_8.Position
	local v_233 = -position_13.X
	local vector3_26 = Vector3.new(v_233, position_13.Y, position_13.Z)
	local XVector_10 = RightArm_8.XVector
	local v_234 = -XVector_10.X
	local v_235 = -Vector3.new(v_234, XVector_10.Y, XVector_10.Z)
	local YVector_9 = RightArm_8.YVector
	local v_236 = -YVector_9.X
	local vector3_27 = Vector3.new(v_236, YVector_9.Y, YVector_9.Z)
	ZVector_3 = RightArm_8.ZVector
	local v_237 = -ZVector_3.X
	state_table_20.LeftArm = CFrame.fromMatrix(vector3_26, v_235, vector3_27, (Vector3.new(v_237, ZVector_3.Y, ZVector_3.Z)))
	state_table_20.Hands = {
		["Tail"] = nil,
		["carryGrip"] = nil,
		["RightArm"] = mirrorHand(BladeBase_2.Hands.LeftArm),
		["LeftArm"] = mirrorHand(BladeBase_2.Hands.RightArm, true)
	}
	state_table_20.HasSword = BladeBase_2.HasSword

	if flag_43 then
		local Saya_2 = BladeBase_2.Saya
		local position_14 = Saya_2.Position
		v_235 = -position_14.X
		local vector3_28 = Vector3.new(v_235, position_14.Y, position_14.Z)
		local XVector_11 = Saya_2.XVector
		local v_238 = -XVector_11.X
		local vector3_29 = Vector3.new(v_238, XVector_11.Y, XVector_11.Z)
		local YVector_10 = Saya_2.YVector
		local v_239 = -YVector_10.X
		local Y_7 = YVector_10.Y
		local Z_3 = YVector_10.Z
		local v_240 = CFrame.fromMatrix(vector3_28, vector3_29, (Vector3.new(v_239, Y_7, Z_3)))
	else
		local v_241 = value_277 * Worn_3.Worn
	end

	state_table_20.Saya = vector3_27
	state_table_20.Sheathed = BladeBase_2.Sheathed

	if BladeBase_2.Legs then
		local state_table_21 = {
			["TipOnCurve"] = nil,
			["EdgeDownIn"] = nil
		}
		local LeftLeg = BladeBase_2.Legs.LeftLeg
		local position_15 = LeftLeg.Position
		local v_242 = -position_15.X
		local vector3_30 = Vector3.new(v_242, position_15.Y, position_15.Z)
		local XVector_12 = LeftLeg.XVector
		local v_243 = -XVector_12.X
		local v_244 = -Vector3.new(v_243, XVector_12.Y, XVector_12.Z)
		local YVector_11 = LeftLeg.YVector
		local v_245 = -YVector_11.X
		local vector3_31 = Vector3.new(v_245, YVector_11.Y, YVector_11.Z)
		ZVector_3 = LeftLeg.ZVector
		local v_246 = -ZVector_3.X
		state_table_21.RightLeg = CFrame.fromMatrix(vector3_30, v_244, vector3_31, (Vector3.new(v_246, ZVector_3.Y, ZVector_3.Z)))
		local RightLeg = BladeBase_2.Legs.RightLeg
		local position_16 = RightLeg.Position
		v_244 = -position_16.X
		local vector3_32 = Vector3.new(v_244, position_16.Y, position_16.Z)
		local XVector_13 = RightLeg.XVector
		local v_247 = -XVector_13.X
		local v_248 = -Vector3.new(v_247, XVector_13.Y, XVector_13.Z)
		local YVector_12 = RightLeg.YVector
		local v_249 = -YVector_12.X
		local vector3_33 = Vector3.new(v_249, YVector_12.Y, YVector_12.Z)
		ZVector_3 = RightLeg.ZVector
		local v_250 = -ZVector_3.X
		state_table_21.LeftLeg = CFrame.fromMatrix(vector3_32, v_248, vector3_33, (Vector3.new(v_250, ZVector_3.Y, ZVector_3.Z)))
	else
		vector3_27 = nil
	end

	state_table_20.Legs = vector3_27
	return state_table_20
end

local function loneFlickAngles(self_54: number, flag_44: string) --[[ Line: 2463 ]]
	--[[
	Upvalues:
		[1] = config
	--]]
	local v_251, v_252, v_253 = config.iaiFlickAngles(self_54)

	if flag_44 == "Left" then
		return -v_251, v_252, -v_253
	else
		return v_251, v_252, v_253
	end
end
config.loneFlickAngles = loneFlickAngles

local function shedEnd(self_55: string) --[[ Line: 2473 ]]
	--[[
	Upvalues:
		[1] = SwordConfig
		[2] = Pose
	--]]
	local End = SwordConfig.OneHand.End
	local value_278 = self_55 == "Left" and -1 or 1
	local v_254 = math.rad(End.Yaw) * value_278
	local v_255 = math.rad(End.Pitch)
	return Pose.new(v_254, v_255, math.rad(End.Roll) * value_278, 0, false)
end
config.shedEnd = shedEnd

local function gripInSaya(value_279: number, value_280: number, value_281: number) --[[ Line: 2481 ]]
	--[[
	Upvalues:
		[1] = config
		[2] = Blade
	--]]
	local value_282 = value_281 * value_280 * value_279
	local value_283 = Vector3.new(-0, -1, -0) * math.cos(value_282) + Vector3.new(1, 0, 0) * math.sin(value_282)
	local v_256 = Vector3.new(1, 0, 0) * math.cos(value_282) + Vector3.new(0, 1, 0) * math.sin(value_282)
	return CFrame.fromMatrix(config.alongSaya(CFrame.identity, -value_280 * value_279, value_281) - value_283 * Blade.GuardOffset, v_256, value_283)
end

local function bladeAngles(RightVector_3: Vector2) --[[ Line: 2490 ]]
	--[[
	Upvalues:
		[1] = config
	--]]
	local UpVector_5 = RightVector_3.UpVector
	local v_257 = -UpVector_5.Z
	local v_258 = math.atan2(UpVector_5.X, v_257)
	local v_259 = math.clamp(UpVector_5.Y, -1, 1)
	local v_260 = math.asin(v_259)
	local v_261
	v_261, v_259 = config.across(v_258, v_260)
	local v_262 = RightVector_3.RightVector:Dot(v_259)
	v_259 = RightVector_3.RightVector:Dot(v_261)
	return v_258, v_260, math.atan2(v_262, v_259)
end

local function solveShed(Draw, param_52: string, value_284: number, Bend) --[[ Line: 2510 ]]
	--[[
	Upvalues:
		[1] = SwordConfig
		[2] = solveSheathed
		[3] = Pose
		[4] = config
		[5] = bladeAngles
		[6] = Blade
		[7] = tipOf
		[8] = gripInSaya
	--]]
	local OneHand = SwordConfig.OneHand
	local HandsTable = solveSheathed(Pose.sheathed(true, 0, 0, 0, 1), param_52, value_284, nil, nil, Bend)
	local HandsState = config.solve(config.shedEnd(param_52), param_52, value_284, Bend.Key)
	local flag_45 = param_52 == "Left" and "LeftArm" or "RightArm"
	local v_263 = param_52 == "Left" and "RightArm" or "LeftArm"
	local Forward_2 = HandsTable.Hands[flag_45]
	local Forward_3 = HandsState.Hands[flag_45]
	local value_285 = math.clamp(Draw.Draw, 0, 1)
	local value_286 = value_285 / OneHand.Lift
	local value_287 = math.clamp(value_286, 0, 1)
	value_286 = value_287 * value_287 * (3 - value_287 * 2)
	value_287 = (value_285 - OneHand.SlideFrom) / (1 - OneHand.SlideFrom)
	value_285 = math.clamp(value_287, 0, 1)
	value_287 = (value_285 + value_285 * value_285) / 2
	local position_17 = HandsTable.Grip.Position
	local value_288 = HandsTable.Torso * Forward_2.Pivot
	local value_289 = 1.85 + Forward_2.Slide

	if value_289 < (position_17 - value_288).Magnitude then
		local v_264 = value_288 + (position_17 - value_288).Unit * value_289
	end

	value_289 = position_17:Lerp(HandsState.Grip.Position, value_286)
	local Unit_58
	position_17, value_288, Unit_58 = bladeAngles(HandsTable.Grip)
	local value_290, value_291, v_265 = bladeAngles(HandsState.Grip)
	local v_266 = position_17 + (value_290 - position_17) % (math.pi * 2) * value_286
	value_290 = value_288 + (value_291 - value_288) * value_286
	value_291 = Unit_58 + Pose.wrap(v_265 - Unit_58) * value_286
	v_265 = config.bladeDirection(v_266, value_290)
	Unit_58 = config.edgeDirection(v_266, value_290, value_291)
	local gui_2 = CFrame.fromMatrix(value_289, Unit_58, v_265)
	Unit_58 = v_265:Cross(Vector3.new(0, 1, 0))

	if value_285 > 0 and Unit_58.Magnitude > 0.001 then
		local value_292 = -math.rad(OneHand.Flick)
		local value_293 = math.pi * value_285
		local value_294 = CFrame.fromAxisAngle(Unit_58.Unit, value_292 * math.sin(value_293))
		gui_2 = CFrame.new(value_289) * value_294 * gui_2.Rotation
		v_265 = gui_2.UpVector
	end

	value_285 = HandsTable.Torso:Lerp(HandsState.Torso, value_286)
	local state_table_22 = {
		["smoothThrough"] = nil,
		["alongRolls"] = "Katana",
		["carryGrip"] = nil,
		["X"] = nil,
		["get"] = nil,
		["Y"] = 0.1,
		["Vector3"] = nil,
		["At"] = value_289,
		["Pivot"] = Forward_2.Pivot:Lerp(Forward_3.Pivot, value_286),
		["Stretch"] = Forward_2.Stretch + (Forward_3.Stretch - Forward_2.Stretch) * value_286,
		["Slide"] = Forward_2.Slide + (Forward_3.Slide - Forward_2.Slide) * value_286
	}

	if value_286 >= 0.5 then
		local Forward_4 = Forward_3.Forward
	else
		local Forward_5 = Forward_2.Forward
	end

	state_table_22.Forward = value_290
	local state_table_23 = {
		["smoothThrough"] = nil,
		["alongRolls"] = nil,
		["carryGrip"] = nil,
		["X"] = 0,
		["get"] = 0,
		["Y"] = 0,
		["Pivot"] = HandsTable.Hands[v_263].Pivot:Lerp(HandsState.Hands[v_263].Pivot, value_286)
	}
	Forward_2 = config.reachArm(value_285, flag_45, state_table_22.At, state_table_22.Slide, state_table_22.Pivot, state_table_22.Stretch, state_table_22.Gap, state_table_22.Forward)
	Forward_3 = HandsTable[v_263]:Lerp(HandsState[v_263], value_286)
	local state_table_24 = {
		["Tail"] = nil,
		["cos"] = nil,
		["Carry"] = nil,
		["VectorToWorldSpace"] = nil,
		["setupVectors"] = nil,
		["Sheath"] = nil,
		["HandRange"] = nil,
		["hiltEnd"] = nil,
		["HILT_BACK"] = nil,
		["Dot"] = nil,
		["inReach"] = true,
		["atan2"] = nil,
		["deg"] = true,
		["Torso"] = value_285,
		["Head"] = HandsTable.Head:Lerp(HandsState.Head, value_286),
		["Grip"] = gui_2,
		["Dir"] = v_265,
		["Edge"] = gui_2.RightVector,
		["BladeBase"] = value_289 + v_265 * Blade.GuardOffset,
		["BladeTip"] = tipOf(gui_2, value_284, Bend)
	}

	if flag_45 == "RightArm" then
		v_265 = Forward_2
	else
		v_265 = Forward_3
	end

	state_table_24.RightArm = v_265

	if flag_45 == "LeftArm" then
		Forward_3 = Forward_2
	end

	state_table_24.LeftArm = Forward_3
	state_table_24.Hands = flag_45 == "RightArm" and {
		["hiltEnd"] = nil,
		["HILT_BACK"] = nil,
		["RightArm"] = state_table_22,
		["LeftArm"] = state_table_23
	} or {
		["hiltEnd"] = nil,
		["HILT_BACK"] = nil,
		["RightArm"] = state_table_23,
		["LeftArm"] = state_table_22
	}
	state_table_24.Saya = gui_2 * gripInSaya(value_287, value_284, Bend.Bend):Inverse()
	return state_table_24
end

local function mirrorHands(self_56: string) --[[ Line: 2578 ]]
	return self_56 == "Right" and "Left" or (self_56 == "Left" and "Right" or self_56)
end
config.mirrorHands = mirrorHands

local function mirrorWhole(BladeBase_3) --[[ Line: 2590 ]]
	--[[
	Upvalues:
		[1] = mirrorHand
	--]]
	local state_table_25 = {
		nil,
		["HOLD_SHOULDERS"] = nil,
		["DRAW_SHOULDERS"] = nil,
		["drawShoulders"] = nil,
		["Magnitude"] = nil,
		["Unit"] = nil,
		["HILT_BACK"] = nil,
		["hiltEnd"] = nil,
		["Dot"] = nil,
		["Cross"] = nil,
		["CFrame"] = nil,
		["fromMatrix"] = nil,
		["sayaFrame"] = nil,
		["Position"] = nil,
		["UpVector"] = nil,
		["Rotation"] = nil
	}
	local Torso_2 = BladeBase_3.Torso
	local position_18 = Torso_2.Position
	local v_267 = -position_18.X
	local vector3_34 = Vector3.new(v_267, position_18.Y, position_18.Z)
	local XVector_14 = Torso_2.XVector
	local v_268 = -XVector_14.X
	local v_269 = -Vector3.new(v_268, XVector_14.Y, XVector_14.Z)
	local YVector_13 = Torso_2.YVector
	v_268 = -YVector_13.X
	local vector3_35 = Vector3.new(v_268, YVector_13.Y, YVector_13.Z)
	local v_270 = Torso_2.ZVector
	local v_271 = -v_270.X
	state_table_25.Torso = CFrame.fromMatrix(vector3_34, v_269, vector3_35, (Vector3.new(v_271, v_270.Y, v_270.Z)))
	local Head_2 = BladeBase_3.Head
	local position_19 = Head_2.Position
	local v_272 = -position_19.X
	local vector3_36 = Vector3.new(v_272, position_19.Y, position_19.Z)
	local XVector_15 = Head_2.XVector
	local v_273 = -XVector_15.X
	local v_274 = -Vector3.new(v_273, XVector_15.Y, XVector_15.Z)
	local YVector_14 = Head_2.YVector
	local v_275 = -YVector_14.X
	local vector3_37 = Vector3.new(v_275, YVector_14.Y, YVector_14.Z)
	v_270 = Head_2.ZVector
	local v_276 = -v_270.X
	state_table_25.Head = CFrame.fromMatrix(vector3_36, v_274, vector3_37, (Vector3.new(v_276, v_270.Y, v_270.Z)))
	local Grip_3 = BladeBase_3.Grip
	local position_20 = Grip_3.Position
	v_274 = -position_20.X
	local vector3_38 = Vector3.new(v_274, position_20.Y, position_20.Z)
	local XVector_16 = Grip_3.XVector
	local v_277 = -XVector_16.X
	local vector3_39 = Vector3.new(v_277, XVector_16.Y, XVector_16.Z)
	local YVector_15 = Grip_3.YVector
	local v_278 = -YVector_15.X
	state_table_25.Grip = CFrame.fromMatrix(vector3_38, vector3_39, (Vector3.new(v_278, YVector_15.Y, YVector_15.Z)))
	local v_279 = BladeBase_3.Dir
	local v_280 = -v_279.X
	state_table_25.Dir = Vector3.new(v_280, v_279.Y, v_279.Z)
	local v_281 = BladeBase_3.Edge
	local v_282 = -v_281.X
	state_table_25.Edge = Vector3.new(v_282, v_281.Y, v_281.Z)
	v_279 = BladeBase_3.BladeBase
	v_282 = -v_279.X
	state_table_25.BladeBase = Vector3.new(v_282, v_279.Y, v_279.Z)
	v_281 = BladeBase_3.BladeTip
	v_282 = -v_281.X
	state_table_25.BladeTip = Vector3.new(v_282, v_281.Y, v_281.Z)
	v_279 = BladeBase_3.LeftArm
	local position_21 = v_279.Position
	local v_283 = -position_21.X
	local vector3_40 = Vector3.new(v_283, position_21.Y, position_21.Z)
	local XVector_17 = v_279.XVector
	local v_284 = -XVector_17.X
	local v_285 = -Vector3.new(v_284, XVector_17.Y, XVector_17.Z)
	YVector_15 = v_279.YVector
	v_284 = -YVector_15.X
	local vector3_41 = Vector3.new(v_284, YVector_15.Y, YVector_15.Z)
	v_270 = v_279.ZVector
	local v_286 = -v_270.X
	state_table_25.RightArm = CFrame.fromMatrix(vector3_40, v_285, vector3_41, (Vector3.new(v_286, v_270.Y, v_270.Z)))
	local RightArm_9 = BladeBase_3.RightArm
	local position_22 = RightArm_9.Position
	local v_287 = -position_22.X
	local vector3_42 = Vector3.new(v_287, position_22.Y, position_22.Z)
	local XVector_18 = RightArm_9.XVector
	local v_288 = -XVector_18.X
	local v_289 = -Vector3.new(v_288, XVector_18.Y, XVector_18.Z)
	local YVector_16 = RightArm_9.YVector
	local v_290 = -YVector_16.X
	local vector3_43 = Vector3.new(v_290, YVector_16.Y, YVector_16.Z)
	v_270 = RightArm_9.ZVector
	local v_291 = -v_270.X
	state_table_25.LeftArm = CFrame.fromMatrix(vector3_42, v_289, vector3_43, (Vector3.new(v_291, v_270.Y, v_270.Z)))
	local state_table_26 = {
		["hiltEnd"] = nil,
		["Dot"] = nil
	}
	local v_292 = mirrorHand

	if BladeBase_3.Hands.LeftArm.Forward == true then
		v_289 = nil
	else
		local flag_46 = false
	end

	state_table_26.RightArm = v_292(BladeBase_3.Hands.LeftArm, v_289)
	state_table_26.LeftArm = mirrorHand(BladeBase_3.Hands.RightArm, BladeBase_3.Hands.RightArm.Forward ~= false and true or nil)
	state_table_25.Hands = state_table_26
	state_table_25.HasSword = BladeBase_3.HasSword
	local Saya_3 = BladeBase_3.Saya
	local position_23 = Saya_3.Position
	v_289 = -position_23.X
	local vector3_44 = Vector3.new(v_289, position_23.Y, position_23.Z)
	local XVector_19 = Saya_3.XVector
	local v_293 = -XVector_19.X
	local vector3_45 = Vector3.new(v_293, XVector_19.Y, XVector_19.Z)
	local YVector_17 = Saya_3.YVector
	local v_294 = -YVector_17.X
	state_table_25.Saya = CFrame.fromMatrix(vector3_44, vector3_45, (Vector3.new(v_294, YVector_17.Y, YVector_17.Z)))
	state_table_25.Sheathed = BladeBase_3.Sheathed

	if BladeBase_3.Cloth then
		local Cloth = BladeBase_3.Cloth
		local position_24 = Cloth.Position
		local v_295 = -position_24.X
		local vector3_46 = Vector3.new(v_295, position_24.Y, position_24.Z)
		local XVector_20 = Cloth.XVector
		local v_296 = -XVector_20.X
		local vector3_47 = Vector3.new(v_296, XVector_20.Y, XVector_20.Z)
		YVector_17 = Cloth.YVector
		local v_297 = -YVector_17.X
		local Y_8 = YVector_17.Y
		local Z_4 = YVector_17.Z
		local v_298 = CFrame.fromMatrix(vector3_46, vector3_47, (Vector3.new(v_297, Y_8, Z_4)))
	else
		YVector_17 = nil
	end

	state_table_25.Cloth = YVector_17
	state_table_25.ClothBoth = BladeBase_3.ClothBoth

	if BladeBase_3.Legs then
		local state_table_27 = {
			["TwoStep"] = nil,
			["Curve"] = nil
		}
		local LeftLeg_2 = BladeBase_3.Legs.LeftLeg
		local position_25 = LeftLeg_2.Position
		local v_299 = -position_25.X
		local vector3_48 = Vector3.new(v_299, position_25.Y, position_25.Z)
		local XVector_21 = LeftLeg_2.XVector
		local v_300 = -XVector_21.X
		local v_301 = -Vector3.new(v_300, XVector_21.Y, XVector_21.Z)
		v_270 = LeftLeg_2.YVector
		v_300 = -v_270.X
		local vector3_49 = Vector3.new(v_300, v_270.Y, v_270.Z)
		local ZVector_4 = LeftLeg_2.ZVector
		local v_302 = -ZVector_4.X
		state_table_27.RightLeg = CFrame.fromMatrix(vector3_48, v_301, vector3_49, (Vector3.new(v_302, ZVector_4.Y, ZVector_4.Z)))
		local RightLeg_2 = BladeBase_3.Legs.RightLeg
		v_292 = RightLeg_2.Position
		local v_303 = -v_292.X
		local vector3_50 = Vector3.new(v_303, v_292.Y, v_292.Z)
		local XVector_22 = RightLeg_2.XVector
		local v_304 = -XVector_22.X
		local v_305 = -Vector3.new(v_304, XVector_22.Y, XVector_22.Z)
		local YVector_18 = RightLeg_2.YVector
		local v_306 = -YVector_18.X
		local vector3_51 = Vector3.new(v_306, YVector_18.Y, YVector_18.Z)
		ZVector_4 = RightLeg_2.ZVector
		local v_307 = -ZVector_4.X
		state_table_27.LeftLeg = CFrame.fromMatrix(vector3_50, v_305, vector3_51, (Vector3.new(v_307, ZVector_4.Y, ZVector_4.Z)))
	else
		YVector_17 = nil
	end

	state_table_25.Legs = YVector_17
	return state_table_25
end

local state_table_28 = {
	["min"] = Vector3.new(-0.65, 0.4, -1.45),
	["stanceShares"] = nil,
	["calmHand"] = Vector3.new(-0.87, 0, -0.48),
	["Out"] = (Vector3.new(0.45, 0.35, -0.82)).Unit
}
local state_table_29 = {
	["min"] = Vector3.new(-0.55, 0.75, -1.6),
	["stanceShares"] = nil,
	["calmHand"] = Vector3.new(-0.6, 0.45, -0.65),
	["Out"] = (Vector3.new(0.5, 0.8, 0.15)).Unit
}
local state_table_30 = {
	["min"] = Vector3.new(0, 0.75, -1.8),
	["stanceShares"] = nil,
	["calmHand"] = Vector3.new(0, 0.64, -0.77),
	["Out"] = (Vector3.new(0, 0.77, 0.64)).Unit
}

local function swapShare(value_295: number, value_296: number, value_297: number) --[[ Line: 2640 ]]
	local value_298 = value_295 - value_296
	local value_299 = value_297 - value_296
	local value_300 = value_298 / math.max(value_299, 0.001)
	value_299 = math.clamp(value_300, 0, 1)
	value_300 = math.clamp(value_299, 0, 1)
	return value_300 * value_300 * (3 - value_300 * 2)
end

local function arcRound(value_301: vector, value_302: vector, value_303: vector, value_304: number) --[[ Line: 2647 ]]
	local position_26 = value_302 - value_301
	local Unit_59 = value_303 - value_301
	local Magnitude_7 = position_26.Magnitude
	local Magnitude_8 = Unit_59.Magnitude

	if Magnitude_7 < 0.001 or Magnitude_8 < 0.001 then
		return value_302:Lerp(value_303, value_304)
	end

	local value_305 = position_26 / Magnitude_7
	position_26 = Unit_59 / Magnitude_8
	Unit_59 = value_305:Cross(position_26)

	if Unit_59.Magnitude < 0.0001 then
		return value_302:Lerp(value_303, value_304)
	end

	local v_308 = value_305:Dot(position_26)
	position_26 = math.atan2(Unit_59.Magnitude, v_308)
	return value_301 + CFrame.fromAxisAngle(Unit_59.Unit, position_26 * value_304):VectorToWorldSpace(value_305) * (Magnitude_7 + (Magnitude_8 - Magnitude_7) * value_304)
end

local function catmull(value_306: vector, value_307: vector, value_308: vector, value_309: vector, value_310: number, value_311: number, value_312: number, value_313: number, value_314: number) --[[ Line: 2664 ]]
	local value_315 = value_306 * ((value_311 - value_314) / (value_311 - value_310)) + value_307 * ((value_314 - value_310) / (value_311 - value_310))
	local value_316 = value_307 * ((value_312 - value_314) / (value_312 - value_311)) + value_308 * ((value_314 - value_311) / (value_312 - value_311))
	local value_317 = value_308 * ((value_313 - value_314) / (value_313 - value_312)) + value_309 * ((value_314 - value_312) / (value_313 - value_312))
	local value_318 = value_315 * ((value_312 - value_314) / (value_312 - value_310)) + value_316 * ((value_314 - value_310) / (value_312 - value_310))
	value_315 = value_316 * ((value_313 - value_314) / (value_313 - value_311)) + value_317 * ((value_314 - value_311) / (value_313 - value_311))
	return value_318 * ((value_312 - value_314) / (value_312 - value_311)) + value_315 * ((value_314 - value_311) / (value_312 - value_311))
end

local function bend3(value_319: number, value_320: number, value_321: number, value_322: number) --[[ Line: 2674 ]]
	return (1 - value_322) * (1 - value_322) * value_319 + value_322 * 2 * (1 - value_322) * value_320 + value_322 * value_322 * value_321
end

local entryState = {}
local amount_15 = 0

local function swapSpline(Count, param_53: number, param_54: number) --[[ Line: 2703 ]]
	--[[
	Upvalues:
		[1] = catmull
	--]]
	local Keys = Count.Keys
	local Knots = Count.Knots
	local amount_16 = 1

	while amount_16 < Count.Count - 1 and Knots[amount_16 + 1] < param_54 do
		amount_16 = amount_16 + 1
	end

	return catmull(Keys[amount_16 - 1][param_53], Keys[amount_16][param_53], Keys[amount_16 + 1][param_53], Keys[amount_16 + 2][param_53], Knots[amount_16 - 1], Knots[amount_16], Knots[amount_16 + 1], Knots[amount_16 + 2], param_54)
end

local function swapPlanOf(Pitch_5, param_55: string, param_56: number, Key) --[[ Line: 2716 ]]
	--[[
	Upvalues:
		[1] = entryState
		[2] = solveSheathed
		[3] = Pose
		[4] = mirrorWhole
		[5] = config
		[6] = state_table_28
		[7] = state_table_29
		[8] = state_table_30
		[9] = swapSpline
		[10] = amount_15
	--]]
	local v_309 = string.format("%s|%s|%.3f|%.4f|%.4f", Key.Key, param_55, param_56, Pitch_5.Yaw, Pitch_5.Pitch)
	local Saya_4 = entryState[v_309]

	if Saya_4 then
		return Saya_4
	end

	Saya_4 = solveSheathed(Pose.sheathed(true, Pitch_5.Yaw, Pitch_5.Pitch, 0, 1), param_55, param_56, nil, nil, Key)
	local Saya_5 = mirrorWhole((solveSheathed(Pose.sheathed(true, 0, 0, 0, 1), config.mirrorHands(param_55), param_56, nil, nil, Key)))
	local v_310 = state_table_28.Edge
	local Unit_60 = state_table_28.Out.Unit
	local Unit_61 = v_310 - Unit_60 * v_310:Dot(Unit_60)

	if Unit_61.Magnitude > 0.05 then
		v_310 = Unit_61.Unit
	else
		v_310 = Unit_60:Cross(Vector3.new(0, 0, 1)).Unit
	end

	local XVector_23 = CFrame.fromMatrix(state_table_28.Mouth, v_310, Unit_60)
	local v_311 = state_table_29.Edge
	local v_312 = state_table_29.Out.Unit
	local Unit_62 = v_311 - v_312 * v_311:Dot(v_312)

	if Unit_62.Magnitude > 0.05 then
		v_311 = Unit_62.Unit
	else
		v_311 = v_312:Cross(Vector3.new(0, 0, 1)).Unit
	end

	local XVector_24 = CFrame.fromMatrix(state_table_29.Mouth, v_311, v_312)
	v_311 = state_table_30.Edge
	local Unit_63 = state_table_30.Out.Unit
	local Unit_64 = v_311 - Unit_63 * v_311:Dot(Unit_63)

	if Unit_64.Magnitude > 0.05 then
		v_311 = Unit_64.Unit
	else
		v_311 = Unit_63:Cross(Vector3.new(0, 0, 1)).Unit
	end

	local v_313 = CFrame.fromMatrix(state_table_30.Mouth, v_311, Unit_63)
	local collectionState = {}
	v_312 = Saya_4.Saya
	local position_27 = XVector_24.Position
	local v_314 = -position_27.X
	local vector3_52 = Vector3.new(v_314, position_27.Y, position_27.Z)
	local XVector_25 = XVector_24.XVector
	local v_315 = -XVector_25.X
	local vector3_53 = Vector3.new(v_315, XVector_25.Y, XVector_25.Z)
	local YVector_19 = XVector_24.YVector
	v_315 = -YVector_19.X
	local Y_9 = YVector_19.Y
	local v_316 = YVector_19.Z
	local v_317 = CFrame.fromMatrix(vector3_52, vector3_53, (Vector3.new(v_315, Y_9, v_316)))
	v_316 = CFrame.fromMatrix
	local position_28 = XVector_23.Position
	v_315 = -position_28.X
	local vector3_54 = Vector3.new(v_315, position_28.Y, position_28.Z)
	local XVector_26 = XVector_23.XVector
	local v_318 = -XVector_26.X
	local vector3_55 = Vector3.new(v_318, XVector_26.Y, XVector_26.Z)
	local YVector_20 = XVector_23.YVector
	local flag_47 = -YVector_20.X
	v_311 = YVector_20.Y
	local v_319 = YVector_20.Z
	__set_list(collectionState, 1, {v_312, XVector_23, XVector_24, v_313, v_317, v_316(vector3_54, vector3_55, (Vector3.new(flag_47, v_311, v_319))), Saya_5.Saya})
	v_319 = #collectionState
	local entryData = {}

	for index_12, collection_4 in collectionState do
		entryData[index_12] = { collection_4.Position, collection_4.UpVector, collection_4.RightVector }
	end

	local function beyond(entityState_5, entityState_6) --[[ Line: 2734 ]]
		return { entityState_5[1] * 2 - entityState_6[1], entityState_5[2] * 2 - entityState_6[2], entityState_5[3] * 2 - entityState_6[3] }
	end

	local entry_3 = entryData[1]
	local entry_4 = entryData[2]
	entryData[0] = { entry_3[1] * 2 - entry_4[1], entry_3[2] * 2 - entry_4[2], entry_3[3] * 2 - entry_4[3] }
	local v_320 = v_319 + 1
	entry_3 = entryData[v_319]
	local entry_5 = entryData[v_319 - 1]
	entryData[v_320] = { entry_3[1] * 2 - entry_5[1], entry_3[2] * 2 - entry_5[2], entry_3[3] * 2 - entry_5[3] }
	local entry_6 = { 0 }

	for index_13 = 1, v_319 + 1 do
		entry_6[index_13] = entry_6[index_13 - 1] + math.max((entryData[index_13][1] - entryData[index_13 - 1][1]).Magnitude, 0.001) ^ 0.5
	end

	local configState = {
		["weaponShape"] = nil,
		["Roll"] = nil,
		["Pitch"] = nil,
		["Yaw"] = nil,
		["Turn"] = nil,
		["Lerp"] = nil,
		["blendSetup"] = nil,
		["tangent"] = 0.3,
		["alongRolls"] = 0.5,
		["Start"] = Saya_4,
		["Finish"] = Saya_5,
		["Keys"] = entryData,
		["Knots"] = entry_6,
		["Count"] = v_319,
		["Along"] = {},
		["At"] = {}
	}
	Saya_5 = entry_6[1]
	Saya_4 = entry_6[v_319]
	v_319 = entryData[1][1]
	local amount_17 = 0

	for index_14 = 0, 64 do
		flag_47 = Saya_5 + (Saya_4 - Saya_5) * index_14 / 64
		v_312 = swapSpline(configState, 1, flag_47)
		amount_17 = amount_17 + (v_312 - v_319).Magnitude
		configState.Along[index_14 + 1] = amount_17
		configState.At[index_14 + 1] = flag_47

		if flag_47 <= entry_6[3] then
			local amount_18 = amount_17
		end

		if flag_47 <= entry_6[4] then
			local amount_19 = amount_17
		end

		v_319 = v_312
	end

	for index_15, entry_7 in configState.Along do
		configState.Along[index_15] = entry_7 / math.max(amount_17, 1e-6)
	end

	local v_321 = 0 / math.max(amount_17, 1e-6)
	configState.Side = math.clamp(v_321, 0.02, 0.9)
	v_321 = 0 / math.max(amount_17, 1e-6)
	configState.Top = math.clamp(v_321, 0.05, 0.95)

	if amount_15 >= 48 then
		table.clear(entryState)
		amount_15 = 0
	end

	entryState[v_309] = configState
	amount_15 = amount_15 + 1
	return configState
end

local function swapFrameAt(Along, param_57: number) --[[ Line: 2776 ]]
	--[[
	Upvalues:
		[1] = sayaFrame
		[2] = swapSpline
	--]]
	local AlongTable = Along.Along
	local value_323 = math.clamp(param_57, 0, 1)
	local flag_48 = #AlongTable
	local flag_49 = 1

	while flag_48 - flag_49 > 1 do
		local amount_20 = (flag_49 + flag_48) // 2

		if AlongTable[amount_20] <= value_323 then
			flag_49 = amount_20
		else
			flag_48 = amount_20
		end
	end

	local amount_20 = AlongTable[flag_48] - AlongTable[flag_49]

	if amount_20 > 1e-9 then
		local v_323 = (value_323 - AlongTable[flag_49]) / amount_20
		amount_20 = math.clamp(v_323, 0, 1)
	else
		amount_20 = 0
	end

	local v_323 = Along.At[flag_49] + (Along.At[flag_48] - Along.At[flag_49]) * amount_20
	return sayaFrame(swapSpline(Along, 1, v_323), swapSpline(Along, 2, v_323), (swapSpline(Along, 3, v_323)))
end

local function swapPathShare(param_58: number, value_324: number) --[[ Line: 2798 ]]
	--[[
	Upvalues:
		[1] = SwordConfig
	--]]
	local HipSwap_2 = SwordConfig.HipSwap
	local value_325 = math.clamp(param_58, 0, 1)
	local value_326 = math.clamp(HipSwap_2.Top, 0.05, 0.95)
	local value_327 = value_324 / value_326
	local value_328 = (1 - value_324) / (1 - value_326)
	local value_329 = HipSwap_2.TopPace * math.min(value_327, value_328)

	if value_325 <= value_326 then
		value_328 = value_325 / value_326
		return (value_328 * 3 * value_328 - value_328 * 2 * value_328 * value_328) * value_324 + (value_328 * value_328 * value_328 - value_328 * value_328) * value_329 * value_326
	else
		value_328 = (value_325 - value_326) / (1 - value_326)
		return (value_328 * 2 * value_328 * value_328 - value_328 * 3 * value_328 + 1) * value_324 + (value_328 * value_328 * value_328 - value_328 * 2 * value_328 + value_328) * value_329 * (1 - value_326) + (value_328 * 3 * value_328 - value_328 * 2 * value_328 * value_328)
	end
end

local function solveSwap(Swap, param_59: string, value_330: number, Bend_2) --[[ Line: 2828 ]]
	--[[
	Upvalues:
		[1] = SwordConfig
		[2] = swapPlanOf
		[3] = swapPathShare
		[4] = swapFrameAt
		[5] = gripInSaya
		[6] = config
		[7] = arcRound
		[8] = tipOf
	--]]
	local HipSwap_3 = SwordConfig.HipSwap
	local value_331 = math.clamp(Swap.Swap, 0, 1)
	local Finish = swapPlanOf(Swap, param_59, value_330, Bend_2)
	local Start = Finish.Start
	local Finish_2 = Finish.Finish
	local value_332 = swapPathShare(value_331, Finish.Top)
	local Saya_6

	if value_331 >= 1 then
		Saya_6 = Finish_2.Saya
	else
		Saya_6 = swapFrameAt(Finish, value_332)
	end

	local RightVector_4 = Saya_6 * gripInSaya(0, value_330, Bend_2.Bend)
	local value_333 = math.pi * value_331
	local value_334 = swapPathShare(value_331 - HipSwap_3.Lag * math.sin(value_333), Finish.Top)
	local Torso_3 = Finish_2.Torso

	if value_331 < 1 then
		local value_335, v_324, v_325 = Start.Torso:ToEulerAnglesYXZ()
		local value_336, v_326, v_327 = Finish_2.Torso:ToEulerAnglesYXZ()
		local value_337 = math.min(value_335, value_336) - 0.08
		local value_338 = -v_326 + 2 * v_326 * value_334
		local value_339 = v_324 + v_326
		local value_340 = value_334 - 0
		local value_341 = Finish.Side - 0
		local v_328 = value_340 / math.max(value_341, 0.001)
		local v_329 = math.clamp(v_328, 0, 1)
		local value_342 = math.clamp(v_329, 0, 1)
		local v_330 = value_338 + value_339 * (1 - value_342 * value_342 * (3 - value_342 * 2))
		local value_343 = value_337 * 2 - (value_335 + value_336) / 2
		local v_331 = CFrame.fromEulerAnglesYXZ((1 - value_334) * (1 - value_334) * value_335 + value_334 * 2 * (1 - value_334) * value_343 + value_334 * value_334 * value_336, v_330, (1 - value_334) * (1 - value_334) * v_325 + value_334 * 2 * (1 - value_334) * 0 + value_334 * value_334 * v_327)
	end

	local value_344 = Start.Head.Rotation:Lerp(Finish_2.Head.Rotation, value_334)
	local value_345 = CFrame.new(Torso_3 * config.HEAD_OFFSET) * value_344
	local value_346 = math.pi * value_332
	local v_332 = value_345 * CFrame.Angles(math.sin(value_346) * -0.25, 0, 0)
	local position_29 = RightVector_4.Position
	local value_347 = RightVector_4.Position - RightVector_4.UpVector * 0.45
	local value_348 = Saya_6.Position - Saya_6.UpVector * 0.28
	local value_349 = math.clamp(value_332, 0, 1)
	local value_350 = value_349 * value_349 * (3 - value_349 * 2)
	local value_351 = Start.Hands.RightArm.Pivot:Lerp(Finish_2.Hands.RightArm.Pivot, value_350)
	local value_352 = Start.Hands.LeftArm.Pivot:Lerp(Finish_2.Hands.LeftArm.Pivot, value_350)

	local function holdOf(Stretch_5, Stretch_6, param_60: vector, flag_50: vector?, param_61: string) --[[ Line: 2860 ]]
		--[[
		Upvalues:
			[1] = value_350
		--]]
		local state_table_31 = {
			nil,
			["HOLD_SHOULDERS"] = nil,
			["DRAW_SHOULDERS"] = nil,
			["drawShoulders"] = nil,
			["Magnitude"] = nil,
			["Unit"] = nil,
			["At"] = flag_50
		}

		if not flag_50 then
			param_61 = nil
		end

		state_table_31.On = param_61
		state_table_31.Pivot = param_60
		state_table_31.Stretch = Stretch_5.Stretch + (Stretch_6.Stretch - Stretch_5.Stretch) * value_350
		state_table_31.Slide = Stretch_5.Slide + (Stretch_6.Slide - Stretch_5.Slide) * value_350
		state_table_31.Gap = flag_50 and 0.1 or 0
		return state_table_31
	end

	local flag_51 = param_59 == "Both" and true or param_59 == "Right"
	local flag_52 = param_59 == "Both" and true or param_59 == "Left"
	local position_30

	if HipSwap_3.Hold <= value_331 then
		position_30 = value_348
		local text_8 = "Saya"
	elseif HipSwap_3.Give < value_331 then
		local v_333 = Torso_3 * value_351
		local Give = HipSwap_3.Give
		local value_353 = value_331 - Give
		local value_354 = HipSwap_3.Hold - Give
		local v_334 = value_353 / math.max(value_354, 0.001)
		local v_335 = math.clamp(v_334, 0, 1)
		local value_355 = math.clamp(v_335, 0, 1)
		position_30 = arcRound(v_333, position_29, value_348, value_355 * value_355 * (3 - value_355 * 2))
		local text_8 = "Saya"
	else
		position_30 = position_29
	end

	if HipSwap_3.Take <= value_331 then
		local Hold = HipSwap_3.Hold
		local value_356 = value_331 - Hold
		local value_357 = HipSwap_3.Slide - Hold
		local v_336 = value_356 / math.max(value_357, 0.001)
		local v_337 = math.clamp(v_336, 0, 1)
		local value_358 = math.clamp(v_337, 0, 1)
		value_348 = value_347:Lerp(position_29, value_358 * value_358 * (3 - value_358 * 2))
		local text_9 = "Katana"
	elseif HipSwap_3.Let < value_331 then
		local Let = HipSwap_3.Let
		local value_359 = value_331 - Let
		local value_360 = HipSwap_3.Take - Let
		local v_338 = value_359 / math.max(value_360, 0.001)
		local v_339 = math.clamp(v_338, 0, 1)
		local value_361 = math.clamp(v_339, 0, 1)
		local v_340 = value_361 * value_361 * (3 - value_361 * 2)
		local value_362 = (value_348 + value_347) / 2
		local Unit_65 = Torso_3 * value_352 - value_362
		local v_341 = value_362 + (Unit_65.Magnitude <= 0.001 and Vector3.new(0, 0, 0) or Unit_65.Unit * 0.6)
		value_348 = value_348:Lerp(v_341, v_340):Lerp(v_341:Lerp(value_347, v_340), v_340)
		local text_9 = "Katana"
	end

	local state_table_32 = {
		["Yaw"] = nil,
		["Lerp"] = nil
	}

	if not flag_51 then
		position_30 = nil
	end

	state_table_32.RightArm = holdOf(Start.Hands.RightArm, Finish_2.Hands.RightArm, value_351, position_30, "Katana")

	if not flag_52 then
		value_348 = nil
	end

	state_table_32.LeftArm = holdOf(Start.Hands.LeftArm, Finish_2.Hands.LeftArm, value_352, value_348, "Saya")
	local RightArm_10 = state_table_32.RightArm
	local v_342 = config.reachArm(Torso_3, "RightArm", RightArm_10.At, RightArm_10.Slide, RightArm_10.Pivot, RightArm_10.Stretch, RightArm_10.Gap, RightArm_10.Forward)
	local LeftArm_7 = state_table_32.LeftArm
	local v_343 = config.reachArm(Torso_3, "LeftArm", LeftArm_7.At, LeftArm_7.Slide, LeftArm_7.Pivot, LeftArm_7.Stretch, LeftArm_7.Gap, LeftArm_7.Forward)

	if flag_52 and HipSwap_3.Take < value_331 then
		local Forward_6 = table.clone(state_table_32.LeftArm)
		Forward_6.Forward = true
		local v_344 = config.reachArm(Torso_3, "LeftArm", Forward_6.At, Forward_6.Slide, Forward_6.Pivot, Forward_6.Stretch, Forward_6.Gap, Forward_6.Forward)
		local Take = HipSwap_3.Take
		local value_363 = value_331 - Take
		local value_364 = HipSwap_3.Slide - Take
		local v_345 = value_363 / math.max(value_364, 0.001)
		local v_346 = math.clamp(v_345, 0, 1)
		local value_365 = math.clamp(v_346, 0, 1)
		v_343 = v_343:Lerp(v_344, value_365 * value_365 * (3 - value_365 * 2))

		if HipSwap_3.Slide <= value_331 then
			state_table_32.LeftArm.Forward = true
		end
	end

	if flag_51 and HipSwap_3.Give < value_331 then
		local Forward_7 = table.clone(state_table_32.RightArm)
		Forward_7.Forward = false
		local v_347 = config.reachArm(Torso_3, "RightArm", Forward_7.At, Forward_7.Slide, Forward_7.Pivot, Forward_7.Stretch, Forward_7.Gap, Forward_7.Forward)
		local Give_2 = HipSwap_3.Give
		local value_366 = value_331 - Give_2
		local value_367 = HipSwap_3.Slide - Give_2
		local v_348 = value_366 / math.max(value_367, 0.001)
		local v_349 = math.clamp(v_348, 0, 1)
		local value_368 = math.clamp(v_349, 0, 1)
		v_342 = v_342:Lerp(v_347, value_368 * value_368 * (3 - value_368 * 2))

		if HipSwap_3.Slide <= value_331 then
			state_table_32.RightArm.Forward = false
		end
	end

	local v_350 = (value_331 - 0) / 0.04
	local v_351 = math.clamp(v_350, 0, 1)
	local value_369 = math.clamp(v_351, 0, 1)
	local v_352 = 1 - value_369 * value_369 * (3 - value_369 * 2)
	local v_353 = (value_331 - 0.96) / 0.040000000000000036
	local v_354 = math.clamp(v_353, 0, 1)
	local value_370 = math.clamp(v_354, 0, 1)
	local v_355 = value_370 * value_370 * (3 - value_370 * 2)
	local v_356 = v_342:Lerp(Start.RightArm, v_352):Lerp(Finish_2.RightArm, v_355)
	local v_357 = v_343:Lerp(Start.LeftArm, v_352):Lerp(Finish_2.LeftArm, v_355)
	return {
		["UpVector"] = nil,
		["TipOnCurve"] = nil,
		["Highest"] = nil,
		["clamp"] = nil,
		["Dual"] = nil,
		["CutTilt"] = nil,
		["CutDrop"] = nil,
		["Yaw"] = nil,
		["Lerp"] = nil,
		["Pitch"] = nil,
		["cutRoll"] = nil,
		["Dot"] = nil,
		["sqrt"] = true,
		["Torso"] = Torso_3,
		["Head"] = v_332,
		["Grip"] = RightVector_4,
		["Dir"] = RightVector_4.UpVector,
		["Edge"] = RightVector_4.RightVector,
		["BladeBase"] = Saya_6.Position,
		["BladeTip"] = tipOf(RightVector_4, value_330, Bend_2),
		["RightArm"] = v_356,
		["LeftArm"] = v_357,
		["Hands"] = state_table_32,
		["HasSword"] = param_59 ~= "None",
		["Saya"] = Saya_6
	}
end

local function solve(self_57, param_62: string?, param_63: number?, param_64: string?, flag_53) --[[ Line: 2966 ]]
	--[[
	Upvalues:
		[1] = Pose
		[2] = mirrorWhole
		[3] = config
		[4] = weaponShape
		[5] = Weapons
		[6] = DrawStyles
		[7] = SwordConfig
		[8] = solveDual
		[9] = solveSwap
		[10] = solveShed
		[11] = solveCut
		[12] = solveSheathed
		[13] = mirrorSolved
		[14] = solveDrawn
	--]]
	local param_65 = param_62 or "Both"

	if self_57.Mirror and not self_57.Dual then
		local TwoStep_4 = Pose.copy(self_57)
		TwoStep_4.Mirror = false
		TwoStep_4.LeftRest = self_57.LeftRest
		return mirrorWhole(config.solve(TwoStep_4, config.mirrorHands(param_65), param_63, param_64, flag_53))
	end

	local TwoStep_4 = weaponShape(param_64)
	local param_66 = param_63 or Weapons.get(TwoStep_4.Key).Length
	local Carry_2 = nil

	if config.oneHanded(param_65) and DrawStyles.oneHanded(flag_53) then
		if self_57.Sheathed then
			local text_10 = "Both"
		else
			Carry_2 = SwordConfig.TachiOne.Carry
		end
	end

	if self_57.Dual then
		return solveDual(self_57, param_65, param_66)
	end

	if not self_57.Sheathed then
		if self_57.Cutting then
			return solveCut(self_57, param_65, param_66, nil, nil, TwoStep_4, flag_53 == "Iai")
		end

		if param_65 == "Left" then
			return mirrorSolved(config.solve(config.mirrorPose(self_57), "Right", param_66, TwoStep_4.Key, flag_53), TwoStep_4, Carry_2 ~= nil)
		end

		if self_57.Wipe <= 0 or not self_57.OneHand then
			return solveDrawn(self_57, param_65, param_66, nil, nil, nil, TwoStep_4, Carry_2)
		end

		local Wipe = Pose.copy(self_57)
		Wipe.Thrust = 0

		if Wipe.Wipe >= 1 then
			local v_358
			local value_372, value_371
			v_358, value_372, value_371 = config.iaiFlickAngles(Wipe.Wipe)
			Wipe.Yaw = v_358
			Wipe.Pitch = value_372
			Wipe.Roll = value_371
		end

		return solveDrawn(Wipe, param_65, param_66, nil, nil, config.iaiFlickArm(Wipe.Wipe), TwoStep_4, Carry_2)
	end

	if (self_57.Swap or 0) > 0 and not config.oneHanded(param_65) then
		return solveSwap(self_57, param_65, param_66, TwoStep_4)
	end

	if self_57.Ready and config.oneHanded(param_65) then
		return solveShed(self_57, param_65, param_66, TwoStep_4)
	end

	if not self_57.Ready or (self_57.Draw <= 1 or not TwoStep_4.TwoStep) then
		return solveSheathed(self_57, param_65, param_66, nil, nil, TwoStep_4)
	end

	local Wipe = config.readyArc(self_57.Yaw, self_57.Pitch, TwoStep_4.Key)
	Carry_2 = self_57.Draw - 1
	local value_371 = math.min(Carry_2, 1)
	local BackFrom = TwoStep_4.TwoStep.BackFrom or 0
	local value_372 = math.clamp(BackFrom, 0, 0.95)
	local v_359 = (value_371 - value_372) / (1 - value_372)
	value_372 = math.clamp(v_359, 0, 1)
	v_359 = (solveCut(Pose.cutting(self_57.Yaw, self_57.Pitch, Wipe), param_65, param_66, nil, nil, TwoStep_4).ArmBack or 0) * value_372 * value_372 * (3 - value_372 * 2)
	value_372 = solveCut(Pose.cutting(self_57.Yaw, self_57.Pitch, Wipe * value_371), param_65, param_66, nil, nil, TwoStep_4, nil, -v_359)
	value_372.Sheathed = true
	return value_372
end
config.solve = solve

local function hitBoxes(self_58: Vector2, entityState_7, entityState_8) --[[ Line: 3044 ]]
	--[[
	Upvalues:
		[1] = config
	--]]
	local v_360 = {}
	local state_table_33 = {
		"Torso",
		["DRAW_SHOULDERS"] = nil,
		["drawShoulders"] = nil,
		["CFrame"] = self_58 * entityState_7.Torso,
		["Half"] = config.HIT_HALF.Torso
	}
	table.insert(v_360, state_table_33)
	state_table_33 = {
		"Head",
		["DRAW_SHOULDERS"] = nil,
		["drawShoulders"] = nil,
		["CFrame"] = self_58 * entityState_7.Head,
		["Half"] = config.HIT_HALF.Head
	}
	table.insert(v_360, state_table_33)
	local Legs = entityState_7.Legs

	for index_16, entry_8 in config.CUTTABLE do
		if config.IS_ARM[entry_8] then
			local value_373 = entityState_7[entry_8]
		elseif Legs and Legs[entry_8] then
			local value_373 = Legs[entry_8]
		else
			local value_373 = config.leg(entry_8, 0, 0)
		end

		local value_374 = self_58 * value_373
		local value_373 = entityState_8[entry_8]
		local state_table_34

		if value_373 == nil then
			state_table_34 = {
				nil,
				["DRAW_SHOULDERS"] = nil,
				["drawShoulders"] = nil,
				["Limb"] = entry_8,
				["CFrame"] = value_374,
				["Half"] = config.HIT_HALF[entry_8]
			}
			table.insert(v_360, state_table_34)
		elseif value_373 > 0.05 then
			state_table_34 = {
				nil,
				["DRAW_SHOULDERS"] = nil,
				["drawShoulders"] = nil,
				["Limb"] = entry_8,
				["CFrame"] = value_374 * CFrame.new(0, 1 - value_373, 0),
				["Half"] = Vector3.new(0.5, value_373, 0.5)
			}
			table.insert(v_360, state_table_34)
		end
	end

	return v_360
end
config.hitBoxes = hitBoxes

local function cutFraction(self_59: Vector2, value_375: vector) --[[ Line: 3063 ]]
	local v_361 = (1 - self_59:PointToObjectSpace(value_375).Y) / 2
	return math.clamp(v_361, 0, 0.8)
end
config.cutFraction = cutFraction

config.MOTION = {
	["Lean"] = 0.32,
	["SideLean"] = 0.14,
	["Twist"] = 0.22,
	["Roll"] = 0.038,
	["Held"] = 0.7,
	["Drawn"] = 0.45,
	["DashLean"] = 0.45,
	["DashFront"] = 0.85,
	["DashBack"] = 0.7,
	["Stride"] = 0.74,
	["LegFront"] = 0.88,
	["LegBack"] = 0.6,
	["ArmFront"] = 1.1,
	["ArmBack"] = 0.67,
	["ArmTilt"] = 0.29670597283903605,
	["ArmAcross"] = 0.4886921905584123,
	["ArmTiltLeft"] = 0.24434609527920614,
	["ArmAcrossLeft"] = 0.3490658503988659,
	["ArmOrbit"] = 0.2,
	["DashArms"] = 1.1,
	["WalkArms"] = 0.5,
	["SideArms"] = 0.6,
	["RunFrom"] = 0.5,
	["DashFrom"] = 2,
	["DashFull"] = 0.5,
	["DashClear"] = 1.05,
	["DashSpan"] = 3,
	["DashIn"] = 30,
	["DashOut"] = 8,
	["RunEase"] = 10,
	["TurnEase"] = 8,
	["BodyEase"] = 8,
	["Pivot"] = CFrame.new(0, -1, 0),
	["HeadSteady"] = 1,
	["NeckBase"] = CFrame.new(0, -0.5, 0),
	["Least"] = 0.02,
	["Reach"] = 1.6
}
local capturedVar_u_362 = game:GetService("RunService"):IsStudio()
local ReplicatedStorage = game:GetService("ReplicatedStorage")

local function motionOn() --[[ Line: 3156 ]]
	--[[
	Upvalues:
		[1] = SwordConfig
		[2] = capturedVar_u_362
		[3] = ReplicatedStorage
	--]]
	if SwordConfig.Net.MovingBoxes.Live then
		return true
	end

	local flag_54 = capturedVar_u_362

	if flag_54 then
		flag_54 = ReplicatedStorage:GetAttribute("StudioMovingBoxes") ~= false
	end

	return flag_54
end
config.motionOn = motionOn

local function motionStep(self_60, X_8: vector, value_376: number, value_377: number?, Sheathed_2) --[[ Line: 3168 ]]
	--[[
	Upvalues:
		[1] = config
		[2] = SwordConfig
		[3] = Pose
	--]]
	local MOTION = config.MOTION
	local value_378 = -X_8.Z
	local X_9 = X_8.X
	local v_363 = value_378 * value_378 + X_9 * X_9
	local value_379 = math.sqrt(v_363)
	local humanoid = SwordConfig.Body.WalkSpeed
	local value_380 = not value_377 and 0 or value_377 * (1 + SwordConfig.Body.RunBoost.Forward)
	local v_364 = humanoid * MOTION.DashFrom
	local v_365 = value_380 * MOTION.DashClear
	local value_381 = math.max(v_364, v_365)
	local value_382 = value_379 - value_381
	local value_383 = SwordConfig.Dash.Speed * MOTION.DashFull
	local value_384 = value_381 + MOTION.DashSpan
	local v_366 = value_382 / (math.max(value_383, value_384) - value_381)
	local value_385 = math.clamp(v_366, 0, 1)
	local value_386 = humanoid * MOTION.DashFrom
	local value_387 = math.min(value_379, value_386) / humanoid
	local v_367 = (value_387 - MOTION.RunFrom) / (1 - MOTION.RunFrom)
	local value_388 = math.clamp(v_367, 0, 1)
	local value_389 = value_388 * value_388 * (3 - value_388 * 2)
	local v_368

	if Pose.letGo(Sheathed_2) then
		v_368 = 1
	elseif Sheathed_2.Sheathed and Sheathed_2.Draw <= 0 then
		v_368 = MOTION.Held
	else
		v_368 = MOTION.Drawn
	end

	local value_390 = math.sqrt(value_387)

	if value_377 and (value_377 > 0 and value_377 < value_379) then
		local value_391 = humanoid * MOTION.DashFrom
		local value_392 = math.min(value_377, value_391) / humanoid
		local v_369 = math.sqrt(value_392) * math.min(value_379, value_380) / value_377
		value_390 = math.max(value_390, v_369)
	end

	local Dash = not self_60 and 0 or self_60.Dash
	local Run = not self_60 and 0 or self_60.Run
	local v_370

	if self_60 then
		v_370 = self_60.Body
	else
		v_370 = v_368
	end

	local Ahead = not self_60 and 0 or self_60.Ahead
	local Across = not self_60 and 0 or self_60.Across

	local function ease(value_393: number, value_394: number, value_395: number) --[[ Line: 3191 ]]
		--[[
		Upvalues:
			[1] = value_376
		--]]
		local value_396 = value_394 - value_393
		local value_397 = -value_395 * math.max(value_376, 0)
		return value_393 + value_396 * (1 - math.exp(value_397))
	end

	local v_371

	if Dash < value_385 then
		v_371 = MOTION.DashIn
	else
		v_371 = MOTION.DashOut
	end

	local value_398 = value_385 - Dash
	local value_399 = -v_371 * math.max(value_376, 0)
	local value_400 = Dash + value_398 * (1 - math.exp(value_399))
	local value_401 = Pose.letGo(Sheathed_2) and 1 or 0
	local Arms

	if self_60 then
		Arms = self_60.Arms
	else
		Arms = value_401
	end

	local value_402 = value_401 - Arms
	local value_403 = -MOTION.BodyEase * math.max(value_376, 0)
	local v_372 = Arms + value_402 * (1 - math.exp(value_403))
	local state_table_35 = {
		["Lean"] = nil,
		["weaponShape"] = nil,
		["Roll"] = nil,
		["Pitch"] = nil,
		["UpVector"] = nil,
		["EdgeDownIn"] = nil,
		["HILT_BACK"] = nil,
		["TwoStep"] = nil,
		["Curve"] = nil,
		["Arms"] = v_372,
		["ArmsLeft"] = v_372
	}
	local Swing = not self_60 and 0 or self_60.Swing
	local v_373 = math.min(value_387, 1)
	local value_404 = math.sqrt(v_373)
	local value_405 = value_404 - Swing
	local value_406 = -MOTION.RunEase * math.max(value_376, 0)
	state_table_35.Swing = Swing + value_405 * (1 - math.exp(value_406))
	state_table_35.Phase = (not self_60 and 0 or self_60.Phase) + math.max(value_376, 0) * humanoid * MOTION.Stride * value_390 * (1 - value_400)
	state_table_35.Dash = value_400
	local value_407 = value_389 - Run
	local value_408 = -MOTION.RunEase * math.max(value_376, 0)
	state_table_35.Run = Run + value_407 * (1 - math.exp(value_408))
	local value_409 = v_368 - v_370
	local value_410 = -MOTION.BodyEase * math.max(value_376, 0)
	state_table_35.Body = v_370 + value_409 * (1 - math.exp(value_410))
	local value_411 = value_379 <= 0.01 and 0 or value_378 / value_379
	local value_412 = value_411 - Ahead
	local value_413 = -MOTION.TurnEase * math.max(value_376, 0)
	state_table_35.Ahead = Ahead + value_412 * (1 - math.exp(value_413))
	local value_414 = value_379 <= 0.01 and 0 or X_9 / value_379
	local value_415 = value_414 - Across
	local value_416 = -MOTION.TurnEase * math.max(value_376, 0)
	state_table_35.Across = Across + value_415 * (1 - math.exp(value_416))
	return state_table_35
end
config.motionStep = motionStep

local function motionBetween(self_61, ArmsLeft, param_67: number) --[[ Line: 3211 ]]
	local value_417 = math.clamp(param_67, 0, 1)
	return {
		["drawShoulders"] = nil,
		["Magnitude"] = nil,
		["Unit"] = nil,
		["HILT_BACK"] = nil,
		["hiltEnd"] = nil,
		["Dot"] = nil,
		["Cross"] = nil,
		["CFrame"] = nil,
		["fromMatrix"] = nil,
		["Dash"] = self_61.Dash + (ArmsLeft.Dash - self_61.Dash) * value_417,
		["Run"] = self_61.Run + (ArmsLeft.Run - self_61.Run) * value_417,
		["Body"] = self_61.Body + (ArmsLeft.Body - self_61.Body) * value_417,
		["Ahead"] = self_61.Ahead + (ArmsLeft.Ahead - self_61.Ahead) * value_417,
		["Across"] = self_61.Across + (ArmsLeft.Across - self_61.Across) * value_417,
		["Swing"] = self_61.Swing + (ArmsLeft.Swing - self_61.Swing) * value_417,
		["Arms"] = self_61.Arms + (ArmsLeft.Arms - self_61.Arms) * value_417,
		["ArmsLeft"] = self_61.ArmsLeft + (ArmsLeft.ArmsLeft - self_61.ArmsLeft) * value_417,
		["Phase"] = self_61.Phase + (ArmsLeft.Phase - self_61.Phase) * value_417
	}
end
config.motionBetween = motionBetween

local function motionBoxes(entityState_9, collection_5, ArmsLeft_2) --[[ Line: 3230 ]]
	--[[
	Upvalues:
		[1] = config
	--]]
	if ArmsLeft_2 == nil then
		return entityState_9
	end

	local MOTION_2 = config.MOTION
	local value_418 = ArmsLeft_2.Run * ArmsLeft_2.Body * (1 - ArmsLeft_2.Dash)
	local value_419 = MOTION_2.DashLean * ArmsLeft_2.Dash * ArmsLeft_2.Body
	local value_420 = -MOTION_2.Lean * value_418
	local flag_55 = value_420 * math.max(ArmsLeft_2.Ahead, 0) - value_419 * ArmsLeft_2.Ahead
	local value_421 = -(MOTION_2.SideLean * value_418 + value_419) * ArmsLeft_2.Across
	local value_422 = math.sin(ArmsLeft_2.Phase) * ArmsLeft_2.Swing

	local function legAngle(value_423: number, value_424: number) --[[ Line: 3243 ]]
		--[[
		Upvalues:
			[1] = MOTION_2
			[2] = ArmsLeft_2
		--]]
		local value_425

		if value_423 > 0 then
			value_425 = value_423 * MOTION_2.LegFront
		else
			value_425 = value_423 * MOTION_2.LegBack
		end

		return value_425 * (1 - ArmsLeft_2.Dash) + value_424 * ArmsLeft_2.Dash
	end

	local value_426

	if value_422 > 0 then
		value_426 = value_422 * MOTION_2.LegFront
	else
		value_426 = value_422 * MOTION_2.LegBack
	end

	local v_374 = value_426 * (1 - ArmsLeft_2.Dash) + MOTION_2.DashFront * ArmsLeft_2.Dash
	local value_427 = -value_422
	local value_428 = -MOTION_2.DashBack
	local value_429

	if value_427 > 0 then
		value_429 = value_427 * MOTION_2.LegFront
	else
		value_429 = value_427 * MOTION_2.LegBack
	end

	local v_375 = value_429 * (1 - ArmsLeft_2.Dash) + value_428 * ArmsLeft_2.Dash
	local flag_56 = math.abs(v_374) >= MOTION_2.Least and true or math.abs(v_375) >= MOTION_2.Least
	local flag_57 = ArmsLeft_2.Arms > 0.01 and true or ArmsLeft_2.ArmsLeft > 0.01

	if math.abs(flag_55) < MOTION_2.Least and (math.abs(value_421) < MOTION_2.Least and not (flag_56 or flag_57)) then
		return entityState_9
	end

	local value_430 = -MOTION_2.Twist
	local v_376 = value_430 * math.sin(ArmsLeft_2.Phase) * value_418 * ArmsLeft_2.Ahead
	local value_431 = CFrame.Angles(flag_55, v_376, MOTION_2.Roll * math.sin(ArmsLeft_2.Phase) * value_418 + value_421)
	local value_432 = MOTION_2.Pivot * value_431 * MOTION_2.Pivot:Inverse()
	local value_433 = nil

	for index_17, collection_6 in collection_5 do
		if collection_6.Limb ~= "Torso" then
			continue
		end

		value_433 = entityState_9[index_17]
	end

	local value_434 = ArmsLeft_2.Ahead + (1 - math.abs(ArmsLeft_2.Ahead)) * MOTION_2.SideArms
	local v_377 = math.sin(ArmsLeft_2.Phase) * ArmsLeft_2.Swing * (MOTION_2.WalkArms + (1 - MOTION_2.WalkArms) * ArmsLeft_2.Run) * value_434 * (1 - ArmsLeft_2.Dash)
	local v_378 = table.create(#entityState_9)

	local function roundArm(delta_7: Vector2, value_435: number, value_436: number, value_437: number) --[[ Line: 3267 ]]
		--[[
		Upvalues:
			[1] = MOTION_2
			[2] = ArmsLeft_2
		--]]
		local value_438 = MOTION_2.DashArms * ArmsLeft_2.Dash * value_437
		local value_439 = delta_7.Position + delta_7.UpVector * 0.75
		local value_440

		if value_435 > 0 then
			value_440 = value_435 * MOTION_2.ArmFront
		else
			value_440 = value_435 * MOTION_2.ArmBack
		end

		if value_436 < 0 then
			local v_385 = MOTION_2.ArmTiltLeft
		else
			local v_385 = MOTION_2.ArmTilt
		end

		local value_441 = v_385 * ArmsLeft_2.Swing * value_437

		if value_436 < 0 then
			local v_385 = MOTION_2.ArmAcrossLeft
		else
			local v_385 = MOTION_2.ArmAcross
		end

		local v_383 = value_436 * math.sin(value_441)
		local v_384 = -math.cos(value_441)
		local vector3_56 = Vector3.new(v_383, v_384, 0)
		v_384 = -value_436 * math.sin(v_385)
		v_383 = -math.cos(v_385)
		local v_385 = Vector3.new(v_384, 0, v_383)
		local Unit_66 = (v_385 - vector3_56 * v_385:Dot(vector3_56)).Unit
		local v_386 = vector3_56 * math.cos(value_440) + Unit_66 * math.sin(value_440)
		local value_442 = -delta_7.UpVector
		vector3_56 = value_442:Cross(v_386)

		if vector3_56.Magnitude > 0.00001 then
			local Unit_67 = vector3_56.Unit
			local Magnitude_9 = vector3_56.Magnitude
			vector3_56 = value_442:Dot(v_386)
			local v_387 = CFrame.fromAxisAngle(Unit_67, math.atan2(Magnitude_9, vector3_56) * value_437)
		else
			local identity = CFrame.identity
		end

		local Magnitude_9 = CFrame.new(value_439) * CFrame.Angles(-value_438, 0, 0) * value_442 * CFrame.new(-value_439) * delta_7
		return CFrame.Angles(0, MOTION_2.ArmOrbit * value_435 * value_436, 0) * Magnitude_9
	end

	for index_18, collection_7 in collection_5 do
		local Limb = collection_7.Limb

		if Limb == "Torso" then
			local v_388 = value_432 * v_72
		elseif Limb == "Head" then
			local Rotation_3 = v_72.Rotation
			local value_443 = CFrame.identity:Lerp(Rotation_3:Inverse() * value_431:Inverse() * Rotation_3, MOTION_2.HeadSteady)
			local v_389 = value_432 * v_72 * MOTION_2.NeckBase * value_443 * MOTION_2.NeckBase:Inverse()
		elseif (Limb == "RightArm" or Limb == "LeftArm") and (flag_57 and value_433) then
			local flag_58 = Limb == "RightArm" and 1 or -1
			local v_390

			if flag_58 > 0 then
				v_390 = ArmsLeft_2.Arms
			else
				v_390 = ArmsLeft_2.ArmsLeft
			end

			if v_390 > 0.01 then
				local value_444 = v_72 * CFrame.new(0, -(1 - collection_7.Half.Y), 0)
				local v_391 = value_433:Inverse() * value_444
				local value_445

				if flag_58 > 0 then
					value_445 = -v_377
				else
					value_445 = v_377
				end

				local value_446 = roundArm(v_391, value_445 * v_390, flag_58, v_390)
				local v_392 = value_432 * value_433 * value_446 * value_444:Inverse() * v_72
			end
		elseif (Limb == "RightLeg" or Limb == "LeftLeg") and flag_56 then
			local flag_59 = v_72.Position.X - config.HIPS[Limb].X

			if math.abs(flag_59) < 0.001 then
				local flag_60 = v_73.Z - v_75.Z

				if math.abs(flag_60) < 0.001 and (v_72.UpVector.Y > 0.9999 and v_72.LookVector.Z < -0.9999) then
					local value_447

					if Limb == "RightLeg" then
						value_447 = v_374
					else
						value_447 = v_375
					end

					local v_393 = config.leg(Limb, value_447 * ArmsLeft_2.Ahead, value_447 * ArmsLeft_2.Across * 0.5) * config.leg(Limb, 0, 0):Inverse() * v_72
				end
			end
		end

		v_378[index_18] = entityState_9[index_18]
	end

	return v_378
end
config.motionBoxes = motionBoxes

return config
