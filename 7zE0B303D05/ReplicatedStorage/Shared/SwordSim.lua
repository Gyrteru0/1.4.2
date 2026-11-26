-- [[ game.ReplicatedStorage.Shared.SwordSim ]]
-- Decompiled with x2125.xyz
local SwordConfig = require(script.Parent.SwordConfig)
local Pose = require(script.Parent.Pose)
local Body = require(script.Parent.Body)
local Steer = SwordConfig.Steer
local Sheath = SwordConfig.Sheath
local Clash = SwordConfig.Clash
local leadEdgeTable = {}

local function reachOf(Dual) --[[ Line: 125 ]]
	if Dual.Dual then
		return Dual
	else
		return nil
	end
end

local function new() --[[ Line: 129 ]]
	--[[
	Upvalues:
		[1] = Steer
	--]]
	return {
		nil,
		["Dual"] = nil,
		["reachOf"] = 0,
		["Pitch"] = 0,
		["VX"] = 0,
		["VY"] = 0,
		["Roll"] = nil,
		["Thrust"] = nil,
		["AimYaw"] = false,
		["Guard"] = false,
		["Thrusting"] = false,
		["Stuck"] = 0,
		["Boost"] = 1,
		["KnockX"] = 0,
		["KnockY"] = 0,
		["BendYaw"] = 0,
		["BendPitch"] = 0,
		["Recover"] = 0,
		["RecoverTime"] = 0,
		["Steered"] = 0,
		["EdgeWay"] = Vector3.new(0, 0, 0),
		["Swung"] = 0,
		["RestRoll"] = 0,
		["YawMin"] = 0,
		["YawMax"] = false,
		["PitchMin"] = nil,
		["PitchMax"] = nil,
		["RestYaw"] = nil,
		["RestPitch"] = nil,
		["Yaw"] = Steer.RestYaw,
		["Pitch"] = Steer.RestPitch,
		["AimYaw"] = Steer.RestYaw,
		["AimPitch"] = Steer.RestPitch,
		["YawMin"] = -Steer.YawLimit,
		["YawMax"] = Steer.YawLimitRight,
		["PitchMin"] = Steer.PitchMin,
		["PitchMax"] = Steer.PitchMax
	}
end
leadEdgeTable.new = new

local function newDual() --[[ Line: 167 ]]
	--[[
	Upvalues:
		[1] = leadEdgeTable
		[2] = Pose
		[3] = SwordConfig
	--]]
	local leadEdgeTable_2 = leadEdgeTable.new()
	local v_1, v_2 = Pose.dualYawRange()
	leadEdgeTable_2.YawMin = v_1
	leadEdgeTable_2.YawMax = v_2
	leadEdgeTable_2.PitchMin = math.rad(SwordConfig.Dual.PitchLowest)
	leadEdgeTable_2.PitchMax = math.rad(SwordConfig.Dual.PitchHighest)
	leadEdgeTable_2.Yaw = SwordConfig.Dual.Apart / 2
	leadEdgeTable_2.AimYaw = leadEdgeTable_2.Yaw
	leadEdgeTable_2.Dual = true
	leadEdgeTable_2.RestRoll = math.rad(SwordConfig.Dual.EdgeRest)
	leadEdgeTable_2.Roll = leadEdgeTable_2.RestRoll
	return leadEdgeTable_2
end
leadEdgeTable.newDual = newDual

local function aim(self, value: number, value_2: number) --[[ Line: 181 ]]
	local v_3 = self.AimYaw + value
	self.AimYaw = math.clamp(v_3, self.YawMin, self.YawMax)
	local v_4 = self.AimPitch + value_2
	self.AimPitch = math.clamp(v_4, self.PitchMin, self.PitchMax)
end
leadEdgeTable.aim = aim

local function steered(self_2, value_3: number) --[[ Line: 188 ]]
	self_2.Steered = self_2.Steered + math.max(value_3, 0)
end
leadEdgeTable.steered = steered

local function setAim(self_3, param: number, param_2: number) --[[ Line: 193 ]]
	self_3.AimYaw = math.clamp(param, self_3.YawMin, self_3.YawMax)
	self_3.AimPitch = math.clamp(param_2, self_3.PitchMin, self_3.PitchMax)
end
leadEdgeTable.setAim = setAim

local function place(self_4, param_3: number, param_4: number) --[[ Line: 199 ]]
	self_4.Yaw = param_3
	self_4.Pitch = param_4
end
leadEdgeTable.place = place

local function straighten(self_5) --[[ Line: 204 ]]
	self_5.BendYaw = 0
	self_5.BendPitch = 0
end
leadEdgeTable.straighten = straighten

local function speed(self_6) --[[ Line: 209 ]]
	local value_4 = self_6.VX + self_6.KnockX
	local value_5 = self_6.VY + self_6.KnockY
	local v_5 = value_4 * value_4 + value_5 * value_5
	return math.sqrt(v_5)
end
leadEdgeTable.speed = speed

local function leadEdge(self_7, value_6: number, value_7: number, value_8: number, value_9: number, delta: vector, value_10: number, flag: boolean, value_11: number) --[[ Line: 229 ]]
	--[[
	Upvalues:
		[1] = Body
		[2] = Steer
		[3] = Pose
	--]]
	local value_12 = Body.bladeDirection(value_8, value_9)
	local value_13 = delta.Magnitude / Steer.EdgeReach

	if self_7.Roll == self_7.EdgeRoll then
		local amount = self_7.EdgeWay - value_12 * self_7.EdgeWay:Dot(value_12)
	else
		local amount = Body.edgeDirection(value_6, value_7, self_7.Roll) * delta.Magnitude
	end

	value_12 = -(Steer.EdgeFollow * value_13 + Steer.EdgeSettle) * value_11
	local position = amount:Lerp(delta, 1 - math.exp(value_12))
	self_7.EdgeWay = position

	if flag then
		local amount = 0
	else
		value_12 = (position.Magnitude / Steer.EdgeReach - Steer.EdgeRestSpeed) / (Steer.EdgeMinSpeed - Steer.EdgeRestSpeed)
		local amount = math.clamp(value_12, 0, 1)
	end

	value_12 = amount * amount * (3 - amount * 2)
	local amount = Steer.EdgeTurnRate + (Steer.EdgeTurnStill - Steer.EdgeTurnRate) * value_10

	if not flag then
		local value_14 = Steer.EdgeTurnSlow + Steer.EdgeTurnGrow * value_13 * value_13
		amount = math.min(amount, value_14)
	end

	local value_14 = amount * value_11
	amount = Body.rollForMotion(value_8, value_9, Body.edgeDirection(value_6, value_7, self_7.Roll))
	local value_15 = Pose.wrap(self_7.RestRoll - amount)

	if not flag then
		local value_16 = value_12 <= 0 and 0 or Pose.wrap(Body.rollForMotion(value_8, value_9, position) - amount)
		position = -Steer.EdgeFollow * value_13 * value_12 * value_11
		value_13 = value_16 * (1 - math.exp(position))
		local value_17 = -Steer.EdgeSettle * (1 - value_12) * value_11
		value_15 = value_13 + value_15 * (1 - math.exp(value_17))
	end

	value_13 = -value_14
	self_7.Roll = Pose.wrap(amount + math.clamp(value_15, value_13, value_14))
	self_7.EdgeRoll = self_7.Roll
end
leadEdgeTable.leadEdge = leadEdge

local function step(self_8, value_18: number, value_19: number, vector3: vector?) --[[ Line: 265 ]]
	--[[
	Upvalues:
		[1] = Body
		[2] = Steer
		[3] = Clash
		[4] = leadEdgeTable
	--]]
	local Yaw = self_8.Yaw
	local Pitch = self_8.Pitch
	local Yaw_2 = self_8.Yaw
	local Pitch_2 = self_8.Pitch
	local Pitch_3

	if self_8.Dual then
		Pitch_3 = self_8
	else
		Pitch_3 = nil
	end

	local value_20, value_54 = Body.aimWay(Yaw_2, Pitch_2, self_8.AimYaw, self_8.AimPitch, Pitch_3)
	local StuckSpeed = not self_8.Stuck and 1 or Steer.StuckSpeed
	local BoostScale = self_8.Boost <= 0 and 1 or self_8.BoostScale
	local v_7 = self_8.Boost - value_18
	self_8.Boost = math.max(0, v_7)
	local amount_2

	if self_8.Recover > 0 then
		local value_21 = 1 - self_8.Recover / math.max(self_8.RecoverTime, 0.001)
		amount_2 = Clash.RecoverPull + (1 - Clash.RecoverPull) * value_21 ^ Clash.RecoverCurve
		local v_8 = self_8.Steered / math.max(value_18, 0.001) / Clash.SteerFull
		local value_22 = math.clamp(v_8, 0, 1)
		local v_9 = self_8.Recover - value_18 * (1 + Clash.SteerRecover * value_22)
		self_8.Recover = math.max(0, v_9)
	else
		amount_2 = 1
	end

	self_8.Steered = 0
	local value_23 = Steer.MaxSpeed * value_19 * StuckSpeed * BoostScale * amount_2 * (not self_8.Guard and 1 or Steer.GuardMaxSpeed)
	local value_24 = value_20 * Steer.Follow * amount_2
	local value_25 = value_54 * Steer.Follow * amount_2
	local v_10 = value_24 * value_24 + value_25 * value_25
	local value_26 = math.sqrt(v_10)

	if value_23 < value_26 then
		value_24 = value_24 * (value_23 / value_26)
		value_25 = value_25 * (value_23 / value_26)
	end

	local value_27 = value_24 - self_8.VX
	local value_28 = value_25 - self_8.VY
	local v_11 = value_27 * value_27 + value_28 * value_28
	local value_29 = math.sqrt(v_11)
	local value_30 = Steer.Accel * value_19 * BoostScale * amount_2 * (not self_8.Stuck and 1 or Steer.StuckAccel) * value_18

	if value_30 < value_29 then
		value_27 = value_27 * (value_30 / value_29)
		value_28 = value_28 * (value_30 / value_29)
	end

	self_8.VX = self_8.VX + value_27
	self_8.VY = self_8.VY + value_28
	local value_31, value_55 = Body.aimFrame(Yaw_2, Pitch_2)
	local value_32 = self_8.VX + self_8.KnockX
	local value_33 = self_8.VY + self_8.KnockY
	local v_13 = value_32 * value_32 + value_33 * value_33
	local value_34 = math.sqrt(v_13)

	if value_34 > 1e-6 then
		local value_35 = Body.bladeDirection(Yaw_2, Pitch_2)
		local value_36 = CFrame.fromAxisAngle(value_35:Cross(value_31 * (value_32 / value_34) + value_55 * (value_33 / value_34)), value_34 * value_18)
		Yaw_2, Pitch_2 = Body.anglesOf(value_36 * value_35, Yaw_2)
	end

	local v_14 = -Clash.KnockDrag * value_18
	local value_37 = math.exp(v_14)
	self_8.KnockX = self_8.KnockX * value_37
	self_8.KnockY = self_8.KnockY * value_37
	local capturedVar_u_15, capturedVar_u_16 = Body.aimFrame(Yaw_2, Pitch_2)

	local function carry(value_38: number, value_39: number) --[[ Line: 336 ]]
		--[[
		Upvalues:
			[1] = value_56
			[2] = value_31
			[3] = value_55
			[4] = capturedVar_u_15
			[5] = capturedVar_u_16
		--]]
		if value_38 == 0 and value_39 == 0 then
			return 0, 0
		end

		local v_17 = value_56 * (value_31 * value_38 + value_55 * value_39)
		return v_17:Dot(capturedVar_u_15), v_17:Dot(capturedVar_u_16)
	end

	local VX = self_8.VX
	local VY = self_8.VY
	local amount_3, amount_4

	if VX == 0 and VY == 0 then
		amount_3 = 0
		amount_4 = 0
	else
		local v_18 = value_56 * (value_31 * VX + value_55 * VY)
		amount_4 = v_18:Dot(capturedVar_u_15)
		amount_3 = v_18:Dot(capturedVar_u_16)
	end

	self_8.VX = amount_4
	self_8.VY = amount_3
	local KnockX = self_8.KnockX
	local KnockY = self_8.KnockY
	local amount_5, amount_6

	if KnockX == 0 and KnockY == 0 then
		amount_5 = 0
		amount_6 = 0
	else
		local v_19 = value_56 * (value_31 * KnockX + value_55 * KnockY)
		amount_5 = v_19:Dot(capturedVar_u_15)
		amount_6 = v_19:Dot(capturedVar_u_16)
	end

	self_8.KnockX = amount_5
	self_8.KnockY = amount_6

	if Yaw_2 < self_8.YawMin or self_8.YawMax < Yaw_2 then
		local v_20 = math.clamp(Yaw_2, self_8.YawMin, self_8.YawMax)
		self_8.VX = 0
		self_8.KnockX = 0
	end

	if Pitch_2 < self_8.PitchMin or self_8.PitchMax < Pitch_2 then
		local v_21 = math.clamp(Pitch_2, self_8.PitchMin, self_8.PitchMax)
		self_8.VY = 0
		self_8.KnockY = 0
	end

	self_8.Yaw = Yaw_2
	self_8.Pitch = Pitch_2

	if self_8.Dual and (vector3 and vector3.Z < 0) then
		local X = vector3.X
		local Y = vector3.Y
		vector3 = Vector3.new(X, Y, 0)
	end

	local v_22 = self_8.VX * self_8.VX + self_8.VY * self_8.VY
	local v_23 = math.sqrt(v_22)
	local value_40 = -value_18 / 0.25
	local v_24 = self_8.Swung * math.exp(value_40)
	self_8.Swung = math.max(v_23, v_24)
	local v_25 = 1 - self_8.Swung / Steer.EdgeTurnFullAt
	local value_41 = math.clamp(v_25, 0, 1)
	local value_42 = Body.bladeDirection(self_8.Yaw, self_8.Pitch)
	local value_43 = (value_42 - Body.bladeDirection(Yaw, Pitch)) / math.max(value_18, 0.001) * Steer.EdgeReach + (vector3 or Vector3.new(0, 0, 0)) + CFrame.identity * (value_31 * value_24 + value_55 * value_25) * (Steer.EdgeReach * value_41)
	local v_26 = value_43 - value_42 * value_43:Dot(value_42)
	leadEdgeTable.leadEdge(self_8, Yaw, Pitch, self_8.Yaw, self_8.Pitch, v_26, value_41, not self_8.Dual or self_8.Thrusting or self_8.Thrust > 0, value_18)

	if self_8.Thrusting then
		local v_27 = self_8.Thrust + value_18 / Steer.ThrustOutTime
		self_8.Thrust = math.min(1, v_27)
	else
		local v_28 = self_8.Thrust - value_18 / Steer.ThrustBackTime
		self_8.Thrust = math.max(0, v_28)
	end
end
leadEdgeTable.step = step

local function motion(self_9, value_44: vector?) --[[ Line: 394 ]]
	--[[
	Upvalues:
		[1] = Body
		[2] = Steer
	--]]
	local value_45, value_57 = Body.across(self_9.Yaw, self_9.Pitch)
	local value_46 = -(value_57 * self_9.VX + value_45 * self_9.VY) * Steer.EdgeReach

	if value_44 then
		value_46 = value_46 + value_44
	end

	return value_46
end
leadEdgeTable.motion = motion

local function launch(self_10, param_5: number, param_6: number, value_47: number, param_7: number?) --[[ Line: 406 ]]
	--[[
	Upvalues:
		[1] = leadEdgeTable
		[2] = Body
		[3] = Sheath
	--]]
	leadEdgeTable.setAim(self_10, param_5, param_6)
	self_10.VX = 0
	self_10.VY = 0
	self_10.Boost = 0

	if self_10.Dual then
		local Dual_2 = self_10
	else
		local Dual_2 = nil
	end

	local value_48, position_2 = Body.aimWay(self_10.Yaw, self_10.Pitch, self_10.AimYaw, self_10.AimPitch, Dual_2)
	local Dual_2 = value_48 * value_48 + position_2 * position_2
	local value_49 = math.sqrt(Dual_2)

	if value_47 > 0 and value_49 > 0.01 then
		Dual_2 = value_48 / value_49 * value_47
		value_48 = position_2 / value_49 * value_47
		self_10.VX = Dual_2
		self_10.VY = value_48
		self_10.Boost = not param_7 and 0 or Sheath.BoostTime
		self_10.BoostScale = math.max(param_7 or 1, 1)
	end

	value_48 = leadEdgeTable.motion(self_10, nil)
	Dual_2 = Body.bladeDirection(self_10.Yaw, self_10.Pitch)
	position_2 = value_48 - Dual_2 * value_48:Dot(Dual_2)

	if position_2.Magnitude > 0.01 then
		self_10.Roll = Body.rollForMotion(self_10.Yaw, self_10.Pitch, position_2)
	end
end
leadEdgeTable.launch = launch

local function draw(self_11, param_8: number, param_9: number, param_10: number, param_11: number, param_12: number, param_13: number?) --[[ Line: 427 ]]
	--[[
	Upvalues:
		[1] = leadEdgeTable
	--]]
	self_11.Yaw = math.clamp(param_8, self_11.YawMin, self_11.YawMax)
	self_11.Pitch = math.clamp(param_9, self_11.PitchMin, self_11.PitchMax)
	self_11.Roll = self_11.RestRoll
	self_11.Thrust = 0
	self_11.Thrusting = false
	self_11.Guard = false
	self_11.Stuck = false
	self_11.KnockX = 0
	self_11.KnockY = 0
	self_11.Recover = 0
	leadEdgeTable.launch(self_11, param_10, param_11, param_12, param_13)
end
leadEdgeTable.draw = draw

local function pose(self_12) --[[ Line: 436 ]]
	--[[
	Upvalues:
		[1] = Pose
	--]]
	return Pose.new(self_12.Yaw, self_12.Pitch, self_12.Roll, self_12.Thrust, self_12.Guard)
end
leadEdgeTable.pose = pose

local function knock(self_13, value_50: number, value_51: number, flag_2: number, flag_3: boolean) --[[ Line: 446 ]]
	--[[
	Upvalues:
		[1] = Clash
		[2] = leadEdgeTable
	--]]
	self_13.VX = 0
	self_13.VY = 0
	self_13.KnockX = value_50
	self_13.KnockY = value_51
	self_13.Boost = 0

	if self_13.Recover < flag_2 then
		self_13.Recover = flag_2
		self_13.RecoverTime = flag_2
	end

	if flag_3 then
		local value_52 = math.cos(self_13.Pitch)
		local value_53 = math.max(value_52, 0.3)
		value_52 = 1 / Clash.KnockDrag
		leadEdgeTable.setAim(self_13, self_13.Yaw + value_50 / value_53 * value_52, self_13.Pitch + value_51 * value_52)
	end

	self_13.Thrusting = false
end
leadEdgeTable.knock = knock

return leadEdgeTable
