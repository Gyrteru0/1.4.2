-- [[ game.StarterPlayer.PlayerModule.CameraModule.Poppercam ]]
-- Decompiled with x2125.xyz
local getUserFlag = require(script.Parent.Parent:WaitForChild("CommonUtils")).get("FlagUtil")
local ZoomController = require(script.Parent:WaitForChild("ZoomController"))
local flag = getUserFlag.getUserFlag("UserFixCameraFPError")
local newTable = {}
newTable.__index = newTable
local cFrame = CFrame.new()

local function cframeToAxis(param: userdata) --[[ Line: 18 ]]
	local value, value_10 = param:ToAxisAngle()
	return value * value_10
end

local function axisToCFrame(position: vector) --[[ Line: 23 ]]
	--[[
	Upvalues:
		[1] = cFrame
	--]]
	local Magnitude = position.Magnitude

	if Magnitude > 0.00001 then
		return CFrame.fromAxisAngle(position, Magnitude)
	else
		return cFrame
	end
end

local function extractRotation(param_2: userdata) --[[ Line: 31 ]]
	local v_2, _, _, v_3, v_4, v_5, v_6, v_7, v_8, v_9, v_10, v_11 = param_2:GetComponents()
	return CFrame.new(0, 0, 0, v_3, v_4, v_5, v_6, v_7, v_8, v_9, v_10, v_11)
end

local function new() --[[ Line: 36 ]]
	--[[
	Upvalues:
		[1] = newTable
	--]]
	return setmetatable({ nil }, newTable)
end
newTable.new = new

local function Step(self, value_2: number, delta: userdata) --[[ Line: 42 ]]
	--[[
	Upvalues:
		[1] = cFrame
	--]]
	local position_2 = self.lastCFrame or delta
	self.lastCFrame = delta
	local v_12, _, _, v_13, v_14, v_15, v_16, v_17, v_18, v_19, v_20, v_21 = delta:GetComponents()
	local cFrame_2 = CFrame.new(0, 0, 0, v_13, v_14, v_15, v_16, v_17, v_18, v_19, v_20, v_21)
	local v_22, _, _, v_23, v_24, v_25, v_26, v_27, v_28, v_29, v_30, v_31 = position_2:GetComponents()
	local cFrame_3 = CFrame.new(0, 0, 0, v_23, v_24, v_25, v_26, v_27, v_28, v_29, v_30, v_31)
	local value_3 = (delta.Position - position_2.Position) / value_2
	local value_4, value_11 = (cFrame_2 * cFrame_3:inverse()):ToAxisAngle()
	local value_5 = value_4 * value_11 / value_2
	return {
		["new"] = nil,
		["extractRotation"] = nil,
		["lastCFrame"] = nil,
		["extrapolate"] = function(value_6) --[[ Line: 57 ]]
			--[[
			Upvalues:
				[1] = value_3
				[2] = value_12
				[3] = value_5
				[4] = cFrame
				[5] = cFrame_2
			--]]
			local value_7 = value_3 * value_6 + value_12
			local position_3 = value_5 * value_6
			local Magnitude_2 = position_3.Magnitude
			local cFrame_4

			if Magnitude_2 > 0.00001 then
				cFrame_4 = CFrame.fromAxisAngle(position_3, Magnitude_2)
			else
				cFrame_4 = cFrame
			end

			return cFrame_4 * cFrame_2 + value_7
		end,
		["posVelocity"] = value_3,
		["rotVelocity"] = value_5
	}
end
newTable.Step = Step

local function Reset(self_2) --[[ Line: 70 ]]
	self_2.lastCFrame = nil
end
newTable.Reset = Reset

local BaseOcclusion = require(script.Parent:WaitForChild("BaseOcclusion"))
local capturedVar_u_33 = setmetatable({}, BaseOcclusion)
capturedVar_u_33.__index = capturedVar_u_33

local function new_2() --[[ Line: 81 ]]
	--[[
	Upvalues:
		[1] = BaseOcclusion
		[2] = capturedVar_u_33
		[3] = newTable
	--]]
	local baseOcclusion = BaseOcclusion.new()
	local v_34 = setmetatable(baseOcclusion, capturedVar_u_33)
	v_34.focusExtrapolator = newTable.new()
	return v_34
end
capturedVar_u_33.new = new_2

local function GetOcclusionMode(self_3) --[[ Line: 87 ]]
	return Enum.DevCameraOcclusionMode.Zoom
end
capturedVar_u_33.GetOcclusionMode = GetOcclusionMode

local function Enable(self_4, param_3) --[[ Line: 91 ]]
	self_4.focusExtrapolator:Reset()
end
capturedVar_u_33.Enable = Enable

local function Update(self_5, param_4, delta_2, delta_3) --[[ Line: 95 ]]
	--[[
	Upvalues:
		[1] = flag
		[2] = ZoomController
	--]]
	local value_8

	if flag then
		value_8 = CFrame.lookAlong(delta_3.Position, -delta_2.LookVector) * CFrame.new(0, 0, 0, -1, 0, 0, 0, 1, 0, 0, 0, -1)
	else
		value_8 = CFrame.new(delta_3.Position, delta_2.Position) * CFrame.new(0, 0, 0, -1, 0, 0, 0, 1, 0, 0, 0, -1)
	end

	local v_35 = self_5.focusExtrapolator:Step(param_4, value_8)
	local value_9 = ZoomController.Update(param_4, value_8, v_35)
	return value_8 * CFrame.new(0, 0, value_9), delta_3
end
capturedVar_u_33.Update = Update

local function CharacterAdded(self_6, param_5, param_6) --[[ Line: 112 ]] end
capturedVar_u_33.CharacterAdded = CharacterAdded

local function CharacterRemoving(self_7, param_7, param_8) --[[ Line: 116 ]] end
capturedVar_u_33.CharacterRemoving = CharacterRemoving

local function OnCameraSubjectChanged(self_8, param_9) --[[ Line: 118 ]] end
capturedVar_u_33.OnCameraSubjectChanged = OnCameraSubjectChanged

return capturedVar_u_33
