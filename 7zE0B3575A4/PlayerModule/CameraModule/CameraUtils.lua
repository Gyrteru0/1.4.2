-- [[ game.StarterPlayer.PlayerModule.CameraModule.CameraUtils ]]
-- Decompiled with x2125.xyz
local Players = game:GetService("Players")
local UserInputService = game:GetService("UserInputService")
local UserGameSettings = UserSettings():GetService("UserGameSettings")
local IsFiniteTable = {}

local function round(value: number) --[[ Line: 12 ]]
	local v_1 = value + 0.5
	return math.floor(v_1)
end

local capturedVar_u_2 = {}
capturedVar_u_2.__index = capturedVar_u_2

local function new(self, param) --[[ Line: 22 ]]
	--[[
	Upvalues:
		[1] = capturedVar_u_2
	--]]
	return setmetatable({
		nil,
		["math"] = nil,
		["floor"] = nil,
		["round"] = 0,
		["freq"] = self,
		["goal"] = param,
		["pos"] = param
	}, capturedVar_u_2)
end
capturedVar_u_2.new = new

local function step(self_2, value_2: number) --[[ Line: 32 ]]
	local value_3 = self_2.freq * 2 * math.pi
	local goal = self_2.goal
	local vel = self_2.vel
	local value_4 = self_2.pos - goal
	local v_3 = -value_3 * value_2
	local value_5 = math.exp(v_3)
	v_3 = (value_4 * (value_3 * value_2 + 1) + vel * value_2) * value_5 + goal
	local v_4 = (vel * (1 - value_3 * value_2) - value_4 * (value_3 * value_3 * value_2)) * value_5
	self_2.pos = v_3
	self_2.vel = v_4
	return v_3
end
capturedVar_u_2.step = step

IsFiniteTable.Spring = capturedVar_u_2

local function map(self_3: number, value_6: number, value_7: number, value_8: number, value_9: number) --[[ Line: 54 ]]
	return (self_3 - value_6) * (value_9 - value_8) / (value_7 - value_6) + value_8
end
IsFiniteTable.map = map

local function mapClamp(self_4: number, value_10: number, value_11: number, value_12: number, value_13: number) --[[ Line: 59 ]]
	local v_5 = (self_4 - value_10) * (value_13 - value_12) / (value_11 - value_10) + value_12
	local v_6 = math.min(value_12, value_13)
	local v_7 = math.max(value_12, value_13)
	return math.clamp(v_5, v_6, v_7)
end
IsFiniteTable.mapClamp = mapClamp

local function getLooseBoundingSphere(self_5) --[[ Line: 68 ]]
	local entry = table.create(#self_5)

	for index, position in pairs(self_5) do
		entry[index] = position.Position
	end

	local entry_2 = entry[1]
	local Magnitude = 0

	for index_2, entry_3 in ipairs(entry) do
		local v_9 = (entry_3 - Magnitude_2).Magnitude

		if Magnitude >= v_9 then
			continue
		end

		entry_2 = entry_3
		Magnitude = v_9
	end

	local v_9 = entry_2
	Magnitude = 0

	for index_3, entry_4 in ipairs(entry) do
		local Magnitude_2 = (entry_4 - entry_2).Magnitude

		if Magnitude >= Magnitude_2 then
			continue
		end

		v_9 = entry_4
		Magnitude = Magnitude_2
	end

	Magnitude = (entry_2 + v_9) * 0.5
	local value_14 = (entry_2 - v_9).Magnitude * 0.5

	for index_4, entry_5 in ipairs(entry) do
		v_9 = (entry_5 - Magnitude).Magnitude

		if value_14 >= v_9 then
			continue
		end

		Magnitude = Magnitude + (v_9 - value_14) * 0.5 * (entry_5 - Magnitude).Unit
		value_14 = (v_9 + value_14) * 0.5
	end

	return Magnitude, value_14
end
IsFiniteTable.getLooseBoundingSphere = getLooseBoundingSphere

local function sanitizeAngle(self_6: number) --[[ Line: 124 ]]
	return (self_6 + math.pi) % (math.pi * 2) - math.pi
end
IsFiniteTable.sanitizeAngle = sanitizeAngle

local function Round(self_7: number, param_2: number) --[[ Line: 129 ]]
	local value_15 = 10 ^ param_2
	local value_16 = self_7 * value_15 + 0.5
	return math.floor(value_16) / value_15
end
IsFiniteTable.Round = Round

local function IsFinite(self_8: number) --[[ Line: 134 ]]
	local flag

	if self_8 == self_8 and self_8 ~= (1 / 0) then
		flag = self_8 ~= (-1 / 0)
	else
		flag = false
	end

	return flag
end
IsFiniteTable.IsFinite = IsFinite

local function IsFiniteVector3(self_9: vector) --[[ Line: 138 ]]
	--[[
	Upvalues:
		[1] = IsFiniteTable
	--]]
	local flag_2 = IsFiniteTable.IsFinite(self_9.X) and IsFiniteTable.IsFinite(self_9.Y)

	if flag_2 then
		flag_2 = IsFiniteTable.IsFinite(self_9.Z)
	end

	return flag_2
end
IsFiniteTable.IsFiniteVector3 = IsFiniteVector3

local function GetAngleBetweenXZVectors(self_10: vector, X: vector) --[[ Line: 143 ]]
	local v_10 = X.X * self_10.Z - X.Z * self_10.X
	local v_11 = X.X * self_10.X + X.Z * self_10.Z
	return math.atan2(v_10, v_11)
end
IsFiniteTable.GetAngleBetweenXZVectors = GetAngleBetweenXZVectors

local function RotateVectorByAngleAndRound(self_11: vector, value_17: number, value_18: number) --[[ Line: 147 ]]
	if self_11.Magnitude <= 0 then
		return 0
	end

	local Unit = self_11.Unit
	local value_19 = math.atan2(Unit.Z, Unit.X)
	local value_20 = (math.atan2(Unit.Z, Unit.X) + value_17) / value_18 + 0.5
	return math.floor(value_20) * value_18 - value_19
end
IsFiniteTable.RotateVectorByAngleAndRound = RotateVectorByAngleAndRound

local function SCurveTranform(param_3: number) --[[ Line: 161 ]]
	local value_21 = math.clamp(param_3, -1, 1)

	if value_21 >= 0 then
		return value_21 * 0.35 / (0.35 - value_21 + 1)
	else
		return -(-value_21 * 0.8 / (value_21 + 0.8 + 1))
	end
end

local function toSCurveSpace(value_22: number) --[[ Line: 170 ]]
	return (math.abs(value_22) * 2 - 1) * 1.1 - 0.1
end

local function fromSCurveSpace(value_23: number) --[[ Line: 174 ]]
	return value_23 / 2 + 0.5
end

local function GamepadLinearToCurve(self_12: userdata) --[[ Line: 178 ]]
	local function onAxis(param_4) --[[ Line: 179 ]]
		local value_24 = param_4 < 0 and -1 or 1
		local value_25 = math.abs(param_4)
		local value_26 = (math.abs(value_25) * 2 - 1) * 1.1 - 0.1
		value_25 = math.clamp(value_26, -1, 1)

		if value_25 >= 0 then
			value_26 = value_25 * 0.35 / (0.35 - value_25 + 1)
		else
			value_26 = -(-value_25 * 0.8 / (value_25 + 0.8 + 1))
		end

		value_25 = (value_26 / 2 + 0.5) * value_24
		return math.clamp(value_25, -1, 1)
	end

	local X_2 = self_12.X
	local value_27 = X_2 < 0 and -1 or 1
	local value_28 = math.abs(X_2)
	local value_29 = (math.abs(value_28) * 2 - 1) * 1.1 - 0.1
	value_28 = math.clamp(value_29, -1, 1)

	if value_28 >= 0 then
		value_29 = value_28 * 0.35 / (0.35 - value_28 + 1)
	else
		value_29 = -(-value_28 * 0.8 / (value_28 + 0.8 + 1))
	end

	value_28 = (value_29 / 2 + 0.5) * value_27
	local v_12 = math.clamp(value_28, -1, 1)
	local Y = self_12.Y
	local value_30 = Y < 0 and -1 or 1
	local value_31 = math.abs(Y)
	local value_32 = (math.abs(value_31) * 2 - 1) * 1.1 - 0.1
	value_31 = math.clamp(value_32, -1, 1)

	if value_31 >= 0 then
		value_32 = value_31 * 0.35 / (0.35 - value_31 + 1)
	else
		value_32 = -(-value_31 * 0.8 / (value_31 + 0.8 + 1))
	end

	value_31 = (value_32 / 2 + 0.5) * value_30
	return Vector2.new(v_12, (math.clamp(value_31, -1, 1)))
end
IsFiniteTable.GamepadLinearToCurve = GamepadLinearToCurve

local function ConvertCameraModeEnumToStandard(self_13) --[[ Line: 192 ]]
	if self_13 == Enum.TouchCameraMovementMode.Default then
		return Enum.ComputerCameraMovementMode.Follow
	elseif self_13 == Enum.ComputerCameraMovementMode.Default then
		return Enum.ComputerCameraMovementMode.Classic
	elseif self_13 == Enum.TouchCameraMovementMode.Classic or (self_13 == Enum.DevTouchCameraMovementMode.Classic or (self_13 == Enum.DevComputerCameraMovementMode.Classic or self_13 == Enum.ComputerCameraMovementMode.Classic)) then
		return Enum.ComputerCameraMovementMode.Classic
	elseif self_13 == Enum.TouchCameraMovementMode.Follow or (self_13 == Enum.DevTouchCameraMovementMode.Follow or (self_13 == Enum.DevComputerCameraMovementMode.Follow or self_13 == Enum.ComputerCameraMovementMode.Follow)) then
		return Enum.ComputerCameraMovementMode.Follow
	elseif self_13 == Enum.TouchCameraMovementMode.Orbital or (self_13 == Enum.DevTouchCameraMovementMode.Orbital or (self_13 == Enum.DevComputerCameraMovementMode.Orbital or self_13 == Enum.ComputerCameraMovementMode.Orbital)) then
		return Enum.ComputerCameraMovementMode.Orbital
	elseif self_13 == Enum.ComputerCameraMovementMode.CameraToggle or self_13 == Enum.DevComputerCameraMovementMode.CameraToggle then
		return Enum.ComputerCameraMovementMode.CameraToggle
	elseif self_13 == Enum.DevTouchCameraMovementMode.UserChoice or self_13 == Enum.DevComputerCameraMovementMode.UserChoice then
		return Enum.DevComputerCameraMovementMode.UserChoice
	else
		return Enum.ComputerCameraMovementMode.Classic
	end
end
IsFiniteTable.ConvertCameraModeEnumToStandard = ConvertCameraModeEnumToStandard

local function getMouse() --[[ Line: 249 ]]
	--[[
	Upvalues:
		[1] = Players
	--]]
	local localPlayer = Players.LocalPlayer

	if not localPlayer then
		Players:GetPropertyChangedSignal("LocalPlayer"):Wait()
		localPlayer = Players.LocalPlayer
	end

	assert(localPlayer)
	return localPlayer:GetMouse()
end

local text = ""
local param_5 = nil

local function setMouseIconOverride(self_14: string) --[[ Line: 261 ]]
	--[[
	Upvalues:
		[1] = Players
		[2] = param_5
		[3] = text
	--]]
	local localPlayer_2 = Players.LocalPlayer

	if not localPlayer_2 then
		Players:GetPropertyChangedSignal("LocalPlayer"):Wait()
		localPlayer_2 = Players.LocalPlayer
	end

	assert(localPlayer_2)
	local Icon = localPlayer_2:GetMouse()

	if Icon.Icon ~= param_5 then
		local Icon_2 = Icon.Icon
	end

	Icon.Icon = self_14
	param_5 = self_14
end
IsFiniteTable.setMouseIconOverride = setMouseIconOverride

local function restoreMouseIcon() --[[ Line: 272 ]]
	--[[
	Upvalues:
		[1] = Players
		[2] = param_5
		[3] = text
	--]]
	local localPlayer_3 = Players.LocalPlayer

	if not localPlayer_3 then
		Players:GetPropertyChangedSignal("LocalPlayer"):Wait()
		localPlayer_3 = Players.LocalPlayer
	end

	assert(localPlayer_3)
	local Icon_3 = localPlayer_3:GetMouse()

	if Icon_3.Icon == param_5 then
		Icon_3.Icon = text
	end

	param_5 = nil
end
IsFiniteTable.restoreMouseIcon = restoreMouseIcon

local v_u_13 = Enum.MouseBehavior.Default
local param_6 = nil

local function setMouseBehaviorOverride(self_15) --[[ Line: 283 ]]
	--[[
	Upvalues:
		[1] = UserInputService
		[2] = param_6
		[3] = v_u_13
	--]]
	if UserInputService.MouseBehavior ~= param_6 then
		v_u_13 = UserInputService.MouseBehavior
	end

	UserInputService.MouseBehavior = self_15
	param_6 = self_15
end
IsFiniteTable.setMouseBehaviorOverride = setMouseBehaviorOverride

local function restoreMouseBehavior() --[[ Line: 292 ]]
	--[[
	Upvalues:
		[1] = UserInputService
		[2] = param_6
		[3] = v_u_13
	--]]
	if UserInputService.MouseBehavior == param_6 then
		UserInputService.MouseBehavior = v_u_13
	end

	param_6 = nil
end
IsFiniteTable.restoreMouseBehavior = restoreMouseBehavior

local v_u_14 = Enum.RotationType.MovementRelative
local param_7 = nil

local function setRotationTypeOverride(self_16) --[[ Line: 301 ]]
	--[[
	Upvalues:
		[1] = UserGameSettings
		[2] = param_7
		[3] = v_u_14
	--]]
	if UserGameSettings.RotationType ~= param_7 then
		v_u_14 = UserGameSettings.RotationType
	end

	UserGameSettings.RotationType = self_16
	param_7 = self_16
end
IsFiniteTable.setRotationTypeOverride = setRotationTypeOverride

local function restoreRotationType() --[[ Line: 310 ]]
	--[[
	Upvalues:
		[1] = UserGameSettings
		[2] = param_7
		[3] = v_u_14
	--]]
	if UserGameSettings.RotationType == param_7 then
		UserGameSettings.RotationType = v_u_14
	end

	param_7 = nil
end
IsFiniteTable.restoreRotationType = restoreRotationType

return IsFiniteTable
