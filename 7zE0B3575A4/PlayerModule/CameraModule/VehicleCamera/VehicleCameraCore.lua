-- [[ game.StarterPlayer.PlayerModule.CameraModule.VehicleCamera.VehicleCameraCore ]]
-- Decompiled with x2125.xyz
local CameraUtils = require(script.Parent.Parent.CameraUtils)
local VehicleCameraConfig = require(script.Parent.VehicleCameraConfig)
local map = CameraUtils.map
local mapClamp = CameraUtils.mapClamp
local sanitizeAngle = CameraUtils.sanitizeAngle

local function getYaw(param) --[[ Line: 10 ]]
	--[[
	Upvalues:
		[1] = sanitizeAngle
	--]]
	local v_1, v_2 = param:toEulerAnglesYXZ()
	return sanitizeAngle(v_2)
end

local function getPitch(param_2) --[[ Line: 16 ]]
	--[[
	Upvalues:
		[1] = sanitizeAngle
	--]]
	return sanitizeAngle((param_2:toEulerAnglesYXZ()))
end

local function stepSpringAxis(value, value_2, value_3, value_4, value_5) --[[ Line: 22 ]]
	--[[
	Upvalues:
		[1] = sanitizeAngle
	--]]
	local value_6 = sanitizeAngle(value_4 - value_3)
	local v_3 = -value_2 * value
	local value_7 = math.exp(v_3)
	return sanitizeAngle((value_6 * (1 + value_2 * value) + value_5 * value) * value_7 + value_3), (value_5 * (1 - value_2 * value) - value_6 * (value_2 * value_2 * value)) * value_7
end

local newTable = {}
newTable.__index = newTable

local function new(self, param_3, value_8) --[[ Line: 37 ]]
	--[[
	Upvalues:
		[1] = newTable
	--]]
	local state_table = {
		nil,
		["toEulerAnglesYXZ"] = nil,
		["getYaw"] = nil,
		["getPitch"] = nil,
		["math"] = nil,
		["fRising"] = self,
		["fFalling"] = param_3,
		["g"] = value_8,
		["p"] = value_8,
		["v"] = value_8 * 0
	}
	return setmetatable(state_table, newTable)
end
newTable.new = new

local function step(self_2, value_9) --[[ Line: 47 ]]
	local fRising = self_2.fRising
	local g = self_2.g
	local v = self_2.v
	local amount = (math.pi * 2)

	if v > 0 then
		local fRising_2 = fRising or v_19
	end

	local value_10 = amount * self_2.fFalling
	amount = self_2.p - g
	local v_4 = -value_10 * value_9
	local value_11 = math.exp(v_4)
	v_4 = (amount * (1 + value_10 * value_9) + v * value_9) * value_11 + g
	local v_5 = (v * (1 - value_10 * value_9) - amount * (value_10 * value_10 * value_9)) * value_11
	self_2.p = v_4
	self_2.v = v_5
	return v_4
end
newTable.step = step

local newState = {}
newState.__index = newState

local function new_2(self_3) --[[ Line: 74 ]]
	--[[
	Upvalues:
		[1] = sanitizeAngle
		[2] = newTable
		[3] = VehicleCameraConfig
		[4] = newState
	--]]
	local v_6 = typeof(self_3) == "CFrame"
	assert(v_6)
	local stateTableState = {
		["exp"] = nil,
		["stepSpringAxis"] = nil,
		["fRising"] = 0,
		["g"] = nil,
		["p"] = nil,
		["v"] = 0,
		["setmetatable"] = nil,
		["new"] = nil
	}
	local v_7, v_8 = self_3:toEulerAnglesYXZ()
	stateTableState.yawG = sanitizeAngle(v_8)
	v_8, v_7 = self_3:toEulerAnglesYXZ()
	stateTableState.yawP = sanitizeAngle(v_7)
	stateTableState.pitchG = sanitizeAngle((self_3:toEulerAnglesYXZ()))
	stateTableState.pitchP = sanitizeAngle((self_3:toEulerAnglesYXZ()))
	stateTableState.fSpringYaw = newTable.new(VehicleCameraConfig.yawReponseDampingRising, VehicleCameraConfig.yawResponseDampingFalling, 0)
	stateTableState.fSpringPitch = newTable.new(VehicleCameraConfig.pitchReponseDampingRising, VehicleCameraConfig.pitchResponseDampingFalling, 0)
	return setmetatable(stateTableState, newState)
end
newState.new = new_2

local function setGoal(self_4, param_4) --[[ Line: 101 ]]
	--[[
	Upvalues:
		[1] = sanitizeAngle
	--]]
	local v_9 = typeof(param_4) == "CFrame"
	assert(v_9)
	local v_10
	v_9, v_10 = param_4:toEulerAnglesYXZ()
	self_4.yawG = sanitizeAngle(v_10)
	self_4.pitchG = sanitizeAngle((param_4:toEulerAnglesYXZ()))
end
newState.setGoal = setGoal

local function getCFrame(self_5) --[[ Line: 108 ]]
	return CFrame.fromEulerAnglesYXZ(self_5.pitchP, self_5.yawP, 0)
end
newState.getCFrame = getCFrame

local function step_2(self_6, value_12, param_5, param_6, value_13) --[[ Line: 112 ]]
	--[[
	Upvalues:
		[1] = mapClamp
		[2] = map
		[3] = VehicleCameraConfig
		[4] = sanitizeAngle
	--]]
	local v_11 = typeof(value_12) == "number"
	assert(v_11)
	v_11 = typeof(param_6) == "number"
	assert(v_11)
	v_11 = typeof(param_5) == "number"
	assert(v_11)
	v_11 = typeof(value_13) == "number"
	assert(v_11)
	local mapClamp_2 = mapClamp
	local yawV = map(value_13, 0, 1, param_6, 0)
	local mapClamp_3 = math.rad(VehicleCameraConfig.cutoffMinAngularVelYaw)
	v_21.g = mapClamp_2(yawV, mapClamp_3, math.rad(VehicleCameraConfig.cutoffMaxAngularVelYaw), 1, 0)
	mapClamp_3 = mapClamp
	local v_12 = map(value_13, 0, 1, param_5, 0)
	mapClamp_2 = math.rad(VehicleCameraConfig.cutoffMinAngularVelPitch)
	v_22.g = mapClamp_3(v_12, mapClamp_2, math.rad(VehicleCameraConfig.cutoffMaxAngularVelPitch), 1, 0)
	mapClamp_3 = (math.pi * 2) * VehicleCameraConfig.yawStiffness * self_6.fSpringYaw:step(value_12)
	local value_14 = (math.pi * 2) * VehicleCameraConfig.pitchStiffness * self_6.fSpringPitch:step(value_12) * map(value_13, 0, 1, 1, VehicleCameraConfig.firstPersonResponseMul)
	local value_15 = mapClamp_3 * map(value_13, 0, 1, 1, VehicleCameraConfig.firstPersonResponseMul)
	local yawG = self_6.yawG
	yawV = self_6.yawV
	local value_16 = sanitizeAngle(self_6.yawP - yawG)
	local v_13 = -value_15 * value_12
	local value_17 = math.exp(v_13)
	local v_14 = sanitizeAngle((value_16 * (1 + value_15 * value_12) + yawV * value_12) * value_17 + yawG)
	local v_15 = (yawV * (1 - value_15 * value_12) - value_16 * (value_15 * value_15 * value_12)) * value_17
	self_6.yawP = v_14
	self_6.yawV = v_15
	local pitchG = self_6.pitchG
	local pitchV = self_6.pitchV
	local value_18 = sanitizeAngle(self_6.pitchP - pitchG)
	local v_16 = -value_14 * value_12
	local value_19 = math.exp(v_16)
	local v_17 = sanitizeAngle((value_18 * (1 + value_14 * value_12) + pitchV * value_12) * value_19 + pitchG)
	local v_18 = (pitchV * (1 - value_14 * value_12) - value_18 * (value_14 * value_14 * value_12)) * value_19
	self_6.pitchP = v_17
	self_6.pitchV = v_18
	return self_6:getCFrame()
end
newState.step = step_2

local capturedVar_u_19 = {}
capturedVar_u_19.__index = capturedVar_u_19

local function new_3(self_7) --[[ Line: 160 ]]
	--[[
	Upvalues:
		[1] = newState
		[2] = capturedVar_u_19
	--]]
	local v_20 = {
		nil,
		["vrs"] = newState.new(self_7)
	}
	return setmetatable(v_20, capturedVar_u_19)
end
capturedVar_u_19.new = new_3

local function step_3(self_8, param_7, param_8, param_9, param_10) --[[ Line: 166 ]]
	return self_8.vrs:step(param_7, param_8, param_9, param_10)
end
capturedVar_u_19.step = step_3

local function setTransform(self_9, param_11) --[[ Line: 170 ]]
	self_9.vrs:setGoal(param_11)
end
capturedVar_u_19.setTransform = setTransform

return capturedVar_u_19
