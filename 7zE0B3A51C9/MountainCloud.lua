-- [[ game.StarterPlayer.StarterPlayerScripts.Client.MountainCloud ]]
-- Decompiled with x2125.xyz
local ReplicatedStorage = game:GetService("ReplicatedStorage")
local RunService = game:GetService("RunService")
local Shared = ReplicatedStorage:WaitForChild("Shared")
local ArenaLayout = require(Shared.ArenaLayout)
local v_1 = {}
local Mountain

if ArenaLayout.Look == "Forest" and ArenaLayout.Forest then
	Mountain = ArenaLayout.Forest.Mountain
else
	Mountain = nil
end

local CloudTable

if Mountain then
	CloudTable = Mountain.Cloud
else
	CloudTable = nil
end

local MountainCloud = nil
local flag = true
local state_table = {
	["Share"] = 0,
	["Least"] = 0,
	["X"] = 0
}

local function rowsOf(Behind) --[[ Line: 55 ]]
	--[[
	Upvalues:
		[1] = ArenaLayout
	--]]
	local flag_2, v_2, v_3, flag_3 = ArenaLayout.mountainBounds()
	v_2 = v_3 + Behind.Every / 2
	v_3 = {}

	while true do
		if v_2 > flag_3 then
			return v_3
		end

		local v_5 = nil

		if true then
			break
		end

		if flag_2 then
			local v_6 = 0

			for index = 0, Behind.Behind, 8 do
				local v_8 = v_5 + index
				v_6 = math.max(v_6, ArenaLayout.mountainAt(v_8, v_2))
			end

			local v_8 = 0.5 + 1.5 * math.noise(v_2 / Behind.Wave, Behind.Seed + 0.5)
			local v_9 = math.clamp(v_8, 0, 1)
			v_8 = (Behind.Jitter or 0) * math.noise(v_2 / Behind.Every * 0.73, Behind.Seed + 7.5) * 2
			local v_10 = Behind.Top[1] + (Behind.Top[2] - Behind.Top[1]) * v_9 + v_8
			v_8 = Behind.Share * v_6
			v_6 = math.min(v_10, v_8)

			if Behind.Least <= v_6 then
				local stateTableState = {
					["Name"] = nil,
					["Anchored"] = nil,
					["CanCollide"] = nil,
					["insert"] = nil,
					["X"] = v_5,
					["Z"] = v_2
				}
				v_8 = ArenaLayout.groundAt(v_5 - 20, v_2)
				stateTableState.Ground = math.max(v_8, 0)
				stateTableState.Top = v_6
				table.insert(v_3, stateTableState)
			end
		end

		v_2 = v_2 + Behind.Every
	end
end

local function holder(param: userdata, param_2: string, size: vector, cframe: userdata) --[[ Line: 88 ]]
	local part = Instance.new("Part")
	part.Name = param_2
	part.Anchored = true
	part.CanCollide = false
	part.CanQuery = false
	part.CanTouch = false
	part.CastShadow = false
	part.Transparency = 1
	part.Size = size
	part.CFrame = cframe
	part.Parent = param
	return part
end

local function puffBox(param_3: userdata, Colour, size_2: vector, param_4: vector, param_5: userdata) --[[ Line: 105 ]]
	--[[
	Upvalues:
		[1] = state_table
	--]]
	local Puffs = Colour.Puffs
	local cFrame = CFrame.new(param_4)
	local CloudBox = Instance.new("Part")
	CloudBox.Name = "CloudBox"
	CloudBox.Anchored = true
	CloudBox.CanCollide = false
	CloudBox.CanQuery = false
	CloudBox.CanTouch = false
	CloudBox.CastShadow = false
	CloudBox.Transparency = 1
	CloudBox.Size = size_2
	CloudBox.CFrame = cFrame
	CloudBox.Parent = param_3
	local Cloud = Instance.new("ParticleEmitter")
	Cloud.Name = "Cloud"
	Cloud.Texture = "rbxasset://textures/particles/smoke_main.dds"
	Cloud.Color = ColorSequence.new(Colour.Colour)
	Cloud.LightEmission = 0
	Cloud.LightInfluence = Colour.Light
	Cloud.Size = NumberSequence.new({ NumberSequenceKeypoint.new(0, Puffs.Size[1]), NumberSequenceKeypoint.new(1, Puffs.Size[2]) })
	Cloud.Transparency = NumberSequence.new({
		NumberSequenceKeypoint.new(0, 1),
		NumberSequenceKeypoint.new(0.3, Puffs.Clear),
		NumberSequenceKeypoint.new(0.7, Puffs.Clear + 0.04),
		NumberSequenceKeypoint.new(1, 1)
	})
	Cloud.Lifetime = NumberRange.new(Puffs.Life[1], Puffs.Life[2])
	Cloud.Rate = Puffs.Rate
	Cloud.Speed = NumberRange.new(Puffs.Speed[1], Puffs.Speed[2])
	Cloud.SpreadAngle = Vector2.new(180, 8)
	Cloud.EmissionDirection = Enum.NormalId.Front
	Cloud.Rotation = NumberRange.new(0, 360)
	Cloud.RotSpeed = NumberRange.new(-3, 3)
	Cloud.Drag = 0.3
	Cloud.Shape = Enum.ParticleEmitterShape.Box
	Cloud.ShapeStyle = Enum.ParticleEmitterShapeStyle.Volume
	Cloud.Parent = CloudBox
	local value = (Puffs.Life[1] + Puffs.Life[2]) / 2
	local v_11 = Puffs.Rate * value

	for index_2 = 1, math.round(v_11) do
		task.delay(param_5:NextNumber(0, value / 2), function() --[[ Line: 134 ]]
			--[[
			Upvalues:
				[1] = Cloud
			--]]
			if Cloud.Parent then
				Cloud:Emit(1)
			end
		end)
	end

	state_table.Puffs = state_table.Puffs + 1
end

local function beam(param_6: userdata, Colour_2, position: vector, position_2: vector) --[[ Line: 144 ]]
	--[[
	Upvalues:
		[1] = state_table
	--]]
	local Beam = Colour_2.Beam
	local attachment = Instance.new("Attachment")
	local attachment_2 = Instance.new("Attachment")
	attachment.Position = position
	attachment_2.Position = position_2
	attachment.Parent = param_6
	attachment_2.Parent = param_6
	local Cloud_2 = Instance.new("Beam")
	Cloud_2.Name = "Cloud"
	Cloud_2.Attachment0 = attachment
	Cloud_2.Attachment1 = attachment_2
	Cloud_2.FaceCamera = true
	Cloud_2.Width0 = Beam.Width
	Cloud_2.Width1 = Beam.Width
	Cloud_2.Segments = 1
	Cloud_2.Texture = "rbxasset://textures/particles/smoke_main.dds"
	Cloud_2.TextureMode = Enum.TextureMode.Stretch
	Cloud_2.TextureLength = 1
	Cloud_2.Color = ColorSequence.new(Colour_2.Colour)
	Cloud_2.LightEmission = 0
	Cloud_2.LightInfluence = Colour_2.Light
	Cloud_2.Transparency = NumberSequence.new({
		NumberSequenceKeypoint.new(0, Beam.Clear + 0.15),
		NumberSequenceKeypoint.new(0.45, Beam.Clear),
		NumberSequenceKeypoint.new(0.8, Beam.Clear + 0.15),
		NumberSequenceKeypoint.new(1, 1)
	})
	Cloud_2.Parent = param_6
	state_table.Beams = state_table.Beams + 1
end

local function build(Every) --[[ Line: 171 ]]
	--[[
	Upvalues:
		[1] = MountainCloud
		[2] = state_table
		[3] = rowsOf
		[4] = beam
		[5] = puffBox
		[6] = flag
	--]]
	if MountainCloud then
		MountainCloud:Destroy()
		MountainCloud = nil
	end

	local v_12 = state_table
	local v_13 = state_table
	state_table.Rows = 0
	v_12.Puffs = 0
	v_13.Beams = 0
	v_13 = Instance.new("Folder")
	v_13.Name = "MountainCloud"
	v_12 = CFrame.new()
	local CloudBeams = Instance.new("Part")
	CloudBeams.Name = "CloudBeams"
	CloudBeams.Anchored = true
	CloudBeams.CanCollide = false
	CloudBeams.CanQuery = false
	CloudBeams.CanTouch = false
	CloudBeams.CastShadow = false
	CloudBeams.Transparency = 1
	CloudBeams.Size = Vector3.new(1, 1, 1)
	CloudBeams.CFrame = v_12
	CloudBeams.Parent = v_13
	v_12 = Random.new(Every.Seed)
	local Puffs_2 = Every.Puffs
	local v_14

	for index_3, Ground in rowsOf(Every) do
		local RowsTable = state_table
		RowsTable.Rows = RowsTable.Rows + 1
		local vector3 = Vector3.new(Ground.X, Ground.Ground, Ground.Z)
		local v_15 = vector3 + Vector3.new(Every.Beam.In, -5, 0)
		beam(CloudBeams, Every, v_15, vector3 + Vector3.new(Every.Beam.In, Ground.Top, 0))

		for index_4, At in Puffs_2.Rows do
			v_14 = Vector3.new(Puffs_2.Box.Deep, Puffs_2.Box.Up, Every.Every)
			local value_2 = At.At * Ground.Top
			puffBox(v_13, Every, v_14, vector3 + Vector3.new(At.In, value_2, 0), v_12)
		end
	end

	if flag then
		v_14 = workspace
	else
		v_14 = nil
	end

	v_13.Parent = v_14
	MountainCloud = v_13
end

local function changed(collection) --[[ Line: 195 ]]
	--[[
	Upvalues:
		[1] = CloudTable
	--]]
	if collection == nil then
		return CloudTable
	end

	local v_16 = table.clone(CloudTable)

	for index_5, collection_2 in collection do
		if (index_5 == "Puffs" or index_5 == "Beam") and type(collection_2) == "table" then
			local v_17 = table.clone(CloudTable[index_5])

			for index_6, collection_3 in collection_2 do
				v_17[index_6] = collection_3
			end

			v_16[index_5] = v_17
		else
			v_16[index_5] = collection_2
		end
	end

	return v_16
end

local function start() --[[ Line: 214 ]]
	--[[
	Upvalues:
		[1] = CloudTable
		[2] = RunService
		[3] = build
		[4] = flag
		[5] = MountainCloud
		[6] = changed
		[7] = state_table
		[8] = ReplicatedStorage
	--]]
	if CloudTable ~= nil and (CloudTable.Built ~= false and (CloudTable.Live or RunService:IsStudio())) then
		task.spawn(build, CloudTable)

		if RunService:IsStudio() then
			local StudioMountainCloudInput = Instance.new("BindableFunction")
			StudioMountainCloudInput.Name = "StudioMountainCloudInput"

			local function OnInvoke(self: string?, param_7) --[[ Line: 222 ]]
				--[[
				Upvalues:
					[1] = flag
					[2] = MountainCloud
					[3] = build
					[4] = changed
					[5] = state_table
				--]]
				if self == "Off" or self == "On" then
					flag = self == "On"

					if MountainCloud then
						local MountainCloudTable = MountainCloud
						local workspace

						if flag then
							workspace = workspace
						else
							workspace = nil
						end

						MountainCloudTable.Parent = workspace
					end
				elseif self == "Build" then
					build((changed(param_7)))
				end

				return {
					["math"] = nil,
					["max"] = nil,
					["noise"] = nil,
					["Wave"] = nil,
					["Shown"] = flag,
					["Rows"] = state_table.Rows,
					["Puffs"] = state_table.Puffs,
					["Beams"] = state_table.Beams
				}
			end
			StudioMountainCloudInput.OnInvoke = OnInvoke

			StudioMountainCloudInput.Parent = ReplicatedStorage
		end
	end
end
v_1.start = start

return v_1
