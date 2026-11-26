-- [[ game.StarterPlayer.StarterPlayerScripts.Client.Rain ]]
-- Decompiled with x2125.xyz
local Players = game:GetService("Players")
local ReplicatedStorage = game:GetService("ReplicatedStorage")
local RunService = game:GetService("RunService")
local Shared = ReplicatedStorage:WaitForChild("Shared")
local ArenaLayout = require(Shared.ArenaLayout)
local Blood = require(script.Parent.Blood)
local Graphics = require(script.Parent.Graphics)
local Indoors = require(script.Parent.Indoors)
local Weather = require(script.Parent.Weather)
local Rain = ArenaLayout.Rain
local Thunder = ArenaLayout.Thunder
local collection = {
	{ "Ground", "Grass" },
	{ "Ground", "Snow" },
	{ "Ground", "Gravel" },
	{ "Ground", "SafeFloor" },
	{ "Ground", "Way" },
	{ "Beginners", "Gravel" },
	{ "BossArena", "Gravel" }
}
local capturedVar_u_1 = { 42, 52 }
local capturedVar_u_2 = { 52, 63 }
local v_3 = {}
local flag = nil
local capturedVar_u_4 = nil
local position = nil
local capturedVar_u_5 = nil
local capturedVar_u_6 = nil
local entry = {}
local capturedVar_u_7 = nil
local flag_2 = nil
local capturedVar_u_8 = nil
local flag_3 = nil
local flag_4 = nil
local amount = 0
local amount_2 = 1
local random = Random.new()
local capturedVar_u_9 = {}
local amount_3 = 1
local amount_4 = 1
local ShelterCellsLow = 0
local amount_5 = 0
local flag_5 = 0
local amount_6 = 0
local amount_7 = -1
local collectionTable = {}
local collectionState = {}
local Rain_2 = false
local flag_6 = false

local function box(param: string, size: vector) --[[ Line: 133 ]]
	--[[
	Upvalues:
		[1] = Blood
	--]]
	local part = Instance.new("Part")
	part.Name = param
	part.Anchored = true
	part.CanCollide = false
	part.CanQuery = false
	part.CanTouch = false
	part.CastShadow = false
	part.Transparency = 1
	part.Size = size
	part.CFrame = CFrame.new(0, -500, 0)
	part.Parent = Blood.folder()
	return part
end

local function streaks(param_2: userdata, param_3: number, param_4: number, entityState) --[[ Line: 148 ]]
	--[[
	Upvalues:
		[1] = Rain
	--]]
	local value = (Rain.FallSpeed[1] + Rain.FallSpeed[2]) / 2
	local numberRange = NumberRange.new(entityState[1] / value, entityState[2] / value)
	local Rain_3 = Instance.new("ParticleEmitter")
	Rain_3.Name = "Rain"
	Rain_3.Texture = "rbxasset://textures/particles/SquareParticle.png"
	Rain_3.EmissionDirection = Enum.NormalId.Bottom
	Rain_3.Speed = NumberRange.new(Rain.FallSpeed[1], Rain.FallSpeed[2])
	Rain_3.SpreadAngle = Vector2.new(2, 2)
	Rain_3.Lifetime = numberRange
	Rain_3.Orientation = Enum.ParticleOrientation.VelocityParallel
	Rain_3.Size = NumberSequence.new(param_3)
	Rain_3.Squash = NumberSequence.new(-3)
	Rain_3.Transparency = NumberSequence.new({ NumberSequenceKeypoint.new(0, 1), NumberSequenceKeypoint.new(0.1, param_4), NumberSequenceKeypoint.new(1, param_4) })
	Rain_3.Color = ColorSequence.new(Rain.StreakColor)
	Rain_3.LightInfluence = Rain.StreakLight
	Rain_3.LightEmission = 0
	Rain_3.Rate = 0
	Rain_3.Parent = param_2
	return Rain_3
end

local function callback(value_2: number) --[[ Line: 173 ]]
	--[[
	Upvalues:
		[1] = flag_6
		[2] = amount_3
		[3] = Rain
		[4] = collectionState
		[5] = ShelterCellsLow
		[6] = box
		[7] = streaks
		[8] = capturedVar_u_1
		[9] = capturedVar_u_2
		[10] = flag
		[11] = capturedVar_u_4
		[12] = Indoors
	--]]
	if value_2 > 0 or flag_6 then
		flag_6 = value_2 > 0
		local v_10

		if amount_3 < 1 then
			v_10 = Rain.ShelterCellsLow
		else
			v_10 = Rain.ShelterCells
		end

		if value_2 > 0 and (#collectionState > 0 and ShelterCellsLow ~= v_10) then
			for index, collection_2 in collectionState do
				collection_2.Part:Destroy()
			end

			table.clear(collectionState)
		end

		local v_11, v_12, value_3, size_2, amount_8, v_13, flag_7

		if value_2 > 0 and #collectionState == 0 then
			ShelterCellsLow = v_10

			for index_2, entry_2 in { true, false } do
				if entry_2 then
					v_11 = v_10 / 2
					v_12 = math.floor(v_11)
					v_11 = math.max(1, v_12)
				else
					v_11 = v_10
				end

				if entry_2 then
					v_12 = Rain.NearBox
				else
					v_12 = Rain.FarBox
				end

				for index_3 = 1, v_11 do
					for index_4 = 1, v_11 do
						local v_14 = box
						value_3 = v_12 / v_11
						size_2 = v_12 / v_11
						amount_8 = v_14("RainOutside", (Vector3.new(value_3, 1, size_2)))

						if entry_2 then
							local StreakNear = Rain.StreakNear
						else
							local StreakFar = Rain.StreakFar
						end

						if entry_2 then
							v_14 = Rain.StreakClear.Near
						else
							v_14 = Rain.StreakClear.Far
						end

						if entry_2 then
							v_13 = capturedVar_u_1
						else
							v_13 = capturedVar_u_2
						end

						flag_7 = streaks(amount_8, value_3, v_14, v_13)
						local state_table = {
							["new"] = nil,
							["EmissionDirection"] = nil,
							["Speed"] = nil,
							["Vector2"] = nil,
							["NormalId"] = nil,
							["SpreadAngle"] = Vector3.new(0, 0, 0),
							["ParticleOrientation"] = Vector3.new(0, 0, 0),
							["VelocityParallel"] = true,
							["Part"] = amount_8,
							["Emitter"] = flag_7,
							["X"] = ((index_3 - 0.5) / v_11 - 0.5) * v_12,
							["Z"] = ((index_4 - 0.5) / v_11 - 0.5) * v_12,
							["Near"] = entry_2
						}
						table.insert(collectionState, state_table)
					end
				end
			end
		end

		if #collectionState > 0 then
			v_10 = ShelterCellsLow
		end

		for index_5, collection_3 in collectionState do
			if value_2 > 0 then
				if collection_3.Near then
					v_13 = flag
				else
					v_13 = capturedVar_u_4
				end

				collection_3.Part.CFrame = v_13.CFrame * CFrame.new(collection_3.X, 0, collection_3.Z)
				v_13 = collection_3.Part.CFrame
				size_2 = collection_3.Part.Size
				v_11 = math.abs(v_13.RightVector.X) * size_2.X
				flag_7 = v_11 + math.abs(v_13.UpVector.X) * size_2.Y
				v_11 = flag_7 + math.abs(v_13.LookVector.X) * size_2.Z
				local value_4 = math.abs(v_13.RightVector.Y) * size_2.X
				amount_8 = value_4 + math.abs(v_13.UpVector.Y) * size_2.Y
				value_4 = amount_8 + math.abs(v_13.LookVector.Y) * size_2.Z
				amount_8 = math.abs(v_13.RightVector.Z) * size_2.X
				value_3 = amount_8 + math.abs(v_13.UpVector.Z) * size_2.Y
				amount_8 = value_3 + math.abs(v_13.LookVector.Z) * size_2.Z
				local value_5 = Vector3.new(v_11, value_4, amount_8) / 2
				amount_8 = Rain.FallSpeed[2] * collection_3.Emitter.Lifetime.Max
				value_4 = v_13.Position - v_13.UpVector * amount_8
				v_11 = Vector3.new(1, 1, 1) * (amount_8 * 0.052335956242943835 + Rain.StreakFar * 4)
				collection_3.Low = v_13.Position:Min(value_4) - value_5 - v_11
				collection_3.High = v_13.Position:Max(value_4) + value_5 + v_11
				local v_15 = not Indoors.intersects(collection_3.Low, collection_3.High)
			else
				flag_7 = false
			end

			if collection_3.Near then
				v_13 = v_10 / 2
				v_12 = math.floor(v_13)
				v_13 = math.max(1, v_12)
			else
				v_13 = v_10
			end

			v_12 = collection_3.Emitter

			if flag_7 then
				if collection_3.Near then
					v_11 = Rain.NearRate
				else
					v_11 = Rain.FarRate
				end

				amount_8 = v_11 * value_2 / (v_13 * v_13)
			else
				amount_8 = 0
			end

			v_12.Rate = amount_8

			if not (flag_7 or collection_3.Parked) then
				collection_3.Emitter:Clear()
			end

			collection_3.Parked = not flag_7
		end
	end
end

local amount_9 = -1
local amount_10 = -1

local function dress(part_2: userdata, Colour) --[[ Line: 226 ]]
	--[[
	Upvalues:
		[1] = amount_9
		[2] = amount_10
	--]]
	part_2.Lifetime = NumberRange.new(Colour.Life[1], Colour.Life[2])
	part_2.Size = NumberSequence.new({ NumberSequenceKeypoint.new(0, Colour.Size[1]), NumberSequenceKeypoint.new(1, Colour.Size[2]) })
	part_2.Transparency = NumberSequence.new({
		NumberSequenceKeypoint.new(0, 1),
		NumberSequenceKeypoint.new(0.25, Colour.Clear),
		NumberSequenceKeypoint.new(0.75, Colour.Clear + 0.05),
		NumberSequenceKeypoint.new(1, 1)
	})
	part_2.Color = ColorSequence.new(Colour.Colour)
	part_2.LightInfluence = Colour.Light
	amount_9 = -1
	amount_10 = -1
end

local function showPuffs(param_5: number, param_6, param_7: number) --[[ Line: 247 ]]
	--[[
	Upvalues:
		[1] = flag_2
		[2] = flag_3
		[3] = amount_9
		[4] = amount_10
		[5] = Rain
	--]]
	if flag_2 ~= nil and flag_3 ~= nil then
		local function show(param_8: userdata, Clear, value_6: number, value_7: number) --[[ Line: 251 ]]
			local flag_8 = value_6 - value_7

			if math.abs(flag_8) < 0.02 and (value_6 ~= 0 or value_7 == 0) then
				return value_7
			end

			local function faded(value_8: number) --[[ Line: 255 ]]
				--[[
				Upvalues:
					[1] = value_6
				--]]
				return 1 - (1 - math.min(value_8, 1)) * value_6
			end

			local v_16 = {}
			local numberSequenceKeypoint = NumberSequenceKeypoint.new(0, 1)
			local numberSequenceKeypoint_2 = NumberSequenceKeypoint.new(0.25, 1 - (1 - math.min(Clear.Clear, 1)) * value_6)
			local new = NumberSequenceKeypoint.new
			local value_9 = Clear.Clear + 0.05
			__set_list(v_16, 1, {numberSequenceKeypoint, numberSequenceKeypoint_2, new(0.75, 1 - (1 - math.min(value_9, 1)) * value_6), NumberSequenceKeypoint.new(1, 1)})
			param_8.Transparency = NumberSequence.new(v_16)

			if value_6 == 0 then
				param_8:Clear()
			end

			return value_6
		end

		amount_9 = show(flag_2, param_6, param_5, amount_9)
		amount_10 = show(flag_3, Rain.Mist, param_7, amount_10)
	end
end

local function puffs(param_9: userdata, Colour_2) --[[ Line: 274 ]]
	local Puffs = Instance.new("ParticleEmitter")
	Puffs.Name = "Puffs"
	Puffs.Texture = "rbxasset://textures/particles/smoke_main.dds"
	Puffs.Shape = Enum.ParticleEmitterShape.Box
	Puffs.ShapeStyle = Enum.ParticleEmitterShapeStyle.Volume
	Puffs.EmissionDirection = Enum.NormalId.Front
	Puffs.SpreadAngle = Vector2.new(20, 20)
	Puffs.Speed = NumberRange.new(0)
	Puffs.Lifetime = NumberRange.new(Colour_2.Life[1], Colour_2.Life[2])
	Puffs.Rotation = NumberRange.new(0, 360)
	Puffs.RotSpeed = NumberRange.new(-3, 3)
	Puffs.Size = NumberSequence.new({ NumberSequenceKeypoint.new(0, Colour_2.Size[1]), NumberSequenceKeypoint.new(1, Colour_2.Size[2]) })
	Puffs.Transparency = NumberSequence.new({
		NumberSequenceKeypoint.new(0, 1),
		NumberSequenceKeypoint.new(0.25, Colour_2.Clear),
		NumberSequenceKeypoint.new(0.75, Colour_2.Clear + 0.05),
		NumberSequenceKeypoint.new(1, 1)
	})
	Puffs.Color = ColorSequence.new(Colour_2.Colour)
	Puffs.LightInfluence = Colour_2.Light
	Puffs.Rate = 0
	Puffs.Parent = param_9
	return Puffs
end

local function build() --[[ Line: 300 ]]
	--[[
	Upvalues:
		[1] = capturedVar_u_7
		[2] = box
		[3] = Rain
		[4] = flag_2
		[5] = puffs
		[6] = capturedVar_u_8
		[7] = flag_3
		[8] = flag
		[9] = capturedVar_u_4
		[10] = position
		[11] = capturedVar_u_5
		[12] = streaks
		[13] = capturedVar_u_1
		[14] = capturedVar_u_6
		[15] = capturedVar_u_2
		[16] = entry
	--]]
	local box_2 = box
	capturedVar_u_7 = box_2("RainLowClouds", (Vector3.new(Rain.LowClouds.Box, 70, Rain.LowClouds.Box)))
	flag_2 = puffs(capturedVar_u_7, Rain.LowClouds)
	capturedVar_u_8 = box("RainMist", (Vector3.new(Rain.Mist.Box, 10, Rain.Mist.Box)))
	flag_3 = puffs(capturedVar_u_8, Rain.Mist)
	flag = box("RainNear", (Vector3.new(Rain.NearBox, 1, Rain.NearBox)))
	capturedVar_u_4 = box("RainFar", (Vector3.new(Rain.FarBox, 1, Rain.FarBox)))
	position = box("RainSplashes", (Vector3.new(Rain.SplashBox, 0.2, Rain.SplashBox)))
	capturedVar_u_5 = streaks(flag, Rain.StreakNear, Rain.StreakClear.Near, capturedVar_u_1)
	capturedVar_u_6 = streaks(capturedVar_u_4, Rain.StreakFar, Rain.StreakClear.Far, capturedVar_u_2)

	for index_6 = 1, 16 do
		local SplashAt = Instance.new("Attachment")
		SplashAt.Name = "SplashAt"
		SplashAt.Parent = position
		local Crown = Instance.new("ParticleEmitter")
		Crown.Name = "Crown"
		Crown.Texture = "rbxasset://textures/particles/SquareParticle.png"
		Crown.EmissionDirection = Enum.NormalId.Top
		Crown.SpreadAngle = Vector2.new(50, 50)
		Crown.Speed = NumberRange.new(2.5, 4.5)
		Crown.Acceleration = Vector3.new(0, -70, 0)
		Crown.Lifetime = NumberRange.new(0.12, 0.2)
		Crown.Orientation = Enum.ParticleOrientation.VelocityParallel
		Crown.Squash = NumberSequence.new(-0.6)
		Crown.Size = NumberSequence.new(0.2)
		Crown.Transparency = NumberSequence.new({ NumberSequenceKeypoint.new(0, 0.35), NumberSequenceKeypoint.new(1, 1) })
		Crown.Color = ColorSequence.new(Color3.fromRGB(236, 240, 244))
		Crown.LightInfluence = 0.3
		Crown.Rate = 0
		Crown.Parent = SplashAt
		local Ring = Instance.new("ParticleEmitter")
		Ring.Name = "Ring"
		Ring.Texture = "rbxasset://textures/particles/explosion01_shockwave_main.dds"
		Ring.EmissionDirection = Enum.NormalId.Top
		Ring.Orientation = Enum.ParticleOrientation.VelocityPerpendicular
		Ring.Speed = NumberRange.new(0.01)
		Ring.Lifetime = NumberRange.new(0.4, 0.55)
		Ring.Size = NumberSequence.new({ NumberSequenceKeypoint.new(0, 0.25), NumberSequenceKeypoint.new(1, 1.2) })
		Ring.Transparency = NumberSequence.new({ NumberSequenceKeypoint.new(0, 0.3), NumberSequenceKeypoint.new(0.6, 0.45), NumberSequenceKeypoint.new(1, 1) })
		Ring.Color = ColorSequence.new(Color3.fromRGB(56, 60, 66))
		Ring.LightInfluence = 0
		Ring.Rate = 0
		Ring.Parent = SplashAt
		table.insert(entry, {
			["Life"] = nil,
			["Vector2"] = nil,
			["abs"] = nil,
			["At"] = SplashAt,
			["Crown"] = Crown,
			["Ring"] = Ring
		})
	end
end

local function splash(value_10: number, value_11: number) --[[ Line: 351 ]]
	--[[
	Upvalues:
		[1] = amount
		[2] = position
		[3] = Rain
		[4] = entry
		[5] = amount_2
		[6] = random
		[7] = amount_5
		[8] = Indoors
	--]]
	amount = amount + value_11 * value_10
	local v_17 = amount
	local value_12 = math.floor(v_17)
	amount = amount - value_12
	v_17 = position.Position
	local value_13 = Rain.SplashBox / 2

	for index_7 = 1, math.min(value_12, 16) do
		local Crown_2 = entry[amount_2]
		amount_2 = amount_2 % 16 + 1
		local At = Crown_2.At
		local v_18 = v_17.X + random:NextNumber(-value_13, value_13)
		local v_19 = amount_5 + 0.15
		local v_20 = v_17.Z + random:NextNumber(-value_13, value_13)
		At.WorldPosition = Vector3.new(v_18, v_19, v_20)

		if Indoors.sheltered(Crown_2.At.WorldPosition) then
			continue
		end

		Crown_2.Crown:Emit(random:NextInteger(Rain.SplashDrops[1], Rain.SplashDrops[2]))
		Crown_2.Ring:Emit(1)
	end
end

local function look(param_10: vector) --[[ Line: 369 ]]
	--[[
	Upvalues:
		[1] = flag_5
		[2] = Players
		[3] = Blood
		[4] = amount_5
	--]]
	local raycastParams = os.clock()

	if raycastParams >= flag_5 + 0.25 then
		flag_5 = raycastParams
		raycastParams = RaycastParams.new()
		raycastParams.FilterType = Enum.RaycastFilterType.Exclude
		local character = Players.LocalPlayer.Character

		if character then
			local positionTable = { character, Blood.folder() }
		else
			local positionTable = { Blood.folder() }
		end

		raycastParams.FilterDescendantsInstances = positionTable
		local positionTable = workspace:Raycast(param_10, Vector3.new(0, -60, 0), raycastParams)
		local Y = not positionTable and 0 or positionTable.Position.Y
	end
end

local function findGround() --[[ Line: 384 ]]
	--[[
	Upvalues:
		[1] = collectionTable
		[2] = collection
	--]]
	local Arena = workspace:FindFirstChild("Arena")

	if Arena ~= nil and #collectionTable <= 0 then
		for index_8, collectionData in collection do
			local flag_9 = Arena:FindFirstChild(collectionData[1])

			if flag_9 then
				flag_9 = flag_9:FindFirstChild(collectionData[2])
			end

			for index_9, Reflectance in not (flag_9 and flag_9:IsA("Folder")) and { flag_9 } or flag_9:GetChildren() do
				if not (Reflectance and Reflectance:IsA("BasePart")) then
					continue
				end

				local stateTableState = {
					["CanTouch"] = nil,
					["CastShadow"] = nil,
					["Transparency"] = nil,
					["Part"] = Reflectance,
					["Color"] = Reflectance.Color,
					["Reflectance"] = Reflectance.Reflectance
				}
				table.insert(collectionTable, stateTableState)
			end
		end
	end
end

local function soak(value_14: number, value_15: number) --[[ Line: 401 ]]
	--[[
	Upvalues:
		[1] = amount_6
		[2] = Rain
		[3] = amount_7
		[4] = findGround
		[5] = collectionTable
	--]]
	if amount_6 < value_15 then
		local flag_10 = amount_6 + value_14 * value_15 / Rain.WetIn
		amount_6 = math.min(flag_10, value_15)
	elseif value_15 < amount_6 then
		local flag_10 = amount_6 - value_14 / Rain.WetOut
		amount_6 = math.max(flag_10, value_15)
	end

	local flag_10 = amount_6 - amount_7

	if math.abs(flag_10) >= 0.01 or amount_6 == 0 and amount_7 > 0 then
		findGround()
		amount_7 = amount_6

		for index_10, collection_4 in collectionTable do
			if not collection_4.Part.Parent then
				continue
			end

			local color = collection_4.Color
			local WetDarken = Rain.WetDarken
			collection_4.Part.Color = color:Lerp(Color3.new(color.R * WetDarken, color.G * WetDarken, color.B * WetDarken), amount_6)
			collection_4.Part.Reflectance = collection_4.Reflectance + Rain.WetShine * amount_6
		end
	end
end

local function update(param_11: number) --[[ Line: 422 ]]
	--[[
	Upvalues:
		[1] = Weather
		[2] = Thunder
		[3] = soak
		[4] = look
		[5] = Indoors
		[6] = capturedVar_u_9
		[7] = Rain
		[8] = flag
		[9] = build
		[10] = amount_3
		[11] = amount_4
		[12] = Graphics
		[13] = Rain_2
		[14] = capturedVar_u_5
		[15] = capturedVar_u_6
		[16] = flag_2
		[17] = flag_3
		[18] = showPuffs
		[19] = callback
		[20] = capturedVar_u_4
		[21] = position
		[22] = amount_5
		[23] = splash
		[24] = capturedVar_u_7
		[25] = capturedVar_u_8
		[26] = flag_4
		[27] = dress
	--]]
	local flag_11 = Weather.kind()
	local X = flag_11 ~= "Rain" and flag_11 ~= "Thunder" and 0 or Weather.strength()
	local v_21 = flag_11 ~= "Thunder" and 1 or Thunder.Rain
	soak(param_11, X)
	local camera = workspace.CurrentCamera

	if camera == nil then
		return
	else
		local cframe = camera.CFrame

		if X > 0 then
			look(cframe.Position)
		end

		camera = Indoors.share()
		Weather.keepLooping(capturedVar_u_9, Rain.Sound, Rain.Volume * X * math.min(v_21, 1.2) * (1 - 0.44999999999999996 * camera), Rain.Fade, "RainSound")

		if flag == nil then
			if X <= 0 then
				return
			end

			build()
		end

		local v_22 = amount_4
		local amount_11 = Graphics.get("Rain")
		amount_3 = math.min(v_22, amount_11)
		amount_11 = amount_4
		v_22 = Graphics.get("RainPuffs")
		local value_16 = math.min(amount_11, v_22)
		amount_11 = X * v_21 * amount_3
		v_21 = Indoors.anyNear()

		if v_21 ~= Rain_2 then
			Rain_2 = v_21
			capturedVar_u_5:Clear()
			capturedVar_u_6:Clear()
		end

		if flag_11 == "Thunder" and Thunder.LowClouds then
			v_22 = Thunder.LowClouds
		else
			v_22 = Rain.LowClouds
		end

		flag_2.Rate = v_22.Rate * X * value_16
		flag_3.Rate = Rain.Mist.Rate * X * value_16 * (1 - camera)
		capturedVar_u_5.Rate = v_21 and 0 or Rain.NearRate * amount_11
		capturedVar_u_6.Rate = v_21 and 0 or Rain.FarRate * amount_11
		local v_23 = X / Rain.PuffsFrom
		local value_17 = math.clamp(v_23, 0, 1)
		local value_18 = value_16 <= 0 and 0 or value_17 * value_17 * (3 - value_17 * 2)
		showPuffs(value_18, v_22, value_18 * (1 - camera))

		if X <= 0 then
			callback(0)
		else
			X = Weather.wind()
			local vector3 = Vector3.new(cframe.LookVector.X, 0, cframe.LookVector.Z)
			local X_2 = vector3.Magnitude <= 0.01 and Vector3.new(0, 0, 1) or vector3.Unit
			local value_19 = (Rain.FallSpeed[1] + Rain.FallSpeed[2]) / 2

			if X.Magnitude > 0.01 then
				local v_24 = -X.X
				local Unit = Vector3.new(X.Z, 0, v_24).Unit
				v_24 = X.Magnitude / value_19
				local v_25 = CFrame.fromAxisAngle(Unit, -math.atan(v_24))
			else
				local identity = CFrame.identity
			end

			local Unit = X / value_19
			local position_2 = cframe.Position
			flag.CFrame = CFrame.new(position_2 + X_2 * Rain.NearBox * 0.35 + Vector3.new(0, 22, 0) - Unit * 22) * identity
			local value_20 = Rain.FarBox * 0.45
			local value_21 = Indoors.viewRoom()

			if value_21 then
				local value_22 = -X_2.Z
				local value_23 = Vector3.new(value_22, 0, X_2.X) * Rain.FarBox / 2
				local value_24 = Indoors.exit(value_21, position_2, X_2)
				value_22 = Indoors.exit(value_21, position_2 + value_23, X_2)
				local value_25 = position_2 - value_23
				local v_26 = math.max(value_24, value_22, Indoors.exit(value_21, value_25, X_2)) + Rain.FarBox / 2
				value_20 = math.max(value_20, v_26)
				local Rotation = CFrame.lookAlong(Vector3.new(0, 0, 0), X_2).Rotation
			end

			capturedVar_u_4.CFrame = CFrame.new(position_2 + X_2 * value_20 + Vector3.new(0, 40, 0) - Unit * 40) * identity * CFrame.identity
			callback(not v_21 and 0 or amount_11)
			v_21 = position
			local identity = amount_5 + 0.15
			v_21.CFrame = CFrame.new(Vector3.new(position_2.X, identity, position_2.Z) + X_2 * Rain.SplashBox * 0.3)
			splash(param_11, Rain.Splashes * amount_11 * (1 - camera))
			local vector3_2 = Vector3.new(X.X, 0, X.Z)
			local Unit_2 = vector3_2.Magnitude <= 0.01 and Vector3.new(1, 0, 0) or vector3_2.Unit
			local v_27 = amount_5 + v_22.Height
			local vector3_3 = Vector3.new(position_2.X, v_27, position_2.Z)
			local v_28 = amount_5 + Rain.Mist.Height
			local vector3_4 = Vector3.new(position_2.X, v_28, position_2.Z)
			capturedVar_u_7.CFrame = CFrame.lookAt(vector3_3, vector3_3 + Unit_2)
			capturedVar_u_8.CFrame = CFrame.lookAt(vector3_4, vector3_4 + Unit_2)
			flag_2.Speed = NumberRange.new(vector3_2.Magnitude * v_22.Drift)
			flag_3.Speed = NumberRange.new(vector3_2.Magnitude * Rain.Mist.Drift)

			if flag_11 ~= flag_4 then
				flag_4 = flag_11
				dress(flag_2, v_22)
			end
		end
	end
end

local function start() --[[ Line: 506 ]]
	--[[
	Upvalues:
		[1] = amount_4
		[2] = amount_3
		[3] = RunService
		[4] = update
	--]]
	local amount_12 = 10

	local function v_29() --[[ Line: 508 ]]
		--[[
		Upvalues:
			[1] = amount_12
		--]]
		local Value = UserSettings():GetService("UserGameSettings").SavedQualityLevel.Value
	end

	pcall(v_29)
	local v_30 = amount_12 > 0 and amount_12 <= 3 and 0.4 or 1
	amount_3 = v_30
	RunService.RenderStepped:Connect(update)
end
v_3.start = start

return v_3
