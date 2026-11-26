-- [[ game.StarterPlayer.StarterPlayerScripts.Client.PersonLook ]]
-- Decompiled with x2125.xyz
local CollectionService = game:GetService("CollectionService")
local Players = game:GetService("Players")
local RunService = game:GetService("RunService")
local UIState = require(script.Parent.UIState)
local v_1 = {}
local localPlayer = Players.LocalPlayer
local collection = {}

local function watch(Parent: userdata) --[[ Line: 47 ]]
	--[[
	Upvalues:
		[1] = collection
	--]]
	if Parent:IsA("Model") and not collection[Parent] then
		task.spawn(function() --[[ Line: 52 ]]
			--[[
			Upvalues:
				[1] = Parent
				[2] = collection
			--]]
			local Torso = Parent:WaitForChild("Torso", 10)
			local v_2

			if Torso then
				v_2 = Torso:WaitForChild("Neck", 10)
			else
				v_2 = Torso
			end

			if Torso and (Torso:IsA("BasePart") and (v_2 and (v_2:IsA("Motor6D") and (Parent.Parent ~= nil and not collection[Parent])))) then
				collection[Parent] = {
					["Parent"] = nil,
					nil,
					["WaitForChild"] = nil,
					["Model"] = nil,
					["Rest"] = 0,
					["Pitch"] = 0,
					["Weight"] = 0,
					["Model"] = Parent,
					["Torso"] = Torso,
					["Neck"] = v_2,
					["Rest"] = v_2.C0
				}
			end
		end)
	end
end

local function unwatch(param: userdata) --[[ Line: 62 ]]
	--[[
	Upvalues:
		[1] = collection
	--]]
	local Neck = collection[param]

	if Neck then
		if Neck.Neck.Parent then
			Neck.Neck.C0 = Neck.Rest
		end

		collection[param] = nil
	end
end

local function step(value: number) --[[ Line: 72 ]]
	--[[
	Upvalues:
		[1] = localPlayer
		[2] = collection
		[3] = UIState
	--]]
	local v_3 = localPlayer.Character
	local v_4

	if v_3 then
		v_4 = v_3:FindFirstChild("Head")
	else
		v_4 = v_3
	end

	if v_3 then
		v_3 = v_3:FindFirstChildOfClass("Humanoid")
	end

	local flag = v_4 ~= nil and v_4:IsA("BasePart")

	if flag then
		if v_3 == nil then
			local flag_2 = false
		else
			local v_5 = v_3.Health > 0
		end
	end

	local camera = workspace.CurrentCamera

	for model, collection_2 in collection do
		if model.Parent == nil or collection_2.Neck.Parent == nil then
			collection[model] = nil
		else
			local position = model.PrimaryPart or collection_2.Torso

			if not camera or ((position.Position - camera.CFrame.Position).Magnitude <= 90 or collection_2.Weight ~= 0) then
				local amount = 0

				if flag then
					local position_2 = v_4.Position
					local value_2 = position_2.X - position.Position.X
					local X = position_2.Z - position.Position.Z
					local Magnitude = Vector3.new(value_2, 0, X).Magnitude
					X = (collection_2.Torso.CFrame * CFrame.new(0, 1.5, 0)):PointToObjectSpace(position_2)
					local v_6 = -X.X
					value_2 = -X.Z
					local value_3 = math.atan2(v_6, value_2)

					if math.abs(value_3) <= 2.007128639793479 then
						if UIState.Talking and Magnitude < 22 then
							amount = 1
						else
							value_2 = (22 - Magnitude) / 8
							amount = math.clamp(value_2, 0, 1)
						end

						local v_7 = math.clamp(value_3, -1.2217304763960306, 1.2217304763960306)
						local Y = X.Y
						value_2 = X.X * X.X + X.Z * X.Z
						X = math.sqrt(value_2)
						value_2 = math.atan2(Y, X)
						local v_8 = math.clamp(value_2, -0.6108652381980153, 0.4363323129985824)
					end
				end

				local value_2 = value * -7
				local value_3 = 1 - math.exp(value_2)
				collection_2.Yaw = collection_2.Yaw + (collection_2.Yaw - collection_2.Yaw) * value_3
				collection_2.Pitch = collection_2.Pitch + (collection_2.Pitch - collection_2.Pitch) * value_3
				local value_4 = amount - collection_2.Weight
				local value_5 = value * -3.5
				collection_2.Weight = collection_2.Weight + value_4 * (1 - math.exp(value_5))

				if collection_2.Weight < 0.002 and amount == 0 then
					collection_2.Weight = 0
				end

				local v_9 = CFrame.new(0, 1, 0) * CFrame.Angles(0, collection_2.Yaw, 0) * CFrame.Angles(collection_2.Pitch, 0, 0) * CFrame.new(0, 0.5, 0)
				local v_10 = collection_2.Weight * collection_2.Weight * (3 - collection_2.Weight * 2)
				collection_2.Neck.C0 = collection_2.Rest:Lerp(v_9, v_10)
			end
		end
	end
end

local function start() --[[ Line: 114 ]]
	--[[
	Upvalues:
		[1] = CollectionService
		[2] = watch
		[3] = unwatch
		[4] = collection
		[5] = RunService
		[6] = step
	--]]
	CollectionService:GetInstanceAddedSignal("Person"):Connect(watch)
	CollectionService:GetInstanceRemovedSignal("Person"):Connect(unwatch)

	for index, Parent_2 in CollectionService:GetTagged("Person") do
		if not Parent_2:IsA("Model") or collection[Parent_2] then
			continue
		end

		task.spawn(function() --[[ Line: 52 ]]
			--[[
			Upvalues:
				[1] = Parent_2
				[2] = collection
			--]]
			local Torso_2 = Parent_2:WaitForChild("Torso", 10)
			local v_11

			if Torso_2 then
				v_11 = Torso_2:WaitForChild("Neck", 10)
			else
				v_11 = Torso_2
			end

			if Torso_2 and (Torso_2:IsA("BasePart") and (v_11 and (v_11:IsA("Motor6D") and (Parent_2.Parent ~= nil and not collection[Parent_2])))) then
				collection[Parent_2] = {
					["Parent"] = nil,
					nil,
					["WaitForChild"] = nil,
					["Model"] = nil,
					["Rest"] = 0,
					["Pitch"] = 0,
					["Weight"] = 0,
					["Model"] = Parent_2,
					["Torso"] = Torso_2,
					["Neck"] = v_11,
					["Rest"] = v_11.C0
				}
			end
		end)
	end

	RunService.Heartbeat:Connect(step)
end
v_1.start = start

return v_1
