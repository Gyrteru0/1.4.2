-- [[ game.StarterPlayer.StarterPlayerScripts.Client.FallRescue ]]
-- Decompiled with x2125.xyz
local Players = game:GetService("Players")
local ReplicatedStorage = game:GetService("ReplicatedStorage")
local RunService = game:GetService("RunService")
local DojoLayout = require(ReplicatedStorage:WaitForChild("Shared"):WaitForChild("DojoLayout"))
local DuelLayout = require(ReplicatedStorage:WaitForChild("Shared"):WaitForChild("DuelLayout"))
local Tornado = require(script.Parent.Tornado)
local localPlayer = Players.LocalPlayer
local v_1 = {}
local HumanoidRootPart = nil
local flag = nil
local value = nil
local amount = (-1 / 0)

local function groundUnder(value_2: vector, param) --[[ Line: 60 ]]
	local raycastParams = RaycastParams.new()
	raycastParams.FilterType = Enum.RaycastFilterType.Exclude
	raycastParams.FilterDescendantsInstances = param
	return workspace:Raycast(value_2 + Vector3.new(0, 2, 0), Vector3.new(0, -12, 0), raycastParams) ~= nil
end

local function nearestSpawn(value_3: vector) --[[ Line: 67 ]]
	local v_2 = workspace:FindFirstChild("Arena")

	if v_2 then
		v_2 = v_2:FindFirstChild("Spawns")
	end

	local Magnitude = (1 / 0)

	if v_2 then
		for index, position in v_2:GetChildren() do
			if not position:IsA("BasePart") then
				continue
			end

			local Magnitude_2 = (position.Position - value_3).Magnitude

			if Magnitude_2 < Magnitude then
				local position_2 = position
				Magnitude = Magnitude_2
			end
		end
	end

	if nil then
		return position_2.CFrame + Vector3.new(0, 3.5, 0)
	else
		return nil
	end
end

local function rescue(param_2: userdata, position_3: userdata) --[[ Line: 84 ]]
	--[[
	Upvalues:
		[1] = amount
		[2] = HumanoidRootPart
		[3] = localPlayer
		[4] = DojoLayout
		[5] = value
		[6] = flag
		[7] = DuelLayout
		[8] = nearestSpawn
	--]]
	amount = os.clock()

	for index_2, entry in position_3:GetChildren() do
		if not entry:IsA("LinearVelocity") then
			continue
		end

		entry:Destroy()
	end

	local position_4 = HumanoidRootPart
	local raycastParams_2 = localPlayer:GetAttribute("InDojo") == true
	local flag_2 = position_4 ~= nil and DojoLayout.inDojo(position_4.Position)

	if flag_2 then
		flag_2 = not raycastParams_2
	end

	local position_5 = DojoLayout.slotOf((Vector3.new(position_3.Position.X, DojoLayout.Start.Position.Y, position_3.Position.Z)))

	if raycastParams_2 and (value ~= nil and position_5 == value) then
		if position_4 ~= nil and DojoLayout.inDojo(position_4.Position) then
			position_5 = position_4.Position
			raycastParams_2 = RaycastParams.new()
			raycastParams_2.FilterType = Enum.RaycastFilterType.Exclude
			raycastParams_2.FilterDescendantsInstances = { param_2 }

			if workspace:Raycast(position_5 + Vector3.new(0, 2, 0), Vector3.new(0, -12, 0), raycastParams_2) ~= nil then
				if position_4 == nil or flag_2 then
					if flag and localPlayer:GetAttribute("Duel") ~= nil then
						position_5 = DuelLayout.ringFrame(flag)
						position_4 = position_5 + Vector3.new(0, DuelLayout.Standing, 0)
					else
						if position_4 then
							local position_6 = position_4.Position
						else
							local position_6 = position_3.Position
						end

						position_4 = nearestSpawn(position_6)
					end

					param_2:PivotTo(position_4 or CFrame.new(0, 4, 30))

					for index_3, Anchored in param_2:GetDescendants() do
						if not Anchored:IsA("BasePart") or Anchored.Anchored then
							continue
						end

						Anchored.AssemblyLinearVelocity = Vector3.new(0, 0, 0)
						Anchored.AssemblyAngularVelocity = Vector3.new(0, 0, 0)
					end

					return
				end

				local position_7 = position_4.Position
				local raycastParams_3 = RaycastParams.new()
				raycastParams_3.FilterType = Enum.RaycastFilterType.Exclude
				raycastParams_3.FilterDescendantsInstances = { param_2 }

				if workspace:Raycast(position_7 + Vector3.new(0, 2, 0), Vector3.new(0, -12, 0), raycastParams_3) == nil then
					if flag and localPlayer:GetAttribute("Duel") ~= nil then
						position_5 = DuelLayout.ringFrame(flag)
						position_4 = position_5 + Vector3.new(0, DuelLayout.Standing, 0)
					else
						if position_4 then
							local position_6 = position_4.Position
						else
							local position_6 = position_3.Position
						end

						position_4 = nearestSpawn(position_6)
					end

					param_2:PivotTo(position_4 or CFrame.new(0, 4, 30))

					for index_3, Anchored in param_2:GetDescendants() do
						if not Anchored:IsA("BasePart") or Anchored.Anchored then
							continue
						end

						Anchored.AssemblyLinearVelocity = Vector3.new(0, 0, 0)
						Anchored.AssemblyAngularVelocity = Vector3.new(0, 0, 0)
					end

					return
				end

				param_2:PivotTo(position_4 or CFrame.new(0, 4, 30))

				for index_3, Anchored in param_2:GetDescendants() do
					if not Anchored:IsA("BasePart") or Anchored.Anchored then
						continue
					end

					Anchored.AssemblyLinearVelocity = Vector3.new(0, 0, 0)
					Anchored.AssemblyAngularVelocity = Vector3.new(0, 0, 0)
				end

				return
			end
		end

		position_4 = DojoLayout.roomFrame(value) * DojoLayout.Start
		param_2:PivotTo(position_4 or CFrame.new(0, 4, 30))

		for index_3, Anchored in param_2:GetDescendants() do
			if not Anchored:IsA("BasePart") or Anchored.Anchored then
				continue
			end

			Anchored.AssemblyLinearVelocity = Vector3.new(0, 0, 0)
			Anchored.AssemblyAngularVelocity = Vector3.new(0, 0, 0)
		end
	else
		if position_4 == nil or flag_2 then
			if flag and localPlayer:GetAttribute("Duel") ~= nil then
				position_5 = DuelLayout.ringFrame(flag)
				position_4 = position_5 + Vector3.new(0, DuelLayout.Standing, 0)
			else
				if position_4 then
					local position_6 = position_4.Position
				else
					local position_6 = position_3.Position
				end

				position_4 = nearestSpawn(position_6)
			end

			param_2:PivotTo(position_4 or CFrame.new(0, 4, 30))

			for index_3, Anchored in param_2:GetDescendants() do
				if not Anchored:IsA("BasePart") or Anchored.Anchored then
					continue
				end

				Anchored.AssemblyLinearVelocity = Vector3.new(0, 0, 0)
				Anchored.AssemblyAngularVelocity = Vector3.new(0, 0, 0)
			end

			return
		end

		local position_7 = position_4.Position
		local raycastParams_3 = RaycastParams.new()
		raycastParams_3.FilterType = Enum.RaycastFilterType.Exclude
		raycastParams_3.FilterDescendantsInstances = { param_2 }

		if workspace:Raycast(position_7 + Vector3.new(0, 2, 0), Vector3.new(0, -12, 0), raycastParams_3) == nil then
			if flag and localPlayer:GetAttribute("Duel") ~= nil then
				position_5 = DuelLayout.ringFrame(flag)
				position_4 = position_5 + Vector3.new(0, DuelLayout.Standing, 0)
			else
				if position_4 then
					local position_6 = position_4.Position
				else
					local position_6 = position_3.Position
				end

				position_4 = nearestSpawn(position_6)
			end

			param_2:PivotTo(position_4 or CFrame.new(0, 4, 30))

			for index_3, Anchored in param_2:GetDescendants() do
				if not Anchored:IsA("BasePart") or Anchored.Anchored then
					continue
				end

				Anchored.AssemblyLinearVelocity = Vector3.new(0, 0, 0)
				Anchored.AssemblyAngularVelocity = Vector3.new(0, 0, 0)
			end

			return
		end

		param_2:PivotTo(position_4 or CFrame.new(0, 4, 30))

		for index_3, Anchored in param_2:GetDescendants() do
			if not Anchored:IsA("BasePart") or Anchored.Anchored then
				continue
			end

			Anchored.AssemblyLinearVelocity = Vector3.new(0, 0, 0)
			Anchored.AssemblyAngularVelocity = Vector3.new(0, 0, 0)
		end
	end
end

local function update() --[[ Line: 118 ]]
	--[[
	Upvalues:
		[1] = localPlayer
		[2] = flag
		[3] = DuelLayout
		[4] = value
		[5] = DojoLayout
		[6] = Tornado
		[7] = amount
		[8] = rescue
		[9] = HumanoidRootPart
	--]]
	local character = localPlayer.Character
	local v_3

	if character then
		v_3 = character:FindFirstChildOfClass("Humanoid")
	else
		v_3 = character
	end

	local v_4

	if character then
		v_4 = character:FindFirstChild("HumanoidRootPart")
	else
		v_4 = character
	end

	if character == nil or (v_3 == nil or (v_4 == nil or (v_3.Health <= 0 or v_4.Anchored))) then
		return
	else
		local position_8 = v_4.Position
		flag = DuelLayout.slotOf(position_8) or flag
		value = DojoLayout.slotOf(position_8) or value
		local flag_3 = (position_8.Y > 300 or v_4.AssemblyLinearVelocity.Magnitude > 250) and not Tornado.carrying()

		if flag_3 then
			flag_3 = localPlayer:GetAttribute("Fly") ~= true
		end

		if position_8.Y < -30 or flag_3 then
			if os.clock() - amount >= 1 then
				rescue(character, v_4)
			end
		elseif v_3.FloorMaterial ~= Enum.Material.Air and (LookVector < 40 and not Tornado.carrying()) then
			local LookVector = v_4.CFrame.LookVector
			v_4 = LookVector.X
			local vector3 = Vector3.new(v_4, 0, LookVector.Z)

			if vector3.Magnitude > 0.01 then
				local v_5 = CFrame.lookAt(position_8, position_8 + vector3)
			else
				local cFrame = CFrame.new(position_8)
			end

			HumanoidRootPart = v_4
		end
	end
end

local function start() --[[ Line: 144 ]]
	--[[
	Upvalues:
		[1] = localPlayer
		[2] = HumanoidRootPart
		[3] = flag
		[4] = value
		[5] = RunService
		[6] = update
	--]]
	localPlayer.CharacterAdded:Connect(function() --[[ Line: 145 ]]
		--[[
		Upvalues:
			[1] = HumanoidRootPart
			[2] = flag
			[3] = value
		--]]
		HumanoidRootPart = nil
		flag = nil
		value = nil
	end)
	RunService.Heartbeat:Connect(update)
end
v_1.start = start

return v_1
