-- [[ game.StarterPlayer.PlayerModule.ControlModule.VehicleController ]]
-- Decompiled with x2125.xyz
local VehicleContext = script.Parent.Parent:WaitForChild("InputContexts"):WaitForChild("VehicleContext")
local ThrottleAction = VehicleContext:WaitForChild("ThrottleAction")
local SteerAction = VehicleContext:WaitForChild("SteerAction")
require(script.Parent.Parent:WaitForChild("CommonUtils")).get("FlagUtil")
local capturedVar_u_1 = {}
capturedVar_u_1.__index = capturedVar_u_1

local function new() --[[ Line: 23 ]]
	--[[
	Upvalues:
		[1] = capturedVar_u_1
	--]]
	local v_2 = setmetatable({}, capturedVar_u_1)
	v_2.enabled = false
	v_2.vehicleSeat = nil
	return v_2
end
capturedVar_u_1.new = new

local function Enable(self, flag: boolean, flag_2: userdata) --[[ Line: 32 ]]
	--[[
	Upvalues:
		[1] = VehicleContext
	--]]
	if flag == self.enabled and flag_2 == self.vehicleSeat then
		return
	else
		self.enabled = flag

		if flag then
			if flag_2 then
				self.vehicleSeat = flag_2
				VehicleContext.Enabled = true
			end
		else
			VehicleContext.Enabled = false
			self.vehicleSeat = nil
			return
		end
	end
end
capturedVar_u_1.Enable = Enable

local function Update(self_2, value: vector, flag_3: boolean) --[[ Line: 53 ]]
	--[[
	Upvalues:
		[1] = ThrottleAction
		[2] = SteerAction
	--]]
	if not self_2.vehicleSeat then
		return value, false
	end

	if not flag_3 then
		local X = self_2.vehicleSeat.Occupant.RootPart.CFrame:VectorToObjectSpace(value)
		self_2.vehicleSeat.ThrottleFloat = self_2:ComputeThrottle(X)
		self_2.vehicleSeat.SteerFloat = self_2:ComputeSteer(X)
		return Vector3.new(0, 0, 0), true
	end

	local X = ThrottleAction:GetState()
	local value_2 = SteerAction:GetState()
	local value_3 = -X
	X = value + Vector3.new(value_2, 0, value_3)
	self_2.vehicleSeat.ThrottleFloat = -X.Z
	self_2.vehicleSeat.SteerFloat = X.X
	return X, true
end
capturedVar_u_1.Update = Update

local function ComputeThrottle(self_3, Z) --[[ Line: 80 ]]
	return Z == Vector3.new(0, 0, 0) and 0 or -Z.Z
end
capturedVar_u_1.ComputeThrottle = ComputeThrottle

local function ComputeSteer(self_4, x) --[[ Line: 88 ]]
	if x == Vector3.new(0, 0, 0) then
		return 0
	end

	local value_4 = -x.x
	local value_5 = -x.z
	return -math.atan2(value_4, value_5) * 57.29577951308232
end
capturedVar_u_1.ComputeSteer = ComputeSteer

return capturedVar_u_1
