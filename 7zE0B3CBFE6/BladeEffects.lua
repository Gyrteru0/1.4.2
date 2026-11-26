-- [[ game.StarterPlayer.StarterPlayerScripts.Client.BladeEffects ]]
-- Decompiled with x2125.xyz
local CollectionService = game:GetService("CollectionService")
local ReplicatedStorage = game:GetService("ReplicatedStorage")
local RunService = game:GetService("RunService")
local UserSettings = UserSettings
local Shared = ReplicatedStorage:WaitForChild("Shared")
local Outfits = require(Shared.Outfits)
local Blood = require(script.Parent.Blood)
local SnowflakePicture = require(script.Parent.SnowflakePicture)
local Weather = require(script.Parent.Weather)
local state_table = {
	["Lifetime"] = "rbxasset://textures/particles/smoke_main.dds",
	["LightEmission"] = 5,
	["FaceCamera"] = nil,
	["Enabled"] = nil,
	["ParticleEmitter"] = nil,
	["BladePetals"] = nil,
	["rbxasset://textures/particles/sparkles_main.dds"] = Vector3.new(0, -1.2, 0),
	["Size"] = 1.5,
	["Speed"] = 0,
	["SpreadAngle"] = 0,
	["Acceleration"] = 0,
	["Lifetime"] = NumberRange.new(0.8, 1.4),
	["Speed"] = NumberRange.new(0.15, 0.5),
	["Size"] = NumberSequence.new({ NumberSequenceKeypoint.new(0, 0.2), NumberSequenceKeypoint.new(0.4, 0.55), NumberSequenceKeypoint.new(1, 0.9) }),
	["Transparency"] = NumberSequence.new({ NumberSequenceKeypoint.new(0, 1), NumberSequenceKeypoint.new(0.15, 0.25), NumberSequenceKeypoint.new(1, 1) })
}
local stateTableState = {
	["Lifetime"] = "rbxasset://textures/particles/sparkles_main.dds",
	["LightEmission"] = 3,
	["FaceCamera"] = nil,
	["Enabled"] = nil,
	["ParticleEmitter"] = nil,
	["BladePetals"] = nil,
	["rbxasset://textures/particles/sparkles_main.dds"] = Vector3.new(0, 0, 0),
	["Size"] = 0,
	["Speed"] = 1,
	["SpreadAngle"] = 0.6,
	["Acceleration"] = 0.6,
	["Lifetime"] = NumberRange.new(0.3, 0.7),
	["Speed"] = NumberRange.new(0, 0.1),
	["Size"] = NumberSequence.new({ NumberSequenceKeypoint.new(0, 0.2), NumberSequenceKeypoint.new(0.4, 0.4), NumberSequenceKeypoint.new(1, 0) }),
	["Transparency"] = NumberSequence.new({ NumberSequenceKeypoint.new(0, 0), NumberSequenceKeypoint.new(0.6, 0.3), NumberSequenceKeypoint.new(1, 1) })
}
local v_1 = {}
local collection = {}
local collectionTable = {}
local capturedVar_u_2 = {}
local capturedVar_u_3 = {}
local entry = {}
local amount = 0
local amount_2 = 0
local amount_3 = 0
local amount_4 = 1
local random = Random.new()

local function trailOn(param: userdata, param_2: userdata, param_3: CFrame) --[[ Line: 138 ]]
	local TrailBase = Instance.new("Attachment")
	TrailBase.Name = "TrailBase"
	TrailBase.Parent = param
	local v_4 = Instance.new("Attachment")
	v_4.Name = "TrailTip"
	v_4.Parent = param_2
	local BladeTrail = Instance.new("Trail")
	BladeTrail.Name = "BladeTrail"
	BladeTrail.Attachment0 = TrailBase
	BladeTrail.Attachment1 = v_4
	BladeTrail.Color = ColorSequence.new(param_3, param_3:Lerp(Color3.new(), 0.55))
	BladeTrail.Transparency = NumberSequence.new({ NumberSequenceKeypoint.new(0, 0.05), NumberSequenceKeypoint.new(0.5, 0.4), NumberSequenceKeypoint.new(1, 1) })
	BladeTrail.Lifetime = 0.18
	BladeTrail.MinLength = 0.02
	BladeTrail.LightEmission = 0.15
	BladeTrail.LightInfluence = 0.6
	BladeTrail.FaceCamera = false
	BladeTrail.Enabled = false
	BladeTrail.Parent = param_2
	v_4 = Instance.new("ParticleEmitter")
	v_4.Name = "BladePetals"
	v_4.Texture = "rbxasset://textures/particles/sparkles_main.dds"
	v_4.Color = ColorSequence.new(param_3)
	v_4.Size = NumberSequence.new(0.14, 0.05)
	v_4.Transparency = NumberSequence.new(0.1, 1)
	v_4.Lifetime = NumberRange.new(0.5, 0.9)
	v_4.Speed = NumberRange.new(0.5, 2)
	v_4.SpreadAngle = Vector2.new(180, 180)
	v_4.Acceleration = Vector3.new(0, -6, 0)
	v_4.Rotation = NumberRange.new(0, 360)
	v_4.RotSpeed = NumberRange.new(-240, 240)
	v_4.LightEmission = 0.2
	v_4.Rate = 0
	v_4.Parent = param_2
	return BladeTrail, v_4
end

local function frostOn(param_4: userdata, param_5: CFrame) --[[ Line: 183 ]]
	--[[
	Upvalues:
		[1] = state_table
		[2] = stateTableState
		[3] = amount_4
	--]]
	local v_5 = {}
	local amount_5 = 1

	while true do
		local flag = param_4:FindFirstChild("Blade" .. amount_5)

		if flag == nil or not flag:IsA("BasePart") then
			break
		end

		for index, LightInfluence in { state_table, stateTableState } do
			local BladeFrost = Instance.new("ParticleEmitter")
			BladeFrost.Name = "BladeFrost"
			BladeFrost.Texture = LightInfluence.Texture
			BladeFrost.Color = ColorSequence.new(param_5:Lerp(Color3.new(1, 1, 1), LightInfluence.White))
			BladeFrost.Rate = LightInfluence.Rate * amount_4
			BladeFrost.Lifetime = LightInfluence.Lifetime
			BladeFrost.Speed = LightInfluence.Speed
			BladeFrost.Size = LightInfluence.Size
			BladeFrost.Transparency = LightInfluence.Transparency
			BladeFrost.Acceleration = LightInfluence.Acceleration
			BladeFrost.Drag = LightInfluence.Drag
			BladeFrost.LockedToPart = true
			BladeFrost.LightEmission = LightInfluence.LightEmission
			BladeFrost.LightInfluence = LightInfluence.LightInfluence
			BladeFrost.SpreadAngle = Vector2.new(180, 180)
			BladeFrost.Rotation = NumberRange.new(0, 360)
			BladeFrost.RotSpeed = NumberRange.new(-60, 60)
			BladeFrost.Enabled = false
			BladeFrost.Parent = flag
			table.insert(v_5, BladeFrost)
		end

		amount_5 = amount_5 + 1
	end

	return v_5
end

local function build(param_6: userdata, param_7: string, Frost) --[[ Line: 219 ]]
	--[[
	Upvalues:
		[1] = trailOn
		[2] = frostOn
	--]]
	local Blade1 = param_6:FindFirstChild("Blade1")
	local Kissaki = param_6:FindFirstChild("Kissaki")

	if Blade1 == nil or (Kissaki == nil or not (Blade1:IsA("BasePart") and Kissaki:IsA("BasePart"))) then
		return nil
	end

	local stateTableData = {
		["Name"] = nil,
		["Parent"] = nil,
		["TrailTip"] = nil,
		["Trail"] = 0,
		["Key"] = param_7,
		["Base"] = Blade1,
		["Tip"] = Kissaki
	}
	local Trail = Frost.Trail

	if typeof(Trail) == "Color3" then
		local Frost_2
		Trail, Frost_2 = trailOn(Blade1, Kissaki, Frost.Trail)
		stateTableData.Trail = Trail
		stateTableData.Emitter = Frost_2
	end

	local Frost_2 = Frost.Frost

	if typeof(Frost_2) == "Color3" then
		stateTableData.Frost = frostOn(param_6, Frost.Frost)
	end

	return stateTableData
end

local function forget(param_8: userdata) --[[ Line: 235 ]]
	--[[
	Upvalues:
		[1] = collection
	--]]
	local Emitter = collection[param_8]

	if Emitter then
		if Emitter.Trail then
			Emitter.Trail:Destroy()
		end

		if Emitter.Emitter then
			Emitter.Emitter:Destroy()
		end

		for index_2, entry_2 in Emitter.Frost or {} do
			entry_2:Destroy()
		end

		for index_3, entry_3 in { "TrailBase", "TrailTip" } do
			for index_4, entry_4 in { Emitter.Base, Emitter.Tip } do
				local flag_2 = entry_4:FindFirstChild(entry_3)

				if not flag_2 then
					continue
				end

				flag_2:Destroy()
			end
		end

		collection[param_8] = nil
	end
end

local function flake() --[[ Line: 261 ]]
	--[[
	Upvalues:
		[1] = capturedVar_u_3
		[2] = amount_2
		[3] = amount_3
		[4] = SnowflakePicture
		[5] = Blood
	--]]
	local stateTableTable = table.remove(capturedVar_u_3)

	if stateTableTable == nil then
		if amount_2 >= 90 then
			return nil
		end

		amount_3 = amount_3 % SnowflakePicture.VARIANTS + 1
		local BladeSnowflake = SnowflakePicture.card(0.32, Color3.new(1, 1, 1), amount_3)

		if BladeSnowflake == nil then
			return nil
		end

		amount_2 = amount_2 + 1
		BladeSnowflake.Name = "BladeSnowflake"
		BladeSnowflake.Parent = Blood.folder()
		local v_6 = {}

		for index_5, entry_5 in BladeSnowflake:GetChildren() do
			if not entry_5:IsA("Decal") then
				continue
			end

			table.insert(v_6, entry_5)
		end

		stateTableTable = {
			["Lifetime"] = nil,
			["MinLength"] = Vector3.new(0, 0, 0),
			["LightInfluence"] = Vector3.new(0, 0, 0),
			["FaceCamera"] = 0,
			["ParticleEmitter"] = Vector3.new(0, 0, 0),
			["BladePetals"] = nil,
			["rbxasset://textures/particles/sparkles_main.dds"] = 0,
			["Texture"] = 0,
			["Size"] = false,
			["Speed"] = nil,
			["Part"] = BladeSnowflake,
			["Angle"] = CFrame.identity,
			["Decals"] = v_6
		}
	end

	return stateTableTable
end

local function shed(Base, color: CFrame, param_9: number, value: vector, flag_3: boolean?) --[[ Line: 289 ]]
	--[[
	Upvalues:
		[1] = flake
		[2] = capturedVar_u_2
		[3] = amount
		[4] = Blood
		[5] = random
		[6] = entry
	--]]
	local state_table_2

	if flag_3 then
		state_table_2 = flake()
	else
		state_table_2 = nil
	end

	if state_table_2 == nil then
		state_table_2 = table.remove(capturedVar_u_2)
	end

	if state_table_2 == nil then
		if amount >= 90 then
			return
		end

		amount = amount + 1
		local BladePetal = Instance.new("Part")
		BladePetal.Name = "BladePetal"
		BladePetal.Anchored = true
		BladePetal.CanCollide = false
		BladePetal.CanQuery = false
		BladePetal.CanTouch = false
		BladePetal.CastShadow = false
		BladePetal.Material = Enum.Material.SmoothPlastic
		BladePetal.Size = Vector3.new(0.2, 0.02, 0.2)
		BladePetal.Parent = Blood.folder()
		state_table_2 = {
			["TrailTip"] = nil,
			["FaceCamera"] = Vector3.new(0, 0, 0),
			["ParticleEmitter"] = Vector3.new(0, 0, 0),
			["BladePetals"] = 0,
			["Texture"] = Vector3.new(0, 0, 0),
			["Size"] = nil,
			["NumberRange"] = 0,
			["Speed"] = 0,
			["Vector2"] = false,
			["Part"] = BladePetal,
			["Angle"] = CFrame.identity
		}
	end

	local BladePetal = random:NextNumber(0.08, 1)
	state_table_2.Position = Base.Base.Position:Lerp(Base.Tip.Position, BladePetal)
	state_table_2.Velocity = value * BladePetal * 0.15
	state_table_2.Phase = random:NextNumber(0, (math.pi * 2))
	BladePetal = random:NextNumber(-3, 3)
	local v_7 = random:NextNumber(-2, 2)
	state_table_2.Spin = Vector3.new(BladePetal, v_7, random:NextNumber(-3, 3))
	state_table_2.Angle = CFrame.Angles(random:NextNumber(0, (math.pi * 2)), random:NextNumber(0, (math.pi * 2)), 0)
	state_table_2.Age = 0
	state_table_2.Floor = param_9
	state_table_2.Landed = false

	if random:NextInteger(1, 3) == 1 then
		color = color:Lerp(Color3.new(), 0.2)
	end

	if state_table_2.Decals then
		for index_6, entry_6 in state_table_2.Decals do
			entry_6.Color3 = color
			entry_6.Transparency = 0
		end
	else
		state_table_2.Part.Color = color
		state_table_2.Part.Transparency = 0
	end

	table.insert(entry, state_table_2)
end

local function setClear(Decals, param_10: number) --[[ Line: 335 ]]
	if Decals.Decals then
		for index_7, entry_7 in Decals.Decals do
			entry_7.Transparency = param_10
		end
	else
		Decals.Part.Transparency = param_10
	end
end

local flagTable = {}
local capturedVar_u_8 = {}

local function stepPetals(value_2: number) --[[ Line: 347 ]]
	--[[
	Upvalues:
		[1] = entry
		[2] = Weather
		[3] = flagTable
		[4] = capturedVar_u_8
		[5] = capturedVar_u_3
		[6] = capturedVar_u_2
	--]]
	if #entry ~= 0 then
		local value_3 = Weather.wind()
		local value_4 = os.clock()
		local v_9 = value_2 * -3
		local value_5 = math.exp(v_9)
		table.clear(flagTable)
		table.clear(capturedVar_u_8)

		for index_8 = #entry, 1, -1 do
			local Velocity = entry[index_8]
			Velocity.Age = Velocity.Age + value_2
			local v_10

			if Velocity.Age >= 3.5 then
				if Velocity.Decals then
					for index_9, entry_8 in Velocity.Decals do
						entry_8.Transparency = 1
					end
				else
					Velocity.Part.Transparency = 1
				end

				entry[index_8] = entry[#entry]
				entry[#entry] = nil

				if Velocity.Decals then
					v_10 = capturedVar_u_3
				else
					v_10 = capturedVar_u_2
				end

				table.insert(v_10, Velocity)
			else
				if not Velocity.Landed then
					v_10 = value_4 * 1.3 + Velocity.Phase
					local valueTable = math.sin(v_10)
					v_10 = value_4 * 1.1 + Velocity.Phase
					local value_6 = math.cos(v_10)
					local value_7 = Vector3.new(valueTable, 0, value_6) * 0.9
					Velocity.Velocity = Velocity.Velocity * value_5
					Velocity.Position = Velocity.Position + (Velocity.Velocity + value_3 + value_7 - Vector3.new(0, 1.3, 0)) * value_2
					Velocity.Angle = Velocity.Angle * CFrame.Angles(Velocity.Spin.X * value_2, Velocity.Spin.Y * value_2, Velocity.Spin.Z * value_2)

					if Velocity.Position.Y <= Velocity.Floor then
						Velocity.Position = Vector3.new(Velocity.Position.X, Velocity.Floor, Velocity.Position.Z)
						Velocity.Angle = CFrame.Angles(0, Velocity.Phase, 0)
						Velocity.Landed = true
					end
				end

				local value_6 = 3.5 - Velocity.Age

				if value_6 < 0.6 then
					local valueTable = 1 - value_6 / 0.6

					if Velocity.Decals then
						for index_10, entry_9 in Velocity.Decals do
							entry_9.Transparency = valueTable
						end
					else
						Velocity.Part.Transparency = valueTable
					end
				end

				local valueTable = flagTable
				table.insert(valueTable, Velocity.Part)
				valueTable = CFrame.new(Velocity.Position) * Velocity.Angle
				table.insert(capturedVar_u_8, valueTable)
			end
		end

		if #flagTable > 0 then
			workspace:BulkMoveTo(flagTable, capturedVar_u_8, Enum.BulkMoveMode.FireCFrameChanged)
		end
	end
end

local function refreshList() --[[ Line: 389 ]]
	--[[
	Upvalues:
		[1] = collectionTable
		[2] = CollectionService
		[3] = collection
		[4] = forget
	--]]
	table.clear(collectionTable)
	local Parent_2

	for index_11, entry_10 in CollectionService:GetTagged("Fighter") do
		if not entry_10:IsA("Model") or entry_10:GetAttribute("BladeEffect") == nil then
			continue
		end

		table.insert(collectionTable, entry_10)
	end

	for Parent in collection do
		Parent_2 = Parent.Parent

		if Parent_2 ~= nil and Parent_2:GetAttribute("BladeEffect") ~= nil then
			continue
		end

		forget(Parent)
	end
end

local function update(value_8: number) --[[ Line: 404 ]]
	--[[
	Upvalues:
		[1] = collectionTable
		[2] = Outfits
		[3] = collection
		[4] = forget
		[5] = build
		[6] = amount_4
		[7] = shed
		[8] = stepPetals
	--]]
	local position = workspace.CurrentCamera.CFrame.Position

	for index_12, collection_2 in collectionTable do
		local BladeEffect = collection_2:GetAttribute("BladeEffect")
		local Flakes

		if type(BladeEffect) == "string" then
			Flakes = Outfits.effect(BladeEffect)
		else
			Flakes = nil
		end

		if Flakes == nil then
			continue
		end

		local Petals = Flakes.Petals

		if typeof(Petals) == "Color3" then
			Petals = Flakes.Petals
		else
			Petals = nil
		end

		local v_11 = Flakes.Flakes == true
		local HumanoidRootPart = collection_2:FindFirstChild("HumanoidRootPart")
		local humanoid = collection_2:FindFirstChildOfClass("Humanoid")
		local flag_4

		if humanoid == nil then
			flag_4 = false
		else
			flag_4 = humanoid.Health > 0
		end

		for index_13, entry_11 in { "Katana", "Katana2" } do
			humanoid = collection_2:FindFirstChild(entry_11)

			if humanoid == nil then
				continue
			end

			local Emitter_2 = collection[humanoid]

			if Emitter_2 and (Emitter_2.Base.Parent ~= humanoid or (Emitter_2.Tip.Parent ~= humanoid or Emitter_2.Key ~= BladeEffect)) then
				forget(humanoid)
				Emitter_2 = nil
			end

			if Emitter_2 == nil then
				Emitter_2 = build(humanoid, BladeEffect, Flakes)
				collection[humanoid] = Emitter_2
			end

			if Emitter_2 ~= nil then
				humanoid = (Emitter_2.Tip.Position - position).Magnitude < 140

				if Emitter_2.Base.LocalTransparencyModifier < 0.5 then
					local position_2 = Emitter_2.Tip.LocalTransparencyModifier < 0.5
				else
					local position_2 = false
				end

				local flag_5 = humanoid and position_2

				if Emitter_2.Trail and Emitter_2.Trail.Enabled ~= flag_5 then
					Emitter_2.Trail.Enabled = flag_5
				end

				for index_14, Enabled in Emitter_2.Frost or {} do
					if Enabled.Enabled == (flag_5 and flag_4) then
						continue
					end

					Enabled.Enabled = flag_5 and flag_4
				end

				local position_2 = Emitter_2.Tip.Position
				humanoid = (not Emitter_2.Last or value_8 <= 0) and Vector3.new(0, 0, 0) or (position_2 - Emitter_2.Last) / value_8
				local position_3

				if flag_5 and (Emitter_2.Emitter and (Emitter_2.Last and humanoid.Magnitude > 28)) then
					local Emitter_3 = Emitter_2.Emitter
					local v_12 = humanoid.Magnitude / 28
					position_3 = math.floor(v_12)
					Emitter_3:Emit((math.min(3, position_3)))
				end

				if HumanoidRootPart and HumanoidRootPart:IsA("BasePart") then
					position_3 = HumanoidRootPart.CFrame:PointToObjectSpace(position_2)
				else
					position_3 = position_2
				end

				local Emitter_3 = (not Emitter_2.LastRel or value_8 <= 0) and 0 or (position_3 - Emitter_2.LastRel).Magnitude / value_8
				Emitter_2.LastRel = position_3

				if flag_5 and (Petals and flag_4) then
					position_3 = 3 + Emitter_3 * 0.3
					Emitter_2.Shed = Emitter_2.Shed + math.min(position_3, 18) * amount_4 * value_8

					if HumanoidRootPart and HumanoidRootPart:IsA("BasePart") then
						position_3 = HumanoidRootPart.Position.Y - 2.98
					else
						position_3 = Emitter_2.Base.Position.Y - 4
					end

					while Emitter_2.Shed >= 1 do
						Emitter_2.Shed = Emitter_2.Shed - 1
						shed(Emitter_2, Petals, position_3, humanoid, v_11)
					end
				else
					Emitter_2.Shed = 0
				end

				Emitter_2.Last = position_2
			end
		end
	end

	stepPetals(value_8)
end

local function start() --[[ Line: 473 ]]
	--[[
	Upvalues:
		[1] = UserSettings
		[2] = amount_4
		[3] = refreshList
		[4] = RunService
		[5] = update
	--]]
	local function v_13() --[[ Line: 474 ]]
		--[[
		Upvalues:
			[1] = UserSettings
			[2] = amount_4
		--]]
		local Value = UserSettings():GetService("UserGameSettings").SavedQualityLevel.Value

		if Value > 0 and Value <= 3 then
			amount_4 = 0.5
		end
	end

	pcall(v_13)
	task.spawn(function() --[[ Line: 480 ]]
		--[[
		Upvalues:
			[1] = refreshList
		--]]
		while true do
			refreshList()
			task.wait(0.25)
		end
	end)
	RunService.RenderStepped:Connect(update)
end
v_1.start = start

return v_1
