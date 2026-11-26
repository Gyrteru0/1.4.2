-- [[ game.StarterPlayer.StarterPlayerScripts.Client.SwordController ]]
-- Decompiled with x2125.xyz
local CollectionService = game:GetService("CollectionService")
local Players = game:GetService("Players")
local ReplicatedStorage = game:GetService("ReplicatedStorage")
local RunService = game:GetService("RunService")
local UserInputService = game:GetService("UserInputService")
local Shared = ReplicatedStorage:WaitForChild("Shared")
local DojoLayout = require(Shared.DojoLayout)
local BladeClash = require(Shared.BladeClash)
local Fighting = require(Shared.Fighting)
local Body = require(Shared.Body)
local Geometry = require(Shared.Geometry)
local Pose = require(Shared.Pose)
local SwordConfig = require(Shared.SwordConfig)
local SwordSim = require(Shared.SwordSim)
local Weapons = require(Shared.Weapons)
local HipSwap = require(Shared.HipSwap)
local AimChart = require(script.Parent.AimChart)
local CameraLock = require(script.Parent.CameraLock)
local InputMode = require(script.Parent.InputMode)
local Gamepad = require(script.Parent.Gamepad)
local Keybinds = require(script.Parent.Keybinds)
local RemotePoses = require(script.Parent.RemotePoses)
local HitGuess = require(script.Parent.HitGuess)
local UIState = require(script.Parent.UIState)
local Steer = SwordConfig.Steer
local Sheath = SwordConfig.Sheath
local TouchAssist = SwordConfig.TouchAssist

local function now() --[[ Line: 293 ]]
	--[[
	Upvalues:
		[1] = UIState
	--]]
	return UIState.now()
end

local Clash = SwordConfig.Clash
local value = 1 / SwordConfig.Net.SendRate
local v_1 = math.rad(Sheath.SwipeAngle)
local flag = math.cos(v_1)
local localPlayer = Players.LocalPlayer
local canCalmDrawTable = {}
local swordSim = SwordSim.new()
local BendPitch = SwordSim.newDual()
local zero = Vector2.zero
local flag_2 = nil
local position = nil
local Health = nil
local Pose_2 = nil
local amount = 0
local flag_3 = false
local flag_4 = false
local flag_5 = false
local zero_2 = Vector2.zero
local flag_6 = nil
local amount_2 = 0
local entry = {}
local flag_7 = false
local entryTable = { Vector3.new(0, 0, 0), Vector3.new(0, 0, 0) }
local entryState = { Vector3.new(0, 0, 0), Vector3.new(0, 0, 0) }
local value_2 = (-1 / 0)
local BladeBase = nil
local flag_8 = nil
local v_u_2 = nil
local BladeBase_2 = nil
local value_3 = nil
local collection = {}
local X = Vector3.new(0, 0, 0)
local amount_3 = 0
local flag_9 = true
local flag_10 = true
local flag_11 = false
local v_u_3 = Vector2.zero
local v_u_4 = Vector2.zero
local text = "Side"
local v_u_5 = false
local flag_12 = false
local amount_4 = 0
local value_4 = nil
local flag_13 = nil
local Phase = nil
local flag_14 = false
local param = false
local amount_5 = 0
local flag_15 = false
local collectionTable = {}
local amount_6 = 0
local amount_7 = 0
local amount_8 = 0
local zero_3 = Vector2.zero
local StartTable = nil
local flag_16 = 0
local state_table = nil
local PhaseTable = nil
local v_u_6 = 0
local RecoverTime = Sheath.RecoverTime
local value_5 = nil
local amount_9 = 1
local value_6 = 1
local amount_10 = 0
local value_7 = 0
local zero_4 = Vector2.zero
local flag_17 = false
local flagTable = {}
local text_2 = "Both"
local flag_18 = false
local zero_5 = nil
local amount_11 = (-1 / 0)
local entryData = nil
local value_8 = nil
local flag_19 = nil
local capturedVar_u_7 = nil
local flag_20 = false
local HipSwap_2 = nil
local HandSwap = nil
local stateTableTable = nil
local stateTableState = nil
local flagState = {}
local amount_12 = 0
local amount_13 = nil
local flag_21 = false
local amount_14 = (-1 / 0)

local function alive() --[[ Line: 429 ]]
	--[[
	Upvalues:
		[1] = flag_2
		[2] = position
		[3] = Health
	--]]
	local flag_22

	if flag_2 == nil or (position == nil or Health == nil) then
		flag_22 = false
	else
		flag_22 = Health.Health > 0
	end

	return flag_22
end

local function swingScale() --[[ Line: 433 ]]
	--[[
	Upvalues:
		[1] = flag_2
	--]]
	local v_8 = flag_2

	if v_8 then
		v_8 = flag_2:GetAttribute("SwingScale")
	end

	return type(v_8) ~= "number" and 1 or v_8
end

local function isStaggered() --[[ Line: 438 ]]
	--[[
	Upvalues:
		[1] = flag_2
	--]]
	local v_9 = flag_2

	if v_9 then
		v_9 = flag_2:GetAttribute("StaggerUntil")
	end

	local flag_23

	if type(v_9) == "number" then
		flag_23 = workspace:GetServerTimeNow() < v_9
	else
		flag_23 = false
	end

	return flag_23
end
canCalmDrawTable.isStaggered = isStaggered

local function lone() --[[ Line: 452 ]]
	--[[
	Upvalues:
		[1] = flag_18
	--]]
	return flag_18
end

local function oneHandStyle() --[[ Line: 462 ]]
	--[[
	Upvalues:
		[1] = flag_2
		[2] = Body
	--]]
	local flag_24

	if flag_2 == nil then
		flag_24 = false
	else
		flag_24 = Body.isOneHandStyle(flag_2)
	end

	return flag_24
end

local function isDual() --[[ Line: 469 ]]
	--[[
	Upvalues:
		[1] = flag_2
		[2] = flag_18
	--]]
	local flag_25

	if flag_2 == nil or flag_2:GetAttribute("DrawStyle") ~= "Dual" then
		flag_25 = false
	else
		flag_25 = not flag_18
	end

	return flag_25
end

local function isIai() --[[ Line: 475 ]]
	--[[
	Upvalues:
		[1] = flag_2
		[2] = flag_18
	--]]
	local flag_26

	if flag_2 == nil or flag_2:GetAttribute("DrawStyle") ~= "Iai" then
		flag_26 = false
	else
		flag_26 = not flag_18
	end

	return flag_26
end

local function mirroredNow() --[[ Line: 481 ]]
	--[[
	Upvalues:
		[1] = value_8
		[2] = flag_20
		[3] = HipSwap
		[4] = flag_2
	--]]
	if value_8 then
		return flag_20
	else
		return HipSwap.mirrored(flag_2)
	end
end

local function swapBusy() --[[ Line: 491 ]]
	--[[
	Upvalues:
		[1] = value_8
		[2] = flag_19
	--]]
	return value_8 ~= nil and true or flag_19 ~= nil
end

local function ownTerms(X_2: vector) --[[ Line: 497 ]]
	--[[
	Upvalues:
		[1] = value_8
		[2] = flag_20
		[3] = HipSwap
		[4] = flag_2
	--]]
	if value_8 then
		local flag_27 = flag_20
	else
		local flag_27 = HipSwap.mirrored(flag_2)
	end

	if not flag_27 then
		return X_2
	end

	local flag_27 = -X_2.X
	return Vector3.new(flag_27, X_2.Y, X_2.Z)
end

local function simHands() --[[ Line: 504 ]]
	--[[
	Upvalues:
		[1] = value_8
		[2] = flag_20
		[3] = HipSwap
		[4] = flag_2
		[5] = Body
		[6] = text_2
	--]]
	local flag_28

	if value_8 then
		flag_28 = flag_20
	else
		flag_28 = HipSwap.mirrored(flag_2)
	end

	if flag_28 then
		return Body.mirrorHands(text_2)
	else
		return text_2
	end
end

local function seatNow() --[[ Line: 511 ]]
	--[[
	Upvalues:
		[1] = CameraLock
		[2] = value_8
		[3] = flag_20
		[4] = HipSwap
		[5] = flag_2
	--]]
	local Distance = CameraLock.seat()
	local flag_29

	if value_8 then
		flag_29 = flag_20
	else
		flag_29 = HipSwap.mirrored(flag_2)
	end

	return flag_29 and {
		["Health"] = nil,
		["alive"] = nil,
		["SwingScale"] = nil,
		["GetAttribute"] = nil,
		["Distance"] = Distance.Distance,
		["Height"] = Distance.Height,
		["Side"] = -Distance.Side,
		["LookAt"] = Distance.LookAt
	} or Distance
end

local function swapShareNow() --[[ Line: 521 ]]
	--[[
	Upvalues:
		[1] = value_8
		[2] = UIState
		[3] = HipSwap
		[4] = flag_2
	--]]
	if value_8 == nil then
		return 0
	end

	local v_10 = (UIState.now() - value_8) / HipSwap.timeFor(flag_2)
	return math.clamp(v_10, 0.001, 1)
end

local function sheatheSpeed() --[[ Line: 531 ]]
	--[[
	Upvalues:
		[1] = flag_2
		[2] = flag_18
		[3] = SwordConfig
	--]]
	local flag_30

	if flag_2 == nil or flag_2:GetAttribute("DrawStyle") ~= "Iai" then
		flag_30 = false
	else
		flag_30 = not flag_18
	end

	return not flag_30 and 1 or SwordConfig.Iai.SheatheSpeed
end

local function drawSpeed() --[[ Line: 538 ]]
	--[[
	Upvalues:
		[1] = flag_2
		[2] = flag_18
		[3] = SwordConfig
	--]]
	local flag_31

	if flag_2 == nil or flag_2:GetAttribute("DrawStyle") ~= "Iai" then
		flag_31 = false
	else
		flag_31 = not flag_18
	end

	return not flag_31 and 1 or SwordConfig.Iai.DrawSpeed
end

local function newSim() --[[ Line: 544 ]]
	--[[
	Upvalues:
		[1] = flag_2
		[2] = flag_18
		[3] = SwordSim
	--]]
	local flag_32

	if flag_2 == nil or flag_2:GetAttribute("DrawStyle") ~= "Dual" then
		flag_32 = false
	else
		flag_32 = not flag_18
	end

	if flag_32 then
		return SwordSim.newDual()
	else
		return SwordSim.new()
	end
end

local function idleAim() --[[ Line: 550 ]]
	--[[
	Upvalues:
		[1] = flag_3
		[2] = Steer
		[3] = flag_2
		[4] = flag_18
		[5] = SwordConfig
	--]]
	local v_11

	if flag_3 then
		v_11 = Steer.RestPitch
	else
		v_11 = Steer.RelaxedPitch
	end

	local v_12

	if flag_2 == nil or flag_2:GetAttribute("DrawStyle") ~= "Dual" then
		v_12 = false
	else
		v_12 = not flag_18
	end

	if v_12 then
		return SwordConfig.Dual.Apart / 2, v_11
	end

	if flag_3 then
		v_12 = Steer.RestYaw
	else
		v_12 = Steer.RelaxedYaw
	end

	return v_12, v_11
end

local function withSecond(Sheathed) --[[ Line: 559 ]]
	--[[
	Upvalues:
		[1] = flag_2
		[2] = flag_18
		[3] = BendPitch
	--]]
	local flag_33

	if flag_2 == nil or flag_2:GetAttribute("DrawStyle") ~= "Dual" then
		flag_33 = false
	else
		flag_33 = not flag_18
	end

	if flag_33 then
		Sheathed.Dual = true
		Sheathed.Yaw2 = BendPitch.Yaw
		Sheathed.Pitch2 = BendPitch.Pitch
		Sheathed.Roll2 = BendPitch.Roll

		if not (Sheathed.Sheathed or Sheathed.Cutting) then
			Sheathed.BendYaw2 = BendPitch.BendYaw
			Sheathed.BendPitch2 = BendPitch.BendPitch
		end
	end

	return Sheathed
end

local function ownPose() --[[ Line: 571 ]]
	--[[
	Upvalues:
		[1] = value_8
		[2] = Pose
		[3] = v_u_4
		[4] = UIState
		[5] = HipSwap
		[6] = flag_2
		[7] = flag_9
		[8] = flag_10
		[9] = value_5
		[10] = flag_16
		[11] = value_6
		[12] = Phase
		[13] = flag_18
		[14] = BendPitch
		[15] = PhaseTable
		[16] = SwordSim
		[17] = swordSim
		[18] = amount_12
		[19] = stateTableState
		[20] = amount_10
	--]]
	local flag_34, flag_35

	if value_8 then
		flag_34 = Pose.sheathed(true, v_u_4.X, v_u_4.Y, 0, 1)

		if value_8 == nil then
			flag_35 = 0
		else
			local Sheathed_2 = (UIState.now() - value_8) / HipSwap.timeFor(flag_2)
			flag_35 = math.clamp(Sheathed_2, 0.001, 1)
		end

		flag_34.Swap = flag_35
		return flag_34
	end

	local Quick

	if flag_9 then
		flag_35 = flag_10

		if flag_35 then
			flag_35 = value_5 == nil
		end

		local Sheathed_2 = Pose.sheathed(flag_35, v_u_4.X, v_u_4.Y, flag_16, value_6)
		Sheathed_2.Peek = Phase ~= nil

		if flag_2 == nil or flag_2:GetAttribute("DrawStyle") ~= "Dual" then
			flag_35 = false
		else
			flag_35 = not flag_18
		end

		if flag_35 then
			Sheathed_2.Dual = true
			Sheathed_2.Yaw2 = BendPitch.Yaw
			Sheathed_2.Pitch2 = BendPitch.Pitch
			Sheathed_2.Roll2 = BendPitch.Roll

			if not (Sheathed_2.Sheathed or Sheathed_2.Cutting) then
				Sheathed_2.BendYaw2 = BendPitch.BendYaw
				Sheathed_2.BendPitch2 = BendPitch.BendPitch
			end
		end

		return Sheathed_2
	end

	if PhaseTable then
		local Sheathed_2 = Pose.cutting(PhaseTable.Hand.X, PhaseTable.Hand.Y, PhaseTable.Arc)

		if flag_2 == nil or flag_2:GetAttribute("DrawStyle") ~= "Dual" then
			flag_34 = false
		else
			flag_34 = not flag_18
		end

		if flag_34 then
			Sheathed_2.Dual = true
			Sheathed_2.Yaw2 = BendPitch.Yaw
			Sheathed_2.Pitch2 = BendPitch.Pitch
			Sheathed_2.Roll2 = BendPitch.Roll

			if not (Sheathed_2.Sheathed or Sheathed_2.Cutting) then
				Sheathed_2.BendYaw2 = BendPitch.BendYaw
				Sheathed_2.BendPitch2 = BendPitch.BendPitch
			end
		end

		return Sheathed_2
	end

	local Sheathed_2 = SwordSim.pose(swordSim)
	Sheathed_2.Wipe = amount_12

	if amount_12 > 0 and stateTableState ~= nil then
		Quick = stateTableState.Quick
	else
		Quick = false
	end

	Sheathed_2.WipeBoth = Quick

	if stateTableState == nil then
		Quick = false
	else
		Quick = amount_12 <= 0
	end

	Sheathed_2.WipeRaise = Quick

	if amount_12 <= 0 or stateTableState ~= nil and (stateTableState.Iai == true or stateTableState.Lone == true) then
		Quick = UIState.now() < amount_10
	else
		Quick = false
	end

	Sheathed_2.OneHand = Quick

	if flag_2 == nil or flag_2:GetAttribute("DrawStyle") ~= "Dual" then
		Quick = false
	else
		Quick = not flag_18
	end

	if Quick then
		Sheathed_2.Dual = true
		Sheathed_2.Yaw2 = BendPitch.Yaw
		Sheathed_2.Pitch2 = BendPitch.Pitch
		Sheathed_2.Roll2 = BendPitch.Roll

		if not (Sheathed_2.Sheathed or Sheathed_2.Cutting) then
			Sheathed_2.BendYaw2 = BendPitch.BendYaw
			Sheathed_2.BendPitch2 = BendPitch.BendPitch
		end
	end

	return Sheathed_2
end

local function getPose() --[[ Line: 597 ]]
	--[[
	Upvalues:
		[1] = ownPose
		[2] = value_8
		[3] = flag_20
		[4] = HipSwap
		[5] = flag_2
	--]]
	local Dual = ownPose()
	local flag_36

	if value_8 then
		flag_36 = flag_20
	else
		flag_36 = HipSwap.mirrored(flag_2)
	end

	if flag_36 then
		flag_36 = not Dual.Dual
	end

	Dual.Mirror = flag_36
	return Dual
end
canCalmDrawTable.getPose = getPose

local function driftFrom() --[[ Line: 605 ]]
	--[[
	Upvalues:
		[1] = Pose
		[2] = swordSim
		[3] = zero
		[4] = BendPitch
	--]]
	local value_9, value_122 = Pose.dualAim(swordSim.AimYaw, swordSim.AimPitch)
	local vector2 = Vector2.new(BendPitch.AimYaw - value_9, BendPitch.AimPitch - value_122)
end

local function pointSecond(param_2: number, param_3: number) --[[ Line: 612 ]]
	--[[
	Upvalues:
		[1] = SwordSim
		[2] = BendPitch
		[3] = Pose
		[4] = swordSim
		[5] = zero
	--]]
	SwordSim.place(BendPitch, param_2, param_3)
	SwordSim.setAim(BendPitch, param_2, param_3)
	local BendPitch_2 = BendPitch
	BendPitch.VX = 0
	BendPitch_2.VY = 0
	local value_10
	value_10, BendPitch_2 = Pose.dualAim(swordSim.AimYaw, swordSim.AimPitch)
	local vector2_2 = Vector2.new(BendPitch.AimYaw - value_10, BendPitch.AimPitch - BendPitch_2)
end

local function heights() --[[ Line: 624 ]]
	--[[
	Upvalues:
		[1] = swordSim
	--]]
	local v_14 = math.max(swordSim.PitchMin, -0.9599310885968813)
	return v_14, math.min(swordSim.PitchMax, 1.2217304763960306)
end

local function cursorTo(param_4: number, param_5: number) --[[ Line: 629 ]]
	--[[
	Upvalues:
		[1] = swordSim
		[2] = zero_4
	--]]
	local v_15 = math.max(swordSim.PitchMin, -0.9599310885968813)
	local v_16 = math.min(swordSim.PitchMax, 1.2217304763960306)
	local vector2_3 = Vector2.new(math.clamp(param_4, swordSim.YawMin, swordSim.YawMax), (math.clamp(param_5, v_15, v_16)))
end

local function smoothShare(param_6: number) --[[ Line: 730 ]]
	local value_11 = math.clamp(param_6, 0, 1)
	return value_11 * value_11 * (3 - value_11 * 2)
end

local entry_2 = {}

local function middlePace(param_7, value_12: number, value_13: number) --[[ Line: 741 ]]
	--[[
	Upvalues:
		[1] = entry_2
		[2] = AimChart
		[3] = Steer
	--]]
	local North = entry_2[param_7]

	if North == nil then
		local North_2, East = AimChart.rates(param_7, Steer.RestYaw, Steer.RestPitch)
		local stateTableData = {
			["alive"] = nil,
			["SwingScale"] = nil,
			["East"] = North_2,
			["North"] = East
		}
		entry_2[param_7] = stateTableData
	end

	local East = North.East
	local North_2 = North.North
	local value_14 = East.X * North_2.Y - East.Y * North_2.X

	if math.abs(value_14) < 1e-9 then
		return 1
	end

	local value_15 = (value_12 * North_2.Y - value_13 * North_2.X) / value_14
	local value_16 = (East.X * value_13 - East.Y * value_12) / value_14
	local v_17 = value_15 * value_15 + value_16 * value_16
	value_14 = math.sqrt(v_17)
	return AimChart.pace(param_7, Steer.RestYaw, Steer.RestPitch, value_15 / value_14, value_16 / value_14, 0.3)
end

local function chartShift() --[[ Line: 761 ]]
	--[[
	Upvalues:
		[1] = flag_2
		[2] = flag_18
		[3] = SwordConfig
	--]]
	local flag_37

	if flag_2 == nil or flag_2:GetAttribute("DrawStyle") ~= "Dual" then
		flag_37 = false
	else
		flag_37 = not flag_18
	end

	return not flag_37 and 0 or SwordConfig.Dual.Apart / 2
end

local function steered(value_17: number, value_18: number, value_19: number, value_20: number) --[[ Line: 767 ]]
	--[[
	Upvalues:
		[1] = AimChart
		[2] = seatNow
		[3] = flag_2
		[4] = flag_18
		[5] = SwordConfig
		[6] = swordSim
		[7] = middlePace
		[8] = Steer
	--]]
	local value_21 = value_19 * value_19 + value_20 * value_20
	local value_22 = math.sqrt(value_21)

	if value_22 < 1e-6 then
		return value_17, value_18
	end

	value_21 = AimChart.forSeat((seatNow()))

	if flag_2 == nil or flag_2:GetAttribute("DrawStyle") ~= "Dual" then
		local flag_38 = false
	else
		local flag_38 = not flag_18
	end

	local value_23 = not flag_38 and 0 or SwordConfig.Dual.Apart / 2
	local flag_38 = value_19 / value_22
	local value_24 = value_20 / value_22
	local value_25 = value_17 - value_23
	local v_18 = swordSim.YawMin - value_23
	local v_19 = swordSim.YawMax - value_23
	local value_26 = math.max(swordSim.PitchMin, -0.9599310885968813)
	local value_27 = math.min(swordSim.PitchMax, 1.2217304763960306)
	local value_28 = middlePace(value_21, flag_38, value_24)
	local X_4

	while value_22 > 1e-6 do
		local value_29 = value_18 > 0 and 1 or -1
		local value_30

		if value_23 == 0 then
			local X_3 = (value_18 * value_29 - 0.6981317007977318) / 0.5235987755982988
			value_30 = math.clamp(X_3, 0, 1)
			X_3 = value_30 * value_30 * (3 - value_30 * 2)
		else
			local X_3 = 0
		end

		if X_3 > 0 then
			value_30 = -math.sin(value_18) * math.sin(value_25)
			X_4 = math.cos(value_25)
			local flag_39 = math.atan2(value_30, X_4) / 1.4835298641951802
			X_4 = math.tanh(flag_39) * 1.4835298641951802 * X_3
			flag_39 = math.atan2(value_24, flag_38)
			local X_3 = math.abs(flag_39) - (math.pi / 2)
			flag_39 = X_4 * (math.abs(X_3) / (math.pi / 2))
			X_4 = math.cos(flag_39)
			X_3 = math.sin(flag_39)
			flag_39 = flag_38 * X_4 - value_24 * X_3
			value_30 = flag_38 * X_3 + value_24 * X_4
		else
			value_30 = value_24
			local flag_39 = flag_38
		end

		local X_3
		X_3, X_4 = AimChart.rates(value_21, value_25, value_18)
		local value_31 = (AimChart.facing(value_21, value_25, value_18) - 0.15) / 0.30000000000000004
		local value_32 = math.clamp(value_31, 0, 1)
		value_31 = value_32 * value_32 * (3 - value_32 * 2)
		value_32 = (value_18 * value_29 - 0.4363323129985824) / 0.5235987755982989
		local value_33 = math.clamp(value_32, 0, 1)
		value_32 = value_31 * (1 - value_33 * value_33 * (3 - value_33 * 2))

		if value_32 > 0 then
			value_31 = X_3.X * X_4.Y - X_3.Y * X_4.X

			if math.abs(value_31) > 1e-9 then
				value_33 = (flag_38 * X_4.Y - value_24 * X_4.X) / value_31
				X_4 = (X_3.X * value_24 - X_3.Y * flag_38) / value_31
				value_31 = math.atan2(value_30, flag_39)
				X_3 = (math.atan2(X_4, value_33) - value_31 + math.pi) % (math.pi * 2) - math.pi
				X_4 = X_3 * value_32
				value_32 = (math.cos(X_3) + 0.5) / 0.5
				X_3 = math.clamp(value_32, 0, 1)
				value_32 = value_31 + X_4 * (X_3 * X_3 * (3 - X_3 * 2))
				local flag_39 = math.cos(value_32)
				value_30 = math.sin(value_32)
			end
		end

		if value_27 - 1e-9 <= value_18 and value_24 > 0 then
			local flag_40 = true
		elseif value_18 <= value_26 + 1e-9 then
			local v_20 = value_24 < 0
		else
			local flag_41 = false
		end

		if value_32 then
			local flag_39 = flag_38
			value_30 = 0
		elseif value_27 - 1e-9 <= value_18 and value_30 > 0 or value_18 <= value_26 + 1e-9 and value_30 < 0 then
			if flag_39 == 0 then
				value_31 = math.sign(flag_38)
			else
				value_31 = math.sign(flag_39)
			end

			X_4 = flag_39 * flag_39 + value_30 * value_30
			local flag_39 = value_31 * math.sqrt(X_4)
			value_30 = 0
		end

		local flag_42 = flag_39 > 0 and v_19 <= value_25 and 0 or (flag_39 < 0 and value_25 <= v_18 and 0 or flag_39)
		local flag_39 = flag_42 * flag_42 + value_30 * value_30
		X_4 = math.sqrt(flag_39)

		if X_4 > 1e-6 then
			flag_39 = AimChart.pace(value_21, value_25, value_18, flag_42 / X_4, value_30 / X_4, 0.3)
			X_4 = value_28 / math.max(flag_39, 1e-9)
			flag_39 = math.clamp(X_4, 0.35, 2)
		else
			flag_39 = 1
		end

		X_4 = math.cos(value_18)
		X_3 = math.max(X_4, 0.15) * 0.02 / flag_39
		X_4 = math.min(value_22, X_3)
		value_22 = value_22 - X_4

		if value_32 then
			local value_34 = value_34 + X_4 * math.abs(value_24)
		end

		value_32 = X_4 * flag_39
		flag_39 = flag_42 * value_32
		local value_35 = math.cos(value_18)
		X_4 = value_25 + flag_39 / math.max(value_35, 0.05)
		value_35 = value_18 + value_30 * value_32
		value_18 = math.clamp(value_35, value_26, value_27)
		value_25 = math.clamp(X_4, v_18, v_19)
	end

	if 0 > 0 and value_23 == 0 then
		X_4 = math.cos(value_18)
		value_27 = math.max(X_4, 0.05)
		X_4 = value_25 - Steer.EdgeCentre
		value_26 = AimChart.pace(value_21, value_25, value_18, 1, 0, 0.3)
		local value_36 = value_34 * Steer.EdgeLock
		local value_34 = middlePace(value_21, 0, value_24 > 0 and 1 or -1) / math.max(value_26, 1e-9)
		value_26 = value_36 * math.clamp(value_34, 0.35, 2)
		value_36 = math.sign(X_4)
		value_24 = math.abs(X_4) - value_26 / value_27
		value_25 = Steer.EdgeCentre + value_36 * math.max(value_24, 0)
	end

	return value_25 + value_23, value_18
end

local function moveCursor(param_8: number, param_9: number) --[[ Line: 857 ]]
	--[[
	Upvalues:
		[1] = zero_4
		[2] = steered
		[3] = swordSim
		[4] = Body
		[5] = SwordSim
		[6] = BendPitch
	--]]
	local X_5 = zero_4
	local v_21, v_22 = steered(zero_4.X, zero_4.Y, param_8, param_9)
	local v_23 = math.max(swordSim.PitchMin, -0.9599310885968813)
	local v_24 = math.min(swordSim.PitchMax, 1.2217304763960306)
	local vector2_4 = Vector2.new(math.clamp(v_21, swordSim.YawMin, swordSim.YawMax), (math.clamp(v_22, v_23, v_24)))
	local v_25 = Body.bladeDirection(X_5.X, X_5.Y):Angle(Body.bladeDirection(vector2_4.X, vector2_4.Y))
	SwordSim.steered(swordSim, v_25)
	SwordSim.steered(BendPitch, v_25)
end

local function padSteer(value_37: number) --[[ Line: 874 ]]
	--[[
	Upvalues:
		[1] = UIState
		[2] = InputMode
		[3] = zero_2
		[4] = swordSim
		[5] = zero_4
		[6] = Body
		[7] = SwordSim
		[8] = BendPitch
		[9] = Gamepad
		[10] = value_8
		[11] = flag_20
		[12] = HipSwap
		[13] = flag_2
		[14] = Steer
		[15] = moveCursor
	--]]
	local v_26, v_27

	if UIState.PadDirect and InputMode.isGamepad() then
		local X_6 = zero_2.X
		local Y = zero_2.Y
		local amount_15 = X_6 * X_6 + Y * Y
		local value_38 = math.sqrt(amount_15)

		if value_38 < 0.12 then
			amount_15 = 0
			local amount_16 = 0
		else
			local v_28 = math.abs(X_6)
			v_26 = math.abs(Y)
			v_27 = math.max(v_28, v_26)
			v_26 = math.min(value_38, 1) / v_27
			v_27 = X_6 * v_26
			amount_15 = math.clamp(v_27, -1, 1)
			v_27 = Y * v_26
			local amount_16 = math.clamp(v_27, -1, 1)
		end

		v_26 = math.max(swordSim.PitchMin, -0.9599310885968813)
		v_27 = swordSim.PitchMax
		local value_39 = math.min(v_27, 1.2217304763960306)

		if amount_15 >= 0 then
			local v_29 = amount_15 * math.abs(swordSim.YawMax)
		else
			local v_30 = amount_15 * math.abs(swordSim.YawMin)
		end

		if amount_16 >= 0 then
			local v_31 = amount_16 * math.abs(value_39)
		else
			local v_32 = amount_16 * math.abs(v_26)
		end

		v_26 = -30 * UIState.Settings.PadBladeSensitivity * value_37
		local amount_16 = 1 - math.exp(v_26)
		v_26 = zero_4
		value_39 = zero_4.X + (X_6 - zero_4.X) * amount_16
		local v_33 = zero_4.Y + (v_27 - zero_4.Y) * amount_16
		amount_16 = math.max(swordSim.PitchMin, -0.9599310885968813)
		amount_15 = math.min(swordSim.PitchMax, 1.2217304763960306)
		local vector2_5 = Vector2.new(math.clamp(value_39, swordSim.YawMin, swordSim.YawMax), (math.clamp(v_33, amount_16, amount_15)))
		local v_34 = Body.bladeDirection(v_26.X, v_26.Y):Angle(Body.bladeDirection(vector2_5.X, vector2_5.Y))
		SwordSim.steered(swordSim, v_34)
		SwordSim.steered(BendPitch, v_34)
	else
		v_27 = Gamepad.push()

		if value_8 then
			v_26 = flag_20
		else
			v_26 = HipSwap.mirrored(flag_2)
		end

		if v_26 then
			v_27 = Vector2.new(-v_27.X, v_27.Y)
		end

		if v_27 ~= Vector2.zero then
			v_26 = Steer.GamepadSpeed * UIState.Settings.PadBladeSensitivity * value_37
			moveCursor(v_27.X * v_26 * Steer.SideSpeed, v_27.Y * v_26 * Steer.UpSpeed)
		end
	end
end

local function aimDot() --[[ Line: 909 ]]
	--[[
	Upvalues:
		[1] = flag_2
		[2] = flag_18
		[3] = SwordConfig
		[4] = AimChart
		[5] = seatNow
		[6] = zero_4
		[7] = value_8
		[8] = flag_20
		[9] = HipSwap
	--]]
	if flag_2 == nil or flag_2:GetAttribute("DrawStyle") ~= "Dual" then
		local X_7 = false
	else
		local X_7 = not flag_18
	end

	local flag_43 = not X_7 and 0 or SwordConfig.Dual.Apart / 2
	local X_7 = AimChart.drawPoint(AimChart.forSeat((seatNow())), zero_4.X - flag_43, zero_4.Y)

	if value_8 then
		flag_43 = flag_20
	else
		flag_43 = HipSwap.mirrored(flag_2)
	end

	if not flag_43 then
		return X_7
	end

	local v_35 = -X_7.X
	return Vector3.new(v_35, X_7.Y, X_7.Z)
end
canCalmDrawTable.aimDot = aimDot

local function cursorShape() --[[ Line: 919 ]]
	--[[
	Upvalues:
		[1] = flag_2
		[2] = flag_18
		[3] = SwordConfig
		[4] = swordSim
		[5] = AimChart
		[6] = seatNow
		[7] = zero_4
		[8] = flag_9
	--]]
	if flag_2 == nil or flag_2:GetAttribute("DrawStyle") ~= "Dual" then
		local flag_44 = false
	else
		local flag_44 = not flag_18
	end

	local value_40 = not flag_44 and 0 or SwordConfig.Dual.Apart / 2
	local v_36 = math.max(swordSim.PitchMin, -0.9599310885968813)
	local v_37 = math.min(swordSim.PitchMax, 1.2217304763960306)
	return {
		["isOneHandStyle"] = nil,
		["oneHandStyle"] = nil,
		["DrawStyle"] = nil,
		["Dual"] = nil,
		["GetAttribute"] = nil,
		["workspace"] = nil,
		["isDual"] = nil,
		["Iai"] = nil,
		["isIai"] = nil,
		["Chart"] = AimChart.forSeat((seatNow())),
		["Shift"] = value_40,
		["YawMin"] = swordSim.YawMin - value_40,
		["YawMax"] = swordSim.YawMax - value_40,
		["PitchMin"] = v_36,
		["PitchMax"] = v_37,
		["Yaw"] = zero_4.X - value_40,
		["Pitch"] = zero_4.Y,
		["Out"] = not flag_9
	}
end
canCalmDrawTable.cursorShape = cursorShape

local function cursorPaths(self, value_41: number, param_10: number) --[[ Line: 940 ]]
	--[[
	Upvalues:
		[1] = AimChart
		[2] = seatNow
		[3] = flag_2
		[4] = flag_18
		[5] = SwordConfig
		[6] = Steer
		[7] = UIState
		[8] = swordSim
		[9] = zero_4
		[10] = steered
	--]]
	local v_38 = AimChart.forSeat((seatNow()))

	if flag_2 == nil or flag_2:GetAttribute("DrawStyle") ~= "Dual" then
		local X_8 = false
	else
		local X_8 = not flag_18
	end

	local value_42 = not X_8 and 0 or SwordConfig.Dual.Apart / 2
	local X_8 = Steer.MouseSensitivity * UIState.mouseScale()
	local v_39 = math.max(swordSim.PitchMin, -0.9599310885968813)
	local v_40 = math.min(swordSim.PitchMax, 1.2217304763960306)
	local v_41 = {}

	for index, collection_2 in self do
		local v_42 = { AimChart.drawPoint(v_38, zero_4.X - value_42, zero_4.Y) }

		for index_2 = 1, param_10 do
			local v_43, v_44 = steered(v_2, v_3, collection_2.X * value_41 * X_8.X * Steer.SideSpeed, collection_2.Y * value_41 * X_8.Y * Steer.UpSpeed)
			local value_43 = math.clamp(v_43, swordSim.YawMin, swordSim.YawMax)
			local v_45 = math.clamp(v_44, v_39, v_40)
			local v_46 = value_43 - value_42
			table.insert(v_42, AimChart.drawPoint(v_38, v_46, v_45))
		end

		table.insert(v_41, v_42)
	end

	return v_41
end
canCalmDrawTable.cursorPaths = cursorPaths

local function sheathState() --[[ Line: 961 ]]
	--[[
	Upvalues:
		[1] = flag_9
		[2] = flag_10
		[3] = StartTable
		[4] = value_5
		[5] = zero_5
		[6] = value_8
		[7] = flag_19
		[8] = text
		[9] = v_u_5
	--]]
	local flag_45 = flag_10

	if flag_45 then
		if StartTable == nil and (value_5 == nil and zero_5 == nil) then
			local v_47 = value_8 ~= nil and true or flag_19 ~= nil
			flag_45 = not v_47
		else
			flag_45 = false
		end
	end

	return flag_9, flag_45, text, v_u_5
end
canCalmDrawTable.sheathState = sheathState

local function shedding() --[[ Line: 967 ]]
	--[[
	Upvalues:
		[1] = zero_5
	--]]
	return zero_5 ~= nil
end
canCalmDrawTable.shedding = shedding

local function speed() --[[ Line: 971 ]]
	--[[
	Upvalues:
		[1] = SwordSim
		[2] = swordSim
	--]]
	return SwordSim.speed(swordSim)
end
canCalmDrawTable.speed = speed

local function guessedWith(self_2: userdata?) --[[ Line: 979 ]]
	--[[
	Upvalues:
		[1] = entry
	--]]
	return self_2 and (entry[self_2] or (-1 / 0)) or (-1 / 0)
end
canCalmDrawTable.guessedWith = guessedWith

local function onPredictedClash(self_3: (...any) -> ...any) --[[ Line: 984 ]]
	--[[
	Upvalues:
		[1] = collection
	--]]
	table.insert(collection, self_3)
end
canCalmDrawTable.onPredictedClash = onPredictedClash

local function sendPose() --[[ Line: 988 ]]
	--[[
	Upvalues:
		[1] = position
		[2] = Pose_2
		[3] = canCalmDrawTable
		[4] = Pose
		[5] = RemotePoses
		[6] = CameraLock
	--]]
	if Pose_2 ~= nil and position ~= nil then
		local position_2 = position_3.Position
		local LookVector = position_3.CFrame.LookVector
		local position_3 = -LookVector.X
		local v_48 = -LookVector.Z
		local v_49 = math.atan2(position_3, v_48)
		v_48 = canCalmDrawTable.getPose()
		local v_50, v_51, v_52, v_53
		position_3, v_50, v_51, v_52, v_53 = Pose.pack(v_48)
		local v_54, v_55, v_56 = Pose.packSecond(v_48)
		local v_57, v_58, v_59, v_60 = Pose.packBend(v_48)
		RemotePoses.setFocus(CameraLock.getTarget())
		Pose_2:FireServer(workspace:GetServerTimeNow(), position_2.X, position_2.Y, position_2.Z, v_49, position_3, v_50, v_51, v_52, v_53, RemotePoses.viewDelay(), v_54, v_55, v_56, v_57, v_58, v_59, v_60)
	end
end

local function sendNow() --[[ Line: 1008 ]]
	--[[
	Upvalues:
		[1] = sendPose
		[2] = amount
	--]]
	sendPose()
	amount = 0
end

local function sheathe(value_44: number?) --[[ Line: 1019 ]]
	--[[
	Upvalues:
		[1] = flag_9
		[2] = flag_10
		[3] = value_5
		[4] = UIState
		[5] = amount_9
		[6] = flag_2
		[7] = flag_18
		[8] = SwordConfig
		[9] = v_u_3
		[10] = text
		[11] = amount_13
		[12] = v_u_5
		[13] = StartTable
		[14] = flag_16
		[15] = state_table
		[16] = PhaseTable
		[17] = value_6
		[18] = amount_10
		[19] = stateTableState
		[20] = amount_12
		[21] = collectionTable
		[22] = amount_6
		[23] = Sheath
		[24] = swordSim
		[25] = BendPitch
		[26] = zero
		[27] = SwordSim
		[28] = flag_8
		[29] = v_u_2
		[30] = BladeBase_2
		[31] = value_3
		[32] = sendPose
		[33] = amount
	--]]
	if not flag_9 then
		flag_9 = true
		flag_10 = false
		value_5 = UIState.now()
		local swordSim_2

		if flag_2 == nil or flag_2:GetAttribute("DrawStyle") ~= "Iai" then
			swordSim_2 = false
		else
			swordSim_2 = not flag_18
		end

		amount_9 = (not swordSim_2 and 1 or SwordConfig.Iai.SheatheSpeed) * (value_44 or 1)

		if flag_2 == nil or flag_2:GetAttribute("DrawStyle") ~= "Iai" then
			swordSim_2 = false
		else
			swordSim_2 = not flag_18
		end

		if not swordSim_2 then
			v_u_3 = Vector2.zero
			text = "Side"
		end

		amount_13 = nil
		v_u_5 = false
		StartTable = nil
		flag_16 = 1
		state_table = nil
		PhaseTable = nil
		value_6 = 0
		amount_10 = 0
		stateTableState = nil
		amount_12 = 0
		table.clear(collectionTable)
		amount_6 = UIState.now() + (Sheath.BringTime + Sheath.AlignTime + Sheath.SlideInTime) / amount_9

		if flag_2 == nil or flag_2:GetAttribute("DrawStyle") ~= "Dual" then
			swordSim_2 = false
		else
			swordSim_2 = not flag_18
		end

		if swordSim_2 then
			swordSim_2 = SwordSim.newDual()
		else
			swordSim_2 = SwordSim.new()
		end

		local v_61 = SwordSim.newDual()
		swordSim = swordSim_2
		BendPitch = v_61
		zero = Vector2.zero
		flag_8 = nil
		v_u_2 = nil
		BladeBase_2 = nil
		value_3 = nil
		sendPose()
		amount = 0
	end
end

local function outsideRing() --[[ Line: 1052 ]]
	--[[
	Upvalues:
		[1] = position
		[2] = flag_2
		[3] = DojoLayout
		[4] = Fighting
	--]]
	if position == nil or (flag_2 == nil or DojoLayout.inDojo(position.Position)) then
		return false
	end

	local flag_46 = workspace:GetServerTimeNow()
	local v_62 = flag_2:GetAttribute("DuelHoldUntil")

	if type(v_62) == "number" and flag_46 < v_62 then
		return true
	end

	v_62 = flag_2:GetAttribute("DuelGuardUntil")
	return type(v_62) == "number" and flag_46 < v_62 and true or not Fighting.canFight(Fighting.of(flag_2))
end

local function swordWait_2() --[[ Line: 1077 ]]
	--[[
	Upvalues:
		[1] = position
		[2] = flag_2
		[3] = localPlayer
		[4] = DojoLayout
		[5] = Fighting
		[6] = amount_14
	--]]
	if position == nil or (flag_2 == nil or (localPlayer:GetAttribute("Peaceful") ~= true or DojoLayout.inDojo(position.Position))) then
		return 0
	end

	local Duel = Fighting.of(flag_2)
	local v_63 = Fighting.swordWait(localPlayer, Duel)

	if Duel.Duel == nil then
		Duel = amount_14 + Fighting.Peace.SwordAfter - workspace:GetServerTimeNow()
		v_63 = math.max(v_63, Duel)
	end

	return math.max(v_63, 0)
end

local function letGoNow() --[[ Line: 1092 ]]
	--[[
	Upvalues:
		[1] = value_8
		[2] = flag_19
		[3] = flag_13
		[4] = amount_13
		[5] = flag_12
		[6] = value_4
		[7] = Phase
		[8] = flag_16
		[9] = sendPose
		[10] = amount
		[11] = flag_9
		[12] = StartTable
		[13] = value_5
		[14] = flag_11
		[15] = sheathe
		[16] = flag_10
		[17] = v_u_5
	--]]
	if value_8 then
		return
	else
		flag_19 = nil
		flag_13 = nil
		amount_13 = nil
		flag_12 = false
		value_4 = nil

		if Phase then
			Phase = nil
			flag_16 = 0
			sendPose()
			amount = 0
		end

		if flag_9 and StartTable then
			StartTable = nil
			flag_16 = 0
			sendPose()
			amount = 0
		end

		if value_5 then
			flag_11 = true
			return
		elseif flag_9 then
			if flag_10 then
				flag_10 = false
				v_u_5 = false
				sendPose()
				amount = 0
			end
		else
			sheathe()
			flag_11 = true
		end
	end
end

local function lowered_2() --[[ Line: 1126 ]]
	--[[
	Upvalues:
		[1] = flag_18
		[2] = flag_9
		[3] = UIState
		[4] = outsideRing
		[5] = swordWait_2
	--]]
	local Forging = flag_18 and not flag_9

	if Forging then
		Forging = UIState.Forging or outsideRing() or swordWait_2() > 0
	end

	return Forging
end

local function lowered() --[[ Line: 1132 ]]
	--[[
	Upvalues:
		[1] = flag_18
		[2] = flag_9
		[3] = UIState
		[4] = outsideRing
		[5] = swordWait_2
	--]]
	local Forging_2 = flag_18 and not flag_9

	if Forging_2 then
		Forging_2 = UIState.Forging or outsideRing() or swordWait_2() > 0
	end

	return Forging_2
end
canCalmDrawTable.lowered = lowered

local function swordWait() --[[ Line: 1138 ]]
	--[[
	Upvalues:
		[1] = swordWait_2
	--]]
	return swordWait_2()
end
canCalmDrawTable.swordWait = swordWait

local function startDraw(param_11: number) --[[ Line: 1148 ]]
	--[[
	Upvalues:
		[1] = flag_9
		[2] = StartTable
		[3] = value_5
		[4] = Phase
		[5] = flag_2
		[6] = position
		[7] = Health
		[8] = outsideRing
		[9] = flag_18
		[10] = swordWait_2
		[11] = value_8
		[12] = flag_19
		[13] = UIState
		[14] = amount_7
		[15] = v_u_3
		[16] = v_u_4
		[17] = flag_13
		[18] = Body
		[19] = Weapons
		[20] = SwordConfig
		[21] = Sheath
		[22] = flag_16
		[23] = flag_17
		[24] = v_u_5
		[25] = collectionTable
		[26] = sendPose
		[27] = amount
	--]]
	if flag_9 and not (StartTable or (value_5 or Phase)) then
		local drawPlan

		if flag_2 == nil or (position == nil or Health == nil) then
			drawPlan = false
		else
			drawPlan = Health.Health > 0
		end

		if drawPlan and (not outsideRing() and (not flag_18 and swordWait_2() <= 0)) and (value_8 == nil and flag_19 == nil) then
			if UIState.now() < amount_7 then
				v_u_3 = v_u_4
				flag_13 = math.clamp(param_11, 0, 1)
			else
				drawPlan = Body.drawPlan
				local Y_2 = v_u_4.Y

				if flag_2 == nil or flag_2:GetAttribute("DrawStyle") ~= "Dual" then
					local SlideFast = false
				else
					local SlideFast = not flag_18
				end

				if flag_2 == nil or flag_2:GetAttribute("DrawStyle") ~= "Iai" then
					local flag_47 = false
				else
					local flag_47 = not flag_18
				end

				local QuietSlide = drawPlan(v_u_4.X, Y_2, SlideFast, flag_47)
				local flag_47 = math.clamp(param_11, 0, 1)
				local SlideFast = Weapons.slideOf(flag_2)

				if flag_2 == nil or flag_2:GetAttribute("DrawStyle") ~= "Iai" then
					local flag_48 = false
				else
					local v_64 = not flag_18
				end

				local value_45 = SlideFast * (not Y_2 and 1 or SwordConfig.Iai.DrawSpeed)

				if QuietSlide.Sweep then
					SlideFast = Body.twoStep(flag_2)
				else
					SlideFast = nil
				end

				local state_table_2 = {
					["DrawStyle"] = nil,
					["Dual"] = nil,
					["isDual"] = nil,
					["Iai"] = nil,
					["isIai"] = nil,
					["Plan"] = QuietSlide,
					["Start"] = UIState.now()
				}

				if SlideFast then
					local v_65 = SlideFast.SlideSlow + (SlideFast.SlideFast - SlideFast.SlideSlow) * flag_47
				else
					if QuietSlide.Name == "Front" then
						QuietSlide = Sheath.QuietSlide
					else
						QuietSlide = Sheath.SlideSlow + (Sheath.SlideFast - Sheath.SlideSlow) * flag_47
					end

					local v_66 = QuietSlide / value_45
				end

				state_table_2.Time = drawPlan
				state_table_2.Share = Sheath.DrawSpeedSlow + (Sheath.DrawSpeedFast - Sheath.DrawSpeedSlow) * flag_47
				state_table_2.Two = SlideFast
				StartTable = state_table_2
				local v_67 = SlideFast and 0.001 or 0
				flag_17 = v_u_5
				table.clear(collectionTable)
				sendPose()
				amount = 0
			end
		end
	end
end

local function arcShare(value_46: number) --[[ Line: 1180 ]]
	local value_47 = value_46 * 0.7
	local value_48 = math.pi * value_46
	return (value_47 + (1 - math.cos(value_48)) * 0.3 / math.pi) / 0.8909859317102744
end

local function pointAt(param_12: number, param_13: number) --[[ Line: 1184 ]]
	--[[
	Upvalues:
		[1] = SwordSim
		[2] = swordSim
	--]]
	SwordSim.place(swordSim, param_12, param_13)
	SwordSim.setAim(swordSim, param_12, param_13)
end

local function bladeAngles(X_9: vector) --[[ Line: 1190 ]]
	--[[
	Upvalues:
		[1] = swordSim
	--]]
	local v_68 = -X_9.Z
	local value_49 = math.atan2(X_9.X, v_68)

	if value_49 < swordSim.YawMin and value_49 + (math.pi * 2) <= swordSim.YawMax then
		value_49 = value_49 + (math.pi * 2)
	end

	local v_69 = math.clamp(value_49, swordSim.YawMin, swordSim.YawMax)
	local v_70 = math.clamp(X_9.Y, -1, 1)
	local v_71 = math.asin(v_70)
	return v_69, math.clamp(v_71, swordSim.PitchMin, swordSim.PitchMax)
end

local function leaveSwing() --[[ Line: 1199 ]]
	--[[
	Upvalues:
		[1] = PhaseTable
		[2] = Body
		[3] = Pose
		[4] = flag_2
		[5] = flag_18
		[6] = BendPitch
		[7] = Weapons
		[8] = swordSim
		[9] = SwordSim
		[10] = zero
	--]]
	if PhaseTable ~= nil then
		PhaseTable = nil
		local Dir = Pose.cutting(Hand.Hand.X, Hand.Hand.Y, Hand.Arc)

		if flag_2 == nil or flag_2:GetAttribute("DrawStyle") ~= "Dual" then
			local Hand = false
		else
			local Hand = not flag_18
		end

		if Hand then
			Dir.Dual = true
			Dir.Yaw2 = BendPitch.Yaw
			Dir.Pitch2 = BendPitch.Pitch
			Dir.Roll2 = BendPitch.Roll

			if not (Dir.Sheathed or Dir.Cutting) then
				Dir.BendYaw2 = BendPitch.BendYaw
				Dir.BendPitch2 = BendPitch.BendPitch
			end
		end

		local mirrored = Body.solve(Dir, "Both", Body.bladeLength(flag_2), Weapons.of(flag_2))
		Dir = mirrored.Dir
		local v_72 = -Dir.Z
		local Hand = math.atan2(Dir.X, v_72)

		if Hand < swordSim.YawMin and Hand + (math.pi * 2) <= swordSim.YawMax then
			Hand = Hand + (math.pi * 2)
		end

		local v_73 = math.clamp(Hand, swordSim.YawMin, swordSim.YawMax)
		local v_74 = math.clamp(Dir.Y, -1, 1)
		local swordSim_3 = math.asin(v_74)
		Hand = math.clamp(swordSim_3, swordSim.PitchMin, swordSim.PitchMax)
		SwordSim.place(swordSim, v_73, Hand)
		SwordSim.setAim(swordSim, v_73, Hand)
		swordSim_3 = swordSim
		swordSim.VX = 0
		swordSim_3.VY = 0
		swordSim.Roll = Body.rollForMotion(v_73, Hand, mirrored.Edge)
		local Second = mirrored.Second

		if Second then
			mirrored = function(X_10: vector) --[[ Line: 1214 ]]
				local v_75 = -X_10.X
				return Vector3.new(v_75, X_10.Y, X_10.Z)
			end

			local Dir_2 = Second.Dir
			Hand = -Dir_2.X
			local vector3 = Vector3.new(Hand, Dir_2.Y, Dir_2.Z)
			local v_76 = -vector3.Z
			Hand = math.atan2(vector3.X, v_76)

			if Hand < BendPitch.YawMin then
				Hand = Hand + (math.pi * 2)
			end

			local v_77 = math.clamp(vector3.Y, -1, 1)
			local v_78 = math.asin(v_77)
			local value_50 = math.clamp(v_78, BendPitch.PitchMin, BendPitch.PitchMax)
			local BendPitch_3 = math.clamp(Hand, BendPitch.YawMin, BendPitch.YawMax)
			SwordSim.place(BendPitch, BendPitch_3, value_50)
			SwordSim.setAim(BendPitch, BendPitch_3, value_50)
			BendPitch_3 = BendPitch
			BendPitch.VX = 0
			BendPitch_3.VY = 0
			BendPitch_3, value_50 = Pose.dualAim(swordSim.AimYaw, swordSim.AimPitch)
			local vector2_6 = Vector2.new(BendPitch.AimYaw - BendPitch_3, BendPitch.AimPitch - value_50)
			BendPitch_3 = BendPitch
			local Edge = Second.Edge
			local v_79 = -Edge.X
			BendPitch_3.Roll = Body.rollForMotion(BendPitch.Yaw, BendPitch.Pitch, (Vector3.new(v_79, Edge.Y, Edge.Z)))
		end
	end
end

local function startIaiFlick(param_14: boolean) --[[ Line: 1236 ]]
	--[[
	Upvalues:
		[1] = stateTableState
		[2] = UIState
		[3] = flagState
		[4] = swordSim
		[5] = amount_12
		[6] = amount_10
		[7] = value_7
	--]]
	stateTableState = {
		"Flick",
		["Health"] = nil,
		["alive"] = 0,
		["GetAttribute"] = 0,
		["type"] = false,
		["now"] = true,
		["StaggerUntil"] = true,
		["workspace"] = nil,
		["Start"] = UIState.now(),
		["Killed"] = param_14
	}
	local v_80 = {}
	local Yaw = swordSim.Yaw
	local Pitch = swordSim.Pitch
	local Roll = swordSim.Roll
	__set_list(v_80, 1, {(Vector3.new(Yaw, Pitch, Roll))})
	flagState = v_80
	amount_12 = 0.001
	amount_10 = (1 / 0)
	value_7 = (1 / 0)
end

local function finishSlide() --[[ Line: 1247 ]]
	--[[
	Upvalues:
		[1] = StartTable
		[2] = v_u_4
		[3] = flag_16
		[4] = flag_9
		[5] = flag_10
		[6] = v_u_5
		[7] = swordSim
		[8] = BendPitch
		[9] = zero
		[10] = flag_2
		[11] = flag_18
		[12] = SwordSim
		[13] = value_7
		[14] = amount_10
		[15] = flag_8
		[16] = v_u_2
		[17] = BladeBase_2
		[18] = value_3
		[19] = Body
		[20] = Pose
		[21] = Weapons
		[22] = zero_4
		[23] = UIState
		[24] = v_u_6
		[25] = RecoverTime
		[26] = Sheath
		[27] = flag_3
		[28] = idleAim
		[29] = sendPose
		[30] = amount
		[31] = Steer
		[32] = SwordConfig
		[33] = PhaseTable
		[34] = state_table
	--]]
	local Plan = StartTable.Plan
	local v_81 = v_u_4
	StartTable = nil
	flag_16 = 0
	flag_9 = false
	flag_10 = false
	v_u_5 = false
	local swordSim_4

	if flag_2 == nil or flag_2:GetAttribute("DrawStyle") ~= "Dual" then
		swordSim_4 = false
	else
		swordSim_4 = not flag_18
	end

	if swordSim_4 then
		swordSim_4 = SwordSim.newDual()
	else
		swordSim_4 = SwordSim.new()
	end

	local Dir_3 = SwordSim.newDual()
	swordSim = swordSim_4
	BendPitch = Dir_3
	zero = Vector2.zero
	value_7 = (1 / 0)
	amount_10 = (1 / 0)
	flag_8 = nil
	v_u_2 = nil
	BladeBase_2 = nil
	value_3 = nil
	local Edge_2, value_51, v_82, From

	if Plan.Sweep then
		local Two = v_86.Two

		if Two and not Body.twoStepCuts(Two) then
			swordSim_4 = Pose.sheathed(true, v_81.X, v_81.Y, 2)

			if flag_2 == nil or flag_2:GetAttribute("DrawStyle") ~= "Dual" then
				local flag_49 = false
			else
				local flag_49 = not flag_18
			end

			if flag_49 then
				swordSim_4.Dual = true
				swordSim_4.Yaw2 = BendPitch.Yaw
				swordSim_4.Pitch2 = BendPitch.Pitch
				swordSim_4.Roll2 = BendPitch.Roll

				if not (swordSim_4.Sheathed or swordSim_4.Cutting) then
					swordSim_4.BendYaw2 = BendPitch.BendYaw
					swordSim_4.BendPitch2 = BendPitch.BendPitch
				end
			end

			Edge_2 = Body.solve(swordSim_4, "Both", Body.bladeLength(flag_2), Weapons.of(flag_2))
			Dir_3 = Edge_2.Dir
			value_51 = -Dir_3.Z
			local flag_49 = math.atan2(Dir_3.X, value_51)

			if flag_49 < swordSim.YawMin and flag_49 + (math.pi * 2) <= swordSim.YawMax then
				flag_49 = flag_49 + (math.pi * 2)
			end

			v_82 = math.clamp(flag_49, swordSim.YawMin, swordSim.YawMax)
			local v_83 = math.clamp(Dir_3.Y, -1, 1)
			local swordSim_5 = math.asin(v_83)
			local v_84 = math.clamp(swordSim_5, swordSim.PitchMin, swordSim.PitchMax)
			SwordSim.place(swordSim, v_82, v_84)
			SwordSim.setAim(swordSim, v_82, v_84)
			swordSim_5 = swordSim
			swordSim.VX = 0
			swordSim_5.VY = 0
			swordSim.Roll = Body.rollForMotion(v_82, v_84, Edge_2.Edge)
			swordSim_5 = math.max(swordSim.PitchMin, -0.9599310885968813)
			local v_85 = math.min(swordSim.PitchMax, 1.2217304763960306)
			local vector2_7 = Vector2.new(math.clamp(v_82, swordSim.YawMin, swordSim.YawMax), (math.clamp(v_84, swordSim_5, v_85)))
			From = UIState.now()
			value_7 = From
			v_82 = From + Sheath.RecoverTime
			v_u_6 = v_82
			RecoverTime = Sheath.RecoverTime
			amount_10 = From + Sheath.OneHandTime

			if not flag_3 then
				SwordSim.setAim(swordSim, idleAim())
			end

			sendPose()
			amount = 0
			return
		end

		From = Steer.MaxSpeed * v_86.Share
		local v_86 = flag_2

		if v_86 then
			v_86 = flag_2:GetAttribute("SwingScale")
		end

		value_51 = From * (type(v_86) ~= "number" and 1 or v_86)

		if flag_2 == nil or flag_2:GetAttribute("DrawStyle") ~= "Iai" then
			local flag_50 = false
		else
			local v_87 = not flag_18
		end

		v_86 = value_51 * (not From and 1 or SwordConfig.Iai.DrawSpeed) * (not Two and 1 or Two.CutSpeed)
		value_51 = math.rad(Plan.Sweep)
		local value_52 = not Two and 0 or Body.readyArc(v_81.X, v_81.Y, Weapons.of(flag_2))

		if Two then
			v_82 = Body.twoStepPace(Two, value_52) / v_86
			local v_88 = math.clamp(v_82, 0, 1)
		else
			Two = nil
		end

		v_82 = {
			["Quick"] = "Swing",
			["WipeRaise"] = nil,
			["Lone"] = nil,
			["workspace"] = nil,
			["OneHand"] = nil,
			["ownPose"] = nil,
			["Mirror"] = nil,
			["getPose"] = nil,
			["Start"] = UIState.now(),
			["Hand"] = v_81,
			["Sweep"] = value_51
		}
		Edge_2 = (value_51 - value_52) / ((not Two and 0.8909859317102744 or Body.twoStepCutAverage(Two)) * v_86)
		v_82.Time = math.max(Edge_2, 0.05)
		v_82.Arc = value_52
		v_82.From = value_52
		v_82.Eased = Two
		PhaseTable = v_82
		Two = Pose.cutting(v_81.X, v_81.Y, value_51)

		if flag_2 == nil or flag_2:GetAttribute("DrawStyle") ~= "Dual" then
			local flag_51 = false
		else
			local v_89 = not flag_18
		end

		if value_51 then
			Two.Dual = true
			Two.Yaw2 = BendPitch.Yaw
			Two.Pitch2 = BendPitch.Pitch
			Two.Roll2 = BendPitch.Roll

			if not (Two.Sheathed or Two.Cutting) then
				Two.BendYaw2 = BendPitch.BendYaw
				Two.BendPitch2 = BendPitch.BendPitch
			end
		end

		v_81 = Body.solve(Two, "Both", Body.bladeLength(flag_2), Weapons.of(flag_2)).Dir
		local v_90 = -v_81.Z
		local value_53 = math.atan2(v_81.X, v_90)

		if value_53 < swordSim.YawMin and value_53 + (math.pi * 2) <= swordSim.YawMax then
			value_53 = value_53 + (math.pi * 2)
		end

		value_51 = math.clamp(value_53, swordSim.YawMin, swordSim.YawMax)
		local v_91 = math.clamp(v_81.Y, -1, 1)
		local v_92 = math.asin(v_91)
		local v_93 = math.clamp(v_92, swordSim.PitchMin, swordSim.PitchMax)
		local v_94 = math.max(swordSim.PitchMin, -0.9599310885968813)
		local v_95 = math.min(swordSim.PitchMax, 1.2217304763960306)
		local vector2_8 = Vector2.new(math.clamp(value_51, swordSim.YawMin, swordSim.YawMax), (math.clamp(v_93, v_94, v_95)))
	else
		From = Plan.From
		value_51 = math.rad(From[1])
		v_82 = From[2]
		local vector2_9 = Vector2.new(value_51, (math.rad(v_82)))

		if flag_2 == nil or flag_2:GetAttribute("DrawStyle") ~= "Dual" then
			local flag_52 = false
		else
			local v_96 = not flag_18
		end

		if v_82 then
			local vector2_10 = Vector2.new(SwordConfig.Dual.Apart / 2, Steer.RestPitch)
		end

		v_82 = vector2_9.X
		local Y_3 = vector2_9.Y
		SwordSim.place(swordSim, v_82, Y_3)
		SwordSim.setAim(swordSim, v_82, Y_3)
		Edge_2 = math.max(swordSim.PitchMin, -0.9599310885968813)
		local v_97 = math.min(swordSim.PitchMax, 1.2217304763960306)
		local vector2_11 = Vector2.new(math.clamp(vector2_9.X, swordSim.YawMin, swordSim.YawMax), (math.clamp(vector2_9.Y, Edge_2, v_97)))
		Y_3, v_82 = Pose.dualAim(vector2_9.X, vector2_9.Y)
		SwordSim.place(BendPitch, Y_3, v_82)
		SwordSim.setAim(BendPitch, Y_3, v_82)
		v_82 = BendPitch
		BendPitch.VX = 0
		v_82.VY = 0
		Y_3, v_82 = Pose.dualAim(swordSim.AimYaw, swordSim.AimPitch)
		local vector2_12 = Vector2.new(BendPitch.AimYaw - Y_3, BendPitch.AimPitch - v_82)
		state_table = {
			["Quick"] = "Turn",
			["WipeRaise"] = nil,
			["Mirror"] = nil,
			["PitchMax"] = nil,
			["OneHand"] = 0,
			["YawMin"] = nil,
			["Start"] = UIState.now(),
			["From"] = vector2_9,
			["TurnTime"] = Sheath.CalmTurnTime
		}
	end

	sendPose()
	amount = 0
end

local function updateSwing(value_54: number) --[[ Line: 1318 ]]
	--[[
	Upvalues:
		[1] = PhaseTable
		[2] = UIState
		[3] = swordSim
		[4] = amount_2
		[5] = Body
		[6] = flag_2
		[7] = flag_18
		[8] = SwordConfig
		[9] = leaveSwing
		[10] = startIaiFlick
		[11] = Sheath
		[12] = value_7
		[13] = v_u_6
		[14] = RecoverTime
		[15] = amount_10
		[16] = flag_3
		[17] = SwordSim
		[18] = idleAim
	--]]
	local value_55 = UIState.now()
	local swordSim_6 = swordSim
	swordSim.Thrusting = false
	swordSim_6.Guard = false
	local flag_53

	if PhaseTable.Phase == "Swing" then
		if value_55 < amount_2 then
			Killed.Start = Killed.Start + value_54
			swordSim_6 = swordSim
			swordSim.VX = 0
			swordSim_6.VY = 0
		else
			swordSim_6 = (value_55 - Killed.Start) / Killed.Time
			flag_53 = math.min(1, swordSim_6)
			local value_56 = Killed.Sweep - Killed.From

			if Killed.Eased then
				local swordSim_7 = Body.twoStepCut(flag_53, Killed.Eased)
			else
				local value_57 = flag_53 * 0.7
				local value_58 = math.pi * flag_53
				local swordSim_7 = (value_57 + (1 - math.cos(value_58)) * 0.3 / math.pi) / 0.8909859317102744
			end

			Killed.Arc = Killed.From + value_56 * swordSim_7
			local swordSim_7 = swordSim
			swordSim.VX = value_54 <= 0 and 0 or (Killed.Arc - Killed.Arc) / value_54
			swordSim_7.VY = 0

			if flag_53 >= 1 then
				Killed.Phase = "Hold"
				Killed.Start = value_55
			end
		end
	else
		swordSim.VX = 0
		flag_53.VY = 0

		if flag_2 == nil or flag_2:GetAttribute("DrawStyle") ~= "Iai" then
			flag_53 = false
		else
			flag_53 = not flag_18
		end

		if swordSim then
			if value_55 - Killed.Start >= SwordConfig.Iai.HoldTime then
				flag_53 = Killed.Killed == true
				leaveSwing()
				startIaiFlick(flag_53)
			end
		elseif value_55 - Killed.Start >= Sheath.HoldTime then
			leaveSwing()
			value_7 = value_55
			local Killed = value_55 + Sheath.RecoverTime
			v_u_6 = Killed
			RecoverTime = Sheath.RecoverTime
			amount_10 = value_55 + Sheath.OneHandTime

			if not flag_3 then
				SwordSim.setAim(swordSim, idleAim())
			end
		end
	end
end

local function updateCut(param_15: number) --[[ Line: 1363 ]]
	--[[
	Upvalues:
		[1] = state_table
		[2] = UIState
		[3] = swordSim
		[4] = amount_10
		[5] = Sheath
		[6] = value_7
		[7] = v_u_6
		[8] = RecoverTime
		[9] = flag_3
		[10] = SwordSim
		[11] = idleAim
	--]]
	local TurnTimeTable = state_table
	local value_59 = UIState.now()
	local amount_17 = value_59 - TurnTimeTable.Start
	local swordSim_8 = swordSim
	swordSim.Thrusting = false
	swordSim_8.Guard = false
	swordSim_8 = swordSim
	swordSim.VX = 0
	swordSim_8.VY = 0

	if TurnTimeTable.Phase == "Turn" then
		if amount_17 < TurnTimeTable.TurnTime then
			return
		end

		amount_17 = 0
		TurnTimeTable.Phase = "Hold"
		TurnTimeTable.Start = value_59
		amount_10 = value_59 + Sheath.OneHandTime
	end

	if Sheath.HoldTime <= amount_17 then
		state_table = nil
		value_7 = value_59
		amount_17 = value_59 + Sheath.RecoverTime
		v_u_6 = amount_17
		RecoverTime = Sheath.RecoverTime

		if not flag_3 then
			SwordSim.setAim(swordSim, idleAim())
		end
	end
end

local function trySwipe(Unit: userdata, param_16: number) --[[ Line: 1388 ]]
	--[[
	Upvalues:
		[1] = flag_9
		[2] = flag_10
		[3] = flag_3
		[4] = v_u_5
		[5] = StartTable
		[6] = value_5
		[7] = UIState
		[8] = amount_6
		[9] = Body
		[10] = v_u_4
		[11] = flag_2
		[12] = flag_18
		[13] = flag
		[14] = startDraw
	--]]
	if flag_9 and (flag_10 and (flag_3 and (v_u_5 and (not StartTable and (not value_5 and (UIState.now() >= amount_6 and Unit.Magnitude >= 0.01)))))) then
		local Unit_2 = Unit.Unit
		local drawPlan_2 = Body.drawPlan
		local X_11 = v_u_4.X
		local Y_4 = v_u_4.Y
		local flag_54

		if flag_2 == nil or flag_2:GetAttribute("DrawStyle") ~= "Dual" then
			flag_54 = false
		else
			flag_54 = not flag_18
		end

		if flag <= Unit_2:Dot(drawPlan_2(X_11, Y_4, flag_54).Swipe) then
			startDraw(param_16)
		end
	end
end

local function swipeOf(param_17: userdata) --[[ Line: 1404 ]]
	--[[
	Upvalues:
		[1] = collectionTable
		[2] = Sheath
		[3] = UIState
	--]]
	local value_60 = os.clock()
	local zeroTable = collectionTable
	table.insert(zeroTable, {
		["alive"] = nil,
		["SwingScale"] = nil,
		["Time"] = value_60,
		["Delta"] = param_17
	})

	while collectionTable[1] and value_60 - collectionTable[1].Time > Sheath.SwipeWindow do
		table.remove(collectionTable, 1)
	end

	zeroTable = Vector2.zero

	for index_3, collection_3 in collectionTable do
		local v_98 = zeroTable + collection_3.Delta
	end

	if zeroTable.Magnitude < Sheath.SwipePixels / UIState.Settings.DrawSensitivity then
		return nil, 0
	end

	local value_61 = value_60 - collectionTable[1].Time
	return zeroTable, (zeroTable.Magnitude / math.max(value_61, 0.016666666666666666) - Sheath.SlowSwipe) / (Sheath.FastSwipe - Sheath.SlowSwipe)
end

local function moveHand(X_12: userdata) --[[ Line: 1423 ]]
	--[[
	Upvalues:
		[1] = StartTable
		[2] = flag_12
		[3] = flag_13
		[4] = zero_5
		[5] = value_8
		[6] = flag_19
		[7] = v_u_5
		[8] = Sheath
		[9] = UIState
		[10] = v_u_3
		[11] = Body
		[12] = text
		[13] = flag_2
		[14] = flag_18
		[15] = swipeOf
		[16] = trySwipe
	--]]
	if StartTable or (flag_12 or (flag_13 or zero_5)) or (value_8 ~= nil or flag_19 ~= nil) then
		return
	else
		local flag_55, value_62

		if v_u_5 then
			flag_55, value_62 = swipeOf(X_12)

			if flag_55 then
				trySwipe(flag_55, value_62)
			end
		else
			value_62 = Sheath.HandSensitivity * UIState.mouseScale()
			v_u_3 = Body.inReach(v_u_3 + Vector2.new(X_12.X, -X_12.Y) * value_62)
			local flag_56

			if flag_2 == nil or flag_2:GetAttribute("DrawStyle") ~= "Dual" then
				flag_56 = false
			else
				flag_56 = not flag_18
			end

			text = Body.drawStance(v_u_3.X, v_u_3.Y, flag_56)
		end
	end
end

local function iaiWhileSheathing(param_18: userdata) --[[ Line: 1444 ]]
	--[[
	Upvalues:
		[1] = flag_5
		[2] = collectionTable
		[3] = moveHand
		[4] = swipeOf
		[5] = flag_3
		[6] = amount_6
		[7] = UIState
		[8] = SwordConfig
		[9] = Body
		[10] = v_u_3
		[11] = flag
		[12] = amount_13
	--]]
	if flag_5 then
		local Unit_3, v_99 = swipeOf(param_18)

		if Unit_3 and (flag_3 and (amount_6 - UIState.now() <= SwordConfig.Iai.Buffer and flag <= Unit_3.Unit:Dot(Body.drawPlan(v_u_3.X, v_u_3.Y, false).Swipe))) then
			amount_13 = v_99
			table.clear(collectionTable)
		end
	else
		table.clear(collectionTable)
		moveHand(param_18)
	end
end

local function setHolding(flag_57: boolean) --[[ Line: 1458 ]]
	--[[
	Upvalues:
		[1] = value_8
		[2] = flag_19
		[3] = flag_9
		[4] = flag_10
		[5] = flag_3
		[6] = v_u_5
		[7] = collectionTable
	--]]
	if not flag_57 or value_8 == nil and flag_19 == nil and (flag_9 and (flag_10 and flag_3)) then
		v_u_5 = flag_57
		table.clear(collectionTable)
	end
end

local function setEngaged(self_4: boolean) --[[ Line: 1468 ]]
	--[[
	Upvalues:
		[1] = flag_3
		[2] = v_u_5
		[3] = flag_9
		[4] = state_table
		[5] = PhaseTable
		[6] = stateTableState
		[7] = SwordSim
		[8] = swordSim
		[9] = idleAim
	--]]
	if self_4 == flag_3 then
		return
	else
		flag_3 = self_4

		if not self_4 then
			v_u_5 = false
		end

		if not (flag_9 or (state_table or (PhaseTable or stateTableState))) then
			SwordSim.setAim(swordSim, idleAim())
		end
	end
end
canCalmDrawTable.setEngaged = setEngaged

local function sheathBusy() --[[ Line: 1484 ]]
	--[[
	Upvalues:
		[1] = flag_2
		[2] = position
		[3] = Health
		[4] = StartTable
		[5] = state_table
		[6] = PhaseTable
		[7] = stateTableState
		[8] = flag_12
		[9] = flag_13
		[10] = UIState
		[11] = flag_18
		[12] = value_8
		[13] = flag_19
	--]]
	local flag_58

	if flag_2 == nil or (position == nil or Health == nil) then
		flag_58 = false
	else
		flag_58 = Health.Health > 0
	end

	return not flag_58 or (StartTable ~= nil or (state_table ~= nil or PhaseTable ~= nil) or (stateTableState ~= nil or flag_12) or (flag_13 ~= nil and true or (UIState.inputBlocked() or flag_18 or (value_8 ~= nil and true or flag_19 ~= nil))))
end

local function canEquip() --[[ Line: 1492 ]]
	--[[
	Upvalues:
		[1] = sheathBusy
		[2] = value_5
		[3] = flag_9
		[4] = flag_10
		[5] = swordWait_2
	--]]
	local flag_59 = not sheathBusy()

	if flag_59 then
		if value_5 == nil then
			local flag_60 = flag_9

			if flag_60 then
				flag_60 = flag_10
			end

			flag_59 = not flag_60

			if flag_59 then
				flag_59 = swordWait_2() <= 0
			end
		else
			flag_59 = false
		end
	end

	return flag_59
end
canCalmDrawTable.canEquip = canEquip

local function canLetGo() --[[ Line: 1496 ]]
	--[[
	Upvalues:
		[1] = sheathBusy
		[2] = value_5
		[3] = flag_9
		[4] = flag_10
	--]]
	local flag_61 = not sheathBusy()

	if flag_61 then
		flag_61 = value_5 ~= nil and true or (not flag_9 or flag_10)
	end

	return flag_61
end
canCalmDrawTable.canLetGo = canLetGo

local function swordSettled() --[[ Line: 1507 ]]
	--[[
	Upvalues:
		[1] = sheathBusy
	--]]
	return not sheathBusy()
end
canCalmDrawTable.swordSettled = swordSettled

local function equip() --[[ Line: 1513 ]]
	--[[
	Upvalues:
		[1] = canCalmDrawTable
		[2] = flag_9
		[3] = sheathe
		[4] = flag_10
		[5] = v_u_3
		[6] = text
		[7] = amount_7
		[8] = UIState
		[9] = Sheath
		[10] = collectionTable
		[11] = sendPose
		[12] = amount
	--]]
	if canCalmDrawTable.canEquip() then
		if flag_9 then
			if not flag_10 then
				flag_10 = true
				v_u_3 = Vector2.zero
				text = "Side"
				amount_7 = UIState.now() + Sheath.EquipDelay
				table.clear(collectionTable)
				sendPose()
				amount = 0
			end
		else
			sheathe()
		end
	else
		return
	end
end
canCalmDrawTable.equip = equip

local function letGo() --[[ Line: 1531 ]]
	--[[
	Upvalues:
		[1] = canCalmDrawTable
		[2] = value_5
		[3] = flag_11
		[4] = flag_9
		[5] = sheathe
		[6] = flag_10
		[7] = v_u_5
		[8] = sendPose
		[9] = amount
	--]]
	if canCalmDrawTable.canLetGo() then
		if value_5 then
			flag_11 = true
			return
		elseif flag_9 then
			if flag_10 then
				flag_10 = false
				v_u_5 = false
				sendPose()
				amount = 0
			end
		else
			sheathe()
			flag_11 = true
		end
	else
		return
	end
end
canCalmDrawTable.letGo = letGo

local function canWipe() --[[ Line: 1552 ]]
	--[[
	Upvalues:
		[1] = flag_9
		[2] = stateTableState
		[3] = state_table
		[4] = PhaseTable
		[5] = flag_2
		[6] = position
		[7] = Health
		[8] = canCalmDrawTable
		[9] = swordSim
		[10] = flag_18
		[11] = UIState
		[12] = outsideRing
		[13] = swordWait_2
		[14] = text_2
	--]]
	if not (flag_9 or (stateTableState or (state_table or PhaseTable))) then
		local Forging_3

		if flag_2 == nil or (position == nil or Health == nil) then
			Forging_3 = false
		else
			Forging_3 = Health.Health > 0
		end

		if Forging_3 and not (canCalmDrawTable.isStaggered() or swordSim.Stuck) then
			Forging_3 = flag_18 and not flag_9

			if Forging_3 then
				Forging_3 = UIState.Forging or outsideRing() or swordWait_2() > 0
			end

			if not Forging_3 then
				if flag_2 == nil then
					Forging_3 = false
				else
					Forging_3 = text_2 ~= "None"
				end

				return Forging_3
			end
		end
	end

	return false
end
canCalmDrawTable.canWipe = canWipe

local function wipe() --[[ Line: 1567 ]]
	--[[
	Upvalues:
		[1] = canCalmDrawTable
		[2] = Body
		[3] = text_2
		[4] = stateTableState
		[5] = UIState
		[6] = flagState
		[7] = swordSim
		[8] = amount_12
		[9] = amount_10
		[10] = value_7
		[11] = flag_2
		[12] = flag_18
		[13] = BendPitch
		[14] = Sheath
		[15] = localPlayer
		[16] = SwordSim
	--]]
	if canCalmDrawTable.canWipe() then
		local Wipe, v_100, Pitch_2, v_101

		if Body.oneHanded(text_2) then
			stateTableState = {
				["Health"] = "Flick",
				["SwingScale"] = nil,
				["GetAttribute"] = 0,
				["number"] = 0,
				["swingScale"] = false,
				["alive"] = true,
				["GetServerTimeNow"] = true,
				["Start"] = UIState.now()
			}
			Wipe = {}
			v_100 = swordSim.Yaw
			Pitch_2 = swordSim.Pitch
			v_101 = swordSim.Roll
			__set_list(Wipe, 1, {(Vector3.new(v_100, Pitch_2, v_101))})
			flagState = Wipe
			amount_12 = 0.001
			amount_10 = (1 / 0)
			value_7 = (1 / 0)
			return
		else
			if flag_2 == nil or flag_2:GetAttribute("DrawStyle") ~= "Dual" then
				Wipe = false
			else
				Wipe = not flag_18
			end

			local vector3_2

			if Wipe then
				stateTableState = {
					["Health"] = "Flick",
					["SwingScale"] = nil,
					["GetAttribute"] = 0,
					["number"] = 0,
					["swingScale"] = false,
					["alive"] = true,
					["Start"] = UIState.now()
				}
				Wipe = {}
				vector3_2 = Vector3.new(swordSim.Yaw, swordSim.Pitch, swordSim.Roll)
				v_101 = BendPitch.Yaw
				Pitch_2 = BendPitch.Pitch
				v_100 = BendPitch.Roll
				__set_list(Wipe, 1, {vector3_2, (Vector3.new(v_101, Pitch_2, v_100))})
				flagState = Wipe
				amount_12 = 0.001
				amount_10 = 0
			else
				Wipe = Sheath.Wipe
				v_101 = math.rad(Wipe.Pose[1])
				local v_102 = math.rad(Wipe.Pose[2])
				local v_103 = math.cos(v_101)
				Pitch_2 = math.sin(v_101)
				v_100 = Vector3.new(v_103, 0, Pitch_2)
				v_103 = Body.rollForMotion(v_101, v_102, v_100)
				Pitch_2 = Body.rollForMotion(v_101, v_102, -v_100)
				stateTableState = {
					["Health"] = "Raise",
					["SwingScale"] = nil,
					["GetAttribute"] = nil,
					["number"] = nil,
					["swingScale"] = nil,
					["Start"] = UIState.now(),
					["RollA"] = v_103,
					["RollB"] = Pitch_2,
					["Quick"] = localPlayer:GetAttribute("QuickWipe") == true
				}
				amount_12 = 0
				amount_10 = 0
				SwordSim.setAim(swordSim, v_101, v_102)
			end

			value_7 = (1 / 0)
		end
	else
		return
	end
end
canCalmDrawTable.wipe = wipe

local function stopWipe() --[[ Line: 1605 ]]
	--[[
	Upvalues:
		[1] = stateTableState
		[2] = amount_10
		[3] = amount_12
		[4] = value_7
		[5] = flag_3
		[6] = SwordSim
		[7] = swordSim
		[8] = idleAim
	--]]
	if stateTableState then
		if stateTableState.Lone then
			amount_10 = 0
		end

		stateTableState = nil
		amount_12 = 0
		value_7 = 0

		if not flag_3 then
			SwordSim.setAim(swordSim, idleAim())
		end
	end
end

local function stowNow(self_5: boolean?) --[[ Line: 1627 ]]
	--[[
	Upvalues:
		[1] = value_8
		[2] = flag_19
		[3] = flag_9
		[4] = flag_10
		[5] = flag_11
		[6] = v_u_3
		[7] = v_u_4
		[8] = text
		[9] = v_u_5
		[10] = flag_17
		[11] = flag_12
		[12] = flag_13
		[13] = amount_5
		[14] = value_4
		[15] = Phase
		[16] = StartTable
		[17] = flag_16
		[18] = state_table
		[19] = PhaseTable
		[20] = value_7
		[21] = value_5
		[22] = value_6
		[23] = amount_10
		[24] = v_u_6
		[25] = stateTableState
		[26] = amount_12
		[27] = amount_13
		[28] = zero_5
		[29] = flag_18
		[30] = UIState
		[31] = collectionTable
		[32] = swordSim
		[33] = BendPitch
		[34] = zero
		[35] = flag_2
		[36] = SwordSim
		[37] = flag_8
		[38] = v_u_2
		[39] = BladeBase_2
		[40] = value_3
		[41] = sendPose
		[42] = amount
	--]]
	value_8 = nil
	flag_19 = nil
	flag_9 = true
	flag_10 = not self_5
	flag_11 = false
	local v_104 = Vector2.zero
	v_u_3 = Vector2.zero
	v_u_4 = v_104
	text = "Side"
	v_u_5 = false
	flag_17 = false
	flag_12 = false
	flag_13 = nil
	amount_5 = 0
	value_4 = nil
	Phase = nil
	StartTable = nil
	flag_16 = 0
	state_table = nil
	PhaseTable = nil
	value_7 = 0
	value_5 = nil
	value_6 = 1
	amount_10 = 0
	v_u_6 = 0
	stateTableState = nil
	amount_12 = 0
	amount_13 = nil

	if flag_18 then
		v_104 = UIState.now()
	else
		v_104 = nil
	end

	zero_5 = v_104
	table.clear(collectionTable)

	if flag_2 == nil or flag_2:GetAttribute("DrawStyle") ~= "Dual" then
		local flag_62 = false
	else
		local v_105 = not flag_18
	end

	if v_104 then
		v_104 = SwordSim.newDual()
	else
		v_104 = SwordSim.new()
	end

	local v_106 = SwordSim.newDual()
	swordSim = v_104
	BendPitch = v_106
	zero = Vector2.zero
	flag_8 = nil
	v_u_2 = nil
	BladeBase_2 = nil
	value_3 = nil
	sendPose()
	amount = 0
end
canCalmDrawTable.stowNow = stowNow

local function struck() --[[ Line: 1648 ]]
	--[[
	Upvalues:
		[1] = stateTableState
		[2] = SwordConfig
		[3] = amount_10
		[4] = amount_12
		[5] = value_7
		[6] = flag_3
		[7] = SwordSim
		[8] = swordSim
		[9] = idleAim
		[10] = sheathe
	--]]
	if stateTableState and stateTableState.Iai then
		local KillSheathe

		if stateTableState.Killed then
			KillSheathe = SwordConfig.Iai.KillSheathe
		else
			KillSheathe = nil
		end

		if stateTableState then
			if stateTableState.Lone then
				amount_10 = 0
			end

			stateTableState = nil
			amount_12 = 0
			value_7 = 0

			if not flag_3 then
				SwordSim.setAim(swordSim, idleAim())
			end
		end

		sheathe(KillSheathe)
	elseif stateTableState then
		if stateTableState.Lone then
			amount_10 = 0
		end

		stateTableState = nil
		amount_12 = 0
		value_7 = 0

		if not flag_3 then
			SwordSim.setAim(swordSim, idleAim())
		end
	end
end
canCalmDrawTable.struck = struck

local function canCalmDraw() --[[ Line: 1661 ]]
	--[[
	Upvalues:
		[1] = flag_2
		[2] = position
		[3] = Health
		[4] = flag_9
		[5] = StartTable
		[6] = value_5
		[7] = flag_12
		[8] = flag_13
		[9] = UIState
		[10] = outsideRing
		[11] = amount_6
		[12] = flag_18
		[13] = swordWait_2
		[14] = value_8
		[15] = flag_19
	--]]
	local flag_63

	if flag_2 == nil or (position == nil or Health == nil) then
		flag_63 = false
	else
		flag_63 = Health.Health > 0
	end

	local flag_64 = flag_63 and flag_9 and (StartTable == nil and value_5 == nil and (not flag_12 and (flag_13 == nil and not UIState.inputBlocked()) and (not outsideRing() and (amount_6 <= UIState.now() and not flag_18))))

	if flag_64 then
		if swordWait_2() <= 0 then
			flag_63 = value_8 ~= nil and true or flag_19 ~= nil
			flag_64 = not flag_63
		else
			flag_64 = false
		end
	end

	return flag_64
end
canCalmDrawTable.canCalmDraw = canCalmDraw

local function calmDraw() --[[ Line: 1671 ]]
	--[[
	Upvalues:
		[1] = canCalmDrawTable
		[2] = UIState
		[3] = flag_10
		[4] = Sheath
		[5] = v_u_3
		[6] = text
		[7] = amount_7
		[8] = v_u_5
		[9] = v_u_4
		[10] = Phase
		[11] = flag_2
		[12] = flag_18
		[13] = value_4
		[14] = amount_4
		[15] = collectionTable
		[16] = flag_12
		[17] = sendPose
		[18] = amount
	--]]
	if canCalmDrawTable.canCalmDraw() then
		local value_63 = UIState.now()

		if not flag_10 then
			value_63 = value_63 + Sheath.TakeHoldTime
			v_u_3 = Vector2.zero
			text = "Side"
			amount_7 = UIState.now() + Sheath.EquipDelay
		end

		flag_10 = true
		v_u_5 = false
		v_u_4 = v_u_3
		local flag_65

		if flag_2 == nil or flag_2:GetAttribute("DrawStyle") ~= "Iai" then
			flag_65 = false
		else
			flag_65 = not flag_18
		end

		Phase = flag_65 and {
			["GetServerTimeNow"] = "Lift",
			["lone"] = nil,
			["isOneHandStyle"] = nil,
			["oneHandStyle"] = 0,
			["Start"] = UIState.now(),
			["Hand"] = v_u_3
		} or nil
		value_4 = value_63
		amount_4 = value_63 + Sheath.CalmLiftTime
		table.clear(collectionTable)
		flag_12 = true
		sendPose()
		amount = 0
	end
end
canCalmDrawTable.calmDraw = calmDraw

local function calmHold(self_6: boolean) --[[ Line: 1708 ]]
	--[[
	Upvalues:
		[1] = param
	--]]
	param = self_6
end
canCalmDrawTable.calmHold = calmHold

local function halfDrawing() --[[ Line: 1714 ]]
	--[[
	Upvalues:
		[1] = Phase
	--]]
	return Phase ~= nil
end
canCalmDrawTable.halfDrawing = halfDrawing

local function flick(vector2_13: userdata, param_19: number) --[[ Line: 1723 ]]
	--[[
	Upvalues:
		[1] = flag_9
		[2] = flag_10
		[3] = flag_3
		[4] = StartTable
		[5] = value_5
		[6] = flag_12
		[7] = flag_13
		[8] = flag_2
		[9] = position
		[10] = Health
		[11] = flag_18
		[12] = value_8
		[13] = flag_19
		[14] = UIState
		[15] = outsideRing
		[16] = amount_6
		[17] = flag_20
		[18] = HipSwap
		[19] = Sheath
		[20] = SwordConfig
		[21] = v_u_3
		[22] = v_u_4
		[23] = text
		[24] = Body
		[25] = v_u_5
		[26] = collectionTable
		[27] = sendPose
		[28] = amount
	--]]
	if flag_9 and (flag_10 and (flag_3 and not (StartTable or (value_5 or (flag_12 or flag_13))))) then
		local flag_66

		if flag_2 == nil or (position == nil or Health == nil) then
			flag_66 = false
		else
			flag_66 = Health.Health > 0
		end

		if flag_66 and not flag_18 and (value_8 == nil and flag_19 == nil) then
			if UIState.inputBlocked() or (outsideRing() or (UIState.now() < amount_6 or vector2_13.Magnitude < 0.01)) then
				return false
			end

			if value_8 then
				flag_66 = flag_20
			else
				flag_66 = HipSwap.mirrored(flag_2)
			end

			if flag_66 then
				vector2_13 = Vector2.new(-vector2_13.X, vector2_13.Y)
			end

			local v_107 = -vector2_13.Y
			local value_64 = math.atan2(vector2_13.X, v_107)

			if value_64 < 0 then
				value_64 = value_64 + (math.pi * 2)
			end

			local value_65 = math.rad(Sheath.Cut.Lowest)
			local v_108 = Sheath.Cut.Highest
			local value_66 = math.rad(v_108)

			if flag_2 == nil or flag_2:GetAttribute("DrawStyle") ~= "Dual" then
				local flag_67 = false
			else
				local v_109 = not flag_18
			end

			if v_108 then
				if value_64 < (math.pi / 2) then
					v_108 = SwordConfig.Dual.CutTilt
				else
					v_108 = SwordConfig.Dual.CutDrop
				end

				local value_67 = math.rad(v_108)
				local flag_68 = (value_64 - (math.pi / 2)) / value_67
				local value_68 = math.clamp(flag_68, -1, 1)
				flag_68 = value_64 - (math.pi / 2)

				if math.abs(flag_68) > value_67 + 0.6981317007977318 then
					return false
				end

				if value_68 < 0 then
					value_64 = value_68 * ((math.pi / 2) - value_65) + (math.pi / 2)
				else
					value_64 = value_68 * (value_66 - (math.pi / 2)) + (math.pi / 2)
				end
			end

			local value_68 = math.clamp(value_64, value_65, value_66)
			value_66 = value_68 - value_64

			if math.abs(value_66) > 0.6981317007977318 then
				return false
			end

			value_66 = (3 * math.pi / 2) - value_68
			local X_13 = Vector2.new(math.cos(value_66), (math.sin(value_66))) * Sheath.HandRange
			v_u_4 = X_13

			if flag_2 == nil or flag_2:GetAttribute("DrawStyle") ~= "Dual" then
				local flag_69 = false
			else
				local v_110 = not flag_18
			end

			text = Body.drawStance(X_13.X, X_13.Y, value_65)
			v_u_5 = false
			table.clear(collectionTable)
			flag_13 = math.clamp(param_19, 0, 1)
			sendPose()
			amount = 0
			return true
		end
	end

	return false
end
canCalmDrawTable.flick = flick

local function tapThrust() --[[ Line: 1768 ]]
	--[[
	Upvalues:
		[1] = flag_9
		[2] = stateTableState
		[3] = flag_2
		[4] = position
		[5] = Health
		[6] = flag_18
		[7] = UIState
		[8] = outsideRing
		[9] = swordWait_2
		[10] = amount_5
	--]]
	if not (flag_9 or stateTableState) then
		local Forging_4

		if flag_2 == nil or (position == nil or Health == nil) then
			Forging_4 = false
		else
			Forging_4 = Health.Health > 0
		end

		if Forging_4 then
			Forging_4 = flag_18 and not flag_9

			if Forging_4 then
				Forging_4 = UIState.Forging or outsideRing() or swordWait_2() > 0
			end

			if not Forging_4 then
				amount_5 = os.clock() + 0.3
				return
			end
		end
	end
end
canCalmDrawTable.tapThrust = tapThrust

local function holdThrust(self_7: boolean) --[[ Line: 1778 ]]
	--[[
	Upvalues:
		[1] = flag_9
		[2] = stateTableState
		[3] = flag_2
		[4] = position
		[5] = Health
		[6] = flag_18
		[7] = UIState
		[8] = outsideRing
		[9] = swordWait_2
		[10] = flag_15
	--]]
	if self_7 then
		if not (flag_9 or stateTableState) then
			local Forging_5

			if flag_2 == nil or (position == nil or Health == nil) then
				Forging_5 = false
			else
				Forging_5 = Health.Health > 0
			end

			if Forging_5 then
				Forging_5 = flag_18 and not flag_9

				if Forging_5 then
					Forging_5 = UIState.Forging or outsideRing() or swordWait_2() > 0
				end

				if Forging_5 then
					return false
				end

				flag_15 = self_7
				return true
			end
		end

		return false
	else
		flag_15 = self_7
		return true
	end
end
canCalmDrawTable.holdThrust = holdThrust

local function updateFlick() --[[ Line: 1793 ]]
	--[[
	Upvalues:
		[1] = stateTableState
		[2] = SwordConfig
		[3] = UIState
		[4] = amount_12
		[5] = value_7
		[6] = SwordSim
		[7] = swordSim
		[8] = idleAim
		[9] = Pose
		[10] = zero
		[11] = BendPitch
		[12] = v_u_6
		[13] = RecoverTime
		[14] = Body
		[15] = flagState
	--]]
	local v_111 = stateTableState
	local Flick = SwordConfig.Dual.Flick
	local amount_18 = UIState.now() - v_111.Start
	v_111 = 0
	local value_69, value_70

	for index_4, entry_3 in {
		{ Flick.RaiseTime, 1 },
		{ Flick.CrossTime, 1 },
		{ Flick.FlickTime, 1 },
		{ Flick.RestTime, 1.5 },
		{ Flick.SettleTime, 0.5 }
	} do
		value_69 = entry_3[1]

		if amount_18 < value_69 then
			v_111 = v_111 + value_70 * amount_18 / math.max(value_69, 0.001)
			amount_18 = -1
			break
		end

		v_111 = v_111 + entry_3[2]
		amount_18 = amount_18 - value_69
	end

	if amount_18 >= 0 then
		stateTableState = nil
		amount_12 = 0
		value_7 = 0
		SwordSim.setAim(swordSim, idleAim())
		amount_18, value_69 = Pose.dualAim(swordSim.AimYaw, swordSim.AimPitch)
		local vector2_14 = Vector2.new(BendPitch.AimYaw - amount_18, BendPitch.AimPitch - value_69)
		value_69 = UIState.now() + Flick.RecoverTime
		v_u_6 = value_69
		RecoverTime = Flick.RecoverTime
	else
		amount_12 = math.max(0.001, v_111)
		v_111 = amount_12
		amount_18, value_69, Flick = Body.flickAngles((math.max(v_111, 1)))
		v_111 = amount_12
		value_70 = math.min(v_111, 1)
		v_111 = value_70 * value_70 * (3 - value_70 * 2)

		for index_5, entry_4 in { swordSim, BendPitch } do
			local X_14 = flagState[index_5] or Vector3.new(amount_18, value_69, Flick)
			entry_4.VX = 0
			entry_4.VY = 0
			entry_4.KnockX = 0
			entry_4.KnockY = 0
			SwordSim.straighten(entry_4)
			entry_4.Yaw = X_14.X + (amount_18 - X_14.X) * v_111
			entry_4.Pitch = X_14.Y + (value_69 - X_14.Y) * v_111
			entry_4.Roll = X_14.Z + Pose.wrap(Flick - X_14.Z) * v_111
			SwordSim.setAim(entry_4, amount_18, value_69)
		end
	end
end

local function updateIaiFlick() --[[ Line: 1841 ]]
	--[[
	Upvalues:
		[1] = stateTableState
		[2] = SwordConfig
		[3] = UIState
		[4] = amount_12
		[5] = value_7
		[6] = amount_10
		[7] = v_u_6
		[8] = RecoverTime
		[9] = flag_3
		[10] = SwordSim
		[11] = swordSim
		[12] = idleAim
		[13] = sheathe
		[14] = Body
		[15] = value_8
		[16] = flag_20
		[17] = HipSwap
		[18] = flag_2
		[19] = text_2
		[20] = flagState
		[21] = Pose
	--]]
	local v_112 = stateTableState
	local Flick_2 = SwordConfig.Iai.Flick
	local amount_19 = (UIState.now() - v_112.Start) * (not v_112.Killed and 1 or SwordConfig.Iai.KillFlick)
	local amount_20 = 0
	local amount_21, value_123

	for index_6, entry_5 in {
		{ Flick_2.RaiseTime, 1 },
		{ Flick_2.TopTime, 1 },
		{ Flick_2.FlickTime, 1 },
		{ Flick_2.RestTime, 2 }
	} do
		amount_21 = entry_5[1]

		if amount_19 < amount_21 then
			amount_20 = amount_20 + value_123 * amount_19 / math.max(amount_21, 0.001)
			amount_19 = -1
			break
		end

		amount_20 = amount_20 + entry_5[2]
		amount_19 = amount_19 - amount_21
	end

	if amount_19 >= 0 then
		stateTableState = nil
		amount_12 = 0
		value_7 = 0
		amount_10 = 0

		if v_112.Lone then
			amount_19 = UIState.now() + SwordConfig.OneHand.RecoverTime
			v_u_6 = amount_19
			RecoverTime = SwordConfig.OneHand.RecoverTime

			if not flag_3 then
				SwordSim.setAim(swordSim, idleAim())
				return
			end
		else
			if v_112.Killed then
				local KillSheathe_2 = SwordConfig.Iai.KillSheathe
			else
				amount_19 = nil
			end

			sheathe(amount_19)
		end
	else
		amount_12 = math.max(0.001, amount_20)
		amount_21 = amount_12
		amount_19 = math.max(amount_21, 1)

		if v_112.Lone then
			if value_8 then
				v_112 = flag_20
			else
				v_112 = HipSwap.mirrored(flag_2)
			end

			if v_112 then
				v_112 = Body.mirrorHands(text_2)
			else
				v_112 = text_2
			end
		else
			v_112 = "Right"
		end

		Flick_2, value_123, amount_21 = Body.loneFlickAngles(amount_19, v_112)
		amount_19 = math.min(amount_12, 1)
		local value_71 = amount_19 * amount_19 * (3 - amount_19 * 2)
		local X_15 = flagState[1] or Vector3.new(Flick_2, value_123, amount_21)
		v_112 = swordSim
		local swordSim_9 = swordSim
		local swordSim_10 = swordSim
		swordSim.VX = 0
		v_112.VY = 0
		swordSim_9.KnockX = 0
		swordSim_10.KnockY = 0
		SwordSim.straighten(swordSim)
		swordSim.Yaw = X_15.X + (Flick_2 - X_15.X) * value_71
		swordSim.Pitch = X_15.Y + (value_123 - X_15.Y) * value_71
		swordSim.Roll = X_15.Z + Pose.wrap(amount_21 - X_15.Z) * value_71
		SwordSim.setAim(swordSim, Flick_2, value_123)
	end
end

local function updateWipe() --[[ Line: 1886 ]]
	--[[
	Upvalues:
		[1] = stateTableState
		[2] = updateIaiFlick
		[3] = updateFlick
		[4] = Sheath
		[5] = UIState
		[6] = swordSim
		[7] = SwordSim
		[8] = amount_12
		[9] = Pose
		[10] = amount_10
		[11] = value_7
		[12] = flag_3
		[13] = idleAim
		[14] = v_u_6
		[15] = RecoverTime
	--]]
	if stateTableState.Flick then
		if v_4.Iai or v_4.Lone then
			updateIaiFlick()
		else
			updateFlick()
		end
	else
		local Wipe_2 = Sheath.Wipe
		local amount_22 = UIState.now() - v_4.Start

		local function advance(param_20: string) --[[ Line: 1898 ]]
			--[[
			Upvalues:
				[1] = v_4
				[2] = amount_22
				[3] = UIState
			--]]
			local Phase_2 = v_4
			local Phase_3 = v_4
			local v_114 = UIState.now()
			Phase_2.Phase = param_20
			Phase_3.Start = v_114
			amount_22 = 0
		end

		if v_4.Phase == "Raise" then
			local v_115 = math.cos(swordSim.Pitch)
			local value_72 = math.max(v_115, 0.3)
			local value_73 = (swordSim.AimYaw - swordSim.Yaw) * value_72
			local value_74 = swordSim.AimPitch - swordSim.Pitch
			local flag_70 = value_73 * value_73 + value_74 * value_74

			if math.sqrt(flag_70) >= 0.08 and Wipe_2.RaiseTime > amount_22 then
				return
			end

			local v_116 = UIState.now()
			amount_22 = 0
			v_4.Phase = "Fetch"
			v_4.Start = v_116
		end

		local swordSim_11 = swordSim
		swordSim.VX = 0
		swordSim_11.VY = 0
		SwordSim.place(swordSim, swordSim.AimYaw, swordSim.AimPitch)

		if v_4.Phase == "Fetch" then
			swordSim.Roll = v_4.RollA
			local v_117 = amount_22 / Wipe_2.FetchTime
			local v_118 = math.min(1, v_117)
			amount_12 = math.max(0.001, v_118)

			if Wipe_2.FetchTime <= amount_22 then
				local v_119 = UIState.now()
				amount_22 = 0
				v_4.Phase = "First"
				v_4.Start = v_119
			end
		end

		if v_4.Phase == "First" then
			swordSim.Roll = v_4.RollA
			local value_75 = amount_22 / Wipe_2.PassTime
			amount_12 = math.min(1, value_75) + 1

			if Wipe_2.PassTime <= amount_22 then
				local v_120 = v_4.Quick and "Stow" or "Turn"
				local v_121 = UIState.now()
				amount_22 = 0
				v_4.Phase = v_120
				v_4.Start = v_121
			end
		end

		if v_4.Phase == "Turn" then
			local v_122 = amount_22 / Wipe_2.TurnTime
			local value_76 = math.min(1, v_122)
			swordSim.Roll = Pose.wrap(v_4.RollA + Pose.wrap(v_4.RollB - v_4.RollA) * value_76)
			amount_12 = value_76 + 2

			if value_76 >= 1 then
				local v_123 = UIState.now()
				amount_22 = 0
				v_4.Phase = "Second"
				v_4.Start = v_123
			end
		end

		if v_4.Phase == "Second" then
			swordSim.Roll = v_4.RollB
			local value_77 = amount_22 / Wipe_2.PassTime
			amount_12 = math.min(1, value_77) + 3

			if Wipe_2.PassTime <= amount_22 then
				local v_124 = UIState.now()
				amount_22 = 0
				v_4.Phase = "Stow"
				v_4.Start = v_124
			end
		end

		if v_4.Phase == "Stow" then
			local swordSim_12 = swordSim
			local v_125

			if v_4.Quick then
				v_125 = v_4.RollA
			else
				v_125 = v_4.RollB
			end

			swordSim_12.Roll = v_125
			local value_78 = amount_22 / Wipe_2.StowTime
			amount_12 = math.min(1, value_78) + 4

			if Wipe_2.StowTime <= amount_22 then
				if stateTableState then
					if stateTableState.Lone then
						amount_10 = 0
					end

					stateTableState = nil
					amount_12 = 0
					value_7 = 0

					if not flag_3 then
						SwordSim.setAim(swordSim, idleAim())
					end
				end

				SwordSim.setAim(swordSim, idleAim())
				local v_126 = UIState.now() + Wipe_2.RecoverTime
				v_u_6 = v_126
				RecoverTime = Wipe_2.RecoverTime
			end
		end

		return
	end
end

local flag_71 = true

local function assistAim() --[[ Line: 1960 ]]
	--[[
	Upvalues:
		[1] = position
		[2] = flag_71
		[3] = flag_3
		[4] = InputMode
		[5] = CameraLock
		[6] = TouchAssist
		[7] = flag_8
		[8] = value_8
		[9] = flag_20
		[10] = HipSwap
		[11] = flag_2
		[12] = flag_18
		[13] = zero_4
	--]]
	local v_127 = position

	if not (flag_71 and (flag_3 and (v_127 and InputMode.isTouch()))) then
		return nil, nil
	end

	local PrimaryPart = CameraLock.getTarget()

	if PrimaryPart then
		local v_132 = PrimaryPart:FindFirstChild("HumanoidRootPart") or PrimaryPart.PrimaryPart
	else
		local v_132 = PrimaryPart
	end

	if not (v_132 and v_132:IsA("BasePart")) then
		return nil, nil
	end

	local v_130 = PrimaryPart:FindFirstChildOfClass("Humanoid")

	if v_130 and v_130.Health <= 0 or (v_132.Position - v_127.Position).Magnitude > TouchAssist.Range then
		return nil, nil
	end

	v_130 = flag_8

	if not v_130 then
		local flag_72

		if value_8 then
			flag_72 = flag_20
		else
			flag_72 = HipSwap.mirrored(flag_2)
		end

		if flag_72 then
			flag_72 = -v_131.X
			local vector3_3 = Vector3.new(flag_72, v_131.Y, v_131.Z)
		end

		v_130 = v_127.CFrame * TouchAssist.Shoulder
	end

	local v_131 = v_127.CFrame:VectorToObjectSpace(v_132.Position - v_130)

	if value_8 then
		v_130 = flag_20
	else
		v_130 = HipSwap.mirrored(flag_2)
	end

	if v_130 then
		v_130 = -v_131.X
		local v_132 = v_131.Y
		v_127 = v_131.Z
		v_131 = Vector3.new(v_130, v_132, v_127)
	end

	if v_131.Magnitude < 0.5 then
		return nil, nil
	end

	if flag_2 == nil or flag_2:GetAttribute("DrawStyle") ~= "Dual" then
		v_131 = false
	else
		v_131 = not flag_18
	end

	if v_131 then
		v_131 = zero_4.X
	else
		v_127 = -v_130.Z
		v_131 = math.atan2(v_130.X, v_127)
	end

	local v_133 = math.clamp(v_131.Unit.Y, -1, 1)
	return v_131, math.asin(v_133)
end

local function bendSwing(value_79: number, param_21: number) --[[ Line: 1986 ]]
	--[[
	Upvalues:
		[1] = assistAim
		[2] = zero_4
		[3] = TouchAssist
	--]]
	local value_80, position_4 = assistAim()

	if value_80 == nil or position_4 == nil then
		return value_79, param_21
	end

	local v_134 = math.cos(zero_4.Y)
	local value_81 = math.max(v_134, 0.3)
	local vector2_15 = Vector2.new(value_79 * value_81, param_21)
	local Magnitude = vector2_15.Magnitude

	if Magnitude < 0.0001 then
		return value_79, param_21
	end

	local value_82 = vector2_15 / Magnitude
	local vector2_16 = Vector2.new((value_80 - zero_4.X) * value_81, position_4 - zero_4.Y)
	value_80 = vector2_16:Dot(value_82)

	if value_80 <= 0 then
		return value_79, param_21
	end

	position_4 = vector2_16 - value_82 * value_80
	local Magnitude_2 = position_4.Magnitude

	if Magnitude_2 < 0.0001 or TouchAssist.Cone < Magnitude_2 then
		return value_79, param_21
	end

	value_82 = position_4 / Magnitude_2
	position_4 = Magnitude * TouchAssist.Bend
	local X_16 = vector2_15 + value_82 * math.min(Magnitude_2, position_4)
	return X_16.X / value_81, X_16.Y
end

local function aimThrust(value_83: number) --[[ Line: 2013 ]]
	--[[
	Upvalues:
		[1] = swordSim
		[2] = assistAim
		[3] = zero_4
		[4] = TouchAssist
	--]]
	if swordSim.Thrusting and swordSim.Thrust < 1 then
		local value_84, value_87 = assistAim()

		if value_84 == nil or value_87 == nil then
			return
		else
			local value_85 = math.cos(zero_4.Y)
			local value_86 = math.max(value_85, 0.3)

			if Vector2.new((value_84 - zero_4.X) * value_86, value_87 - zero_4.Y).Magnitude <= TouchAssist.ThrustCone then
				value_86 = -TouchAssist.ThrustPull * value_83
				value_85 = 1 - math.exp(value_86)
				value_86 = zero_4.X + (value_84 - zero_4.X) * value_85
				value_84 = zero_4.Y + (value_87 - zero_4.Y) * value_85
				value_87 = math.max(swordSim.PitchMin, -0.9599310885968813)
				local v_135 = math.min(swordSim.PitchMax, 1.2217304763960306)
				local vector2_17 = Vector2.new(math.clamp(value_86, swordSim.YawMin, swordSim.YawMax), (math.clamp(value_84, value_87, v_135)))
			end
		end
	else
		return
	end
end

local function aim(self_8: userdata) --[[ Line: 2030 ]]
	--[[
	Upvalues:
		[1] = zero_3
		[2] = value_8
		[3] = flag_20
		[4] = HipSwap
		[5] = flag_2
		[6] = flag_3
		[7] = position
		[8] = Health
		[9] = canCalmDrawTable
		[10] = flag_9
		[11] = flag_10
		[12] = moveHand
		[13] = value_5
		[14] = flag_18
		[15] = iaiWhileSheathing
		[16] = UIState
		[17] = outsideRing
		[18] = swordWait_2
		[19] = PhaseTable
		[20] = state_table
		[21] = Steer
		[22] = swordSim
		[23] = moveCursor
		[24] = bendSwing
	--]]
	local X_17 = self_8 + zero_3
	zero_3 = Vector2.zero
	local v_136

	if value_8 then
		v_136 = flag_20
	else
		v_136 = HipSwap.mirrored(flag_2)
	end

	if v_136 then
		local vector2_18 = Vector2.new(-X_17.X, X_17.Y)
	end

	if flag_3 then
		if flag_2 == nil or (position == nil or Health == nil) then
			v_136 = false
		else
			v_136 = Health.Health > 0
		end

		if v_136 and not canCalmDrawTable.isStaggered() then
			if flag_9 then
				if flag_10 then
					moveHand(X_17)
				elseif value_5 then
					if flag_2 == nil or flag_2:GetAttribute("DrawStyle") ~= "Iai" then
						v_136 = false
					else
						v_136 = not flag_18
					end

					if v_136 then
						iaiWhileSheathing(X_17)
					end
				end
			else
				v_136 = flag_18 and not flag_9

				if v_136 then
					v_136 = UIState.Forging or outsideRing() or swordWait_2() > 0
				end

				if v_136 then
					return
				elseif not (PhaseTable or state_table) then
					local X_18 = Steer.MouseSensitivity * UIState.mouseScale() * (not swordSim.Guard and 1 or Steer.GuardSensitivity)
					moveCursor(bendSwing(X_17.X * X_18.X * Steer.SideSpeed, -X_17.Y * X_18.Y * Steer.UpSpeed))
				end
			end
		end
	end
end
canCalmDrawTable.aim = aim

local function knockOwn(param_22: vector, param_23: number, param_24: number, flag_73: boolean, flag_74: number?, param_25: number?) --[[ Line: 2070 ]]
	--[[
	Upvalues:
		[1] = position
		[2] = flag_9
		[3] = stateTableState
		[4] = leaveSwing
		[5] = value_8
		[6] = flag_20
		[7] = HipSwap
		[8] = flag_2
		[9] = BladeClash
		[10] = BendPitch
		[11] = SwordSim
		[12] = Pose
		[13] = swordSim
		[14] = zero
		[15] = zero_4
		[16] = state_table
		[17] = value_7
		[18] = amount_10
		[19] = UIState
	--]]
	if position ~= nil and not (flag_9 or stateTableState) then
		leaveSwing()
		local vector3_4 = position_5.CFrame:VectorToObjectSpace(param_22)

		if value_8 then
			local position_5 = flag_20
		else
			local position_5 = HipSwap.mirrored(flag_2)
		end

		local Y_5, Z

		if position_5 then
			local position_5 = -vector3_4.X
			Y_5 = vector3_4.Y
			Z = vector3_4.Z
			vector3_4 = Vector3.new(position_5, Y_5, Z)
		end

		local v_137

		if flag_74 == 2 then
			Y_5 = -vector3_4.X
			local value_88, amount_23 = BladeClash.knockOf(Vector3.new(Y_5, vector3_4.Y, vector3_4.Z), BendPitch.Yaw, BendPitch.Pitch, param_23, param_25)
			SwordSim.knock(BendPitch, value_88, amount_23, param_24, flag_73)
			amount_23, value_88 = Pose.dualAim(swordSim.AimYaw, swordSim.AimPitch)
			local vector2_19 = Vector2.new(BendPitch.AimYaw - amount_23, BendPitch.AimPitch - value_88)
		else
			local amount_23, value_88 = BladeClash.knockOf(vector3_4, swordSim.Yaw, swordSim.Pitch, param_23, param_25)
			SwordSim.knock(swordSim, amount_23, value_88, param_24, flag_73)

			if flag_73 then
				v_137 = math.max(swordSim.PitchMin, -0.9599310885968813)
				Z = math.min(swordSim.PitchMax, 1.2217304763960306)
				local vector2_20 = Vector2.new(math.clamp(swordSim.AimYaw, swordSim.YawMin, swordSim.YawMax), (math.clamp(swordSim.AimPitch, v_137, Z)))
			end
		end

		state_table = nil
		value_7 = 0
		local amount_23 = amount_10
		local value_88 = UIState.now() + 0.2
		amount_10 = math.min(amount_23, value_88)
	end
end

local function knock(self_9: vector, param_26: number, param_27: number, param_28: boolean, param_29: number?, param_30: number?) --[[ Line: 2093 ]]
	--[[
	Upvalues:
		[1] = entryState
		[2] = value_2
		[3] = entryTable
		[4] = knockOwn
	--]]
	local entry_6 = entryState
	local v_138 = os.clock()
	entry_6[param_29 or 1] = entryTable[param_29 or 1]
	value_2 = v_138
	knockOwn(self_9, param_26, param_27, param_28, param_29, param_30)
end
canCalmDrawTable.knock = knock

local function alignEdge(self_10: vector, value_89: number) --[[ Line: 2100 ]]
	--[[
	Upvalues:
		[1] = position
		[2] = X
		[3] = amount_3
		[4] = flag_9
		[5] = value_8
		[6] = flag_20
		[7] = HipSwap
		[8] = flag_2
		[9] = Body
		[10] = swordSim
	--]]
	if position == nil then
		return
	else
		X = self_10
		amount_3 = os.clock() + value_89

		if not flag_9 then
			local vector3_5 = position_6.CFrame:VectorToObjectSpace(self_10)

			if value_8 then
				local position_6 = flag_20
			else
				local position_6 = HipSwap.mirrored(flag_2)
			end

			if position_6 then
				local position_6 = -vector3_5.X
				local Y_6 = vector3_5.Y
				local Z_2 = vector3_5.Z
				vector3_5 = Vector3.new(position_6, Y_6, Z_2)
			end

			local Z_2 = Body.bladeDirection(swordSim.Yaw, swordSim.Pitch)
			local Y_6 = vector3_5 - Z_2 * vector3_5:Dot(Z_2)

			if Y_6.Magnitude > 0.1 then
				swordSim.Roll = Body.rollForMotion(swordSim.Yaw, swordSim.Pitch, Y_6)
			end
		end
	end
end
canCalmDrawTable.alignEdge = alignEdge

local function hitStop(self_11: number) --[[ Line: 2119 ]]
	--[[
	Upvalues:
		[1] = amount_2
		[2] = UIState
	--]]
	local amount_24 = amount_2
	local v_139 = UIState.now() + self_11
	amount_2 = math.max(amount_24, v_139)
end
canCalmDrawTable.hitStop = hitStop

local function killed() --[[ Line: 2130 ]]
	--[[
	Upvalues:
		[1] = PhaseTable
		[2] = stateTableState
		[3] = UIState
		[4] = SwordConfig
	--]]
	if PhaseTable then
		PhaseTable.Killed = true
	elseif stateTableState and (stateTableState.Iai and not stateTableState.Killed) then
		local value_90 = UIState.now()
		stateTableState.Start = value_90 - (value_90 - stateTableState.Start) / SwordConfig.Iai.KillFlick
		stateTableState.Killed = true
	end
end
canCalmDrawTable.killed = killed

local function bladeInBody(param_31: vector, param_32: vector) --[[ Line: 2145 ]]
	--[[
	Upvalues:
		[1] = HitGuess
		[2] = Geometry
	--]]
	for index_7, Boxes in HitGuess.near() do
		for index_8, entry_7 in {
			0.35,
			0.6,
			0.85,
			1
		} do
			local flag_75 = param_31:Lerp(param_32, entry_7)

			for index_9, Half in Boxes.Boxes do
				if not Geometry.inside(flag_75, Half.CFrame, Half.Half) then
					continue
				end

				return true
			end
		end
	end

	return false
end

local function poiseOf(Poise: userdata?) --[[ Line: 2160 ]]
	--[[
	Upvalues:
		[1] = SwordConfig
	--]]
	if Poise then
		Poise = Poise:GetAttribute("Poise")
	end

	return type(Poise) ~= "number" and 1 or Poise / SwordConfig.Poise.Max
end

local function alongBlade(value_91: vector, value_92: vector, value_93: vector) --[[ Line: 2166 ]]
	local value_94 = value_92 - value_91
	local value_95 = value_94:Dot(value_94)

	if value_95 <= 1e-6 then
		return 0
	end

	local v_140 = (value_93 - value_91):Dot(value_94) / value_95
	return math.clamp(v_140, 0, 1)
end

local function heldOf(flag_76: userdata, Cutting, value_96: number) --[[ Line: 2182 ]]
	--[[
	Upvalues:
		[1] = BladeClash
		[2] = SwordConfig
		[3] = RemotePoses
	--]]
	if not Cutting.Cutting or (flag_76:GetAttribute("DrawStyle") ~= "Iai" or not BladeClash.atCutEnd(Cutting, true)) then
		return 0
	end

	local Cutting_2 = RemotePoses.get(flag_76, value_96 - SwordConfig.Iai.HoldBlocks)

	if Cutting_2 and Cutting_2.Cutting then
		local flag_77 = Cutting_2.Arc - Cutting.Arc

		if math.abs(flag_77) < 0.001 then
			return v_5
		end
	end

	return 0
end

local function predictClash(delta: userdata, value_97: vector, value_98: vector, param_33: number, flag_78: number?) --[[ Line: 2194 ]]
	--[[
	Upvalues:
		[1] = flag_8
		[2] = v_u_2
		[3] = BladeBase_2
		[4] = value_3
		[5] = CollectionService
		[6] = flag_2
		[7] = RemotePoses
		[8] = Body
		[9] = Weapons
		[10] = Geometry
		[11] = SwordConfig
		[12] = entry
		[13] = Clash
		[14] = Pose
		[15] = BendPitch
		[16] = swordSim
		[17] = BladeClash
		[18] = SwordSim
		[19] = PhaseTable
		[20] = UIState
		[21] = amount_12
		[22] = flag_18
		[23] = heldOf
		[24] = entryState
		[25] = value_2
		[26] = knockOwn
		[27] = flag_7
		[28] = collection
	--]]
	if flag_78 == 2 then
		local BladeBase_3 = BladeBase_2
		local value_99 = value_3
	end

	if flag_8 ~= nil and v_u_2 ~= nil then
		local value_100 = workspace:GetServerTimeNow()
		local value_101 = os.clock()

		for index_10, entry_8 in CollectionService:GetTagged("Fighter") do
			if entry_8 == flag_2 then
				continue
			end

			local HumanoidRootPart = entry_8:FindFirstChild("HumanoidRootPart")
			local humanoid = entry_8:FindFirstChildOfClass("Humanoid")

			if HumanoidRootPart ~= nil and (humanoid ~= nil and (humanoid.Health > 0 and (HumanoidRootPart.Position - delta.Position).Magnitude <= 14)) then
				humanoid = RemotePoses.get(entry_8, value_100)

				if humanoid ~= nil and not humanoid.Sheathed then
					local v_141 = Body.holding(entry_8, Body.readCuts(entry_8))
					local v_142 = Body.bladeLength(entry_8)
					local v_143 = Weapons.of(entry_8)
					local DrawStyle = entry_8:GetAttribute("DrawStyle")
					local BladeBase_4 = Body.solve(humanoid, v_141, v_142, v_143, DrawStyle)
					local collectionState = {}
					local valueTable

					if BladeBase_4.HasSword then
						valueTable = { BladeBase_4.BladeBase, BladeBase_4.BladeTip, 1 }
						table.insert(collectionState, valueTable)
					end

					if BladeBase_4.Second and BladeBase_4.Second.HasSword then
						valueTable = { BladeBase_4.Second.BladeBase, BladeBase_4.Second.BladeTip, 2 }
						table.insert(collectionState, valueTable)
					end

					for index_11, collectionData in collectionState do
						valueTable = HumanoidRootPart.CFrame * collectionData[1]
						BladeBase_4 = HumanoidRootPart.CFrame * collectionData[2]
						local value_102, v_144 = Geometry.bladesCrossed(Body.hiltEnd(BladeBase_3, value_99), value_99, Body.hiltEnd(value_97, value_98), value_98, Body.hiltEnd(valueTable, BladeBase_4), BladeBase_4, SwordConfig.Blade.Radius)

						if not value_102 or (not v_144 or value_101 - (entry[entry_8] or (-1 / 0)) <= Clash.PairCooldown) then
							continue
						end

						entry[entry_8] = value_101
						value_102 = math.max(param_33, 0.004166666666666667)
						local BladeBase_5 = value_98 - value_97
						local Sheathed_3 = BladeBase_5:Dot(BladeBase_5)

						if Sheathed_3 > 1e-6 then
							local amount_25 = (v_144 - value_97):Dot(BladeBase_5) / Sheathed_3
							Sheathed_3 = math.clamp(amount_25, 0, 1)
						else
							Sheathed_3 = 0
						end

						local amount_25 = BladeBase_4 - valueTable
						BladeBase_5 = amount_25:Dot(amount_25)

						if BladeBase_5 > 1e-6 then
							local v_146 = (v_144 - valueTable):Dot(amount_25) / BladeBase_5
							amount_25 = math.clamp(v_146, 0, 1)
						else
							amount_25 = 0
						end

						local v_146 = (value_97:Lerp(value_98, Sheathed_3) - BladeBase_3:Lerp(value_99, Sheathed_3)) / value_102
						Sheathed_3 = RemotePoses.get(entry_8, value_100 - 0.03333333333333333)

						if Sheathed_3 and not Sheathed_3.Sheathed then
							BladeBase_5 = Body.solve(Sheathed_3, v_141, v_142, v_143, DrawStyle)
							local v_159 = BladeBase_5.BladeBase
							local v_154 = BladeBase_5.BladeTip

							if collectionData[3] == 2 and BladeBase_5.Second then
								v_159 = BladeBase_5.Second.BladeBase
								v_154 = BladeBase_5.Second.BladeTip
							end

							BladeBase_5 = HumanoidRootPart.CFrame * v_159
							local value_103 = HumanoidRootPart.CFrame * v_154
							local v_149 = (valueTable:Lerp(BladeBase_4, amount_25) - BladeBase_5:Lerp(value_103, amount_25)) * 30
							value_103 = Pose.turn(Sheathed_3, humanoid) * 30
						else
							local v_159 = 0
							local v_154 = Vector3.new(0, 0, 0)
						end

						Sheathed_3 = v_154 + HumanoidRootPart:GetVelocityAtPosition(v_144)

						if flag_78 == 2 then
							local v_154 = BendPitch
						else
							local v_154 = swordSim
						end

						amount_25 = BladeClash.fromHands(value_97, value_98, v_144)
						local state_table_3 = {
							["Yaw"] = nil,
							["Pitch"] = nil,
							["LookAt"] = nil,
							["Roll"] = nil,
							["Yaw2"] = nil,
							["Pitch2"] = nil,
							["Roll2"] = nil,
							["Sheathed"] = nil,
							["Cutting"] = nil,
							["BendYaw"] = nil,
							["BendPitch"] = nil,
							["BendYaw2"] = nil,
							["BendPitch2"] = nil,
							["withSecond"] = nil,
							["Velocity"] = v_146,
							["Dir"] = (value_98 - value_97).Unit,
							["Radius"] = amount_25,
							["Guard"] = v_154.Guard,
							["Speed"] = SwordSim.speed(v_154)
						}
						local v_154 = flag_2

						if v_154 then
							v_154 = v_154:GetAttribute("Poise")
						end

						state_table_3.Poise = type(v_154) ~= "number" and 1 or v_154 / SwordConfig.Poise.Max
						local v_155 = PhaseTable ~= nil
						local v_156 = flag_2

						if v_156 then
							v_156 = flag_2:GetAttribute("DrawStyle")
						end

						state_table_3.Cutting = BladeClash.drawCutting(v_155, v_156, (not PhaseTable or PhaseTable.Phase ~= "Hold") and 0 or UIState.now() - PhaseTable.Start)
						state_table_3.Wiping = amount_12 > 0

						if flag_2 == nil or flag_2:GetAttribute("DrawStyle") ~= "Dual" then
							v_156 = false
						else
							v_156 = not flag_18
						end

						state_table_3.Dual = v_156
						v_156 = flag_2

						if v_156 then
							v_156 = flag_2:GetAttribute("DrawStyle")
						end

						state_table_3.Style = v_156
						state_table_3.Single = Body.isSingleKatana(flag_2)
						state_table_3.Firm = Body.clashFirm(flag_2)

						if flag_2 == nil then
							v_156 = false
						else
							v_156 = Body.loneByInjury(Body.readCuts(flag_2))
						end

						state_table_3.Lone = v_156
						state_table_3.Blocks = Weapons.blocksDraws(Weapons.of(flag_2))
						v_156 = {
							["Yaw"] = nil,
							["Pitch"] = nil,
							["LookAt"] = nil,
							["Roll"] = nil,
							["Yaw2"] = nil,
							["Pitch2"] = nil,
							["Roll2"] = nil,
							["Sheathed"] = nil,
							["Cutting"] = nil,
							["BendYaw"] = nil,
							["BendPitch"] = nil,
							["BendYaw2"] = nil,
							["BendPitch2"] = nil,
							["withSecond"] = nil,
							["Velocity"] = Sheathed_3,
							["Dir"] = (BladeBase_4 - valueTable).Unit,
							["Radius"] = BladeClash.fromHands(valueTable, BladeBase_4, v_144),
							["Guard"] = humanoid.Guard,
							["Speed"] = v_159
						}

						if entry_8 then
							local v_159 = entry_8:GetAttribute("Poise")
						else
							local v_159 = entry_8
						end

						v_156.Poise = type(v_159) ~= "number" and 1 or v_159 / SwordConfig.Poise.Max
						v_156.Cutting = BladeClash.drawCutting(humanoid.Cutting, DrawStyle, (heldOf(entry_8, humanoid, value_100)))
						v_156.Wiping = humanoid.Wipe > 0
						v_156.Dual = humanoid.Dual
						v_156.Style = entry_8:GetAttribute("DrawStyle")
						v_156.Single = Body.isSingleKatana(entry_8)
						v_156.Firm = Body.clashFirm(entry_8)
						v_156.Lone = Body.loneByInjury(Body.readCuts(entry_8))
						v_156.Blocks = Weapons.blocksDraws(Weapons.of(entry_8))
						local v_159 = BladeClash.resolve(state_table_3, v_156)

						if not v_159.Through then
							v_156 = entryState
							local v_160 = (value_98 - value_99) / value_102
							value_102 = os.clock()
							v_156[flag_78 or 1] = v_160
							value_2 = value_102
							knockOwn(v_159.Knock, amount_25, v_159.Recover, v_159.Settle, flag_78, v_159.Most)
							flag_7 = true
						end

						for index_12, collection_4 in collection do
							task.spawn(collection_4, v_144, entry_8)
						end

						return
					end
				end
			end
		end
	end
end

local function updateSecond(delta_2: userdata, Second_2, value_104: number, flag_79: boolean) --[[ Line: 2314 ]]
	--[[
	Upvalues:
		[1] = BladeBase_2
		[2] = value_3
		[3] = BendPitch
		[4] = bladeInBody
		[5] = SwordSim
		[6] = Steer
		[7] = swordSim
		[8] = predictClash
		[9] = entryTable
	--]]
	local v_161 = Second_2.Second

	if v_161 == nil or not v_161.HasSword then
		BladeBase_2 = nil
		value_3 = nil
	else
		local v_162 = delta_2.CFrame * v_161.BladeBase
		local value_105 = delta_2.CFrame * v_161.BladeTip
		local v_163

		if flag_79 then
			v_161 = BendPitch.Stuck
			local BendPitch_4 = BendPitch
			v_163 = bladeInBody(v_162, value_105)

			if v_163 then
				v_163 = v_161 or (BendPitch.Thrust > 0.3 and true or SwordSim.speed(BendPitch) < Steer.StuckBelow)
			end

			BendPitch_4.Stuck = v_163

			if BendPitch.Stuck and not v_161 then
				BendPitch.VX = BendPitch.VX * Steer.StuckBite
				BendPitch.VY = BendPitch.VY * Steer.StuckBite
			end
		end

		v_161 = SwordSim.speed

		if flag_79 then
			v_163 = BendPitch
		else
			v_163 = swordSim
		end

		if v_161(v_163) > 1 then
			predictClash(delta_2, v_162, value_105, value_104, 2)
		end

		if value_3 then
			entryTable[2] = (value_105 - value_3) / math.max(value_104, 0.004166666666666667)
		end

		BladeBase_2 = v_162
		value_3 = value_105
	end
end

local function finishShed() --[[ Line: 2342 ]]
	--[[
	Upvalues:
		[1] = zero_5
		[2] = flag_9
		[3] = flag_10
		[4] = v_u_5
		[5] = StartTable
		[6] = flag_16
		[7] = value_5
		[8] = value_6
		[9] = swordSim
		[10] = BendPitch
		[11] = zero
		[12] = flag_2
		[13] = flag_18
		[14] = SwordSim
		[15] = Body
		[16] = value_8
		[17] = flag_20
		[18] = HipSwap
		[19] = text_2
		[20] = zero_4
		[21] = flag_3
		[22] = idleAim
		[23] = value_7
		[24] = amount_10
		[25] = UIState
		[26] = v_u_6
		[27] = RecoverTime
		[28] = SwordConfig
		[29] = flag_8
		[30] = v_u_2
		[31] = BladeBase_2
		[32] = value_3
		[33] = sendPose
		[34] = amount
	--]]
	zero_5 = nil
	flag_9 = false
	flag_10 = false
	v_u_5 = false
	StartTable = nil
	flag_16 = 0
	value_5 = nil
	value_6 = 1

	if flag_2 == nil or flag_2:GetAttribute("DrawStyle") ~= "Dual" then
		local swordSim_13 = false
	else
		local swordSim_13 = not flag_18
	end

	if swordSim_13 then
		local swordSim_13 = SwordSim.newDual()
	else
		local swordSim_13 = SwordSim.new()
	end

	local v_164 = SwordSim.newDual()
	swordSim = swordSim_13
	BendPitch = v_164
	zero = Vector2.zero

	if value_8 then
		v_164 = flag_20
	else
		v_164 = HipSwap.mirrored(flag_2)
	end

	if v_164 then
		v_164 = Body.mirrorHands(text_2)
	else
		v_164 = text_2
	end

	local swordSim_13 = Body.shedEnd(v_164)
	local Yaw_2 = swordSim_13.Yaw
	v_164 = swordSim_13.Pitch
	SwordSim.place(swordSim, Yaw_2, v_164)
	SwordSim.setAim(swordSim, Yaw_2, v_164)
	swordSim.Roll = swordSim_13.Roll
	local v_165 = math.max(swordSim.PitchMin, -0.9599310885968813)
	local v_166 = math.min(swordSim.PitchMax, 1.2217304763960306)
	local vector2_21 = Vector2.new(math.clamp(swordSim_13.Yaw, swordSim.YawMin, swordSim.YawMax), (math.clamp(swordSim_13.Pitch, v_165, v_166)))

	if not flag_3 then
		SwordSim.setAim(swordSim, idleAim())
	end

	value_7 = UIState.now()
	amount_10 = 0
	local v_167 = UIState.now() + SwordConfig.OneHand.RecoverTime
	v_u_6 = v_167
	RecoverTime = SwordConfig.OneHand.RecoverTime
	flag_8 = nil
	v_u_2 = nil
	BladeBase_2 = nil
	value_3 = nil
	sendPose()
	amount = 0
end

local function becameLone() --[[ Line: 2367 ]]
	--[[
	Upvalues:
		[1] = value_8
		[2] = flag_19
		[3] = v_u_5
		[4] = flag_12
		[5] = flag_13
		[6] = value_4
		[7] = amount_13
		[8] = flag_11
		[9] = Phase
		[10] = collectionTable
		[11] = flag_9
		[12] = flag_10
		[13] = value_5
		[14] = StartTable
		[15] = flag_16
		[16] = value_6
		[17] = v_u_3
		[18] = v_u_4
		[19] = text
		[20] = SwordConfig
		[21] = zero_5
		[22] = UIState
		[23] = Sheath
		[24] = sendPose
		[25] = amount
		[26] = leaveSwing
		[27] = state_table
		[28] = stateTableState
		[29] = amount_10
		[30] = amount_12
		[31] = value_7
		[32] = flag_3
		[33] = SwordSim
		[34] = swordSim
		[35] = idleAim
		[36] = flag_2
		[37] = text_2
		[38] = BendPitch
		[39] = zero
		[40] = flag_18
		[41] = Pose
		[42] = Steer
		[43] = zero_4
		[44] = v_u_6
		[45] = RecoverTime
	--]]
	value_8 = nil
	flag_19 = nil
	v_u_5 = false
	flag_12 = false
	flag_13 = nil
	value_4 = nil
	amount_13 = nil
	flag_11 = false
	Phase = nil
	table.clear(collectionTable)
	local Roll_2, Pitch_3, Yaw_3

	if flag_9 then
		if flag_10 then
			Roll_2 = value_5 == nil
		end

		StartTable = nil
		value_5 = nil
		flag_10 = true
		flag_16 = 0
		value_6 = 1
		v_u_3 = Vector2.zero
		v_u_4 = Vector2.zero
		text = "Side"
		Pitch_3 = UIState.now()

		if not Roll_2 then
			local v_168 = math.max(Yaw_3, Sheath.TakeHoldTime)
		end

		zero_5 = Pitch_3 + SwordConfig.OneHand.TakeTime
	else
		leaveSwing()
		state_table = nil

		if stateTableState then
			if stateTableState.Lone then
				amount_10 = 0
			end

			stateTableState = nil
			amount_12 = 0
			value_7 = 0

			if not flag_3 then
				SwordSim.setAim(swordSim, idleAim())
			end
		end

		if flag_2 and flag_2:GetAttribute("DrawStyle") == "Dual" then
			Yaw_3 = swordSim.Yaw
			Pitch_3 = swordSim.Pitch
			Roll_2 = swordSim.Roll

			if text_2 == "Left" then
				local v_169 = -BendPitch.Yaw
				Pitch_3 = BendPitch.Pitch
				local v_170 = -BendPitch.Roll
			end

			if flag_2 == nil or flag_2:GetAttribute("DrawStyle") ~= "Dual" then
				local swordSim_14 = false
			else
				local swordSim_14 = not flag_18
			end

			if swordSim_14 then
				local swordSim_14 = SwordSim.newDual()
			else
				local swordSim_14 = SwordSim.new()
			end

			local v_171 = SwordSim.newDual()
			swordSim = swordSim_14
			BendPitch = v_171
			zero = Vector2.zero
			local v_172 = Pose.wrap(Yaw_3)
			local v_173 = -Steer.YawLimit
			local swordSim_14 = math.clamp(v_172, v_173, Steer.YawLimitRight)
			v_173 = math.clamp(Pitch_3, Steer.PitchMin, Steer.PitchMax)
			SwordSim.place(swordSim, swordSim_14, v_173)
			SwordSim.setAim(swordSim, swordSim_14, v_173)
			swordSim.Roll = Roll_2
			local v_174 = math.max(swordSim.PitchMin, -0.9599310885968813)
			local v_175 = math.min(swordSim.PitchMax, 1.2217304763960306)
			local vector2_22 = Vector2.new(math.clamp(swordSim_14, swordSim.YawMin, swordSim.YawMax), (math.clamp(v_173, v_174, v_175)))
		end

		value_7 = 0
		amount_10 = 0
		local v_176 = UIState.now() + SwordConfig.OneHand.RecoverTime
		v_u_6 = v_176
		RecoverTime = SwordConfig.OneHand.RecoverTime
	end

	sendPose()
	amount = 0
end

local function updateSwap() --[[ Line: 2419 ]]
	--[[
	Upvalues:
		[1] = flag_2
		[2] = value_8
		[3] = stateTableTable
		[4] = UIState
		[5] = HipSwap
		[6] = capturedVar_u_7
		[7] = sendPose
		[8] = amount
		[9] = v_u_3
		[10] = v_u_4
		[11] = text
	--]]
	if flag_2 == nil or value_8 == nil then
		value_8 = nil
		return
	elseif stateTableTable then
		value_8 = UIState.now() - stateTableTable * HipSwap.timeFor(flag_2)
		return
	else
		local flag_80 = UIState.now() - value_106
		local value_106 = value_107:GetAttribute(HipSwap.ATTRIBUTE) ~= capturedVar_u_7
		local flag_81 = value_107:GetAttribute(HipSwap.STARTED) ~= nil

		if flag_81 or (value_106 or flag_80 <= 1.2) then
			local value_107 = HipSwap.timeFor(flag_2)

			if value_107 <= flag_80 then
				v_u_3 = Vector2.zero
				v_u_4 = Vector2.zero
			end

			if value_106 and value_107 <= flag_80 or not flag_81 and value_107 + 2 <= flag_80 then
				value_8 = nil
				text = "Side"
				sendPose()
				amount = 0
			end
		else
			value_8 = nil
			sendPose()
			amount = 0
		end
	end
end

local function swapAllowed() --[[ Line: 2454 ]]
	--[[
	Upvalues:
		[1] = flag_2
		[2] = position
		[3] = Health
		[4] = flag_9
		[5] = value_5
		[6] = StartTable
		[7] = flag_12
		[8] = flag_13
		[9] = zero_5
		[10] = flag_18
		[11] = UIState
		[12] = swordWait_2
		[13] = HipSwap
	--]]
	local flag_82

	if flag_2 == nil or (position == nil or Health == nil) then
		flag_82 = false
	else
		flag_82 = Health.Health > 0
	end

	local flag_83 = flag_82 and (flag_9 and (value_5 == nil and (StartTable == nil and not flag_12))) and (flag_13 == nil and zero_5 == nil and not (flag_18 or UIState.inputBlocked() or (UIState.Shamisen or UIState.Forging)))

	if flag_83 then
		if swordWait_2() <= 0 then
			flag_83 = HipSwap.blocked(flag_2) == nil
		else
			flag_83 = false
		end
	end

	return flag_83
end

local function canHipSwap() --[[ Line: 2462 ]]
	--[[
	Upvalues:
		[1] = value_8
		[2] = flag_19
		[3] = swapAllowed
	--]]
	local flag_84 = value_8 == nil and flag_19 == nil

	if flag_84 then
		flag_84 = swapAllowed()
	end

	return flag_84
end
canCalmDrawTable.canHipSwap = canHipSwap

local function beginSwap() --[[ Line: 2468 ]]
	--[[
	Upvalues:
		[1] = HipSwap_2
		[2] = flag_2
		[3] = capturedVar_u_7
		[4] = HipSwap
		[5] = flag_20
		[6] = v_u_5
		[7] = flag_11
		[8] = collectionTable
		[9] = v_u_3
		[10] = v_u_4
		[11] = value_8
		[12] = UIState
		[13] = sendPose
		[14] = amount
	--]]
	if HipSwap_2 ~= nil and flag_2 ~= nil then
		capturedVar_u_7 = v_6:GetAttribute(HipSwap.ATTRIBUTE)
		flag_20 = HipSwap.mirrored(v_6)
		v_u_5 = false
		flag_11 = false
		table.clear(collectionTable)
		v_u_3 = v_u_4
		value_8 = UIState.now()
		v_7:FireServer()
		sendPose()
		amount = 0
	end
end

local function canHandSwap() --[[ Line: 2488 ]]
	--[[
	Upvalues:
		[1] = HandSwap
		[2] = flag_2
		[3] = Body
		[4] = position
		[5] = Health
		[6] = flag_9
		[7] = text_2
		[8] = UIState
		[9] = amount_11
		[10] = SwordConfig
	--]]
	local flag_85

	if HandSwap == nil then
		flag_85 = false
	else
		if flag_2 == nil then
			flag_85 = false
		else
			flag_85 = Body.isOneHandStyle(flag_2)
		end

		if flag_85 then
			if flag_2 == nil then
				flag_85 = false
			else
				local flag_86

				if flag_2 == nil or (position == nil or Health == nil) then
					flag_86 = false
				else
					flag_86 = Health.Health > 0
				end

				flag_85 = flag_86 and not flag_9 and (text_2 ~= "None" and (Body.hands(Body.readCuts(flag_2)) == "Both" and not UIState.inputBlocked()))

				if flag_85 then
					if flag_2:GetAttribute("InDojo") == true then
						flag_85 = false
					else
						flag_86 = UIState.now() - amount_11
						flag_85 = math.max(SwordConfig.TachiOne.Gap, SwordConfig.TachiOne.SwapTime) <= flag_86
					end
				end
			end
		end
	end

	return flag_85
end
canCalmDrawTable.canHandSwap = canHandSwap

local function handSwap() --[[ Line: 2505 ]]
	--[[
	Upvalues:
		[1] = HandSwap
		[2] = canCalmDrawTable
		[3] = amount_11
		[4] = UIState
	--]]
	local HandSwap_2 = HandSwap

	if HandSwap_2 == nil or not canCalmDrawTable.canHandSwap() then
		return false
	end

	amount_11 = UIState.now()
	HandSwap_2:FireServer()
	return true
end
canCalmDrawTable.handSwap = handSwap

local function hipSwap() --[[ Line: 2520 ]]
	--[[
	Upvalues:
		[1] = HipSwap_2
		[2] = canCalmDrawTable
		[3] = flag_10
		[4] = v_u_5
		[5] = v_u_3
		[6] = text
		[7] = amount_7
		[8] = UIState
		[9] = Sheath
		[10] = flag_19
		[11] = collectionTable
		[12] = sendPose
		[13] = amount
		[14] = beginSwap
	--]]
	if HipSwap_2 == nil or not canCalmDrawTable.canHipSwap() then
		return false
	end

	if flag_10 then
		beginSwap()
		return true
	end

	flag_10 = true
	v_u_5 = false
	v_u_3 = Vector2.zero
	text = "Side"
	amount_7 = UIState.now() + Sheath.EquipDelay
	flag_19 = UIState.now() + Sheath.TakeHoldTime
	table.clear(collectionTable)
	sendPose()
	amount = 0
	return true
end
canCalmDrawTable.hipSwap = hipSwap

local function swapping() --[[ Line: 2540 ]]
	--[[
	Upvalues:
		[1] = value_8
		[2] = flag_19
	--]]
	return value_8 ~= nil and true or flag_19 ~= nil
end
canCalmDrawTable.swapping = swapping

local function updatePeek() --[[ Line: 2554 ]]
	--[[
	Upvalues:
		[1] = Phase
		[2] = SwordConfig
		[3] = UIState
		[4] = Sheath
		[5] = Weapons
		[6] = flag_2
		[7] = outsideRing
		[8] = flag_18
		[9] = flag_16
		[10] = sendPose
		[11] = amount
		[12] = flag_14
		[13] = param
		[14] = flag_12
		[15] = v_u_3
		[16] = text
		[17] = Body
		[18] = collectionTable
	--]]
	local Phase_4 = Phase
	local HalfDraw = SwordConfig.Iai.HalfDraw
	local flag_87 = UIState.now()
	local value_108 = Sheath.QuietSlide / Weapons.feel(Weapons.of(flag_2), "Slide")
	local Forging_6 = UIState.Forging or outsideRing()
	local flag_88

	if not Forging_6 then
		if flag_2 == nil or flag_2:GetAttribute("DrawStyle") ~= "Iai" then
			flag_88 = false
		else
			flag_88 = not flag_18
		end

		Forging_6 = not flag_88
	end

	if Phase_4.Phase == "Lift" then
		Phase_4.Phase = "Out"
		Phase_4.Start = flag_87
	end

	if Phase_4.Phase == "Out" then
		local v_177 = (flag_87 - Phase_4.Start) / value_108
		flag_16 = math.min(HalfDraw.Share, v_177)

		if flag_16 >= HalfDraw.Share or Forging_6 then
			Phase_4.Phase = "Show"
			Phase_4.Start = flag_87
			sendPose()
			amount = 0
		end
	end

	if Phase_4.Phase == "Show" then
		if not Forging_6 and (flag_87 - Phase_4.Start < HalfDraw.Show or (flag_14 or param)) then
			return
		end

		Phase_4.Phase = "In"
		Phase_4.Start = flag_87
		Phase_4.From = flag_16
		sendPose()
		amount = 0
	end

	if Phase_4.Phase == "In" then
		local v_178 = Phase_4.From - (flag_87 - Phase_4.Start) / value_108
		flag_16 = math.max(0, v_178)

		if flag_16 <= 0 then
			Phase = nil
			flag_12 = false
			v_u_3 = Phase_4.Hand

			if flag_2 == nil or flag_2:GetAttribute("DrawStyle") ~= "Dual" then
				flag_87 = false
			else
				flag_87 = not flag_18
			end

			text = Body.drawStance(v_u_3.X, v_u_3.Y, flag_87)
			table.clear(collectionTable)
			sendPose()
			amount = 0
		end
	end
end

local function updateSheathed(value_109: number) --[[ Line: 2589 ]]
	--[[
	Upvalues:
		[1] = flag_19
		[2] = UIState
		[3] = swapAllowed
		[4] = beginSwap
		[5] = value_8
		[6] = updateSwap
		[7] = flag_8
		[8] = v_u_2
		[9] = BladeBase_2
		[10] = value_3
		[11] = zero_5
		[12] = SwordConfig
		[13] = entryData
		[14] = flag_16
		[15] = v_u_3
		[16] = v_u_4
		[17] = finishShed
		[18] = value_5
		[19] = amount_9
		[20] = Sheath
		[21] = value_6
		[22] = flag_10
		[23] = flag_11
		[24] = flag_2
		[25] = flag_18
		[26] = v_u_5
		[27] = flag_5
		[28] = flag_3
		[29] = collectionTable
		[30] = amount_13
		[31] = flag_13
		[32] = sendPose
		[33] = amount
		[34] = StartTable
		[35] = Body
		[36] = finishSlide
		[37] = flag_12
		[38] = value_4
		[39] = text
		[40] = amount_4
		[41] = Phase
		[42] = updatePeek
		[43] = startDraw
		[44] = amount_7
		[45] = zero_2
		[46] = amount_8
		[47] = Steer
		[48] = trySwipe
	--]]
	if flag_19 and flag_19 <= UIState.now() then
		flag_19 = nil

		if swapAllowed() then
			beginSwap()
		end
	end

	if value_8 then
		updateSwap()
		flag_8 = nil
		v_u_2 = nil
		BladeBase_2 = nil
		value_3 = nil
		return
	end

	local value_110, flag_89, v_179

	if zero_5 then
		value_110 = (UIState.now() - zero_5) / SwordConfig.OneHand.ShedTime

		if entryData then
			zero_5 = UIState.now() - entryData * SwordConfig.OneHand.ShedTime
		end

		flag_16 = math.clamp(value_110, 0, 1)
		v_u_3 = Vector2.zero
		v_u_4 = Vector2.zero

		if value_110 >= 1 then
			finishShed()
		end

		flag_8 = nil
		v_u_2 = nil
		BladeBase_2 = nil
		value_3 = nil
		return
	end

	local flag_90

	if value_5 then
		value_110 = (UIState.now() - value_5) * amount_9 - Sheath.BringTime
		v_179 = value_110 - Sheath.AlignTime

		if value_110 <= 0 then
			flag_16 = 1
			value_6 = 0
		elseif v_179 <= 0 then
			flag_89 = value_110 / Sheath.AlignTime
			flag_16 = 1 - 0.08 * flag_89
			value_6 = flag_89
		else
			flag_89 = 1 - v_179 / Sheath.SlideInTime
			flag_16 = math.max(0, flag_89) * 0.92
			value_6 = 1
		end

		if flag_16 <= 0 then
			value_5 = nil
			flag_89 = not UIState.Forging

			if flag_89 then
				flag_89 = not flag_11
			end

			flag_11 = false

			if flag_89 then
				if flag_2 == nil or flag_2:GetAttribute("DrawStyle") ~= "Iai" then
					flag_89 = false
				else
					flag_89 = not flag_18
				end

				if flag_89 then
					v_u_4 = v_u_3
					flag_89 = flag_5

					if flag_89 then
						flag_89 = flag_3
					end

					table.clear(collectionTable)

					if flag_89 and amount_13 then
						flag_13 = amount_13
					end
				end
			end

			amount_13 = nil
			sendPose()
			amount = 0
		end
	elseif StartTable then
		if StartTable.Two then
			flag_89, v_179 = Body.twoStepDraw(StartTable.Two, StartTable.Time, UIState.now() - StartTable.Start)
			flag_16 = flag_89
		else
			flag_89 = (UIState.now() - StartTable.Start) / StartTable.Time
			flag_16 = math.min(1, flag_89)
			v_179 = flag_16 >= 1
		end

		if v_179 then
			finishSlide()
			return
		end
	elseif flag_12 then
		if value_4 and value_4 <= UIState.now() then
			value_4 = nil
			v_u_3 = Body.calmHand()
			v_u_4 = v_u_3
			text = "Front"
			sendPose()
			amount = 0
		elseif value_4 == nil and amount_4 <= UIState.now() then
			if Phase then
				updatePeek()
			else
				flag_12 = false
				startDraw(0)
			end
		end
	elseif flag_13 then
		if amount_7 <= UIState.now() then
			v_179 = flag_13
			flag_13 = nil
			startDraw(v_179)
		end
	elseif flag_10 and (flag_3 and not UIState.inputBlocked()) and (value_8 == nil and flag_19 == nil) then
		v_179 = zero_2.Magnitude

		if v_179 < 0.3 then
			amount_8 = os.clock()
		elseif v_u_5 then
			if v_179 > 0.8 and os.clock() - amount_8 < 0.25 then
				amount_8 = (-1 / 0)
				trySwipe(Vector2.new(zero_2.X, -zero_2.Y), 1)
			end
		else
			v_u_3 = Body.inReach(v_u_3 + zero_2 * Steer.GamepadSpeed * UIState.Settings.PadBladeSensitivity * value_109)

			if flag_2 == nil or flag_2:GetAttribute("DrawStyle") ~= "Dual" then
				flag_90 = false
			else
				flag_90 = not flag_18
			end

			text = Body.drawStance(v_u_3.X, v_u_3.Y, flag_90)
		end
	end

	local zero_6, value_111

	if flag_10 then
		if flag_10 and not flag_3 then
			if flag_2 == nil or flag_2:GetAttribute("DrawStyle") ~= "Dual" then
				v_179 = false
			else
				v_179 = not flag_18
			end

			if v_179 and not (StartTable or (flag_12 or flag_13)) then
				flag_89 = 270 - Sheath.Cut.Lowest
				value_110 = math.rad(flag_89)
				local v_182 = Vector2.new(math.cos(value_110), (math.sin(value_110))) * Sheath.HandRange
			end
		end

		zero_6 = v_u_4
		value_111 = -Sheath.HandFollow * value_109
		v_u_4 = zero_6:Lerp(v_u_3, 1 - math.exp(value_111))
	else
		if value_5 then
			local flag_91

			if flag_2 == nil or flag_2:GetAttribute("DrawStyle") ~= "Iai" then
				flag_91 = false
			else
				flag_91 = not flag_18
			end

			if flag_91 then
				if flag_10 and not flag_3 then
					if flag_2 == nil or flag_2:GetAttribute("DrawStyle") ~= "Dual" then
						v_179 = false
					else
						v_179 = not flag_18
					end

					if v_179 and not (StartTable or (flag_12 or flag_13)) then
						flag_89 = 270 - Sheath.Cut.Lowest
						value_110 = math.rad(flag_89)
						local v_182 = Vector2.new(math.cos(value_110), (math.sin(value_110))) * Sheath.HandRange
					end
				end

				zero_6 = v_u_4
				value_111 = -Sheath.HandFollow * value_109
				v_u_4 = zero_6:Lerp(v_u_3, 1 - math.exp(value_111))
				flag_8 = nil
				v_u_2 = nil
				BladeBase_2 = nil
				value_3 = nil
				return
			end
		end

		if flag_10 and not flag_3 then
			if flag_2 == nil or flag_2:GetAttribute("DrawStyle") ~= "Dual" then
				v_179 = false
			else
				v_179 = not flag_18
			end

			if v_179 and not (StartTable or (flag_12 or flag_13)) then
				flag_89 = 270 - Sheath.Cut.Lowest
				value_110 = math.rad(flag_89)
				local v_182 = Vector2.new(math.cos(value_110), (math.sin(value_110))) * Sheath.HandRange
			end
		end

		zero_6 = v_u_4
		value_111 = -Sheath.HandFollow * value_109
		v_u_4 = zero_6:Lerp(Vector2.zero, 1 - math.exp(value_111))
	end

	flag_8 = nil
	v_u_2 = nil
	BladeBase_2 = nil
	value_3 = nil
end

local function update(self_12: number, value_112: number?) --[[ Line: 2723 ]]
	--[[
	Upvalues:
		[1] = position
		[2] = flag_2
		[3] = Health
		[4] = localPlayer
		[5] = Fighting
		[6] = flag_21
		[7] = amount_14
		[8] = flag_18
		[9] = swordWait_2
		[10] = letGoNow
		[11] = flag_9
		[12] = UIState
		[13] = outsideRing
		[14] = stateTableState
		[15] = amount_10
		[16] = amount_12
		[17] = value_7
		[18] = flag_3
		[19] = SwordSim
		[20] = swordSim
		[21] = idleAim
		[22] = sheathe
		[23] = flag_7
		[24] = HitGuess
		[25] = updateSheathed
		[26] = PhaseTable
		[27] = state_table
		[28] = updateSwing
		[29] = updateCut
		[30] = Body
		[31] = canCalmDrawTable
		[32] = Weapons
		[33] = predictClash
		[34] = v_u_2
		[35] = entryTable
		[36] = flag_8
		[37] = BladeBase_2
		[38] = value_3
		[39] = padSteer
		[40] = flag_4
		[41] = flag_5
		[42] = flag_15
		[43] = amount_5
		[44] = flag_17
		[45] = aimThrust
		[46] = Pose
		[47] = SwordConfig
		[48] = Steer
		[49] = zero_4
		[50] = value_8
		[51] = flag_20
		[52] = HipSwap
		[53] = text_2
		[54] = zero
		[55] = BendPitch
		[56] = amount_2
		[57] = amount_3
		[58] = X
		[59] = v_u_6
		[60] = RecoverTime
		[61] = Sheath
		[62] = updateWipe
		[63] = bladeInBody
		[64] = updateSecond
		[65] = BladeBase
		[66] = value_2
		[67] = entryState
		[68] = amount
		[69] = value
		[70] = sendPose
	--]]
	local BladeBase_6

	if flag_2 == nil or (position == nil or Health == nil) then
		BladeBase_6 = false
	else
		BladeBase_6 = Health.Health > 0
	end

	if BladeBase_6 and (position ~= nil and flag_2 ~= nil) then
		if localPlayer:GetAttribute("Peaceful") == true then
			BladeBase_6 = Fighting.of(v_13)
			local Forging_7 = Fighting.protects(BladeBase_6)

			if flag_21 and (not Forging_7 and (BladeBase_6.Peaceful == true and BladeBase_6.Duel == nil)) then
				amount_14 = workspace:GetServerTimeNow()
			end

			flag_21 = Forging_7
		else
			flag_21 = false
			amount_14 = (-1 / 0)
		end

		if not flag_18 and swordWait_2() > 0 then
			letGoNow()
		end

		local Forging_7 = flag_18 and not flag_9

		if Forging_7 then
			Forging_7 = UIState.Forging or outsideRing() or swordWait_2() > 0
		end

		if Forging_7 then
			if stateTableState then
				if stateTableState.Lone then
					amount_10 = 0
				end

				stateTableState = nil
				amount_12 = 0
				value_7 = 0

				if not flag_3 then
					SwordSim.setAim(swordSim, idleAim())
				end
			end
		elseif not flag_18 and (UIState.Forging or outsideRing()) then
			sheathe()
		end

		HitGuess.frame(v_13, v_113, not flag_9)
		local v_183, v_184, v_185, v_186

		if flag_9 then
			updateSheathed(self_12)
		else
			local v_187

			if PhaseTable or state_table then
				if PhaseTable then
					updateSwing(self_12)
				else
					updateCut(self_12)
				end

				BladeBase_6 = Body.solve(canCalmDrawTable.getPose(), Body.holding(v_13, Body.readCuts(v_13)), Body.bladeLength(v_13), Weapons.of(v_13), v_13:GetAttribute("DrawStyle"))

				if BladeBase_6.HasSword then
					v_187 = v_113.CFrame * BladeBase_6.BladeBase
					v_183 = v_113.CFrame * BladeBase_6.BladeTip

					if SwordSim.speed(swordSim) > 1 then
						predictClash(v_113, v_187, v_183, self_12)
					end

					if v_u_2 then
						entryTable[1] = (v_183 - v_u_2) / math.max(self_12, 0.004166666666666667)
					end

					flag_8 = v_187
					v_u_2 = v_183
				end

				v_183 = BladeBase_6.Second

				if v_183 == nil or not v_183.HasSword then
					BladeBase_2 = nil
					value_3 = nil
				else
					BladeBase_6 = v_113.CFrame * v_183.BladeBase
					v_187 = v_113.CFrame * v_183.BladeTip

					if SwordSim.speed(swordSim) > 1 then
						predictClash(v_113, BladeBase_6, v_187, self_12, 2)
					end

					if value_3 then
						entryTable[2] = (v_187 - value_3) / math.max(self_12, 0.004166666666666667)
					end

					BladeBase_2 = BladeBase_6
					value_3 = v_187
				end
			else
				if flag_2 == nil or flag_2:GetAttribute("DrawStyle") ~= "Iai" then
					v_187 = false
				else
					v_187 = not flag_18
				end

				if v_187 and stateTableState == nil then
					sheathe()
				else
					v_187 = canCalmDrawTable.isStaggered()
					BladeBase_6 = value_7 <= UIState.now()
					v_183 = flag_3

					if v_183 then
						v_183 = not Forging_7
					end

					if v_183 and not v_187 then
						padSteer(self_12)
					end

					v_184 = swordSim
					local v_199 = flag_4

					if v_199 then
						if v_183 then
							if BladeBase_6 then
								v_199 = not v_187
							else
								v_199 = BladeBase_6
							end
						else
							v_199 = v_183
						end
					end

					v_184.Guard = v_199
					v_199 = swordSim
					v_184 = (flag_5 or (flag_15 or os.clock() < amount_5)) and not flag_17

					if v_184 then
						if v_183 then
							if BladeBase_6 then
								v_183 = not v_187
							else
								v_183 = BladeBase_6
							end
						end
					else
						v_183 = v_184
					end

					v_199.Thrusting = v_183
					aimThrust(self_12)

					if flag_2 == nil or flag_2:GetAttribute("DrawStyle") ~= "Dual" then
						v_199 = false
					else
						v_199 = not flag_18
					end

					if v_199 then
						v_183 = swordSim
						v_184 = swordSim
						local swordSim_15
						v_187, swordSim_15 = Pose.dualYawRange()
						v_183.YawMin = v_187
						v_184.YawMax = swordSim_15
						swordSim_15 = swordSim
						swordSim_15.PitchMin = math.rad(SwordConfig.Dual.PitchLowest)
						swordSim_15 = swordSim
						swordSim_15.PitchMax = math.rad(SwordConfig.Dual.PitchHighest)
						swordSim_15 = swordSim
						local swordSim_16 = swordSim
						v_187 = math.rad(SwordConfig.Dual.EdgeRest)
						swordSim_15.Dual = true
						swordSim_16.RestRoll = v_187
					else
						v_184 = swordSim
						v_187 = swordSim
						local swordSim_15 = -Steer.YawLimit
						v_184.YawMin = swordSim_15
						v_187.YawMax = Steer.YawLimitRight
						v_183 = swordSim
						v_187 = swordSim
						v_183.PitchMin = Steer.PitchMin
						v_187.PitchMax = Steer.PitchMax
						local swordSim_17 = swordSim
						swordSim.Dual = false
						swordSim_17.RestRoll = 0
					end

					local v_189 = zero_4.X
					v_187 = zero_4.Y
					v_183 = math.max(swordSim.PitchMin, -0.9599310885968813)
					v_185 = math.min(swordSim.PitchMax, 1.2217304763960306)
					local v_202 = swordSim.YawMin
					v_186 = swordSim.YawMax
					local vector2_23 = Vector2.new(math.clamp(v_189, v_202, v_186), (math.clamp(v_187, v_183, v_185)))

					if stateTableState == nil and BladeBase_6 then
						if Forging_7 then
							v_186 = swordSim

							if value_8 then
								v_185 = flag_20
							else
								v_185 = HipSwap.mirrored(flag_2)
							end

							if v_185 then
								v_185 = Body.mirrorHands(text_2)
							else
								v_185 = text_2
							end

							SwordSim.setAim(v_186, Steer.RelaxedYaw * (v_185 == "Left" and -1 or 1), Steer.RelaxedPitch)
							local v_191 = math.max(swordSim.PitchMin, -0.9599310885968813)
							local v_192 = math.min(swordSim.PitchMax, 1.2217304763960306)
							vector2_23 = Vector2.new(math.clamp(swordSim.AimYaw, swordSim.YawMin, swordSim.YawMax), (math.clamp(swordSim.AimPitch, v_191, v_192)))
						elseif flag_3 then
							SwordSim.setAim(swordSim, vector2_23.X, vector2_23.Y)
						else
							local v_193 = math.max(swordSim.PitchMin, -0.9599310885968813)
							local v_194 = math.min(swordSim.PitchMax, 1.2217304763960306)
							vector2_23 = Vector2.new(math.clamp(swordSim.AimYaw, swordSim.YawMin, swordSim.YawMax), (math.clamp(swordSim.AimPitch, v_193, v_194)))
						end
					end

					if v_199 then
						if stateTableState == nil then
							v_186 = zero
							local value_113 = -self_12 / SwordConfig.Dual.Drift
							local X_19 = v_186 * math.exp(value_113)
							value_113, v_186 = Pose.dualAim(swordSim.AimYaw, swordSim.AimPitch)
							SwordSim.setAim(BendPitch, value_113 + X_19.X, v_186 + X_19.Y)
						end

						v_186 = BendPitch
						v_202 = BendPitch
						v_186.Guard = swordSim.Guard
						v_202.Thrusting = swordSim.Thrusting
					end

					if amount_2 <= UIState.now() then
						v_202 = v_113.AssemblyLinearVelocity

						if os.clock() < amount_3 and v_202.Magnitude < X.Magnitude then
							v_202 = X
						end

						local X_20 = v_113.CFrame:VectorToObjectSpace(v_202)

						if value_8 then
							v_202 = flag_20
						else
							v_202 = HipSwap.mirrored(flag_2)
						end

						if v_202 then
							local v_195 = -X_20.X
							local vector3_6 = Vector3.new(v_195, X_20.Y, X_20.Z)
						end

						local value_114 = (v_u_6 - UIState.now()) / RecoverTime
						local value_115 = math.clamp(value_114, 0, 1)
						value_114 = 1 - (1 - Sheath.RecoverSpeed) * value_115
						v_189 = flag_2

						if v_189 then
							v_189 = flag_2:GetAttribute("SwingScale")
						end

						SwordSim.step(swordSim, self_12, (type(v_189) ~= "number" and 1 or v_189) * value_114, X_20)

						if v_199 then
							v_189 = flag_2

							if v_189 then
								v_189 = flag_2:GetAttribute("SwingScale")
							end

							v_183 = (type(v_189) ~= "number" and 1 or v_189) * value_114
							value_114 = -X_20.X
							SwordSim.step(BendPitch, self_12, v_183, (Vector3.new(value_114, X_20.Y, X_20.Z)))
						end
					end

					if stateTableState then
						v_186 = swordSim
						swordSim.Thrusting = false
						v_186.Guard = false
						v_186 = BendPitch
						BendPitch.Thrusting = false
						v_186.Guard = false
						updateWipe()
					end

					if v_199 then
						v_186 = canCalmDrawTable.getPose()
					else
						v_186 = SwordSim.pose(swordSim)
					end

					if value_8 then
						v_202 = flag_20
					else
						v_202 = HipSwap.mirrored(flag_2)
					end

					if v_202 then
						local v_196 = not v_199
					end

					v_186.Mirror = v_202
					v_202 = Body.solve(v_186, Body.holding(v_13, Body.readCuts(v_13)), Body.bladeLength(v_13), Weapons.of(v_13))

					if v_202.HasSword then
						local v_197 = v_113.CFrame * v_202.BladeBase
						v_199 = v_113.CFrame * v_202.BladeTip
						local Stuck = swordSim.Stuck
						v_189 = swordSim
						local Stuck_2 = not Forging_7 and bladeInBody(v_197, v_199)

						if Stuck_2 then
							Stuck_2 = Stuck or (swordSim.Thrust > 0.3 and true or SwordSim.speed(swordSim) < Steer.StuckBelow)
						end

						v_189.Stuck = Stuck_2

						if swordSim.Stuck and not Stuck then
							swordSim.VX = swordSim.VX * Steer.StuckBite
							swordSim.VY = swordSim.VY * Steer.StuckBite
						end

						if SwordSim.speed(swordSim) > 1 and not Forging_7 then
							predictClash(v_113, v_197, v_199, self_12)
						end

						if v_u_2 then
							entryTable[1] = (v_199 - v_u_2) / math.max(self_12, 0.004166666666666667)
						end

						flag_8 = v_197
						v_u_2 = v_199
					else
						flag_8 = nil
						v_u_2 = nil
					end

					updateSecond(v_113, v_202, self_12, true)
				end
			end
		end

		if canCalmDrawTable.isStaggered() then
			if BladeBase == nil then
				local v_202 = os.clock() - value_2 < 1
				local v_199 = {}

				if v_202 then
					v_186 = entryState[1]
				else
					v_186 = entryTable[1]
				end

				if v_202 then
					local v_200 = entryState[2]
				else
					local v_201 = entryTable[2]
				end

				__set_list(v_199, 1, {v_186, v_202})
				BladeBase = v_199
			end
		else
			BladeBase = nil
		end

		if flag_9 then
			v_186 = nil
		else
			v_186 = canCalmDrawTable.getPose()
		end

		local v_202 = false or Forging_7

		if os.clock() < amount_3 then
			v_185 = X.X
			v_184 = X.Z

			if Vector3.new(v_185, 0, v_184).Magnitude > 0.01 then
				v_183 = Vector3.new(X.X, 0, X.Z).Unit
			else
				v_183 = nil
			end
		else
			v_183 = nil
		end

		HitGuess.sweep(v_13, v_186, v_113, self_12, v_202, BladeBase, v_183)
		amount = amount + (value_112 or self_12)

		if value <= amount then
			v_186 = amount - value
			amount = math.min(v_186, value)
			sendPose()
		end
	end
end
canCalmDrawTable.update = update

local function onCharacter(AttributeChanged: userdata) --[[ Line: 2903 ]]
	--[[
	Upvalues:
		[1] = flag_2
		[2] = Health
		[3] = position
		[4] = swordSim
		[5] = BendPitch
		[6] = zero
		[7] = flag_18
		[8] = SwordSim
		[9] = flag_3
		[10] = flag_9
		[11] = flag_10
		[12] = flag_11
		[13] = v_u_3
		[14] = v_u_4
		[15] = text
		[16] = v_u_5
		[17] = flag_17
		[18] = flag_12
		[19] = flag_13
		[20] = amount_5
		[21] = value_4
		[22] = Phase
		[23] = StartTable
		[24] = flag_16
		[25] = state_table
		[26] = PhaseTable
		[27] = value_7
		[28] = value_5
		[29] = value_6
		[30] = amount_10
		[31] = v_u_6
		[32] = stateTableState
		[33] = amount_12
		[34] = amount_13
		[35] = text_2
		[36] = zero_5
		[37] = value_8
		[38] = flag_19
		[39] = collectionTable
		[40] = amount_6
		[41] = amount_7
		[42] = flag_8
		[43] = v_u_2
		[44] = BladeBase_2
		[45] = value_3
		[46] = entry
		[47] = localPlayer
		[48] = Body
		[49] = canCalmDrawTable
		[50] = HipSwap
		[51] = idleAim
		[52] = sendPose
		[53] = amount
		[54] = becameLone
	--]]
	flag_2 = nil
	Health = nil
	position = nil
	local flag_92

	if flag_2 == nil or flag_2:GetAttribute("DrawStyle") ~= "Dual" then
		flag_92 = false
	else
		flag_92 = not flag_18
	end

	local swordSim_18

	if flag_92 then
		swordSim_18 = SwordSim.newDual()
	else
		swordSim_18 = SwordSim.new()
	end

	local v_203 = SwordSim.newDual()
	swordSim = swordSim_18
	BendPitch = v_203
	zero = Vector2.zero
	flag_3 = false
	flag_9 = true
	flag_10 = true
	flag_11 = false
	v_u_3 = Vector2.zero
	v_u_4 = Vector2.zero
	text = "Side"
	v_u_5 = false
	flag_17 = false
	flag_12 = false
	flag_13 = nil
	amount_5 = 0
	value_4 = nil
	Phase = nil
	StartTable = nil
	flag_16 = 0
	state_table = nil
	PhaseTable = nil
	value_7 = 0
	value_5 = nil
	value_6 = 1
	amount_10 = 0
	v_u_6 = 0
	stateTableState = nil
	amount_12 = 0
	amount_13 = nil
	text_2 = "Both"
	flag_18 = false
	zero_5 = nil
	value_8 = nil
	flag_19 = nil
	table.clear(collectionTable)
	amount_6 = 0
	amount_7 = 0
	flag_8 = nil
	v_u_2 = nil
	BladeBase_2 = nil
	value_3 = nil
	table.clear(entry)
	local Humanoid = AttributeChanged:WaitForChild("Humanoid")
	local HumanoidRootPart_2 = AttributeChanged:WaitForChild("HumanoidRootPart")

	if localPlayer.Character == AttributeChanged then
		flag_2 = AttributeChanged
		Health = Humanoid
		position = HumanoidRootPart_2
		AttributeChanged:GetAttributeChangedSignal("DrawStyle"):Connect(function() --[[ Line: 2932 ]]
			--[[
			Upvalues:
				[1] = flag_2
				[2] = AttributeChanged
				[3] = text_2
				[4] = Body
				[5] = canCalmDrawTable
			--]]
			if flag_2 == AttributeChanged then
				text_2 = Body.holding(AttributeChanged, Body.readCuts(AttributeChanged))
				canCalmDrawTable.stowNow()
			end
		end)
		AttributeChanged:GetAttributeChangedSignal(HipSwap.ATTRIBUTE):Connect(function() --[[ Line: 2946 ]]
			--[[
			Upvalues:
				[1] = flag_2
				[2] = AttributeChanged
				[3] = text_2
				[4] = Body
				[5] = flag_9
				[6] = StartTable
				[7] = value_5
				[8] = zero_5
				[9] = flag_3
				[10] = SwordSim
				[11] = swordSim
				[12] = idleAim
				[13] = flag_8
				[14] = v_u_2
				[15] = sendPose
				[16] = amount
			--]]
			if flag_2 == AttributeChanged then
				local text_3 = text_2
				text_2 = Body.holding(AttributeChanged, Body.readCuts(AttributeChanged))

				if text_2 ~= text_3 and (Body.oneHanded(text_2) and Body.oneHanded(text_3)) then
					if not flag_9 and (StartTable == nil and (value_5 == nil and zero_5 == nil)) then
						if not flag_3 then
							SwordSim.setAim(swordSim, idleAim())
						end

						flag_8 = nil
						v_u_2 = nil
						sendPose()
						amount = 0
					end
				end
			else
				return
			end
		end)
		local v_204 = Body.readCuts(AttributeChanged)
		local v_205 = Body.holding(AttributeChanged, v_204)
		local v_206 = Body.loneByInjury(v_204)
		text_2 = v_205
		flag_18 = v_206
		AttributeChanged.AttributeChanged:Connect(function(attribute: string) --[[ Line: 2968 ]]
			--[[
			Upvalues:
				[1] = flag_2
				[2] = AttributeChanged
				[3] = flag_18
				[4] = Body
				[5] = text_2
				[6] = becameLone
			--]]
			if flag_2 == AttributeChanged and attribute:sub(1, 4) == "Cut_" then
				local v_207 = Body.readCuts(AttributeChanged)
				local v_208 = Body.holding(AttributeChanged, v_207)
				local flag_93 = Body.loneByInjury(v_207)
				text_2 = v_208

				if flag_93 and not flag_18 then
					becameLone()
				end
			end
		end)
	end
end

local function setButton(flag_94: userdata, flag_95: boolean) --[[ Line: 2982 ]]
	--[[
	Upvalues:
		[1] = UIState
		[2] = Keybinds
		[3] = flag_5
		[4] = value_8
		[5] = flag_19
		[6] = flag_9
		[7] = flag_10
		[8] = flag_3
		[9] = v_u_5
		[10] = collectionTable
		[11] = flag_17
		[12] = StartTable
		[13] = value_5
		[14] = flag_12
		[15] = flag_13
		[16] = amount_6
		[17] = startDraw
		[18] = flag_2
		[19] = flag_18
		[20] = SwordConfig
		[21] = amount_13
	--]]
	if not (flag_95 and UIState.inputBlocked()) then
		if Keybinds.is(flag_94, "Draw") then
			flag_5 = flag_95

			if not flag_95 or value_8 == nil and flag_19 == nil and (flag_9 and (flag_10 and flag_3)) then
				v_u_5 = flag_95
				table.clear(collectionTable)
			end

			if not flag_95 then
				flag_17 = false
			end

			if flag_95 and Keybinds.isPad(flag_94) then
				if v_u_5 and (not StartTable and (not value_5 and (not flag_12 and (not flag_13 and amount_6 <= UIState.now())))) then
					startDraw(1)
					return
				end

				if value_5 then
					local flag_96

					if flag_2 == nil or flag_2:GetAttribute("DrawStyle") ~= "Iai" then
						flag_96 = false
					else
						flag_96 = not flag_18
					end

					if flag_96 and (flag_3 and amount_6 - UIState.now() <= SwordConfig.Iai.Buffer) then
						amount_13 = 1
					end
				end
			end
		end
	end
end

local function studioHook() --[[ Line: 3012 ]]
	--[[
	Upvalues:
		[1] = swordSim
		[2] = zero_4
		[3] = SwordSim
		[4] = moveCursor
		[5] = flag_4
		[6] = flag_5
		[7] = setButton
		[8] = CameraLock
		[9] = canCalmDrawTable
		[10] = UIState
		[11] = Sheath
		[12] = v_u_3
		[13] = text
		[14] = Body
		[15] = flag_2
		[16] = flag_18
		[17] = v_u_4
		[18] = zero_3
		[19] = RunService
		[20] = value_8
		[21] = flag_19
		[22] = flag_9
		[23] = flag_10
		[24] = flag_3
		[25] = v_u_5
		[26] = collectionTable
		[27] = startDraw
		[28] = sheathe
		[29] = flag_14
		[30] = stateTableTable
		[31] = flag_71
		[32] = entryData
		[33] = text_2
		[34] = flag_20
		[35] = HipSwap
		[36] = zero_5
		[37] = Phase
		[38] = flag_16
		[39] = outsideRing
		[40] = swordWait_2
		[41] = StartTable
		[42] = PhaseTable
		[43] = state_table
		[44] = value_5
		[45] = stateTableState
		[46] = amount_12
		[47] = assistAim
		[48] = ReplicatedStorage
	--]]
	local StudioSwordInput = Instance.new("BindableFunction")
	StudioSwordInput.Name = "StudioSwordInput"

	local function getStateTable(self_13: string, ...) --[[ Line: 3015 ]]
		--[[
		Upvalues:
			[1] = swordSim
			[2] = zero_4
			[3] = SwordSim
			[4] = moveCursor
			[5] = flag_4
			[6] = flag_5
			[7] = setButton
			[8] = CameraLock
			[9] = canCalmDrawTable
			[10] = UIState
			[11] = Sheath
			[12] = v_u_3
			[13] = text
			[14] = Body
			[15] = flag_2
			[16] = flag_18
			[17] = v_u_4
			[18] = zero_3
			[19] = RunService
			[20] = value_8
			[21] = flag_19
			[22] = flag_9
			[23] = flag_10
			[24] = flag_3
			[25] = v_u_5
			[26] = collectionTable
			[27] = startDraw
			[28] = sheathe
			[29] = flag_14
			[30] = stateTableTable
			[31] = flag_71
			[32] = entryData
			[33] = text_2
			[34] = flag_20
			[35] = HipSwap
			[36] = zero_5
			[37] = Phase
			[38] = flag_16
			[39] = outsideRing
			[40] = swordWait_2
			[41] = StartTable
			[42] = PhaseTable
			[43] = state_table
			[44] = value_5
			[45] = stateTableState
			[46] = amount_12
			[47] = assistAim
		--]]
		local Pitch2Table = { ... }
		local _, v_209

		if self_13 == "SetAim" then
			v_209 = math.rad(Pitch2Table[1])
			local v_241 = math.rad(Pitch2Table[2])
			local flag_97 = math.max(swordSim.PitchMin, -0.9599310885968813)
			local userInputState = math.min(swordSim.PitchMax, 1.2217304763960306)
			local vector2_24 = Vector2.new(math.clamp(v_209, swordSim.YawMin, swordSim.YawMax), (math.clamp(v_241, flag_97, userInputState)))
			flag_97 = math.rad(Pitch2Table[1])
			SwordSim.setAim(swordSim, flag_97, (math.rad(Pitch2Table[2])))
		elseif self_13 == "Aim" then
			local userInputState = math.rad(Pitch2Table[1])
			moveCursor(userInputState, (math.rad(Pitch2Table[2])))
		elseif self_13 == "Guard" then
			flag_4 = Pitch2Table[1] == true
		elseif self_13 == "Thrust" then
			flag_5 = Pitch2Table[1] == true
		elseif self_13 == "PadButton" then
			local v_230 = {
				["X"] = nil,
				["Y"] = nil,
				["Z"] = nil,
				["Vector3"] = Vector3.new(0, 0, 0),
				["UserInputType"] = Enum.UserInputType.Gamepad1,
				["KeyCode"] = Enum.KeyCode[Pitch2Table[1]]
			}

			if Pitch2Table[2] then
				local userInputState = Enum.UserInputState.Begin
			else
				local userInputState = Enum.UserInputState.End
			end

			v_230.UserInputState = userInputState
			setButton(v_230, Pitch2Table[2] == true)
		elseif self_13 == "Swing" then
			local v_230 = math.rad(Pitch2Table[1])
			local userInputState = math.rad(Pitch2Table[2])
			local flag_97 = math.max(swordSim.PitchMin, -0.9599310885968813)
			local v_241 = math.min(swordSim.PitchMax, 1.2217304763960306)
			local vector2_25 = Vector2.new(math.clamp(v_230, swordSim.YawMin, swordSim.YawMax), (math.clamp(userInputState, flag_97, v_241)))
			task.wait(Pitch2Table[5] or 0.4)
			v_230 = math.rad(Pitch2Table[3])
			userInputState = math.rad(Pitch2Table[4])
			flag_97 = math.max(swordSim.PitchMin, -0.9599310885968813)
			v_241 = math.min(swordSim.PitchMax, 1.2217304763960306)
			vector2_25 = Vector2.new(math.clamp(v_230, swordSim.YawMin, swordSim.YawMax), (math.clamp(userInputState, flag_97, v_241)))
		elseif self_13 == "Lock" then
			CameraLock.toggle()
		elseif self_13 == "Equip" then
			canCalmDrawTable.equip()
		elseif self_13 == "LetGo" then
			canCalmDrawTable.letGo()
		elseif self_13 == "Slow" then
			local v_237 = UIState

			if Pitch2Table[1] == false then
				local v_230 = 1
			else
				local userInputState = Pitch2Table[1]

				if type(userInputState) == "number" then
					local v_230 = math.clamp(Pitch2Table[1], 0.01, 1)
				else
					local v_230 = Sheath.SlowMotion
				end
			end

			v_237.TimeScale = v_230
		elseif self_13 == "Hand" then
			local userInputState = math.rad(Pitch2Table[1])
			local vector2_26 = Vector2.new(userInputState, (math.rad(Pitch2Table[2])))

			if flag_2 == nil or flag_2:GetAttribute("DrawStyle") ~= "Dual" then
				local flag_97 = false
			else
				local flag_97 = not flag_18
			end

			text = Body.drawStance(vector2_26.X, vector2_26.Y, flag_97)

			if Pitch2Table[3] then
				v_u_4 = vector2_26
			end
		elseif self_13 == "Swipe" then
			local v_237 = (Pitch2Table[3] or 0.05) * 60
			local v_230 = math.floor(v_237)
			v_237 = math.max(1, v_230)

			for index_13 = 1, v_237 do
				local v_220 = zero_3 + Vector2.new(Pitch2Table[1] or 0, Pitch2Table[2] or 0) / v_237
				RunService.RenderStepped:Wait()
			end
		elseif self_13 == "Hold" then
			local v_237 = Pitch2Table[1] == true

			if not v_237 or value_8 == nil and flag_19 == nil and (flag_9 and (flag_10 and flag_3)) then
				v_u_5 = v_237
				table.clear(collectionTable)
			end
		elseif self_13 == "Draw" then
			if flag_9 and not flag_10 then
				canCalmDrawTable.equip()
			end

			local v_237 = Pitch2Table[1]

			if v_237 ~= nil then
				local v_230 = {
					["WipeBoth"] = nil,
					["WipeRaise"] = 90,
					["OneHand"] = 135,
					["Mirror"] = 180,
					["Low"] = Sheath.Cut.Lowest
				}
				local userInputState = 270 - (type(v_237) ~= "number" and (v_230[v_237] or 90) or v_237)
				local value_116 = math.rad(userInputState)

				if v_237 == "Front" then
					v_237 = Body.calmHand()
				else
					local v_224 = Vector2.new(math.cos(value_116), (math.sin(value_116))) * Sheath.HandRange
				end

				v_u_4 = v_237

				if flag_2 == nil or flag_2:GetAttribute("DrawStyle") ~= "Dual" then
					local flag_97 = false
				else
					local flag_97 = not flag_18
				end

				text = Body.drawStance(v_u_3.X, v_u_3.Y, flag_97)
			end

			startDraw(Pitch2Table[2] or 1)
		elseif self_13 == "Sheathe" then
			sheathe()
		elseif self_13 == "Wipe" then
			canCalmDrawTable.wipe()
		elseif self_13 == "Calm" then
			flag_14 = Pitch2Table[1] == true
			canCalmDrawTable.calmDraw()
		elseif self_13 == "CalmUp" then
			flag_14 = false
		elseif self_13 == "HipSwap" then
			canCalmDrawTable.hipSwap()
		elseif self_13 == "SwapHold" then
			local v_237 = Pitch2Table[1]

			if type(v_237) == "number" then
				local v_230 = math.clamp(Pitch2Table[1], 0.001, 1)
			else
				local v_230 = nil
			end

			stateTableTable = v_230
		elseif self_13 == "Flick" then
			canCalmDrawTable.flick(Vector2.new(Pitch2Table[1] or 0, Pitch2Table[2] or 0), Pitch2Table[3] or 0.5)
		elseif self_13 == "Tap" then
			canCalmDrawTable.tapThrust()
		elseif self_13 == "Assist" then
			flag_71 = Pitch2Table[1] ~= false
		elseif self_13 == "ShedHold" then
			local v_230 = Pitch2Table[1]

			if type(v_230) == "number" then
				local v_229 = math.clamp(Pitch2Table[1], 0, 1)
			else
				Pitch2Table = nil
			end

			entryData = Pitch2Table
		end

		Pitch2Table = canCalmDrawTable.getPose()
		local v_230 = {
			["Engaged"] = flag_3,
			["Hands"] = text_2
		}

		if value_8 then
			local v_237 = flag_20
		else
			local v_237 = HipSwap.mirrored(flag_2)
		end

		v_230.Mirrored = v_237
		v_230.Swapping = value_8 ~= nil
		v_230.SwapPending = flag_19 ~= nil

		if value_8 == nil then
			local v_237 = 0
		else
			local userInputState = (UIState.now() - value_8) / HipSwap.timeFor(flag_2)
			local v_237 = math.clamp(userInputState, 0.001, 1)
		end

		v_230.SwapShare = v_237
		v_230.CanHipSwap = canCalmDrawTable.canHipSwap()
		v_230.Shedding = zero_5 ~= nil

		if Phase then
			local v_237 = Phase.Phase
		else
			local v_237 = false
		end

		v_230.HalfDraw = v_237
		v_230.SlideShare = flag_16
		local v_237 = flag_18 and not flag_9

		if v_237 then
			v_237 = UIState.Forging or outsideRing() or swordWait_2() > 0
		end

		v_230.Lowered = v_237
		v_230.SwordWait = swordWait_2()
		v_230.CanEquip = canCalmDrawTable.canEquip()
		v_230.Sheathed = flag_9
		v_230.Ready = flag_10
		v_230.Holding = v_u_5

		if StartTable then
			local text_4 = "Slide"
		elseif PhaseTable then
			local Phase_5 = PhaseTable.Phase
		elseif state_table then
			local Phase_6 = state_table.Phase
		else
			v_237 = false
		end

		v_230.Drawing = v_237

		if PhaseTable then
			local userInputState = math.deg(PhaseTable.Arc)
			local v_238 = math.floor(userInputState)
		else
			v_237 = nil
		end

		v_230.Arc = v_237
		v_230.Sheathing = value_5 ~= nil
		local value_117 = flag_16 * 100
		v_230.SlideShare = math.floor(value_117) / 100

		if stateTableState then
			local Phase_7 = stateTableState.Phase
		else
			local flag_98 = false
		end

		v_230.Wiping = value_117
		value_117 = amount_12 * 100
		v_230.Wipe = math.floor(value_117) / 100
		v_230.Stance = text
		local v_239 = {}
		local flag_97 = math.deg(v_u_3.X)
		local v_240 = math.floor(flag_97)
		local v_241 = math.deg(v_u_3.Y)
		__set_list(v_239, 1, {v_240, (math.floor(v_241))})
		v_230.Hand = v_239
		v_230.Staggered = canCalmDrawTable.isStaggered()
		v_240 = math.deg(Pitch2Table.Yaw)
		v_230.Yaw = math.floor(v_240)
		local v_242 = math.deg(Pitch2Table.Pitch)
		v_230.Pitch = math.floor(v_242)
		local v_243 = math.deg(Pitch2Table.Roll)
		v_230.Roll = math.floor(v_243)
		v_230.Thrust = Pitch2Table.Thrust
		v_230.Guard = Pitch2Table.Guard
		local v_244 = math.deg(swordSim.AimYaw)
		v_230.AimYaw = math.floor(v_244)
		local v_245 = math.deg(swordSim.AimPitch)
		v_230.AimPitch = math.floor(v_245)
		local v_246 = {}
		v_241 = math.deg(zero_4.X)
		local v_247 = math.floor(v_241)
		local v_248 = math.deg(zero_4.Y)
		__set_list(v_246, 1, {v_247, (math.floor(v_248))})
		v_230.Cursor = v_246
		local value_118 = SwordSim.speed(swordSim) * 10
		v_230.Speed = math.floor(value_118) / 10
		v_230.Dual = Pitch2Table.Dual
		v_247 = math.deg(Pitch2Table.Yaw2)
		v_230.Yaw2 = math.floor(v_247)
		local Pitch2 = Pitch2Table.Pitch2
		local v_249 = math.deg(Pitch2)
		v_230.Pitch2 = math.floor(v_249)
		local flag_99 = math.deg(Pitch2Table.Roll2)
		v_230.Roll2 = math.floor(flag_99)
		v_230.Assist = flag_71
		local flag_108
		flag_99, flag_108 = assistAim()

		if flag_99 and flag_108 then
			local v_251 = {}
			v_248 = math.deg(flag_99)
			flag_99 = math.floor(v_248)
			v_248 = math.deg(flag_108)
			__set_list(v_251, 1, {flag_99, (math.floor(v_248))})
		else
			local flag_100 = false
		end

		v_230.AssistAim = Pitch2
		return v_230
	end
	StudioSwordInput.OnInvoke = getStateTable

	StudioSwordInput.Parent = ReplicatedStorage
end

local function start() --[[ Line: 3150 ]]
	--[[
	Upvalues:
		[1] = ReplicatedStorage
		[2] = Pose_2
		[3] = HipSwap_2
		[4] = HandSwap
		[5] = localPlayer
		[6] = onCharacter
		[7] = UserInputService
		[8] = Keybinds
		[9] = setButton
		[10] = UIState
		[11] = canCalmDrawTable
		[12] = flagTable
		[13] = flag_6
		[14] = flag_14
		[15] = RunService
		[16] = Sheath
		[17] = flag_5
		[18] = v_u_5
		[19] = collectionTable
		[20] = flag_17
		[21] = zero_2
		[22] = value_8
		[23] = flag_20
		[24] = HipSwap
		[25] = flag_2
		[26] = swordSim
		[27] = zero_4
		[28] = SwordSim
		[29] = moveCursor
		[30] = flag_4
		[31] = CameraLock
		[32] = v_u_3
		[33] = text
		[34] = Body
		[35] = flag_18
		[36] = v_u_4
		[37] = zero_3
		[38] = flag_19
		[39] = flag_9
		[40] = flag_10
		[41] = flag_3
		[42] = startDraw
		[43] = sheathe
		[44] = stateTableTable
		[45] = flag_71
		[46] = entryData
		[47] = text_2
		[48] = zero_5
		[49] = Phase
		[50] = flag_16
		[51] = outsideRing
		[52] = swordWait_2
		[53] = StartTable
		[54] = PhaseTable
		[55] = state_table
		[56] = value_5
		[57] = stateTableState
		[58] = amount_12
		[59] = assistAim
	--]]
	task.spawn(function() --[[ Line: 3151 ]]
		--[[
		Upvalues:
			[1] = ReplicatedStorage
			[2] = Pose_2
			[3] = HipSwap_2
			[4] = HandSwap
		--]]
		local Remotes = ReplicatedStorage:WaitForChild("Remotes")
		Pose_2 = Remotes:WaitForChild("Pose")
		HipSwap_2 = Remotes:WaitForChild("HipSwap")
		HandSwap = Remotes:WaitForChild("HandSwap")
	end)

	if localPlayer.Character then
		task.spawn(onCharacter, localPlayer.Character)
	end

	localPlayer.CharacterAdded:Connect(onCharacter)
	UserInputService.InputBegan:Connect(function(input, flag_101) --[[ Line: 3161 ]]
		--[[
		Upvalues:
			[1] = Keybinds
			[2] = setButton
			[3] = UIState
			[4] = canCalmDrawTable
			[5] = flagTable
			[6] = flag_6
			[7] = flag_14
			[8] = RunService
			[9] = Sheath
		--]]
		if not Keybinds.handled(input, flag_101) then
			setButton(input, true)

			if Keybinds.is(input, "Wipe") and not UIState.inputBlocked() then
				canCalmDrawTable.wipe()
				return
			end

			if Keybinds.is(input, "Equip") and next(flagTable) == nil then
				if Keybinds.isPad(input) and Keybinds.input("PadUnequip") == "" then
					local flag_102 = os.clock()
					flag_6 = flag_102
					task.delay(0.45, function() --[[ Line: 3172 ]]
						--[[
						Upvalues:
							[1] = flag_6
							[2] = flag_102
							[3] = canCalmDrawTable
						--]]
						if flag_6 == flag_102 then
							flag_6 = nil
							canCalmDrawTable.letGo()
						end
					end)
				else
					canCalmDrawTable.equip()
				end
			end

			if Keybinds.is(input, "Unequip") then
				canCalmDrawTable.letGo()
				return
			end

			if Keybinds.is(input, "CalmDraw") then
				flag_14 = true
				canCalmDrawTable.calmDraw()
				return
			end

			if Keybinds.is(input, "HipSwap") then
				if not canCalmDrawTable.handSwap() then
					canCalmDrawTable.hipSwap()
					return
				end
			elseif input.KeyCode == Enum.KeyCode.V and RunService:IsStudio() then
				UIState.TimeScale = UIState.TimeScale < 1 and 1 or Sheath.SlowMotion
			end
		end
	end)
	UserInputService.InputEnded:Connect(function(input_2) --[[ Line: 3195 ]]
		--[[
		Upvalues:
			[1] = Keybinds
			[2] = flag_5
			[3] = v_u_5
			[4] = collectionTable
			[5] = flag_17
			[6] = zero_2
			[7] = flag_14
			[8] = flag_6
			[9] = flagTable
			[10] = canCalmDrawTable
		--]]
		if Keybinds.is(input_2, "Draw") then
			flag_5 = false
			v_u_5 = false
			table.clear(collectionTable)
			flag_17 = false
		end

		if input_2.KeyCode == Enum.KeyCode.Thumbstick2 then
			zero_2 = Vector2.zero
		end

		if Keybinds.is(input_2, "CalmDraw") then
			flag_14 = false
		end

		if flag_6 and Keybinds.is(input_2, "Equip") then
			flag_6 = nil

			if next(flagTable) == nil then
				canCalmDrawTable.equip()
			end
		end
	end)
	UserInputService.InputChanged:Connect(function(input_3) --[[ Line: 3210 ]]
		--[[
		Upvalues:
			[1] = zero_2
			[2] = value_8
			[3] = flag_20
			[4] = HipSwap
			[5] = flag_2
		--]]
		if input_3.KeyCode == Enum.KeyCode.Thumbstick2 then
			local vector2_27 = Vector2.new(input_3.Position.X, input_3.Position.Y)
			local flag_103

			if value_8 then
				flag_103 = flag_20
			else
				flag_103 = HipSwap.mirrored(flag_2)
			end

			if flag_103 then
				vector2_27 = Vector2.new(-vector2_27.X, vector2_27.Y)
			end
		end
	end)
	local ProximityPromptService = game:GetService("ProximityPromptService")
	ProximityPromptService.PromptShown:Connect(function(inputType) --[[ Line: 3219 ]]
		--[[
		Upvalues:
			[1] = flagTable
		--]]
		flagTable[inputType] = true
	end)
	ProximityPromptService.PromptHidden:Connect(function(param_34) --[[ Line: 3222 ]]
		--[[
		Upvalues:
			[1] = flagTable
		--]]
		flagTable[param_34] = nil
	end)

	if RunService:IsStudio() then
		local StudioSwordInput_2 = Instance.new("BindableFunction")
		StudioSwordInput_2.Name = "StudioSwordInput"

		local function getStateTable_2(self_14: string, ...) --[[ Line: 3015 ]]
			--[[
			Upvalues:
				[1] = swordSim
				[2] = zero_4
				[3] = SwordSim
				[4] = moveCursor
				[5] = flag_4
				[6] = flag_5
				[7] = setButton
				[8] = CameraLock
				[9] = canCalmDrawTable
				[10] = UIState
				[11] = Sheath
				[12] = v_u_3
				[13] = text
				[14] = Body
				[15] = flag_2
				[16] = flag_18
				[17] = v_u_4
				[18] = zero_3
				[19] = RunService
				[20] = value_8
				[21] = flag_19
				[22] = flag_9
				[23] = flag_10
				[24] = flag_3
				[25] = v_u_5
				[26] = collectionTable
				[27] = startDraw
				[28] = sheathe
				[29] = flag_14
				[30] = stateTableTable
				[31] = flag_71
				[32] = entryData
				[33] = text_2
				[34] = flag_20
				[35] = HipSwap
				[36] = zero_5
				[37] = Phase
				[38] = flag_16
				[39] = outsideRing
				[40] = swordWait_2
				[41] = StartTable
				[42] = PhaseTable
				[43] = state_table
				[44] = value_5
				[45] = stateTableState
				[46] = amount_12
				[47] = assistAim
			--]]
			local Pitch2State = { ... }
			local _, v_252

			if self_14 == "SetAim" then
				v_252 = math.rad(Pitch2State[1])
				local v_284 = math.rad(Pitch2State[2])
				local flag_104 = math.max(swordSim.PitchMin, -0.9599310885968813)
				local userInputState_2 = math.min(swordSim.PitchMax, 1.2217304763960306)
				local vector2_28 = Vector2.new(math.clamp(v_252, swordSim.YawMin, swordSim.YawMax), (math.clamp(v_284, flag_104, userInputState_2)))
				flag_104 = math.rad(Pitch2State[1])
				SwordSim.setAim(swordSim, flag_104, (math.rad(Pitch2State[2])))
			elseif self_14 == "Aim" then
				local userInputState_2 = math.rad(Pitch2State[1])
				moveCursor(userInputState_2, (math.rad(Pitch2State[2])))
			elseif self_14 == "Guard" then
				flag_4 = Pitch2State[1] == true
			elseif self_14 == "Thrust" then
				flag_5 = Pitch2State[1] == true
			elseif self_14 == "PadButton" then
				local v_273 = {
					["X"] = nil,
					["Y"] = nil,
					["Z"] = nil,
					["Vector3"] = Vector3.new(0, 0, 0),
					["UserInputType"] = Enum.UserInputType.Gamepad1,
					["KeyCode"] = Enum.KeyCode[Pitch2State[1]]
				}

				if Pitch2State[2] then
					local userInputState_2 = Enum.UserInputState.Begin
				else
					local userInputState_2 = Enum.UserInputState.End
				end

				v_273.UserInputState = userInputState_2
				setButton(v_273, Pitch2State[2] == true)
			elseif self_14 == "Swing" then
				local v_273 = math.rad(Pitch2State[1])
				local userInputState_2 = math.rad(Pitch2State[2])
				local flag_104 = math.max(swordSim.PitchMin, -0.9599310885968813)
				local v_284 = math.min(swordSim.PitchMax, 1.2217304763960306)
				local vector2_29 = Vector2.new(math.clamp(v_273, swordSim.YawMin, swordSim.YawMax), (math.clamp(userInputState_2, flag_104, v_284)))
				task.wait(Pitch2State[5] or 0.4)
				v_273 = math.rad(Pitch2State[3])
				userInputState_2 = math.rad(Pitch2State[4])
				flag_104 = math.max(swordSim.PitchMin, -0.9599310885968813)
				v_284 = math.min(swordSim.PitchMax, 1.2217304763960306)
				vector2_29 = Vector2.new(math.clamp(v_273, swordSim.YawMin, swordSim.YawMax), (math.clamp(userInputState_2, flag_104, v_284)))
			elseif self_14 == "Lock" then
				CameraLock.toggle()
			elseif self_14 == "Equip" then
				canCalmDrawTable.equip()
			elseif self_14 == "LetGo" then
				canCalmDrawTable.letGo()
			elseif self_14 == "Slow" then
				local v_280 = UIState

				if Pitch2State[1] == false then
					local v_273 = 1
				else
					local userInputState_2 = Pitch2State[1]

					if type(userInputState_2) == "number" then
						local v_273 = math.clamp(Pitch2State[1], 0.01, 1)
					else
						local v_273 = Sheath.SlowMotion
					end
				end

				v_280.TimeScale = v_273
			elseif self_14 == "Hand" then
				local userInputState_2 = math.rad(Pitch2State[1])
				local vector2_30 = Vector2.new(userInputState_2, (math.rad(Pitch2State[2])))

				if flag_2 == nil or flag_2:GetAttribute("DrawStyle") ~= "Dual" then
					local flag_104 = false
				else
					local flag_104 = not flag_18
				end

				text = Body.drawStance(vector2_30.X, vector2_30.Y, flag_104)

				if Pitch2State[3] then
					v_u_4 = vector2_30
				end
			elseif self_14 == "Swipe" then
				local v_280 = (Pitch2State[3] or 0.05) * 60
				local v_273 = math.floor(v_280)
				v_280 = math.max(1, v_273)

				for index_14 = 1, v_280 do
					local v_263 = zero_3 + Vector2.new(Pitch2State[1] or 0, Pitch2State[2] or 0) / v_280
					RunService.RenderStepped:Wait()
				end
			elseif self_14 == "Hold" then
				local v_280 = Pitch2State[1] == true

				if not v_280 or value_8 == nil and flag_19 == nil and (flag_9 and (flag_10 and flag_3)) then
					v_u_5 = v_280
					table.clear(collectionTable)
				end
			elseif self_14 == "Draw" then
				if flag_9 and not flag_10 then
					canCalmDrawTable.equip()
				end

				local v_280 = Pitch2State[1]

				if v_280 ~= nil then
					local v_273 = {
						["WipeBoth"] = nil,
						["WipeRaise"] = 90,
						["OneHand"] = 135,
						["Mirror"] = 180,
						["Low"] = Sheath.Cut.Lowest
					}
					local userInputState_2 = 270 - (type(v_280) ~= "number" and (v_273[v_280] or 90) or v_280)
					local value_119 = math.rad(userInputState_2)

					if v_280 == "Front" then
						v_280 = Body.calmHand()
					else
						local v_267 = Vector2.new(math.cos(value_119), (math.sin(value_119))) * Sheath.HandRange
					end

					v_u_4 = v_280

					if flag_2 == nil or flag_2:GetAttribute("DrawStyle") ~= "Dual" then
						local flag_104 = false
					else
						local flag_104 = not flag_18
					end

					text = Body.drawStance(v_u_3.X, v_u_3.Y, flag_104)
				end

				startDraw(Pitch2State[2] or 1)
			elseif self_14 == "Sheathe" then
				sheathe()
			elseif self_14 == "Wipe" then
				canCalmDrawTable.wipe()
			elseif self_14 == "Calm" then
				flag_14 = Pitch2State[1] == true
				canCalmDrawTable.calmDraw()
			elseif self_14 == "CalmUp" then
				flag_14 = false
			elseif self_14 == "HipSwap" then
				canCalmDrawTable.hipSwap()
			elseif self_14 == "SwapHold" then
				local v_280 = Pitch2State[1]

				if type(v_280) == "number" then
					local v_273 = math.clamp(Pitch2State[1], 0.001, 1)
				else
					local v_273 = nil
				end

				stateTableTable = v_273
			elseif self_14 == "Flick" then
				canCalmDrawTable.flick(Vector2.new(Pitch2State[1] or 0, Pitch2State[2] or 0), Pitch2State[3] or 0.5)
			elseif self_14 == "Tap" then
				canCalmDrawTable.tapThrust()
			elseif self_14 == "Assist" then
				flag_71 = Pitch2State[1] ~= false
			elseif self_14 == "ShedHold" then
				local v_273 = Pitch2State[1]

				if type(v_273) == "number" then
					local v_272 = math.clamp(Pitch2State[1], 0, 1)
				else
					Pitch2State = nil
				end

				entryData = Pitch2State
			end

			Pitch2State = canCalmDrawTable.getPose()
			local v_273 = {
				["Engaged"] = flag_3,
				["Hands"] = text_2
			}

			if value_8 then
				local v_280 = flag_20
			else
				local v_280 = HipSwap.mirrored(flag_2)
			end

			v_273.Mirrored = v_280
			v_273.Swapping = value_8 ~= nil
			v_273.SwapPending = flag_19 ~= nil

			if value_8 == nil then
				local v_280 = 0
			else
				local userInputState_2 = (UIState.now() - value_8) / HipSwap.timeFor(flag_2)
				local v_280 = math.clamp(userInputState_2, 0.001, 1)
			end

			v_273.SwapShare = v_280
			v_273.CanHipSwap = canCalmDrawTable.canHipSwap()
			v_273.Shedding = zero_5 ~= nil

			if Phase then
				local v_280 = Phase.Phase
			else
				local v_280 = false
			end

			v_273.HalfDraw = v_280
			v_273.SlideShare = flag_16
			local v_280 = flag_18 and not flag_9

			if v_280 then
				v_280 = UIState.Forging or outsideRing() or swordWait_2() > 0
			end

			v_273.Lowered = v_280
			v_273.SwordWait = swordWait_2()
			v_273.CanEquip = canCalmDrawTable.canEquip()
			v_273.Sheathed = flag_9
			v_273.Ready = flag_10
			v_273.Holding = v_u_5

			if StartTable then
				local text_5 = "Slide"
			elseif PhaseTable then
				local Phase_8 = PhaseTable.Phase
			elseif state_table then
				local Phase_9 = state_table.Phase
			else
				v_280 = false
			end

			v_273.Drawing = v_280

			if PhaseTable then
				local userInputState_2 = math.deg(PhaseTable.Arc)
				local v_281 = math.floor(userInputState_2)
			else
				v_280 = nil
			end

			v_273.Arc = v_280
			v_273.Sheathing = value_5 ~= nil
			local value_120 = flag_16 * 100
			v_273.SlideShare = math.floor(value_120) / 100

			if stateTableState then
				local Phase_10 = stateTableState.Phase
			else
				local flag_105 = false
			end

			v_273.Wiping = value_120
			value_120 = amount_12 * 100
			v_273.Wipe = math.floor(value_120) / 100
			v_273.Stance = text
			local v_282 = {}
			local flag_104 = math.deg(v_u_3.X)
			local v_283 = math.floor(flag_104)
			local v_284 = math.deg(v_u_3.Y)
			__set_list(v_282, 1, {v_283, (math.floor(v_284))})
			v_273.Hand = v_282
			v_273.Staggered = canCalmDrawTable.isStaggered()
			v_283 = math.deg(Pitch2State.Yaw)
			v_273.Yaw = math.floor(v_283)
			local v_285 = math.deg(Pitch2State.Pitch)
			v_273.Pitch = math.floor(v_285)
			local v_286 = math.deg(Pitch2State.Roll)
			v_273.Roll = math.floor(v_286)
			v_273.Thrust = Pitch2State.Thrust
			v_273.Guard = Pitch2State.Guard
			local v_287 = math.deg(swordSim.AimYaw)
			v_273.AimYaw = math.floor(v_287)
			local v_288 = math.deg(swordSim.AimPitch)
			v_273.AimPitch = math.floor(v_288)
			local v_289 = {}
			v_284 = math.deg(zero_4.X)
			local v_290 = math.floor(v_284)
			local v_291 = math.deg(zero_4.Y)
			__set_list(v_289, 1, {v_290, (math.floor(v_291))})
			v_273.Cursor = v_289
			local value_121 = SwordSim.speed(swordSim) * 10
			v_273.Speed = math.floor(value_121) / 10
			v_273.Dual = Pitch2State.Dual
			v_290 = math.deg(Pitch2State.Yaw2)
			v_273.Yaw2 = math.floor(v_290)
			local Pitch2_2 = Pitch2State.Pitch2
			local v_292 = math.deg(Pitch2_2)
			v_273.Pitch2 = math.floor(v_292)
			local flag_106 = math.deg(Pitch2State.Roll2)
			v_273.Roll2 = math.floor(flag_106)
			v_273.Assist = flag_71
			local v_293
			flag_106, v_293 = assistAim()

			if flag_106 and v_293 then
				local v_294 = {}
				v_291 = math.deg(flag_106)
				flag_106 = math.floor(v_291)
				v_291 = math.deg(v_293)
				__set_list(v_294, 1, {flag_106, (math.floor(v_291))})
			else
				local flag_107 = false
			end

			v_273.AssistAim = Pitch2_2
			return v_273
		end
		StudioSwordInput_2.OnInvoke = getStateTable_2

		StudioSwordInput_2.Parent = ReplicatedStorage
	end
end
canCalmDrawTable.start = start

return canCalmDrawTable
