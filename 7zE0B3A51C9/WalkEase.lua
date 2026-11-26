-- [[ game.StarterPlayer.StarterPlayerScripts.Client.WalkEase ]]
-- Decompiled with x2125.xyz
local Players = game:GetService("Players")
local ReplicatedStorage = game:GetService("ReplicatedStorage")
local RunService = game:GetService("RunService")
local StarterPlayer = game:GetService("StarterPlayer")
local SwordConfig = require(ReplicatedStorage:WaitForChild("Shared"):WaitForChild("SwordConfig"))
local baseSpeedTable = {}
local localPlayer = Players.LocalPlayer
local Unit = Vector3.new(0, 0, 0)
local Unit_2 = Vector3.new(0, 0, 0)
local value = os.clock()
local amount = 0
local amount_2 = 0
local amount_3 = 0
local vector2 = nil
local param = false
local vector3 = Vector3.new(0, 0, 0)

local function worldOf(X: vector, flag: boolean) --[[ Line: 91 ]]
	if not flag then
		return Vector3.new(X.X, 0, X.Z)
	end

	local camera = workspace.CurrentCamera

	if camera == nil then
		return Vector3.new(0, 0, 0)
	end

	local LookVector = camera.CFrame.LookVector
	local vector3_2 = Vector3.new(LookVector.X, 0, LookVector.Z)

	if vector3_2.Magnitude < 0.001 then
		local UpVector = camera.CFrame.UpVector
		vector3_2 = Vector3.new(UpVector.X, 0, UpVector.Z)

		if vector3_2.Magnitude < 0.001 then
			return Vector3.new(0, 0, 0)
		end
	end

	local X_2 = CFrame.lookAt(Vector3.new(0, 0, 0), vector3_2.Unit):VectorToWorldSpace(X)
	return Vector3.new(X_2.X, 0, X_2.Z)
end

local function baseSpeed() --[[ Line: 113 ]]
	--[[
	Upvalues:
		[1] = localPlayer
		[2] = SwordConfig
	--]]
	local v_1 = localPlayer.Character
	local v_2

	if v_1 then
		v_2 = v_1:GetAttribute("BaseWalkSpeed")
	else
		v_2 = v_1
	end

	if type(v_2) == "number" then
		return v_2
	else
		if v_1 then
			v_1 = v_1:FindFirstChildOfClass("Humanoid")
		end

		if v_1 then
			return v_1.WalkSpeed
		else
			return SwordConfig.Body.WalkSpeed
		end
	end
end
baseSpeedTable.baseSpeed = baseSpeed

local function boostFor(param_2: vector, param_3: vector) --[[ Line: 126 ]]
	--[[
	Upvalues:
		[1] = SwordConfig
	--]]
	local value_2 = param_2:Dot(param_3)
	local value_3 = math.clamp(value_2, -1, 1)
	value_2 = value_3 * value_3

	if value_3 >= 0 then
		local Forward = v_8.Forward
	else
		local Backwards = v_8.Backwards
	end

	return value_3 * value_2 + SwordConfig.Body.RunBoost.Sideways * (1 - value_2)
end

local function runGain(param_4: userdata, PlatformStand: userdata, value_4: number, value_5: number, value_6: number) --[[ Line: 136 ]]
	--[[
	Upvalues:
		[1] = SwordConfig
		[2] = amount
		[3] = amount_2
		[4] = amount_3
		[5] = Unit_2
	--]]
	local RunBoost = SwordConfig.Body.RunBoost
	local HumanoidRootPart = param_4:FindFirstChild("HumanoidRootPart")

	if HumanoidRootPart == nil or not HumanoidRootPart:IsA("BasePart") then
		amount = 0
		amount_2 = 0
		amount_3 = 0
		return 0
	end

	local AssemblyLinearVelocity = HumanoidRootPart.AssemblyLinearVelocity
	local X_3 = AssemblyLinearVelocity.X
	local flag_2 = Vector3.new(X_3, 0, AssemblyLinearVelocity.Z).Magnitude >= value_5 * value_4 * (amount_2 + 1) * RunBoost.Blocked and 0 or amount_3 + value_6
	local StaggerUntil = param_4:GetAttribute("StaggerUntil")

	if type(StaggerUntil) == "number" then
		local v_3 = workspace:GetServerTimeNow() < StaggerUntil
	else
		local flag_3 = false
	end

	if value_4 < RunBoost.Keep or (flag_2 >= RunBoost.BlockedFor or (X_3 or PlatformStand.PlatformStand)) then
		amount = 0
	else
		local v_4 = amount + value_6 / RunBoost.BuildTime
		amount = math.min(v_4, 1)
	end

	local vector3_3 = Vector3.new(HumanoidRootPart.CFrame.LookVector.X, 0, HumanoidRootPart.CFrame.LookVector.Z)
	local v_5 = workspace.CurrentCamera

	if v_5 then
		local vector3_4 = Vector3.new(v_5.CFrame.LookVector.X, 0, v_5.CFrame.LookVector.Z)
	else
		v_5 = Vector3.new(0, 0, 0)
	end

	if vector3_3.Magnitude > 0.001 and v_5.Magnitude > 0.001 then
		X_3 = v_5.Unit:Dot(vector3_3.Unit)
		local CameraWithin = RunBoost.CameraWithin

		if math.cos(CameraWithin) > X_3 then
			v_5 = vector3_3
		end
	else
		v_5 = vector3_3
	end

	local value_7

	if v_5.Magnitude > 0.001 and Unit_2.Magnitude > 0.001 then
		value_7 = Unit_2.Unit:Dot(v_5.Unit)
		local value_8 = math.clamp(value_7, -1, 1)
		value_7 = value_8 * value_8

		if value_8 >= 0 then
			local Forward_2 = v_5.Forward
		else
			local Backwards_2 = v_5.Backwards
		end

		local v_6 = amount * (value_8 * value_7 + SwordConfig.Body.RunBoost.Sideways * (1 - value_7))
	else
		local amount_4 = 0
	end

	if amount_2 < AssemblyLinearVelocity then
		value_7 = amount_2 + RunBoost.Forward / RunBoost.BuildTime * value_6
		amount_2 = math.min(AssemblyLinearVelocity, value_7)
	else
		value_7 = amount_2 - SwordConfig.Body.WalkAccel * value_6
		amount_2 = math.max(AssemblyLinearVelocity, value_7)
	end

	return amount_2
end

local function lose() --[[ Line: 170 ]]
	--[[
	Upvalues:
		[1] = amount
	--]]
	amount = 0
end
baseSpeedTable.lose = lose

local function ease(Unit_3: vector, flag_4: boolean) --[[ Line: 178 ]]
	--[[
	Upvalues:
		[1] = value
		[2] = param
		[3] = Unit_2
		[4] = Unit
		[5] = amount
		[6] = amount_2
		[7] = amount_3
		[8] = localPlayer
		[9] = baseSpeedTable
		[10] = SwordConfig
		[11] = runGain
	--]]
	local character = os.clock()
	local humanoid = character - value
	local value_9 = math.min(humanoid, 0.1)
	value = character

	if param then
		Unit_2 = Vector3.new(0, 0, 0)
		Unit = Vector3.new(0, 0, 0)
		amount = 0
		amount_2 = 0
		amount_3 = 0
		localPlayer:Move(Vector3.new(0, 0, 0), false)
		return
	else
		if Unit_3.Magnitude > 1 then
			Unit_3 = Unit_3.Unit
		end

		Unit = Unit_3
		character = localPlayer.Character

		if character then
			local humanoid_2 = character:FindFirstChildOfClass("Humanoid")
		else
			local character_2 = character
		end

		if humanoid == nil then
			return
		else
			local value_10 = baseSpeedTable.baseSpeed()

			if flag_4 or (Unit ~= Vector3.new(0, 0, 0) or Unit_2 ~= Vector3.new(0, 0, 0)) then
				local Unit_4 = Unit - Unit_2
				local value_11 = SwordConfig.Body.WalkAccel * value_9

				if Unit_4.Magnitude <= value_11 then
					local Unit_5 = Unit
				else
					local Unit_5 = Unit_2 + Unit_4.Unit * value_11
				end

				Unit_2 = Unit_5
				value_11 = math.min(Unit_2.Magnitude, 1)
				local value_12 = value_10 * value_11 * (runGain(character, humanoid, value_11, value_10, value_9) + 1)
				value_9 = humanoid.WalkSpeed - value_12

				if math.abs(value_9) > 0.001 then
					humanoid.WalkSpeed = value_12
				end

				localPlayer:Move(value_11 <= 0.001 and Vector3.new(0, 0, 0) or Unit_2.Unit, false)
			else
				amount = 0
				amount_2 = 0
				amount_3 = 0

				if humanoid.WalkSpeed ~= value_10 then
					humanoid.WalkSpeed = value_10
				end
			end
		end
	end
end

local function moveAction() --[[ Line: 217 ]]
	--[[
	Upvalues:
		[1] = StarterPlayer
		[2] = localPlayer
	--]]
	local v_7 = StarterPlayer:FindFirstChild("PlayerModule")
	local collection = {}

	if v_7 then
		v_7 = v_7:FindFirstChild("InputContexts")
	end

	__set_list(collection, 1, {v_7, localPlayer:FindFirstChild("InputContexts")})

	for index, v_9 in collection do
		local v_9

		if v_9 then
			v_9 = v_9:FindFirstChild("CharacterContext")
		end

		if v_9 then
			v_9 = v_9:FindFirstChild("MoveAction")
		end

		if not (v_9 and v_9:IsA("InputAction")) then
			continue
		end

		return v_9
	end

	return nil
end

local function localOf(X_4: vector, flag_5: boolean) --[[ Line: 233 ]]
	local vector3_5 = Vector3.new(X_4.X, 0, X_4.Z)

	if flag_5 then
		if vector3_5.Magnitude > 1 then
			return vector3_5.Unit
		else
			return vector3_5
		end
	else
		local camera_2 = workspace.CurrentCamera

		if camera_2 == nil or vector3_5.Magnitude < 0.001 then
			return Vector3.new(0, 0, 0)
		else
			local LookVector_2 = camera_2.CFrame.LookVector
			local vector3_6 = Vector3.new(LookVector_2.X, 0, LookVector_2.Z)

			if vector3_6.Magnitude < 0.001 then
				local UpVector_2 = camera_2.CFrame.UpVector
				vector3_6 = Vector3.new(UpVector_2.X, 0, UpVector_2.Z)

				if vector3_6.Magnitude < 0.001 then
					return Vector3.new(0, 0, 0)
				end
			end

			local Unit_6 = vector3_6.Unit
			local v_10 = -Unit_6.X
			local UpVector_2 = vector3_5:Dot((Vector3.new(Unit_6.Z, 0, v_10)))
			v_10 = -vector3_5:Dot(Unit_6)
			local vector3_7 = Vector3.new(UpVector_2, 0, v_10)

			if vector3_7.Magnitude > 1 then
				return vector3_7.Unit
			else
				return vector3_7
			end
		end
	end
end

local function moveInput() --[[ Line: 261 ]]
	--[[
	Upvalues:
		[1] = vector3
	--]]
	return vector3
end
baseSpeedTable.moveInput = moveInput

local function wanted() --[[ Line: 265 ]]
	--[[
	Upvalues:
		[1] = Unit
	--]]
	return Unit
end
baseSpeedTable.wanted = wanted

local function hold(self: boolean) --[[ Line: 271 ]]
	--[[
	Upvalues:
		[1] = param
	--]]
	param = self
end
baseSpeedTable.hold = hold

local function mark(param_5: string) --[[ Line: 275 ]]
	--[[
	Upvalues:
		[1] = RunService
		[2] = localPlayer
	--]]
	if RunService:IsStudio() then
		localPlayer:SetAttribute("StudioWalkEase", param_5)
	end
end

local function start() --[[ Line: 281 ]]
	--[[
	Upvalues:
		[1] = localPlayer
		[2] = Unit_2
		[3] = Unit
		[4] = amount
		[5] = amount_2
		[6] = amount_3
		[7] = RunService
		[8] = baseSpeedTable
		[9] = vector2
		[10] = ReplicatedStorage
		[11] = vector3
		[12] = localOf
		[13] = ease
		[14] = worldOf
		[15] = moveAction
	--]]
	localPlayer.CharacterAdded:Connect(function() --[[ Line: 282 ]]
		--[[
		Upvalues:
			[1] = Unit_2
			[2] = Unit
			[3] = amount
			[4] = amount_2
			[5] = amount_3
		--]]
		Unit_2 = Vector3.new(0, 0, 0)
		Unit = Vector3.new(0, 0, 0)
		amount = 0
		amount_2 = 0
		amount_3 = 0
	end)

	if RunService:IsStudio() then
		local StudioWalkInput = Instance.new("BindableFunction")
		StudioWalkInput.Name = "StudioWalkInput"

		local function getStateTable(self_2: string?, flag_6: number?, flag_7: number?) --[[ Line: 289 ]]
			--[[
			Upvalues:
				[1] = baseSpeedTable
				[2] = vector2
				[3] = localPlayer
				[4] = amount
				[5] = amount_2
			--]]
			if self_2 == "Lose" then
				baseSpeedTable.lose()
			elseif self_2 == "Move" then
				if type(flag_6) == "number" and type(flag_7) == "number" then
					local v_13 = Vector2.new(flag_6, flag_7)
				else
					local v_13 = nil
				end

				vector2 = v_13
			end

			local v_13 = localPlayer.Character

			if v_13 then
				local v_15 = v_13:FindFirstChildOfClass("Humanoid")
			else
				local v_15 = v_13
			end

			if v_13 then
				v_13 = v_13:FindFirstChild("HumanoidRootPart")
			end

			local X_5 = not v_13 and Vector3.new(0, 0, 0) or v_13.AssemblyLinearVelocity
			local state_table = {
				["BaseWalkSpeed"] = nil,
				["GetAttribute"] = nil,
				["type"] = nil,
				["number"] = nil,
				["Humanoid"] = nil,
				["FindFirstChildOfClass"] = nil,
				["Run"] = amount,
				["Gain"] = amount_2,
				["Base"] = baseSpeedTable.baseSpeed()
			}

			if v_15 then
				local humanoid_3 = v_15.WalkSpeed
			else
				local humanoid_3 = nil
			end

			state_table.WalkSpeed = humanoid_3
			state_table.Going = Vector3.new(X_5.X, 0, X_5.Z).Magnitude
			state_table.Forced = vector2
			return state_table
		end
		StudioWalkInput.OnInvoke = getStateTable

		StudioWalkInput.Parent = ReplicatedStorage
	end

	task.spawn(function() --[[ Line: 310 ]]
		--[[
		Upvalues:
			[1] = localPlayer
			[2] = vector3
			[3] = localOf
			[4] = ease
			[5] = worldOf
			[6] = RunService
			[7] = moveAction
			[8] = vector2
		--]]
		local PlayerModule = localPlayer:WaitForChild("PlayerScripts"):FindFirstChild("PlayerModule")

		if PlayerModule and PlayerModule:IsA("ModuleScript") then
			local flag_8, v_16 = pcall(function() --[[ Line: 315 ]]
				--[[
				Upvalues:
					[1] = PlayerModule
				--]]
				return require(PlayerModule):GetControls()
			end)

			if flag_8 and v_16 then
				local moveFunction_2 = v_16.moveFunction

				if type(moveFunction_2) == "function" then
					local function moveFunction(self_3: userdata, param_6: vector, param_7: boolean) --[[ Line: 319 ]]
						--[[
						Upvalues:
							[1] = vector3
							[2] = localOf
							[3] = ease
							[4] = worldOf
						--]]
						vector3 = localOf(param_6, param_7)
						ease(worldOf(param_6, param_7), true)
					end
					v_16.moveFunction = moveFunction

					if RunService:IsStudio() then
						localPlayer:SetAttribute("StudioWalkEase", "moveFunction")
					end

					return
				end
			end
		end

		local gui = nil
		RunService:BindToRenderStep("KatanaWalkEase", Enum.RenderPriority.Input.Value + 1, function() --[[ Line: 329 ]]
			--[[
			Upvalues:
				[1] = gui
				[2] = moveAction
				[3] = RunService
				[4] = localPlayer
				[5] = vector2
				[6] = vector3
				[7] = ease
				[8] = worldOf
			--]]
			if gui == nil or gui.Parent == nil then
				gui = moveAction()

				if gui == nil then
					return
				end

				if RunService:IsStudio() then
					localPlayer:SetAttribute("StudioWalkEase", "MoveAction")
				end
			end

			local v_17 = gui:GetState()
			local v_18 = vector2

			if v_18 then
				v_17 = v_18
			elseif typeof(v_17) ~= "Vector2" then
				v_17 = Vector2.zero
			end

			v_18 = v_17.X
			local vector3_8 = -v_17.Y
			v_17 = Vector3.new(v_18, 0, vector3_8)

			if v_17.Magnitude > 1 then
				local Unit_7 = v_17.Unit
			else
				vector3_8 = v_17
			end

			vector3 = vector3_8
			ease(worldOf(v_17, true), false)
		end)
	end)
end
baseSpeedTable.start = start

return baseSpeedTable
