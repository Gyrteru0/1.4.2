-- [[ game.StarterPlayer.StarterPlayerScripts.Client.Ambience ]]
-- Decompiled with x2125.xyz
local ReplicatedStorage = game:GetService("ReplicatedStorage")
local RunService = game:GetService("RunService")
local UserSettings = UserSettings
local Shared = ReplicatedStorage:WaitForChild("Shared")
local ArenaLayout = require(Shared.ArenaLayout)
local Blood = require(script.Parent.Blood)
local Graphics = require(script.Parent.Graphics)
local Indoors = require(script.Parent.Indoors)
local Weather = require(script.Parent.Weather)
local cFrame = CFrame.new(0, -500, 0)
local value = (ArenaLayout.Look ~= "Forest" or not ArenaLayout.Forest.River) and (-1 / 0) or ArenaLayout.riverWater()

local function floorAt(param: number, param_2: number) --[[ Line: 56 ]]
	--[[
	Upvalues:
		[1] = ArenaLayout
		[2] = value
	--]]
	local value_2 = ArenaLayout.groundAt(param, param_2)
	return math.max(value_2, value) + 0.03
end

local v_1 = {}
local collection = {}
local random = Random.new()

local function respawn(param_3, Y: vector, flag: boolean) --[[ Line: 67 ]]
	--[[
	Upvalues:
		[1] = ArenaLayout
		[2] = random
	--]]
	local v_2

	for index, Kind in ArenaLayout.FeatureTrees do
		if Kind.Kind ~= "Sakura" or ((Kind.Position - Y).Magnitude >= 80 or random:NextNumber() >= 0.5) then
			continue
		end

		local v_6 = Kind.Position
		local value_3 = v_6 == Y and 55 or 12
		local v_7 = v_6.X + random:NextNumber(-value_3, value_3)

		if flag then
			v_2 = Y.Y + random:NextNumber(4, 22)
		else
			v_2 = random:NextNumber(1, 20)
		end

		local v_8 = v_6.Z + random:NextNumber(-value_3, value_3)
		param_3.Position = Vector3.new(v_7, v_2, v_8)
		param_3.Rest = 0
		param_3.FloorAt = 0
		return
	end

	local v_6 = Y
	local value_3 = v_6 == Y and 55 or 12
	local v_7 = v_6.X + random:NextNumber(-value_3, value_3)

	if flag then
		v_2 = Y.Y + random:NextNumber(4, 22)
	else
		v_2 = random:NextNumber(1, 20)
	end

	local v_8 = v_6.Z + random:NextNumber(-value_3, value_3)
	param_3.Position = Vector3.new(v_7, v_2, v_8)
	param_3.Rest = 0
	param_3.FloorAt = 0
end

local param_4 = false

local function hide(self: boolean) --[[ Line: 89 ]]
	--[[
	Upvalues:
		[1] = param_4
		[2] = collection
	--]]
	param_4 = self

	for index_2, collection_2 in collection do
		collection_2.Part.LocalTransparencyModifier = (self or collection_2.Gone) and 1 or 0
	end
end
v_1.hide = hide

local function isHidden() --[[ Line: 97 ]]
	--[[
	Upvalues:
		[1] = param_4
	--]]
	return param_4
end
v_1.isHidden = isHidden

local function start() --[[ Line: 101 ]]
	--[[
	Upvalues:
		[1] = UserSettings
		[2] = Blood
		[3] = ArenaLayout
		[4] = random
		[5] = respawn
		[6] = collection
		[7] = RunService
		[8] = param_4
		[9] = Weather
		[10] = Graphics
		[11] = Indoors
		[12] = value
		[13] = cFrame
	--]]
	local amount = 10

	local function v_9() --[[ Line: 103 ]]
		--[[
		Upvalues:
			[1] = amount
			[2] = UserSettings
		--]]
		local Value = UserSettings():GetService("UserGameSettings").SavedQualityLevel.Value
	end

	pcall(v_9)
	local v_10 = amount > 0 and amount <= 3 and 23 or 70
	local v_11 = Blood.folder()

	for index_3 = 1, v_10 do
		local Petal = Instance.new("Part")
		Petal.Name = "Petal"
		Petal.Anchored = true
		Petal.CanCollide = false
		Petal.CanQuery = false
		Petal.CanTouch = false
		Petal.CastShadow = false
		Petal.Material = Enum.Material.SmoothPlastic
		Petal.Size = Vector3.new(0.3, 0.03, 0.3)
		local v_12

		if index_3 % 3 == 0 then
			v_12 = ArenaLayout.Colors.BlossomDeep
		else
			v_12 = ArenaLayout.Colors.Blossom
		end

		Petal.Color = v_12
		Petal.Parent = v_11
		local state_table = {
			["Kind"] = nil,
			["Value"] = Vector3.new(0, 0, 0),
			["CurrentCamera"] = nil,
			["CFrame"] = nil,
			["os"] = nil,
			["clock"] = 0,
			["wind"] = false,
			["spec"] = 0.03,
			["KeepPetals"] = 0,
			["Part"] = Petal,
			["Phase"] = random:NextNumber(0, (math.pi * 2))
		}
		local v_13 = random:NextNumber(-3, 3)
		local v_14 = random:NextNumber(-2, 2)
		state_table.Spin = Vector3.new(v_13, v_14, random:NextNumber(-3, 3))
		state_table.Angle = CFrame.new()
		respawn(state_table, workspace.CurrentCamera.CFrame.Position, false)
		table.insert(collection, state_table)
	end

	local capturedVar_u_15 = {}
	local capturedVar_u_16 = {}
	RunService.RenderStepped:Connect(function(deltaTime) --[[ Line: 136 ]]
		--[[
		Upvalues:
			[1] = param_4
			[2] = Weather
			[3] = collection
			[4] = Graphics
			[5] = capturedVar_u_15
			[6] = capturedVar_u_16
			[7] = Indoors
			[8] = respawn
			[9] = ArenaLayout
			[10] = value
			[11] = random
			[12] = cFrame
		--]]
		if not param_4 then
			local position = workspace.CurrentCamera.CFrame.Position
			local value_4 = os.clock()
			local position_2 = Weather.wind()
			local KeepPetals = 1 + position_2.Magnitude / 6
			local value_5 = math.min(KeepPetals, 4)
			KeepPetals = Weather.spec()
			local value_6 = (not Weather.kind() or KeepPetals and KeepPetals.KeepPetals) and 0 or Weather.strength()
			KeepPetals = #collection * (1 - value_6) * Graphics.get("Petals") + 0.5
			local v_17 = math.floor(KeepPetals)
			table.clear(capturedVar_u_15)
			table.clear(capturedVar_u_16)
			KeepPetals = Indoors.anyNear()

			for index_4, collection_3 in collection do
				local flag_2 = v_17 < index_4

				if flag_2 ~= collection_3.Gone then
					collection_3.Gone = flag_2
					collection_3.Part.LocalTransparencyModifier = flag_2 and 1 or 0

					if not flag_2 then
						respawn(collection_3, position, true)
					end
				end

				if flag_2 then
					continue
				end

				if collection_3.Rest > 0 then
					collection_3.Rest = collection_3.Rest - deltaTime * value_5

					if collection_3.Rest <= 0 then
						respawn(collection_3, position, true)
					end
				else
					local v_18 = value_4 * 1.3 + collection_3.Phase
					local value_7 = math.sin(v_18)
					v_18 = value_4 * 1.1 + collection_3.Phase
					local value_8 = math.cos(v_18)
					local value_9 = Vector3.new(value_7, 0, value_8) * 0.9 * value_5
					collection_3.Position = collection_3.Position + (position_2 + value_9 - Vector3.new(0, 1.3, 0)) * deltaTime
					local value_10 = deltaTime * value_5
					collection_3.Angle = collection_3.Angle * CFrame.Angles(collection_3.Spin.X * value_10, collection_3.Spin.Y * value_10, collection_3.Spin.Z * value_10)

					if collection_3.FloorAt <= value_4 then
						collection_3.FloorAt = value_4 + 0.25
						value_7 = ArenaLayout.groundAt(collection_3.Position.X, collection_3.Position.Z)
						collection_3.Floor = math.max(value_7, value) + 0.03
					end

					if collection_3.Position.Y <= collection_3.Floor then
						collection_3.Position = Vector3.new(collection_3.Position.X, collection_3.Floor, collection_3.Position.Z)
						collection_3.Angle = CFrame.Angles(0, collection_3.Phase, 0)
						collection_3.Rest = random:NextNumber(2, 5)
					end
				end

				local value_8 = collection_3.Position.X - position.X
				local value_7 = collection_3.Position.Z - position.Z
				local vector3 = Vector3.new(value_8, 0, value_7)

				if vector3.Magnitude > 110 then
					respawn(collection_3, position, true)
				elseif vector3.Magnitude > 77 then
					value_8 = position.X - vector3.X * 0.97
					value_7 = position.Z - vector3.Z * 0.97
					collection_3.FloorAt = 0

					if collection_3.Rest > 0 then
						vector3 = ArenaLayout.groundAt(value_8, value_7)
						local value_11 = value
						collection_3.Floor = math.max(vector3, value_11) + 0.03
						collection_3.Position = Vector3.new(value_8, collection_3.Floor, value_7)
					else
						collection_3.Position = Vector3.new(value_8, collection_3.Position.Y, value_7)
					end
				end

				local v_19 = collection_3.Part
				table.insert(capturedVar_u_15, v_19)

				if KeepPetals and Indoors.sheltered(collection_3.Position) then
					v_19 = cFrame
				else
					local v_20 = CFrame.new(collection_3.Position) * collection_3.Angle
				end

				table.insert(capturedVar_u_16, v_19)
			end

			workspace:BulkMoveTo(capturedVar_u_15, capturedVar_u_16, Enum.BulkMoveMode.FireCFrameChanged)
		end
	end)
end
v_1.start = start

return v_1
